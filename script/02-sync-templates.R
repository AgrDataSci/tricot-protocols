# Sync the ClimMob templates with the protocols
#
# For each protocol linked to a ClimMob template in protocols.csv, makes the
# template hold the questions of protocols/<protocol_id>/questions-en.csv,
# in their moments, groups and order, and nothing else.
#   1. reads the template as ClimMob holds it
#   2. plans what to create, add, move and remove
#   3. writes the plan and a changelog entry to sync/<protocol_id>/
#   4. creates the questions the library does not have yet, once for all
#      protocols, and records their ids in data/climmob-new-questions.csv
#   5. applies the plan, reads the template again and checks it against the
#      protocol, and adds the changelog entry to protocols/<protocol_id>/CHANGELOG.md
#
# Steps 4 and 5 run only with dry_run = FALSE. Run with dry_run = TRUE first and
# review sync/<protocol_id>/plan.csv and changes.md. ClimMob refuses every
# change to a template whose registration has started, so only templates are
# synced, never running trials. Projects are created by hand in ClimMob: the
# API cannot create them.
#
# Afterwards, run script/03-export-templates.R to refresh template.csv, and
# script/04-render-protocols.R to render the SOPs from ClimMob.
#
# The API key is read from the CLIMMOB_API_KEY environment variable, for
# example in .Renviron. It is never printed.

source("script/helper/helper-04-climmob-api.R")
source("script/helper/helper-05-template-csv.R")
source("script/helper/helper-06-sync.R")

sync = list(
  server = "1000farms",          # server of the templates
  owner = "bioversity",          # account that owns the API key and the templates
  ids = NULL,                    # protocol ids, e.g. "rice-onfarm-testing"; NULL for all
  dry_run = TRUE,
  remove = TRUE,                 # remove questions, groups and moments not in the protocol
  category = "tricot protocols", # library category for new questions
  lang = "en",                   # language of new questions
  output = "sync"                # plans and logs, ignored by git
)

registry = read.csv("protocols.csv", colClasses = "character", na.strings = "",
                    encoding = "UTF-8")
registry = registry[!is.na(registry$climmob_project_code) &
                      registry$climmob_server %in% sync$server, ]
if (!is.null(sync$ids)) {
  unknown = setdiff(sync$ids, registry$protocol_id)
  if (length(unknown)) stop("Not linked to a template on ", sync$server, ": ",
                            paste(unknown, collapse = ", "))
  registry = registry[registry$protocol_id %in% sync$ids, ]
}

cm = cm_client(Sys.getenv("CLIMMOB_API_KEY"), sync$server, sync$dry_run)
dir.create(sync$output, showWarnings = FALSE)

# ---------------------------------------------------------------------------
# What ClimMob holds
# ---------------------------------------------------------------------------

lib = read_library(cm)
automatic = lib$question_id[lib$question_dtype %in% c("7", "8")]
user_names = function(id) {
  u = lib$user_name[match(id, lib$question_id)]
  ifelse(is.na(u), sync$owner, u)
}

projects = read_projects(cm)
if (!any(projects$owner %in% sync$owner)) {
  stop("The API key sees ", nrow(projects), " projects, none owned by ", sync$owner,
       ". Owners seen: ", paste(unique(projects$owner), collapse = ", "), call. = FALSE)
}
projects = projects[projects$owner %in% sync$owner, ]

targets = setNames(lapply(registry$protocol_id, target_template), registry$protocol_id)

# ---------------------------------------------------------------------------
# New library questions, once for all protocols
# ---------------------------------------------------------------------------

new_ids = resolve_new_questions(cm, targets, sync$owner, sync$server,
                                category = sync$category, lang = sync$lang)
message(sum(!grepl("^new:", new_ids)), " new questions have a library id, ",
        sum(grepl("^new:", new_ids)), " to create")

# ---------------------------------------------------------------------------
# Plan and apply, template by template
# ---------------------------------------------------------------------------

summary = list()
profile_cache = list()
for (i in seq_len(nrow(registry))) {
  p = registry$protocol_id[i]
  code = registry$climmob_project_code[i]
  out = file.path(sync$output, p)
  dir.create(out, showWarnings = FALSE)
  status = function(x) {
    summary[[length(summary) + 1]] <<- data.frame(protocol_id = p, project_cod = code,
                                                  result = x, stringsAsFactors = FALSE)
    message(p, " (", code, "): ", x)
  }

  pr = projects[projects$project_cod == code, ]
  if (nrow(pr) == 0) { status("no such template on the server: create it in ClimMob"); next }
  if (!is.na(pr$project_regstatus[1]) && pr$project_regstatus[1] != "0") {
    status("registration has started: not a template, left as it is"); next
  }

  target = targets[[p]]
  live = read_live(cm, code, sync$owner)
  plan = plan_sync(target, live, automatic, lib$question_id[lib$user_name %in% sync$owner],
                   dtypes = setNames(lib$question_dtype, lib$question_id))
  if (!sync$remove) {
    plan$forms = plan$forms[plan$forms$action != "remove", ]
    plan$groups$action[plan$groups$action == "remove"] = "keep, not in the protocol"
    plan$questions$action[plan$questions$action == "remove"] = "keep, not in the protocol"
    plan$questions = plan$questions[plan$questions$action != "removed with its moment", ]
  }
  # the profile: description, keywords, country, participants, option labels,
  # experiment site, unit of analysis and objective
  reg = registry[i, ]
  prof = target_profile(reg, reg$version)
  key = reg$use_case
  if (is.null(profile_cache[[key]])) profile_cache[[key]] = list(ids = profile_ids(cm, prof))
  prof_rows = plan_profile(prof, pr[1, ], profile_cache[[key]]$ids)
  table = plan_table(plan)
  table = rbind(table, data.frame(level = "profile", form = NA, group = NA, position = NA,
                                  question_id = NA, name = prof_rows$field,
                                  action = prof_rows$action,
                                  note = ifelse(prof_rows$action == "set",
                                                paste0(prof_rows$now, " -> ", prof_rows$target), ""),
                                  stringsAsFactors = FALSE))
  write.csv(table, file.path(out, "plan.csv"), row.names = FALSE, na = "")
  n_profile = sum(prof_rows$action == "set")
  writeLines(changelog_entry(p, code, sync$server, plan, applied = FALSE),
             file.path(out, "changes.md"), useBytes = TRUE)
  n = plan_counts(plan)
  todo = sum(n[c("moments_created", "moments_reordered", "moments_removed", "questions_added",
                 "questions_moved", "questions_removed")])

  if (n[["questions_blocked"]] > 0) {
    status(paste0(n[["questions_blocked"]], " questions are not ", sync$owner,
                  " library questions: rebuild them as new questions, see plan.csv"))
    next
  }
  if (todo == 0 && n_profile == 0 && !any(plan$groups$action %in% c("create", "remove"))) {
    status("already in step with the protocol")
    next
  }
  if (sync$dry_run) {
    status(paste0("planned: ", n[["questions_added"]], " to add, ", n[["questions_moved"]],
                  " to move, ", n[["questions_removed"]], " to remove, ",
                  n[["moments_created"]], " moments to create, ", n[["moments_reordered"]],
                  " to reorder, ", n[["moments_removed"]], " to remove, ", n_profile,
                  " profile fields to set",
                  if (n[["questions_by_hand"]] > 0) paste0(", ", n[["questions_by_hand"]],
                                                           " to add in the platform") else ""))
    next
  }

  log = apply_plan(cm, code, sync$owner, target, plan, new_ids, user_names)
  if (n_profile > 0) {
    log = rbind(log, data.frame(time = format(Sys.time()), step = "updateProject",
                                target = paste(prof_rows$field[prof_rows$action == "set"],
                                               collapse = ", "),
                                result = apply_profile(cm, code, sync$owner, prof_rows),
                                stringsAsFactors = FALSE))
  }
  write.csv(log, file.path(out, "log.csv"), row.names = FALSE)
  after = read_live(cm, code, sync$owner)
  check = verify_sync(after, target, new_ids, automatic)
  write.csv(check, file.path(out, "verify.csv"), row.names = FALSE)
  append_changelog(p, changelog_entry(p, code, sync$server, plan, applied = TRUE, log = log))
  refused = sum(grepl("^refused", log$result))
  status(paste0(if (all(check$order_match & check$questions_match & check$groups_match)) "in step" else
    if (n[["questions_by_hand"]] > 0) paste(n[["questions_by_hand"]],
      "questions to add in the platform, see the changelog") else
    "applied, but differs from the protocol: see verify.csv",
    if (refused) paste0(", ", refused, " calls refused: see log.csv") else ""))
}

summary = do.call(rbind, summary)
write.csv(summary, file.path(sync$output, if (sync$dry_run) "summary-dry-run.csv" else
  "summary.csv"), row.names = FALSE)
print(summary, right = FALSE)

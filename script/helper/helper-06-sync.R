# Keep a ClimMob template in step with its protocol
#
# Used by script/02-sync-templates.R. Five parts
#   1. the target: a protocol's questions-en.csv as ClimMob forms
#   2. the live template: its forms, groups and questions as ClimMob holds them
#   3. the plan: what to create, add, move and remove so that the template
#      holds the protocol, and nothing else
#   4. new library questions, created once and reused by every protocol
#   5. applying the plan, checking the result and writing the changelog
#
# Parts 1 and 3 read no API, so a plan can be built and tested offline.
# Needs script/helper/helper-04-climmob-api.R and helper-05-template-csv.R.

# ---------------------------------------------------------------------------
# 1. The target
# ---------------------------------------------------------------------------

# question types of questions-en.csv for questions not yet in the library
new_types = c("ranked trait" = 9, "select one" = 5, "select multiple" = 6,
              "decimal" = 2, "decimal per option" = 2, "integer" = 3,
              "integer per option" = 3, "date" = 13, "text" = 1)

# ClimMob's days after registration set the order of the moments, not their
# timing, which the SOP gives in words. The socio-economic moment is 0 and the
# other moments are 1, 2, 3 in the order of the protocol
moment_order = function(forms) {
  socio = grepl("socio-economic", forms, ignore.case = TRUE)
  out = integer(length(forms))
  out[!socio] = seq_len(sum(!socio))
  out
}

# The final moment is the last one that ranks the options and is neither
# optional, technician nor socio-economic. ClimMob runs its analysis on it
final_moment = function(q) {
  forms = unique(q$form[q$form != "Registration"])
  skip = grepl("optional|technician|socio-economic|advisor", forms, ignore.case = TRUE)
  ranked = vapply(forms, function(f) any(q$question_type[q$form == f] == "ranked trait"),
                  logical(1))
  cand = forms[!skip & ranked]
  if (length(cand) == 0) NA_character_ else cand[length(cand)]
}

# the protocol as one row per question, in form order
target_template = function(protocol_id) {
  file = file.path("protocols", protocol_id, "questions-en.csv")
  q = read.csv(file, colClasses = "character", na.strings = "", encoding = "UTF-8")
  q$question_id[q$question_id %in% "new"] = NA
  q$form_type = ifelse(q$form == "Registration", "registration", "assessment")
  q$group = q$section
  moments = unique(q$form[q$form_type == "assessment"])
  q$ass_days = as.character(moment_order(moments)[match(q$form, moments)])
  fin = final_moment(q)
  q$ass_final = as.integer(q$form %in% fin)
  q$ass_final[q$form_type == "registration"] = NA

  # what a new question needs to be created in the library
  q$dtype = unname(new_types[q$question_type])
  q$quantitative = as.integer(grepl("per option$", q$question_type))
  ranked = q$question_type == "ranked trait"
  q$posstm = ifelse(ranked, trimws(sub(";.*$", "", q$question_desc)), NA)
  q$negstm = ifelse(ranked, trimws(sub("^[^;]*;", "", q$question_desc)), NA)
  bad = is.na(q$question_id) & is.na(q$dtype)
  if (any(bad)) {
    stop(protocol_id, ": set a type for these new questions in the build ",
         "(", paste(names(new_types), collapse = ", "), "): ",
         paste(unique(q$question_name[bad]), collapse = ", "), call. = FALSE)
  }
  noopt = is.na(q$question_id) & q$question_type %in% c("select one", "select multiple") &
    (is.na(q$options) | !nzchar(q$options))
  if (any(noopt)) {
    stop(protocol_id, ": these new select questions need their options in the build: ",
         paste(unique(q$question_name[noopt]), collapse = ", "), call. = FALSE)
  }
  q$position = seq_len(nrow(q))
  q[, c("form", "form_type", "ass_days", "ass_final", "group", "position", "question_id",
        "question_name", "question_type", "question_desc", "options", "dtype",
        "quantitative", "posstm", "negstm")]
}

# signature of a new question, the same in every protocol that asks it
new_key = function(name, type, desc, options) {
  tolower(paste(norm_text(name), type, norm_text(desc), norm_text(options), sep = "|"))
}

# ---------------------------------------------------------------------------
# 2. The live template
# ---------------------------------------------------------------------------

# The projects the API key can see. ClimMob returns each project's owner as
# a nested record (getUserProjects in its source), so the owner's user name
# is read from inside it
read_projects = function(cm) {
  res = cm$get("readProjects")
  if (!is.list(res)) res = list()
  res = Filter(is.list, res)
  pick = function(x) if (is.null(x) || length(x) == 0) NA_character_ else as.character(x[[1]])
  data.frame(
    project_cod = vapply(res, function(r) pick(r$project_cod), character(1)),
    owner = vapply(res, function(r) {
      o = r$owner
      if (is.list(o)) pick(o$user_name) else pick(o)
    }, character(1)),
    project_regstatus = vapply(res, function(r) pick(r$project_regstatus), character(1)),
    project_name = vapply(res, function(r) pick(r$project_name), character(1)),
    project_abstract = vapply(res, function(r) pick(r$project_abstract), character(1)),
    project_tags = vapply(res, function(r) pick(r$project_tags), character(1)),
    project_cnty = vapply(res, function(r) pick(r$project_cnty), character(1)),
    project_numobs = vapply(res, function(r) pick(r$project_numobs), character(1)),
    project_label_a = vapply(res, function(r) pick(r$project_label_a), character(1)),
    project_label_b = vapply(res, function(r) pick(r$project_label_b), character(1)),
    project_label_c = vapply(res, function(r) pick(r$project_label_c), character(1)),
    project_location = vapply(res, function(r) pick(r$project_location), character(1)),
    project_unit_of_analysis = vapply(res, function(r) pick(r$project_unit_of_analysis),
                                      character(1)),
    stringsAsFactors = FALSE)
}

live_fields = c("section_id", "section_name", "section_order", "question_id",
                "question_order", "question_name", "user_name", "question_reqinreg",
                "question_reqinasses")

# one form: a row per question, plus a row with no question_id for an empty group
read_live_form = function(cm, project_cod, owner, ass_cod = NA) {
  res = if (is.na(ass_cod)) {
    cm$get("readProjectRegistry", project_cod = project_cod, user_owner = owner)
  } else {
    cm$get("readProjectAssessmentStructure", project_cod = project_cod,
           user_owner = owner, ass_cod = ass_cod)
  }
  # the registration comes wrapped as {"data": [...], "finalCloseQst": ...}
  # (ReadProjectRegistryView in the ClimMob source); the moments come bare
  if (is.list(res) && !is.null(res$data)) res = res$data
  x = cm_records(res, live_fields)
  x$question_id[!is.na(x$question_id) & !nzchar(x$question_id)] = NA
  req = if (is.na(ass_cod)) x$question_reqinreg else x$question_reqinasses
  x$required = as.integer(req %in% "1")
  x = x[order(as.numeric(x$section_order), as.numeric(x$question_order)), ]
  x[, c("section_id", "section_name", "section_order", "question_id", "question_order",
        "question_name", "user_name", "required")]
}

# every form of a template
read_live = function(cm, project_cod, owner) {
  forms = data.frame(form = "Registration", form_type = "registration", ass_cod = NA,
                     ass_days = NA, ass_final = NA, stringsAsFactors = FALSE)
  ass = cm_records(cm$get("readProjectAssessments", project_cod = project_cod,
                          user_owner = owner),
                   c("ass_cod", "ass_desc", "ass_days", "ass_final"))
  if (nrow(ass) > 0) {
    forms = rbind(forms, data.frame(form = ass$ass_desc, form_type = "assessment",
                                    ass_cod = ass$ass_cod, ass_days = ass$ass_days,
                                    ass_final = ass$ass_final, stringsAsFactors = FALSE))
  }
  questions = do.call(rbind, lapply(seq_len(nrow(forms)), function(i) {
    x = read_live_form(cm, project_cod, owner, forms$ass_cod[i])
    if (nrow(x) == 0) return(NULL)
    cbind(form = forms$form[i], x, stringsAsFactors = FALSE)
  }))
  if (is.null(questions)) questions = cbind(form = character(0), read_live_form_empty())
  list(forms = forms, questions = questions)
}

read_live_form_empty = function() {
  as.data.frame(setNames(replicate(8, character(0), simplify = FALSE),
                         c("section_id", "section_name", "section_order", "question_id",
                           "question_order", "question_name", "user_name", "required")))
}

# ---------------------------------------------------------------------------
# 3. The plan
# ---------------------------------------------------------------------------

same_name = function(a, b) tolower(trimws(a)) == tolower(trimws(b))

# What turns the live template into the target. Returns three tables
#   forms      one row per data collection moment: keep, create or remove
#   groups     one row per group: keep, create or remove
#   questions  one row per question: keep, move, add, create, remove, or kept
#              because ClimMob requires it
# automatic  question ids ClimMob adds to forms by itself (package, participant)
# dtypes     optional, named vector question_id -> ClimMob data type, to find the
#            rankings and comparisons of the registration (see below)
# library    optional, the ids of the owner's library questions. The owner is the
#            only provider of questions to the protocols, so any other id is flagged
plan_sync = function(target, live, automatic = character(0), library = NULL,
                     dtypes = NULL) {
  tf = unique(target[, c("form", "form_type", "ass_days", "ass_final")])
  lf = live$forms
  lq = live$questions

  # moments
  forms = lapply(seq_len(nrow(tf)), function(i) {
    hit = which(same_name(lf$form, tf$form[i]) & lf$form_type == tf$form_type[i])
    note = ""
    if (length(hit) && tf$form_type[i] == "assessment") {
      if (!identical(as.integer(lf$ass_final[hit[1]]), as.integer(tf$ass_final[i]))) {
        note = paste0("final flag is ", lf$ass_final[hit[1]], " in ClimMob, ",
                      tf$ass_final[i], " in the protocol: set it in ClimMob")
      }
    }
    action = if (length(hit) == 0) "create" else if (tf$form_type[i] == "assessment" &&
      !identical(as.character(lf$ass_days[hit[1]]), as.character(tf$ass_days[i]))) "set order" else "keep"
    data.frame(form = tf$form[i], form_type = tf$form_type[i], action = action,
               ass_cod = if (length(hit)) lf$ass_cod[hit[1]] else NA,
               ass_days = tf$ass_days[i],
               ass_final = tf$ass_final[i], note = note, stringsAsFactors = FALSE)
  })
  forms = do.call(rbind, forms)
  extra = lf[!vapply(seq_len(nrow(lf)), function(i)
    any(same_name(tf$form, lf$form[i]) & tf$form_type == lf$form_type[i]), logical(1)), ]
  if (nrow(extra) > 0) {
    forms = rbind(forms, data.frame(form = extra$form, form_type = extra$form_type,
                                    action = "remove", ass_cod = extra$ass_cod,
                                    ass_days = extra$ass_days, ass_final = extra$ass_final,
                                    note = "not in the protocol", stringsAsFactors = FALSE))
  }

  groups = list()
  questions = list()
  for (i in seq_len(nrow(forms))) {
    f = forms$form[i]
    live_f = if (forms$action[i] == "create") lq[0, ] else
      lq[lq$form == lf$form[same_name(lf$form, f) & lf$form_type == forms$form_type[i]][1], ]
    live_q = live_f[!is.na(live_f$question_id), ]
    live_groups = unique(live_f$section_name)

    if (forms$action[i] == "remove") {
      if (nrow(live_q) > 0) {
        questions[[length(questions) + 1]] = data.frame(
          form = f, group = live_q$section_name, position = NA,
          question_id = live_q$question_id, question_name = live_q$question_name,
          action = "removed with its moment", note = "", stringsAsFactors = FALSE)
      }
      next
    }

    tq = target[target$form == f, ]
    tg = unique(tq$group)
    for (g in tg) {
      groups[[length(groups) + 1]] = data.frame(
        form = f, group = g, action = if (g %in% live_groups) "keep" else "create",
        section_id = if (g %in% live_groups) live_f$section_id[live_f$section_name == g][1] else NA,
        stringsAsFactors = FALSE)
    }

    for (k in seq_len(nrow(tq))) {
      id = tq$question_id[k]
      hit = if (is.na(id)) integer(0) else which(live_q$question_id == id)
      action = if (is.na(id)) "create" else if (length(hit) == 0) "add" else
        if (live_q$section_name[hit[1]] == tq$group[k]) "keep" else "move"
      note = ""
      # ClimMob's API never adds a ranking (9) or a comparison (10) to the
      # registration form (canUseTheQuestion in its source); the platform
      # does, in consumer projects. These are listed for the platform
      dt = if (!is.na(tq$dtype[k])) as.character(tq$dtype[k]) else
        if (!is.null(dtypes) && !is.na(id)) unname(dtypes[id]) else NA
      if (forms$form_type[i] == "registration" && action %in% c("add", "create") &&
          isTRUE(dt %in% c("9", "10"))) {
        action = "add in the platform"
        note = "the API cannot add a ranking or comparison to the registration form"
      }
      if (!is.na(id) && !is.null(library) && !id %in% library) {
        action = "not an owner question"
        note = "not a question of the template owner's library: rebuild it as a new question"
      }
      questions[[length(questions) + 1]] = data.frame(
        form = f, group = tq$group[k], position = tq$position[k], question_id = id,
        question_name = tq$question_name[k], action = action, note = note,
        stringsAsFactors = FALSE)
    }

    # live questions the protocol does not ask
    rest = live_q[!live_q$question_id %in% tq$question_id, ]
    for (k in seq_len(nrow(rest))) {
      kept = rest$required[k] == 1 || rest$question_id[k] %in% automatic
      g = if (rest$section_name[k] %in% tg) rest$section_name[k] else tg[1]
      questions[[length(questions) + 1]] = data.frame(
        form = f, group = if (kept) g else rest$section_name[k], position = NA,
        question_id = rest$question_id[k], question_name = rest$question_name[k],
        action = if (kept) "keep, required by ClimMob" else "remove",
        note = if (kept && g != rest$section_name[k]) "moved to the first group" else "",
        stringsAsFactors = FALSE)
    }

    old = setdiff(live_groups, tg)
    for (g in old) {
      groups[[length(groups) + 1]] = data.frame(
        form = f, group = g, action = "remove",
        section_id = live_f$section_id[live_f$section_name == g][1],
        stringsAsFactors = FALSE)
    }
  }
  empty_groups = data.frame(form = character(0), group = character(0),
                            action = character(0), section_id = character(0))
  list(forms = forms,
       groups = if (length(groups)) do.call(rbind, groups) else empty_groups,
       questions = if (length(questions)) do.call(rbind, questions) else
         data.frame(form = character(0), group = character(0), position = numeric(0),
                    question_id = character(0), question_name = character(0),
                    action = character(0), note = character(0)))
}

# counts of each action, for messages and the changelog
plan_counts = function(plan) {
  a = plan$questions$action
  c(moments_created = sum(plan$forms$action == "create"),
    moments_reordered = sum(plan$forms$action == "set order"),
    moments_removed = sum(plan$forms$action == "remove"),
    questions_added = sum(a %in% c("add", "create")),
    questions_created = sum(a == "create"),
    questions_moved = sum(a == "move"),
    questions_removed = sum(a %in% c("remove", "removed with its moment")),
    questions_blocked = sum(a == "not an owner question"),
    questions_by_hand = sum(a == "add in the platform"))
}

# one table for review: a row per moment, group and question
plan_table = function(plan) {
  f = plan$forms
  g = plan$groups
  q = plan$questions
  rbind(
    data.frame(level = "moment", form = f$form, group = NA, position = NA,
               question_id = NA, name = f$form, action = f$action,
               note = ifelse(f$action %in% c("create", "set order"),
                             paste0(trimws(paste("order", f$ass_days)),
                                    ifelse(f$ass_final %in% 1, ", final", ""),
                                    ifelse(nzchar(f$note), paste0(". ", f$note), "")),
                             f$note), stringsAsFactors = FALSE),
    data.frame(level = rep("group", nrow(g)), form = g$form, group = g$group, position = NA,
               question_id = NA, name = g$group, action = g$action, note = "",
               stringsAsFactors = FALSE),
    data.frame(level = rep("question", nrow(q)), form = q$form, group = q$group,
               position = q$position, question_id = q$question_id, name = q$question_name,
               action = q$action, note = q$note, stringsAsFactors = FALSE))
}

# ---------------------------------------------------------------------------
# 4. New library questions
# ---------------------------------------------------------------------------

# Questions this workflow created, so each is created once and every protocol
# that asks it reuses its id. The build reads this file too
registry_file = "data/climmob-new-questions.csv"
registry_columns = c("key", "question_id", "question_code", "question_name", "question_type",
                     "server", "created")

read_new_questions = function(file = registry_file) {
  if (!file.exists(file)) {
    return(as.data.frame(setNames(replicate(length(registry_columns), character(0),
                                            simplify = FALSE), registry_columns)))
  }
  read.csv(file, colClasses = "character", na.strings = "", encoding = "UTF-8")
}

# a question object, as helper-04 matches and creates them, from a target row
target_question = function(r) {
  opts = NULL
  if (!blank(r$options)) {
    labs = trimws(strsplit(r$options, ";", fixed = TRUE)[[1]])
    labs = labs[nzchar(labs)]
    opts = data.frame(value_code = as.character(seq_along(labs)),
                      value_desc = paste0(toupper(substr(labs, 1, 1)), substring(labs, 2)),
                      value_isother = as.integer(tolower(labs) == "other"),
                      value_isna = 0L, stringsAsFactors = FALSE)
  }
  code = tolower(gsub("[^A-Za-z0-9]", "", r$question_name))
  list(code = code, code_raw = code, name = r$question_name, dtype = as.integer(r$dtype),
       text = if (r$dtype == 9) r$question_name else r$question_desc,
       posstm = r$posstm, negstm = r$negstm, perfstmt = NA,
       quantitative = r$quantitative == 1, tied = FALSE, notobserved = FALSE,
       required = FALSE, options = opts, use_id = NA, forms = r$form)
}

# Library ids for the new questions of several protocols. Uses, in order, the
# registry file, an exact match in the library, and else creates the question
# (dry run: only says it would). Returns a named vector key -> question_id
resolve_new_questions = function(cm, targets, owner, server, category = "tricot protocols",
                                 lang = "en", file = registry_file, max_chars = 120) {
  rows = do.call(rbind, lapply(targets, function(t) t[is.na(t$question_id), ]))
  if (is.null(rows) || nrow(rows) == 0) return(character(0))
  rows$key = new_key(rows$question_name, rows$question_type, rows$question_desc, rows$options)
  rows = rows[!duplicated(rows$key), ]
  reg = read_new_questions(file)
  reg = reg[reg$server == server, ]
  ids = setNames(reg$question_id[match(rows$key, reg$key)], rows$key)
  todo = rows[is.na(ids), ]
  if (nrow(todo) == 0) return(ids)

  # only the owner's questions are reused: the owner is the only provider of
  # questions to the protocols
  lib = read_library(cm)
  lib = lib[lib$user_name %in% owner, ]
  qs = lapply(seq_len(nrow(todo)), function(i) target_question(todo[i, ]))
  m = match_questions(cm, qs, lib, owner)
  exact = grepl("^matched", m$status) & !grepl("several", m$status)
  ids[todo$key[exact]] = m$question_id[exact]
  new_reg = data.frame(key = todo$key[exact], question_id = m$question_id[exact],
                       question_code = lib$question_code[match(m$question_id[exact],
                                                               lib$question_id)],
                       question_name = todo$question_name[exact],
                       question_type = todo$question_type[exact],
                       server = rep(server, sum(exact)),
                       created = rep("found in the library", sum(exact)),
                       stringsAsFactors = FALSE)

  long = vapply(qs, function(q) max(nchar(c(q$text, q$posstm, q$negstm)), 0, na.rm = TRUE),
                numeric(1))
  if (any(long[!exact] > max_chars)) {
    stop("Shorten these question texts to ", max_chars, " characters: ",
         paste(todo$question_name[!exact & long > max_chars], collapse = ", "), call. = FALSE)
  }

  category_id = NA
  if (any(!exact)) {
    cats = cm_records(cm$get("readCategoriesOfQuestions"), c("qstgroups_id", "qstgroups_name"))
    category_id = cats$qstgroups_id[cats$qstgroups_name == category][1]
    if (is.na(category_id)) {
      res = cm$post("createCategoryOfQuestions", list(qstgroups_name = category))
      category_id = if (cm$dry_run) "dry-run" else
        cm_records(res, c("qstgroups_id", "qstgroups_name"))$qstgroups_id[1]
    }
  }
  taken = tolower(lib$question_code)
  for (i in which(!exact)) {
    q = qs[[i]]
    code = unique_code(q$code, taken)
    taken = c(taken, code)
    id = create_question(cm, q, code, category_id, lang)
    ids[todo$key[i]] = id
    if (!cm$dry_run) {
      new_reg = rbind(new_reg, data.frame(key = todo$key[i], question_id = id,
                                          question_code = code, question_name = q$name,
                                          question_type = todo$question_type[i],
                                          server = server, created = format(Sys.Date()),
                                          stringsAsFactors = FALSE))
    }
  }
  if (!cm$dry_run && nrow(new_reg) > 0) {
    all = rbind(read_new_questions(file), new_reg[, registry_columns])
    write.csv(all[!duplicated(all[, c("key", "server")]), ], file, row.names = FALSE,
              na = "", fileEncoding = "UTF-8")
  }
  ids
}

# create one library question with its options and statements; returns its id
create_question = function(cm, q, code, category_id, lang = "en") {
  # question_lang is required although the 2021 API docs leave it out. The
  # flags apply to some types only, and ClimMob rejects them elsewhere
  body = list(question_code = code, question_name = substr(q$name, 1, 120),
              question_desc = if (blank(q$text)) "-" else q$text,
              question_dtype = q$dtype, qstgroups_id = category_id,
              question_requiredvalue = as.integer(q$required), question_lang = lang)
  if (q$dtype == 9) {
    body$question_tied = 0
    body$question_notobserved = 0
  }
  if (!q$dtype %in% c(9, 10) && q$quantitative) body$question_quantitative = 1
  res = cm$post("createQuestion", body)
  if (cm$dry_run) return(paste0("new:", code))
  made = cm_records(res, c("question_id", "question_code"))
  id = made$question_id[made$question_code == code][1]
  if (is.na(id)) {
    lib = read_library(cm)
    id = lib$question_id[lib$question_code == code][1]
  }
  if (is.na(id)) stop("Created question ", code, " but cannot find its id", call. = FALSE)
  if (!is.null(q$options)) {
    for (j in seq_len(nrow(q$options))) {
      cm$post("addQuestionValues", list(question_id = id,
                                        value_code = q$options$value_code[j],
                                        value_desc = q$options$value_desc[j],
                                        value_isna = q$options$value_isna[j],
                                        value_isother = q$options$value_isother[j]))
    }
  }
  if (q$dtype == 9) {
    cm$post("updateQuestionCharacteristics", list(question_id = id,
                                                  question_posstm = q$posstm,
                                                  question_negstm = q$negstm))
  }
  id
}

# ---------------------------------------------------------------------------
# 5. Apply, check and record
# ---------------------------------------------------------------------------

# the JSON that orders a whole form: every group and every question
order_json = function(groups, children) {
  items = vapply(seq_along(groups), function(i) {
    kids = children[[i]]
    inner = if (length(kids)) paste0('{"type":"question","id":"QST', kids, '"}',
                                     collapse = ",") else ""
    paste0('{"type":"group","id":"GRP', groups[i], '","children":[', inner, "]}")
  }, character(1))
  paste0("[", paste(items, collapse = ","), "]")
}

# Turns the live template into the target, form by form: create moments and
# groups, add questions, remove questions, order the form (which also moves
# questions between groups), delete emptied groups, then remove moments the
# protocol does not have. Every call is logged; a refused call stops nothing
# else. new_ids maps new_key() to library ids
apply_plan = function(cm, project_cod, owner, target, plan, new_ids, user_names) {
  log = list()
  note = function(step, what, result) {
    log[[length(log) + 1]] <<- data.frame(time = format(Sys.time()), step = step,
                                          target = what, result = result,
                                          stringsAsFactors = FALSE)
  }
  try_post = function(endpoint, body) {
    tryCatch({ cm$post(endpoint, body); if (cm$dry_run) "dry run" else "done" },
             error = function(e) paste("refused:", conditionMessage(e)))
  }
  base = list(project_cod = project_cod, user_owner = owner)
  target$question_id[is.na(target$question_id)] = unname(new_ids[new_key(
    target$question_name, target$question_type, target$question_desc,
    target$options)])[is.na(target$question_id)]

  for (i in which(plan$forms$action != "remove")) {
    f = plan$forms[i, ]
    is_reg = f$form_type == "registration"
    ass_cod = f$ass_cod
    if (f$action == "create") {
      res = try_post("createAssessment", c(base, list(ass_desc = f$form, ass_days = f$ass_days,
                                                      ass_final = f$ass_final)))
      note("createAssessment", f$form, res)
      if (cm$dry_run) ass_cod = paste0("dry-", i) else {
        ass = cm_records(cm$get("readProjectAssessments", project_cod = project_cod,
                                user_owner = owner), c("ass_cod", "ass_desc"))
        ass_cod = ass$ass_cod[same_name(ass$ass_desc, f$form)][1]
        if (is.na(ass_cod)) { note("createAssessment", f$form, "not found after creation"); next }
      }
    }
    if (f$action == "set order") {
      res = try_post("updateProjectAssessment", c(base, list(ass_cod = ass_cod, ass_desc = f$form,
                                                             ass_days = f$ass_days)))
      note("updateProjectAssessment", paste(f$form, "order", f$ass_days), res)
    }
    fb = if (is_reg) base else c(base, list(ass_cod = ass_cod))

    tq = target[target$form == f$form, ]
    # ClimMob answers a new group with its record; its section_id is the group
    # code. Kept in case the form read below does not list an empty group
    made = character(0)
    for (g in plan$groups$group[plan$groups$form == f$form & plan$groups$action == "create"]) {
      endpoint = if (is_reg) "createRegistryGroup" else "createAssessmentGroup"
      res = tryCatch(cm$post(endpoint, c(fb, list(section_name = g, section_content = g))),
                     error = function(e) structure(conditionMessage(e), class = "refused"))
      if (inherits(res, "refused")) {
        note(endpoint, paste(f$form, "group", g), paste("refused:", res))
      } else {
        if (is.list(res) && !is.null(res$section_id)) made[g] = as.character(res$section_id)
        note(endpoint, paste(f$form, "group", g), if (cm$dry_run) "dry run" else
          paste("done, group code", if (is.na(made[g])) "not returned" else made[g]))
      }
    }
    live = if (cm$dry_run) NULL else read_live_form(cm, project_cod, owner,
                                                    if (is_reg) NA else ass_cod)
    sec = function(g) {
      if (cm$dry_run) return(paste0("dry-", g))
      id = live$section_id[live$section_name == g][1]
      if (is.na(id) && g %in% names(made)) id = made[[g]]
      id
    }

    pq = plan$questions[plan$questions$form == f$form, ]
    for (k in which(pq$action %in% c("add", "create"))) {
      id = tq$question_id[tq$position == pq$position[k]]
      if (is.na(id)) { note("add", pq$question_name[k], "no library id"); next }
      if (is.na(sec(pq$group[k]))) {
        note("add", paste(f$form, pq$question_name[k]),
             paste("not sent: no code for group", pq$group[k]))
        next
      }
      res = try_post(if (is_reg) "addQuestionToGroupRegistry" else "addQuestionToGroupAssessment",
                     c(fb, list(group_cod = sec(pq$group[k]), question_id = id,
                                question_user_name = user_names(id))))
      note("add", paste(f$form, pq$question_name[k]), res)
    }
    for (k in which(pq$action == "remove")) {
      g = if (cm$dry_run) paste0("dry-", pq$group[k]) else
        live$section_id[live$question_id %in% pq$question_id[k]][1]
      res = try_post(if (is_reg) "deleteQuestionFromGroupRegistry" else
        "deleteQuestionFromGroupAssessment",
        c(fb, list(group_cod = g, question_id = pq$question_id[k],
                   question_user_name = user_names(pq$question_id[k]))))
      note("remove", paste(f$form, pq$question_name[k]), res)
    }

    # order: the protocol's groups in its order, each with its questions;
    # questions ClimMob requires stay first in their group; emptied groups last
    if (!cm$dry_run) live = read_live_form(cm, project_cod, owner, if (is_reg) NA else ass_cod)
    tg = unique(tq$group)
    req = pq[pq$action == "keep, required by ClimMob", ]
    kids = lapply(tg, function(g) {
      ids = c(req$question_id[req$group == g], tq$question_id[tq$group == g])
      ids = ids[!is.na(ids)]
      if (!cm$dry_run) ids = ids[ids %in% live$question_id]
      unique(ids)
    })
    old = plan$groups$group[plan$groups$form == f$form & plan$groups$action == "remove"]
    gids = vapply(c(tg, old), sec, character(1))
    if (!cm$dry_run) {
      # anything still in the form and not placed yet goes to the end of the
      # first group, so the order lists every question as ClimMob asks
      left = setdiff(live$question_id[!is.na(live$question_id)], unlist(kids))
      if (length(left)) kids[[1]] = c(kids[[1]], left)
    }
    kids = c(kids, rep(list(character(0)), length(old)))
    res = try_post(if (is_reg) "orderRegistryQuestions" else "orderAssessmentQuestions",
                   c(fb, list(order = order_json(gids, kids))))
    note("order", f$form, res)
    for (g in old) {
      res = try_post(if (is_reg) "deleteRegistryGroup" else "deleteAssessmentGroup",
                     c(fb, list(group_cod = sec(g))))
      note("deleteGroup", paste(f$form, "group", g), res)
    }
  }

  for (i in which(plan$forms$action == "remove")) {
    res = try_post("deleteProjectAssessment", c(base, list(ass_cod = plan$forms$ass_cod[i])))
    note("deleteProjectAssessment", plan$forms$form[i], res)
  }
  do.call(rbind, log)
}

# Compares the template after the sync with the target. Returns one row per
# form: whether its questions, in order and by group, are those of the protocol
verify_sync = function(live, target, new_ids, automatic = character(0)) {
  target$question_id[is.na(target$question_id)] = unname(new_ids[new_key(
    target$question_name, target$question_type, target$question_desc,
    target$options)])[is.na(target$question_id)]
  forms = unique(target$form)
  out = lapply(forms, function(f) {
    lf = live$forms$form[same_name(live$forms$form, f)][1]
    lq = live$questions[live$questions$form %in% lf & !is.na(live$questions$question_id), ]
    lq = lq[!(lq$required == 1 | lq$question_id %in% automatic) |
              lq$question_id %in% target$question_id, ]
    tq = target[target$form == f, ]
    ok_q = identical(as.character(lq$question_id), as.character(tq$question_id))
    ok_g = ok_q && identical(as.character(lq$section_name), as.character(tq$group))
    days = live$forms$ass_days[same_name(live$forms$form, f)][1]
    ok_d = tq$form_type[1] == "registration" || identical(as.character(days),
                                                          as.character(tq$ass_days[1]))
    data.frame(form = f, in_climmob = !is.na(lf), order_match = ok_d, questions_match = ok_q,
               groups_match = ok_g,
               missing = paste(setdiff(tq$question_name[!tq$question_id %in% lq$question_id], NA),
                               collapse = "; "),
               extra = paste(lq$question_name[!lq$question_id %in% tq$question_id],
                             collapse = "; "), stringsAsFactors = FALSE)
  })
  do.call(rbind, out)
}

# The plan reduced to what the live run did, from its log: an action whose
# call was refused or not sent becomes "not applied"
applied_plan = function(plan, log) {
  done = function(step) log$target[log$step %in% step & grepl("^done", log$result)]
  q = plan$questions
  f = plan$forms
  qkey = paste(q$form, q$question_name)
  ok = (q$action %in% c("add", "create") & qkey %in% done("add")) |
    (q$action == "remove" & qkey %in% done("remove")) |
    (q$action == "removed with its moment" & q$form %in% done("deleteProjectAssessment")) |
    (q$action == "move" & q$form %in% done("order")) |
    !q$action %in% c("add", "create", "remove", "removed with its moment", "move")
  q$action[!ok] = "not applied"
  fok = (f$action == "create" & f$form %in% done("createAssessment")) |
    (f$action == "remove" & f$form %in% done("deleteProjectAssessment")) |
    (f$action == "set order" & paste(f$form, "order", f$ass_days) %in%
       done("updateProjectAssessment")) |
    f$action == "keep"
  f$action[!fok] = "not applied"
  plan$questions = q
  plan$forms = f
  plan
}

# a changelog entry in Markdown. With the log of a live run, it records only
# what ClimMob accepted
changelog_entry = function(protocol_id, project_cod, server, plan, applied = FALSE,
                           date = format(Sys.time(), "%Y-%m-%d %H:%M"), log = NULL) {
  refused = 0
  if (!is.null(log)) {
    refused = sum(!grepl("^done|^dry run", log$result))
    plan = applied_plan(plan, log)
  }
  q = plan$questions
  f = plan$forms
  list_of = function(x) if (length(x)) paste0("  - ", x) else "  - none"
  n = plan_counts(plan)
  c(paste0("## ClimMob template ", date, if (!applied) " (plan, not applied)" else ""),
    "",
    paste0("Template `", project_cod, "` on server `", server, "`, synced with this protocol by ",
           "`script/02-sync-templates.R`."),
    "",
    paste0("- Moments created: ", n[["moments_created"]], ". Reordered: ",
           n[["moments_reordered"]], ". Removed: ", n[["moments_removed"]], "."),
    paste0("- Questions added: ", n[["questions_added"]], " (", n[["questions_created"]],
           " new in the library). Moved: ", n[["questions_moved"]], ". Removed: ",
           n[["questions_removed"]], "."),
    "- Added",
    list_of(unique(paste0(q$question_name, " (", q$form, ")")[q$action %in% c("add", "create")])),
    "- Removed",
    list_of(unique(paste0(q$question_name, " (", q$form, ")")[
      q$action %in% c("remove", "removed with its moment")])),
    if (any(f$action == "create")) c("- New moments", list_of(f$form[f$action == "create"])),
    if (any(f$action == "remove")) c("- Removed moments", list_of(f$form[f$action == "remove"])),
    if (any(q$action == "add in the platform")) c(
      "- To add in the platform (the API cannot add rankings or comparisons to the registration form)",
      list_of(unique(paste0(q$question_name, " (", q$form, ", group ", q$group, ")")[
        q$action == "add in the platform"]))),
    if (!is.null(log) && any(log$step == "updateProject" & grepl("^done", log$result)))
      paste0("- Profile fields set: ", log$target[log$step == "updateProject"][1], "."),
    if (refused > 0) paste0("- Calls refused or not sent: ", refused, ". They are not listed ",
                            "above; see `sync/", protocol_id, "/log.csv` and run the sync again."),
    if (any(nzchar(f$note) & f$action %in% c("keep", "set order"))) c("- To set in ClimMob",
      list_of(paste0(f$form, ", ", f$note)[nzchar(f$note) & f$action %in% c("keep", "set order")])),
    "")
}

# adds an entry under the title of protocols/<id>/CHANGELOG.md, replacing an
# entry with the same heading (same day and minute)
append_changelog = function(protocol_id, entry) {
  file = file.path("protocols", protocol_id, "CHANGELOG.md")
  old = if (file.exists(file)) readLines(file, encoding = "UTF-8") else "# Changelog"
  head = old[1]
  body = old[-1]
  start = which(body == entry[1])
  if (length(start)) {
    nxt = which(grepl("^## ", body) & seq_along(body) > start[1])
    end = if (length(nxt)) nxt[1] - 1 else length(body)
    body = body[-(start[1]:end)]
  }
  while (length(body) && !nzchar(body[1])) body = body[-1]
  writeLines(c(head, "", entry, body), file, useBytes = TRUE)
  invisible(file)
}

# ---------------------------------------------------------------------------
# 6. The project profile
# ---------------------------------------------------------------------------

# The profile fields the sync keeps in step: the description and keywords come
# from the protocol, the rest from data/climmob-profile.csv by use case. Name,
# coordinator, email, affiliation, languages and the SOP template switch are
# set in the platform and left as they are. Keywords are only added, never
# removed, so project tags set by hand stay
target_profile = function(reg, version, file = "data/climmob-profile.csv") {
  d = read.csv(file, colClasses = "character", na.strings = "")
  d = d[d$use_case == reg$use_case, ]
  if (nrow(d) == 0) stop("No row for use case ", reg$use_case, " in ", file, call. = FALSE)
  crops = strsplit(reg$crop, ";", fixed = TRUE)[[1]]
  use = c("onfarm-testing" = "on-farm testing", "consumer-testing" = "consumer testing",
          core = "on-farm testing")[[reg$use_case]]
  abstract = paste0(
    "Template of the tricot protocol ", reg$protocol_id, " (", reg$title, "), version ",
    version, ". It holds the questions of the protocol, kept in step with it by the ",
    "tricot-protocols sync. Clone it to run a trial and add the questions of your project. ",
    "SOP, questions and the evidence behind each trait at ",
    "https://github.com/AgrDataSci/tricot-protocols/tree/main/protocols/", reg$protocol_id, ".")
  list(project_abstract = abstract,
       tags = unique(c(crops[crops != "all"], "tricot", use, "template")),
       project_cnty = d$country, project_numobs = d$participants,
       project_label_a = d$label_a, project_label_b = d$label_b, project_label_c = d$label_c,
       experiment_site = d$experiment_site, unit_of_analysis = d$unit_of_analysis,
       objective = d$objective)
}

# ClimMob ids of the experiment site, unit of analysis and objective, by name
profile_ids = function(cm, prof) {
  if (is.na(prof$experiment_site)) return(NULL)
  sites = cm_records(cm$get("readListOfExperimentSide"), c("plocation_id", "plocation_name"))
  loc = sites$plocation_id[same_name(sites$plocation_name, prof$experiment_site)][1]
  if (is.na(loc)) stop("No experiment site '", prof$experiment_site, "' in ClimMob. It has: ",
                       paste(sites$plocation_name, collapse = ", "), call. = FALSE)
  units = cm_records(cm$get("readListOfUnitOfAnalysis", plocation_id = loc),
                     c("puoa_id", "puoa_name"))
  unit = units$puoa_id[same_name(units$puoa_name, prof$unit_of_analysis)][1]
  if (is.na(unit)) stop("No unit of analysis '", prof$unit_of_analysis, "' for ",
                        prof$experiment_site, ". ClimMob has: ",
                        paste(units$puoa_name, collapse = ", "), call. = FALSE)
  objs = cm_records(cm$get("readListOfObjectives", plocation_id = loc, puoa_id = unit),
                    c("pobjective_id", "pobjective_name"))
  obj = objs$pobjective_id[same_name(objs$pobjective_name, prof$objective)][1]
  if (is.na(obj)) stop("No objective '", prof$objective, "' for ", prof$experiment_site, " and ",
                       prof$unit_of_analysis, ". ClimMob has: ",
                       paste(objs$pobjective_name, collapse = ", "), call. = FALSE)
  list(project_location = loc, project_unit_of_analysis = unit, project_objectives = obj)
}

# The fields to send to updateProject, as a list with one row per field for
# the plan. ids: profile_ids() or NULL
plan_profile = function(prof, live, ids = NULL) {
  sep = if (!is.na(live$project_tags) && grepl(";", live$project_tags)) ";" else ","
  have = if (is.na(live$project_tags)) character(0) else
    trimws(strsplit(live$project_tags, "[,;]")[[1]])
  have = have[nzchar(have)]
  add = prof$tags[!tolower(prof$tags) %in% tolower(have)]
  want = list(project_abstract = prof$project_abstract,
              project_tags = paste(c(have, add), collapse = sep),
              project_cnty = prof$project_cnty, project_numobs = prof$project_numobs,
              project_label_a = prof$project_label_a, project_label_b = prof$project_label_b,
              project_label_c = prof$project_label_c)
  if (!is.null(ids)) {
    want$project_location = ids$project_location
    want$project_unit_of_analysis = ids$project_unit_of_analysis
  }
  now = vapply(names(want), function(k) if (is.null(live[[k]])) NA_character_ else
    as.character(live[[k]]), character(1))
  rows = data.frame(field = names(want), now = now,
                    target = vapply(want, as.character, character(1)), stringsAsFactors = FALSE)
  rows$action = ifelse(!is.na(rows$now) & rows$now == rows$target, "keep", "set")
  # the objective cannot be read back, so it is sent with the experiment site
  if (!is.null(ids)) {
    rows = rbind(rows, data.frame(field = "project_objectives", now = NA,
                                  target = ids$project_objectives,
                                  action = if (any(rows$action[rows$field %in%
                                    c("project_location", "project_unit_of_analysis")] == "set"))
                                    "set" else "keep", stringsAsFactors = FALSE))
  }
  rows
}

# sends the fields to set in one updateProject call; the site, unit and
# objective go together, as ClimMob asks
apply_profile = function(cm, project_cod, owner, rows) {
  set = rows[rows$action == "set", ]
  if (nrow(set) == 0) return("nothing to set")
  geo = c("project_location", "project_unit_of_analysis", "project_objectives")
  if (any(set$field %in% geo)) set = rbind(set[!set$field %in% geo, ], rows[rows$field %in% geo, ])
  body = c(list(project_cod = project_cod, user_owner = owner),
           setNames(as.list(set$target), set$field))
  if (!is.null(body$project_objectives)) {
    body$project_objectives = I(as.integer(body$project_objectives))
    body$project_location = as.integer(body$project_location)
    body$project_unit_of_analysis = as.integer(body$project_unit_of_analysis)
  }
  tryCatch({ cm$post("updateProject", body, as_json = TRUE)
             if (cm$dry_run) "dry run" else "done" },
           error = function(e) paste("refused:", conditionMessage(e)))
}

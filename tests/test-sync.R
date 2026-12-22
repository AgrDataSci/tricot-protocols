# Tests for script/helper/helper-06-sync.R, with no API and no key
#
# A fake ClimMob server holds templates built from data/surveys-sops-1000farms.csv
# and follows the rules that matter here: it refuses to remove a question
# ClimMob requires, an order that leaves out a group or a question, and the
# deletion of a group that holds a required question. The sync runs against it
# and the result is checked against the protocol.
#
# Run from the repository root: Rscript tests/test-sync.R

source("script/helper/helper-04-climmob-api.R")
source("script/helper/helper-05-template-csv.R")
source("script/helper/helper-06-sync.R")

fails = 0
check = function(ok, what) {
  if (isTRUE(ok)) message("ok   ", what) else { message("FAIL ", what); fails <<- fails + 1 }
}

surveys = read.csv("data/surveys-sops-1000farms.csv", colClasses = "character",
                   na.strings = c("", "NA"), encoding = "UTF-8")

# ---------------------------------------------------------------------------
# A fake server
# ---------------------------------------------------------------------------

fake_server = function(project_cod) {
  s = new.env()
  lib = surveys[!duplicated(surveys$question_id), ]
  s$lib = data.frame(question_id = lib$question_id, question_code = paste0("q", lib$question_id),
                     question_name = lib$question_name, question_desc = lib$question_desc,
                     question_dtype = ifelse(lib$question_id == "162", "7",
                                             ifelse(!is.na(lib$question_posstm), "9", "1")),
                     question_posstm = lib$question_posstm, question_negstm = lib$question_negstm,
                     question_perfstmt = NA, user_name = "bioversity", question_sensitive = "0",
                     stringsAsFactors = FALSE)
  # every form in one old group, as many templates are
  x = surveys[surveys$project_code == project_cod, ]
  forms = unique(x$form)
  k = seq_along(forms[-1])
  s$forms = data.frame(ass_cod = c(NA, if (length(k)) paste0("a", k)), form = forms,
                       ass_days = c(NA, k * 30),
                       ass_final = c(NA, rep("0", length(forms) - 1)), stringsAsFactors = FALSE)
  s$next_id = 1
  s$groups = data.frame(section_id = character(0), ass_cod = character(0),
                        section_name = character(0), section_order = numeric(0))
  s$rows = data.frame(section_id = character(0), question_id = character(0),
                      question_order = numeric(0), stringsAsFactors = FALSE)
  for (i in seq_along(forms)) {
    gid = paste0("g", s$next_id); s$next_id = s$next_id + 1
    s$groups = rbind(s$groups, data.frame(section_id = gid, ass_cod = s$forms$ass_cod[i],
                                          section_name = "Old group", section_order = 1))
    q = unique(x$question_id[x$form == forms[i]])
    s$rows = rbind(s$rows, data.frame(section_id = gid, question_id = q,
                                      question_order = seq_along(q)))
  }
  s$calls = character(0)
  s$profile = list(project_name = "Old name", project_abstract = "Old", project_tags = "AVISA,BMGF",
                   project_cnty = "FR", project_numobs = "100000", project_label_a = "A",
                   project_label_b = "B", project_label_c = "C")
  s
}

required_ids = c("162", "2290")
same_form = function(a, b) (is.na(a) & is.na(b)) | (!is.na(a) & !is.na(b) & a == b)

fake_client = function(s, project_cod) {
  form_rows = function(ass_cod) {
    g = s$groups[same_form(s$groups$ass_cod, ass_cod), ]
    out = list()
    for (k in seq_len(nrow(g))) {
      r = s$rows[s$rows$section_id == g$section_id[k], ]
      r = r[order(r$question_order), ]
      if (nrow(r) == 0) {
        out[[length(out) + 1]] = list(section_id = g$section_id[k],
                                      section_name = g$section_name[k],
                                      section_order = g$section_order[k])
      }
      for (j in seq_len(nrow(r))) {
        req = if (r$question_id[j] %in% required_ids) "1" else "0"
        out[[length(out) + 1]] = list(
          section_id = g$section_id[k], section_name = g$section_name[k],
          section_order = g$section_order[k], question_id = r$question_id[j],
          question_order = r$question_order[j],
          question_name = s$lib$question_name[match(r$question_id[j], s$lib$question_id)],
          user_name = "bioversity", question_reqinreg = req, question_reqinasses = req)
      }
    }
    out
  }
  records = function(df) lapply(seq_len(nrow(df)), function(i) as.list(df[i, , drop = FALSE]))
  get = function(endpoint, ...) {
    a = list(...)
    switch(endpoint,
           readQuestions = records(s$lib),
           readProjects = list(c(list(project_cod = project_cod,
                                      owner = list(project_id = "p1", user_name = "bioversity",
                                                   access_type = 1),
                                      project_regstatus = 0), s$profile)),
           readListOfExperimentSide = list(list(plocation_id = 1, plocation_name = "Farm"),
                                           list(plocation_id = 2, plocation_name = "Market")),
           readListOfUnitOfAnalysis = list(list(puoa_id = 4, puoa_name = "Genotype")),
           readListOfObjectives = list(list(pobjective_id = 7,
                                            pobjective_name = "On-farm verification")),
           readProjectAssessments = {
             f = s$forms[!is.na(s$forms$ass_cod), ]
             lapply(seq_len(nrow(f)), function(i) list(ass_cod = f$ass_cod[i], ass_desc = f$form[i],
                                                      ass_days = f$ass_days[i],
                                                      ass_final = f$ass_final[i]))
           },
           # as ClimMob does, the registration comes wrapped
           readProjectRegistry = list(data = form_rows(NA), finalCloseQst = TRUE),
           readProjectAssessmentStructure = form_rows(a$ass_cod),
           readQuestionValues = list(),
           readCategoriesOfQuestions = list(list(qstgroups_id = "1",
                                                 qstgroups_name = "tricot protocols")),
           stop("fake server has no GET ", endpoint))
  }
  refuse = function(msg) stop("ClimMob returned HTTP 401: ", msg, call. = FALSE)
  post = function(endpoint, body, as_json = FALSE) {
    s$calls = c(s$calls, endpoint)
    ass = if (is.null(body$ass_cod)) NA else body$ass_cod
    switch(endpoint,
      createQuestion = {
        id = as.character(90000 + nrow(s$lib))
        s$lib = rbind(s$lib, data.frame(question_id = id, question_code = body$question_code,
                                        question_name = body$question_name,
                                        question_desc = body$question_desc,
                                        question_dtype = as.character(body$question_dtype),
                                        question_posstm = NA, question_negstm = NA,
                                        question_perfstmt = NA, user_name = "bioversity",
                                        question_sensitive = "0"))
        list(question_id = id, question_code = body$question_code)
      },
      addQuestionValues = , updateQuestionCharacteristics = , createCategoryOfQuestions = NULL,
      updateProject = {
        if (!is.null(body$project_location) &&
            (is.null(body$project_unit_of_analysis) || is.null(body$project_objectives))) {
          refuse("To modify project_location, the parameters are required")
        }
        if (!is.null(body$project_objectives) && !isTRUE(as_json)) {
          refuse("project_objectives should be in list format.")
        }
        for (k in setdiff(names(body), c("project_cod", "user_owner", "project_objectives"))) {
          s$profile[[k]] = as.character(body[[k]])
        }
        NULL
      },
      createAssessment = {
        id = paste0("a", s$next_id); s$next_id = s$next_id + 1
        s$forms = rbind(s$forms, data.frame(ass_cod = id, form = body$ass_desc,
                                            ass_days = body$ass_days, ass_final = body$ass_final))
        NULL
      },
      updateProjectAssessment = {
        s$forms$ass_days[same_form(s$forms$ass_cod, body$ass_cod)] = body$ass_days
        NULL
      },
      createRegistryGroup = , createAssessmentGroup = {
        id = paste0("g", s$next_id); s$next_id = s$next_id + 1
        n = sum(same_form(s$groups$ass_cod, ass))
        s$groups = rbind(s$groups, data.frame(section_id = id, ass_cod = ass,
                                              section_name = body$section_name,
                                              section_order = n + 1))
        list(section_id = id)
      },
      addQuestionToGroupRegistry = , addQuestionToGroupAssessment = {
        here = s$groups$section_id[same_form(s$groups$ass_cod, ass)]
        if (body$question_id %in% s$rows$question_id[s$rows$section_id %in% here]) {
          refuse("The question is already in the form")
        }
        n = sum(s$rows$section_id == body$group_cod)
        s$rows = rbind(s$rows, data.frame(section_id = body$group_cod,
                                          question_id = body$question_id,
                                          question_order = n + 1))
        NULL
      },
      deleteQuestionFromGroupRegistry = , deleteQuestionFromGroupAssessment = {
        if (body$question_id %in% required_ids) refuse("required during registration")
        s$rows = s$rows[!(s$rows$section_id == body$group_cod &
                            s$rows$question_id == body$question_id), ]
        NULL
      },
      orderRegistryQuestions = , orderAssessmentQuestions = {
        o = jsonlite::fromJSON(body$order, simplifyVector = FALSE)
        gids = vapply(o, function(x) sub("GRP", "", x$id), "")
        qids = unlist(lapply(o, function(x) vapply(x$children, function(y) sub("QST", "", y$id), "")))
        here = s$groups$section_id[same_form(s$groups$ass_cod, ass)]
        if (!setequal(gids, here)) refuse("You are ordering groups that are not part of the form")
        if (!setequal(qids, s$rows$question_id[s$rows$section_id %in% here]) ||
            anyDuplicated(qids)) {
          refuse("You are ordering questions that are not part of the form")
        }
        s$rows = s$rows[!s$rows$section_id %in% here, ]
        pos = 0
        for (k in seq_along(o)) {
          s$groups$section_order[s$groups$section_id == gids[k]] = k
          for (y in o[[k]]$children) {
            pos = pos + 1
            s$rows = rbind(s$rows, data.frame(section_id = gids[k], question_id = sub("QST", "", y$id),
                                              question_order = pos))
          }
        }
        NULL
      },
      deleteRegistryGroup = , deleteAssessmentGroup = {
        if (any(s$rows$question_id[s$rows$section_id == body$group_cod] %in% required_ids)) {
          refuse("the group contains questions required for the registration")
        }
        s$rows = s$rows[s$rows$section_id != body$group_cod, ]
        s$groups = s$groups[s$groups$section_id != body$group_cod, ]
        NULL
      },
      deleteProjectAssessment = {
        g = s$groups$section_id[same_form(s$groups$ass_cod, body$ass_cod)]
        s$rows = s$rows[!s$rows$section_id %in% g, ]
        s$groups = s$groups[!s$groups$section_id %in% g, ]
        s$forms = s$forms[!same_form(s$forms$ass_cod, body$ass_cod), ]
        NULL
      },
      stop("fake server has no POST ", endpoint))
  }
  list(get = get, post = post, dry_run = FALSE, server = "fake")
}

# ---------------------------------------------------------------------------
# Every linked protocol builds a target
# ---------------------------------------------------------------------------

registry = read.csv("protocols.csv", colClasses = "character", na.strings = "", encoding = "UTF-8")
linked = registry[!is.na(registry$climmob_project_code), ]
targets = lapply(linked$protocol_id, function(p) tryCatch(target_template(p), error = function(e) e))
names(targets) = linked$protocol_id
check(!any(vapply(targets, inherits, logical(1), "error")), "every linked protocol builds a target")
check(all(vapply(targets, function(t) {
  d = as.integer(unique(t[t$form_type == "assessment", c("form", "ass_days")])$ass_days)
  socio = grepl("socio-economic", unique(t$form[t$form_type == "assessment"]), ignore.case = TRUE)
  all(d[socio] == 0) && identical(d[!socio], seq_len(sum(!socio)))
}, logical(1))), "moments are ordered 0 for socio-economic, then 1, 2, 3")
check(all(vapply(targets, function(t) !any(t$form_type == "assessment") ||
                   sum(unique(t[, c("form", "ass_final")])$ass_final %in% 1) == 1, logical(1))),
      "every protocol with moments has one final moment")
r = target_template("rice-onfarm-testing")
check(identical(r$posstm[r$question_name == "Yield"][1], "Which option had the highest yield?") ||
        grepl("^Which", r$posstm[r$question_name == "Yield"][1]),
      "a ranked trait splits into best and worst statements")

# a question of another account is blocked: bioversity is the only provider
s0 = fake_server("riceoft")
s0$lib$user_name[s0$lib$question_id == "199"] = "someone-else"
cm0 = fake_client(s0, "riceoft")
lib0 = read_library(cm0)
p0 = plan_sync(target_template("rice-onfarm-testing"), read_live(cm0, "riceoft", "bioversity"),
               automatic = "162", library = lib0$question_id[lib0$user_name == "bioversity"])
check(any(p0$questions$action == "not an owner question" & p0$questions$question_id == "199"),
      "a question of another account is flagged")

check(identical(read_projects(fake_client(fake_server("riceoft"), "riceoft"))$owner, "bioversity"),
      "the owner is read from ClimMob's nested owner record")

# ---------------------------------------------------------------------------
# A full sync against the fake server
# ---------------------------------------------------------------------------

for (p in c("maize-onfarm-testing", "peachpalm-onfarm-testing", "rice-onfarm-testing")) {
  code = linked$climmob_project_code[linked$protocol_id == p]
  s = fake_server(code)
  cm = fake_client(s, code)
  target = target_template(p)
  lib = read_library(cm)
  live = read_live(cm, code, "bioversity")
  # ids the fake library lacks are created as new questions in this test
  target$question_id[!target$question_id %in% lib$question_id] = NA
  plan = plan_sync(target, live, automatic = "162", library = lib$question_id)

  reg_file = tempfile(fileext = ".csv")
  ids = resolve_new_questions(cm, list(target), "bioversity", "fake", file = reg_file)
  check(all(!is.na(ids)) && all(!grepl("^new:", ids)), paste(p, "new questions get library ids"))
  ids2 = resolve_new_questions(cm, list(target), "bioversity", "fake", file = reg_file)
  check(identical(ids, ids2), paste(p, "new questions are created once"))

  log = apply_plan(cm, code, "bioversity", target, plan, ids,
                   function(id) rep("bioversity", length(id)))
  refused = log[grepl("^refused", log$result), ]
  check(nrow(refused) == 0, paste(p, "no call refused",
                                  if (nrow(refused)) paste(refused$step, refused$result)))
  after = read_live(cm, code, "bioversity")
  v = verify_sync(after, target, ids, automatic = "162")
  check(all(v$in_climmob & v$order_match & v$questions_match & v$groups_match),
        paste(p, "template matches the protocol after the sync"))
  if (!all(v$questions_match)) print(v[!v$questions_match, ])
  check(!"Old group" %in% after$questions$section_name, paste(p, "old groups are removed"))

  # a second run has nothing left to do
  target2 = target
  target2$question_id[is.na(target2$question_id)] = unname(ids[new_key(
    target2$question_name, target2$question_type, target2$question_desc,
    target2$options)])[is.na(target2$question_id)]
  again = plan_sync(target2, after, automatic = "162")
  n = plan_counts(again)
  check(sum(n) == 0 && !any(again$groups$action != "keep"), paste(p, "a second run plans nothing"))

  entry = changelog_entry(p, code, "fake", plan, applied = TRUE, log = log)
  check(grepl("^## ClimMob template", entry[1]) && !any(grepl("refused", entry)),
        paste(p, "changelog entry"))
  # a refused call is counted and not listed as done
  log2 = log
  first = which(log2$result == "done")[1]
  log2$result[first] = "refused: test"
  e2 = changelog_entry(p, code, "fake", plan, applied = TRUE, log = log2)
  check(any(grepl("Calls refused or not sent: 1", e2)), paste(p, "changelog counts a refused call"))
}

# rankings and comparisons of a consumer registration are left for the platform
tc = target_template("rice-consumer-testing")
s1 = fake_server("ricecon")
pc = plan_sync(tc, read_live(fake_client(s1, "ricecon"), "ricecon", "bioversity"),
               automatic = "162", dtypes = c("5525" = "9", "5809" = "10", "1548" = "3"))
check(all(c("5525", "5809") %in% pc$questions$question_id[pc$questions$action == "add in the platform"]) &&
        !"1548" %in% pc$questions$question_id[pc$questions$action == "add in the platform"],
      "registration rankings and comparisons are listed to add in the platform")

# ---------------------------------------------------------------------------
# The project profile
# ---------------------------------------------------------------------------

s = fake_server("cowpea")
cm = fake_client(s, "cowpea")
reg = linked[linked$protocol_id == "cowpea-onfarm-testing", ]
prof = target_profile(reg, reg$version)
ids = profile_ids(cm, prof)
check(identical(unlist(ids), c(project_location = "1", project_unit_of_analysis = "4",
                               project_objectives = "7")),
      "profile ids are found by name")
rows = plan_profile(prof, read_projects(cm)[1, ], ids)
check(all(c("project_abstract", "project_tags", "project_location") %in% rows$field[rows$action == "set"]),
      "profile plans the fields to set")
check(grepl("AVISA", rows$target[rows$field == "project_tags"]) &&
        grepl("cowpea", rows$target[rows$field == "project_tags"]),
      "keywords set by hand are kept and the protocol's added")
check(apply_profile(cm, "cowpea", "bioversity", rows) == "done", "profile is applied")
rows2 = plan_profile(prof, read_projects(cm)[1, ], ids)
check(all(rows2$action[rows2$field != "project_objectives"] == "keep"),
      "a second plan of the profile has nothing to set")

if (fails > 0) stop(fails, " tests failed")
message("All tests passed")

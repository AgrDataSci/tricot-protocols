# Probe whether the ClimMob API can remove and reorder questions in a form
#
# The sync between the protocols and their ClimMob templates needs to remove
# questions from a form and change their order. These calls exist in ClimMob
# (see its source, mrbotcr/py3ClimMob, views/Api/projectRegistry.py and
# projectAssessments.py) but were never tested from R. This script tests them
# on one project and puts the form back as it was:
#
#   1. reads the registration form and the first data collection moment, and
#      saves them to probe/<project>-before.csv
#   2. removes one question that is not required, checks it is gone, adds it
#      back to the same group, and checks it is there again
#   3. swaps two questions of one group, checks the new order, then sends the
#      original order and checks the form is back as it was
#
# Endpoints and fields, from the ClimMob source
#   deleteQuestionFromGroupRegistry    project_cod, user_owner, group_cod,
#                                      question_id, question_user_name
#   deleteQuestionFromGroupAssessment  the same, plus ass_cod
#   orderRegistryQuestions             project_cod, user_owner, order
#   orderAssessmentQuestions           project_cod, user_owner, ass_cod, order
# where order is a JSON list of groups, each with its questions:
#   [{"type":"group","id":"GRP<section_id>","children":[{"type":"question","id":"QST<question_id>"}]}]
# ClimMob refuses these calls once registration or data collection has
# started, and refuses to remove questions it requires.
#
# Run with dry_run = TRUE first: it reads the forms, chooses the questions and
# prints the calls without changing anything. Then set dry_run = FALSE.
# Requires the ClimMob API key in the CLIMMOB_API_KEY environment variable.

source("script/helper/helper-04-climmob-api.R")

probe = list(
  server = "1000farms",
  owner = "bioversity",
  project_cod = "chocolate",   # Training Template Chocolate; any project with no registrations
  dry_run = TRUE,
  output = "probe"
)

dir.create(probe$output, showWarnings = FALSE)
cm = cm_client(Sys.getenv("CLIMMOB_API_KEY"), probe$server, probe$dry_run)
reader = cm_client(Sys.getenv("CLIMMOB_API_KEY"), probe$server, dry_run = TRUE)  # reads only

fields = c("section_id", "section_name", "section_order", "question_id", "question_order",
           "question_name", "user_name", "question_reqinreg", "question_reqinasses")

# the questions of a form, one row per question, in form order
read_form = function(ass_cod = NULL) {
  res = if (is.null(ass_cod)) {
    reader$get("readProjectRegistry", project_cod = probe$project_cod, user_owner = probe$owner)
  } else {
    reader$get("readProjectAssessmentStructure", project_cod = probe$project_cod,
               user_owner = probe$owner, ass_cod = ass_cod)
  }
  if (is.list(res) && !is.null(res$data)) res = res$data  # the registration comes wrapped
  x = cm_records(res, fields)
  x = x[!is.na(x$question_id) & nzchar(x$question_id), ]
  x[order(as.numeric(x$section_order), as.numeric(x$question_order)), ]
}

order_json = function(x) {
  groups = unique(x$section_id)
  items = vapply(groups, function(g) {
    q = x$question_id[x$section_id == g]
    children = paste0('{"type":"question","id":"QST', q, '"}', collapse = ",")
    paste0('{"type":"group","id":"GRP', g, '","children":[', children, "]}")
  }, character(1))
  paste0("[", paste(items, collapse = ","), "]")
}

log_env = new.env()
log_env$rows = list()
record = function(form, test, outcome) {
  log_env$rows[[length(log_env$rows) + 1]] = data.frame(form = form, test = test, outcome = outcome)
  message(form, " | ", test, " | ", outcome)
}

probe_form = function(label, ass_cod = NULL) {
  is_reg = is.null(ass_cod)
  before = read_form(ass_cod)
  write.csv(before, file.path(probe$output, paste0(probe$project_cod, "-", label, "-before.csv")),
            row.names = FALSE)
  if (nrow(before) == 0) {
    record(label, "read", "the form has no questions")
    return(invisible())
  }
  req = if (is_reg) before$question_reqinreg else before$question_reqinasses
  free = before[is.na(req) | req != "1", ]
  sizes = table(free$section_id)
  g = names(sizes)[sizes >= 2][1]
  if (is.na(g)) {
    record(label, "choose", "no group with two questions ClimMob does not require")
    return(invisible())
  }
  pick = free[free$section_id == g, ][1:2, ]
  base = list(project_cod = probe$project_cod, user_owner = probe$owner)
  if (!is_reg) base$ass_cod = ass_cod

  # remove one question, then add it back to the same group
  q = pick[1, ]
  body = c(base, list(group_cod = g, question_id = q$question_id, question_user_name = q$user_name))
  out = tryCatch({
    cm$post(if (is_reg) "deleteQuestionFromGroupRegistry" else "deleteQuestionFromGroupAssessment", body)
    if (cm$dry_run) "dry run" else if (q$question_id %in% read_form(ass_cod)$question_id) "still in the form" else "removed"
  }, error = function(e) paste("refused:", conditionMessage(e)))
  record(label, paste("remove", q$question_name), out)
  if (out == "removed") {
    back = tryCatch({
      cm$post(if (is_reg) "addQuestionToGroupRegistry" else "addQuestionToGroupAssessment", body)
      if (q$question_id %in% read_form(ass_cod)$question_id) "added back" else "not added back"
    }, error = function(e) paste("refused:", conditionMessage(e)))
    record(label, paste("add back", q$question_name), back)
  }

  # swap two questions, then restore the original order
  now = if (cm$dry_run) before else read_form(ass_cod)
  swapped = now
  i = match(pick$question_id, swapped$question_id)
  if (all(!is.na(i))) swapped[rev(i), ] = swapped[i, ]
  out = tryCatch({
    cm$post(if (is_reg) "orderRegistryQuestions" else "orderAssessmentQuestions",
            c(base, list(order = order_json(swapped))))
    if (cm$dry_run) "dry run" else if (identical(read_form(ass_cod)$question_id, swapped$question_id)) "reordered" else "order unchanged"
  }, error = function(e) paste("refused:", conditionMessage(e)))
  record(label, "swap two questions", out)
  restored = tryCatch({
    cm$post(if (is_reg) "orderRegistryQuestions" else "orderAssessmentQuestions",
            c(base, list(order = order_json(before))))
    if (cm$dry_run) "dry run" else if (identical(read_form(ass_cod)$question_id, before$question_id)) "restored" else "NOT restored: check the form"
  }, error = function(e) paste("refused:", conditionMessage(e)))
  record(label, "restore the original order", restored)
}

probe_form("registration")

ass = cm_records(reader$get("readProjectAssessments", project_cod = probe$project_cod,
                            user_owner = probe$owner), c("ass_cod", "ass_desc"))
if (nrow(ass) > 0) probe_form(gsub("[^A-Za-z0-9]+", "-", ass$ass_desc[1]), ass$ass_cod[1])

results = do.call(rbind, log_env$rows)
write.csv(results, file.path(probe$output, paste0(probe$project_cod, "-results.csv")), row.names = FALSE)
print(results)

# Turn a protocol's ClimMob template into ODK XLSForms
#
# Reads protocols/<protocol_id>/template.csv (written from ClimMob by
# script/03-export-templates.R; format in script/helper/helper-05-template-csv.R)
# and writes one XLSForm per form, registration and each data collection
# moment, to protocols/<protocol_id>/xlsform/. The forms load in ODK Collect,
# KoboToolbox, FormShare or any tool that reads XLSForms, for teams that do
# not run their trial in ClimMob.
#
# How ClimMob questions become ODK questions
#   each ClimMob group     one ODK group shown as one screen (field-list)
#   ranking                two select_one questions among options A, B and C,
#                          best and worst, which must differ ("not observed"
#                          is added where the question allows it)
#   comparison             one select_one (better, worse) for each option
#   asked for each option  the question repeated for options A, B and C
#   select questions       their options as an ODK choice list
#   package code           a barcode question, so the package QR can be scanned
#
# Text is in English, as in the template. Add translations in the XLSForm
# (label::language columns) or in the tool that runs the form.
#
# Only reads files in this repository. Needs the writexl package.

source("script/helper/helper-05-template-csv.R")
library("writexl")

protocol_id = "rice-onfarm-testing"   # a protocol with a template.csv

infile = file.path("protocols", protocol_id, "template.csv")
if (!file.exists(infile)) {
  stop("No ", infile, ". Export it first with script/03-export-templates.R")
}
tpl = read.csv(infile, colClasses = "character", na.strings = "")
outdir = file.path("protocols", protocol_id, "xlsform")
dir.create(outdir, showWarnings = FALSE)

odk_type = c(text = "text", decimal = "decimal", integer = "integer", geopoint = "geopoint",
             date = "date", time = "time", datetime = "dateTime", image = "image",
             audio = "audio", video = "video", barcode = "barcode",
             package = "barcode", participant = "text")

options_abc = c("A", "B", "C")

# a valid, unique ODK name
odk_name = function(x, taken) {
  x = tolower(gsub("[^A-Za-z0-9_]+", "_", x))
  x = gsub("^_+|_+$", "", x)
  if (!nzchar(x) || grepl("^[0-9]", x)) x = paste0("q_", x)
  base = x
  k = 1
  while (x %in% taken) {
    k = k + 1
    x = paste0(base, "_", k)
  }
  x
}

slug = function(x) gsub("^-+|-+$", "", tolower(gsub("[^A-Za-z0-9]+", "-", x)))

for (form in unique(tpl$form)) {
  rows = tpl[tpl$form == form, ]
  survey = list()
  choices = list()
  names_taken = character(0)

  add = function(type, name, label, required = "", relevant = "", constraint = "",
                 constraint_message = "", appearance = "", hint = "") {
    survey[[length(survey) + 1]] <<- data.frame(
      type = type, name = name, label = label, hint = hint, required = required,
      relevant = relevant, constraint = constraint,
      constraint_message = constraint_message, appearance = appearance,
      stringsAsFactors = FALSE)
  }
  add_choices = function(list_name, codes, labels) {
    if (list_name %in% vapply(choices, function(x) x$list_name[1], character(1))) return(invisible())
    choices[[length(choices) + 1]] <<- data.frame(list_name = list_name, name = codes,
                                                  label = labels, stringsAsFactors = FALSE)
  }

  for (g in unique(rows$group)) {
    gname = odk_name(paste0("grp_", g), names_taken)
    names_taken = c(names_taken, gname)
    add("begin_group", gname, g, appearance = "field-list")

    for (i in which(rows$group == g)) {
      q = rows[i, ]
      qtype = q$question_type
      code = if (!blank(q$question_code)) q$question_code else q$question_name
      req = if (as_flag(q$question_required) == 1) "yes" else ""
      label = if (!blank(q$question_desc)) q$question_desc else q$question_name
      hint = if (!blank(q$question_unit)) paste("Unit:", q$question_unit) else ""
      per_option = as_flag(q$question_quantitative) == 1 && !qtype %in% c("ranking", "comparison")

      if (qtype == "ranking") {
        list_name = if (as_flag(q$question_notobserved) == 1) "options_abc_no" else "options_abc"
        if (list_name == "options_abc_no") {
          add_choices(list_name, c(options_abc, "not_observed"),
                      c(paste("Option", options_abc), "Not observed"))
        } else {
          add_choices(list_name, options_abc, paste("Option", options_abc))
        }
        pos = odk_name(paste0(code, "_pos"), names_taken)
        names_taken = c(names_taken, pos)
        neg = odk_name(paste0(code, "_neg"), names_taken)
        names_taken = c(names_taken, neg)
        add(paste("select_one", list_name), pos, q$question_posstm, required = req)
        add(paste("select_one", list_name), neg, q$question_negstm, required = req,
            constraint = paste0(". != ${", pos, "} or . = 'not_observed'"),
            constraint_message = "The best and the worst option must differ")
        next
      }

      if (qtype == "comparison") {
        add_choices("better_worse", c("better", "worse"), c("Better", "Worse"))
        for (o in options_abc) {
          nm = odk_name(paste0(code, "_", tolower(o)), names_taken)
          names_taken = c(names_taken, nm)
          add("select_one better_worse", nm, gsub("\\{\\{option\\}\\}", paste("Option", o), q$question_perfstmt),
              required = req)
        }
        next
      }

      if (qtype %in% c("select_one", "select_multiple")) {
        o = string_to_options(q$options)
        list_name = odk_name(paste0("list_", code), vapply(choices, function(x) x$list_name[1], character(1)))
        if (!is.null(o)) add_choices(list_name, o$value_code, o$value_desc)
        type = paste(qtype, list_name)
      } else {
        type = if (qtype %in% names(odk_type)) odk_type[[qtype]] else "text"
      }

      suffixes = if (per_option) options_abc else ""
      for (o in suffixes) {
        nm = odk_name(if (nzchar(o)) paste0(code, "_", tolower(o)) else code, names_taken)
        names_taken = c(names_taken, nm)
        lab = if (nzchar(o)) paste0(label, " - Option ", o) else label
        add(type, nm, lab, required = req, hint = hint)
      }
    }
    add("end_group", "", "")
  }

  survey = do.call(rbind, survey)
  choices = if (length(choices)) do.call(rbind, choices) else
    data.frame(list_name = character(0), name = character(0), label = character(0))
  settings = data.frame(form_title = paste(protocol_id, form, sep = " - "),
                        form_id = gsub("-", "_", paste(protocol_id, slug(form), sep = "_")),
                        version = format(Sys.Date(), "%Y%m%d"))
  outfile = file.path(outdir, paste0(protocol_id, "-", slug(form), ".xlsx"))
  write_xlsx(list(survey = survey, choices = choices, settings = settings), outfile)
  message("Wrote ", outfile, " (", sum(!survey$type %in% c("begin_group", "end_group")), " questions)")
}

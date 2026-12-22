# Write CITATION.cff from metadata/project-metadata.xlsx
#
# The workbook is the single source of the collection's citation metadata.
# This script writes CITATION.cff, and script/helper/helper-02-parse-metadata-as-json.R
# writes metadata/project-metadata.json (DataCite) and .zenodo.json (read by
# Zenodo when a GitHub release is published). Run both after editing the
# workbook, before a release.

library("readxl")

file = "metadata/project-metadata.xlsx"
metadata = read_excel(file, sheet = "metadata")
authors = read_excel(file, sheet = "authors")
meta = setNames(as.list(metadata$value), metadata$key)

quote_yaml = function(x) paste0('"', gsub('"', '\\\\"', x), '"')

cff = c("cff-version: 1.2.0",
        'message: "If you use these protocols, please cite them as below."',
        paste0("title: ", quote_yaml(meta$title)),
        paste0("version: ", quote_yaml(meta$version)),
        paste0("date-released: ", meta$publication_date),
        if (!is.null(meta$doi)) paste0("doi: ", meta$doi),
        paste0("abstract: ", quote_yaml(meta$description)),
        "authors:")

for (i in seq_len(nrow(authors))) {
  row = authors[i, ]
  affiliations = unname(na.omit(unlist(row[, grepl("^affiliation_", names(row))])))
  cff = c(cff,
          paste0("  - family-names: ", quote_yaml(row$family_name)),
          paste0("    given-names: ", quote_yaml(row$given_name)),
          if (!is.na(row$orcid)) paste0("    orcid: https://orcid.org/", row$orcid),
          paste0("    affiliation: ", quote_yaml(paste(affiliations, collapse = "; "))))
}

cff = c(cff,
        paste0("repository-code: ", meta$github_repo),
        paste0("license: ", toupper(meta$license)),
        "keywords:",
        paste0("  - ", quote_yaml(strsplit(meta$subjects, ";\\s*")[[1]])))

writeLines(cff, "CITATION.cff", useBytes = TRUE)

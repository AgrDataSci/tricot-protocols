# Load required packages
library("readxl")
library("jsonlite")

# Path to your Excel file
file = "metadata/project-metadata.xlsx"

# --- 1. Read sheets ---
metadata = read_excel(file, sheet = "metadata")
authors = read_excel(file, sheet = "authors")
funders = read_excel(file, sheet = "funders")
communities = read_excel(file, sheet = "communities")
dates = read_excel(file, sheet = "dates")

# Check required fields in metadata
required_fields = c("title", "version", "publication_date", "publisher", "description", "language", "resource_type", "license")
missing_fields = setdiff(required_fields, metadata$key)
if (length(missing_fields) > 0) {
  cat("Missing required metadata fields:", paste(missing_fields, collapse = ", "), "\n")
} else {
  cat("All required metadata fields are present.\n")
}

# Check ORCID format
if ("orcid" %in% names(authors)) {
  orcid_invalid = authors[!grepl("^\\d{4}-\\d{4}-\\d{4}-\\d{4}$", authors$orcid), ]
  if (nrow(orcid_invalid) > 0) {
    cat("Invalid ORCID(s):\n")
    print(orcid_invalid[, c("given_name", "family_name", "orcid")])
  } else {
    cat("All ORCIDs are valid.\n")
  }
}

# Check date format
if (!is.null(dates)) {
  bad_dates = dates[!grepl("^\\d{4}-\\d{2}-\\d{2}$", as.character(dates$date)), ]
  if (nrow(bad_dates) > 0) {
    cat("Invalid date format in 'dates' sheet (expected YYYY-MM-DD):\n")
    print(bad_dates)
  } else {
    cat("All dates are in valid format.\n")
  }
}

# Check for missing author names
if (any(is.na(authors$given_name) | is.na(authors$family_name))) {
  cat("Some authors are missing given or family names.\n")
} else {
  cat("All authors have names.\n")
}

cat("Validation complete. You can now proceed to generate the JSON.\n")

# --- 2. Process metadata

# Helper function to extract value from metadata sheet
get_meta = function(key) {
  val = metadata$value[metadata$key == key]
  if (length(val) == 0) return(NULL)
  return(as.character(val))
}

# License from the metadata sheet (SPDX identifier, e.g. mit, cc0-1.0, cc-by-4.0)
licenses = list(
  "mit" = c("MIT License", "https://opensource.org/licenses/MIT"),
  "cc0-1.0" = c("Creative Commons Zero v1.0 Universal", "https://creativecommons.org/publicdomain/zero/1.0/"),
  "cc-by-4.0" = c("Creative Commons Attribution 4.0 International", "https://creativecommons.org/licenses/by/4.0/"),
  "cc-by-sa-4.0" = c("Creative Commons Attribution Share Alike 4.0 International", "https://creativecommons.org/licenses/by-sa/4.0/")
)
license_id = tolower(get_meta("license"))
license_info = licenses[[license_id]]
if (is.null(license_info)) {
  stop("Unknown license '", license_id, "'. Use one of: ", paste(names(licenses), collapse = ", "))
}

# Build DataCite metadata structure
datacite = list(
  titles = list(list(title = get_meta("title"))),
  publisher = get_meta("publisher"),
  publicationYear = substr(get_meta("publication_date"), 1, 4),
  resourceType = list(
    resourceTypeGeneral = tools::toTitleCase(get_meta("resource_type")),
    resourceType = ""
  ),
  descriptions = list(list(description = get_meta("description"), descriptionType = "Abstract")),
  version = get_meta("version"),
  language = get_meta("language"),
  rightsList = list(list(
    rights = license_info[1],
    rightsUri = license_info[2],
    rightsIdentifier = license_id,
    rightsIdentifierScheme = "SPDX"
  )),
  subjects = lapply(strsplit(get_meta("subjects"), ";\\s*")[[1]], function(s) list(subject = s)),
  creators = lapply(seq_len(nrow(authors)), function(i) {
    row = authors[i, ]
    affils = unname(na.omit(unlist(row[ , grepl("^affiliation_", names(row))])))
    list(
      name = paste(row$family_name, row$given_name, sep = ", "),
      nameType = "Personal",
      givenName = row$given_name,
      familyName = row$family_name,
      affiliation = as.list(affils),
      nameIdentifiers = if (is.na(row$orcid)) list() else list(list(
        nameIdentifier = paste0("https://orcid.org/", row$orcid),
        nameIdentifierScheme = "ORCID",
        schemeUri = "https://orcid.org"
      ))
    )
  })
)

# Resource type from the metadata sheet when present (Collection for this record)
if (!is.null(get_meta("resource_type_general"))) {
  datacite$resourceType$resourceTypeGeneral = get_meta("resource_type_general")
}

# The collection lists every published protocol with HasPart, read from the registry
registry = read.csv("protocols.csv", na.strings = "")
parts = na.omit(registry$concept_doi)
related = lapply(parts, function(d) list(relatedIdentifier = d, relatedIdentifierType = "DOI",
                                        relationType = "HasPart"))
# part of maniva, the record of the repository code, and the tricot review paper
if (!is.null(get_meta("part_of"))) {
  related = c(related, list(list(relatedIdentifier = get_meta("part_of"),
                                 relatedIdentifierType = "DOI", relationType = "IsPartOf")))
}
related = c(related, list(list(relatedIdentifier = get_meta("github_repo"),
                               relatedIdentifierType = "URL", relationType = "IsSupplementTo")))
if (!is.null(get_meta("references"))) {
  related = c(related, lapply(strsplit(get_meta("references"), ";\\s*")[[1]], function(d)
    list(relatedIdentifier = d, relatedIdentifierType = "DOI", relationType = "References")))
}
datacite$relatedIdentifiers = related

# Optional: Add dates
if (!is.null(dates)) {
  datacite$dates = lapply(seq_len(nrow(dates)), function(i) {
    row = dates[i, ]
    list(date = as.character(row$date), dateType = tools::toTitleCase(row$type))
  })
}

# Optional: Add fundingReferences
if (!is.null(funders)) {
  datacite$fundingReferences = lapply(seq_len(nrow(funders)), function(i) {
    row = funders[i, ]
    list(
      funderName = row$funder_name,
      funderIdentifier = row$funder_identifier,
      awardTitle = row$grant_title,
      awardNumber = row$grant_number
    )
  })
}

# Write to JSON
write(toJSON(datacite, pretty = TRUE, auto_unbox = TRUE), "metadata/project-metadata.json")

# ---------------------------------------------------------------------------
# .zenodo.json, read by Zenodo when a GitHub release is published. It makes
# the release a new version of the collection record (concept DOI in the
# workbook) with this metadata, rather than with Zenodo's defaults
# ---------------------------------------------------------------------------

relation = c(HasPart = "hasPart", IsPartOf = "isPartOf", IsSupplementTo = "isSupplementTo",
             References = "references")
# the acknowledgement as written in the workbook, else one built from the funders sheet
funding = if (!is.null(get_meta("funding_note"))) get_meta("funding_note") else if (!is.null(funders) && nrow(funders) > 0) {
  paste0("Funded by ", paste(paste0(funders$funder_name, " (", funders$grant_title, ", ",
                                    funders$grant_number, ")"), collapse = " and "), ".")
} else NULL

zenodo = list(
  title = get_meta("title"),
  version = get_meta("version"),
  publication_date = get_meta("publication_date"),
  upload_type = get_meta("resource_type"),
  description = get_meta("description"),
  language = get_meta("language"),
  license = license_id,
  access_right = "open",
  keywords = strsplit(get_meta("subjects"), ";\\s*")[[1]],
  creators = lapply(seq_len(nrow(authors)), function(i) {
    row = authors[i, ]
    affils = unname(na.omit(unlist(row[, grepl("^affiliation_", names(row))])))
    out = list(name = paste(row$family_name, row$given_name, sep = ", "),
               affiliation = paste(affils, collapse = "; "))
    if (!is.na(row$orcid)) out$orcid = row$orcid
    out
  }),
  related_identifiers = lapply(related, function(r) {
    list(identifier = r$relatedIdentifier, relation = unname(relation[r$relationType]),
         scheme = tolower(r$relatedIdentifierType))
  }),
  communities = if (!is.null(communities) && nrow(communities) > 0)
    lapply(communities$community_id, function(x) list(identifier = x)) else NULL,
  notes = funding
)
zenodo = Filter(Negate(is.null), zenodo)
write(toJSON(zenodo, pretty = TRUE, auto_unbox = TRUE), ".zenodo.json")

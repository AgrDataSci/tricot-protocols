# Changelog

Changes between releases of the collection. Each protocol keeps its own changes in `protocols/<protocol_id>/CHANGELOG.md`.

## v0.2.0 (2026-12-22)

### Protocols

- Every protocol is data-driven. Its traits come from an analysis of ten years of tricot trials (733 trials, 131,281 farms, 59 crops) and from the GloMIP target product profiles. Each protocol's `traits.csv` gives the decision and the reason for every trait considered.
- 61 protocols, 42 for on-farm testing, 18 for consumer testing and one core protocol. Major CGIAR crops and the BOLD and Power of Diversity crops have their own protocol, and every other crop falls back to its crop group.
- One on-farm and one consumer protocol per crop. Goals such as breeding or seed systems become optional moments, and crops eaten as different products get one post-harvest module per product.
- Consumer testing is a new use case.
- A crop-agnostic socio-economic set, made of the questions that split farmers' rankings in the data.
- Protocols that were replaced are listed in `data/retired-protocols.csv` with their replacement.
- The optional technician form comes right after the last harvest.

### ClimMob

- The protocols are the source of truth for their ClimMob templates. `script/02-sync-templates.R` plans and applies the changes through the ClimMob API, creates new library questions once, checks the result and writes a changelog entry per template. The workflow is in `docs/climmob-sync.md`.
- The scripts in `script/` are numbered in the order of the work, from pulling the templates to rendering the SOPs.
- `tests/test-sync.R` tests the sync against a fake ClimMob server, with no API key.
- `protocols.csv` keeps the template links set by hand and takes each template's name, id and date from the ClimMob project list.
- `script/06-template-to-xlsform.R` turns a template into ODK XLSForms for teams that do not use ClimMob.

### Metadata

- New title, "tricot protocols. Data-driven standard operating procedures for on-farm and consumer testing".
- `CITATION.cff`, `metadata/project-metadata.json` and `.zenodo.json` are written from `metadata/project-metadata.xlsx`.
- The record is part of maniva (https://doi.org/10.5281/zenodo.24011051).

### Removed

- `script/03-push-template-to-climmob.R`, replaced by the sync.
- The FormShare XLSForm converter and the chickpea deployment it served.

## v0.1 (2026-01-30)

- First release.

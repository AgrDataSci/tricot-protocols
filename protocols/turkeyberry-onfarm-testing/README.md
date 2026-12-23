# Turkey berry on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `turkeyberry-onfarm-testing` |
| Status | draft |
| Crop | turkey berry |
| Crop group | Fruit vegetables |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | `turkberoft` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop group |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of turkey berry with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop group |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop group |
| Diseases resistance | Required | asked in the okra tricot trials, the model for fruit vegetables without tricot data of their own |
| Fruit color | Required | asked in the okra tricot trials, the model for fruit vegetables without tricot data of their own |
| Fruit size | Required | asked in the okra tricot trials, the model for fruit vegetables without tricot data of their own |
| Taste | Required | asked in the okra tricot trials, the model for fruit vegetables without tricot data of their own |
| Germination | Required | asked in the okra tricot trials, the model for fruit vegetables without tricot data of their own |
| Pest resistance | Required | asked in the okra tricot trials, the model for fruit vegetables without tricot data of their own |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

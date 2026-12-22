# Common bean on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `bean-onfarm-testing` |
| Status | draft |
| Crop | common bean |
| Crop group | Grain legumes |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | `beantempl` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of common bean with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop; stable across Central America, Eastern Africa |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop; stable across Central America, Eastern Africa |
| Grain size | Required | essential in 100% of GloMIP TPPs; drove overall performance in tricot trials |
| Diseases resistance | Required | drove overall performance in tricot trials; stable across Central America, Eastern Africa; covers angular leaf spot resistance; covers antracnosis resistance; covers root rot |
| Maturity | Required | essential in 100% of GloMIP TPPs; drove overall performance in tricot trials |
| Grain colour | Required | essential in 94% of GloMIP TPPs; drove overall performance in tricot trials |
| Taste | Required | essential in 65% of GloMIP TPPs; drove overall performance in tricot trials |
| Pods per plant | Required | essential in 94% of GloMIP TPPs; no tricot data yet |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/03-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

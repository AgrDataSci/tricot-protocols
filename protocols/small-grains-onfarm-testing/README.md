# Small grains on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `small-grains-onfarm-testing` |
| Status | draft |
| Crop | small grains |
| Crop group | Small grains |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | to create |
| Version | v2026-12-16, data-driven |
| Evidence level | crop group |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of small grains with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop group; stable across Africa, Asia |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop group; weak in Asia |
| Nutritional quality | Required | drove overall performance in tricot trials of the crop group |
| Taste | Required | drove overall performance in tricot trials of the crop group; stable across Africa, Asia |
| Grain size | Required | drove overall performance in tricot trials of the crop group |
| Spike length | Required | drove overall performance in tricot trials of the crop group |
| Biomass yield | Required | drove overall performance in tricot trials of the crop group |
| Lodging tolerance | Required | drove overall performance in tricot trials of the crop group |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

# Tree crops on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `tree-crops-onfarm-testing` |
| Status | draft |
| Crop | tree crops |
| Crop group | Tree crops |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | to create |
| Version | v2026-12-16, data-driven |
| Evidence level | none |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of tree crops with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; too few tricot trials of this crop or its group to test it, kept by rule |
| Marketability | Core | core trait; too few tricot trials of this crop or its group to test it, kept by rule |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

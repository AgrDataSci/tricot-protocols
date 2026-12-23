# Core tricot protocol for on-farm trials without a defined crop

| Field | Value |
|---|---|
| Protocol ID | `core` |
| Status | draft |
| Crop | any crop |
| Crop group | all |
| Use case | core |
| Region | global |
| ClimMob template | `CoreTemp` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | none, crop agnostic |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of any crop with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait of every tricot protocol; check it against the crop or crop group protocol |
| Marketability | Core | core trait of every tricot protocol; check it against the crop or crop group protocol |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

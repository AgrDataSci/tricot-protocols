# Bambara groundnut on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `bambaragroundnut-variety-testing` |
| Status | draft |
| Crop | Bambara groundnut |
| Crop group | Grain legumes |
| Use case | variety-testing |
| Region | global |
| ClimMob template | to create |
| Version | v2026-12-16, data-driven |
| Evidence level | crop group |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of Bambara groundnut with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop group |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop group |
| Grain size | Required | drove overall performance in tricot trials of the crop group |
| Diseases resistance | Required | drove overall performance in tricot trials of the crop group |
| Pest resistance | Required | essential in 100% of GloMIP TPPs; drove overall performance in tricot trials of the crop group; covers aphid tolerance |
| Cooking time | Required | essential in 100% of GloMIP TPPs; drove overall performance in tricot trials of the crop group |
| Seeds per pod | Required | drove overall performance in tricot trials of the crop group |
| Plant architecture | Required | drove overall performance in tricot trials of the crop group |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Apply `template-changes.md` in ClimMob and re-render with `script/01-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

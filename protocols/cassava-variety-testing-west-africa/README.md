# Cassava on-farm variety testing for West Africa

| Field | Value |
|---|---|
| Protocol ID | `cassava-variety-testing-west-africa` |
| Status | draft |
| Crop | cassava |
| Crop group | Roots, tubers and bananas |
| Use case | variety-testing |
| Region | west-africa |
| ClimMob template | `casstempWA` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop in Western Africa |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of cassava with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop group |
| Marketability | Core | core trait; too few tricot trials of this crop or its group to test it, kept by rule |
| Diseases resistance | Required | essential in 69% of GloMIP TPPs; drove overall performance in tricot trials of the crop group; covers cmd resistance; covers root rot  |
| Root shape | Required | essential in 66% of GloMIP TPPs; drove overall performance in tricot trials of the crop group |
| Pest resistance | Required | essential in 76% of GloMIP TPPs; no tricot data yet |
| Plant architecture | Required | essential in 69% of GloMIP TPPs; no tricot data yet |
| Germination | Required | essential in 66% of GloMIP TPPs; no tricot data yet |
| Lodging tolerance | Required | essential in 59% of GloMIP TPPs; no tricot data yet |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Apply `template-changes.md` in ClimMob and re-render with `script/01-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

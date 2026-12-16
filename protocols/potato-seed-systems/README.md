# Potato on-farm testing for seed systems

| Field | Value |
|---|---|
| Protocol ID | `potato-seed-systems` |
| Status | draft |
| Crop | potato |
| Crop group | Roots, tubers and bananas |
| Use case | seed-systems |
| Region | global |
| ClimMob template | `potatshort` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of potato with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Bunch weight | Core | core trait; drove overall performance in tricot trials of the crop |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop group |
| Time to harvest | Required | drove overall performance in tricot trials |
| Taste when ripe | Required | essential in 90% of GloMIP TPPs; drove overall performance in tricot trials |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Apply `template-changes.md` in ClimMob and re-render with `script/01-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

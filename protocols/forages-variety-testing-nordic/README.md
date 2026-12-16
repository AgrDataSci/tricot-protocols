# Forages on-farm variety testing for Nordic conditions

| Field | Value |
|---|---|
| Protocol ID | `forages-variety-testing-nordic` |
| Status | draft |
| Crop | forages |
| Crop group | Forages |
| Use case | variety-testing |
| Region | nordic |
| ClimMob template | `foragenort` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop group |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of forages with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Bunch weight | Core | core trait; drove overall performance in tricot trials of the crop |
| Marketability | Core | core trait; too few tricot trials of this crop or its group to test it, kept by rule |
| Biomass yield | Required | essential in 80% of GloMIP TPPs; no tricot data yet |
| Drought tolerance | Required | essential in 80% of GloMIP TPPs; drove overall performance in tricot trials |
| Adaptation to soil and environment | Required | essential in 80% of GloMIP TPPs; no tricot data yet |
| Regrowth | Required | asked from the second harvest on, in every crop harvested more than once |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Apply `template-changes.md` in ClimMob and re-render with `script/01-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

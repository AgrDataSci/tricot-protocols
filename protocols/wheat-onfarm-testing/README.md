# Wheat on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `wheat-onfarm-testing` |
| Status | draft |
| Crop | bread wheat and durum wheat |
| Crop group | Cereals |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | `wheatoft` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of bread wheat and durum wheat with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

Bread and durum wheat.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop; stable across Eastern Africa, Southern Asia |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop |
| Grain colour | Required | drove overall performance in tricot trials |
| Tillering | Required | essential in 52% of GloMIP TPPs; drove overall performance in tricot trials |
| Drought tolerance | Required | drove overall performance in tricot trials |
| Germination | Required | essential in 52% of GloMIP TPPs; drove overall performance in tricot trials |
| Maturity | Required | essential in 64% of GloMIP TPPs; drove overall performance in tricot trials |
| Biomass yield | Required | drove overall performance in tricot trials |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

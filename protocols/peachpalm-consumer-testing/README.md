# Peach palm consumer testing

| Field | Value |
|---|---|
| Protocol ID | `peachpalm-consumer-testing` |
| Status | draft |
| Crop | peach palm |
| Crop group | Tree crops |
| Use case | consumer-testing |
| Region | global |
| ClimMob template | `ppconstemp` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | consumer tests |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

Consumer testing of peach palm with the tricot approach, asking only what drives consumer choice.

Traits agreed with the crop team at the Colombia workshop (2026); samples are cooked fruit.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | overall acceptability, obligatory in every tricot protocol |
| Flouriness | Required | agreed with the crop team |
| Oiliness | Required | agreed with the crop team |
| Fibrousness | Required | agreed with the crop team |
| Skin color | Required | agreed with the crop team |
| Sweetness | Required | agreed with the crop team |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

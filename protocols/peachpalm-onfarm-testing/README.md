# Peach palm on-farm management testing

| Field | Value |
|---|---|
| Protocol ID | `peachpalm-onfarm-testing` |
| Status | draft |
| Crop | peach palm |
| Crop group | Tree crops |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | `ppalmtemp` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | none |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of peach palm with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

The options are management practices applied to palms already on the farm. Traits agreed with the crop team at the Colombia workshop (2026). The harvest is assessed at the local peak: July to November in San José del Palmar, January to May in Putumayo, Cauca and Guaviare. Record the morphotype of the farm's palms (fruit size, mesocarp or macrocarp type, colour) at the baseline.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Flowering | Required | agreed with the crop team at the Colombia workshop |
| Stem and leaf colour | Required | agreed with the crop team at the Colombia workshop |
| Fruit health | Required | agreed with the crop team at the Colombia workshop |
| Bunch weight | Required | agreed with the crop team at the Colombia workshop |
| Fruit size | Required | agreed with the crop team at the Colombia workshop |
| Length of the harvest period | Required | agreed with the crop team at the Colombia workshop |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/03-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

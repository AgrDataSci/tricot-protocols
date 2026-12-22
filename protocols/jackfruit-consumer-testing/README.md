# Jackfruit consumer testing

| Field | Value |
|---|---|
| Protocol ID | `jackfruit-consumer-testing` |
| Status | draft |
| Crop | jackfruit |
| Crop group | Tree crops |
| Use case | consumer-testing |
| Region | global |
| ClimMob template | `jackfrucon` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | consumer tests |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

Consumer testing of jackfruit with the tricot approach, asking only what drives consumer choice.

Raw ripe fruit; an option can be a mother tree, recorded with its GPS and harvest date.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | overall acceptability, obligatory in every tricot protocol |
| Taste | Core | drove overall acceptability in the consumer tests of cassava, potato and sweet potato |
| Intention to buy | Core | how willing the consumer is to buy it if it were sold in the market; on-farm protocols ask marketability instead, how easily the farmer could sell the harvest |
| Texture | Required | texture (firmness) drove acceptability in the consumer tests |
| Sweetness | Required | sensory defect or attribute that the crop team flagged in the project draft |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

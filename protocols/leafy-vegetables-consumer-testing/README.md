# Leafy vegetables consumer testing

| Field | Value |
|---|---|
| Protocol ID | `leafy-vegetables-consumer-testing` |
| Status | draft |
| Crop | leafy vegetables |
| Crop group | Leafy vegetables |
| Use case | consumer-testing |
| Region | global |
| ClimMob template | `leafvegcon` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | consumer tests |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

Consumer testing of leafy vegetables with the tricot approach, asking only what drives consumer choice.

Standard test of cooked leaves, for leafy vegetables without a consumer protocol of their own, such as sweet potato leaves.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | overall acceptability, obligatory in every tricot protocol |
| Taste | Core | drove overall acceptability in the consumer tests of cassava, potato and sweet potato |
| Intention to buy | Core | how willing the consumer is to buy it if it were sold in the market; on-farm protocols ask marketability instead, how easily the farmer could sell the harvest |
| Texture | Required | texture (firmness) drove acceptability in the consumer tests |
| Bitterness | Required | sensory defect or attribute that the crop team flagged in the project draft |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/03-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

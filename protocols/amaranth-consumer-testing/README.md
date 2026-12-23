# Leafy amaranth consumer testing

| Field | Value |
|---|---|
| Protocol ID | `amaranth-consumer-testing` |
| Status | draft |
| Crop | leafy amaranth |
| Crop group | Leafy vegetables |
| Use case | consumer-testing |
| Region | global |
| ClimMob template | `amadishtp` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | consumer tests |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

Consumer testing of leafy amaranth with the tricot approach, asking only what drives consumer choice.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | overall acceptability, obligatory in every tricot protocol |
| Taste | Core | drove overall acceptability in the consumer tests of cassava, potato and sweet potato |
| Intention to buy | Core | how willing the consumer is to buy it if it were sold in the market; on-farm protocols ask marketability instead, how easily the farmer could sell the harvest |
| Texture | Required | texture (firmness) drove acceptability in the consumer tests |
| Bitterness | Required | sensory defect or attribute that the crop team flagged in the project draft |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## Project drafts

`drafts/` holds the guiding SOP that Almendra Cremaschi drafted for a PDFF or BOLD sub-project (December 2026), with its trial design, timing and partner details marked [TBC]. Its trait list was one input of this version. Where the draft and `questions-en.csv` differ, the questions here follow the evidence; keep the draft's design text for the project's own SOP.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

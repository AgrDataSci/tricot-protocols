# Pumpkin on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `pumpkin-onfarm-testing` |
| Status | draft |
| Crop | pumpkin |
| Crop group | Fruit vegetables |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | `pumpugtemp` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop group |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of pumpkin with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop group |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop group |
| Vigor | Required | asked by the crop team in the project draft; tricot data too thin to test it yet |
| Germination | Required | asked by the crop team in the project draft; tricot data too thin to test it yet |
| Diseases resistance | Required | asked by the crop team in the project draft; tricot data too thin to test it yet |
| Drought tolerance | Required | asked by the crop team in the project draft; no tricot data to test it yet |
| Flesh color | Required | asked by the crop team in the project draft; no tricot data to test it yet |
| Fruit size | Required | asked by the crop team in the project draft; tricot data too thin to test it yet |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## Project drafts

`drafts/` holds the guiding SOP that Almendra Cremaschi drafted for a PDFF or BOLD sub-project (December 2026), with its trial design, timing and partner details marked [TBC]. Its trait list was one input of this version. Where the draft and `questions-en.csv` differ, the questions here follow the evidence; keep the draft's design text for the project's own SOP.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/03-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

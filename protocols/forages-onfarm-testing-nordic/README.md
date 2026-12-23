# Forages on-farm testing for Nordic conditions

| Field | Value |
|---|---|
| Protocol ID | `forages-onfarm-testing-nordic` |
| Status | draft |
| Crop | forages |
| Crop group | Forages |
| Use case | onfarm-testing |
| Region | nordic |
| ClimMob template | `foragenort` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop group |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of forages with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

Built with the INNOFORAGE team for Norway: data collection follows the seasons, the participant gives only age and gender, and an advisor (such as NLR) gives the soil data. The winter, spring, summer and autumn moments repeat in each production year.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Establishment speed | Required | agreed with the INNOFORAGE team for Nordic conditions |
| Adaptation to soil | Required | agreed with the INNOFORAGE team for Nordic conditions |
| Biomass | Required | agreed with the INNOFORAGE team for Nordic conditions |
| Weed tolerance | Required | agreed with the INNOFORAGE team for Nordic conditions |
| Frost tolerance | Required | agreed with the INNOFORAGE team for Nordic conditions |
| Spring regrowth | Required | agreed with the INNOFORAGE team for Nordic conditions |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

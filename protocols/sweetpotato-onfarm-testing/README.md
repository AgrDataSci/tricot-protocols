# Sweet potato on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `sweetpotato-onfarm-testing` |
| Status | draft |
| Crop | sweet potato |
| Crop group | Roots, tubers and bananas |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | `sweetpotat` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of sweet potato with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

Replaces the published sweetpotato-breeding SOP.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop; stable across Eastern Africa, Western Africa |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop; stable across Eastern Africa, Western Africa |
| Taste | Required | drove overall performance in tricot trials; stable across Eastern Africa, Western Africa |
| Maturity | Required | essential in 86% of GloMIP TPPs; drove overall performance in tricot trials |
| Root shape | Required | essential in 100% of GloMIP TPPs; drove overall performance in tricot trials of the crop group |
| Cooking time | Required | essential in 100% of GloMIP TPPs; no tricot data yet |
| Flesh color | Required | essential in 100% of GloMIP TPPs; no tricot data yet |
| Virus resistance | Required | essential in 100% of GloMIP TPPs; drove overall performance in tricot trials |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/03-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

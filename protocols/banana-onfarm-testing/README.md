# Banana and plantain on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `banana-onfarm-testing` |
| Status | draft |
| Crop | banana and plantain |
| Crop group | Roots, tubers and bananas |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | `bananaoft` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop group |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of banana and plantain with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Bunch weight | Core | core trait; banana yield is the bunch weight (bunch weight in the CIRAD trial, bunch size in the Tanzania trial, yield in both TPPs) |
| Marketability | Core | core trait of every on-farm protocol |
| Finger size | Required | finger length, width, circumference and weight in the TPPs; finger length in the Tanzania trial; fruit shape in the CIRAD trial |
| Bunch shape | Required | bunch shape in the CIRAD trial, bunch appeal in the Tanzania trial; bunch orientation in the TPPs |
| Time to harvest | Required | time to harvest in the TPPs; harvest synchrony in the CIRAD trial; maturity in the Tanzania trial |
| Pest resistance | Required | weevils and burrowing nematodes are essential in both TPPs; covers both |
| Plant height | Required | plant stature essential in both TPPs; asked in the CIRAD and Tanzania trials |
| Suckers | Required | number of suckers in the TPPs; suckering and desuckering in the CIRAD trial |
| Taste when ripe | Required | taste in the TPPs; dessert banana is eaten ripe and raw (unmashed pulp taste) |
| Pulp texture when ripe | Required | texture and mouth feel in the TPPs (unmashed pulp texture) |
| Pulp colour | Required | flesh colour essential in both TPPs (unmashed pulp colour) |
| Ease of peeling | Required | ease of peeling in the TPPs; peeling and processing in the Tanzania trial |
| Taste after cooking | Required | taste in the TPPs and the Tanzania trial; cooking banana and plantain are eaten cooked (mashed pulp taste) |
| Texture after cooking | Required | texture and mouth feel in the TPPs (mashed pulp texture) |
| Pulp colour after cooking | Required | flesh colour essential in both TPPs; colour after cooking in the Tanzania trial (mashed pulp colour) |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/02-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

# Cassava on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `cassava-onfarm-testing` |
| Status | draft |
| Crop | cassava |
| Crop group | Roots, tubers and bananas |
| Use case | onfarm-testing |
| Region | global |
| ClimMob template | `cassavtemp` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of cassava with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop |
| Marketability | Core | core trait; too few tricot trials of this crop or its group to test it, kept by rule |
| Plant height | Required | essential in 55% of GloMIP TPPs; drove overall performance in tricot trials |
| Diseases resistance | Required | drove overall performance in tricot trials; stable across Eastern Africa, Western Africa; covers cmd resistance; covers root rot |
| Root shape | Required | essential in 66% of GloMIP TPPs; drove overall performance in tricot trials |
| Germination | Required | essential in 66% of GloMIP TPPs; drove overall performance in tricot trials |
| Plant architecture | Required | essential in 69% of GloMIP TPPs; no tricot data yet |
| Ease of peeling | Required | asked in the boiled roots module; the project uses the module of its product |
| Cooking time | Required | asked in the boiled roots module; the project uses the module of its product |
| Mealiness | Required | asked in the boiled roots module; the project uses the module of its product |
| Taste of boiled roots | Required | asked in the boiled roots module; the project uses the module of its product |
| Water release when pressing | Required | asked in the gari and eba module; the project uses the module of its product |
| Gari yield | Required | asked in the gari and eba module; the project uses the module of its product |
| Gari swelling | Required | asked in the gari and eba module; the project uses the module of its product |
| Eba stretchability | Required | asked in the gari and eba module; the project uses the module of its product |
| Fufu stretchability | Required | asked in the fufu module; the project uses the module of its product |
| Fufu smoothness | Required | asked in the fufu module; the project uses the module of its product |
| Fufu taste | Required | asked in the fufu module; the project uses the module of its product |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Sync the ClimMob template with `script/03-sync-templates.R` and re-render with `script/04-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

# Leafy amaranth on-farm variety testing

| Field | Value |
|---|---|
| Protocol ID | `amaranth-variety-testing` |
| Status | draft |
| Crop | leafy amaranth |
| Crop group | Leafy vegetables |
| Use case | variety-testing |
| Region | global |
| ClimMob template | `amarantemp` on server `1000farms`, to update |
| Version | v2026-12-16, data-driven |
| Evidence level | crop |
| Languages | en |
| DOI (all versions) | Not yet published |
| Part of | [tricot protocols collection](https://doi.org/10.5281/zenodo.18428279) |

## Purpose

On-farm testing of leafy amaranth with the tricot approach. The survey asks only what drives farmers' choice, aligned with the target product profiles of the crop.

## Traits asked

| Trait | Decision | Reason |
|---|---|---|
| Overall preference | Obligatory | obligatory in every tricot protocol |
| Overall vs Local | Obligatory | obligatory in every tricot protocol |
| Grow again | Obligatory | obligatory in every tricot protocol |
| Yield | Core | core trait; drove overall performance in tricot trials of the crop; stable across Eastern Africa, Western Africa |
| Marketability | Core | core trait; drove overall performance in tricot trials of the crop |
| Leaf size | Required | essential in 100% of GloMIP TPPs; drove overall performance in tricot trials |
| Colour  | Required | essential in 100% of GloMIP TPPs; no tricot data yet |
| Drought tolerance | Required | essential in 71% of GloMIP TPPs; drove overall performance in tricot trials |
| Regrowth | Required | asked by the crop team in the project draft; no tricot data to test it yet |
| Taste | Required | drove overall performance in tricot trials |
| Tolerance to abiotic stress | Required | asked by the crop team in the project draft; no tricot data to test it yet |

All traits considered, with the evidence, are in `traits.csv`. The questions by data collection moment are in `questions-en.csv`. What to change in ClimMob is in `template-changes.md`.

## Project drafts

`drafts/` holds the guiding SOP that Almendra Cremaschi drafted for a PDFF or BOLD sub-project (December 2026), with its trial design, timing and partner details marked [TBC]. Its trait list was one input of this version. Where the draft and `questions-en.csv` differ, the questions here follow the evidence; keep the draft's design text for the project's own SOP.

## To do

- [ ] Review the traits and the questions with the crop team
- [ ] Apply `template-changes.md` in ClimMob and re-render with `script/01-render-protocols.R`
- [ ] Confirm plot size and planting material in `protocol-metadata.xlsx`
- [ ] Translate and publish on Zenodo

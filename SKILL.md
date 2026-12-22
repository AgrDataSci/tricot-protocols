---
name: tricot-protocols
description: Use when asked how to set up, run or survey a tricot or ClimMob on-farm trial, which questions, traits or data collection moments tricot uses for a crop or crop group, what plot size or materials a trial needs, or which standard operating procedure (SOP) or ClimMob template to use.
---

# tricot protocols

<!-- version:start -->Skill updated 2026-12-16. 55 protocols in the registry, all data-driven drafts (v2026-12-16), one per crop or crop group plus the core protocol and the consumer tests, with question lists and trait decisions. Seven earlier protocols are retired (`data/retired-protocols.csv`).<!-- version:end -->

Standard operating procedures (SOPs) for tricot on-farm trials, developed by Bioversity International with national and CGIAR partners. Each SOP is generated from a ClimMob project template, so the questions in the SOP are the questions farmers answer. Use this skill to tell the user which protocol fits their trial and which questions it asks, and to point them to the template and the citable SOP.

The evidence behind the protocols lives in [tricot-knowledge-base](https://github.com/AgrDataSci/tricot-knowledge-base). The data they produced live in [tricot-data](https://github.com/AgrDataSci/tricot-data). The maniva suite entry point is [maniva](https://github.com/AgrDataSci/maniva).

## Names

Write maniva and tricot in lowercase, always. That holds in headings, table cells, lists and at the start of a sentence, so never write "Maniva" or "tricot". tricot stands for triadic comparison of technology options. Quote published titles exactly as printed, even where they capitalise tricot or expand it as "triadic comparisons of technologies".

## Use the live files

Protocols change as templates are revised. Read the files you need from `https://raw.githubusercontent.com/AgrDataSci/tricot-protocols/main/`. If that address is blocked, try `https://github.com/AgrDataSci/tricot-protocols/blob/main/<file>`. In Claude Code, where the skill is a git clone, run `git pull` in the skill folder instead. If you cannot reach the repository, say so in one short line and use the installed files.

## Index

| File | What it holds |
|---|---|
| `protocols.csv` | Registry, one row per protocol, with crop, crop group, use case, region, status, ClimMob template and DOI |
| `data/crops.csv` | Crop names, aliases and scientific names, with their crop group and own protocol |
| `data/crop-groups.csv` | Crop groups and the default protocol of each |
| `protocols/<protocol_id>/questions-<lang>.csv` | The questions of the protocol, by data collection moment, in each language |
| `protocols/<protocol_id>/traits.csv` | Every trait considered for the protocol, its decision and the reason |
| `protocols/<protocol_id>/template-changes.md` | What to change in the ClimMob template |
| `docs/design-rules.md` | The rules that decide what every protocol asks, when and how, and the open decisions |
| `docs/review-guide.md` | How to review a protocol and record the review in `review.md` |
| `protocols/<protocol_id>/review.md` | A reviewer's proposed changes to the protocol, where one exists |
| `data/climmob-alignment.csv` | Each ClimMob project on the 1000farms server with its protocol and action (linked, sub-project form, duplicate, remove, protocol to create, training), and the ranked traits to add or remove to bring it in line |
| `data/protocol-authors.csv` | Crop-team authors of a protocol, listed before the curators in its SOP and metadata |
| `data/subproject-profiles.csv` | Guide to the traits each PDFF sub-project's mini project names, by protocol: whether the protocol asks them, and the moment, question id and wording to add by hand after cloning the template |
| `data/retired-protocols.csv` | Retired protocols, each with the protocol that replaces it, the reason and any published DOI |
| `data/crop-ontology-requests.csv` | Traits asked in the protocols that have no Crop Ontology term yet, to propose to the curators |
| `data/question-wording-fixes.csv` | Wording fixes for existing ClimMob library questions |
| `data/socioeconomic-questions.csv` | Socio-economic questions asked in every protocol, and why |
| `data/tpp/glomip-tpp-traits.csv` | GloMIP target product profile traits mapped to traits farmers can rank |
| `protocols/<protocol_id>/template.csv` | The full ClimMob template in English, one row per question with its form, group, type, statements and options, for users who want to build their own project from it |
| `protocols/<protocol_id>/README.md` | Protocol card with status, languages, DOI and purpose |
| `protocols/<protocol_id>/protocol-metadata.xlsx` | Plot size, planting material, authors and funders |
| `protocols/<protocol_id>/sop/` | The SOP documents, `<protocol_id>-sop-<lang>.md` (read and review this one) and the same text as `.docx` |

Question files have the columns `form` (the data collection moment), `section` (a number, one screen in ODK Collect; each ranked trait has its own, other questions are grouped by theme, at most four a screen; numbers only, as ClimMob does not translate section names), `question_id` (the ClimMob question ID), `question_name`, `question_type`, `question_desc` and `options`. A `ranked trait` is a question farmers answer by ranking the three options, and its description gives the positive and the negative statement. A `question` is any other question from the ClimMob library, whose answer type ClimMob already defines. New questions carry their answer type (`select one`, `select multiple`, `decimal`, `option comparison`) and their options, separated by semicolons.

## Why a protocol asks what it asks

The rules are in `docs/design-rules.md`: trait classes, crop and crop-group specificity, the crop-agnostic socio-economic and plot set, consumer tests in one moment with at most five ranked traits and intention to buy in place of marketability, a repeatable harvest for leafy vegetables and forages, numbered sections, and the library wording fixes. Quote them rather than restating them from memory.

The protocols follow three principles. **Data-driven**, traits that drove farmers' overall choice in past tricot trials of the crop, or of its crop group, come first. Trait evidence is never borrowed across crop groups. **Just enough**, a trait that never drove overall, that farmers could not tell apart, or that repeats another is dropped, and specific pests and diseases fold into one question unless a target product profile names them. **Aligned with TPPs**, traits that GloMIP target product profiles hold essential and that farmers can rank stay in.

`traits.csv` gives each trait a decision.

- `obligatory`, asked in every protocol (overall performance, overall versus the farmer's own variety, grow again)
- `core`, yield and marketability, asked in every protocol with their evidence for the crop
- `required`, asked in this protocol, with the reason
- `optional`, add it when the project needs it
- `folded`, covered by a generic question (for example a specific disease by "pests and diseases")
- `drop`, left out, with the reason

When the user asks why a trait is in or out, quote the `reason` and the `tpp_share`, and say the `evidence_level`. "crop" means the crop's own trials decided, "crop group" means the crop has few trials of that trait and its crop group decided, and "none" means the decision rests on the target product profiles and the crop team's draft. The estimates behind each decision are unpublished and not in this repository. If asked for them, say that the analysis is in preparation for publication and that the README shows the two summary figures.

Only the socio-economic and plot questions are crop agnostic. Every protocol asks the same socio-economic set (gender and age, education, civil status, seed source, share sold, land owned, household assets) and, at harvest, rainfall distribution, temperature, soil quality and soil texture, because these split farmers' rankings most often.

## Find the protocol for a crop

Resolve the crop in this order and stop at the first level that answers.

1. **The crop's own protocol.** Look up the crop in `data/crops.csv` by name, alias or scientific name. If it has a `protocol_id`, use it.
2. **The crop group.** If the crop has no protocol of its own, use the `default_protocol_id` of its `crop_group` in `data/crop-groups.csv`. Groups are cereals, small grains, legumes, roots tubers and bananas (rtb), leafy vegetables, fruit vegetables, root and bulb vegetables, oilseeds and spices, tree crops and forages. Each has its own generic protocol.
3. **The core protocol.** If the crop is in no group, use `core`, the protocol for on-farm trials without a defined crop. It asks only the obligatory and core traits, so tell the user to add crop traits with their crop team.

Then check `protocols.csv` for every protocol of that crop or group, and pick by context.

- `onfarm-testing` is the full SOP for testing options on farm and the default.
- `consumer-testing` is for centralized tasting or market tests with consumers.
- Each crop has one on-farm protocol. The earlier seed-systems surveys, the sweet potato breeding SOP, the West African cassava protocol and the millet protocol are retired and removed; `data/retired-protocols.csv` names each replacement. Forages keep two protocols, tropical and Nordic, as they are different species.
- A PDFF sub-project clones the protocol's ClimMob template and adds by hand the questions its profile in `data/subproject-profiles.csv` switches on. There is no separate form or template per sub-project. See `data/subproject-profiles.csv`.
- What differs by goal is an optional moment. `Harvest - Technician (optional)` holds the measured data that breeding and seed system goals need (plant population, row layout, weighed yield; root and tuber crops add plants harvested and marketable roots; sweet potato adds foliage yield). Rice has `Nursery (optional)` for transplanted rice.
- Crops eaten as different products have one post-harvest module per product, and the project uses the module of its product. Banana has dessert and cooking banana and plantain modules; cassava has boiled roots, gari and eba, and fufu. Their traits carry Crop Ontology ids (`co_id`).

Always tell the user which level answered. For example, "tricot has no teff protocol, so this comes from the small grains protocol, written for finger and pearl millet". Name the crop the protocol was written for, and say which questions may need adapting, such as crop-specific traits, plot size and planting material.

## Answer which questions a protocol uses

1. Check the `status` of the protocol in `protocols.csv`.
   - `published`, `rendered` or `draft` means its question files exist. Read `questions-en.csv`, or the user's language when it is listed. A `draft` was built from the evidence and its ClimMob template still has to be created or updated. Say so.
   - A protocol ID that is not in the registry may be retired. Look it up in `data/retired-protocols.csv` and use its replacement.
   - `placeholder` means the ClimMob template exists but its questions are not yet published here. Say so, give the ClimMob template name and code, and offer the questions of the nearest protocol with question files, preferring the same crop group. Label them clearly as coming from another crop.
2. Group the questions by `form`, in the order of the file. The forms are the data collection moments, from registration to harvest and the socio-economic baseline. Leafy vegetables and forages are harvested more than once. They have `Harvest 1` and `Harvest 2`, each asking only what changes between harvests, with regrowth from the second harvest on; further harvests repeat `Harvest 2`; plot loss, management, season, soil, overall, overall vs local, grow again and the why questions are asked once, in `End of season`, after the last harvest.
3. Separate ranked traits from other questions when the user asks about traits.
4. Quote question names and statements as they appear in the file. Never invent a question, trait, plot size or data collection moment.

## Boundaries

- The protocols say how the team runs trials. They do not prove a trait or design is right for the user's target environment. Point to the knowledge base for the evidence.
- Do not merge questions from several protocols into one list without saying where each comes from.
- Plot size and planting material are crop-specific. Read them from `protocol-metadata.xlsx` and never carry them across crops.
- When the user wants to run a trial, point them to the ClimMob template named in `protocols.csv` and to [ClimMob](https://climmob.net). ClimMob also supports AI voice data collection in local languages through Sikia.
- For how to analyse the data a protocol produces, use [tricot-analysis-workflows](https://github.com/AgrDataSci/tricot-analysis-workflows).

## Cite

Cite each SOP by its concept DOI in `protocols.csv`. A protocol without a DOI is cited through the collection, Cremaschi A, Laporte M-A, Manners R, Nyirahabimana H, de Sousa K (2026). Standard operating procedures for citizen science experiments using the tricot approach. [doi:10.5281/zenodo.18428279](https://doi.org/10.5281/zenodo.18428279). Credit the authors listed in the protocol's metadata, for example "following the sweet potato SOP by the International Potato Center and Bioversity International".

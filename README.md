<!-- badges: start -->
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.18428279.svg)](https://doi.org/10.5281/zenodo.18428279)
[![ProjStatus](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![Lifecycle](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![License](https://img.shields.io/badge/license-CC%20BY%204.0-blue.svg)](https://creativecommons.org/licenses/by/4.0/)
<!-- badges: end --> 

<a href="https://github.com/AgrDataSci/maniva"><img src="docs/maniva-logo.svg" alt="Part of maniva" height="64" align="right"></a>

# tricot protocols

**Data-driven standard operating procedures for on-farm and consumer testing with the tricot approach**

Almendra Cremaschi, Marie-Angélique Laporte, Rhys Manners, Hyacinthe Nyirahabimana, Kauê de Sousa

This repository holds the protocols for **tricot** (triadic comparison of technology options) trials, on farm and with consumers. Each protocol says what to ask, when and why. It is also the source of its template in [ClimMob](https://climmob.net), so the document a team reads and the survey participants answer always match. The protocols are multilingual and FAIR (Findable, Accessible, Interoperable, Reusable).

tricot-protocols is the protocols layer of the [maniva suite](https://github.com/AgrDataSci/maniva). Start there for the full picture. This repository also works on its own.

## What is tricot?

tricot is a participatory research approach in which farmers or consumers, as citizen scientists, test and compare three technologies in their own context, on their farm or at a market. It supports decentralized experimentation while generating data for breeding programmes and food system actors. Read more in our [review paper](https://doi.org/10.1007/s13593-023-00937-1).

## Who uses it

NARS breeding teams and CGIAR programmes running late-stage on-farm testing, genebanks running participatory characterization of accessions, product development teams, seed companies, and anyone planning a tricot trial. The protocols answer one question. How do I set up, run and survey a tricot trial for this crop?

## Use it

You need no installation and no code.

1. Copy the maniva link.
   ```text
   https://github.com/AgrDataSci/maniva
   ```
2. Paste it into Claude or ChatGPT, on the website or the phone app. These are the assistants we test maniva with. Gemini and Copilot give weaker answers for now, and others such as DeepSeek are untested. If you try one, [tell us how it went](https://forms.gle/iJqjqCWhWVify6mH6).
3. Ask your question in your own words, for example "Which questions should I ask farmers in a cowpea tricot trial?"

The assistant finds the protocol for your crop, or the one for its crop group, and lists the questions to ask farmers and when, with the evidence behind each question. To keep the answer to the protocols, paste this repository's link instead, `https://github.com/AgrDataSci/tricot-protocols`. The [glossary](https://github.com/AgrDataSci/maniva/blob/main/GLOSSARY.md) explains words such as protocol, SOP and ClimMob.

**AI assistants.** Read [`AGENTS.md`](AGENTS.md), then [`SKILL.md`](SKILL.md).

---

*The rest of this page is for people who work with the files and code directly.*

## How the questions are chosen

The protocols are data-driven, ask just enough, and align with target product profiles. The trait sets come from an analysis of ten years of tricot trials in tricot-data (733 trials, 131,281 farms, 59 crops), which asked which traits drove farmers' overall choice and which farmer and plot characteristics split their rankings.

- **Obligatory.** Overall performance, overall versus the farmer's own variety and grow again (in on-farm) are asked in every protocol.
- **Core.** Yield and marketability are asked in every on-farm protocol. Consumer tests ask intention to buy, the consumer counterpart of marketability.
- **Crop or crop group.** Every other trait is crop or crop-group specific. It stays when the trials of that crop, or of its crop group, show that it drove overall choice, or when a [GloMIP](https://glomip.cgiar.org) target product profile holds it essential. A trait that drives choice in one region of the crop but not in another is optional.
- **Crop agnostic.** Only the socio-economic and plot questions are the same for every crop. They are the ones that split farmers' rankings into distinct groups in more trials than chance would.

![Trait stability within crop groups](docs/figures/trait-stability-by-crop-group.png)

Within each crop group, yield and taste drive farmers' overall choice on every continent with data, while other traits hold in some regions only.

![Socio-economic and plot variables that split the rankings](docs/figures/socioeconomic-splits.png)

Season, soil and a few household variables split the rankings; most farmer characteristics do not.

Each protocol's `traits.csv` gives the decision for every trait considered and the reason in words. The full set of rules, including consumer tests, crops harvested more than once, form sections and question wording, is in [docs/design-rules.md](docs/design-rules.md). The full analysis is in preparation for publication and will be linked here once it is out.

## How the repository is organised

```
SKILL.md, AGENTS.md, llms.txt  instructions for AI assistants
version.json                   version and commit, stamped on every push to main
CHANGELOG.md                   changes between releases of the collection
CITATION.cff, .zenodo.json     citation metadata of the collection, written from metadata/project-metadata.xlsx
protocols.csv                  registry, one row per protocol, the single source of truth
protocols/<protocol_id>/
  README.md                    protocol card with status, ClimMob template, DOI and languages
  traits.csv                   every trait considered, its decision (obligatory, core, required, optional, folded, drop) and why
  template-changes.md          the ranked traits and questions that change against the ClimMob template
  template.csv                 the ClimMob template as it is, from script/03-export-templates.R
  xlsform/                     ODK forms made from template.csv by script/06-template-to-xlsform.R
  drafts/                      project drafts that fed the protocol, when there are any
  protocol-metadata.xlsx       metadata, crop, authors, funders and plot size
  CHANGELOG.md                 changes between Zenodo versions, and each sync of the ClimMob template
  questions-<lang>.csv         questions of the protocol by data collection moment and section (generated)
  sop/                         SOPs, <protocol_id>-sop-<lang>.md to read and review, and the same as .docx
  logs/<version>/              ClimMob survey, clean question list and session info of each render
  zenodo-metadata.json         DataCite metadata of the standalone record (generated)
data/tpp/                      GloMIP target product profile traits mapped to tricot traits
data/trait-questions.csv       ClimMob question for each harmonised trait name
data/socioeconomic-questions.csv  socio-economic questions asked in every protocol, and why
data/climmob-alignment.csv     each ClimMob project on the 1000farms server: its protocol, what to do with it, and the ranked traits to add or remove
data/sops-1000farms.csv        ClimMob projects on the 1000farms server, from script/01-get-surveys.R
data/surveys-sops-1000farms.csv  their questions, which the build reads as the question library
data/library-1000farms.csv     ids and names of the account's library questions, from script/01-get-surveys.R
data/climmob-profile.csv       template profile fields by use case, which the sync sets in ClimMob
data/translations/            texts of the new library questions to translate, by language
data/protocol-authors.csv      crop-team authors of each protocol, listed before the curators
data/subproject-profiles.csv   guide to the traits each PDFF sub-project switches on, to add by hand after cloning the template
data/question-wording-fixes.csv  wording fixes for existing ClimMob library questions, to apply once in the library
data/climmob-new-questions.csv library ids of the questions the sync created, written by script/02-sync-templates.R
tests/test-sync.R              tests of the sync against a fake ClimMob server, no API key needed
data/                          text and figures shared by every SOP
  crops.csv                    crops, aliases, scientific names, crop group and own protocol
  crop-groups.csv              crop groups and their default protocol
metadata/                      metadata of the collection record, project-metadata.xlsx is the source
script/                        rendering and metadata scripts
docs/                          design rules, review guide, paper describing the repository; figures/ holds the two summary figures
```

Each crop has one on-farm protocol, used by breeding, seed system and variety release projects alike. What differs by goal is an optional moment, such as the technician measurements for breeding and seed system goals, and crops eaten as different products (banana, cassava) have one post-harvest module per product. Protocol IDs follow `<crop>-<use case>[-<region>]`. The use cases are

- `onfarm-testing`, the full SOP for testing options on farm
- `consumer-testing`, centralized tasting or market tests with consumers
- `core`, on-farm trials without a defined crop

## Protocols

| Protocol | Crop group | Use case | Status | Evidence | DOI |
|---|---|---|---|---|---|
| [maize-onfarm-testing](protocols/maize-onfarm-testing) | Cereals | onfarm-testing | draft | crop |  |
| [rice-onfarm-testing](protocols/rice-onfarm-testing) | Cereals | onfarm-testing | draft | crop |  |
| [wheat-onfarm-testing](protocols/wheat-onfarm-testing) | Cereals | onfarm-testing | draft | crop |  |
| [barley-onfarm-testing](protocols/barley-onfarm-testing) | Cereals | onfarm-testing | draft | crop |  |
| [sorghum-onfarm-testing](protocols/sorghum-onfarm-testing) | Small grains | onfarm-testing | draft | crop |  |
| [pearlmillet-onfarm-testing](protocols/pearlmillet-onfarm-testing) | Small grains | onfarm-testing | draft | crop |  |
| [bean-onfarm-testing](protocols/bean-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop |  |
| [groundnut-onfarm-testing](protocols/groundnut-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop |  |
| [chickpea-onfarm-testing](protocols/chickpea-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop |  |
| [fababean-onfarm-testing](protocols/fababean-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop |  |
| [lentil-onfarm-testing](protocols/lentil-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop group |  |
| [soybean-onfarm-testing](protocols/soybean-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop group |  |
| [cowpea-onfarm-testing](protocols/cowpea-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop |  |
| [pigeonpea-onfarm-testing](protocols/pigeonpea-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop group |  |
| [cassava-onfarm-testing](protocols/cassava-onfarm-testing) | Roots, tubers and bananas | onfarm-testing | draft | crop |  |
| [sweetpotato-onfarm-testing](protocols/sweetpotato-onfarm-testing) | Roots, tubers and bananas | onfarm-testing | draft | crop |  |
| [potato-onfarm-testing](protocols/potato-onfarm-testing) | Roots, tubers and bananas | onfarm-testing | draft | crop |  |
| [yam-onfarm-testing](protocols/yam-onfarm-testing) | Roots, tubers and bananas | onfarm-testing | draft | crop group |  |
| [banana-onfarm-testing](protocols/banana-onfarm-testing) | Roots, tubers and bananas | onfarm-testing | draft | crop group |  |
| [forages-onfarm-testing-tropics](protocols/forages-onfarm-testing-tropics) | Forages | onfarm-testing | draft | crop group |  |
| [forages-onfarm-testing-nordic](protocols/forages-onfarm-testing-nordic) | Forages | onfarm-testing | draft | crop group |  |
| [amaranth-onfarm-testing](protocols/amaranth-onfarm-testing) | Leafy vegetables | onfarm-testing | draft | crop |  |
| [jutemallow-onfarm-testing](protocols/jutemallow-onfarm-testing) | Leafy vegetables | onfarm-testing | draft | crop group |  |
| [bambaragroundnut-onfarm-testing](protocols/bambaragroundnut-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop group |  |
| [chayote-onfarm-testing](protocols/chayote-onfarm-testing) | Fruit vegetables | onfarm-testing | draft | crop group |  |
| [fingermillet-onfarm-testing](protocols/fingermillet-onfarm-testing) | Small grains | onfarm-testing | draft | crop |  |
| [fonio-onfarm-testing](protocols/fonio-onfarm-testing) | Small grains | onfarm-testing | draft | crop group |  |
| [horsegram-onfarm-testing](protocols/horsegram-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop group |  |
| [jackfruit-onfarm-testing](protocols/jackfruit-onfarm-testing) | Tree crops | onfarm-testing | draft | none |  |
| [peachpalm-onfarm-testing](protocols/peachpalm-onfarm-testing) | Tree crops | onfarm-testing | draft | none |  |
| [peachpalm-consumer-testing](protocols/peachpalm-consumer-testing) | Tree crops | consumer-testing | draft | consumer tests |  |
| [pumpkin-onfarm-testing](protocols/pumpkin-onfarm-testing) | Fruit vegetables | onfarm-testing | draft | crop group |  |
| [turkeyberry-onfarm-testing](protocols/turkeyberry-onfarm-testing) | Fruit vegetables | onfarm-testing | draft | crop group |  |
| [wingedbean-onfarm-testing](protocols/wingedbean-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop group |  |
| [cereals-onfarm-testing](protocols/cereals-onfarm-testing) | Cereals | onfarm-testing | draft | crop group |  |
| [small-grains-onfarm-testing](protocols/small-grains-onfarm-testing) | Small grains | onfarm-testing | draft | crop group |  |
| [legumes-onfarm-testing](protocols/legumes-onfarm-testing) | Grain legumes | onfarm-testing | draft | crop group |  |
| [rtb-onfarm-testing](protocols/rtb-onfarm-testing) | Roots, tubers and bananas | onfarm-testing | draft | crop group |  |
| [leafy-vegetables-onfarm-testing](protocols/leafy-vegetables-onfarm-testing) | Leafy vegetables | onfarm-testing | draft | crop group |  |
| [fruit-vegetables-onfarm-testing](protocols/fruit-vegetables-onfarm-testing) | Fruit vegetables | onfarm-testing | draft | crop group |  |
| [root-bulb-vegetables-onfarm-testing](protocols/root-bulb-vegetables-onfarm-testing) | Root and bulb vegetables | onfarm-testing | draft | crop group |  |
| [oilseeds-spices-onfarm-testing](protocols/oilseeds-spices-onfarm-testing) | Oilseeds and spices | onfarm-testing | draft | crop group |  |
| [tree-crops-onfarm-testing](protocols/tree-crops-onfarm-testing) | Tree crops | onfarm-testing | draft | none |  |
| [core](protocols/core) | all | core | draft | none, crop agnostic |  |
| [consumer-testing](protocols/consumer-testing) | all | consumer-testing | draft | consumer tests |  |
| [amaranth-consumer-testing](protocols/amaranth-consumer-testing) | Leafy vegetables | consumer-testing | draft | consumer tests |  |
| [fingermillet-consumer-testing](protocols/fingermillet-consumer-testing) | Small grains | consumer-testing | draft | consumer tests |  |
| [fonio-consumer-testing](protocols/fonio-consumer-testing) | Small grains | consumer-testing | draft | consumer tests |  |
| [pigeonpea-consumer-testing](protocols/pigeonpea-consumer-testing) | Grain legumes | consumer-testing | draft | consumer tests |  |
| [pumpkin-consumer-testing](protocols/pumpkin-consumer-testing) | Fruit vegetables | consumer-testing | draft | consumer tests |  |
| [jutemallow-consumer-testing](protocols/jutemallow-consumer-testing) | Leafy vegetables | consumer-testing | draft | consumer tests |  |
| [turkeyberry-consumer-testing](protocols/turkeyberry-consumer-testing) | Fruit vegetables | consumer-testing | draft | consumer tests |  |
| [bambaragroundnut-consumer-testing](protocols/bambaragroundnut-consumer-testing) | Grain legumes | consumer-testing | draft | consumer tests |  |
| [jackfruit-consumer-testing](protocols/jackfruit-consumer-testing) | Tree crops | consumer-testing | draft | consumer tests |  |
| [leafy-vegetables-consumer-testing](protocols/leafy-vegetables-consumer-testing) | Leafy vegetables | consumer-testing | draft | consumer tests |  |
| [rice-consumer-testing](protocols/rice-consumer-testing) | Cereals | consumer-testing | draft | consumer tests |  |
| [wheat-consumer-testing](protocols/wheat-consumer-testing) | Cereals | consumer-testing | draft | consumer tests |  |
| [barley-consumer-testing](protocols/barley-consumer-testing) | Cereals | consumer-testing | draft | consumer tests |  |
| [pearlmillet-consumer-testing](protocols/pearlmillet-consumer-testing) | Small grains | consumer-testing | draft | consumer tests |  |
| [banana-consumer-testing](protocols/banana-consumer-testing) | Roots, tubers and bananas | consumer-testing | draft | consumer tests |  |
| [sorghum-consumer-testing](protocols/sorghum-consumer-testing) | Small grains | consumer-testing | draft | consumer tests |  |

Status moves from `draft` (questions built from the evidence, ClimMob template to create or update) to `rendered` (SOPs rendered from the updated ClimMob template and under review) to `published` (standalone Zenodo record with a DOI). Earlier protocols merged into one protocol per crop (the seed-systems surveys, sweet potato breeding, West African cassava, millet) are retired: [data/retired-protocols.csv](data/retired-protocols.csv) names the protocol that replaces each one, and the published sweet potato breeding SOP stays citable at its DOI.

## Publishing on Zenodo

Every protocol is a standalone Zenodo record with its own DOI, holding the SOP in all its languages. The repository itself is the collection record, [10.5281/zenodo.18428279](https://doi.org/10.5281/zenodo.18428279). The two are linked both ways.

1. Fill `protocol-metadata.xlsx` and render the protocol with `script/04-render-protocols.R`. Review the docx files, then convert them to pdf with `script/05-render-pdf.R`, which needs [LibreOffice](https://www.libreoffice.org).
2. Run `script/helper/helper-03-parse-protocol-metadata-as-json.R` to write `zenodo-metadata.json`. It adds `IsPartOf` the collection.
3. Upload the PDFs as a new record, or a new version of the existing record, using that metadata.
4. Add the concept DOI (all versions) to `protocols.csv` and set the status to `published`.
5. Run `script/helper/helper-02-parse-metadata-as-json.R`. It lists every published protocol as `HasPart` of the collection for its next release.

Always cite the concept DOI, never a version DOI.

### Releasing the collection

1. Edit `metadata/project-metadata.xlsx`, the single source of the collection's title, version, date, description, authors and funding.
2. Run `script/helper/helper-01-parse-metadata-as-cff.R` and `script/helper/helper-02-parse-metadata-as-json.R`. They write `CITATION.cff`, `metadata/project-metadata.json` and `.zenodo.json`.
3. Set the version in `version.json` and add the release to `CHANGELOG.md`.
4. Publish a GitHub release tagged with the version. Zenodo reads `.zenodo.json` and adds the release as a new version of the collection record.

## Scripts

The scripts in `script/` are numbered in the order of the work. All read the ClimMob API key from the `CLIMMOB_API_KEY` environment variable.

| Script | What it does | Writes to ClimMob |
|---|---|---|
| `01-get-surveys.R` | Lists the ClimMob projects and their questions into `data/sops-1000farms.csv` and `data/surveys-sops-1000farms.csv`, and the library question ids into `data/library-1000farms.csv` | No |
| `02-sync-templates.R` | Syncs each ClimMob template with its protocol. Its dry run writes the plan and the changelog entry, its live run creates the new questions and applies the plan | Yes, after a dry run |
| `03-export-templates.R` | Writes `template.csv` for every protocol linked to a ClimMob template, after a sync, to record what it holds | No |
| `04-render-protocols.R` | Renders the question files and SOPs from ClimMob | No |
| `05-render-pdf.R` | Converts the rendered SOPs to pdf | No |
| `06-template-to-xlsform.R` | Turns a protocol's `template.csv` into ODK XLSForms, one per form, for teams that do not use ClimMob | No |
| `07-probe-form-editing.R` | Tests removing and reordering questions in one project, then restores it | Yes, after a dry run |

`script/helper/` holds the functions they share.

## Adding a protocol

1. Ask the maintainers to add the protocol. Draft protocols are generated from the trait evidence, which stays private until it is published, and the build writes the folder, `traits.csv`, `questions-en.csv` and the English SOP.
2. Create the project in the ClimMob platform (the API cannot create projects), and add its code to `protocols.csv`. `script/02-sync-templates.R` then fills its forms from `questions-en.csv`, one ClimMob group per `section`, named by its number only, so each becomes one screen in ODK Collect in every language.
3. Render from ClimMob with `script/04-render-protocols.R`.
4. Follow the steps under Publishing on Zenodo.

## Template CSV

Each protocol linked to a ClimMob template gets a `template.csv` that describes that template in one file, one row per question in form order. The columns give the form (registration or a data collection moment, with its days after registration), the group, the ClimMob library question (id and code), its type, texts, ranking or comparison statements, flags and options. Options read `code=label | code=label`, with ` [other]` or ` [na]` after a label to mark it. The full column list is in `script/helper/helper-05-template-csv.R`.

- `script/03-export-templates.R` writes `protocols/<protocol_id>/template.csv` for every protocol from its ClimMob template. It only reads from ClimMob. Never edit these files by hand.
- `script/06-template-to-xlsform.R` turns a protocol's `template.csv` into ODK XLSForms, one per form, in `protocols/<protocol_id>/xlsform/`. Each ClimMob group becomes one screen, and each ranking a best and a worst choice among options A, B and C. They load in ODK Collect, KoboToolbox or FormShare.

## Syncing with ClimMob

![From the evidence to the ClimMob templates. The trial evidence, the target product profiles and the crop team reviews feed the build, which writes each protocol. Script 02 keeps each ClimMob template in step with its protocol, and scripts 03 to 06 record the templates and render the SOPs and ODK forms.](docs/figures/workflow.svg)

The protocols are the source of truth and the ClimMob templates follow them. [docs/climmob-sync.md](docs/climmob-sync.md) describes the workflow in full.

1. Pull the question library with `script/01-get-surveys.R`.
2. Rebuild the protocols (maintainers), so `questions-en.csv` reads the newest library.
3. Run `script/02-sync-templates.R` with `dry_run = TRUE`. For each template it writes `sync/<protocol_id>/plan.csv` (what to create, add, move and remove) and `changes.md` (the changelog entry).
4. Review the plans, then run it with `dry_run = FALSE`. It creates the new questions once, records their ids in `data/climmob-new-questions.csv`, applies each plan, checks the template against the protocol in `verify.csv` and adds the entry to the protocol's `CHANGELOG.md`.
5. Record what the templates now hold with `script/03-export-templates.R`, and render with `script/04-render-protocols.R`.

### What the ClimMob API does not do

Tested on 1000farms in November 2026, against the [API documentation](https://documenter.getpostman.com/view/13253300/TVYGcxau).

- `createQuestion` requires `question_lang`, which the documentation leaves out.
- `createProject` rejects every documented field set, so projects are created in the platform.
- `question_sensitive` and `question_anonymity` cannot be set through the API.
- Question texts longer than about 120 characters are rejected.
- Translations of library questions can be added through the API (`multiLanguageQuestion`, read back with `readMultiLanguagesFromQuestion`). The new questions to translate are listed in `data/translations/new-questions.csv`.
- Removing questions from a form (`deleteQuestionFromGroupRegistry`, `deleteQuestionFromGroupAssessment`) and ordering them (`orderRegistryQuestions`, `orderAssessmentQuestions`) exist in the ClimMob source but are still untested from R. `script/07-probe-form-editing.R` tests them on one project with no registrations and restores the form. Run it before the first live sync.
- The ClimMob source shows that an order call rewrites the whole form, so it also moves questions between groups, and that it must list every group and every question of the form.
- The final flag of a data collection moment cannot be changed after it is created (`updateProjectAssessment` takes only the name and the days).
- Every change to a form is refused once its registration or data collection has started.

## Review

The protocols of version v2026-12-16 are drafts under review with the crop teams. To review one, follow [docs/review-guide.md](docs/review-guide.md): check its questions, traits and SOP, and write your proposals in `protocols/<protocol_id>/review.md` in a pull request. The maintainers apply them and rebuild.

## What is new

See [CHANGELOG.md](CHANGELOG.md).

## Contribute

You can suggest edits via GitHub Issues, fork the repository for your own project, or contribute improvements via pull request.

## References

- de Sousa K, van Etten J, Manners R, et al. (2024). The tricot approach: an agile framework for decentralized on-farm testing supported by citizen science. A retrospective. Agronomy for Sustainable Development 44, 8. https://doi.org/10.1007/s13593-023-00937-1
- [ClimMob](https://climmob.net), the platform that runs the trials.
- [GloMIP](https://glomip.cgiar.org), the CGIAR target product profiles.
- [FAIR Principles](https://www.go-fair.org/fair-principles/)
- [DataCite Metadata Schema](https://schema.datacite.org/)

## Cite

Cite the collection by its concept DOI, which always resolves to the latest version.

> Cremaschi A, Laporte M-A, Manners R, Nyirahabimana H, de Sousa K (2026). tricot protocols. Data-driven standard operating procedures for on-farm and consumer testing. Version v0.2.0. Zenodo. https://doi.org/10.5281/zenodo.18428279

Cite a single protocol by its own concept DOI in `protocols.csv` once it is published. tricot protocols is part of maniva, https://doi.org/10.5281/zenodo.24011051.

## License

Protocols and documentation are released under [CC BY 4.0](LICENSE), with rights held by the International Plant Genetic Resources Institute (Bioversity International).

<!-- badges: start -->
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.18428279.svg)](https://doi.org/10.5281/zenodo.18428279)
[![ProjStatus](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![Lifecycle](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![License](https://img.shields.io/badge/license-CC%20BY%204.0-blue.svg)](https://creativecommons.org/licenses/by/4.0/)
<!-- badges: end --> 

<a href="https://github.com/AgrDataSci/maniva"><img src="docs/maniva-logo.svg" alt="Part of maniva" height="64" align="right"></a>

## Standard operating procedures for citizen science experiments using the tricot approach
> Almendra Cremaschi, Marie-Angélique Laporte, Rhys	Manners, Hyacinthe	Nyirahabimana, Kauê de Sousa

# tricot protocols

This repository holds the **standard operating procedures (SOPs)** for running **tricot** (triadic comparison of technology options) on-farm trials. Each SOP is generated from a project template on [ClimMob](https://climmob.net), so the document a team reads and the survey farmers answer always match. The SOPs are multilingual and FAIR (Findable, Accessible, Interoperable, Reusable).

tricot-protocols is the protocols layer of the [maniva suite](https://github.com/AgrDataSci/maniva). Start there for the full picture. This repository also works on its own.

## What is tricot?

tricot is a participatory research approach where farmers test and compare three crop varieties (or technologies) on their own farms. It supports decentralized experimentation and citizen science while generating valuable data for breeding programs and food system actors. More at [https://climmob.net](https://climmob.net)

## Who uses it

NARS breeding teams and CGIAR programmes running late-stage on-farm testing, product development teams and seed companies, and anyone planning a tricot trial. The SOPs answer one question. How do I set up, run and survey a tricot trial for this crop?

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

- **Obligatory.** Overall performance, overall versus the farmer's own variety and grow again are asked in every protocol.
- **Core.** Yield and marketability are asked in every on-farm protocol. Consumer tests ask intention to buy, the consumer counterpart of marketability.
- **Crop or crop group.** Every other trait is crop or crop-group specific. It stays when the trials of that crop, or of its crop group, show that it drove overall choice, or when a GloMIP target product profile holds it essential. A trait that drives choice in one region of the crop but not in another is optional.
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
protocols.csv                  registry, one row per protocol, the single source of truth
protocols/<protocol_id>/
  README.md                    protocol card with status, ClimMob template, DOI and languages
  traits.csv                   every trait considered, its decision (obligatory, core, required, optional, folded, drop) and why
  template-changes.md          what to change in the ClimMob template
  drafts/                      project drafts that fed the protocol, when there are any
  protocol-metadata.xlsx       metadata, crop, authors, funders and plot size
  CHANGELOG.md                 changes between Zenodo versions
  questions-<lang>.csv         questions of the protocol by data collection moment and section (generated)
  sop/                         SOPs, <protocol_id>-sop-<lang>.md to read and review, and the same as .docx
  logs/<version>/              ClimMob survey, clean question list and session info of each render
  zenodo-metadata.json         DataCite metadata of the standalone record (generated)
data/tpp/                      GloMIP target product profile traits mapped to tricot traits
data/trait-questions.csv       ClimMob question for each harmonised trait name
data/socioeconomic-questions.csv  socio-economic questions asked in every protocol, and why
data/climmob-alignment.csv     each ClimMob project on the 1000farms server: its protocol, what to do with it, and the ranked traits to add or remove
data/sops-1000farms.csv        ClimMob projects on the 1000farms server, from script/helper/01-get-surveys-from-sops.R
data/surveys-sops-1000farms.csv  their questions, which the build reads as the question library
data/protocol-authors.csv      crop-team authors of each protocol, listed before the curators
data/subproject-profiles.csv   traits each PDFF sub-project names, and its form in protocols/<id>/profiles/
data/question-wording-fixes.csv  wording fixes for existing ClimMob library questions, to apply once in the library
data/                          text and figures shared by every SOP
  crops.csv                    crops, aliases, scientific names, crop group and own protocol
  crop-groups.csv              crop groups and their default protocol
metadata/                      metadata of the collection record
script/                        rendering and metadata scripts
docs/                          design rules, review guide, paper describing the repository; figures/ holds the two summary figures
```

Each crop has one on-farm protocol, used by breeding, seed system and variety release projects alike. What differs by goal is an optional moment, such as the technician measurements for breeding and seed system goals, and crops eaten as different products (banana, cassava) have one post-harvest module per product. Protocol IDs follow `<crop>-<use case>[-<region>]`. The use cases are

- `variety-testing`, the full SOP for on-farm variety testing
- `consumer-testing`, centralized tasting or market tests with consumers
- `core`, on-farm trials without a defined crop

## Protocols

| Protocol | Crop group | Use case | Status | Evidence | DOI |
|---|---|---|---|---|---|
| [maize-variety-testing](protocols/maize-variety-testing) | Cereals | variety-testing | draft | crop |  |
| [rice-variety-testing](protocols/rice-variety-testing) | Cereals | variety-testing | draft | crop |  |
| [wheat-variety-testing](protocols/wheat-variety-testing) | Cereals | variety-testing | draft | crop |  |
| [barley-variety-testing](protocols/barley-variety-testing) | Cereals | variety-testing | draft | crop |  |
| [sorghum-variety-testing](protocols/sorghum-variety-testing) | Small grains | variety-testing | draft | crop |  |
| [pearlmillet-variety-testing](protocols/pearlmillet-variety-testing) | Small grains | variety-testing | draft | crop |  |
| [bean-variety-testing](protocols/bean-variety-testing) | Grain legumes | variety-testing | draft | crop |  |
| [groundnut-variety-testing](protocols/groundnut-variety-testing) | Grain legumes | variety-testing | draft | crop |  |
| [chickpea-variety-testing](protocols/chickpea-variety-testing) | Grain legumes | variety-testing | draft | crop |  |
| [fababean-variety-testing](protocols/fababean-variety-testing) | Grain legumes | variety-testing | draft | crop |  |
| [lentil-variety-testing](protocols/lentil-variety-testing) | Grain legumes | variety-testing | draft | crop group |  |
| [soybean-variety-testing](protocols/soybean-variety-testing) | Grain legumes | variety-testing | draft | crop group |  |
| [cowpea-variety-testing](protocols/cowpea-variety-testing) | Grain legumes | variety-testing | draft | crop |  |
| [pigeonpea-variety-testing](protocols/pigeonpea-variety-testing) | Grain legumes | variety-testing | draft | crop group |  |
| [cassava-variety-testing](protocols/cassava-variety-testing) | Roots, tubers and bananas | variety-testing | draft | crop |  |
| [sweetpotato-variety-testing](protocols/sweetpotato-variety-testing) | Roots, tubers and bananas | variety-testing | draft | crop |  |
| [potato-variety-testing](protocols/potato-variety-testing) | Roots, tubers and bananas | variety-testing | draft | crop |  |
| [yam-variety-testing](protocols/yam-variety-testing) | Roots, tubers and bananas | variety-testing | draft | crop group |  |
| [banana-variety-testing](protocols/banana-variety-testing) | Roots, tubers and bananas | variety-testing | draft | crop group |  |
| [forages-variety-testing-tropics](protocols/forages-variety-testing-tropics) | Forages | variety-testing | draft | crop group |  |
| [forages-variety-testing-nordic](protocols/forages-variety-testing-nordic) | Forages | variety-testing | draft | crop group |  |
| [amaranth-variety-testing](protocols/amaranth-variety-testing) | Leafy vegetables | variety-testing | draft | crop |  |
| [jutemallow-variety-testing](protocols/jutemallow-variety-testing) | Leafy vegetables | variety-testing | draft | crop group |  |
| [bambaragroundnut-variety-testing](protocols/bambaragroundnut-variety-testing) | Grain legumes | variety-testing | draft | crop group |  |
| [chayote-variety-testing](protocols/chayote-variety-testing) | Fruit vegetables | variety-testing | draft | crop group |  |
| [fingermillet-variety-testing](protocols/fingermillet-variety-testing) | Small grains | variety-testing | draft | crop |  |
| [fonio-variety-testing](protocols/fonio-variety-testing) | Small grains | variety-testing | draft | crop group |  |
| [horsegram-variety-testing](protocols/horsegram-variety-testing) | Grain legumes | variety-testing | draft | crop group |  |
| [jackfruit-variety-testing](protocols/jackfruit-variety-testing) | Tree crops | variety-testing | draft | none |  |
| [peachpalm-variety-testing](protocols/peachpalm-variety-testing) | Tree crops | variety-testing | draft | none |  |
| [pumpkin-variety-testing](protocols/pumpkin-variety-testing) | Fruit vegetables | variety-testing | draft | crop group |  |
| [turkeyberry-variety-testing](protocols/turkeyberry-variety-testing) | Fruit vegetables | variety-testing | draft | crop group |  |
| [wingedbean-variety-testing](protocols/wingedbean-variety-testing) | Grain legumes | variety-testing | draft | crop group |  |
| [cereals-variety-testing](protocols/cereals-variety-testing) | Cereals | variety-testing | draft | crop group |  |
| [small-grains-variety-testing](protocols/small-grains-variety-testing) | Small grains | variety-testing | draft | crop group |  |
| [legumes-variety-testing](protocols/legumes-variety-testing) | Grain legumes | variety-testing | draft | crop group |  |
| [rtb-variety-testing](protocols/rtb-variety-testing) | Roots, tubers and bananas | variety-testing | draft | crop group |  |
| [leafy-vegetables-variety-testing](protocols/leafy-vegetables-variety-testing) | Leafy vegetables | variety-testing | draft | crop group |  |
| [fruit-vegetables-variety-testing](protocols/fruit-vegetables-variety-testing) | Fruit vegetables | variety-testing | draft | crop group |  |
| [root-bulb-vegetables-variety-testing](protocols/root-bulb-vegetables-variety-testing) | Root and bulb vegetables | variety-testing | draft | crop group |  |
| [oilseeds-spices-variety-testing](protocols/oilseeds-spices-variety-testing) | Oilseeds and spices | variety-testing | draft | crop group |  |
| [tree-crops-variety-testing](protocols/tree-crops-variety-testing) | Tree crops | variety-testing | draft | none |  |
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
| [sorghum-consumer-testing](protocols/sorghum-consumer-testing) | Small grains | consumer-testing | draft | consumer tests |  |

Status moves from `draft` (questions built from the evidence, ClimMob template to create or update) to `rendered` (SOPs rendered from the updated ClimMob template and under review) to `published` (standalone Zenodo record with a DOI). Earlier protocols merged into one protocol per crop (the seed-systems surveys, sweet potato breeding, West African cassava, millet) are retired: [data/retired-protocols.csv](data/retired-protocols.csv) names the protocol that replaces each one, and the published sweet potato breeding SOP stays citable at its DOI.

## Publishing on Zenodo

Every protocol is a standalone Zenodo record with its own DOI, holding the SOP in all its languages. The repository itself is the collection record, [10.5281/zenodo.18428279](https://doi.org/10.5281/zenodo.18428279). The two are linked both ways.

1. Fill `protocol-metadata.xlsx` and render the SOP with `script/01-render-protocols.R`. Review the docx files, then convert them to pdf with `script/02-render-pdf.R`, which needs [LibreOffice](https://www.libreoffice.org).
2. Run `script/helper/helper-03-parse-protocol-metadata-as-json.R` to write `zenodo-metadata.json`. It adds `IsPartOf` the collection.
3. Upload the PDFs as a new record, or a new version of the existing record, using that metadata.
4. Add the concept DOI (all versions) to `protocols.csv` and set the status to `published`.
5. Run `script/helper/helper-02-parse-metadata-as-json.R`. It lists every published protocol as `HasPart` of the collection for its next release.

Always cite the concept DOI, never a version DOI.

## Adding a protocol

1. Ask the maintainers to add the protocol. Draft protocols are generated from the trait evidence, which stays private until it is published, and the build writes the folder, `traits.csv`, `questions-en.csv` and the English SOP.
2. Create the project template on ClimMob from `questions-en.csv`, one ClimMob section per `section`, named by its number only, so each becomes one screen in ODK Collect in every language.
3. Add the template code to `protocols.csv`, then render from ClimMob with `script/01-render-protocols.R`.
4. Follow the steps under Publishing on Zenodo.

## Review

The protocols of version v2026-12-16 are drafts under review with the crop teams. To review one, follow [docs/review-guide.md](docs/review-guide.md): check its questions, traits and SOP, and write your proposals in `protocols/<protocol_id>/review.md` in a pull request. The maintainers apply them and rebuild.

## Contribute

You can suggest edits via GitHub Issues, fork the repository for your own project, or contribute improvements via pull request.

## References

- [FAIR Principles](https://www.go-fair.org/fair-principles/)
- [DataCite Metadata Schema](https://schema.datacite.org/)

## License

Protocols and documentation are released under [CC BY 4.0](LICENSE), with rights held by the International Plant Genetic Resources Institute (Bioversity International).

# Turkey berry consumer testing

Version: v2026-12-16 (data-driven draft)  
Crop: turkey berry  
Protocol ID: turkeyberry-consumer-testing  
Authors: Almendra Cremaschi (DataCurator), Marie-Angélique Laporte (DataManager), Kauê de Sousa (Editor)  
Institution: Bioversity International  
DOI: cite the tricot protocols collection, 10.5281/zenodo.18428279

## Introduction

This SOP describes a centralized consumer evaluation of turkey berry varieties with the tricot approach. Each participant receives three samples, labelled A, B and C, each from a different variety, and ranks the best and the worst for each trait. The traits come from the consumer tests in tricot-data and from the project drafts, so the survey asks only what drives consumer choice.

### How the traits were chosen

The questions follow two principles.

- **Data-driven.** Taste and texture come first, because they drove overall acceptability in the consumer tests of tricot-data. Crop-specific sensory traits (bitterness, grittiness, sweetness, sourness) come from the crop team's project draft.
- **Just enough.** A consumer test has one data collection moment, so it asks at most five ranked traits, overall acceptability included, and a short profile of the participant. Colour, appearance and aroma drove acceptability weakly or have no data yet, so they are optional.

Overall acceptability is obligatory, and intention to buy is core in every consumer test. Intention to buy asks how willing the consumer is to buy the variety if it were sold in the market. It is the consumer counterpart of marketability, which on-farm protocols ask of farmers as how easily they could sell the harvest. The evidence for each trait is in `traits.csv` beside this document.

The venue of the session (market, school, restaurant, household) is the same for every participant, so record it once in the project metadata, not in the form. Each participant's record carries the GPS location where the package was delivered (Point of delivery).

## Scope

**Coverage.** This SOP covers the trial design, the data collection moments, the questions and basic data management of the trial.

**Exclusions.** It does not cover the selection of varieties or participants, seed multiplication, laboratory analysis or advanced statistical analysis.

**Intended audience.** Breeders, agronomists, genebank staff, NGOs, farmer organisations, students and researchers who run tricot trials.

## Informed consent

Consent is obtained from every participant before any data collection. Participation is voluntary, and participants may decline any question or withdraw at any time. Only adults take part. Names and telephone numbers are personal data and are pseudonymized in ClimMob before any analysis.

## Trial design

Varieties come from one season and are handled alike, so differences reflect the variety and not the handling. Samples carry random three-digit codes known only to the coordinator and the cook. Each participant tastes three samples, A, B and C, in a random order. One reference entry, the product most commonly bought in the area, is allocated like any other entry.

Each entry is ranked at least 80 times, so the minimum number of participants is entries × 80 ÷ 3.

## Data collection moments

| Moment | When |
|---|---|
| Registration | One sitting at the tasting session: consent, tasting and ranking, then the participant's profile |

## Survey components

### Registration

Table 1. Registration questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Consent | Are you willing to participate in the tricot trial? | question |  | 2290 |
| 2 | Package code | Package code | question |  | 162 |
| 3 | Gender | Please select your gender | question |  | 2635 |
| 3 | Age | Please indicate your age | question |  | 1548 |
| 4 | Point of delivery | Please register the GPS location where the package was delivered | question |  | 206 |
| 5 | Taste | Which option has the best taste?; Which option has the worst taste? | ranked trait |  | 1562 |
| 6 | Intention to buy | If these were sold in the market, which sample would you most like to buy?; If these were sold in the market, which sample would you least like to buy? | ranked trait |  | new |
| 7 | Texture | Which sample has the best texture?; Which sample has the worst texture? | ranked trait |  | new |
| 8 | Bitterness | Which sample is the least bitter?; Which sample is the most bitter? | ranked trait |  | new |
| 9 | Overall acceptability | Overall, which option was the best?; Overall, which option was the worst? | ranked trait |  | 204 |
| 10 | Best why | Why did you choose this option as the best? | question |  | 1596 |
| 10 | Worst why | Why did you choose this option as the worst? | question |  | 1704 |
| 11 | Overall vs Usual | Is option A, B, C better or worse than the one you usually eat? | option comparison | better; worse | new |
| 12 | Perceived difference | Did you notice a difference between the three samples? | select one | yes, clearly; yes, slightly; no | new |
| 13 | Product source | Where do you usually get {your tricot crop}? | select multiple | own farm or garden; local market; supermarket; street vendor or restaurant; other | new |
| 13 | Consumption frequency | How often do you eat {your tricot crop}? | select one | daily; weekly; monthly; rarely; never | new |

## Traits and evidence

Every trait considered for this protocol, with the decision and the reason. TPP is the share of GloMIP target product profiles of the crop that hold the trait essential.

| Trait | Decision | TPP | Reason |
|---|---|---|---|
| Overall preference | Obligatory |  | overall acceptability, obligatory in every tricot protocol |
| Taste | Core |  | drove overall acceptability in the consumer tests of cassava, potato and sweet potato |
| Intention to buy | Core |  | how willing the consumer is to buy it if it were sold in the market; on-farm protocols ask marketability instead, how easily the farmer could sell the harvest |
| Texture | Required |  | texture (firmness) drove acceptability in the consumer tests |
| Bitterness | Required |  | sensory defect or attribute that the crop team flagged in the project draft |
| Fruit size raw | Optional |  | named in the crop's PDFF mini project; asked where the project tests that product |
| Shelf life | Optional |  | named in the crop's PDFF mini project; asked where the project tests that product |
| Appearance | Optional |  | colour drove acceptability weakly in tricot-data |
| Color cooked | Optional |  | colour drove acceptability weakly in tricot-data |
| Aroma (smell) | Optional |  | asked in the project drafts; no consumer data yet |

## Data management and analysis

Data are collected in ClimMob, pseudonymized, and published in tricot-data under CC0 1.0 after the data producers approve. Analysis follows tricot-analysis-workflows (https://github.com/AgrDataSci/tricot-analysis-workflows). After one or two seasons, the use case which-traits-drive-preference shows which traits drove overall performance in this trial, and feeds the next version of this protocol.

## Other resources

- tricot data: https://github.com/AgrDataSci/tricot-data
- tricot analysis workflows: https://github.com/AgrDataSci/tricot-analysis-workflows
- Experimental Design Workshop: https://github.com/AgrDataSci/tricot-workshop
- ClimMob guides: https://learn.climmob.net

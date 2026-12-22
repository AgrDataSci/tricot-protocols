# Forages on-farm testing for Nordic conditions

Version: v2026-12-16 (data-driven draft)  
Crop: forages  
Protocol ID: forages-onfarm-testing-nordic  
Authors: Almendra Cremaschi (DataCurator), Marie-Angélique Laporte (DataManager), Kauê de Sousa (Editor)  
Institution: Bioversity International  
DOI: cite the tricot protocols collection, 10.5281/zenodo.18428279

## Introduction

This SOP describes the procedure for testing forages varieties on farm with the tricot approach and the ClimMob platform (https://climmob.net). Each participant grows three varieties side by side on their own farm and ranks them for each trait, from establishment to harvest.

### How the traits were chosen

The questions follow three principles.

- **Data-driven.** The traits come first that drove farmers' overall choice in past tricot trials of this crop, or of its crop group where the crop has few trials. Trait preferences are crop specific, so evidence is never borrowed from other crop groups. A trait that drives overall in one region of the crop but not in another is optional, to ask where it applies. Evidence level for this protocol is **crop group**.
- **Just enough.** A trait that never drove overall, that farmers could not tell apart, or that repeats another trait is dropped. Specific pests and diseases fold into one question unless a target product profile names them.
- **Aligned with TPPs.** Traits that GloMIP target product profiles hold essential, and that farmers can rank on their own plots, stay in the survey even where tricot has little data.

Overall performance, overall versus the farmer's own variety and grow again are obligatory in every tricot protocol. Yield and marketability are core traits of every tricot protocol, and `traits.csv` reports their evidence for this crop. Only the socio-economic and plot questions are the same for every crop. The evidence for each trait is in `traits.csv` beside this document.

## Scope

**Coverage.** This SOP covers the trial design, the data collection moments, the questions and basic data management of the trial.

**Exclusions.** It does not cover the selection of varieties or participants, seed multiplication, laboratory analysis or advanced statistical analysis.

**Intended audience.** Breeders, agronomists, genebank staff, NGOs, farmer organisations, students and researchers who run tricot trials.

## Informed consent

Consent is obtained from every participant before any data collection. Participation is voluntary, and participants may decline any question or withdraw at any time. Only adults take part. Names and telephone numbers are personal data and are pseudonymized in ClimMob before any analysis.

## Trial design

The three sub-plots, A, B and C, are planted on the same day, with the same dimensions and management, close to each other. Where land allows, the farmer plants their own variety beside them as a fourth plot, compared at the end of the season with options A, B and C (Overall vs Local). Checks follow the team rule. They come from the TPP when one exists, and always include a market check, a popular landrace and, where varieties were released, the variety released in previous years.

Sub-plot size follows the product management team of the crop and is recorded in the trial metadata. Metric yield is measured by trained technicians on a subsample of farms, with the optional technician form.

## Data collection moments

| Moment | When |
|---|---|
| Registration | At sowing, with the participant: only age and gender about the person |
| Advisor input | By the advisor (such as NLR), from the soil analysis of the field |
| Establishment year - summer | In the summer of the sowing year, once the options have come up |
| Establishment year - autumn | In the autumn of the sowing year, after the last harvest |
| Winter | Each winter; ask in early spring if the field cannot be reached |
| Spring | Each spring, when growth starts |
| Summer | Each summer of a production year |
| Autumn | Each autumn of a production year, after the last harvest |

## Survey components

### Registration

Table 1. Registration questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Consent | Are you willing to participate in the tricot trial? | question |  | 2290 |
| 2 | Package code | Package code | question |  | 162 |
| 3 | Participant name | Participant name | question |  | 199 |
| 3 | Telephone | Please indicate your telephone number | question |  | 1547 |
| 4 | Age | Please indicate your age | question |  | 1548 |
| 4 | Gender | Please select your gender | question |  | 2635 |
| 5 | e-mail | Participant email address | question |  | 3460 |
| 6 | Trial GPS | The GPS location of the on-farm trial | question |  | 1531 |
| 7 | Planting date | Date of trial establishment | question |  | 1530 |
| 8 | Previous land use | What was the previous land use of the on-farm plot site? | question |  | 1536 |
| 9 | Fallow | Did you fallow the area before sowing? | question |  | 3511 |
| 10 | Trial sketch | Submit an image with the sketch of the tricot plots | question |  | 3378 |

### Advisor input

Table 2. Advisor input questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Soil type | What type of soil is at the sowing area? | question |  | 3380 |
| 2 | Soil pH | What is the pH of the soil at sowing area? | question |  | 3379 |
| 3 | Soil organic matter | What is the soil organic matter content of the experimental plots? | question |  | 4742 |
| 4 | Soil organic class | Is the soil organic matter assessment stated as loss on ignition, mold content or mold class? | question |  | 4743 |
| 5 | Soil P-AL | What is the P-AL (soil supply of phosphate) at sowing area? | question |  | 4535 |
| 6 | Soil K-AL | What is the K-AL (soil supply of potassium) at sowing area? | question |  | 4536 |
| 7 | Soil Mg-AL | What is the Mg-AL (soil supply of magnesium) at sowing area? | question |  | 4537 |
| 8 | Soil Ca-AL | What is the Ca-AL (soil supply of calcium) at the sowing area? | question |  | 4538 |

### Establishment year - summer

Table 3. Establishment year - summer questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Assessment date | On which date did you do the assessment of your tricot trial? | question |  | 2301 |
| 2 | Establishment speed | Which option had the first establishment?; Which option had the last establishment? | ranked trait |  | 3459 |
| 3 | Adaptation to soil | Which option is most suitable to the soil?; Which option is least suitable to the soil? | ranked trait |  | 2303 |

### Establishment year - autumn

Table 4. Establishment year - autumn questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Assessment date | On which date did you do the assessment of your tricot trial? | question |  | 2301 |
| 2 | Number of mowings | Number of mowings in the season (zero if none) | question |  | 4886 |
| 3 | Number of grazings | Number of grazings | question |  | 4887 |
| 4 | Herbicide use | Did you use herbicides on your plots? | question |  | 2798 |
| 5 | Herbicide name | The name of the herbicide used | question |  | 3513 |
| 6 | Biomass | Which option gave the most biomass?; Which option gave the least biomass? | ranked trait |  | 5025 |
| 7 | Weed tolerance | Which option has less weed cover?; Which option has more weed cover? | ranked trait |  | 3457 |

### Winter

Table 5. Winter questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Ice coverage | Has ice covered the plots? | question |  | 3679 |
| 2 | Ice months | If ice coverage, in which months? | question |  | 4885 |
| 3 | Snow cover months | In which months were the plots covered by snow? | question |  | new |

### Spring

Table 6. Spring questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Assessment date | On which date did you do the assessment of your tricot trial? | question |  | 2301 |
| 2 | Plot loss | Did you lose any of your trial plots? If yes, which one? | question |  | 1606 |
| 2 | Plot loss reason | What was the reason for you losing your plot(s)? | question |  | 2398 |
| 3 | Frost tolerance | Which option is most tolerant to frost or cold temperatures?; Which option is least tolerant to frost or cold temperatures? | ranked trait |  | 2629 |
| 4 | Spring regrowth | Which option has started growing the fastest since the spring began?; Which option has started growing the latest since the spring began? | ranked trait |  | 3516 |

### Summer

Table 7. Summer questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Assessment date | On which date did you do the assessment of your tricot trial? | question |  | 2301 |
| 2 | Herbicide use | Did you use herbicides on your plots? | question |  | 2798 |
| 3 | Herbicide name | The name of the herbicide used | question |  | 3513 |
| 4 | Weed tolerance | Which option has less weed cover?; Which option has more weed cover? | ranked trait |  | 3457 |

### Autumn

Table 8. Autumn questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Assessment date | On which date did you do the assessment of your tricot trial? | question |  | 2301 |
| 2 | Number of mowings | Number of mowings in the season (zero if none) | question |  | 4886 |
| 3 | Number of grazings | Number of grazings | question |  | 4887 |
| 4 | Biomass | Which option gave the most biomass?; Which option gave the least biomass? | ranked trait |  | 5025 |
| 5 | Overall preference | Overall, which option was the best?; Overall, which option was the worst? | ranked trait |  | 204 |
| 6 | Grow again | Which option would you like to grow again in the next season?; Which option would you not like to grow again in the next season? | ranked trait |  | 1739 |
| 7 | Best why | Why did you choose this option as the best? | question |  | 1596 |
| 7 | Worst why | Why did you choose this option as the worst? | question |  | 1704 |

## Traits and evidence

Every trait considered for this protocol, with the decision and the reason. TPP is the share of GloMIP target product profiles of the crop that hold the trait essential.

| Trait | Decision | TPP | Reason |
|---|---|---|---|
| Overall preference | Obligatory |  | obligatory in every tricot protocol |
| Grow again | Obligatory |  | obligatory in every tricot protocol |
| Establishment speed | Required |  | agreed with the INNOFORAGE team for Nordic conditions |
| Adaptation to soil | Required |  | agreed with the INNOFORAGE team for Nordic conditions |
| Biomass | Required |  | agreed with the INNOFORAGE team for Nordic conditions |
| Weed tolerance | Required |  | agreed with the INNOFORAGE team for Nordic conditions |
| Frost tolerance | Required |  | agreed with the INNOFORAGE team for Nordic conditions |
| Spring regrowth | Required |  | agreed with the INNOFORAGE team for Nordic conditions |

## Data management and analysis

Data are collected in ClimMob, pseudonymized, and published in tricot-data under CC0 1.0 after the data producers approve. Analysis follows tricot-analysis-workflows (https://github.com/AgrDataSci/tricot-analysis-workflows). After one or two seasons, the use case which-traits-drive-preference shows which traits drove overall performance in this trial, and feeds the next version of this protocol.

## Other resources

- tricot data: https://github.com/AgrDataSci/tricot-data
- tricot analysis workflows: https://github.com/AgrDataSci/tricot-analysis-workflows
- Experimental Design Workshop: https://github.com/AgrDataSci/tricot-workshop
- ClimMob guides: https://learn.climmob.net

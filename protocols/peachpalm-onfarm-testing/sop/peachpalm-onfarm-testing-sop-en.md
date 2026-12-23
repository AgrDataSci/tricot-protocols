# Peach palm on-farm management testing

Version: v2026-12-16 (data-driven draft)  
Crop: peach palm  
Protocol ID: peachpalm-onfarm-testing  
Authors: Almendra Cremaschi (DataCurator), Marie-Angélique Laporte (DataManager), Kauê de Sousa (Editor)  
Institution: Bioversity International  
DOI: cite the tricot protocols collection, 10.5281/zenodo.18428279

## Introduction

This SOP describes the procedure for testing peach palm varieties on farm with the tricot approach and the ClimMob platform (https://climmob.net). Each participant grows three varieties side by side on their own farm and ranks them for each trait, from establishment to harvest.

### How the traits were chosen

The questions follow three principles.

- **Data-driven.** The traits come first that drove farmers' overall choice in past tricot trials of this crop, or of its crop group where the crop has few trials. Trait preferences are crop specific, so evidence is never borrowed from other crop groups. A trait that drives overall in one region of the crop but not in another is optional, to ask where it applies. Evidence level for this protocol is **none**.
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
| Registration | At the start of the trial, when the practices are explained and the plots marked |
| Baseline (optional) | Before the first application: palm age, soil sample and pest traps |
| Flowering | At flowering, after the practices have been applied |
| Harvest | At the peak of the harvest: July to November in San José del Palmar, January to May in Putumayo, Cauca and Guaviare |
| Harvest - Technician (optional) | At the peak of the harvest, weighed by a technician |
| End of harvest period | Once, when the harvest period ends |
| Socio-economic | At or after registration, before the final analysis |

## Survey components

### Registration

Table 1. Registration questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Consent | Are you willing to participate in the tricot trial? | question |  | 2290 |
| 2 | Package code | Package code | question |  | 162 |
| 3 | Participant name | Participant name | question |  | 199 |
| 3 | Telephone | Please indicate your telephone number | question |  | 1547 |
| 4 | Gender | Please select your gender | question |  | 2635 |
| 4 | Age | Please indicate your age | question |  | 1548 |
| 5 | ADM1 | Name of administrative zone level 1 (state, province, region, etc) | question |  | 2296 |
| 5 | ADM2 | Name of administrative zone level 2 (city, county, town, local govern area, etc) | question |  | 2297 |
| 5 | ADM3 | Name of administrative region level 3 (community, village etc) | question |  | 2298 |
| 6 | Point of delivery | Please register the GPS location where the package was delivered | question |  | 206 |

### Baseline (optional)

Table 2. Baseline (optional) questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Palm age | How old are the palms in the trial? | question |  | 5500 |
| 2 | Soil analysis | Was a soil sample taken? | question |  | 5506 |
| 3 | Trap count | How many weevils were caught per trap in the last month? | question |  | 5505 |

### Flowering

Table 3. Flowering questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Plant damage | Did any plant suffer damage during the trial? | question |  | 1593 |
| 1 | Plant damage how | If any damage, do you know what was the cause for damage in | question |  | 1591 |
| 2 | Flowering | Which option flowered first?; Which option flowered last? | ranked trait |  | 1567 |
| 3 | Stem and leaf colour | Which option has the healthiest stem and leaf colour?; Which option has the least healthy stem and leaf colour? | ranked trait |  | 5494 |

### Harvest

Table 4. Harvest questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Harvesting date | On which day did you harvest the plot? | question |  | 1542 |
| 2 | Fruit health | Which option has the healthiest fruit (no rot, cracks, or damage)?; Which option has the least healthy fruit? | ranked trait |  | 5495 |
| 3 | Bunch weight | Which option has the heaviest bunches?; Which option has the lightest bunches? | ranked trait |  | 5497 |
| 4 | Fruit size | Which option has the biggest fruits?; Which option has the smallest  fruits? | ranked trait |  | 1618 |

### Harvest - Technician (optional)

Table 5. Harvest - Technician (optional) questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Harvesting date | On which day did you harvest the plot? | question |  | 1542 |
| 2 | Weight of 10 fruits | Weigh 10 fruits of each option, in grams | decimal per option |  | 5890 |

### End of harvest period

Table 6. End of harvest period questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Plot loss | Did you lose any of your trial plots? If yes, which one? | question |  | 1606 |
| 1 | Plot loss reason | What was the reason for you losing your plot(s)? | question |  | 2398 |
| 2 | Irrigation | Did you use an irrigation system on your tricot trial? | question |  | 1740 |
| 2 | Fertilizer | Did you use fertilizers on your tricot trial? | question |  | 1741 |
| 2 | Pesticide | Did you use pesticides on your tricot trial? | question |  | 1743 |
| 3 | Rainfall distribution | How was the rainfall during the season? | select one | steady; intermittent; erratic; no rain | 5866 |
| 3 | Temperature | Compared with a normal season, how was the temperature? | select one | warmer than usual; as usual; colder than usual | 5867 |
| 4 | Soil quality | How good is the soil of the trial plot? | select one | good; regular; poor | 5868 |
| 4 | Soil texture | What is the soil texture of the trial plot? | select one | sandy; loamy; clayey | 5869 |
| 5 | Length of the harvest period | Which option gave the longest harvest period?; Which option gave the shortest harvest period? | ranked trait |  | 5498 |
| 6 | Overall preference | Overall, which option was the best?; Overall, which option was the worst? | ranked trait |  | 204 |
| 7 | Best why | Why did you choose this option as the best? | question |  | 1596 |
| 7 | Worst why | Why did you choose this option as the worst? | question |  | 1704 |
| 8 | Comparison with usual practice | Is the practice better or worse than your usual management? | question |  | 5513 |
| 9 | Use again | Which practice(s) would you use again on your palms? | question |  | 5512 |
| 10 | Applications as planned | Did you apply each practice as planned? | question |  | 5508 |
| 11 | Deviation reason | If not, what changed and why? Include any synthetic pesticide applied to the trial plots. | question |  | 5509 |

### Socio-economic

Table 7. Socio-economic questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Sell share | What share of your {your tricot crop} harvest do you usually sell? | question |  | 1750 |
| 1 | Varieties source | What is the source of {your tricot crop} seed? | question |  | 1756 |
| 2 | Education | Please select your highest degree obtained | question |  | 1549 |
| 2 | Civil status | Please indicate your civil status | question |  | 1550 |
| 3 | Household assets | Which of these assets does your household own? | select multiple | table and chairs; mobile phone; bed; mattress; mat; bicycle; motorbike; car; solar energy system; generator; TV set; fridge; gas or electric stove; piped water; bank account; none | 5871 |
| 3 | Land owned | How much land does your household own, in hectares? | decimal |  | 5829 |

## Traits and evidence

Every trait considered for this protocol, with the decision and the reason. TPP is the share of GloMIP target product profiles of the crop that hold the trait essential.

| Trait | Decision | TPP | Reason |
|---|---|---|---|
| Overall preference | Obligatory |  | obligatory in every tricot protocol |
| Flowering | Required |  | agreed with the crop team at the Colombia workshop |
| Stem and leaf colour | Required |  | agreed with the crop team at the Colombia workshop |
| Fruit health | Required |  | agreed with the crop team at the Colombia workshop |
| Bunch weight | Required |  | agreed with the crop team at the Colombia workshop |
| Fruit size | Required |  | agreed with the crop team at the Colombia workshop |
| Length of the harvest period | Required |  | agreed with the crop team at the Colombia workshop |

## Data management and analysis

Data are collected in ClimMob, pseudonymized, and published in tricot-data under CC0 1.0 after the data producers approve. Analysis follows tricot-analysis-workflows (https://github.com/AgrDataSci/tricot-analysis-workflows). After one or two seasons, the use case which-traits-drive-preference shows which traits drove overall performance in this trial, and feeds the next version of this protocol.

## Other resources

- tricot data: https://github.com/AgrDataSci/tricot-data
- tricot analysis workflows: https://github.com/AgrDataSci/tricot-analysis-workflows
- Experimental Design Workshop: https://github.com/AgrDataSci/tricot-workshop
- ClimMob guides: https://learn.climmob.net

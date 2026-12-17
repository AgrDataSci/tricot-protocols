# Pigeonpea on-farm variety testing

Version: v2026-12-16 (data-driven draft)  
Crop: pigeonpea  
Protocol ID: pigeonpea-variety-testing  
Authors: Almendra Cremaschi (DataCurator), Marie-Angélique Laporte (DataManager), Kauê de Sousa (Editor)  
Institution: Bioversity International  
DOI: cite the tricot protocols collection, 10.5281/zenodo.18428279

## Introduction

This SOP describes the procedure for testing pigeonpea varieties on farm with the tricot approach and the ClimMob platform (https://climmob.net). Each participant grows three varieties side by side on their own farm and ranks them for each trait, from establishment to harvest.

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
| Registration | At package distribution, before planting |
| Establishment | Two to four weeks after planting |
| Vegetative | Mid-season, at flowering or when stress and damage are visible |
| Harvest | At harvest of each sub-plot |
| Harvest - Technician (optional) | Optional. For breeding and seed system goals that need measured data: plant population, row layout and weighed yield, by a technician at harvest |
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

### Establishment

Table 2. Establishment questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | On time | Was your trial package delivered on time? | question |  | 1736 |
| 1 | Planting date | Date of trial establishment | question |  | 1530 |
| 2 | Trial GPS | The GPS location of the on-farm trial | question |  | 1531 |
| 3 | Previous land use | What was the previous land use of the on-farm plot site? | question |  | 1536 |
| 3 | Slope | What is the slope of the area where you established your tricot trial? | question |  | 1745 |
| 3 | Plot size | What was the plot size? | question |  | 1776 |
| 3 | Plot size unit | What is the unit used to measure the plot size? | question |  | 1768 |
| 4 | Local variety | What is the name of the local variety planted in the trial as check? | question |  | 1532 |

### Vegetative

Table 3. Vegetative questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Plant damage | Did any plant suffer damage during the trial? | question |  | 1593 |
| 1 | Plant damage how | If any damage, do you know what was the cause for damage in | question |  | 1591 |
| 2 | Diseases resistance | Which option is more resistant to diseases?; Which option is more susceptible to diseases? | ranked trait |  | 1553 |

### Harvest

Table 4. Harvest questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Harvesting date | On which day did you harvest the plot? | question |  | 1542 |
| 1 | Plot loss | Did you lose any of your trial plots? If yes, which one? | question |  | 1606 |
| 1 | Plot loss reason | What was the reason for you losing your plot(s)? | question |  | 2398 |
| 2 | Irrigation | Did you use an irrigation system on your tricot trial? | question |  | 1740 |
| 2 | Fertilizer | Did you use fertilizers on your tricot trial? | question |  | 1741 |
| 2 | Pesticide | Did you use pesticides on your tricot trial? | question |  | 1743 |
| 3 | Rainfall distribution | How was the rainfall during the season? | select one | steady; intermittent; erratic; no rain | new |
| 3 | Temperature | Compared with a normal season, how was the temperature? | select one | warmer than usual; as usual; colder than usual | new |
| 4 | Soil quality | How good is the soil of the trial plot? | select one | good; regular; poor | new |
| 4 | Soil texture | What is the soil texture of the trial plot? | select one | sandy; loamy; clayey | new |
| 5 | Yield | Which option has the higher yield?; Which option has the lower yield? | ranked trait |  | 1558 |
| 6 | Marketability | Which option is easier to sell?; Which option is more difficult to sell? | ranked trait |  | 1561 |
| 7 | Grain size | Which option has the best grain/seed size for the target market?; Which option has the worst grain/seed size for the target market? | ranked trait |  | 1559 |
| 8 | Grain colour | Which option has the best grain/seed colour for the target market?; Which option has the worst grain/seed colour for the target market? | ranked trait |  | 1560 |
| 9 | Pods per plant | Which option has the best number of pods per plant?; Which option has the worst number of pods per plant? | ranked trait |  | 3179 |
| 10 | Seeds per pod | Which option has the higher number of seeds per pod?; Which option has the lower number of seeds per pod? | ranked trait |  | 2527 |
| 11 | Threshability | Which option is easier to thresh?; Which option is more difficult to thresh? | ranked trait |  | 1568 |
| 12 | Overall preference | Overall, which option was the best?; Overall, which option was the worst? | ranked trait |  | 204 |
| 13 | Overall vs Local | Overall, is A, B, C better or worse than the one that you currently grow? | ranked trait |  | 205 |
| 14 | Grow again | Which option would you like to grow again in the next season?; Which option would you not like to grow again in the next season? | ranked trait |  | 1739 |
| 15 | Best why | Why did you choose this option as the best? | question |  | 1596 |
| 15 | Worst why | Why did you choose this option as the worst? | question |  | 1704 |

### Harvest - Technician (optional)

Table 5. Harvest - Technician (optional) questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Plant population | What is the number of plants in | question |  | 1762 |
| 2 | Number of rows | How many rows did you plant for each variety? | question |  | 2783 |
| 3 | Row length | What is the distance between the two most extreme plants in each row? | question |  | 2806 |
| 4 | Row length unit | Please select the unit of measure (If Applicable) | question |  | 2807 |
| 5 | Row distance | How much space did you leave between rows? (If Applicable) | question |  | 2395 |
| 6 | Row distance unit | Please select the unit of measure (If Applicable) | question |  | 2396 |
| 7 | Yield (quantitative) | The yield of | question |  | 1589 |
| 8 | Yield quantitative unit | What was the unit of measure for yield? | question |  | 2399 |

### Socio-economic

Table 6. Socio-economic questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Sell share | What share of your {your tricot crop} harvest do you usually sell? | question |  | 1750 |
| 1 | Varieties source | What is the source of {your tricot crop} seed? | question |  | 1756 |
| 2 | Education | Please select your highest degree obtained | question |  | 1549 |
| 2 | Civil status | Please indicate your civil status | question |  | 1550 |
| 3 | Household assets | Which of these assets does your household own? | select multiple | table and chairs; mobile phone; bed; mattress; mat; bicycle; motorbike; car; solar energy system; generator; TV set; fridge; gas or electric stove; piped water; bank account; none | new |
| 3 | Land owned | How much land does your household own, in hectares? | decimal |  | new |

## Traits and evidence

Every trait considered for this protocol, with the decision and the reason. TPP is the share of GloMIP target product profiles of the crop that hold the trait essential.

| Trait | Decision | TPP | Reason |
|---|---|---|---|
| Overall preference | Obligatory |  | obligatory in every tricot protocol |
| Overall vs Local | Obligatory |  | obligatory in every tricot protocol |
| Grow again | Obligatory |  | obligatory in every tricot protocol |
| Yield | Core | 100% | core trait; drove overall performance in tricot trials of the crop group |
| Marketability | Core |  | core trait; drove overall performance in tricot trials of the crop group |
| Grain size | Required | 92% | drove overall performance in tricot trials of the crop group |
| Diseases resistance | Required | 100% | drove overall performance in tricot trials of the crop group |
| Grain colour | Required | 62% | essential in 62% of GloMIP TPPs; drove overall performance in tricot trials of the crop group |
| Pods per plant | Required | 62% | essential in 62% of GloMIP TPPs; drove overall performance in tricot trials of the crop group |
| Seeds per pod | Required |  | drove overall performance in tricot trials of the crop group |
| Threshability | Required | 62% | essential in 62% of GloMIP TPPs; no tricot data yet |
| Nutritional quality | Optional |  | drove overall performance in tricot trials |
| Flour baking quality | Optional |  | drove overall performance in tricot trials |
| Maturity | Optional | 62% | drove overall performance in tricot trials; essential in 62% of TPPs; asked in the project draft |
| Plant architecture | Optional |  | drove overall performance in tricot trials of the crop group; moved to optional to keep the survey short |
| Biomass yield | Optional |  | drove overall performance in tricot trials of the crop group; moved to optional to keep the survey short |
| Taste | Optional |  | drove overall performance in tricot trials; asked in the project draft |
| Tillering | Optional |  | drove overall performance in tricot trials |
| Drought tolerance | Optional |  | drove overall performance in tricot trials |
| Pest resistance | Optional |  | drove overall performance in tricot trials; covers aphid tolerance; covers pod borer damage; covers pod fly damage |
| Flood tolerance | Optional |  | drove overall performance in tricot trials |
| Haulm yield (biomass) | Optional |  | drove overall performance in tricot trials |
| Harvest labour | Optional |  | drove overall performance in tricot trials of the crop group; moved to optional to keep the survey short |
| Plant survival | Optional |  | drove overall performance in tricot trials |
| Leaf quality | Optional |  | drove overall performance in tricot trials |
| Pod size | Optional |  | drove overall performance in tricot trials; asked in the project draft |
| Branching | Optional |  | drove overall performance in tricot trials; asked in the project draft |
| Vigor | Optional |  | drove overall performance in tricot trials; asked in the project draft |
| Plant height | Optional |  | drove overall performance in tricot trials |
| Germination | Optional |  | drove overall performance in tricot trials |
| Shelling | Optional |  | drove overall performance in tricot trials; asked in the project draft |
| Flowering | Optional |  | drove overall performance in tricot trials |
| Cooking time | Optional |  | drove overall performance in tricot trials; asked in the project draft |
| Emergence | Optional |  | drove overall performance in tricot trials |
| Replanting (supply) | Optional |  | drove overall performance in tricot trials |
| Pod borer damage | Folded | 62% | folded into pest resistance (just enough); asked by the crop team in the project draft; no tricot data to test it yet |
| Striga resistance | Folded |  | folded into pest resistance (just enough); drove overall performance in tricot trials |
| Aphid tolerance | Folded |  | folded into pest resistance (just enough); asked by the crop team in the project draft; no tricot data to test it yet |
| Pod fly damage | Folded |  | folded into pest resistance (just enough); asked by the crop team in the project draft; no tricot data to test it yet |

## Data management and analysis

Data are collected in ClimMob, pseudonymized, and published in tricot-data under CC0 1.0 after the data producers approve. Analysis follows tricot-analysis-workflows (https://github.com/AgrDataSci/tricot-analysis-workflows). After one or two seasons, the use case which-traits-drive-preference shows which traits drove overall performance in this trial, and feeds the next version of this protocol.

## Other resources

- tricot data: https://github.com/AgrDataSci/tricot-data
- tricot analysis workflows: https://github.com/AgrDataSci/tricot-analysis-workflows
- Experimental Design Workshop: https://github.com/AgrDataSci/tricot-workshop
- ClimMob guides: https://learn.climmob.net

# Cassava on-farm variety testing

Version: v2026-12-16 (data-driven draft)  
Crop: cassava  
Protocol ID: cassava-variety-testing  
Authors: Almendra Cremaschi (DataCurator), Marie-Angélique Laporte (DataManager), Kauê de Sousa (Editor)  
Institution: Bioversity International  
DOI: cite the tricot protocols collection, 10.5281/zenodo.18428279

## Introduction

This SOP describes the procedure for testing cassava varieties on farm with the tricot approach and the ClimMob platform (https://climmob.net). Each participant grows three varieties side by side on their own farm and ranks them for each trait, from establishment to harvest.

### How the traits were chosen

The questions follow three principles.

- **Data-driven.** The traits come first that drove farmers' overall choice in past tricot trials of this crop, or of its crop group where the crop has few trials. Trait preferences are crop specific, so evidence is never borrowed from other crop groups. A trait that drives overall in one region of the crop but not in another is optional, to ask where it applies. Evidence level for this protocol is **crop**.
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
| Post-harvest - Boiled roots | Projects whose product is boiled roots only: after harvest, when the roots are processed |
| Post-harvest - Gari and eba | Projects whose product is gari and eba only: after harvest, when the roots are processed |
| Post-harvest - Fufu | Projects whose product is fufu only: after harvest, when the roots are processed |
| End of season | Once, after harvest and processing |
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
| 5 | Germination | Which option germinated more plants?; Which option germinated fewer plants? | ranked trait |  | 1551 |

### Vegetative

Table 3. Vegetative questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Plant damage | Did any plant suffer damage during the trial? | question |  | 1593 |
| 1 | Plant damage how | If any damage, do you know what was the cause for damage in | question |  | 1591 |
| 2 | Plant height | Which option has the tallest plants?; Which option has the shortest plants? | ranked trait |  | 1730 |
| 3 | Diseases resistance | Which option is more resistant to diseases?; Which option is more susceptible to diseases? | ranked trait |  | 1553 |
| 4 | Plant architecture | Which option has the best plant architecture?; Which option has the worst plant architecture? | ranked trait |  | new |

### Harvest

Table 4. Harvest questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Harvesting date | On which day did you harvest the plot? | question |  | 1542 |
| 2 | Yield | Which option has the higher yield?; Which option has the lower yield? | ranked trait |  | 1558 |
| 3 | Marketability | Which option is easier to sell?; Which option is more difficult to sell? | ranked trait |  | 1561 |
| 4 | Root shape | Which option has the best shaped roots?; Which option has the worst shaped roots? | ranked trait |  | 2322 |

### Post-harvest - Boiled roots

Table 5. Post-harvest - Boiled roots questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Ease of peeling | Which option is the easiest to peel?; Which option is the hardest to peel? | ranked trait |  | 2335 |
| 2 | Cooking time | Which option cooks the fastest?; Which option takes the longest to cook? | ranked trait |  | 1563 |
| 3 | Mealiness | Which option has the best “in terms of mealiness of boiled roots, which clone has the best mealiness?”?; Which option has the worst “in terms of mealiness of boiled roots, which clone has the best mealiness?”? | ranked trait |  | 2886 |
| 4 | Taste of boiled roots | Which option has the best taste of boiled roots?; Which option has the worst taste of boiled roots? | ranked trait |  | new |

### Post-harvest - Gari and eba

Table 6. Post-harvest - Gari and eba questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Water release when pressing | Which option releases water most easily during pressing?; Which option releases water with the most difficulty during pressing? | ranked trait |  | 2332 |
| 2 | Gari yield | Which option has the best gari yield?; Which option has the worst gari yield? | ranked trait |  | 2334 |
| 3 | Gari swelling | Which option swells the best during toasting?; Which option swells the worst during toasting? | ranked trait |  | 2333 |
| 4 | Eba stretchability | Which option has the best stretchability (draws)?; Which option has the worst stretchability (draws)? | ranked trait |  | 2346 |

### Post-harvest - Fufu

Table 7. Post-harvest - Fufu questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Fufu stretchability | Which option has the best stretchability (draws)?; Which option has the worst stretchability (draws)? | ranked trait |  | 2346 |
| 2 | Fufu smoothness | Which option is most smooth?; Which option is least smooth? | ranked trait |  | 2342 |
| 3 | Fufu taste | Which option has the best taste?; Which option has the worst taste? | ranked trait |  | 1562 |

### End of season

Table 8. End of season questions

| Section | Question | Description | Type | Options | ClimMob ID |
|---|---|---|---|---|---|
| 1 | Plot loss | Did you lose any of your trial plots? If yes, which one? | question |  | 1606 |
| 1 | Plot loss reason | What was the reason for you losing your plot(s)? | question |  | 2398 |
| 2 | Irrigation | Did you use an irrigation system on your tricot trial? | question |  | 1740 |
| 2 | Fertilizer | Did you use fertilizers on your tricot trial? | question |  | 1741 |
| 2 | Pesticide | Did you use pesticides on your tricot trial? | question |  | 1743 |
| 3 | Rainfall distribution | How was the rainfall during the season? | select one | steady; intermittent; erratic; no rain | new |
| 3 | Temperature | Compared with a normal season, how was the temperature? | select one | warmer than usual; as usual; colder than usual | new |
| 4 | Soil quality | How good is the soil of the trial plot? | select one | good; regular; poor | new |
| 4 | Soil texture | What is the soil texture of the trial plot? | select one | sandy; loamy; clayey | new |
| 5 | Overall preference | Overall, which option was the best?; Overall, which option was the worst? | ranked trait |  | 204 |
| 6 | Overall vs Local | Overall, is A, B, C better or worse than the one that you currently grow? | ranked trait |  | 205 |
| 7 | Grow again | Which option would you like to grow again in the next season?; Which option would you not like to grow again in the next season? | ranked trait |  | 1739 |
| 8 | Best why | Why did you choose this option as the best? | question |  | 1596 |
| 8 | Worst why | Why did you choose this option as the worst? | question |  | 1704 |

### Harvest - Technician (optional)

Table 9. Harvest - Technician (optional) questions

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
| 9 | Number of plants harvested | Total number of plants harvested in the plot | question |  | 4956 |
| 10 | Number of plants with roots | Number of plants with roots in the plot | question |  | 4955 |
| 11 | Marketable root count | Total number of commercial roots/tubers harvested in the plot | question |  | 2313 |
| 12 | Non-marketable root count | Total number of non-commercial roots/tubers harvested in the plot | question |  | 2314 |
| 13 | Marketable yield | The total marketable yield in the plot | question |  | 2315 |
| 14 | Non-marketable yield | The total non-marketable yield in the plot | question |  | 2316 |

### Socio-economic

Table 10. Socio-economic questions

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
| Yield | Core | 100% | core trait; drove overall performance in tricot trials of the crop |
| Marketability | Core | 17% | core trait; too few tricot trials of this crop or its group to test it, kept by rule |
| Plant height | Required | 55% | essential in 55% of GloMIP TPPs; drove overall performance in tricot trials |
| Diseases resistance | Required | 69% | drove overall performance in tricot trials; stable across Eastern Africa, Western Africa; covers cmd resistance; covers root rot |
| Root shape | Required | 66% | essential in 66% of GloMIP TPPs; drove overall performance in tricot trials |
| Germination | Required | 66% | essential in 66% of GloMIP TPPs; drove overall performance in tricot trials |
| Plant architecture | Required | 69% | essential in 69% of GloMIP TPPs; no tricot data yet |
| Pest resistance | Optional | 76% | drove overall performance in tricot trials; essential in 76% of TPPs |
| Flesh color | Optional | 59% | drove overall performance in tricot trials; essential in 59% of TPPs |
| Lodging tolerance | Optional | 59% | essential in 59% of GloMIP TPPs; no tricot data yet; moved to optional to keep the survey short |
| Planting material | Optional | 28% | drove overall performance in tricot trials; essential in 28% of TPPs |
| Texture after cooking | Optional | 38% | essential in 38% of TPPs |
| Colour | Optional |  | drove overall performance in tricot trials |
| Root size | Optional | 24% | drove overall performance in tricot trials; essential in 24% of TPPs |
| Softness (firmness) | Optional |  | drove overall performance in tricot trials but is weak in Eastern Africa; ask it where it applies |
| Vigor | Optional | 21% | drove overall performance in tricot trials; essential in 21% of TPPs |
| Swelling | Optional |  | drove overall performance in tricot trials |
| Stretchability | Optional |  | drove overall performance in tricot trials |
| Drought tolerance | Optional |  | drove overall performance in tricot trials |
| Mouldability | Optional |  | drove overall performance in tricot trials |
| Woody fibre | Optional |  | drove overall performance in tricot trials |
| Canopy formation | Optional |  | drove overall performance in tricot trials |
| Pulp discoloration | Optional |  | drove overall performance in tricot trials |
| Stickiness | Optional |  | drove overall performance in tricot trials |
| Aroma (smell) | Optional |  | drove overall performance in tricot trials |
| Branching | Optional |  | drove overall performance in tricot trials |
| Dryness | Optional |  | drove overall performance in tricot trials |
| Heaviness | Optional |  | drove overall performance in tricot trials |
| Plant survival | Optional |  | drove overall performance in tricot trials |
| Root formation | Optional |  | drove overall performance in tricot trials |
| Cmd resistance | Folded | 97% | folded into diseases resistance (just enough); essential in 97% of GloMIP TPPs; no tricot data yet |
| Root rot | Folded | 24% | folded into diseases resistance (just enough); drove overall performance in tricot trials |
| Cbsd resistance | Folded | 38% | folded into diseases resistance (just enough); essential in 38% of TPPs |
| Ease of peeling | Required |  | asked in the boiled roots module; the project uses the module of its product |
| Cooking time | Required |  | asked in the boiled roots module; the project uses the module of its product |
| Mealiness | Required |  | asked in the boiled roots module; the project uses the module of its product |
| Taste of boiled roots | Required |  | asked in the boiled roots module; the project uses the module of its product |
| Water release when pressing | Required |  | asked in the gari and eba module; the project uses the module of its product |
| Gari yield | Required |  | asked in the gari and eba module; the project uses the module of its product |
| Gari swelling | Required |  | asked in the gari and eba module; the project uses the module of its product |
| Eba stretchability | Required |  | asked in the gari and eba module; the project uses the module of its product |
| Fufu stretchability | Required |  | asked in the fufu module; the project uses the module of its product |
| Fufu smoothness | Required |  | asked in the fufu module; the project uses the module of its product |
| Fufu taste | Required |  | asked in the fufu module; the project uses the module of its product |

## Data management and analysis

Data are collected in ClimMob, pseudonymized, and published in tricot-data under CC0 1.0 after the data producers approve. Analysis follows tricot-analysis-workflows (https://github.com/AgrDataSci/tricot-analysis-workflows). After one or two seasons, the use case which-traits-drive-preference shows which traits drove overall performance in this trial, and feeds the next version of this protocol.

## Other resources

- tricot data: https://github.com/AgrDataSci/tricot-data
- tricot analysis workflows: https://github.com/AgrDataSci/tricot-analysis-workflows
- Experimental Design Workshop: https://github.com/AgrDataSci/tricot-workshop
- ClimMob guides: https://learn.climmob.net

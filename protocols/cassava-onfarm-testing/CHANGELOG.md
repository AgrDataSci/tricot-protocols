# Changelog

## ClimMob template 2026-12-22 23:11

Template `cassavtemp` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 0. Reordered: 0. Removed: 0.
- Questions added: 2 (0 new in the library). Moved: 8. Removed: 4.
- Added
  - Consent (Registration)
  - ADM1 (Registration)
- Removed
  - Education (Registration)
  - Civil status (Registration)
  - Experience with the crop (Registration)
  - Experience with tricot (Registration)

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Socio-economic questions reduced to the crop-agnostic set that splits rankings in tricot-data.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

## ClimMob template 2026-12-22

Template `cassavtemp` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Correction: this run could not read the registration form, so the registration questions listed under Added were not added, and the old registration groups were not removed. The next sync records the registration.
- Moments created: 7. Reordered: 1. Removed: 7.
- Questions added: 69 (9 new in the library). Moved: 4. Removed: 41.
- Added
  - Consent (Registration)
  - Package code (Registration)
  - Participant name (Registration)
  - Telephone (Registration)
  - Gender (Registration)
  - Age (Registration)
  - ADM1 (Registration)
  - ADM2 (Registration)
  - ADM3 (Registration)
  - Point of delivery (Registration)
  - On time (Establishment)
  - Planting date (Establishment)
  - Trial GPS (Establishment)
  - Previous land use (Establishment)
  - Slope (Establishment)
  - Plot size (Establishment)
  - Plot size unit (Establishment)
  - Local variety (Establishment)
  - Germination (Establishment)
  - Plant damage (Vegetative)
  - Plant damage how (Vegetative)
  - Plant height (Vegetative)
  - Diseases resistance (Vegetative)
  - Plant architecture (Vegetative)
  - Harvesting date (Harvest)
  - Yield (Harvest)
  - Marketability (Harvest)
  - Root shape (Harvest)
  - Plant population (Harvest - Technician (optional))
  - Number of rows (Harvest - Technician (optional))
  - Row length (Harvest - Technician (optional))
  - Row length unit (Harvest - Technician (optional))
  - Row distance (Harvest - Technician (optional))
  - Row distance unit (Harvest - Technician (optional))
  - Yield (quantitative) (Harvest - Technician (optional))
  - Yield quantitative unit (Harvest - Technician (optional))
  - Number of plants harvested (Harvest - Technician (optional))
  - Number of plants with roots (Harvest - Technician (optional))
  - Marketable root count (Harvest - Technician (optional))
  - Non-marketable root count (Harvest - Technician (optional))
  - Marketable yield (Harvest - Technician (optional))
  - Non-marketable yield (Harvest - Technician (optional))
  - Ease of peeling (Post-harvest - Boiled roots)
  - Cooking time (Post-harvest - Boiled roots)
  - Mealiness (Post-harvest - Boiled roots)
  - Taste of boiled roots (Post-harvest - Boiled roots)
  - Water release when pressing (Post-harvest - Gari and eba)
  - Gari yield (Post-harvest - Gari and eba)
  - Gari swelling (Post-harvest - Gari and eba)
  - Eba stretchability (Post-harvest - Gari and eba)
  - Fufu stretchability (Post-harvest - Fufu)
  - Fufu smoothness (Post-harvest - Fufu)
  - Fufu taste (Post-harvest - Fufu)
  - Plot loss (End of season)
  - Plot loss reason (End of season)
  - Irrigation (End of season)
  - Fertilizer (End of season)
  - Pesticide (End of season)
  - Rainfall distribution (End of season)
  - Temperature (End of season)
  - Soil quality (End of season)
  - Soil texture (End of season)
  - Overall preference (End of season)
  - Overall vs Local (End of season)
  - Grow again (End of season)
  - Best why (End of season)
  - Worst why (End of season)
  - Household assets (Socio-economic)
  - Land owned (Socio-economic)
- Removed
  - Age (Socio-economic)
  - Gender (Socio-economic)
  - Occupation (Socio-economic)
  - Point of delivery (Socio-economic)
  - ADM3 (Socio-economic)
  - ADM2 (Socio-economic)
  - Education years (Socio-economic)
  - Reading (Socio-economic)
  - Reading Local Language (Socio-economic)
  - Type of household (Socio-economic)
  - Household size (Socio-economic)
  - Main crop (Socio-economic)
  - Other crops (Socio-economic)
  - Experience with the crop (Socio-economic)
  - Experience with tricot (Socio-economic)
  - Who controls seed exchange (Socio-economic)
  - Number of varieties (Socio-economic)
  - Variety name (Socio-economic)
  - Variety brand (Socio-economic)
  - Ways of selling (Socio-economic)
  - Who controls selling (Socio-economic)
  - Distance to market (Socio-economic)
  - Income crop sell (Socio-economic)
  - Who controls production (Socio-economic)
  - Production last 12 months (Socio-economic)
  - Frequency of production (Socio-economic)
  - Reason no production (Socio-economic)
  - Production practices (Socio-economic)
  - Member of an organization (Socio-economic)
  - Public extension service (Socio-economic)
  - Private extension service (Socio-economic)
  - Select the participant (1MAP)
  - Assessment date  (1MAP)
  - Select the participant (3MAP)
  - Assessment date  (3MAP)
  - Select the participant (6MAP)
  - Assessment date  (6MAP)
  - Select the participant (9MAP)
  - Select the participant (Post-harvest Processing)
  - Select the participant (Post-harvest evaluation intermediate product)
  - Select the participant (Post-harvest Final Product)
- New moments
  - Establishment
  - Vegetative
  - Harvest - Technician (optional)
  - Post-harvest - Boiled roots
  - Post-harvest - Gari and eba
  - Post-harvest - Fufu
  - End of season
- Removed moments
  - 1MAP
  - 3MAP
  - 6MAP
  - 9MAP
  - Post-harvest Processing
  - Post-harvest evaluation intermediate product
  - Post-harvest Final Product


## Unreleased

- Folder created in the tricot-protocols registry layout.

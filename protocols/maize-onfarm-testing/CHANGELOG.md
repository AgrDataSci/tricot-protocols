# Changelog

## ClimMob template 2026-12-22 23:09

Template `maizetempl` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 0. Reordered: 0. Removed: 0.
- Questions added: 0 (0 new in the library). Moved: 8. Removed: 1.
- Added
  - none
- Removed
  - Experience with the crop (Registration)
- To set in ClimMob
  - Post-harvest, final flag is 0 in ClimMob, 1 in the protocol: set it in ClimMob

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Socio-economic questions reduced to the crop-agnostic set that splits rankings in tricot-data.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

## ClimMob template 2026-12-22

Template `maizetempl` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Correction: this run could not read the registration form, so the registration questions listed under Added were not added, and the old registration groups were not removed. The next sync records the registration.
- Moments created: 3. Reordered: 3. Removed: 4.
- Questions added: 46 (7 new in the library). Moved: 9. Removed: 86.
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
  - Plant damage (Vegetative)
  - Plant damage how (Vegetative)
  - Plot loss (Harvest)
  - Plot loss reason (Harvest)
  - Rainfall distribution (Harvest)
  - Temperature (Harvest)
  - Soil quality (Harvest)
  - Soil texture (Harvest)
  - Grain colour (Harvest)
  - Cob size (Harvest)
  - Grain quality (Harvest)
  - Plant population (Harvest - Technician (optional))
  - Number of rows (Harvest - Technician (optional))
  - Row length (Harvest - Technician (optional))
  - Row length unit (Harvest - Technician (optional))
  - Row distance (Harvest - Technician (optional))
  - Row distance unit (Harvest - Technician (optional))
  - Yield (quantitative) (Harvest - Technician (optional))
  - Yield quantitative unit (Harvest - Technician (optional))
  - Flour baking quality (Post-harvest)
  - Overall preference (Post-harvest)
  - Overall vs Local (Post-harvest)
  - Sell share (Socio-economic)
  - Varieties source (Socio-economic)
  - Education (Socio-economic)
  - Civil status (Socio-economic)
  - Household assets (Socio-economic)
  - Land owned (Socio-economic)
- Removed
  - On time (Vegetative)
  - Planting date (Vegetative)
  - Trial GPS (Vegetative)
  - Trial site (Vegetative)
  - Slope (Vegetative)
  - Mode of land preparation (Vegetative)
  - Plot size (Vegetative)
  - Plot size unit (Vegetative)
  - Previous land use (Vegetative)
  - Local variety (Vegetative)
  - Germination (Vegetative)
  - Pests and Diseases (Vegetative)
  - Plant population (Harvest)
  - Management (Harvest)
  - Management prioritized (Harvest)
  - Management why (Harvest)
  - Fertilizer frequency (Harvest)
  - Pesticide frequency (Harvest)
  - Maturity (Harvest)
  - Number of cobs (Harvest)
  - Yield (quantitative) (Harvest)
  - Yield unit (Harvest)
  - Overall preference (Harvest)
  - Best why (Harvest)
  - Worst why (Harvest)
  - Overall vs Local (Harvest)
  - Grow again (Harvest)
  - Grain size (Post-harvest)
  - Grain colour (Post-harvest)
  - Overall satisfaction  (Post-harvest)
  - Select the participant (Socio-economic survey)
  - Age (Socio-economic survey)
  - Gender (Socio-economic survey)
  - Civil status (Socio-economic survey)
  - Occupation (Socio-economic survey)
  - Education (Socio-economic survey)
  - Reading (Socio-economic survey)
  - Reading Local Language (Socio-economic survey)
  - Household size (Socio-economic survey)
  - Household below 18 (Socio-economic survey)
  - Main crop (Socio-economic survey)
  - Other crops (Socio-economic survey)
  - Experience with the crop (Socio-economic survey)
  - Experience with tricot (Socio-economic survey)
  - Who controls seed exchange (Socio-economic survey)
  - Varieties source (Socio-economic survey)
  - Number of varieties (Socio-economic survey)
  - Variety name (Socio-economic survey)
  - Variety brand (Socio-economic survey)
  - Ways of selling (Socio-economic survey)
  - Who controls selling (Socio-economic survey)
  - Distance to market (Socio-economic survey)
  - Sell share (Socio-economic survey)
  - Income crop sell (Socio-economic survey)
  - Production last 12 months (Socio-economic survey)
  - Frequency of production (Socio-economic survey)
  - Reason no production (Socio-economic survey)
  - Production practices (Socio-economic survey)
  - Who controls production (Socio-economic survey)
  - Member of an organization (Socio-economic survey)
  - Public extension service (Socio-economic survey)
  - Private extension service (Socio-economic survey)
  - Select the participant (Reproductive)
  - Plot loss (Reproductive)
  - Plant population (Reproductive)
  - Plant damage (Reproductive)
  - Plant damage how (Reproductive)
  - Drought tolerance (Reproductive)
  - Fall armyworm resistance (Reproductive)
  - Select the participant (Harvest - Technician assessment)
  - Number of rows (Harvest - Technician assessment)
  - Row distance  (Harvest - Technician assessment)
  - Row distance unit (Harvest - Technician assessment)
  - Row length (Harvest - Technician assessment)
  - Row length unit (Harvest - Technician assessment)
  - Plant population (Harvest - Technician assessment)
  - Yield (quantitative) (Harvest - Technician assessment)
  - Yield quantitative unit (Harvest - Technician assessment)
  - Select the participant (Grain storage)
  - Assessment date (Grain storage)
  - Taste (Grain storage)
  - Type of storage (Grain storage)
  - Storage duration (Grain storage)
  - Storage problems (Grain storage)
  - Storage problems specification (Grain storage)
  - Storability (Grain storage)
- New moments
  - Establishment
  - Harvest - Technician (optional)
  - Socio-economic
- Removed moments
  - Socio-economic survey
  - Reproductive
  - Harvest - Technician assessment
  - Grain storage
- To set in ClimMob
  - Post-harvest, final flag is 0 in ClimMob, 1 in the protocol: set it in ClimMob


## Unreleased

- Folder created in the tricot-protocols registry layout.

# Changelog

## ClimMob template 2026-12-22 23:10

Template `beantempl` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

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

Template `beantempl` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Correction: this run could not read the registration form, so the registration questions listed under Added were not added, and the old registration groups were not removed. The next sync records the registration.
- Moments created: 2. Reordered: 3. Removed: 3.
- Questions added: 42 (7 new in the library). Moved: 14. Removed: 79.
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
  - Diseases resistance (Vegetative)
  - Plot loss (Harvest)
  - Plot loss reason (Harvest)
  - Rainfall distribution (Harvest)
  - Temperature (Harvest)
  - Soil quality (Harvest)
  - Soil texture (Harvest)
  - Grain size (Harvest)
  - Grain colour (Harvest)
  - Pods per plant (Harvest)
  - Plant population (Harvest - Technician (optional))
  - Number of rows (Harvest - Technician (optional))
  - Row length (Harvest - Technician (optional))
  - Row length unit (Harvest - Technician (optional))
  - Row distance (Harvest - Technician (optional))
  - Row distance unit (Harvest - Technician (optional))
  - Yield (quantitative) (Harvest - Technician (optional))
  - Yield quantitative unit (Harvest - Technician (optional))
  - Overall preference (Post-harvest)
  - Overall vs Local (Post-harvest)
  - Household assets (Socio-economic)
  - Land owned (Socio-economic)
- Removed
  - On time (Vegetative)
  - Planting date (Vegetative)
  - Trial GPS (Vegetative)
  - Local variety (Vegetative)
  - Trial site (Vegetative)
  - Previous land use (Vegetative)
  - Mode of land preparation (Vegetative)
  - Slope (Vegetative)
  - Plot size (Vegetative)
  - Plot size unit (Vegetative)
  - Germination (Vegetative)
  - Vigor (Vegetative)
  - Plant population (Harvest)
  - Management (Harvest)
  - Management prioritized (Harvest)
  - Management why (Harvest)
  - Fertilizer frequency (Harvest)
  - Pesticide frequency (Harvest)
  - Plant survival (Harvest)
  - Yield (quantitative) (Harvest)
  - Yield unit (Harvest)
  - Overall preference (Harvest)
  - Best why (Harvest)
  - Worst why (Harvest)
  - Overall vs Local (Harvest)
  - Grow again (Harvest)
  - Grain size (Post-harvest)
  - Grain colour (Post-harvest)
  - Cooking time (Post-harvest)
  - Overall satisfaction  (Post-harvest)
  - Age (Socio-economic)
  - Gender (Socio-economic)
  - Occupation (Socio-economic)
  - Reading (Socio-economic)
  - Reading Local Language (Socio-economic)
  - Household size (Socio-economic)
  - Household below 18 (Socio-economic)
  - Main crop (Socio-economic)
  - Other crops (Socio-economic)
  - Experience with the crop (Socio-economic)
  - Experience with tricot (Socio-economic)
  - Who controls seed exchange (Socio-economic)
  - Number of varieties (Socio-economic)
  - Variety name (Socio-economic)
  - Variety brand (Socio-economic)
  - Who controls selling (Socio-economic)
  - Ways of selling (Socio-economic)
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
  - Select the participant (Reproductive)
  - Plant damage (Reproductive)
  - Plant damage how (Reproductive)
  - Pests and Diseases (Reproductive)
  - Drought tolerance (Reproductive)
  - Flowering (Reproductive)
  - Plant survival (Reproductive)
  - Select the participant (Reproductive - Technician assessment)
  - Plant population (Reproductive - Technician assessment)
  - Flowering (days to 50%) (Reproductive - Technician assessment)
  - Diseases any (Reproductive - Technician assessment)
  - Diseases where (Reproductive - Technician assessment)
  - Disease severity (Reproductive - Technician assessment)
  - Select the participant (Harvest - Technician assessment)
  - Number of rows (Harvest - Technician assessment)
  - Row length (Harvest - Technician assessment)
  - Row length unit (Harvest - Technician assessment)
  - Row distance  (Harvest - Technician assessment)
  - Row distance unit (Harvest - Technician assessment)
  - Plant population (Harvest - Technician assessment)
  - Yield (quantitative) (Harvest - Technician assessment)
  - Yield quantitative unit (Harvest - Technician assessment)
- New moments
  - Establishment
  - Harvest - Technician (optional)
- Removed moments
  - Reproductive
  - Reproductive - Technician assessment
  - Harvest - Technician assessment
- To set in ClimMob
  - Post-harvest, final flag is 0 in ClimMob, 1 in the protocol: set it in ClimMob


## Unreleased

- Folder created in the tricot-protocols registry layout.

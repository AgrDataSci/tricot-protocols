# Changelog

## ClimMob template 2026-12-22 23:09

Template `riceoft` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 0. Reordered: 0. Removed: 0.
- Questions added: 8 (0 new in the library). Moved: 2. Removed: 0.
- Added
  - Consent (Registration)
  - Telephone (Registration)
  - Gender (Registration)
  - Age (Registration)
  - ADM1 (Registration)
  - ADM2 (Registration)
  - ADM3 (Registration)
  - Point of delivery (Registration)
- Removed
  - none

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Socio-economic questions reduced to the crop-agnostic set that splits rankings in tricot-data.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

## ClimMob template 2026-12-22

Template `riceoft` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Correction: this run could not read the registration form, so the registration questions listed under Added were not added, and the old registration groups were not removed. The next sync records the registration.
- Moments created: 7. Reordered: 0. Removed: 0.
- Questions added: 60 (7 new in the library). Moved: 0. Removed: 0.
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
  - Sowing date in nursery (Nursery (optional))
  - Germination (Nursery (optional))
  - Vigor (Nursery (optional))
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
  - Lodging tolerance (Vegetative)
  - Pest resistance (Vegetative)
  - Harvesting date (Harvest)
  - Plot loss (Harvest)
  - Plot loss reason (Harvest)
  - Irrigation (Harvest)
  - Fertilizer (Harvest)
  - Pesticide (Harvest)
  - Rainfall distribution (Harvest)
  - Temperature (Harvest)
  - Soil quality (Harvest)
  - Soil texture (Harvest)
  - Yield (Harvest)
  - Marketability (Harvest)
  - Maturity (Harvest)
  - Grain shape (Harvest)
  - Plant population (Harvest - Technician (optional))
  - Number of rows (Harvest - Technician (optional))
  - Row length (Harvest - Technician (optional))
  - Row length unit (Harvest - Technician (optional))
  - Row distance (Harvest - Technician (optional))
  - Row distance unit (Harvest - Technician (optional))
  - Yield (quantitative) (Harvest - Technician (optional))
  - Yield quantitative unit (Harvest - Technician (optional))
  - Texture after cooking (Post-harvest)
  - Overall preference (Post-harvest)
  - Overall vs Local (Post-harvest)
  - Grow again (Post-harvest)
  - Best why (Post-harvest)
  - Worst why (Post-harvest)
  - Sell share (Socio-economic)
  - Varieties source (Socio-economic)
  - Education (Socio-economic)
  - Civil status (Socio-economic)
  - Household assets (Socio-economic)
  - Land owned (Socio-economic)
- Removed
  - none
- New moments
  - Nursery (optional)
  - Establishment
  - Vegetative
  - Harvest
  - Harvest - Technician (optional)
  - Post-harvest
  - Socio-economic

# Changelog

## ClimMob template 2026-12-22 23:12

Template `bananaoft` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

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

Template `bananaoft` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Correction: this run could not read the registration form, so the registration questions listed under Added were not added, and the old registration groups were not removed. The next sync records the registration.
- Moments created: 8. Reordered: 0. Removed: 0.
- Questions added: 64 (15 new in the library). Moved: 0. Removed: 0.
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
  - Plant damage (Shooting)
  - Plant damage how (Shooting)
  - Plant height (Shooting)
  - Suckers (Shooting)
  - Harvesting date (Harvest)
  - Bunch weight (Harvest)
  - Marketability (Harvest)
  - Finger size (Harvest)
  - Bunch shape (Harvest)
  - Time to harvest (Harvest)
  - Pest resistance (Harvest)
  - Plant population (Harvest - Technician (optional))
  - Number of rows (Harvest - Technician (optional))
  - Row length (Harvest - Technician (optional))
  - Row length unit (Harvest - Technician (optional))
  - Row distance (Harvest - Technician (optional))
  - Row distance unit (Harvest - Technician (optional))
  - Yield (quantitative) (Harvest - Technician (optional))
  - Yield quantitative unit (Harvest - Technician (optional))
  - Taste when ripe (Post-harvest - Dessert)
  - Pulp texture when ripe (Post-harvest - Dessert)
  - Pulp colour (Post-harvest - Dessert)
  - Ease of peeling (Post-harvest - Cooking banana and plantain)
  - Taste after cooking (Post-harvest - Cooking banana and plantain)
  - Texture after cooking (Post-harvest - Cooking banana and plantain)
  - Pulp colour after cooking (Post-harvest - Cooking banana and plantain)
  - Plot loss (End of cycle)
  - Plot loss reason (End of cycle)
  - Irrigation (End of cycle)
  - Fertilizer (End of cycle)
  - Pesticide (End of cycle)
  - Rainfall distribution (End of cycle)
  - Temperature (End of cycle)
  - Soil quality (End of cycle)
  - Soil texture (End of cycle)
  - Overall preference (End of cycle)
  - Overall vs Local (End of cycle)
  - Grow again (End of cycle)
  - Best why (End of cycle)
  - Worst why (End of cycle)
  - Sell share (Socio-economic)
  - Varieties source (Socio-economic)
  - Education (Socio-economic)
  - Civil status (Socio-economic)
  - Household assets (Socio-economic)
  - Land owned (Socio-economic)
- Removed
  - none
- New moments
  - Establishment
  - Shooting
  - Harvest
  - Harvest - Technician (optional)
  - Post-harvest - Dessert
  - Post-harvest - Cooking banana and plantain
  - End of cycle
  - Socio-economic

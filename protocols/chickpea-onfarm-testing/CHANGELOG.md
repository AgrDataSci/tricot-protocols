# Changelog

## ClimMob template 2026-12-22 23:10

Template `chickpea` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 0. Reordered: 0. Removed: 0.
- Questions added: 5 (0 new in the library). Moved: 5. Removed: 12.
- Added
  - Consent (Registration)
  - Telephone (Registration)
  - ADM1 (Registration)
  - ADM2 (Registration)
  - Point of delivery (Registration)
- Removed
  - Father name (Registration)
  - Tricot crop grow (Registration)
  - Variety name (Registration)
  - Seed source (Registration)
  - Farm size (Registration)
  - Crops grown on farm (Registration)
  - Fertilize (Registration)
  - Irrigate (Registration)
  - Tillage (Registration)
  - W conserve (Registration)
  - S conserve (Registration)
  - Qr card (Registration)

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Socio-economic questions reduced to the crop-agnostic set that splits rankings in tricot-data.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

## ClimMob template 2026-12-22

Template `chickpea` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Correction: this run could not read the registration form, so the registration questions listed under Added were not added, and the old registration groups were not removed. The next sync records the registration.
- Moments created: 5. Reordered: 0. Removed: 2.
- Questions added: 55 (6 new in the library). Moved: 0. Removed: 23.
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
  - Grain size (Harvest)
  - Harvest labour (Harvest)
  - Overall preference (Harvest)
  - Overall vs Local (Harvest)
  - Grow again (Harvest)
  - Best why (Harvest)
  - Worst why (Harvest)
  - Plant population (Harvest - Technician (optional))
  - Number of rows (Harvest - Technician (optional))
  - Row length (Harvest - Technician (optional))
  - Row length unit (Harvest - Technician (optional))
  - Row distance (Harvest - Technician (optional))
  - Row distance unit (Harvest - Technician (optional))
  - Yield (quantitative) (Harvest - Technician (optional))
  - Yield quantitative unit (Harvest - Technician (optional))
  - Sell share (Socio-economic)
  - Varieties source (Socio-economic)
  - Education (Socio-economic)
  - Civil status (Socio-economic)
  - Household assets (Socio-economic)
  - Land owned (Socio-economic)
- Removed
  - Select the participant (After reproduction)
  - Trial GPS (After reproduction)
  - ADM3 (After reproduction)
  - Previous land use (After reproduction)
  - Date sowing (After reproduction)
  - Date transplant (After reproduction)
  - Number of rows (After reproduction)
  - Rowlength (After reproduction)
  - Plant height (tricot) (After reproduction)
  - Pod size (After reproduction)
  - Pests and Diseases (After reproduction)
  - Fieldpic (After reproduction)
  - Qr card (After reproduction)
  - Select the participant (Post harvest)
  - Harvesting date (Post harvest)
  - Maturity (Post harvest)
  - Plant harvested (Post harvest)
  - Yield05 (Post harvest)
  - Overall preference (Post harvest)
  - Best why (Post harvest)
  - Worst why (Post harvest)
  - Overall vs Local (Post harvest)
  - Qr card (Post harvest)
- New moments
  - Establishment
  - Vegetative
  - Harvest
  - Harvest - Technician (optional)
  - Socio-economic
- Removed moments
  - After reproduction
  - Post harvest

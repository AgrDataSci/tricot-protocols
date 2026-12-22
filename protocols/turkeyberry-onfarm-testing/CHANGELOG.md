# Changelog

## ClimMob template 2026-12-22 23:18

Template `turkberoft` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 7. Reordered: 0. Removed: 0.
- Questions added: 60 (0 new in the library). Moved: 2. Removed: 0.
- Added
  - Consent (Registration)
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
  - Harvesting date (Harvest 1)
  - Plant damage (Harvest 1)
  - Plant damage how (Harvest 1)
  - Yield (Harvest 1)
  - Marketability (Harvest 1)
  - Fruit color (Harvest 1)
  - Fruit size (Harvest 1)
  - Harvesting date (Harvest 2)
  - Plant damage (Harvest 2)
  - Plant damage how (Harvest 2)
  - Yield (Harvest 2)
  - Marketability (Harvest 2)
  - Plant population (Harvest - Technician (optional))
  - Number of rows (Harvest - Technician (optional))
  - Row length (Harvest - Technician (optional))
  - Row length unit (Harvest - Technician (optional))
  - Row distance (Harvest - Technician (optional))
  - Row distance unit (Harvest - Technician (optional))
  - Yield (quantitative) (Harvest - Technician (optional))
  - Yield quantitative unit (Harvest - Technician (optional))
  - Taste (Post-harvest)
  - Plot loss (End of season)
  - Plot loss reason (End of season)
  - Irrigation (End of season)
  - Fertilizer (End of season)
  - Pesticide (End of season)
  - Rainfall distribution (End of season)
  - Temperature (End of season)
  - Soil quality (End of season)
  - Soil texture (End of season)
  - Diseases resistance (End of season)
  - Pest resistance (End of season)
  - Overall preference (End of season)
  - Overall vs Local (End of season)
  - Grow again (End of season)
  - Best why (End of season)
  - Worst why (End of season)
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
  - Harvest 1
  - Harvest 2
  - Harvest - Technician (optional)
  - Post-harvest
  - End of season
  - Socio-economic
- Calls refused or not sent: 7. They are not listed above; see `sync/turkeyberry-onfarm-testing/log.csv` and run the sync again.

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Socio-economic questions reduced to the crop-agnostic set that splits rankings in tricot-data.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

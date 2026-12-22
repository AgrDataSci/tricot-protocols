# Changelog

## ClimMob template 2026-12-22 23:12

Template `foragetemp` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 1. Reordered: 0. Removed: 4.
- Questions added: 25 (0 new in the library). Moved: 9. Removed: 59.
- Added
  - Point of delivery (Registration)
  - Number of mowings (End of season)
  - Number of grazings (End of season)
  - Plot loss (End of season)
  - Plot loss reason (End of season)
  - Irrigation (End of season)
  - Fertilizer (End of season)
  - Pesticide (End of season)
  - Rainfall distribution (End of season)
  - Temperature (End of season)
  - Soil quality (End of season)
  - Soil texture (End of season)
  - Drought tolerance (End of season)
  - Adaptation to soil and environment (End of season)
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
  - Select the participant (After sowing)
  - On time (After sowing)
  - Planting date (After sowing)
  - Trial GPS (After sowing)
  - Previous land use (After sowing)
  - Mode of land preparation (After sowing)
  - Slope (After sowing)
  - Local variety (After sowing)
  - Plot size (After sowing)
  - Plot size unit (After sowing)
  - Shade measurement (After sowing)
  - Plant density (After sowing)
  - Soil cover (After sowing)
  - Select the participant (First harvest)
  - Harvesting date (First harvest)
  - Plot loss (First harvest)
  - Manure (First harvest)
  - Fertilizer (First harvest)
  - Plant density (First harvest)
  - Soil cover (First harvest)
  - Pests and Diseases (First harvest)
  - Drought tolerance (First harvest)
  - Shade tolerance (First harvest)
  - Frost tolerance (First harvest)
  - Leaf Stem ratio (First harvest)
  - Yield (First harvest)
  - Livestock feeding (First harvest)
  - GENERAL appreciation (First harvest)
  - Select the participant (Second harvest)
  - Harvesting date (Second harvest)
  - Plot loss (Second harvest)
  - Plant density (Second harvest)
  - Soil cover (Second harvest)
  - Pests and Diseases (Second harvest)
  - Drought tolerance (Second harvest)
  - Shade tolerance (Second harvest)
  - Frost tolerance (Second harvest)
  - Leaf Stem ratio (Second harvest)
  - Yield (Second harvest)
  - Livestock feeding (Second harvest)
  - Regrowth (Second harvest)
  - GENERAL appreciation (Second harvest)
  - Select the participant (Third harvest)
  - Harvesting date (Third harvest)
  - Plot loss (Third harvest)
  - Plant density (Third harvest)
  - Soil cover (Third harvest)
  - Pests and Diseases (Third harvest)
  - Drought tolerance (Third harvest)
  - Shade tolerance (Third harvest)
  - Frost tolerance (Third harvest)
  - Leaf Stem ratio (Third harvest)
  - Yield (Third harvest)
  - Livestock feeding (Third harvest)
  - Overall preference (Third harvest)
  - Best why (Third harvest)
  - Worst why (Third harvest)
  - Overall vs Local (Third harvest)
  - Grow again (Third harvest)
- New moments
  - Socio-economic
- Removed moments
  - After sowing
  - First harvest
  - Second harvest
  - Third harvest
- Calls refused or not sent: 1. They are not listed above; see `sync/forages-onfarm-testing-tropics/log.csv` and run the sync again.

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Socio-economic questions reduced to the crop-agnostic set that splits rankings in tricot-data.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

## Unreleased

- Folder created in the tricot-protocols registry layout.

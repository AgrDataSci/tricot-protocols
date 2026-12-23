# Changelog

## ClimMob template 2026-12-22 23:11

Template `pigeonpea` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 0. Reordered: 0. Removed: 0.
- Questions added: 1 (0 new in the library). Moved: 9. Removed: 4.
- Added
  - Telephone (Registration)
- Removed
  - Education (Registration)
  - Civil status (Registration)
  - Experience with the crop (Registration)
  - Experience with tricot (Registration)
- To set in ClimMob
  - Harvest, final flag is 0 in ClimMob, 1 in the protocol: set it in ClimMob

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Socio-economic questions reduced to the crop-agnostic set that splits rankings in tricot-data.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

## ClimMob template 2026-12-22

Template `pigeonpea` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Correction: this run could not read the registration form, so the registration questions listed under Added were not added, and the old registration groups were not removed. The next sync records the registration.
- Moments created: 2. Reordered: 2. Removed: 4.
- Questions added: 40 (7 new in the library). Moved: 17. Removed: 78.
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
  - Pods per plant (Harvest)
  - Threshability (Harvest)
  - Grow again (Harvest)
  - Plant population (Harvest - Technician (optional))
  - Number of rows (Harvest - Technician (optional))
  - Row length (Harvest - Technician (optional))
  - Row length unit (Harvest - Technician (optional))
  - Row distance (Harvest - Technician (optional))
  - Row distance unit (Harvest - Technician (optional))
  - Yield (quantitative) (Harvest - Technician (optional))
  - Yield quantitative unit (Harvest - Technician (optional))
  - Household assets (Socio-economic)
  - Land owned (Socio-economic)
- Removed
  - Assessment date (Vegetative)
  - On time (Vegetative)
  - Planting date (Vegetative)
  - Trial GPS (Vegetative)
  - Trial site (Vegetative)
  - Previous land use (Vegetative)
  - Mode of land preparation (Vegetative)
  - Slope (Vegetative)
  - Plot size (Vegetative)
  - Plot size unit (Vegetative)
  - Local variety (Vegetative)
  - Plant population (Vegetative)
  - Vigor (Vegetative)
  - Branching (Vegetative)
  - Number of branches (Vegetative)
  - Aphid tolerance (Vegetative)
  - Assessment date (Harvest)
  - Management (Harvest)
  - Management prioritized (Harvest)
  - Management why (Harvest)
  - Fertilizer frequency (Harvest)
  - Pesticide frequency (Harvest)
  - Plant population (Harvest)
  - Maturity (Harvest)
  - Pod borer damage (Harvest)
  - Pod fly damage (Harvest)
  - Shelling (Harvest)
  - Pod size (Harvest)
  - Yield (quantitative) (Harvest)
  - Yield unit (Harvest)
  - Grow again (Harvest)
  - Age (Socio-economic)
  - Gender (Socio-economic)
  - Occupation (Socio-economic)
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
  - Select the participant (Physiological maturity)
  - Assessment date (Physiological maturity)
  - Maturity (Physiological maturity)
  - Pods per plant (Physiological maturity)
  - Fusarium wilt (Physiological maturity)
  - Termites damage (Physiological maturity)
  - Select the participant (Breeder assessment - Physiological Maturity)
  - Assessment date (Breeder assessment - Physiological Maturity)
  - Plant population (Breeder assessment - Physiological Maturity)
  - Flowering (days to 50%) (Breeder assessment - Physiological Maturity)
  - Select the participant (Breeder assessment - Harvest)
  - Assessment date (Breeder assessment - Harvest)
  - Yield (quantitative) (Breeder assessment - Harvest)
  - Yield unit (Breeder assessment - Harvest)
  - Plant population (Breeder assessment - Harvest)
  - Select the participant (Post-harvest)
  - Assessment date (Post-harvest)
  - Taste (Post-harvest)
  - Bruchid tolerance (Post-harvest)
- New moments
  - Establishment
  - Harvest - Technician (optional)
- Removed moments
  - Physiological maturity
  - Breeder assessment - Physiological Maturity
  - Breeder assessment - Harvest
  - Post-harvest
- To set in ClimMob
  - Harvest, final flag is 0 in ClimMob, 1 in the protocol: set it in ClimMob


## Unreleased

- Folder created in the tricot-protocols registry layout.

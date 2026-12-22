# Changelog

## ClimMob template 2026-12-22 23:19

Template `fondishtp` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 3. Reordered: 0. Removed: 0.
- Questions added: 17 (0 new in the library). Moved: 4. Removed: 32.
- Added
  - Consent (Registration)
  - Taste (Cooked dish)
  - Intention to buy (Cooked dish)
  - Texture (Cooked dish)
  - Grittiness (Cooked dish)
  - Overall acceptability (Cooked dish)
  - Appearance (Raw grain)
  - Grain colour (Raw grain)
  - Grain size (Raw grain)
  - Intention to buy (Raw grain)
  - Overall acceptability (Raw grain)
  - Best why (Closing)
  - Worst why (Closing)
  - Overall vs Usual (Closing)
  - Perceived difference (Closing)
  - Product source (Closing)
  - Consumption frequency (Closing)
- Removed
  - Tasting consent (Registration)
  - Allergy check (Registration)
  - Venue type (Registration)
  - Telephone (Registration)
  - ADM1 (Registration)
  - ADM2 (Registration)
  - ADM3 (Registration)
  - Eats crop (Registration)
  - Grows crop (Registration)
  - Buys crop (Registration)
  - Sample code check (Registration)
  - Sample color (Registration)
  - Aroma (smell) (Registration)
  - Sample taste (Registration)
  - Sample texture (Registration)
  - Sample grittiness (Registration)
  - Overall acceptability (Registration)
  - Raw intention to buy (Registration)
  - Best why (Registration)
  - Worst why (Registration)
  - Overall vs Usual crop (Registration)
  - Fonio preparation (Registration)
  - Fonio type (Registration)
  - Cooking practice (Registration)
  - Product source (Registration)
  - Grain purchase criteria (Registration)
  - Reasons for eating less (Registration)
  - Who decides purchase (Registration)
  - Who cooks (Registration)
  - Household size (Registration)
  - Education (Registration)
  - Consumer occupation (Registration)
- New moments
  - Cooked dish
  - Raw grain
  - Closing
- Calls refused or not sent: 3. They are not listed above; see `sync/fonio-consumer-testing/log.csv` and run the sync again.

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Consumer questions on where the product comes from and how often it is eaten, in place of the farmer socio-economic set.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

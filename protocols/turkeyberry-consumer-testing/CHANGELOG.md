# Changelog

## ClimMob template 2026-12-22 23:20

Template `turkbercon` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 3. Reordered: 0. Removed: 0.
- Questions added: 19 (0 new in the library). Moved: 1. Removed: 0.
- Added
  - Consent (Registration)
  - Gender (Registration)
  - Age (Registration)
  - Point of delivery (Registration)
  - Taste (Cooked dish)
  - Intention to buy (Cooked dish)
  - Texture (Cooked dish)
  - Bitterness (Cooked dish)
  - Overall acceptability (Cooked dish)
  - Fruit size (Raw fruit)
  - Shelf life (Raw fruit)
  - Intention to buy (Raw fruit)
  - Overall acceptability (Raw fruit)
  - Best why (Closing)
  - Worst why (Closing)
  - Overall vs Usual (Closing)
  - Perceived difference (Closing)
  - Product source (Closing)
  - Consumption frequency (Closing)
- Removed
  - none
- New moments
  - Cooked dish
  - Raw fruit
  - Closing
- Calls refused or not sent: 3. They are not listed above; see `sync/turkeyberry-consumer-testing/log.csv` and run the sync again.

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Consumer questions on where the product comes from and how often it is eaten, in place of the farmer socio-economic set.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

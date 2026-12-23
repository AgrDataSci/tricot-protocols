# Changelog

## ClimMob template 2026-12-22 23:21

Template `leafvegcon` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 0. Reordered: 0. Removed: 0.
- Questions added: 9 (0 new in the library). Moved: 1. Removed: 0.
- Added
  - Consent (Registration)
  - Gender (Registration)
  - Age (Registration)
  - Point of delivery (Registration)
  - Best why (Registration)
  - Worst why (Registration)
  - Perceived difference (Registration)
  - Product source (Registration)
  - Consumption frequency (Registration)
- Removed
  - none
- Calls refused or not sent: 6. They are not listed above; see `sync/leafy-vegetables-consumer-testing/log.csv` and run the sync again.

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Consumer questions on where the product comes from and how often it is eaten, in place of the farmer socio-economic set.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

# Changelog

## ClimMob template 2026-12-22 23:17

Template `ppconstemp` on server `1000farms`, synced with this protocol by `script/02-sync-templates.R`.

- Moments created: 0. Reordered: 0. Removed: 1.
- Questions added: 4 (0 new in the library). Moved: 11. Removed: 39.
- Added
  - Consent (Registration)
  - Perceived difference (Registration)
  - Product source (Registration)
  - Consumption frequency (Registration)
- Removed
  - Tasting consent (Registration)
  - Allergy peach palm (Registration)
  - Venue type festival (Registration)
  - ADM1 (Registration)
  - ADM2 (Registration)
  - ADM3 (Registration)
  - Eats peach palm (Registration)
  - Grows peach palm (Registration)
  - Raw appearance (Registration)
  - Sample color (Registration)
  - Sample taste (Registration)
  - Sample bitterness (Registration)
  - Overall vs Usual peach palm (Registration)
  - Peach palm preparation (Registration)
  - Preferred peach palm type (Registration)
  - Peach palm source (Registration)
  - Peach palm purchase criteria (Registration)
  - Who decides peach palm (Registration)
  - Household size (Registration)
  - Education (Registration)
  - Consumer occupation (Registration)
  - Select the participant (Tasting)
  - Usual preparation (Tasting)
  - Product source (Tasting)
  - Chayote purchase criteria (Tasting)
  - Who decides purchase (Tasting)
  - Household size (Tasting)
  - Education (Tasting)
  - Consumer occupation (Tasting)
  - Raw intention to buy (Tasting)
  - Sample color (Tasting)
  - Sample taste (Tasting)
  - Sample texture (Tasting)
  - Sample juiciness (Tasting)
  - Sample bitterness (Tasting)
  - Overall acceptability (Tasting)
  - Best why (Tasting)
  - Worst why (Tasting)
  - Overall vs Usual (Tasting)
- Removed moments
  - Tasting
- Calls refused or not sent: 2. They are not listed above; see `sync/peachpalm-consumer-testing/log.csv` and run the sync again.

## v2026-12-16

- Data-driven version. Traits chosen from the trait drivers of tricot-data (data and quarantine), the GloMIP target product profiles and the just enough rule. See `traits.csv`.
- Consumer questions on where the product comes from and how often it is eaten, in place of the farmer socio-economic set.
- Questions in `questions-en.csv` are generated from the trait evidence until the ClimMob template is updated.

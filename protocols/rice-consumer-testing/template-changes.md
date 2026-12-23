# Template changes for rice-consumer-testing (v2026-12-16)

`script/02-sync-templates.R` applies these changes to the ClimMob template `ricecon` on server `1000farms`; its dry run lists them in full in `sync/rice-consumer-testing/plan.csv`. Then re-render with `script/04-render-protocols.R`.

## Ranked traits to add

- Texture after cooking (ClimMob ID new, Registration)
- Aroma (ClimMob ID 2381, Registration)

## Ranked traits to remove

- Texture (Registration). not in the data-driven set

## Ranked traits kept

- Intention to buy
- Overall acceptability
- Taste

## Questions to add to the ClimMob library

- Texture after cooking. Which sample has the best texture after cooking?; Which sample has the worst texture after cooking?

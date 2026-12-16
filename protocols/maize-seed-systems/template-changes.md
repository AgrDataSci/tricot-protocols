# Template changes for maize-seed-systems (v2026-12-16)

Apply these changes to the ClimMob template `maizeshort` on server `1000farms`, then re-render with `script/01-render-protocols.R`.

## Ranked traits to add

- Drought tolerance (ClimMob ID 1555, Vegetative)
- Bunch weight (ClimMob ID 1558, Harvest)
- Grain colour (ClimMob ID 1560, Harvest)
- Overall vs Local (ClimMob ID 205, Harvest)

## Ranked traits to remove

- Germination (1st Collection). drove overall performance in tricot trials
- Vigor (1st Collection). drove overall performance in tricot trials
- Pest resistance (1st Collection). drove overall performance in tricot trials; moved to optional to keep the survey short
- Diseases resistance (1st Collection). farmers rarely told varieties apart; kept as optional because it covers TPP diseases and pests; covers rust resistance
- Flowering (2nd Collection). not in the data-driven set
- Diseases resistance (2nd Collection). farmers rarely told varieties apart; kept as optional because it covers TPP diseases and pests; covers rust resistance
- Pest resistance (2nd Collection). drove overall performance in tricot trials; moved to optional to keep the survey short
- Healthy cobs (Harvest). not in the data-driven set
- Yield (Harvest). not in the data-driven set
- Adapted to the environment (Harvest). not in the data-driven set
- Grain yield (Post-harvest). not in the data-driven set
- Dry grain yield (Post-harvest). not in the data-driven set
- Storability (Post-harvest 2). not in the data-driven set
- Storage problems (Post-harvest 2). not in the data-driven set
- Marketability after storage (Post-harvest 2). not in the data-driven set

## Ranked traits kept

- Grow again
- Marketability
- Overall preference

## Questions to add to the ClimMob library

- Rainfall distribution. How was the rainfall during the season?
- Temperature. Compared with a normal season, how was the temperature?
- Soil quality. How good is the soil of the trial plot?
- Soil texture. What is the soil texture of the trial plot?
- Household assets. Which of these assets does your household own?
- Land owned. How much land does your household own, in hectares?

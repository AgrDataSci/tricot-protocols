# Template changes for bean-variety-testing (v2026-12-16)

Apply these changes to the ClimMob template `beantempl` on server `1000farms`, then re-render with `script/01-render-protocols.R`.

## Ranked traits to add

- Diseases resistance (ClimMob ID 1553, Vegetative)
- Pods per plant (ClimMob ID 3179, Harvest)

## Ranked traits to remove

- Germination (Vegetative). drove overall performance in tricot trials
- Vigor (Vegetative). drove overall performance in tricot trials
- Pests and Diseases (Reproductive). not in the data-driven set
- Drought tolerance (Reproductive). drove overall performance in tricot trials; essential in 29% of TPPs
- Flowering (Reproductive). not in the data-driven set
- Plant survival (Reproductive). drove overall performance in tricot trials
- Plant survival (Harvest). drove overall performance in tricot trials
- Cooking time (Post-harvest). essential in 88% of GloMIP TPPs; drove overall performance in tricot trials; moved to optional to keep the survey short
- Overall satisfaction  (Post-harvest). not in the data-driven set

## Ranked traits kept

- Grain colour
- Grain size
- Grow again
- Marketability
- Maturity
- Overall preference
- Overall vs Local
- Taste
- Yield

## Questions to add to the ClimMob library

- Rainfall distribution. How was the rainfall during the season? (steady, intermittent, erratic, no rain)
- Temperature. Compared with a normal season, was it warmer, colder or as usual?
- Soil quality. How good is the soil of the trial plot? (good, regular, poor)
- Soil texture. What is the soil texture of the trial plot? (sand, loam, clay)
- Household assets. Which of these assets does your household own?
- Land owned. How much land does your household own?

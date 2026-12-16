# Template changes for maize-variety-testing (v2026-12-16)

Apply these changes to the ClimMob template `maizetempl` on server `1000farms`, then re-render with `script/01-render-protocols.R`.

## Ranked traits to add

- Cob size (ClimMob ID 1789, Harvest)
- Grain quality (ClimMob ID 2212, Harvest)
- Flour baking quality (ClimMob ID new, Post-harvest)

## Ranked traits to remove

- Germination (Vegetative). drove overall performance in tricot trials
- Pests and Diseases (Vegetative). not in the data-driven set
- Fall armyworm resistance (Reproductive). folded into pest resistance (just enough); drove overall performance in tricot trials; essential in 30% of TPPs
- Maturity (Harvest). drove overall performance in tricot trials; essential in 95% of TPPs
- Grain size (Post-harvest). drove overall performance in tricot trials
- Overall satisfaction  (Post-harvest). not in the data-driven set
- Storage problems (Grain storage). not in the data-driven set
- Storability (Grain storage). not in the data-driven set

## Ranked traits kept

- Drought tolerance
- Grain colour
- Grow again
- Marketability
- Overall preference
- Overall vs Local
- Taste
- Yield

## Questions to add to the ClimMob library

- Rainfall distribution. How was the rainfall during the season? (steady, intermittent, erratic, no rain)
- Temperature. Compared with a normal season, was it warmer, colder or as usual?
- Soil quality. How good is the soil of the trial plot? (good, regular, poor)
- Soil texture. What is the soil texture of the trial plot? (sand, loam, clay)
- Flour baking quality. Which option has the best flour baking quality?; Which option has the worst flour baking quality?
- Household assets. Which of these assets does your household own?
- Land owned. How much land does your household own?

# Template changes for potato-variety-testing (v2026-12-16)

Apply these changes to the ClimMob template `potato` on server `1000farms`, then re-render with `script/01-render-protocols.R`.

## Ranked traits to add

- Diseases resistance (ClimMob ID 1553, Vegetative)
- Marketability (ClimMob ID 1561, Harvest)
- Maturity (ClimMob ID 1557, Harvest)
- Flesh color (ClimMob ID 2366, Harvest)
- Root shape (ClimMob ID 2322, Harvest)
- Taste (ClimMob ID 1562, Post-harvest)
- Texture after cooking (ClimMob ID 2803, Post-harvest)

## Ranked traits to remove

- Germination (Vegetative). not in the data-driven set
- Pests and Diseases (Vegetative). not in the data-driven set
- Pests and Diseases (Vegetative 2). not in the data-driven set
- Drought tolerance (Vegetative 2). not in the data-driven set
- Bacterial wilt (Harvest). folded into diseases resistance (just enough); drove overall performance in tricot trials
- Tuber maturity (Harvest). not in the data-driven set
- Tuber size (Harvest). drove overall performance in tricot trials
- Tuber appearance (Harvest). drove overall performance in tricot trials
- Marketability at harvest (Harvest). not in the data-driven set
- Dormancy (Post-harvest - 45 days after harvest). weak link with overall performance in tricot trials
- Tuber taste (Post-harvest - 45 days after harvest). not in the data-driven set
- Storability (Post-harvest - 45 days after harvest). not in the data-driven set
- Overall satisfaction  (Post-harvest - 45 days after harvest). not in the data-driven set
- Dormancy (Post-harvest - 60 days after harvest ). weak link with overall performance in tricot trials
- Tuber taste (Post-harvest - 60 days after harvest ). not in the data-driven set
- Storability (Post-harvest - 60 days after harvest ). not in the data-driven set
- Overall satisfaction  (Post-harvest - 60 days after harvest ). not in the data-driven set

## Ranked traits kept

- Grow again
- Overall preference
- Overall vs Local
- Yield

## Questions to add to the ClimMob library

- Rainfall distribution. How was the rainfall during the season? (steady, intermittent, erratic, no rain)
- Temperature. Compared with a normal season, was it warmer, colder or as usual?
- Soil quality. How good is the soil of the trial plot? (good, regular, poor)
- Soil texture. What is the soil texture of the trial plot? (sand, loam, clay)
- Household assets. Which of these assets does your household own?
- Land owned. How much land does your household own?

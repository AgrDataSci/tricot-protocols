# Template changes for sorghum-variety-testing (v2026-12-16)

Apply these changes to the ClimMob template `sorghum` on server `1000farms`, then re-render with `script/01-render-protocols.R`.

## Ranked traits to add

- Threshability (ClimMob ID 1568, Harvest)
- Grow again (ClimMob ID 1739, Post-harvest)

## Ranked traits to remove

- Germination (Emergence). essential in 59% of GloMIP TPPs; drove overall performance in tricot trials; moved to optional to keep the survey short
- Diseases resistance (Emergence). drove overall performance in tricot trials; essential in 38% of TPPs; covers antracnosis resistance
- Diseases resistance (Vegetative). drove overall performance in tricot trials; essential in 38% of TPPs; covers antracnosis resistance
- Drought tolerance (Vegetative). drove overall performance in tricot trials; essential in 34% of TPPs
- Antracnosis resistance (Vegetative). folded into diseases resistance (just enough); essential in 75% of GloMIP TPPs; no tricot data yet
- Plant survival (Vegetative). farmers rarely told varieties apart
- Antracnosis resistance (Physiological maturity). folded into diseases resistance (just enough); essential in 75% of GloMIP TPPs; no tricot data yet
- Plant survival (Physiological maturity). farmers rarely told varieties apart
- Panicle length (Physiological maturity). farmers rarely told varieties apart
- Threshabilty (Farmer assessment - Harvest). not in the data-driven set
- Stover yield (Farmer assessment - Harvest). drove overall performance in tricot trials
- Grain hardness (Farmer assessment - Harvest). not in the data-driven set
- Malting quality (Farmer assessment - Harvest). not in the data-driven set

## Ranked traits kept

- Grain colour
- Grain size
- Marketability
- Maturity
- Overall preference
- Overall vs Local
- Striga resistance
- Taste
- Yield

## Questions to add to the ClimMob library

- Rainfall distribution. How was the rainfall during the season? (steady, intermittent, erratic, no rain)
- Temperature. Compared with a normal season, was it warmer, colder or as usual?
- Soil quality. How good is the soil of the trial plot? (good, regular, poor)
- Soil texture. What is the soil texture of the trial plot? (sand, loam, clay)
- Household assets. Which of these assets does your household own?
- Land owned. How much land does your household own?

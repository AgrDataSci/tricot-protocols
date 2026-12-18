# Template changes for groundnut-variety-testing (v2026-12-16)

Apply these changes to the ClimMob template `groundnut` on server `1000farms`, then re-render with `script/01-render-protocols.R`.

## Ranked traits to add

- Plant architecture (ClimMob ID new, Vegetative)
- Stay green (ClimMob ID new, Vegetative)
- Threshability (ClimMob ID 1568, Harvest)
- Pods per plant (ClimMob ID 3179, Harvest)
- Grow again (ClimMob ID 1739, Harvest)

## Ranked traits to remove

- Germination (Vegetative). drove overall performance in tricot trials
- Vigor (Vegetative). drove overall performance in tricot trials; essential in 2% of TPPs
- Vigor (Reproductive). drove overall performance in tricot trials; essential in 2% of TPPs
- Flowering (Reproductive). drove overall performance in tricot trials
- Diseases resistance (Reproductive). drove overall performance in tricot trials but is weak in Eastern Africa; ask it where it applies; covers rust resistance
- Drought tolerance (Agronomic performance). drove overall performance in tricot trials; essential in 56% of TPPs
- Diseases resistance (Agronomic performance). drove overall performance in tricot trials but is weak in Eastern Africa; ask it where it applies; covers rust resistance
- Flowering (Agronomic performance). drove overall performance in tricot trials
- Maturity (Harvest). drove overall performance in tricot trials; essential in 84% of TPPs
- Harvest labour (Harvest). drove overall performance in tricot trials; stable across Eastern Africa, Western Africa; moved to optional to keep the survey short
- Shelling (Harvest). farmers rarely told varieties apart
- Haulm yield (biomass) (Harvest). drove overall performance in tricot trials
- Pod yield (Harvest). not in the data-driven set
- Oil content (Harvest). farmers rarely told varieties apart

## Ranked traits kept

- Grain colour
- Grain size
- Marketability
- Overall preference
- Overall vs Local
- Yield

## Questions to add to the ClimMob library

- Plant architecture. Which option has the best plant architecture?; Which option has the worst plant architecture?
- Stay green. Which option stays green the longest?; Which option dries the earliest?
- Rainfall distribution. How was the rainfall during the season?
- Temperature. Compared with a normal season, how was the temperature?
- Soil quality. How good is the soil of the trial plot?
- Soil texture. What is the soil texture of the trial plot?
- Household assets. Which of these assets does your household own?
- Land owned. How much land does your household own, in hectares?

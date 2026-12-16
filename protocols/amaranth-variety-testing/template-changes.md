# Template changes for amaranth-variety-testing (v2026-12-16)

Apply these changes to the ClimMob template `amarantemp` on server `1000farms`, then re-render with `script/01-render-protocols.R`.

## Ranked traits to add

- Drought tolerance (ClimMob ID 1555, Vegetative)
- Lodging tolerance (ClimMob ID 1788, Vegetative)
- Colour  (ClimMob ID 2341, Harvest)
- Biomass yield (ClimMob ID 1583, Harvest)
- Harvest labour (ClimMob ID 1582, Harvest)
- Overall preference (ClimMob ID 204, Harvest)
- Overall vs Local (ClimMob ID 205, Harvest)
- Grow again (ClimMob ID 1739, Harvest)

## Ranked traits to remove

- Germination (Nursery ). drove overall performance in tricot trials; asked in the project draft
- Vigor (Nursery ). drove overall performance in tricot trials; asked in the project draft
- Pests and Diseases (Nursery ). folded into pest resistance (just enough); asked by the crop team in the project draft; no tricot data to test it yet
- Tolerance to abiotic stress (Nursery ). asked by the crop team in the project draft; no tricot data to test it yet; moved to optional to keep the survey short
- Tolerance to abiotic stress (Vegetative). asked by the crop team in the project draft; no tricot data to test it yet; moved to optional to keep the survey short
- Plant population (tricot) (Vegetative). not in the data-driven set
- Leaf quality consumption (First Harvest). asked by the crop team in the project draft; no tricot data to test it yet; moved to optional to keep the survey short
- Overall satisfaction  (First Harvest). not in the data-driven set
- Regrowth (Second Harvest ). asked by the crop team in the project draft; no tricot data to test it yet; moved to optional to keep the survey short
- Leaf quality consumption (Second Harvest ). asked by the crop team in the project draft; no tricot data to test it yet; moved to optional to keep the survey short
- Transport (Second Harvest ). asked by the crop team in the project draft; no tricot data to test it yet; moved to optional to keep the survey short
- Taste (Second Harvest ). drove overall performance in tricot trials; moved to optional to keep the survey short
- Overall satisfaction  (Second Harvest ). not in the data-driven set
- Overall satisfaction  (Consumer evaluation ). not in the data-driven set
- Texture before cooking (Consumer evaluation ). not in the data-driven set
- Texture after cooking  (Consumer evaluation ). not in the data-driven set
- Aroma (smell) (Consumer evaluation ). not in the data-driven set
- Flavor  (Consumer evaluation ). not in the data-driven set

## Ranked traits kept

- Leaf size
- Marketability
- Yield

## Questions to add to the ClimMob library

- Rainfall distribution. How was the rainfall during the season? (steady, intermittent, erratic, no rain)
- Temperature. Compared with a normal season, was it warmer, colder or as usual?
- Soil quality. How good is the soil of the trial plot? (good, regular, poor)
- Soil texture. What is the soil texture of the trial plot? (sand, loam, clay)
- Household assets. Which of these assets does your household own?
- Land owned. How much land does your household own?

# Review notes for `new-questions.csv` (issue #25)

**Status: AI drafts, not reviewed.** Every `fr`, `pt` and `sw` text in `new-questions.csv` is a machine (AI) draft made on 23 December 2026. None has been checked by a native speaker. Do not send them to ClimMob until each language has been reviewed by a native speaker who knows the crops.

## How the drafts were written

- Meaning, the "best" and "worst" order of each statement, and the order of options are kept as in `en`.
- "Option" is *option* (fr), *opção* (pt) and *chaguo* (sw). "Sample", in consumer tests, is *échantillon*, *amostra* and *sampuli*. Mealiness (4835) still says "variety" in English, so the drafts say *variété*, *variedade* and *aina*.
- French follows the existing translations in `protocols/sorghum-onfarm-testing/questions-fr.csv` ("Quelle option a le meilleur … ?", a space before "?").
- Portuguese is Brazilian, as in `questions-pt.csv` of sorghum, which uses "variedade" for option; the drafts use "opção" to keep the meaning. Projects in Mozambique or Angola may prefer European/African forms (noted below).
- There are no earlier Swahili translations of library questions to follow; the Swahili drafts are the least certain.
- The 4 questions found in the library (5497, 1618, 5829, 4835) may already have translations in ClimMob. Check with `readMultiLanguagesFromQuestion` (needs the API key) and keep the ClimMob text where it exists.

## Terms to check

| Question | Language | Draft | Doubt |
|---|---|---|---|
| Soil texture (5869), Loamy | fr | Limoneux | In soil science loam is *franc*; *limoneux* is silty, but is more familiar to farmers |
| Soil texture (5869), Loamy | pt | Franco | Technical; farmers may say *barrento* or similar |
| Soil quality (5868), Poor | fr / pt | Pauvre / Ruim | *Pauvre* and *pobre* suggest fertility; check the intended sense |
| Household assets (5871), Mobile phone, Fridge, Piped water | pt | Telefone celular, Geladeira, Água encanada | Brazilian; Mozambique and Portugal say *telemóvel*, *frigorífico*, *água canalizada* |
| Household assets (5871), Motorbike | pt | Motocicleta | Mozambique says *mota* |
| Rainfall distribution (5866), options | sw | Thabiti, Ya vipindi, Isiyotabirika | Check that farmers tell the three apart |
| Temperature (5867), name | sw | Halijoto | Some areas say *joto* |
| Soil texture (5869), name | sw | Umbile la udongo | Some use *aina ya udongo* |
| Finger size (5881) | pt | Tamanho dos dedos | Check the usual word for banana fingers |
| Shattering resistance (5877) | pt / sw | Degrana / Kupukutika | Check the terms used for grain shattering |
| Stay green (5876), name | fr / pt | Maintien du vert / Permanência verde | Often left as *stay-green* in both |
| Suckers (5880) | pt / sw | Rebentos / Machipukizi | Brazil also says *filhotes*; *machipukizi* is also used for tillers (5873) |
| Tillering (5873), name | sw | Utoaji wa machipukizi | Same word as suckers |
| Pulp colour, texture (5884, 5885, 5887) | sw | Nyama ya tunda | Check the usual word for fruit pulp |
| Sourness (new) | sw | Uchachu | Check |
| Mealiness (4835), name | sw | Hali ya unga | No settled term found |
| Shelf life (5892), name | pt | Vida de prateleira | Fine for consumers? *conservação* is an option |
| Nutritional quality (5889) | all | | Decision D5 may drop it; drafted last |

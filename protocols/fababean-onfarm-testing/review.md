# Review of fababean-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| trait Striga resistance | Label "striga_resistance", mapped to the TPP trait "Orobanche Resistance" | Rename it "Broomrape (Orobanche) resistance" | Faba bean is attacked by broomrape (Orobanche), not Striga; the label misleads readers and the crop ontology mapping |
| traits Cooking time and Drought tolerance | Cooking time required with "no tricot data yet" (TPP 100%); Drought tolerance optional with crop evidence, "moved to optional to keep the survey short" | Swap them, or keep Cooking time if the crop team confirms it | Design rules: traits without data stay optional until the crop team confirms them. Same pattern as in bean-onfarm-testing |

## Questions for the maintainers
- The swap of a trait with no data for one with evidence follows a pattern seen in 14 protocols; see the general question in the review of core.

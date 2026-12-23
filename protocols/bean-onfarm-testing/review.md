# Review of bean-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| traits Pods per plant and Cooking time | Pods per plant is required ("essential in 94% of GloMIP TPPs; no tricot data yet"); Cooking time is optional ("essential in 88% of GloMIP TPPs; drove overall performance in tricot trials; moved to optional to keep the survey short") | Swap them: Cooking time required, Pods per plant optional until the crop team confirms it | The design rules say that where there is no data, the trait stays optional until the crop team confirms it. Cooking time has crop-level evidence, and only Taste is required in the consumption family, so it fits within the family cap. The hard-to-cook defect weighs heavily on bean choice |
| moment Post-harvest | Asks only Taste among ranked traits | Ask Cooking time here, next to Taste, if it becomes required | Cooking time is judged once the household has cooked the produce |

## Questions for the maintainers

- Plant architecture is optional ("moved to optional to keep the survey short"), although it drove overall performance stably across Central America and Eastern Africa, and the design rules say it separates bush and climbing types in common bean. Should it replace another required trait, given that the cap of six is full?
- The swap of a trait with no data for one with evidence follows a pattern seen in 14 protocols; see the general question in the review of core.

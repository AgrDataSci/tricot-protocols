# Review of cassava-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| traits Plant architecture and Pest resistance | Plant architecture is required ("essential in 69% of GloMIP TPPs; no tricot data yet"); Pest resistance is optional ("drove overall performance in tricot trials; essential in 76% of TPPs", crop evidence) | Swap them: Pest resistance required, Plant architecture optional until the crop team confirms it | The design rules say that where there is no data, the trait stays optional until the crop team confirms it; Pest resistance has crop-level evidence and a higher TPP share |
| question Germination (1551) | "Which option germinated more plants?; Which option germinated fewer plants?" | Ask sprouting of the stakes, for example "Which option had more stakes sprouting?; Which option had fewer stakes sprouting?" | Cassava is planted from stem cuttings, not seed. The design rules already say chayote asks sprouting instead of germination, "as the cassava ontology (CO_334) does for planted stakes" |

## Questions for the maintainers

- Cap of six required traits. Cassava has 5 required traits in the field part plus 3 or 4 in the post-harvest module of its product, 8 or 9 in total. Do product modules count toward the cap? If not, the design rules should say so, for cassava, banana and other crops with product modules.
- The swap of a trait with no data for one with evidence follows a pattern seen in 14 protocols; see the general question in the review of core.

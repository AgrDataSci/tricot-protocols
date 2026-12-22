# Review of bambaragroundnut-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| trait Maturity | optional | required | It drove overall performance in tricot trials of the crop group and is essential in 100% of GloMIP TPPs. The design rules ask TPP-essential traits when farmers can rank them, and the protocol has five required traits, so there is room for a sixth (phenology family has none required) |
| trait Flour baking quality | optional, "drove overall performance in tricot trials" | State why it is optional (for example, regional use of Bambara flour), or reconsider it as required where flour is a main use | The reason given is evidence for asking it, not for leaving it out. The six-trait cap and the two-per-family cap are not reached (consumption has only Cooking time required) |
| trait label "Pest resistance" (weevil_resistance) | Two traits share the label "Pest resistance": the general pest trait and weevil resistance | Label the second one "Weevil resistance" (storage pests) | The same label for two traits is confusing for teams choosing optional traits and in the data |
| trait Aphid tolerance, reason | folded, "folded into pest resistance (just enough); essential in 100% of GloMIP TPPs; no tricot data yet" | "folded into pest resistance: essential in 100% of GloMIP TPPs, but no tricot data yet show that farmers can tell options apart on it" | The design rule folds a specific pest unless a TPP holds it essential and farmers can tell options apart. What decides here is the missing evidence on the second condition, not "just enough" |
| traits Aphid tolerance and Weevil resistance, consistency | Aphid is folded; weevil is optional | Treat both the same way, both folded or both optional | Both are essential in 100% of GloMIP TPPs and both have no tricot data, yet they got different decisions |

## Questions for the maintainers

- Reasons for optional traits (all on-farm protocols). In 37 of 42 on-farm protocols, optional traits carry the reason "drove overall performance in tricot trials", the same wording that required traits carry. That says the trait had evidence, not why it was left out. Proposed: give each optional trait the reason it is optional (weaker link than the required ones, regional, cap of six reached, family cap reached, no crop data), so teams can judge whether to add it.
- Evidence level wording. Several optional traits say "drove overall performance in tricot trials" without "of the crop group", although their evidence level in traits.csv is crop group. Proposed: use one wording that matches the evidence level.

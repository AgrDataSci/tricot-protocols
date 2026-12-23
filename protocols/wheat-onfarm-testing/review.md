# Review of wheat-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| traits Lodging tolerance and Biomass yield | Lodging tolerance is optional with crop evidence and 62% of TPPs; Biomass yield is required with 24% | Swap them | Lodging has more support, and the architecture family has no required trait |
| question Biomass yield (1583), if kept | "higher haulm yield (biomass)" | "higher straw yield (biomass)" | Haulm is the legume term; Straw yield is already a trait of this protocol |
| question Tillering (5873) | "Which option had the most tillers?; Which option had the fewest tillers?" | "Which option had the most tillers with a spike?; Which option had the fewest tillers with a spike?" | Not every tiller produces a spike; productive tillers are what farmers value |
| trait Rust resistance | Folded into Disease resistance, which is optional and has 24% of TPPs, so rust is not asked by default; Rust resistance itself has crop evidence and 52% of TPPs | Unfold it and make it its own required trait, even if this takes the protocol to seven required traits (see the question on the cap of six in the review of core) | The design rules keep a specific trait when a TPP holds it essential and farmers can tell options apart; farmers can see rust, and it is a main reason to replace wheat varieties |

## Questions for the maintainers
- The swap of a trait with no data for one with evidence follows a pattern seen in 14 protocols; see the general question in the review of core.

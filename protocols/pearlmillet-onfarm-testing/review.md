# Review of pearlmillet-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| trait Maturity | Optional, although it has crop evidence and is essential in 98% of TPPs | Required | It is the best supported trait of the protocol; only two traits are required, so there is room |
| trait Disease resistance | Optional; Downy mildew (71% of TPPs) is folded into it, so no disease is asked by default | Required, asked at Vegetative, or ask Downy mildew as its own trait | Downy mildew is the main disease of pearl millet and is held essential by most TPPs |
| traits Grain colour and Taste | The only two required traits, both with "no tricot data yet" | Keep them only if the crop team confirms them | Design rules: traits without data stay optional until the crop team confirms them |

## Questions for the maintainers

- With two required traits and nothing at Vegetative, the protocol is very thin. Drought tolerance and Threshability (44% of TPPs each) may be worth asking where they apply. The TPP shares are the same as those of finger millet; see the note in the review of fingermillet-onfarm-testing.

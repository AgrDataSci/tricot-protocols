# Review of maize-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| traits Lodging tolerance and Maturity | Optional, although both have crop evidence and are essential in 98% and 95% of TPPs | Required, in place of Grain quality and Flour baking quality | Grain quality has "no tricot data yet"; Flour baking quality has only crop group evidence although maize has its own trials. Design rules: crop evidence first, and traits without data stay optional until the crop team confirms them |
| trait Disease resistance | Optional, "farmers rarely told varieties apart". Yet MSV, NCLB, ear rot and GLS, folded into it, each "drove overall performance in tricot trials" with crop evidence and are essential in 69% to 80% of TPPs | Make the general disease trait required, or ask MSV as its own trait | As built, none of these diseases is asked by default; the reasons in the table contradict each other |
| question Grain quality (4363) | "Which variety had the best grain quality?" | "Which option has the best grain quality?" (if kept) | Ranked statements say "option" (same point in cereals-onfarm-testing) |

## Questions for the maintainers
- The swap of a trait with no data for one with evidence follows a pattern seen in 14 protocols; see the general question in the review of core.

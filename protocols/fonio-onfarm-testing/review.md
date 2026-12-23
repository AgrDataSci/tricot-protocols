# Review of fonio-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| required traits versus the crop team's draft | Required: Nutritional quality, Taste, Grain size, Spike length, Drought tolerance, Biomass yield. Three of them (Nutritional quality, Spike length, Biomass yield) are not in the draft. Maturity, Lodging tolerance and Threshability, which the draft names as the main constraints, are optional | Make Maturity, Lodging tolerance and Threshability required in place of Nutritional quality, Spike length and Biomass yield | The draft (drafts/sop-oft-fonio.docx) says lodging, threshing and maturity are the main constraints of fonio, and the Benin sub-project profile switches on the same three. All evidence here is crop group (cereals), so the draft should weigh more. Farmers cannot perceive nutritional quality, so they cannot rank it (see the question in the review of cereals-onfarm-testing) |
| question Grain size (1559) | "best grain/seed size for the target market" | "Which option has the best grain size for the target market?" | Fonio is grown and sold for its grain; "seed" adds nothing |
| question Spike length (5888) | "Which option has the best spike length?" | If kept, use Panicle length, as the draft does, and word it "Which option has the longest panicles?" | Fonio has a panicle of racemes, not a spike; "best length" does not say what is ranked. Its only evidence is "drove overall performance in tricot trials of the crop group", which can only come from spike cereals such as wheat and barley; it has no TPP share and is not in the draft. The same applies to Grains per spike (optional) |
| question Biomass yield (1583) | "higher haulm yield (biomass)" | "higher straw yield (biomass)", or Stover yield as in the draft | Haulm is the legume term |
| traits Cob size and Shoot fly resistance | In the trait table (optional and folded) | Drop them | They are maize and sorghum traits pooled from the crop group and do not apply to fonio |
| trait Weed tolerance | Folded into Pest resistance; "asked by the crop team in the project draft; no tricot data to test it yet" | Keep it as its own optional trait, not folded into Pest resistance | Weeds are not pests, so farmers ranking pest resistance will not think of weeds; the draft asks it |
| traits Bird resistance and Bird damage | Bird resistance is folded into Pest resistance; Bird damage is dropped for a "weak link with overall performance" | Keep one bird trait, with one decision | The two rows describe the same thing with opposite decisions |
| trait Grain hardness | Optional; "asked by the crop team in the project draft; tricot data too thin to test it yet; moved to optional to keep the survey short" | Keep it optional, but drop "moved to optional to keep the survey short" | With no data it stays optional by the design rules; the survey length is not the reason |
| technician yield questions (2783, 2806, 2395) | Number of rows, Row length and Row distance, with no other way to give the harvested area | Add a question before them, "How was the plot sown?" (in rows / broadcast). In rows: ask the three row questions as now. Broadcast: skip them and use Plot size (1776) and its unit as the harvested area | Fonio is mostly broadcast, so plots often have no rows to count; Plot size is already asked at Establishment |
| species | Not recorded | Record the species of each entry (Digitaria exilis or D. iburua) in the trial metadata | The draft says farmers grow the two species apart and analyses them separately |

## Questions for the maintainers

- Lodging tolerance, if made required, is asked at Vegetative. In fonio, lodging of the thin stems happens near harvest and is what contaminates the grain with sand (draft); Harvest may be the better moment.
- The swap of a trait with no data for one with evidence follows a pattern seen in 14 protocols; see the general question in the review of core.

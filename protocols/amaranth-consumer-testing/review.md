# Review of amaranth-consumer-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| trait Taste, evidence | "Taste and texture come first, because they drove overall acceptability in the consumer tests of tricot-data"; the trait table says taste "drove overall acceptability in the consumer tests of cassava, potato and sweet potato" | Base the decision on leafy vegetable consumer data, or, where there is none, on the crop team's draft and the TPPs, and say so | The design rules say evidence is never borrowed across crop groups; cassava, potato and sweet potato are roots and tubers, amaranth is a leafy vegetable |
| traits Grittiness, Sweetness, Sourness | The introduction says bitterness, grittiness, sweetness and sourness come from the crop team's draft, but only Bitterness is in the survey, and the other three do not appear in the trait table at all | Add Grittiness, Sweetness and Sourness to the trait table with a decision and a reason (for example optional, to keep five ranked traits), or remove them from the introduction | The text promises traits that the protocol does not consider |
| trait Texture | "Which sample has the best texture (crunchiness when raw, softness when cooked)?" | State the preparation in the SOP (raw or cooked, and how) and keep only the matching description | A tasting serves the samples one way, so the double definition leaves the trait open to interpretation |
| preparation of samples | The SOP does not say how the samples are prepared | Bring back the preparation from the crop team's draft (drafts/sop-consumer-amaranth.docx): a standard local dish of leafy amaranth, in two preparations, amaranth alone and amaranth mixed with other African leafy vegetables | The draft defines it and the generated SOP dropped it; it is needed to define texture and to make sessions comparable |

## Questions for the maintainers

- Consumer tests, "Trial design" (all consumer protocols). The SOP gives no sensory protocol: how samples are prepared and cooked, portion size, serving temperature, and water or plain bread between samples. Proposed: add a short standard paragraph with these steps, and a crop-specific line for the preparation. Why: without it, sessions are not comparable across sites.
- Consumer tests, order of questions (all consumer protocols). Overall acceptability is asked after the specific traits (section 9 of 13 in amaranth). Proposed: discuss asking overall acceptability first. Why: in sensory evaluation overall liking is usually asked before attribute ratings, so that the attributes do not steer it.
- Consumer tests, Point of delivery (all consumer protocols). The introduction says the venue type (market, school, restaurant, household) is recorded once in the project metadata because it is the same for every participant, yet question 206 asks the GPS location for each participant, which in a centralized session will also be the same for everyone. Proposed: say why 206 is kept (for example, to tell sessions in different places apart), or record the session location once, like the venue type. Why: as written, the form repeats the same coordinates for every participant with no stated reason.
- Consumer tests, wording. Ranked statements mix "sample" (Taste, Texture, Bitterness, Overall acceptability) and "option" (Intention to buy). Proposed: use "sample" throughout consumer tests. Question 5809 "Overall vs Usual" has no question text ("-") in every consumer protocol, so the SOP does not say what is asked; proposed, following the on-farm counterpart 205 ("Overall, is A, B, C better or worse than the one that you currently grow?"): "Overall, is sample A, B, C better or worse than the one you usually eat?". In "Traits and evidence" the obligatory trait is labelled "Overall preference" while the survey calls it "Overall acceptability"; proposed: use one name.
- Library question 162 Package code (all protocols). The description only repeats the name ("Package code") and the type shows as "question". Proposed: description "Scan the QR code on the package, or type the code if it cannot be scanned", with the barcode/QR type shown. Why: the enumerator needs to know the code is scanned, and this is the key that links each record to its package.

# Review of cereals-onfarm-testing

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| trait Bean stakes | In the trait table as optional ("drove overall performance in tricot trials") | Drop it from the cereals protocol | Staking is a trait of climbing beans; it probably comes from maize-bean intercrop trials and does not describe a cereal |
| question Ears per plant | No ClimMob id, and "Which option has the best ears per plant?; Which option has the worst ears per plant?" | Mark it `new`: the ClimMob library has no ranked question for ears per plant, only "Number of cobs" (1792), an integer count per option, which could serve as a technician question instead; word it "Which option has the most ears per plant?; Which option has the fewest ears per plant?" | Every question needs an id or `new` (design rules, "Question wording"); "best ears per plant" does not say what is ranked |
| question Grain quality (4363) | "Which variety had the best grain quality?; Which variety had the poorest grain quality?" | "Which option has the best grain quality?; Which option has the poorest grain quality?" | Ranked statements say "option", never "variety" (design rules); the same library question is used in maize-onfarm-testing |
| question Biomass yield (1583) | "Which option has the higher haulm yield (biomass)?" | "Which option has the higher straw or stover yield (biomass)?" | Haulm is the legume term; cereal residues are straw (small grains) or stover (maize, sorghum, millets) |
| question ids 5866 to 5871, 5829, 5889 | Written as 5866.0, 5867.0 and so on in questions-en.csv and the SOP | Write them as integers | Only this protocol shows the decimal ids, which suggests a type conversion in the build; ClimMob ids are integers |
| traits Disease resistance and Pest resistance | Two separate traits, both optional, so no pest or disease trait is asked by default (only plant damage at Vegetative) | Replace them with the combined trait Pests and Diseases, as in amaranth, rtb, sweet potato and yam, and make it required | Rust, ear rot, NCLB and insect resistance are folded into these two traits, so, as built, the folded traits are not asked at all; one combined required trait keeps them within the cap |

## Questions for the maintainers

- Nutritional quality is a required ranked trait in cereals-onfarm-testing, small-grains-onfarm-testing and fonio-onfarm-testing. Farmers and consumers cannot perceive nutritional quality, and these SOPs are not lab protocols. Should it be removed from all three?
- The cereals group protocol pools maize traits (cob size, ear rot, NCLB, MSV, GLS, fall armyworm) and small-grain traits (spike quality, spike length, tillering). Is the protocol meant for one cereal at a time? If so, the SOP should say that the project removes the traits that do not apply to its crop, for example "Ears per plant" for wheat or "Spike quality" for maize.

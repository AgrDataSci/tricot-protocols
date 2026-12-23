# Decisions on the December 2026 review

Almendra Cremaschi reviewed all 61 protocols (`protocols/<protocol_id>/review.md`). Her reviews hold 172 proposed changes and 73 questions for the maintainers. This file groups them into decisions, each with a recommendation. Tick the box to accept a decision, or write your answer under it. The accepted decisions become build rules, and the protocols are rebuilt and synced.

Already done (PR #21): aroma for rice consumer, sweetness for dessert banana, and texture after cooking in the rice, pigeon pea and bambara groundnut consumer tests.

## A constraint first

ClimMob lets nobody edit a library question that a project uses, through the API or the platform (in its source, `getQuestionData` sets `editable` to false once a question is in any form, and both the API and the web question editor refuse it then). Almost every question the reviews want reworded is in use. So a rewording means a new `bioversity` question with the new text, which the sync puts in place of the old one. In the data collection moments the sync does this itself. In the registration of consumer tests it must wait for the ClimMob fix (rankings in the registration), or be done by hand.

- [ ] **D0.** Reword by creating new questions, as above, and keep `data/question-wording-fixes.csv` as the list of rewordings to create. Rewordings of consumer registration questions wait for the ClimMob fix. *Recommended.*

## Rules for every protocol

- [ ] **D1. Traits without data stay optional.** In 14 on-farm protocols a trait with "no tricot data yet" is required while a trait with evidence is optional (barley, bean, cassava, cowpea, faba bean, fonio, lentil, maize, pigeon pea, pumpkin, rice, soybean, wheat, yam). This breaks the design rule that such a trait "stays optional until the crop team confirms it". Fix the build so the rule holds, and let the crop teams confirm the exceptions. *Recommended: this is a build error, not a judgement call.*
- [ ] **D2. Cap of six.** Product modules (cassava, banana) do not count toward the cap. One seventh required trait is allowed where a trait is essential in most TPPs and farmers can judge it (rust in wheat), with the reason in `traits.csv`. *Recommended.*
- [ ] **D3. One pest and disease trait.** Where a protocol asks pests and diseases, one general trait, required and asked at End of season. A disease gets its own trait only where a TPP names it and farmers can rank it (rust in wheat, MSV in maize, downy mildew in pearl millet, blast in finger millet). This fixes amaranth, jute mallow, leafy vegetables, cereals, banana, maize, rice, pearl millet, finger millet, groundnut, legumes and roots, tubers and bananas. *Recommended.*
- [ ] **D4. One trait per thing ranked.** Merge Germination with Emergence, and Haulm yield with Biomass yield, in the eight legume protocols. Keep one bird trait in fonio. *Recommended.*
- [ ] **D5. Nutritional quality is not ranked.** Farmers cannot perceive it. Drop it from cereals, small grains and fonio. *Recommended.*
- [ ] **D6. Lodging at Harvest.** Ask lodging at Harvest in barley, finger millet, fonio, rice and small grains, where it is seen. *Recommended.*
- [ ] **D7. Establishment by planting material.** Seeds: "Which option had the most seedlings emerge?" in place of "germinated more plants". Stakes, setts and vines: sprouting or vine establishment (cassava, yam, sweet potato). Transplanted crops: plant survival after transplanting (rice with nursery, tomato, pepper, eggplant, turkey berry if raised in a nursery). *Recommended; new questions under D0.*
- [ ] **D8. Statements in the superlative.** Three options are compared, so "highest" not "higher", "most" not "more", in every ranked statement. *Recommended; new questions under D0, in one batch.*
- [ ] **D9. Reasons that say why.** An optional trait says why it is optional ("moved to optional to keep the survey short" is not a reason when it had evidence). Evidence wording matches the evidence level (crop or crop group). An empty TPP cell reads "not in TPPs". *Recommended.*

## Consumer tests

- [ ] **D10. How samples are prepared.** Every consumer SOP gets a short sensory paragraph: the product and a fixed recipe, portion size, serving temperature, and water or plain bread between samples. Where the crop team's draft gives the dish (amaranth, finger millet uji, fonio, pigeon pea, pumpkin, sorghum beverage), the SOP uses it. Elsewhere the project states the product and recipe in the project metadata (rice, wheat, barley, pearl millet, banana segment, jackfruit, jute mallow, turkey berry, leafy vegetables). *Recommended.*
- [ ] **D11. Taste evidence said plainly.** Taste stays core in every consumer test. Its reason says the evidence comes from the cassava, potato and sweet potato consumer tests and is kept for every crop as the core sensory trait, rather than claiming evidence of the crop's own group. *Recommended: no cereal or legume consumer data exist to borrow.*
- [ ] **D12. Texture by product.** Products eaten only cooked ask "texture after cooking" (done for rice and legumes; also pumpkin, the cooked dish of fonio and turkey berry, and amaranth if served cooked). Other products ask "Which sample has the best texture?", with the product named in the SOP (wheat, barley, pearl millet, banana, jackfruit), and sorghum beverage asks thickness in the mouth. The "crunchiness when raw" text goes. *Recommended.*
- [ ] **D13. Overall acceptability first.** Ask it before the specific traits, as sensory practice does to avoid the specific traits shaping overall liking. *Recommended; it changes the order in all consumer forms.*
- [ ] **D14. "Sample" everywhere.** Intention to buy (5519) and Aroma (2381) say "option". New questions with "sample", under D0, so they wait for the ClimMob fix. *Recommended.*
- [ ] **D15. Product modules from the drafts.** Bring back the optional raw grain module of finger millet and sorghum, as fonio has. Fonio raw grain uses "sample". *Recommended.*
- [ ] **D16. Cooking time is recorded, not ranked.** For pigeon pea and bambara groundnut (hard-to-cook), the kitchen records each variety's cooking time in the session metadata. *Recommended.*

## SOP text, every protocol

- [ ] **D17.** Define the decisions (obligatory, core, required, optional, folded) above the trait table; explain the Section column (one screen in ODK Collect, one group in ClimMob); show the options of library questions; show questions asked per option with "option A, B, C"; word the technician questions neutrally; and say that a perennial crop repeats its Harvest moment as needed (chayote, turkey berry). *Recommended.*

## Crop by crop

Accept the column you agree with, or change it. "Crop team" means the decision waits for the crop team, and the build does nothing until then.

| Protocol | Proposal | Recommended |
|---|---|---|
| bambara groundnut | Maturity required; label the storage pest "Weevil resistance"; aphid and weevil treated alike; say why flour quality is optional | Accept |
| banana | Add the general pest and disease trait (D3); say rankings at Shooting and Harvest are made once all three options reach the stage; Grow again "plant again"; planting material "suckers or plantlets" | Accept |
| barley, wheat | Biomass worded as straw yield; lodging at Harvest; wheat tillering "tillers with a spike"; wheat rust its own required trait (D2) | Accept |
| bean | Cooking time required at Post-harvest, pods per plant optional (D1); plant architecture for bush and climbing types | Accept; architecture crop team |
| cassava | Pest resistance required, plant architecture optional (D1); stakes sprouting (D7) | Accept |
| cereals | Drop bean stakes; Ears per plant as a new question; say the protocol is for one cereal at a time and the project drops the other crops' traits | Accept |
| chayote | Sprouting and fruit size reworded for the target market; whether farmers pre-sprout fruits | Accept wording; practice crop team |
| chickpea | Maturity and grain colour required; grain size and harvest labour only if the crop team confirms | Accept |
| cowpea | Maturity and disease required in place of harvest labour and shattering; Striga its own trait | Accept |
| faba bean | Rename Striga to "Broomrape (Orobanche) resistance"; cooking time and drought swap (D1) | Accept |
| finger millet | Maturity required, lodging optional at Harvest; blast (D3); malting quality worst statement; make the draft crop-specific | Accept; draft crop team |
| fonio | Required traits from the draft (maturity, lodging at Harvest, threshability) in place of nutritional quality, spike length and biomass; drop cob size and shoot fly; weed tolerance its own optional trait; ask how the plot was sown before the row questions; record the species | Accept |
| forages tropics | Soil adaptation in the abiotic family; leaf-stem ratio required; reworded establishment and spring regrowth; palatability | Accept; palatability crop team |
| fruit vegetables | List the crops covered; transplant survival (D7); fruit size for the target market | Accept |
| groundnut | Harvest labour, maturity and drought required (D1); ease of shelling; stay green at Harvest; disease required or switched on in Western Africa | Accept |
| horse gram, legumes | Drop flour baking quality and tillering; legumes disease required with a note for Asia | Accept |
| jackfruit, tree crops | A tree crop design (trees planted or grafted, several fruiting seasons); stays a starting point until the crop team sets traits | Accept |
| jute mallow, leafy vegetables | One pest and disease trait (D3); disease optional; sliminess note for the enumerator | Accept |
| lentil, soybean | Maturity required in place of seeds per pod or plant architecture (D1) | Accept |
| maize | Lodging and maturity required in place of grain quality and flour baking quality; MSV (D3) | Accept |
| oilseeds and spices, root and bulb vegetables | Split or leave as starting points until crop teams set traits | Crop team |
| peach palm consumer | Skin colour in the appearance family; in_draft column | Accept |
| pearl millet | Maturity required; downy mildew at Vegetative (D3); grain colour and taste only if the crop team confirms | Accept |
| pigeon pea | Maturity required, threshability optional; pest resistance required, seeds per pod optional; cooking time at Post-harvest | Accept |
| potato, yam | Tuber wording in place of roots; yam pest resistance required in place of cooking quality; drop swelling of pulp for yam; setts sprouting | Accept |
| pumpkin | Taste required at Post-harvest in place of vigour; storability; fruit size and flesh colour wording | Accept; storability crop team |
| rice | Disease required in place of grain shape or texture after cooking (D1); transplant survival with nursery; lodging at Harvest | Accept |
| roots, tubers and bananas | Swelling of pulp optional at Post-harvest as a gari trait; texture after cooking; disease required | Accept |
| sweet potato | Pest reason names weevil; vine establishment (D7); cooking time and flesh colour only if the crop team confirms; flesh colour wording | Accept |
| winged bean | Decide the product first (green pods, leaves, tubers or grain) | Crop team |

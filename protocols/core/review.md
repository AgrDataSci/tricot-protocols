# Review of core

Reviewer: Almendra Cremaschi
Date: 2026-12-22
Crop team consulted: not yet

Nothing specific to add. The core protocol holds only the obligatory and core traits and the crop-agnostic questions, so the points already raised for every on-farm protocol (in the review of amaranth-onfarm-testing) apply here: the superlative in ranked statements, the tense of library questions, the wording of the technician questions, soil texture, question types and the TPP column.

## Questions for the maintainers

- The SOP should say when a project uses core rather than a crop or crop group protocol (for example, a crop with no protocol yet) and that the project then adds the crop's traits by hand.
- In 14 on-farm protocols (barley, bean, cassava, cowpea, faba bean, fonio, lentil, maize, pigeon pea, pumpkin, rice, soybean, wheat, yam), a trait with "no tricot data yet" is required while a trait with crop or crop group evidence and TPP support is optional, often "moved to optional to keep the survey short". The design rules say a trait with no data stays optional until the crop team confirms it. Should the selection script apply that rule before the cap of six, so that evidence-backed traits fill the required slots first? Each of those reviews proposes the specific swap.
- The question tables in every SOP have a "Section" column, but no SOP says what it means. Readers cannot tell that questions with the same number share one screen in ODK Collect and one group in ClimMob. The SOP should explain the column in one line under the first table, or the column could be called "Screen".
- In 8 legume protocols (bambara groundnut, groundnut, horse gram, legumes, lentil, pigeon pea, soybean, winged bean), traits.csv lists Germination and Emergence as two traits, and Haulm yield and Biomass yield as two traits. Each pair ranks the same thing. Should each pair be merged into one trait that keeps the best evidence and the TPP share of both? The review of groundnut-onfarm-testing gives the detail.
- The Options column is empty for every ClimMob library question that has options, such as Slope (1745), so readers cannot see what farmers can answer. The SOP should show the options of library questions, as it does for new questions.
- Germination (1551) reads "Which option germinated more plants?; Which option germinated fewer plants?" in cassava, rice, fruit vegetables, turkey berry, pumpkin and wheat. Seeds germinate, not plants, and in the field farmers see seedlings emerge. Proposed: "Which option had the most seedlings emerge?; Which option had the fewest seedlings emerge?". For cassava, rice, fruit vegetables and turkey berry, their reviews also propose another trait (sprouting or survival after transplanting).
- The cap of six required traits sometimes leaves out a trait that is essential in most TPPs and that farmers can judge, such as rust in wheat. Should the design rules allow one more required trait in that case, with the reason written in traits.csv?

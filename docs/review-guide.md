# Reviewing a protocol

The protocols of version v2026-12-16 are `draft` until a reviewer and the crop team have checked them and their ClimMob template is updated. This guide is for reviewers and for an AI agent that helps one. Read [design-rules.md](design-rules.md) first.

## What to open

For a protocol `protocols/<protocol_id>/`:

- `questions-en.csv`, the questions by data collection moment and section, with types and options.
- `traits.csv`, every trait considered, its decision (`obligatory`, `core`, `required`, `optional`, `folded`, `drop`), the reason in words, the evidence level (`crop`, `crop group`, `none`), the share of GloMIP target product profiles that hold it essential, and whether it was in the crop team's draft.
- `sop/<protocol_id>-sop-en.md`, the English SOP as GitHub renders it. Review this one: comment on its lines in the pull request. The `.docx` beside it is the same text, built for download.
- `template-changes.md`, what changes against the current ClimMob template.
- `drafts/`, the crop team's original drafts, where they exist. Keep their trial design, timing and partner text for the project's own SOP.

## Checklist

1. **Traits.** Do the required traits match what farmers or consumers of this crop care about? Is anything missing that the crop team knows matters? Is any required trait one that participants cannot rank?
2. **Optional and dropped traits.** Should any come back for this crop or region?
3. **Moments.** Is each trait asked when participants can judge it? Is the crop harvested more than once?
4. **Questions.** Is each question clear in the field, with the right answer type and options?
5. **Sections.** Does each screen hold one decision? Are four questions on a screen too many for this crop?
6. **Length.** Is the form short enough for one visit? Consumer tests ask at most five ranked traits.
7. **Wording.** Does any library question need a fix that is not yet in `data/question-wording-fixes.csv`?

## How to record the review

Create `protocols/<protocol_id>/review.md` in a branch and open a pull request. Do not edit the generated files (`questions-*.csv`, `traits.csv`, `template-changes.md`, the SOP). The maintainers apply the review to the build rules and rebuild, so the change carries over to every protocol it concerns.

```markdown
# Review of <protocol_id>

Reviewer: <name>
Date: <YYYY-MM-DD>
Crop team consulted: <names or "not yet">

## Changes

| What | Current | Proposed | Why |
|---|---|---|---|
| trait <name> | optional | required | <reason> |
| question <name or id> | <current wording or type> | <proposed> | <reason> |

## Questions for the maintainers

- <anything to decide that is not a change>
```

A change that should hold for every crop (a wording, a section rule, a moment) goes under "Questions for the maintainers", so it becomes a design rule and not a one-off.

## For an AI agent helping a reviewer

- Read `docs/design-rules.md`, then the protocol's files above.
- Explain a decision from `traits.csv` only. The estimates behind it are unpublished and not in this repository; never invent them.
- Write the reviewer's proposals into `review.md` in the format above. Never edit generated files, and never commit to `main`.
- Name each library question by its ClimMob id, and each new question as `new` with its name.

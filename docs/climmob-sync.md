# Syncing the protocols with ClimMob

The protocols in this repository are the source of truth. Each ClimMob template follows its protocol, and it changes only through the steps below. Nobody edits a template's questions by hand in the platform, except to curate what the API cannot do (translations, confidential flags).

A template is a ClimMob project that is never used for a trial. Trial implementers clone it in the platform and run their trial in the clone. The sync touches templates only. ClimMob refuses every change to a form once its registration has started, so a running trial cannot be changed by mistake.

![From the evidence to the ClimMob templates](figures/workflow.svg)

## Linking a template

`protocols.csv` links each protocol to its template in two columns, `climmob_server` and `climmob_project_code`. These are set by hand when a template is created in the platform, and the build keeps them. The build fills `climmob_project_name`, `climmob_project_id` and `climmob_created` from `data/sops-1000farms.csv`, the project list that `script/01-get-surveys.R` pulls. The rest of the row comes from the build. A protocol with no code has no template yet, and the sync skips it.

## The workflow

| Step | Who | Script | Writes to ClimMob |
|---|---|---|---|
| 1. Pull the question library | Maintainer | `script/01-get-surveys.R` | No |
| 2. Build the protocols | Maintainer | the build in the private evidence repository | No |
| 3. Plan the sync | Maintainer | `script/02-sync-templates.R`, `dry_run = TRUE` | No |
| 4. Review the plans | Maintainer, crop team | `sync/<protocol_id>/plan.csv`, `changes.md` | No |
| 5. Apply the sync | Maintainer | `script/02-sync-templates.R`, `dry_run = FALSE` | Yes |
| 6. Record and render | Maintainer | `script/03-export-templates.R`, `script/04-render-protocols.R`, `script/05-render-pdf.R` | No |

Every script reads the API key from the `CLIMMOB_API_KEY` environment variable, for example in `.Renviron`. Never write the key into a script or a commit.

### 1. Pull

`script/01-get-surveys.R` lists the projects of the 1000farms server and their questions into `data/sops-1000farms.csv` and `data/surveys-sops-1000farms.csv`. The build reads these as the question library, so a question created in ClimMob is found by every protocol that asks it. It also writes `data/library-1000farms.csv`, the ids of the account's library. The `bioversity` account on 1000farms is the only provider of questions to the protocols. A question whose id belongs to another account, or comes from a trial on another ClimMob server, is written as a new question, and the sync creates it under `bioversity`. The sync also reuses only `bioversity` questions when it matches new ones against the library. The sync itself reads each template live from ClimMob, so it needs no export first.

### 2. Build

The build turns the trait evidence into each protocol's `questions-en.csv`, `traits.csv`, `template-changes.md` and SOP. A question with no ClimMob id is written with the id `new` and a type the sync can create, one of `ranked trait`, `select one`, `select multiple`, `decimal`, `integer`, `date` and `text`. A value asked for each option is `decimal per option` or `integer per option`. Once the sync has created it, the build reads its id from `data/climmob-new-questions.csv`.

### 3. Plan

Set `ids` in `script/02-sync-templates.R` to the protocols to sync, or leave it `NULL` for every protocol linked to a template in `protocols.csv`. With `dry_run = TRUE` the script only reads ClimMob. For each template it

1. reads the registration form and every data collection moment, with their groups and questions;
2. turns `questions-en.csv` into the target, one group per `section`, named by its number;
3. compares the two and writes `sync/<protocol_id>/plan.csv` and `sync/<protocol_id>/changes.md`.

`sync/` is ignored by git. `sync/summary-dry-run.csv` gives one line per template.

### 4. Review

Each row of `plan.csv` is a moment, a group or a question, with its action.

| Action | Meaning |
|---|---|
| `keep` | Already in the right moment and group, or a moment already in its place |
| `set order` | A moment the template has, with another place in the order |
| `move` | In the moment but in another group; the order call moves it |
| `add` | A library question to add |
| `create` | A question the library does not have yet; created once, then added |
| `remove` | In the template but not in the protocol |
| `removed with its moment` | In a moment the protocol does not have |
| `add in the platform` | A ranking or comparison in the registration form, as consumer tests ask. The API never adds these to the registration form, so the changelog lists them to add by hand in the platform |
| `keep, required by ClimMob` | Not in the protocol, but ClimMob requires it (the package code, for instance); it stays first in its group |
| `not an owner question` | The protocol names a ClimMob id that is not a question of the template owner (`bioversity`); the template is skipped until the build is fixed |

ClimMob's days after registration set the order of the moments, not their timing. The timing is in the SOP, in words, because a number of days gets followed blindly. The sync gives the socio-economic moment 0 and the other moments 1, 2, 3 in the order of the protocol, and sets them again on moments the template already has (`set order` in the plan). The final moment, on which ClimMob runs its analysis, is the last one that ranks the options and is neither optional, technician nor socio-economic. ClimMob cannot change the final flag of an existing moment, so a mismatch is listed under "To set in ClimMob" in `changes.md`.

`changes.md` is the changelog entry of the sync, with the questions added and removed by moment. Read it with the crop team when the change is large.

With `remove = FALSE` nothing is removed. Questions, groups and moments not in the protocol stay, at the end of the form.

### 5. Apply

Before the first live sync, run `script/07-probe-form-editing.R` on a project with no registrations. It checks that ClimMob removes and reorders questions as its source code says, and it puts the form back as it was.

Then set `dry_run = FALSE`. Start with one protocol in `ids`. The script

1. creates the new questions, once for all protocols in the run. It reuses a question when the library already holds the same text, type and options, and records every id in `data/climmob-new-questions.csv`;
2. for each form, creates the missing moments, sets the order of the others, creates the missing groups, adds the questions, removes those not in the protocol, orders the form as the protocol does (this also moves questions between groups), and deletes the emptied groups;
3. removes the moments not in the protocol;
4. reads the template again and writes `sync/<protocol_id>/verify.csv`, which says for each form whether its place in the order, its questions and its groups match the protocol, and `log.csv`, with every call and its answer;
5. adds the changelog entry to `protocols/<protocol_id>/CHANGELOG.md`.

A refused call is logged and does not stop the rest. Commit `data/climmob-new-questions.csv` and the changelogs.

### 6. Record and render

Run `script/03-export-templates.R` to record what the templates now hold in `protocols/<protocol_id>/template.csv`, then `script/04-render-protocols.R` and `script/05-render-pdf.R`. A second sync of a template in step plans nothing.

## The project profile

The sync also keeps part of each template's profile in step, in the same plan (rows of level `profile` in `plan.csv`) and the same live run.

- The description says which protocol and version the template holds and links to its SOP.
- The keywords get the crop, tricot, the use case and template. Keywords set by hand stay.
- Country, number of participants, the option labels, the experiment site, the unit of analysis and the objective come from `data/climmob-profile.csv`, one row per use case. The site, unit and objective are names as ClimMob shows them, and the sync finds their ids.

The name, coordinator, email, affiliation, languages and the SOP template switch stay as set in the platform. The API cannot set the languages or the trial documentation.

## What stays in the platform

The API cannot set the confidential flag of personal data questions or create projects. It can set the translations of library questions (`multiLanguageQuestion`); the new questions to translate are in `data/translations/new-questions.csv`, one row per text, with a column per language. Create a new template in the platform, add its code to `protocols.csv`, and the sync fills its forms. Set translations and confidential flags in the platform after the sync.

## Tests

`Rscript tests/test-sync.R` runs the sync of three protocols against a fake ClimMob server built from `data/surveys-sops-1000farms.csv`. The fake server refuses what ClimMob refuses, such as removing a required question, an order that leaves out a group or a question, and deleting a group that holds a required question. The tests check that every linked protocol builds a target, that new questions are created once, that the template matches the protocol after the sync, and that a second sync plans nothing. They need no API key. Run them after any change to `script/helper/helper-06-sync.R`.

# Pre-teaching review and corrections (2026-12-29)

## Context

Review of the complete `Learning_materials/skripta.qmd` and `Presentation/presentation.qmd` before the first release and the lecture of 2027-01-04, requested by Ondřej Mottl on 2026-12-29 because both files changed substantially in December. Source state reviewed: `main` at `7dcbe80`. Branch: `docs/l12-readme-corrections`.

## Independent reviews

Read-only subagents that had not taken part in the drafting:

- two complete readings of the skripta (against the rules, and from the point of view of a student reading alone), with every page of the PDF and the HTML viewed;
- three complete readings of the deck (rules; narrative and agreement with the skripta; every reveal state of the live HTML and every page of the PDF);
- recomputation of the printed statistics from the data and a simulation of the split-tank example;
- glossary coverage of the skripta.

The main statistical findings were then recomputed independently by the authoring assistant in R 4.5.1 and R 4.6.2.

## Corrections of content

- **R² of the mixed model.** `predict(mod, re.form = NA)` of a `glmmTMB` model fitted with `REML = TRUE` returned the raw treatment means, not the estimates of the fixed part (glmmTMB 1.1.15.2; `lme4` and `fixef()` agree with each other). The variance of the fixed part is now computed from `fixef()`, in the hidden and in the visible code. Shares of drying, tanks and froglets: 40, 16 and 44 % (before: 37, 17 and 46 %); marginal R² 0.40 and conditional R² 0.56 (before: 0.37 and 0.54). The deck prints no R².
- **Spread of the residuals.** The skripta said that the spread is similar for small and large estimates. The residual SD is about 2.1 mm in dried and 1.4 mm in non-dried tanks; the text now says so and reports that a model with a separate residual SD for each treatment gives practically the same difference.
- **Drying and tadpole density.** The text called the higher density in dried tanks confounding. All tanks were stocked with 50 tadpoles and the density differed only after drying, so it is a possible pathway of the effect. The limitation now says that the total difference is not in doubt, but its share caused by density is unknown. This changes a limitation approved on 2026-12-09; Ondřej Mottl approved the new wording on 2026-12-30.
- **Rule on the number of independent answers.** It now covers predictors that change within groups (15 beeches with two leaves each are 15 pairs). The split-tank example says that half a tank is the unit and what several froglets per half would require.
- **Metamorphosis day.** The slope within tanks is an average; it is not clear in several tanks.
- **Survival outlook.** One row is one tadpole, as in the deck.
- **Open questions.** The questions on oak stems and islands from the beginning of the skripta are answered.
- Deck: the slide on assumptions no longer shows the answer before the question; the answers and speaker notes of the interval vote, the limits of a fixed factor and the effective number of tanks are more precise.

## Corrections of form

- Skripta: 37 glossary links at first occurrences, closing quotation marks, a formula wider than the PDF page, the order of the prompt and the answer to the main question, a separate heading for the six situations, two missing points in the summary, one wrong statement about L07.
- Deck: layout of the split-tank slide, visible residual lines in the three-layer figure, label positions, line breaks before units.

## Not changed

- The PollsLive quiz (`pollslive/quiz.json`), so the approved activation stays valid (input checksum `87cd11ec…`).
- Length of the skripta; both timing estimates for the complete deck exceed 90 minutes. Ondřej Mottl decided on 2026-12-30 that the deck stays complete and that slides 21, 32, 45 and 52–57 (page numbers of the PDF) are not shown in the lecture on 2027-01-04. An independent reviewer estimated about 82 minutes for this route and about 111 minutes for the complete deck; neither was timed in practice.

## Validation

- Independent check of the corrections by a new read-only reviewer: one high, three medium and six low findings, all resolved. The high finding concerned the new rule on predictors that change within groups, which would have counted 30 leaves instead of 15 pairs; it now counts comparisons. The reviewer also asked that the way drying was assigned to the tanks be checked in Ward et al. (2023); this has not been done.
- `R/render_skripta.R` with R 4.5.1: exit 0, 64 pages; the changed pages checked by eye.
- Deck rendered with the render functions of the lesson: exit 0, 60 PDF slides, `docs/index.html` identical to `Presentation/presentation.html`; the changed slides checked by eye and the reveal states of the changed layouts checked in the live HTML, with nothing below the canvas.
- PollsLive was not synchronised again: the quiz inputs are unchanged, and the render reused the files of the synchronised render of 2026-12-10 after their input checksum was found equal to the checksum of the current quiz and of the receipt. Live test on 2026-12-30, approved by Ondřej Mottl: the poll was opened, the participation, embedded and results pages each loaded three times with HTTP 200 and all three questions, and the poll was closed again (voting off, results hidden). No vote was submitted.
- `renv.lock` updated on 2026-12-30 from the R 4.5.1 library used for the render: 39 packages added (among them `glmmTMB` 1.1.15.2, `glossary`, `showtext` and `sysfonts`), `Rcpp` raised from 1.1.1 to 1.1.2, none removed. The installed packages did not change.
- Two independent reviews of the pull request on 2026-12-30 (content; written rules) found nothing that must change before merge. Their smaller findings are corrected: neutral title of slide 20 and a shorter question on it, one linking sentence on the spread of the residuals, "v průměru" for the metamorphosis day, the number of stocked tadpoles and the multiple of the residual SD taken from the code, no `tapply()` in the new hidden chunk, and the stage log. Both documents were rendered again (64 pages, 60 slides); compared with the previous PDFs, only the intended passages and slide 20 changed.
- `_internal/R/check_prior_practices.R L12`: 38 applied, 4 missing (deck only, reasons in the Stage 4 record), 4 not triggered.

## Use of AI

The reviews, the recomputation and the corrected wording were prepared with Claude (Anthropic) at the request of Ondřej Mottl, who decides on their acceptance in the pull request.

# Stages 4-5 - Slide Storyboard, Build, and Human Review

## Metadata

- Week: L11
- Date: 2026-10-22
- Author: Claude Code (Opus 5.5), working with Ondřej Mottl
- Reviewer: Ondřej Mottl

## Git checkpoint

- Stage group: Stages 4-5 presentation
- Branch: `lesson/l11-presentation` (created locally with explicit authorization from Ondřej Mottl, 2026-10-22; not pushed)
- Base branch and commit: `main` at `dd0b922` (squash merge of the Stages 2-3 PR #2)
- Stages 2-3 PR merged: [x] (#2, 2026-10-22)
- Branch created from updated default branch: [x] (`git pull --ff-only` on `main` reported it up to date with `origin/main`)
- `git status --short` reviewed before editing: [x] (clean)
- Presentation PR: not created

## Inspiration consulted

- Relevant sources from `_internal/obecne/nove/biostatistics_course_inspiration_hub.md`: [CUNY Biostatistics, linear model extensions](https://jsgosnell.github.io/cuny_biostats_book/content/chapters/Linear_model_extensions.html) (oysters in tanks; "is n 75 oysters or 3 tanks?") and [Modern Statistics with R, section 8.8](https://www.modernstatisticswithr.com/regression.html). These are the sources recorded in Stage 0 and used for the approved skripta.
- Visual or data-storytelling pattern worth borrowing: one question ("kolik nezávislých odpovědí máme?") asked before any model; the same biological question answered four ways and compared side by side; the tank-by-tank strip plot as the anchor graph that returns whenever a new model treats tanks differently.
- How the pattern is adapted to this course's slide rules: every block opens with a data moment, a vote or a prediction; the term (pseudoreplikace, pevný faktor, náhodný faktor, náhodný intercept) arrives only after the encounter. Model output is shown as short excerpts beside visible code; the full output stays in the skripta.
- Revision 2 web research (2026-10-22, two read-only research subagents, Sonnet; reports summarised here):
  - Adopted: the data built from its components, layer by layer (DeBruine & Barr simulation appendix, <https://debruine.github.io/lmem_sim/>; Winter 2013, <https://arxiv.org/abs/1308.5499>, "the random effect gives structure to the error term"); the treatment mean / own mean / model estimate per group, after Bayes Rules! ch. 15–17 (<https://www.bayesrulesbook.com/chapter-15>) and McElreath's reedfrog tanks (<https://bookdown.org/content/1850/multilevel-models.html>); arrows from raw group means to model estimates, ordered by group size (Tristan Mahr, <https://www.tjmahr.com/plotting-partial-pooling-in-mixed-effects-models/>); group means added to the within/between-slope figure (Friendly et al., <https://arxiv.org/abs/1302.4881>); the effective number of independent observations from the design effect (Lai, <https://bookdown.org/marklhc/notes_bookdown/hierarchical-multilevel-models.html>; Lazic et al. 2018, <https://www.biorxiv.org/content/10.1101/183962>), drawn as our own curve because no source plots it.
  - Rejected by the author after the mock-up: the bell curve of tank shifts and the simulation of different tank shares.
  - Rejected as out of scope: null-world false-alarm simulations (Stage 0 decision 6), shrinkage-weight formulas, prediction intervals for a new tank, random slopes in the core, intercept–slope correlations, likelihood-ratio or AIC selection of random structures.
- What from the source is intentionally not being reused: matrix notation, Type III tests and df approximations, DHARMa and `performance` diagnostics, nested and crossed random effects, AICc comparison of random structures, simulated null worlds (Stage 0 decision 6).

## Presentation vision

One question carries the deck: **Vylézají z tůní, které vyschly, menší žabky?** Students commit to a biological prediction on slide 2 and see the answer to its first half on slide 12. The second half, *how sure can we be?*, is the real subject. Part A meets the experiment and shows that froglets of one tank resemble each other. Part B asks how many independent answers the experiment gives, compares a model that counts every froglet with a model that counts every tank, names pseudoreplication, and fulfils the L05 promise about crab marsh means. Part C tries the familiar remedy, the tank as a categorical predictor, and finds that it fails for drying but works for a predictor that varies within tanks (day of metamorphosis). Part D introduces the random intercept as each tank's own baseline drawn from a common distribution, fits it with `glmmTMB()`, and reads the fixed effect, the two standard deviations, the shifted baselines, the diagnostics and the marginal and conditional R². Part E decides between fixed and random factors from the question and shows a design that no model can rescue. The close answers the opening question with its limitations, gives the seven design questions and opens the next lesson with survival instead of length.

The slides distil the approved 51-block skripta (plus its five R² sections) and introduce no core concept that the skripta lacks. Deliberately left to the skripta:

- the data-acquisition box (Zenodo download, SHA-256);
- the histogram and residual plot of the all-froglet model and the residual plot of the tank-means model (the deck shows the residuals-by-tank contrast instead);
- the reversed predictor order with −1,98 mm (speaker note only);
- the `requireNamespace()` preflight, the package comparison table and the check that `glmmTMB()` without a random term reproduces `lm()` (one speaker-note sentence);
- the R² recap from sums of squares and the R² as a share of variance (the deck goes straight to the three variance parts);
- the warning box reconciling the 27 % and 17 % shares (speaker note only);
- the dry-mass box and the random-slope Extra;
- the five "Vaše vlastní studie" boxes and the one-page template (one transfer slide and the checklist represent the thread; the speaker note points students to the skripta boxes).

## Mandatory story map

- Artifact: Presentation (`Presentation/presentation.qmd`)
- Granularity: one row per slide, including section dividers and PollsLive slides
- Story-map status: complete
- Heading-strip audit completed: [x]
- Knowledge-state audit completed: [x]
- Human story-map approval: approved
- Approved by: Ondřej Mottl
- Approval date: 2026-10-22
- Approval decision and requested revisions: Ondřej Mottl approved revision 2 of the story map and the knowledge-state ledger on 2026-10-22 („I approve the story map“), after requesting revision 1 (study-design thread, pictures, colours, easier Q1) and choosing the five random-intercept visuals of revision 2 from a mock-up. This approval did not cover the PollsLive block, the illustration plan or the cuts; those were decided separately the same day (below).
- Deck as built: the table below is the approved revision-2 plan. The 71 slides as rendered on 2026-12-09 are mapped, with their own ledger and audits, under "Deck as built: story map, ledger and audits".
- Separate decisions (Ondřej Mottl, 2026-10-22): **PollsLive** integration map and the three exact questions approved as written (key C–B–A). **Illustration plan** (T, G1–G6) approved as written. **Cuts:** none; the deck keeps all 66 slides, and the five cut candidates are marked as optional in their speaker notes so they can be skipped live.

Revision 1 (2026-10-22), requested by Ondřej Mottl after reading the first map: (1) reuse the skripta pictures and add more where useful; (2) give students a study-design thread in the deck; (3) show the treatment colours side by side before deciding; (4) Q1 needs no mental arithmetic. Applied: the five „Vaše vlastní studie“ steps now close Parts A–E (rows 13a, 27, 35a, 49a, 53a) with one new recurring illustration (G6); slide 40 is folded into 39 as a fragment; Q1 asks for the calculation, not its result. After a side-by-side comparison figure (`l11_barvy_uprav_srovnani.png`, scratchpad, with a deuteranopia simulation), the author chose the `_brand` steel blue and terracotta for the treatments and asked for the same change in the skripta. That change was made on this branch (`barvy_vyschnuti` and four alt texts in `Learning_materials/skripta.qmd`), and the skripta outputs were re-rendered. Lettered rows keep the original slide numbers stable for discussion.

Revision 2 (2026-10-22): two rounds of web research on teaching the random intercept (record below, *Inspiration consulted*) produced seven candidate visuals, mocked up from the froglet data (`Temp/mock_slides/ukazky.qmd`, git-ignored). Ondřej Mottl rejected the bell curve of tank shifts and the simulation of different tank shares and accepted the other five: the data built in three layers (slides 38, 38a, 38b, replacing the old dot plot on 38), the effective number of independent froglets (44a), the small, middle and large tank (44b), arrows by tank size on 45, and tank means on the day-of-metamorphosis figure (34). Each needs a matching skripta addition (see *Skripta additions required by revision 2*).

`Internal role` and `Speaker note` are backstage. `Student-facing heading` is the exact proposed visible title; headings with numbers will compute them inline. No full slide copy has been drafted. Numbers in speaker notes come from the Stage 2 numerical check (`Workflow/records/2026-10-21-stage-2-learning-materials.md`) and from a 2026-10-22 rerun of the L10 island and mammal values; on the slides every value will be computed from the data or model objects.

| Order | Internal role | Student-facing heading | Speaker note |
|---|---|---|---|
| 1 | Question-first title (title image T) | Vylézají z tůní, které vyschly, menší žabky? | `.course-title .course-title-illustrated` arrival screen: L11, formal title „Hierarchická data a náhodné efekty“, course link, portrait title image slot `zabky_titulni.png`. |
| 2 | Visual hook plus personal prediction (G1) | Jak velké žabky vylezou z tůně, která vyschla? | G1 (= skripta S1, drying pool) left. Right: two sentences of context (pools dry out in droughts and refill after rain; size at the end of metamorphosis matters for survival on land) and three equal vote cards: menší · stejně velké · větší. Show of hands; ask students to remember their choice. The data answer the first half on slide 12; "how sure?" returns on slide 56. |
| 3 | PollsLive collection | Co si pamatujete z minulé lekce? | Generated by the PollsLive include: QR/link plus three self-paced L10 retrieval questions. |
| 4 | Retrieval Q1 (generated) | Desetkrát větší ostrov má podle modelu Mocninný vztah asi 2,45krát víc druhů. Kterým výpočtem zjistíte, kolikrát víc druhů má ostrov stokrát větší? | Exact text under *PollsLive retrieval proposal*. |
| 5 | Retrieval Q2 (generated) | Krabicový graf hmotností v kilogramech označil 11 z 83 druhů savců jako možná odlehlé. Kolik druhů označí krabicový graf stejných hmotností převedených na z-skóre? | As above. |
| 6 | Retrieval Q3 (generated) | Co z těchto grafů residuí poznat nemůžeme? | Spoken bridge: L10 ended with "Jsou ostrovy jednoho souostroví nezávislá pozorování?" Residual plots cannot answer that; the froglets show how to find out. |
| 7 | Learning outcomes | Výsledky učení | Five incremental bullets matching the skripta outcomes. Terms (hierarchie, pseudoreplikace, pevný a náhodný faktor, náhodný intercept) appear only as destinations, with restrained highlights. |
| 8 | Section divider | Žabky z pokusných nádrží | Minimal H1. |
| 9 | Source and design (G2) | Pokus se `r pocet_nadrzi` nádržemi | G2 (= skripta S2, outdoor tanks) left. Right, four short lines: Ward et al. (2023), Kansas 2021; 64 cattle tanks of 1 000 l; half dried out and were refilled before the experiment; 50 tadpoles of *Lithobates blairi* per tank; froglets only from the 16 fish-free tanks, each measured when it left the water. Footer: data Dryad, CC0. |
| 10 | Design schematic, noticing task | Které nádrže vyschly a kolik žabek z nich vylezlo? | The 8 + 8 schematic from the skripta (tank number inside, froglet count below). Prompt: was drying decided for a froglet or for a tank? Fragment 1: always for the whole tank. Fragment 2: 295 froglets from dried and 190 from non-dried tanks, although every tank received 50 tadpoles (inline; planted for the limitation on slide 56). |
| 11 | Data inspection habit | Jeden řádek tabulky představuje jednu žabku | Code left (`read.csv()`, `factor()` with the non-dried tanks as reference group, `str()`, `colSums(is.na())`), output right. Quick question: which column says which tank a froglet came from? Fragment card (inline): 485 rows, 0 missing values, body length 19–35 mm in whole millimetres. |
| 12 | First data moment, answers slide 2 | Jak velké jsou žabky z vyschlých a nevyschlých nádrží? | Violin plot with narrow box plot and jittered froglets in the treatment colours (skripta figure, presentation canvas). Pair: how large is the difference, do the groups overlap? Fragment: group means (inline) and "compare with your choice on slide 2". It looks like a clear result. |
| 13 | Same data, new layer; think–pair–share (anchor graph) | Stejné žabky rozdělené podle nádrží | Tank strip plot ordered by tank mean, with mean ticks. 30 s think, then pairs: what do froglets of one tank have in common? Do tanks with the same treatment differ? Fragment: tank-mean ranges (inline; non-dried 26,3–30,6 mm, dried 23,0–26,7 mm); each tank shared its water, algae and tadpole density. |
| 13a | Design thread, step 1 of 5 (G5) | Vaše vlastní studie: otázka a měření | Recurring thread layout (`.panel-olive` kicker „Vaše vlastní studie · krok 1 z 5“). 1 min individually, then tell a neighbour: organism, measured quantity with unit, what you compare, where you would sample. Fragment: the reference example with G5 (= skripta S4): dragonfly larvae, body length in mm, woodland versus field pools, several pools in several regions; labelled as a hypothetical planning example without data. Speaker note: the skripta boxes and the one-page template support the same thread at home. |
| 14 | Section divider | Kolik nezávislých odpovědí máme? | Minimal H1. |
| 15 | Hierarchy named from the design | Žabky v nádržích, nádrže v pokusu | Diagram froglet → tank → treatment (skripta figure). Name „hierarchická data“. Fragment: three everyday hierarchies (opakovaná měření jednoho jedince, organismy z jedné lokality, plochy v jednom bloku); observations of one group resemble each other. |
| 16 | Prediction vote, partner convince | Na které úrovni se rozhodovalo o vyschnutí? | Small schematic repeated. Question: „Kolik nezávislých odpovědí na otázku o vyschnutí dává tento pokus?“ Four equal cards: 485 · 295 · 16 · 2 (inline; 295 misreads the dried froglets, 2 counts the treatments). Partner convince, then `.rn-circle-orange` on 16. |
| 17 | Concept naming, contrasted panels | Žabka je jednotka pozorování, nádrž jednotka nezávislé replikace | Two panels: jednotka pozorování (what one row describes; žabka; 485) versus jednotka nezávislé replikace (the smallest unit that received the treatment independently; nádrž; 16). Why it matters: a tank that happened to have worse water can be balanced only by more tanks, not by more froglets from it. One line: the crab lesson met the same situation (answered on slide 26). |
| 18 | Familiar model on all rows | Model, který počítá každou žabku zvlášť | Visible `lm(delka_tela_mm ~ vyschnuti)` left; output excerpt right (coefficient rows, `confint()`, residual df). Inline: −3,51 mm, SE 0,199, df 483, p far below 0,001. „Vypadá to velmi jistě.“ |
| 19 | Residual check, pair, reveal by tank (anchor graph returns) | Vypadají residua tohoto modelu v pořádku? | Left: residuals versus fitted values (two columns, nothing alarming). Pair: is anything wrong? Fragment right: the same residuals by tank, in the tank order of slide 13; the number of tanks whose mean residual lies more than 1 mm from zero (inline). Takeaway: residuals of one tank move together, so they are not independent. Callback L03: a residual plot alone cannot see groups. |
| 20 | Familiar model on unit means | Model, který počítá každou nádrž jednou | Visible `aggregate()` and `lm()` on the tank means left; output excerpt right. Inline: −3,76 mm, SE 0,617, df 14. Callback: the crab marshes were handled the same way. The residual plot of this model is fine (skripta). |
| 21 | Prediction vote, partner convince | Který model dá širší interval spolehlivosti? | Two equal model cards: „každá žabka zvlášť (485 řádků)“ and „každá nádrž jednou (16 řádků)“, same question, no results. Vote: všechny žabky · průměry nádrží · oba stejně široký. |
| 22 | Evidence reveal and interpretation | Stejný rozdíl, `r format_cz(pomer_se, 0)`krát větší nejistota | Comparison table (estimate, SE, 95% CI, df) and the purple interval plot. Fragment: the estimate barely moved; SE ×3,1 (inline); df 483 → 14; the difference stays clear in the honest model, we only know its size less precisely. |
| 23 | Explanation and naming | Proč `r pocet_nadrzi` nádrží nevydá za `r pocet_zabek` žabek | Froglets of one tank share water, food and density, so a second froglet from the same tank says little new about drying. The all-froglet model "sees" far more independent information: too small SE, too narrow interval, too many df, too small p. Name „pseudoreplikace“. L05: a too small SE makes a false alarm (chyba I. typu) more likely than α. `.box-rule`: the level at which the predictor varies decides the number of independent answers. |
| 24 | Misconception MCQ (blank heading) | *(prázdný nadpis)* | Blank-heading MCQ box: „Pokus zopakujete a chcete rozdíl odhadnout přesněji. Co pomůže nejvíc?“ A: dvakrát víc žabek v každé ze 16 nádrží; B: dvakrát víc nádrží se stejným počtem žabek; C: měřit žabky na desetiny milimetru; D: A i B pomohou stejně. Partner convince, then circle B. The reasons for every option arrive on slide 25. |
| 25 | Interpretation with metaphor (G3) | Víc žabek zpřesní nádrž, víc nádrží zpřesní odpověď | G3 (new: one tank measured endlessly versus many unvisited tanks) left. Right: why A, C and D fall short and B works, one line each. `.takeaway-strip`: velký počet řádků neznamená velký počet nezávislých opakování. |
| 26 | Callback that fulfils the L05 promise | Proč jsme u krabů a křídlatky pracovali s průměry | Question first: why did the crab lesson model 13 marsh means instead of 392 crabs? Fragment: latitude varies only between marshes, so 13 answers; SE of the slope 0,034 for all crabs versus 0,080 for marsh means (inline, ratio inline). One line: knotweed leaves were averaged per population for the same reason. |
| 27 | Design thread, step 2 of 5 (G6) | Vaše vlastní studie: kolik nezávislých odpovědí? | Thread layout with G6 (new recurring planning illustration) small at the top right. Own study first: at which level does your predictor vary, what is your unit of independent replication, how many units versus measurements per unit could you manage? Fragment, reference example: two designs with the same 240 larvae, 24 pools × 10 larvae versus 4 pools × 60 larvae (inline from the skripta design inputs); pairs say how many independent answers each gives to „les, nebo pole?“; reveal 24 versus 4 (2 woodland and 2 field pools). |
| 28 | Spine return (mid-lecture) | Co už o žabkách víme? | `.box-question` repeats the title question. Left `.panel-result`: froglets from dried tanks are shorter by about 3,8 mm (tank means, inline); 16 independent answers; honest SE about 0,6 mm. Right `.panel-question`: tank means count a tank with 11 and with 47 froglets equally, lose the differences within tanks and cannot use predictors measured on single froglets. Can one model keep every froglet and still count tanks? |
| 29 | Section divider | Nádrž jako další prediktor? | Minimal H1. |
| 30 | Prediction vote with visible code | Co model vypíše pro vyschnutí, když přidáme nádrž? | Visible `lm(delka_tela_mm ~ factor(nadrz) + vyschnuti)`. Equal cards: podobný rozdíl s menší SE · podobný rozdíl s větší SE · rozdíl blízký nule · žádný odhad. Show of hands. |
| 31 | Evidence reveal | Pro vyschnutí zbylo jen `NA` | Output excerpt: the last coefficient rows with `vyschnutivyschla NA` and „(1 not defined because of singularities)“, marked with one `.rn-box-orange`. Speaker note: in the reversed order R reports −1,98 mm, which is only tank 2 minus tank 54 (skripta box). |
| 32 | Explanation and naming, rule | Vyschnutí a nádrž nesou stejnou informaci | The schematic of slide 10 with each tank inside its treatment row. With its own coefficient for every tank, drying is already contained in the tank coefficients; nothing is left to estimate it from. Name „pevný faktor“ (each level its own coefficient; the particular levels interest us). `.box-rule`: a predictor that varies only between groups cannot sit beside the group as a fixed factor. |
| 33 | Prediction vote (within-tank predictor) | Souvisí den metamorfózy s délkou žabky? | Prompt: a tadpole that stays longer in the water has more time to grow; froglets of one tank left the water between day 41 and 82 (inline). Two questions: what do you expect within a tank, and what will a model that ignores tanks show? Cards: rostoucí · žádný · klesající vztah. |
| 34 | Evidence reveal, two panels | Uvnitř nádrží jsou pozdější žabky větší | Two-panel figure: one purple line for all froglets versus parallel lines within tanks in the treatment colours. Fragment (revision 2): each tank's mean day and mean length as a large open circle in its treatment colour, so the "later tank = smaller froglets" pattern between tanks is visible next to the rising lines within tanks. Inline: −0,007 mm per day (p 0,69) versus +0,23 mm per day (SE 0,012), about 2,3 mm per ten days. |
| 35 | Interpretation and generalisation, contrasted panels | Proč se vztah ukázal až uvnitř nádrží | Points back to the open circles of slide 34: dried tanks released froglets later on average (inline) and smaller, so differences between tanks hide the pattern within tanks. Contrasted panels: „prediktor se mění jen mezi skupinami → pevný faktor nepomůže (vyschnutí)“ versus „prediktor se mění uvnitř skupin → pevný faktor pomůže (den; bloky; opakovaná měření)“. Name „blok“. Bridge line: for drying we still need a model that keeps every froglet but counts tanks. |
| 35a | Design thread, step 3 of 5 (G6) | Vaše vlastní studie: co se mění uvnitř jednotek? | Thread layout with G6. Own study: what varies within your units (date, position, size class, observer), and could units be grouped into blocks with similar conditions? Fragment, reference: size and stage of larvae and sampling date vary within a pool; choosing woodland and field pools in the same 6 regions (inline) makes the region a block. |
| 36 | Section divider | Každá nádrž má vlastní výchozí úroveň | Minimal H1; "výchozí úroveň" is plain language, explained on slides 37–39. |
| 37 | Groups as a sample (G4) | Zajímá nás nádrž 27 sama o sobě? | G4 (= skripta S3, tanks standing for pools in a landscape) left. Right: a repeated experiment would use other tanks with other water and algae; we care how much pools typically differ, not whether tank 27 beats tank 54. Quick question: is the tank like drying (levels we care about) or like a sample? |
| 38 | Data built in layers, step 1 (revision 2) | Z čeho se skládají délky žabek? | One mm axis, tanks on the x axis grouped by treatment and ordered by mean. Only the two treatment means as horizontal segments in the treatment colours. Prompt: if every froglet were exactly the treatment mean, what would the data look like? |
| 38a | Data built in layers, step 2 (repeated heading) | Z čeho se skládají délky žabek? | Same frame, plus orange arrows from the treatment mean to each tank mean (graphite tick). Each tank sits a bit higher or lower; the shifts scatter on both sides, roughly like the normal reference shape of L10. Name „náhodný faktor“ (tanks as a sample of possible pools) and „náhodné efekty“ (the shifts). |
| 38b | Data built in layers, step 3 (repeated heading) | Z čeho se skládají délky žabek? | Same frame, plus the grey froglets around their tank means. One sentence: délka žabky = průměr úpravy + posun nádrže + odchylka žabky; a plain `lm()` lumps the last two into one residual, the new model keeps them apart (Winter's "structure in the error term"). Leads directly into the equation on 39. |
| 39 | Text-only equation → one froglet's numbers → symbols and naming | Z čeho se skládá délka jedné žabky | Text-only equation: odhadnutá délka žabky = intercept + rozdíl po vyschnutí × vyschla + odchylka nádrže. Fragment 1: value table and substitution for froglet 1 of tank 45, then its residual (all inline from the hidden mixed-model fit on this slide). Fragment 2 (formerly slide 40): $y_{ij} = \beta_0 + \beta_1 x_j + u_j + e_{ij}$, every symbol in words; $u_j$ comes from a normal distribution with mean 0 and an estimated SD. Name „náhodný intercept“ and „smíšený model“. If the slide gets crowded in the render, it is split again into two slides with the same heading. |
| 41 | Software step | Model s náhodným interceptem v R | One line on why `glmmTMB()`: `lm()` cannot estimate random effects; the formula is written as in `lm()` and `lme4`; the same function later handles yes/no answers and counts. Visible call with `REML = TRUE`; `(1 \| nadrz)` read aloud as „intercept se liší podle nádrže“. Speaker note: the REML sentence of the skripta; `glmmTMB()` without the random term reproduces `lm()`; install once with `install.packages("glmmTMB")`. |
| 42 | Prediction vote | Bude standardní chyba blíž modelu žabek, nebo modelu nádrží? | Two reference cards with the SEs (0,199 all froglets; 0,617 tank means; inline). Vote: kolem 0,2 · mezi nimi · kolem 0,6 · víc než 0,6. |
| 43 | Evidence reveal (fixed effect) | Jak velký je rozdíl a jak přesně ho známe | Output excerpt of `Conditional model` plus `confint(parm = "beta_")`. Inline: −3,73 mm, SE 0,604, 95% CI −4,91 to −2,54. `.box-result`: the SE matches the tank-means model although every froglet stays in the model, so the model "recognised" that drying varies between 16 tanks. Small note: `z value` instead of `t value`, slightly optimistic with 16 tanks; it does not change the conclusion. |
| 44 | Variance components, vote then reveal | Liší se víc nádrže, nebo žabky v jedné nádrži? | `Random effects` excerpt with its two rows. Question first (show of hands). Fragment: tank SD 1,15 mm, residual SD 1,90 mm (inline), each read in millimetres; then about 27 % of the variability left after drying lies between tanks (text-only share and numbers, compressed). |
| 44a | Effective sample size (revision 2) | Kolik nezávislé informace je v 16 nádržích? | Prediction first: if we measured 100 froglets in every tank, how many independent froglets would that be worth? Fragment: purple curve of the estimated number of independent froglets against froglets per tank (16 tanks, the between-tank share from slide 44), levelling off at about 60 (dashed graphite "strop"); orange point at our experiment (about 30 froglets per tank → about 55 independent froglets, not 485; inline). Takeaway: the uncertainty therefore came out about 3× larger than in the all-froglet model, matching the SE ratio of slide 22 (inline). Closes the MCQ of slide 24 with a number. No formula on the slide; the computation is in a collapsed skripta box. |
| 44b | Prediction then reveal: three tanks (revision 2) | Malá, střední a velká nádrž: čemu model věří? | Three panels: the smallest (11 froglets), a middle (19, the largest of the small-tank cluster, because tank sizes form two clusters 11–19 and 38–47) and the largest tank (47), grey froglets, the treatment mean (graphite dashed) and the tank's own mean (orange). Pair prediction: where will the model put each tank's baseline? Fragment: the purple model baseline, between the two lines, visibly pulled from the tank mean towards the treatment mean for the small tank and almost on the tank mean for the large tank. |
| 45 | Partial-pooling overview, pair (anchor graph returns) | Kde leží odhadnuté výchozí úrovně nádrží? | All 16 tanks ordered by froglet count (documented exception to the slide-13 order, because tank size is the point): hollow tank means, purple model baselines, orange arrows between them, dashed treatment lines. Pair: which tanks moved most, and why? Fragment: tank 45 with 11 froglets moved 0,47 mm, tanks with 40 or more froglets at most 0,13 mm (inline); with 11–47 froglets per tank the pull is small, and a small tank "borrows" information from the others. |
| 46 | Diagnostics in known terms, pair | Co prozradí residua a výchozí úrovně nádrží? | Three panels: residual histogram, residual Q–Q plot, Q–Q plot of the 16 tank deviations. Pair, with L10 vocabulary: which shape do you see? Fragment: mild right skew from a few large froglets; tank deviations near the line, but only 16; the drying conclusion does not hinge on it (the tank-means model agrees). |
| 47 | Prediction, stacked-bar reveal | Kolik variability zachytí vyschnutí a kolik nádrže? | Three equal cards first: vyschnutí · rozdíly mezi nádržemi · rozdíly mezi žabkami v nádrži; which part is largest? Fragment: the stacked-bar figure comparing the all-froglet model with the mixed model (purple drying, orange tanks, grey froglets). Takeaway: the mixed model took nothing away from drying; it split the residuals into two parts. Speaker note: why the 27 % of slide 44 and the share here differ (different denominator). |
| 48 | Naming and caveat | Marginální a podmíněné R² | Two cards in words and numbers (inline): marginální R² (drying only) and podmíněné R² (drying plus tanks). `.box-warning`: a high conditional R² does not mean that drying matters; the model describes differences between tanks but does not explain them. One line: R² is comparable only for the same response and observations (L09). |
| 49 | Synthesis table | Čtyři způsoby, jak odpovědět na stejnou otázku | Table of the four approaches in their stable order: units, estimate, SE (inline; fixed factor „nelze“). Fragment: when the simpler route suffices (predictor varies only between groups, similar group sizes, no predictor within groups: group means give practically the same answer). |
| 49a | Design thread, step 4 of 5 (G6) | Vaše vlastní studie: zápis modelu | Thread layout with G6. Own study: write the formula in the form `odezva ~ prediktor + (1 \| jednotka)` and say what one row of your table will be. Fragment, reference: one row is one larva; `delka_larvy_mm ~ okoli + (1 \| tun)`, `okoli` with levels `les` and `pole`. |
| 50 | Section divider | Pevný, nebo náhodný faktor? | Minimal H1. |
| 51 | Decision rule card | Zajímají nás konkrétní úrovně, nebo celý soubor možných úrovní? | `.box-rule` with the four skripta questions (konkrétní úrovně? opakovaly by se v novém pokusu? je úrovní dost, zhruba pět a víc? na které úrovni se mění prediktor?). Fragment: applied to the froglets, drying is fixed and the tank random (16 levels). |
| 52 | Small-group transfer | Pevný, nebo náhodný? Šest situací z biologie | Six scenario cards in a 3 × 2 grid (grass species, river sites, field blocks, bats weighed repeatedly, sex, three lakes). Groups of 3–4, 2 minutes. Fragment badges per card (pevný / náhodný / opatrně). Reasons from the skripta solution in the speaker note. |
| 53 | Design limit, warning | Když nepomůže ani model: jedno ošetřené povodí | Hubbard Brook: one calcium-treated and one reference watershed, hundreds of maple seedlings. Quick question: how many independent answers about calcium? Fragment: one treated unit and one control. `.box-warning`: chybu v návrhu analýza neopraví. Speaker note: Mack Creek (clear-cut versus old growth, one section each). |
| 53a | Design thread, step 5 of 5 (G6) | Vaše vlastní studie: pevný, nebo náhodný faktor? | Thread layout with G6. Own study: which grouping variables are fixed and which random, and does every level of your predictor have several independent units, not one? Fragment, reference: surroundings fixed; pool random, and region too if pools were chosen in regions; several woodland and field pools in each region, otherwise the design falls into the one-watershed trap of slide 53. |
| 54 | Section divider | Závěr | Minimal H1. |
| 55 | Silent write, then pair | Napište závěr o žabkách dvěma větami | Evidence card (inline): mixed-model difference with 95% CI, 16 tanks, marginal R². Sentence stems: „Žabky z vyschlých nádrží byly … (95% interval …), odpověď stojí na … nezávislých nádržích.“ and „Hlavním omezením je …“. 40 s, then compare with a neighbour. |
| 56 | Spine answer | Vylézají z vyschlých nádrží menší žabky? | `.box-result` (inline): about 3,7 mm shorter (95% CI about 2,5–4,9 mm) from 16 tanks; drying captures about X % and tanks about Y % of the variability. Limitations: drying and tadpole density overlap (295 versus 190 froglets, slide 10); only 16 tanks; tanks are not wild pools. Callback to slide 2. |
| 57 | Design checklist, closes the thread (G6) | Sedm otázek před prvním měřením | `.box-rule` with the seven skripta questions in compact form, each tagged with the thread step that earned it; G6 small. One line: a control differs only by the treatment, and treatments are allocated by lot. Closing line: the five answers from the thread give a one-page design (template in the skripta), useful for a semester project or a first meeting with a supervisor. |
| 58 | Key-ideas summary | Co si odnést | Five one-line takeaways from the skripta summary, with semantic highlights. |
| 59 | Closing question and next-lesson bridge | Co když nás nezajímá délka, ale přežití pulců? | Prompt: for every tadpole we record whether it survived to metamorphosis (ano/ne). Pairs: what is one row now, what is the unit of independent replication, would `(1 \| nadrz)` still belong in the model? Answer: tadpole, tank, yes; the hierarchy comes from how the data were collected. What changes is the type of response, which the next lesson takes up. |

### Revision 3 (approved 2026-10-23)

Approval: Ondřej Mottl approved revision 3 as written on 2026-10-23. Open decision 1: (a), cause plus robustness; adding the day of metamorphosis stays in the speaker notes. Open decision 2: the skripta also mirrors the new effective-information narrative (49) and the slide 52 message, besides the tank labels and the independence callback.

Requested by Ondřej Mottl after reviewing the rendered deck (author review batch 3). Slide numbers below are the rendered numbers (1–67), not the order labels of the table above.

#### Structure

- The design thread leaves the froglet story. Slides 14, 28, 37, 56 and 61 („Vaše vlastní studie“ steps 1–5) are removed from their places. A new final section follows the froglet conclusion (after slide 64): H1 „Paralelní studie: larvy vážek v lesních a polních tůních“, then five slides, one per step. Each slide asks the class a planning question about the suggested dragonfly study (question → pairs → reveal of the worked answer), using the G5/G6 images. The block ends with the seven-question checklist (slide 65). Students' own study appears only as a pointer to the skripta template on the checklist slide.
- New slide after slide 20 (residuals by tank): „Lineární model potřebuje nezávislá pozorování“. Callback to the four checks of L03 (shape of the relationship, constant spread, shape of the residuals – the normality checked in L10 – and independence). The all-froglet model breaks the fourth: R fits it, but its SE, interval and p-value are wrong. Slide 19 gets one line: „R model spočítá, i když jeho předpoklady neplatí.“
- Totals: 67 − 5 + 1 + 1 (H1) + 5 = 69 slides.

#### Data and quiz

- Tank labels become `N2`, `N4`, … in the dataset itself (`R/prepare_frog_data.R` → `data/zabky_nadrze.csv`), so the deck, the skripta and later exercises share them; all text mentions („nádrž 27“) and figure orders are updated.
- PollsLive Q2: the evidence becomes the L10 box plot of mammal body mass in kilograms (as in the L10 skripta), not the histogram. Q3 stem: „Grafy residuí modelu Mocninný vztah neukazují žádný zřetelný problém. Co z nich přesto poznat nemůžeme?“ Options, answers and key unchanged.

#### Slide changes

- 10: tank labels N…
- 12: group means as large points.
- 33 „Vyschnutí a nádrž nesou stejnou informaci“: new figure. One row per tank, 16 tank-coefficient columns plus the `vyschla` column; the `vyschla` column is exactly the sum of the eight dried-tank columns (orange outline), so the model has nothing left to estimate drying from.
- 39: reworded heading „Zajímá nás konkrétní nádrž, nebo nádrže obecně?“ and shorter text.
- 42 (third layer): grey segments from each froglet to its tank mean (the residuals).
- 43–44: the formula says „přepínač ‚vyschla?‘“; the caption about the model is replaced by the values themselves (intercept, difference, deviation of the example tank), then substituted into the formula.
- 45: a figure of the fitted model (tank baselines and treatment lines) after the call; „v příští lekci zvládne i odezvy typu ano/ne a počty“ → „a je dostatečně flexibilní i pro složitější modely“.
- 48: the share is built visually (a bar of tank variance plus froglet variance, orange part = share) before any number; the formula goes to the speaker notes.
- 49: new narrative: designing the experiment with either many single-froglet small tanks or more froglets in fewer large tanks; the curve shows how many single-froglet tanks our 16 tanks are worth (about 55, ceiling about 60).
- 50: layout fixed so no text is pushed below the figure.
- 51: tanks ordered by mean froglet length, dashed treatment lines in the treatment colours, froglet counts labelled.
- 52: the model now handles the non-independence; then ask which assumption is left (shape of the residuals) and whether it holds: no, a long right tail (skewness 1,8) made by late, large froglets. See open decision 1.
- 54 R²: the stacked bars of slide 53 repeated with brackets; marginal R² = purple part, conditional R² = purple + orange.

#### Skripta

- Tank labels via the dataset.
- Independence callback (four checks of L03, normality from L10) where the all-froglet model is fitted, stating that the model is wrong for this question.

#### Open decisions

1. Slide 52, after "the residuals are not normal": (a) explain the cause (late, large froglets) and that the conclusion stands because the tank-means model gives the same answer; or (b) also show that adding the day of metamorphosis removes the tail (skewness 0,4), but changes the drying estimate to −5,5 mm because drying delays metamorphosis (a mediator).
2. Should the skripta also mirror the new effective-information narrative (49) and the slide 52 message, or only the tank labels and the independence callback?

Planned totals (revision 2): 66 visible slides (revision 1's 62, plus two more layer steps 38a–38b, plus 44a and 44b), including 6 H1 dividers (8, 14, 29, 36, 50, 54), 4 PollsLive-generated slides (3–6), 1 blank-heading MCQ (24), 5 design-thread slides (13a, 27, 35a, 49a, 53a) plus the checklist (57), 6 in-deck illustrations (G1 on 2, G2 on 9, G5 on 13a, G3 on 25, G4 on 37, G6 recurring on 27, 35a, 49a, 53a and 57) and the title image (1).

## Knowledge-state ledger

| Concept block | May assume before | Introduced or earned here | Must not assume yet | Evidence or experience |
|---|---|---|---|---|
| 1 — Hook, retrieval, outcomes (1–7) | L10: logarithm turns multiples into equal steps; z-score changes only location and scale; residual plots and Q–Q plots; L10 closing question on islands; L03: residual plots cannot detect groups. | Lesson question; a personal biological prediction; retrieved L10 ideas (multiplicative reading of the exponent, scale versus shape, what residual plots cannot show). | Any hierarchy vocabulary, the froglet data, any mixed-model idea. | G1, show of hands, three L10 evidence-reading questions. |
| 2 — Experiment and data (8–13) | Observations, variables, `NA`, `str()`, `table()`, reference group (L00–L10); graphs of a numeric variable by group (L01, L06); violin plot (skripta). | Source and design (drying per tank); the unit of observation (froglet); counts per tank; a clear difference between treatments; froglets of one tank resemble each other, tanks differ within a treatment. | Unit of replication; the word hierarchie; uncertainty of the difference. | G2, schematic, visible inspection code, violin plot, tank strip plot. |
| 3 — Independence and pseudoreplication (14–28) | Block 2; SE shrinks with the number of independent observations (L04); SE, CI, df, p, type I error (L04–L05); `lm(y ~ skupina)` (L06); `aggregate()`/group means (L05, L07); residual plots (L03). | hierarchická data; jednotka nezávislé replikace beside jednotka pozorování; naïve and tank-means models; residuals move together within tanks; same estimate, about three times the SE; pseudoreplikace and its consequences in words; more froglets ≠ more tanks; why crabs and knotweed were averaged; transfer to a planned design; what tank means lose. | Fixed versus random factors; mixed models. | Diagram, vote, contrasted panels, two code-and-output pairs, residuals by tank, comparison table and interval plot, MCQ, G3, crab SEs, G5 transfer, spine card. |
| 4 — Tank as a fixed factor (29–35) | Multiple predictors and categorical predictors (L06–L07); confounding (L07); block 3. | `NA` for drying when the tank is a factor; pevný faktor named; a between-group predictor cannot sit beside the group as a fixed factor; a within-group predictor can, and the pattern can hide between groups; blok named. | Random factors and random intercepts. | Visible code and vote, output excerpt, schematic, two-panel figure, contrasted panels. |
| 5 — Random intercept (36–49) | Population and sample (L04); normal reference shape (L10); model notation $y_i$, $\beta_j$, $e_i$ (L03–L08); `pkg::fn()` calls; SD (L01); R² and its comparability rule (L03, L09); histogram and Q–Q reading (L10). | Tanks as a sample; the data built from treatment mean, tank shift and froglet deviation; náhodný faktor and náhodné efekty; the three-part decomposition in words, numbers and symbols; the effective number of independent froglets and its ceiling with 16 tanks; small tanks pulled towards the treatment mean more than large ones; náhodný intercept and smíšený model; `glmmTMB()` and `(1 \| nadrz)`; the fixed effect and its interval (SE like the tank-means model); z instead of t; two SDs and the share between tanks; shifted baselines of small tanks; diagnostics of a mixed model; three variance parts; marginal and conditional R²; when the simpler route suffices. | Random slopes (skripta Extra only); likelihood-ratio tests; specialised mixed-model diagnostics; the ICC term; the design-effect formula on a slide. | G4, three-layer build, equations with one froglet, effective-sample curve, three-tank panels, visible code, two votes, output excerpts, partial-pooling figure, three diagnostic panels, stacked bar, synthesis table. |
| 6 — Fixed or random (50–53) | Blocks 4–5. | Four decision questions; classification in new biological designs; one treated unit per treatment cannot be rescued by any model. | — | Rule card, six scenarios, Hubbard Brook story. |
| Design thread (13a, 27, 35a, 49a, 53a, 57) | At each step only the part just finished: 13a after block 2; 27 after block 3; 35a after block 4; 49a after block 5; 53a after block 6. | Own question and measurement; own unit of replication and units versus measurements; within-unit variables and blocks; own model formula; own fixed and random factors; the seven design questions. Reference answers for the hypothetical dragonfly design. | Fitting the own model; design theory, power analysis (out of scope). | Five thread slides with the reference example, checklist. |
| 7 — Conclusion and close (54–59) | Complete lesson; confounding (L07). | Conditional answer with the unit of replication and limitations; seven design questions; key ideas; the hierarchy stays when the response changes. | Models for yes/no answers and counts (next lesson). | Written answer, evidence card, result box, checklist, summary, closing question. |

## PollsLive retrieval proposal

This block needs **its own explicit approval** (integration map plus exact questions) in addition to the story map, per `.ai/authoring/pollslive.md`.

### Integration map

- Placement: slides 3–6, after the hook (slide 2) and before `Výsledky učení` (slide 7), via `{{< include ../pollslive/generated/active.qmd >}}`. In the deck this block replaces the skripta's opening callback (skripta block 2); the L10 islands question becomes retrieval Q3, and the L05 crab question moves to slide 26, where it is answered.
- Retrieves: approved, merged and released L10 material (`L10-v1.0.0-20261015`; the deck at `d76cab3`). Q1 covers the multiplicative reading of the power-law exponent. Q2 covers the difference between transformations that change only location and scale and those that change shape. Q3 covers what residual plots can and cannot show, which is the L10 closing question.
- Bridge (spoken): L10 ended with "Jsou ostrovy jednoho souostroví nezávislá pozorování?" Residual plots cannot answer that; the froglets show what can.
- Scheduled lecture: 2026-12-14 (from `_pollslive/pollslive/activation-2026-27.json`, L11 row, currently disabled and unpinned).
- Difficulty: one short computation (Q1, U2), one transfer to a new variable (Q2, U3), one interpretation of evidence (Q3, U2); every distractor encodes a named misconception, options are similar in length, and all numbers are computed from the real L10 data.
- Evidence assets: rendered deterministically by a new `R/render_pollslive_assets.R` from an unchanged copy of `L10/data/druhy_galapagy.csv` (SHA-256 `a60499f4…98fb2`, from `faraway` 1.0.9 under GPL, attribution kept in `data/README.md`) and from `ggplot2::msleep` (as in L10). Hashes are pinned in `R/verify_pollslive_assets.R`, following L10. Explanations contain no hardcoded numbers beyond the stems approved here.
- Values verified on 2026-10-22 from those sources in a fresh R session: exponent of Mocninný vztah 0,3886 (95% CI 0,30–0,47); 10^0,3886 = 2,45; 100^0,3886 = 5,99; 2 × 2,45 = 4,89; 10 × 2,45 = 24,5; 100 × 0,3886 = 38,9. Mammals: 83 species; box-plot outliers 11 in kg, 11 as z-scores, 11 in grams, 0 after the logarithm.
- Adapter: L11 has only the template files (`config.template.json`, `quiz.template.json`, `validate.mjs`). `_L-template` `config.template.json` still pins the client to `main`, which `pollslive.md` forbids, so after approval the adapter is taken from merged L10 (client `_pollslive` pinned at `17a62da`, correct-position guard), as L10 did from L09. The lesson-reader GitHub App access for L11 is still open (Stage 0 setup item 6).

### Exact questions

#### 1. Multiples on log axes

- ID: `stokrat-vetsi-ostrov`
- Revision 2 (Ondřej Mottl, 2026-10-23, approved): in revision 1 the stem gave 2,45, so the question could be answered without the evidence table and the table supported only distractor A. The stem no longer gives the multiple, so students must read the slope 0,389 from the table; they still only choose a calculation.
- Text: `Kterým výpočtem zjistíte podle modelu Mocninný vztah, kolikrát víc druhů má ostrov stokrát větší?`
- Options:
  1. A `sklon-krat-sto`: `0,389 × 100 (sklon vynásobený stem)` (reads the slope as if the scale were not logarithmic)
  2. B `sklon-krat-log-sto`: `0,389 × log(100) (sklon vynásobený logaritmem stovky)` (stays on the log scale and does not back-transform)
  3. C `sto-na-sklon`: `100 na 0,389 (sto umocněné na sklon)` **Correct**
  4. D `intercept-plus-sklon-krat-sto`: `2,904 + 0,389 × 100 (intercept plus sklon krát sto)` (plugs the raw area into the model as if it were a straight line)
- Explanation: `Na logaritmických osách je sklon exponent: násobek plochy umocníme na sklon. 100 na 0,389 je asi 6,0, totéž jako 10 na 0,389 dvakrát za sebou (2,45 × 2,45). Součin 0,389 × log(100) je jen změna na logaritmické ose, kterou je ještě potřeba převést zpět.`
- Revision 1 text, superseded: stem `Desetkrát větší ostrov má podle modelu Mocninný vztah asi 2,45krát víc druhů. Kterým výpočtem zjistíte, kolikrát víc druhů má ostrov stokrát větší?` with options `0,389 × 100`, `2,45 × 10`, `2,45 × 2,45` (correct), `2,45 + 2,45`.
- Evidence: the L10 coefficient table of Mocninný vztah (`log(pocet_druhu) ~ log(plocha_km2)`, estimate and 95% interval), as on the L10 slide „Kolikrát víc druhů má dvakrát větší ostrov?“, without the worked 2^0,389 result.
- Alt: `Tabulka koeficientů modelu Mocninný vztah: intercept a sklon logaritmu plochy 0,389 s 95% intervalem spolehlivosti od 0,30 do 0,47.`
- Distractor logic: A reads the exponent as a slope on the raw scale; B multiplies the species multiple by the area factor; D adds the two tenfold steps instead of multiplying them. All four options share one parallel form of similar length, so the correct one is neither the longest nor the only explained one. The question still tests the U2 step (how multiples combine on log axes) without a calculator.

#### 2. Scale versus shape on a new variable

- ID: `savci-z-skore`
- Text: `Krabicový graf hmotností v kilogramech označil 11 z 83 druhů savců jako možná odlehlé. Kolik druhů označí krabicový graf stejných hmotností převedených na z-skóre?`
- Options:
  1. A `zadny-jako-log`: `Žádný: z-skóre zkrátí dlouhý chvost podobně jako logaritmus.`
  2. B `stejne-jedenact`: `Stejně 11: z-skóre mění jen polohu a měřítko, ne tvar.` **Correct**
  3. C `mene-mensi-rozptyl`: `Méně než 11: z-skóre zmenší rozptyl hmotností na jedničku.`
  4. D `nelze-bez-jednotek`: `Nelze určit: z-skóre už nemá žádné jednotky hmotnosti.`
- Explanation: `Z-skóre od každé hmotnosti odečte průměr a vydělí ji směrodatnou odchylkou. Posune a zmenší osu, ale tvar rozdělení zůstane, a s ním i dlouhý chvost a stejní odlehlí savci. Tvar mění až transformace jako logaritmus.`
- Evidence (revision 3, approved 2026-10-23; revision 2 showed a histogram, which did not match the box plot in the stem): the L10 skripta box plot of mammal body mass in kilograms (`ggplot2::msleep$bodywt`, 83 species), a single vertical box with 11 points flagged as possible outliers by `grDevices::boxplot.stats()`; asset `l10-hmotnost-savcu-kg-krabicovy-graf.png`. The logarithmic box plot is left out so that it does not suggest option A.
- Alt (revision 3, 2026-10-23): `Krabicový graf tělesné hmotnosti 83 druhů savců v kilogramech. Krabice je stlačená u nuly a nad ní leží mnoho bodů označených jako možná odlehlá pozorování.`
- Distractor logic: A treats every transformation as shape-changing ("transformation is cosmetic" reversed); B confuses a smaller SD with fewer outliers; C thinks a unitless scale cannot be compared.
- Note: the stem gives 11 and 83 as evidence; both will be checked against the asset source when the quiz file is written.

#### 3. What residual plots cannot show

- ID: `co-residua-neukazou`
- Text (revision 3, approved 2026-10-23): `Grafy residuí modelu Mocninný vztah neukazují žádný zřetelný problém. Co z nich přesto poznat nemůžeme?`
- Options:
  1. A `nezavislost-ostrovu`: `Zda jsou ostrovy jednoho souostroví navzájem nezávislá pozorování.` **Correct**
  2. B `tvar-vztahu`: `Zda je vztah na logaritmických osách přibližně přímý, nebo zakřivený.`
  3. C `soumernost-residui`: `Zda mají residua přibližně souměrné rozdělení bez dlouhého chvostu.`
  4. D `stejny-rozptyl`: `Zda je rozptyl residuí podobný u malých i u velkých ostrovů.`
- Explanation: `Graf residuí ukáže oblouk, vějíř i dlouhý chvost. Neukáže ale, zda si některé ostrovy nejsou podobné jen proto, že jsou sousedé a vyměňují si semena a živočichy. Nezávislost posuzujeme podle toho, jak data vznikla.`
- Evidence: the L10 three-panel diagnostics of Mocninný vztah (residuals versus fitted values, residual histogram, residual Q–Q plot), as on the L10 slide „Pomohl logaritmus také residuím?“.
- Alt: `Tři diagnostické grafy modelu Mocninný vztah. Residua tvoří přibližně stejně široký vodorovný pás kolem nuly, histogram je přibližně souměrný a body Q–Q grafu leží blízko přímky.`
- Distractor logic: B, C and D are properties that these exact plots do show; choosing them reveals the misconception that a clean residual plot certifies the whole model, or that diagnostics cannot read shape.
- Overlap check: the question foreshadows slide 19 (residuals by tank) without revealing it; it uses only L03 and L10 content.

### Correct-answer balance

- Proposed key: **Q1 C, Q2 B, Q3 A** (three distinct positions; the key C–B–A is not used in L01–L10).
- Course four-option retrieval totals before L11 (L02–L10, 27 questions, read from each lesson's `pollslive/quiz.json` on 2026-10-22): A 7, B 6, C 7, D 7. Per slot: Q1 A 2, B 2, C 2, D 3; Q2 A 3, B 2, C 2, D 2; Q3 A 2, B 2, C 3, D 2.
- After L11: A 8, B 7, C 8, D 7 (25 % ± 1). Per slot: Q1 C 3, Q2 B 3, Q3 A 3; every slot differs by at most one. To stay within one per slot, L11 had to avoid D for Q1, A for Q2 and C for Q3, and it needed one B overall; the only other balanced key is A–D–B.
- No locked or image-constrained positions: the evidence images carry no option letters.

### Retrieval-block knowledge state

| Step | May assume before | Retrieved here | Must not assume yet | Evidence |
|---|---|---|---|---|
| Q1 | Power-law model on log axes, exponent 0,389, the doubling and tenfold multiples (L10). | Multiples combine by multiplication on log axes. | Anything about hierarchy. | Coefficient table. |
| Q2 | z-score, box-plot outliers, scale versus shape, the L10 mammal slide (L01, L10). | z-scores keep the shape and the outliers; only shape-changing transformations shorten a tail. | — | Kilogram histogram. |
| Q3 | Residual plots and Q–Q plots (L03, L10); L03: residual plots cannot detect groups; L10 closing question. | Independence is judged from how the data arose, not from residual plots. | Units of replication, pseudoreplication (slides 14–23). | Three diagnostic panels. |
| Bridge | L10 closing question. | "Are islands independent?" stays open. | The answer. | Spoken bridge to slide 8. |

## Active-learning cadence

| Minute (approx.) | Slide | Activity | Evidence of learning |
|---|---|---|---|
| 2 | 2 | Personal prediction, show of hands | Checked on slide 12 |
| 4–11 | 3–6 | PollsLive retrieval | Read L10 evidence |
| 14 | 10 | Noticing: froglet or tank? | Treatment level seen in the design |
| 16 | 11 | Quick question on the table | Data-inspection habit |
| 18 | 12 | Pair: describe the difference | Effect before uncertainty |
| 21 | 13 | Think–pair–share on the tank plot | Grouping noticed before naming |
| 23 | 13a | Own study, step 1 | Own question and measurement |
| 25 | 16 | Vote with partner convince | Unit of replication |
| 30 | 19 | Pair: residuals look fine? | Dependence within tanks |
| 34 | 21 | Vote: wider interval | Unit linked to uncertainty |
| 38 | 24 | Blank-heading MCQ, partner convince | More rows ≠ more units |
| 43 | 27 | Own study, step 2, and dragonfly designs | Units in one's own and a planned study |
| 47 | 30 | Vote: tank as a predictor | Limit of the fixed factor experienced |
| 51 | 33 | Vote: day of metamorphosis | Between versus within groups |
| 55 | 35a | Own study, step 3 | Within-unit variables, blocks |
| 58 | 37 | Quick question: tank like drying? | Groups as a sample |
| 63 | 42 | Vote: SE of the mixed model | Model counts tanks |
| 66 | 44 | Vote: tanks or froglets differ more? | Variance components in mm |
| 68 | 44a | Prediction: 100 froglets per tank | Ceiling of independent information |
| 70 | 44b | Pair prediction: where is the model's baseline? | Small versus large tank |
| 72 | 45 | Pair: which tanks moved? | Partial pooling seen |
| 74 | 46 | Pair: residual shapes | Diagnostics in known terms |
| 76 | 47 | Prediction: largest variance part | Decomposition |
| 79 | 49a | Own study, step 4 | Own model formula |
| 83 | 52 | Small groups: six scenarios | Fixed versus random transfer |
| 85 | 53 | Quick question: Hubbard Brook | Design limit |
| 87 | 53a | Own study, step 5 | Own fixed and random factors |
| 90 | 55 | Silent write, then pair | Conditional conclusion |
| 96 | 59 | Closing question in pairs | Hierarchy independent of response type |

Minutes are cumulative estimates for revision 2 without cuts. The 38–38b build adds a prompt on 38, so the longest stretch without an interaction stays about 5 minutes. The revision-2 estimate is about 96–100 minutes: the layer build, the effective-sample slide and the three-tank slide add about 5 minutes on top of revision 1. *Risks and fixes* lists the cuts that bring it back to 90.

## Visual vocabulary (planned)

- **Anchor graph:** the tank strip plot (slide 13: froglets per tank, ordered by tank mean, mean ticks) returns as residuals by tank on slide 19 in the same tank order and the same canvas. Slide 45 reuses the tank axis ordered by froglet count, because tank size is the point there; the heading and axis label say so.
- **Treatment colours (decided by Ondřej Mottl, 2026-10-22, option C):** non-dried tanks steel blue `#2E6CA4`, dried tanks terracotta `#C2613A` from the `_brand` accessible group palette, applied to the skripta (`barvy_vyschnuti`) as well, so both artifacts show the same figures. They are a documented categorical override (`_brand/brand_guidelines.qmd`, "Categorical group colour"); they overlap neither the model purple nor the focus orange. They appear on slides 10, 12, 13, 32, 34, 38 and 45 and nowhere else.
- **Semantic colour:** individual froglets and residuals grey; model lines, estimates and intervals purple; the current focus (tank 45, the `NA`, the shifted tanks, the between-tank variance part) orange; reference lines (zero line, Q–Q line, treatment-mean lines) graphite dashed. Text highlights follow the same mapping (`.text-hgl-graphite`, `.text-hgl-indigo_velvet`, `.text-hgl-orange`).
- **Count cue:** „485 žabek“ (rows) in graphite and „16 nádrží“ (independent answers) in orange, wherever the two numbers meet (slides 16, 17, 22, 23, 26, 27, 43, 49), so that the unit of replication always carries the focus colour.
- **Approach identity:** the four approaches keep stable names and order: „každá žabka zvlášť“, „průměry nádrží“, „nádrž jako pevný faktor“, „náhodný intercept“ (slides 18, 20, 30, 41, 49).
- **Variance parts:** drying purple, between tanks orange, between froglets of one tank grey, on slides 44, 47 and 48.
- **Code-and-output pairs:** code left, output excerpt right (slides 11, 18, 20, 30–31, 41, 43–44); excerpts are captured from the real model objects, never typed.
- **Design-thread cue:** the five „Vaše vlastní studie“ slides and the checklist share one silhouette: an olive kicker „Vaše vlastní studie · krok N z 5“, the own-study prompt first, the dragonfly reference as a fragment below, and G6 small at the top right (G5 on step 1, where the dragonfly example is introduced). Olive is reserved for this thread and for partner prompts, as in `active-learning.md`.
- **Interaction cue:** prompts use `.panel-question` or a bold minimal question; votes use equal option cards, and the correct option is marked only with `.rn-circle-orange` after commitment. Slide 24 is the blank-heading MCQ.
- **Generated illustrations:** the title image and G1–G5 share one cast and style (below), carry Czech alt text and the caption „Ilustrace vytvořená pomocí AI.“, and carry no statistical evidence.

## Generated illustration plan

### Shared visual language

- Style and cast as in `Learning_materials/images/GENERATED_IMAGES.md` (version 2): warm storybook natural-history watercolour/gouache, gentle academic humour, natural anatomy; a plains leopard frog field ecologist with a small notebook and ruler and a blue-green dragonfly assistant; natural colours for organisms and habitat, course indigo, parchment, graphite and small orange accents only on equipment.
- Global constraints: no text, letters, numbers, axes, charts, logos or watermarks; no image shows or implies which froglets are larger or how many tanks there are.
- Storage and provenance: `Presentation/Materials/<name>.png` and `Presentation/Materials/GENERATED_IMAGES.md` (slide, teaching role, exact prompt, Czech alt text, status, tool, date, file name, SHA-256). Every planned slide gets an `include_optional_figure()` slot that shows nothing, and no caption, until the file exists.

### In-deck series

| ID | File | Slide | Teaching role | Source |
|---|---|---|---|---|
| G1 | `zabky_vysychajici_tun.png` | 2 | Makes the biological question concrete: a pool that dried out and refilled, froglets leaving the water. | Reuse of skripta S1 (v2), copied with its provenance. |
| G2 | `zabky_pokusne_nadrze.png` | 9 | Shows a tank mesocosm as a physical object before the schematic. | Reuse of skripta S2 (v2). |
| G3 | `zabky_jedna_nadrz_mnoho_zabek.png` | 25 | Metaphor after the MCQ: measuring ever more froglets from one tank refines that tank, while the question needs more tanks. | **New.** |
| G4 | `zabky_tune_v_krajine.png` | 37 | Metaphor for a random factor: a few tanks stand for many possible pools. | Reuse of skripta S3 (v2). |
| G5 | `vazky_tune_les_pole.png` | 13a | Introduces the dragonfly reference example of the design thread: woodland and field pools with larvae. | Reuse of skripta S4 (v2). |
| G6 | `zabky_planovani_studie.png` | 27, 35a, 49a, 53a, 57 | Recurring icon of the design thread: the cast planning a study before going into the field, so that students recognise "your own study" at a glance. | **New** (revision 1). |

Reusing S1–S4 keeps the cast identical between the skripta and the deck and avoids four new generations. Each reused file is copied unchanged into `Presentation/Materials/` and recorded with its original prompt, tool, date and SHA-256 from the skripta record.

#### G3 — `zabky_jedna_nadrz_mnoho_zabek.png` (new)

- Teaching role: an image students can recall when they are tempted to measure more individuals instead of adding units. Placed on slide 25, after the MCQ on slide 24 has been answered, so it reveals nothing.
- Prompt core: warm storybook natural-history watercolour/gouache, landscape 4:3, transparent RGBA background with an irregular painterly vignette. On a field-station meadow, the plains leopard frog field ecologist sits beside one round grey cattle tank and patiently measures a long queue of froglets climbing out of that single tank with its ruler, its notebook pages filling up. Behind it, a row of other identical tanks stretches into the distance, unvisited; the blue-green dragonfly assistant hovers over them and gestures towards them. Gentle academic humour. All froglets the same size; the number of tanks in the row cannot be counted. No text, letters, numbers, labels, arrows, charts, logos or watermarks.
- Alt: `Žába ekoložka trpělivě měří dlouhou řadu žabek, které lezou z jediné nádrže, zatímco vážka nad ní ukazuje na řadu dalších nádrží, ke kterým se zatím nikdo nedostal.`
- Acceptance: one tank clearly busy, many other tanks clearly untouched; no size differences between froglets; no text.

#### G6 — `zabky_planovani_studie.png` (new, revision 1)

- Teaching role: a recurring, recognisable cue for the design thread; it shows planning, not results, so it can sit on every thread slide.
- Prompt core: warm storybook natural-history watercolour/gouache, square 1:1, transparent RGBA background with an irregular painterly vignette, readable at about 220 px. The plains leopard frog field ecologist sits at a small folding field table at the edge of a meadow with pools in the background, sketching in its notebook beside an unfolded blank map with a few pool outlines and small pebbles placed on some of them as markers; the blue-green dragonfly assistant hovers over the map, pointing at one pool with a leg. A dip net and a ruler lean against the table, still unused. Gentle academic humour. No text, letters, numbers, labels, arrows, charts, logos or watermarks; the map carries only outlines.
- Alt: `Žába ekoložka u polního stolku plánuje studii nad prázdnou mapou s obrysy tůní, na které rozmisťuje oblázky; vážka ukazuje na jednu tůň a síťka zatím stojí opřená o stůl.`
- Acceptance: legible as "planning" at small size; the map has no writing; consistent with the cast of S1–S4.

### T — title image `zabky_titulni.png` (slide 1)

- Format: portrait 3:4 (for example 1086 × 1448 px), PNG RGBA with genuine transparency and an irregular painterly vignette that fills almost the whole canvas, per `presentation.md`. L10 `ostrovy_titulni.png` is supplied only as a composition, painterly-style and transparency reference.
- Reference assets: G1 (drying pool), G2 (tanks) and G4 (pools in the landscape) for the cast, the tanks and the setting; the tank strip plot of slide 13 only as a loose motif of grouped columns (no axes, no numbers).
- Prompt core: the frog ecologist and the dragonfly in the lower foreground at the rim of a cattle tank, froglets climbing out over the rim; behind and above them, a pool with a band of cracked dried mud that is refilling, and further up a landscape dotted with pools and a few tanks. No size differences between froglets; no text.
- Teaching role: introduce the drying pool, the tanks and the cast without implying the result. Generated after G3, per `presentation.md`; provenance in `GENERATED_IMAGES.md`. A missing title image blocks public release; a missing G3 does not.

### Generation route and boundary

This Claude Code session has no image-generation tool. During drafting, the full prompts go into `Presentation/Materials/GENERATED_IMAGES.md` and every slot into the deck; S1–S4 are copied from the skripta folder. G3 and T are then generated with an available image tool (L08–L11 used OpenAI built-in image generation) with targeted edits until each acceptance check passes. The human author may reject any image independently of the story-map approval.

## Story-map audits before human approval

- **Heading strip:** the title question leads to a prediction about froglet size and L10 retrieval, then outcomes. Part A: the experiment with its tanks, which tanks dried and how many froglets came out, one froglet per row, the sizes of froglets from both kinds of tank, the same froglets split by tank. Part B: how many independent answers; froglets in tanks; at which level drying was decided; froglet as the unit of observation and tank as the unit of replication; a model per froglet; do its residuals look fine; a model per tank; which interval is wider; same difference, three times the uncertainty; why 16 tanks are not 485 froglets; the MCQ; more froglets refine a tank, more tanks refine the answer; why crabs and knotweed were averaged; dragonfly larvae; what we know about the froglets. Part C: the tank as a predictor; what the model prints; only `NA`; drying and tank carry the same information; day of metamorphosis; later froglets larger within tanks; why only within tanks. Part D: own baseline per tank; tank 27; tanks scattered around their treatment mean; what one froglet's length consists of (twice); the model in R; closer to which SE; how large and how precise; tanks or froglets; where the baselines lie; residuals and baselines; how much variability drying and tanks capture; marginal and conditional R²; four ways. Part E: fixed or random; levels of interest; six situations; one treated watershed. Close: conclusion; write it; the answer; seven questions; what to take away; survival instead of length. The strip reads as a content narrative.
- **Banned sequencing words:** no heading or planned prompt uses nejdřív, potom, teď, dnes, znovu, nakonec or teprve. The body of slide 2 describes the biological event of refilling; it will be phrased without „znovu“ where possible („po deštích se naplní“).
- **Data story first:** every concept block opens with a data moment, a vote or a question before its term. „Hierarchická data“ is named on 15 after the tank plot on 13. „Jednotka nezávislé replikace“ is named on 17 after the vote on 16. „Pseudoreplikace“ is named on 23 after the comparison on 22. „Pevný faktor“ is named on 32 after the `NA` on 31. „Blok“ is named on 35 after the within-tank lines on 34. „Náhodný faktor“ is named on 38a after the question on 37 and the first layer on 38. „Náhodný intercept“ and „smíšený model“ are named on 40 after the decomposition on 39. „Marginální a podmíněné R²“ are named on 48 after the stacked bar on 47. The headings that contain a term (17, 48) state a conclusion about something already seen.
- **Conclusion headings after votes:** the headings of 22, 31 and 34 state results, but each follows a separate vote slide (21, 30, 33) on which students commit first. The skripta neutralised the equivalent headings only because there the answer sat directly below the prompt.
- **First use:** jednotka pozorování (L02, L05) precedes jednotka nezávislé replikace (17). SE, CI, df and p are read on 18 and 20 before pseudoreplication (23). The L05 type I error is recalled in words only (23). `factor()` and reference groups (L06) precede the fixed-factor model (30). The normal reference shape (L10) precedes the random-effect distribution (38, 40). The SEs compared on 42 come from 18 and 20. R² and its comparability rule (L03, L09) precede 47–48.
- **No leakage:** the spine card on 28 poses the open question without naming any model. The PollsLive questions use only L03 and L10 content; Q3's answer names independence of islands, which L10's closing slide already asked.
- **Opening order:** title → hook (2) → retrieval (3–6) → outcomes (7) → first data moment (9–12), as `AGENTS.md` requires.
- **Spine:** the title question returns at 12 (first half), 28 (mid-lecture accounting) and 56 (conditional answer).
- **Inline values:** every number in slide copy, headings, cards and annotations will be computed from the froglet, crab, design-input and model objects; the speaker-note numbers above are only for planning.
- **Illustrations:** G1 and G2 ground the setting; G3 and G4 are metaphors attached to ideas already earned (slides 24 and 37–38); G5 grounds a transfer task. None appears on a vote or MCQ slide, and none carries a result.
- **Alignment with the skripta:** every slide maps to a skripta block; the only deck-only element is the vote content of slides 16, 21, 30, 33, 42 and 47, which turns skripta prompts into options.

## Risks and fixes

- **Pacing risk (revision 2):** 66 slides with about 29 interactions, estimated at 96–100 minutes. Part D now has 17 slides. **Proposed cuts for approval (about 8–10 minutes in total):**
  1. 53 (Hubbard Brook) shortened to one sentence in the step-5 reference of 53a (−1 slide);
  2. 26 (crabs) folded into 17 as a fragment with the two SEs (−1 slide);
  3. 20 merged into 18 as a fragment, so that both `lm()` outputs share one code-and-output slide (−1 slide);
  4. 49 dropped; the four-approaches table stays in the skripta, and 56 repeats its message in one line (−1 slide);
  5. 47 and 48 merged: the stacked bar with the two R² values as fragments below it (−1 slide).

  With all five cuts the deck has 61 slides and about 90 minutes. The thread steps stay short: 1 minute individually, then the reference as a fragment.
- **Content risk:** the output excerpts of `glmmTMB` contain more than students need. Fix: show only the rows read on each slide, captured from the model object, and point to the full output in the skripta.
- **Content risk:** two shares of variability between tanks (27 % on slide 44, 17 % on slide 47). Fix: the stacked bar shows parts of the total, the speaker note explains the different denominator, and slide 44 phrases its share as "of the variability left after drying".
- **Visual rhythm risk:** Part B has four code-and-output or table slides in a row (18–22). Fix: the vote card on 21 and the residual contrast on 19 break the run; audit the 3-in-5 component threshold after drafting.
- **Dependency:** the PollsLive adapter comes from merged L10; lesson-reader App access for L11 must be verified; synchronized rendering needs the quiz inputs committed and pushed (separate authorization). The `renv::snapshot()` for `glmmTMB`, `glossary`, `showtext` and `sysfonts` noted in the Stage 2 record is still open.

## Open choices for the human reviewer

1. **R² in the deck (47–48).** Recommended: keep the compact version (stacked bar, then the two R² in words and numbers), because the author added these sections in Stage 3. Alternative: leave R² to the skripta and end Part D with the synthesis table.
2. **Illustrations.** Decided in revision 1: reuse S1–S4 (G1, G2, G4, G5) and add new images where useful (G3, G6 and the title image).
3. **Design thread.** Decided in revision 1: the five „Vaše vlastní studie“ steps close Parts A–E, followed by the checklist.
4. **Treatment colours.** Decided by Ondřej Mottl on 2026-10-22: **C** (`_brand` steel blue and terracotta), also in the skripta. Options shown in the side-by-side figure: A skripta blue `#3A7DB8` / brown `#B5651D`; B `_brand` teal `#4E9A8A` / terracotta `#C2613A`; C `_brand` steel blue `#2E6CA4` / terracotta `#C2613A`. In the deuteranopia simulation, A and C stay clearly distinguishable (blue versus olive), while B's teal turns grey and loses contrast against the grey data points. Recommendation: A, or C if the brand palette is preferred (C needs the skripta figures changed too). B is not recommended.
5. **PollsLive key.** Recommended: C–B–A, as listed (balanced to 25 % ± 1). Alternative: A–D–B (also balanced).
6. **Pacing.** Decided by Ondřej Mottl on 2026-10-22: no cuts; the five candidates are marked as optional in their speaker notes.

## Skripta additions required by revision 2

The deck must not get ahead of the skripta, so each accepted visual gets a matching skripta change on this branch after the story map is approved (as with the treatment colours). No skripta text has been drafted yet.

| Deck slide | Skripta section | Planned change |
|---|---|---|
| 34 | „Souvisí den metamorfózy s délkou žabky?“ | Add the tank means (large open circles) to the existing two-panel figure and one sentence in „Proč se vztah ukázal až uvnitř nádrží“ pointing to them. |
| 38–38b | „Nádrže jako výběr z mnoha možných tůní“ | Replace the dot plot of tank means with a three-panel version of the layer build (treatment means → plus tank shifts → plus froglets), with a short paragraph before the text-only equation of the next section. |
| 44a | after „Jak moc se liší nádrže a jak moc žabky v jedné nádrži“ | New section „Kolik nezávislé informace je v 16 nádržích?“: the curve, the 55 versus 485 reading and the link to the SE ratio. A collapsed „Doplňující“ box computes it in words, then numbers, then symbols (the four-stage progression), using „podíl variability mezi nádržemi“ without naming the ICC (Stage 2 decision 3). |
| 44b | „Kde leží odhadnuté výchozí úrovně nádrží?“ | Add the three-tank figure before the existing overview, with one interpretation paragraph. |
| 45 | same section | Replace the segments in the existing figure with orange arrows; the tank order by froglet count stays. |

These changes need a glossary-coverage check of the new prose and a re-render of the skripta.

Status (2026-10-22, after story-map approval): all five additions made in `Learning_materials/skripta.qmd`.

- New hidden chunks: `nakreslit-vrstvy-delky`, `spocitat-efektivni-pocet-zabek`, `nakreslit-efektivni-pocet-zabek`, `spocitat-vychozi-urovne` and `nakreslit-tri-nadrze`. The existing chunks `nakreslit-den-a-nadrze` and `nakreslit-vychozi-urovne` were extended.
- All values are computed inline.
- The effective-sample box follows the four-stage equation progression.
- The middle tank of the three-tank figure is the 19-froglet tank, the largest of the small-tank cluster.
- Two errors found in the rendered figures were corrected:
  - the arrows of the layer build leaked into panel 1 (`tidyr::crossing()` → `tidyr::expand_grid()`);
  - the prose wrongly said the smallest tank's baseline lies close to the treatment mean.
- `R/render_skripta.R` exit 0. The changed figures were checked in the rendered HTML.
- Glossary links moved to the first occurrence in each section.
- Still to do: the independent glossary-coverage pass on the new prose (together with the presentation review); the PDF pages were not rasterised.

## Stage 4 drafting notes (2026-10-22)

### Deck

`Presentation/presentation.qmd` was drafted from the approved story map (revision 2), replacing the template gallery: 66 visible slides with 6 H1 dividers. DeckTape's slide count of the static variant was 66.

Deviations within the map:

- Slide 22 heading reads „Stejný rozdíl, mnohem větší nejistota“. The SE ratio is given in the takeaway strip instead, because an inline value in a heading needs its object before the slide starts.
- Slide 40 is folded into 39 as a second fragment, as planned in revision 1.
- The hidden data-loading chunk sits under the H1 divider „Žabky z pokusných nádrží“, because the next heading („Pokus se `r pocet_nadrzi` nádržemi“) uses an inline value. This is the same exception as in the skripta.
- The worked froglet of slide 39 is the first froglet of the smallest tank (tank 45, as in the skripta), selected in code rather than typed.
- Speaker notes mark the five cut candidates as optional (20, 26, 46, 47–48, 49, 53), as the author decided.

Infrastructure:

- Helpers copied from L10: `R/Functions/include_optional_figure.R` and `R/Functions/ai_disclosure.R`; their header lines now name L11.
- Reused illustrations copied byte-identically to `Presentation/Materials/`: G1, G2, G4 and G5.
- `Presentation/Materials/GENERATED_IMAGES.md` records T and G1–G6 with prompts, alt texts and provenance.
- Every illustration slot uses `include_optional_figure()`, so G3, G6 and the title image show nothing until generated.

### PollsLive adapter

Built by a separate agent (Sonnet) from merged L10, with the client pinned to `17a62daf970278f2cf5ce134d1b68ec01819be15`:

- `pollslive/config.json` and `pollslive/quiz.json`: the approved questions verbatim, key C–B–A, lecture date 2026-12-14.
- `R/render_pollslive_assets.R` and `R/verify_pollslive_assets.R`.
- Three evidence PNGs in `pollslive/assets/`.
- `data/druhy_galapagy.csv`: a byte-identical copy of the L10 table (SHA-256 `a60499f4…98fb2`), documented in `data/README.md`.
- `.github/workflows/pollslive.yml` now matches L10.

Asset SHA-256:

- `l10-koeficienty-mocninneho-vztahu.png`: `eca43a7a…8192758`
- `l10-hmotnost-savcu-kg.png`: `770fc71d…cc9132f1`
- `l10-diagnostika-mocninneho-vztahu.png`: `e46f3717…c77b870c`

Validation:

- `node pollslive/validate.mjs` passes, and it rejects three identical correct positions.
- `R/verify_pollslive_assets.R` passes and detects a changed asset.
- The quiz text is byte-identical to the approved strings.
- The pre-checks reproduce 83 mammals, 11 outliers in kg and as z-scores, and the exponent 0,389 (95% CI 0,30–0,47).

The asset script uses L10's own quiz theme, not `R/set_r_theme.R`, so it needs no web fonts.

Not done, each needing separate authorization: lesson-reader GitHub App access for L11 (Stage 0 item 6); committing and pushing the quiz inputs; the synchronized render; the `_pollslive` activation PR.

### Environment and render

- `renv::install(c("sysfonts", "showtext"))` installed three packages (`showtextdb` as a dependency) into the L11 project library. `R/set_r_theme.R` needs them, and the Stage 2 record had already listed them as missing.
- `renv.lock` is unchanged; the `renv::snapshot()` for `glmmTMB`, `glossary`, `showtext` and `sysfonts` is still pending.
- The PollsLive client cache was copied from L10 (`pollslive/.client-cache/`, git-ignored), as L10 did from L09.
- **Blocker:** the canonical offline render (`R/render_presentation.R`) builds both HTML variants, but DeckTape times out on slide 1. It fails the same way on a minimal two-slide deck without the theme, on L10's previously exported deck, with the bundled browser, with system Chrome or Edge, and outside the command sandbox. DeckTape cannot drive headless Chrome on this machine at present. This is an environment problem, not a deck problem.
- Because the wrapper publishes HTML and PDF together, `Presentation/presentation.html`, `presentation.pdf` and `docs/index.html` were not regenerated.
- A temporary script (`Temp/debug_decktape/render_live_only.R`, git-ignored) rendered the live HTML variant into `Temp/` with exit 0. Its figures were extracted and inspected; one fix followed (shorter diagnostic panel titles).
- No full-slide screenshots or fragment states could be produced.

## Independent reviews round 1 (2026-10-22)

- **Lesson-vision review** (`.ai/agents/vision-corrector.md`): a separate read-only subagent, model Sonnet (capable general model, complete-deck review). It read the full source, the record, the skripta, the quiz, the image record and the extracted figures. Verdict: the deck matches the approved story map; the cadence, spine and opening order are correct; it is not review-ready until the findings below are fixed. Gap: full-canvas and fragment states could not be inspected (DeckTape).
- **Glossary-coverage review** of the new skripta prose (`.ai/agents/glossary-coverage-reviewer.md`): a separate read-only subagent, model Haiku (economical, bounded check). Five missing first-occurrence wrappers were added: `prumer` twice, `linearni-model`, `pozorovani`, `smerodatna-odchylka`. Borderline verb forms („odhaduje“) and generic „rozdělení“ were left unwrapped.

Resolved findings:

- **HIGH, object locality:** `data_vrstvy_zabky` moved to the third layer slide; `r2_podminene` moved to the R² slide. The dragonfly design inputs and the divider data chunk stay as documented exceptions: they are used on their slide through derived values or a heading.
- **MEDIUM, single-froglet slide:**
  - the worked froglet is now from a dried tank (the middle tank of the three-tank slide), so the drying term is visible;
  - the source model is named on the slide;
  - the residual uses a typographic minus;
  - the symbols moved to a second slide with the same heading, as revision 1 allowed. The deck now has **67 slides**.
- **MEDIUM, sequencing words:**
  - „teď“ removed from the closing question;
  - „znovu napuštěna / znovu se naplnily“ replaced by „doplněna vodou“ in the deck (bullet, schematic label, alt text, conclusion). The skripta wording is unchanged.
- **MEDIUM, G4 revealed the answer:** the illustration now appears with the answer fragment, not before it.
- **MEDIUM, recurring cues:** see the list below.
- **MEDIUM, component run in Part B:** the crab slide is now plain text with fragments.
- **LOW:**
  - the 50 tadpoles are now a named input on the first slide that uses them;
  - the alt-text counts are computed;
  - the curve range is tied to the 100-froglet scenario;
  - „mírně šikmá“ became „pravostranně šikmá“;
  - visible code names all arguments (`is.na(x = …)`, `coef(object = …)`);
  - the hidden helper functions are renamed `spocitat_efektivni_pocet()` and `nakreslit_tri_nadrze()`;
  - the density mechanism (more tadpoles survived, so they competed more) is added to the limitations;
  - „Hlasujte rukou.“ removed;
  - MCQ and variance-card option lengths balanced;
  - the variance-slide SDs use 2 decimals;
  - speaker notes now explain G5 and G6.
- **Typographic minus:** negative values in slide text use a new `format_cz_minus()` helper in the setup chunk.

Recurring-cue changes in detail:

- **Three-tank slide** (deck and skripta): treatment mean graphite dashed, tank mean in the treatment colour, model purple. The legend became a caption whose model part appears with the model line.
- **„Kde leží…“** (deck and skripta): graphite dashed treatment lines; the deck adds a one-line key.
- **Effective-n curve:** direct labels „strop ≈ 60“ and „náš pokus“.
- **Highlights that clashed with treatment colours** (vyschnutí on slides 2 and 9, the within-tank slope, between/within on slide 35) became bold text.

Not changed, reported:

- Hidden chunks keep some one-line `<-` assignments with a function call. This is a LOW convention point, and L10 has the same pattern.
- Five slides may overflow once all their fragments are shown: the formula slide, „Jak velký je rozdíl…“, the six scenarios, „Sedm otázek…“ and step 2. They can only be judged on full-canvas renders.
- The generated PollsLive intro line „Společné odpovědi projdeme po hlasování“ comes from the shared adapter output, outside this lesson's source.

Validation after the fixes:

- `R/render_skripta.R`: exit 0.
- Live deck variant (`Temp/debug_decktape/render_live_only.R`): exit 0, 67 sections. All changed figures were re-extracted and inspected (three-tank slide, effective-n curve, „Kde leží…“, diagnostics titles, schematic label).
- The PDF and the full-canvas review are still blocked by DeckTape.

## Author review batch 1 (Ondřej Mottl, 2026-10-22)

Request: „The slides are very text heavy. Can we lighten it up with some images? Illustration?“

The author reviewed the deck as JPEG pages: four slides per image, all fragments revealed. The pages came from Chrome's own headless screenshot mode, which works on this machine although DeckTape does not. These screenshots also gave the first full-canvas pass of all 67 slides.

Decisions:

- **Four new illustrations** approved:
  - G7 `zabky_jednotka_replikace.png` (unit of observation versus unit of replication);
  - G8 `zabky_sbor_jedne_nadrze.png` (froglet choir, pseudoreplication);
  - G9 `zabky_pevny_nahodny.png` (chosen flowers versus pebbles drawn from a bag);
  - G10 `povodi_vapnik.png` (one limed valley).
  Prompts and alt texts are in `Presentation/Materials/GENERATED_IMAGES.md`, with slots on the slides. G1 also returns on the conclusion slide.
- **PollsLive:** the three explanations were shortened to one sentence each; questions, options, answers and the key C–B–A are unchanged. `node pollslive/validate.mjs` passes. The new texts need the author's confirmation, because they change approved quiz text.

Changes:

- **Text moved to speaker notes** on 15 slides; each keeps one dominant element: the experiment, the schematic, the unit slide, pseudoreplication, the MCQ answer slide, crabs, the fixed-factor slide, the day prompt and its explanation, the fixed-effect output, the variance components, the R² caveat, the decision questions, Hubbard Brook, the conclusion and the summary.
- **Layout fixes:**
  - slide 11 shows code and output side by side;
  - the text-only equation on slide 43 now spans two aligned lines;
  - shorter captions and figures on slides 49 and 53;
  - a non-breaking space in „1 000“.
- **Two errors introduced by the scripted edits were found in the renders and corrected:** a leftover copy of the old slide 11 (duplicate chunk label), and the `$$` delimiters on slide 43.

Still open:

- The PollsLive slides 5–6 still overflow in the static fallback with all fragments shown. The long question stems in the headings are the cause, and shortening them would change approved questions.

Validation: live-variant render exit 0, 67 slides; full-canvas screenshots of all slides inspected.

Images in place (2026-10-22): the title image, G1–G10 and the reused skripta images are all in `Presentation/Materials/`, with provenance in `GENERATED_IMAGES.md` and the prompt JSON. The live variant renders with exit 0 and 67 slides. Full-canvas screenshots of every slide were checked again. Slide 60 had its warning box touching the slide number, so the image column was narrowed from 50 % to 44 %. No other layout problems were found besides the open PollsLive overflow. The self-contained live HTML is about 80 MB because of the large illustrations.

## Author review batch 2 (Ondřej Mottl, 2026-10-22)

- Slide 19 („Model, který počítá každou žabku zvlášť“): the author asked to link the R output to a figure. A hidden figure was added: every froglet as a point in its treatment colour, plus the fitted model as one purple segment joining the two group means, labelled with the intercept and the difference, the same values as in the `lm()` output.
- Slide 59 („Pevný, nebo náhodný? Šest situací z biologie“): the author asked that the slide always show the unit students should classify. Each card now shows the grouping variable from the start (druh, lokalita, blok, netopýr, pohlaví, jezero), and only the verdict appears on click. The reveal order follows the situation numbers 1–6 via `fragment-index`.
- Validation: live-variant render exit 0; both slides checked as full-canvas screenshots.
- PollsLive question slides: the author found the question headings too large. Instead of shortening the approved questions, the question style changed: `.reveal section.quiz-question > h2` at 1.15em (headings are 1.9em) in the canonical `_brand` generator `R/Functions/Theme_generation/generate_presentation_components.R`, and L11's `theme/` cache was regenerated with `R/generate_theme.R`. Slides 4–6 now fit with all fragments shown, so the open overflow item is resolved. The `_brand` change reaches every lesson with PollsLive on its next supported render.
- Canonical render (2026-10-23, after `_brand` PR #11 was merged): `Rscript R/render_presentation.R` in sync mode stopped before rendering, because the PollsLive client requires the quiz inputs to be pushed and the three `pollslive/assets/*.png` files are not yet on `origin/lesson/l11-presentation`. With `POLLSLIVE_RENDER_MODE=offline`, the same script exited 0: it wrote `Presentation/presentation.html` and `Presentation/presentation.pdf`, and DeckTape printed all 67 slides (DeckTape now works on this machine). The PDF uses the static quiz variant, which differs from the checked screenshots only in that the answers are not revealed on click. A sync-mode render is still needed after the branch is pushed.
- Sync render (2026-10-23): the PollsLive inputs including the revised Q1 were committed and pushed as `7ef3d07` (author's go-ahead). The first sync attempt failed because the lesson-reader App (`cuni-mb120p163-pollslive-reader`) had no access to L11; the author added L11 to its selected repositories, which closes Stage 0 setup item 6. The second `Rscript R/render_presentation.R` exited 0 in `sync` mode: it rendered the live and static variants, DeckTape printed 67 slides, and `presentation.html` and `presentation.pdf` were published with the new Q1.
- PollsLive explanations: with the extra space, the author asked for longer explanations. The three explanations approved with the quiz were restored word for word (see „Exact questions“ above), which replaces the one-sentence versions from batch 1; that pending confirmation is no longer needed. `node pollslive/validate.mjs` passes; slides 4–6 fit with all fragments shown.

## Revision 3 implementation and reviews (2026-10-23)

- **Dataset.** `R/prepare_frog_data.R` now writes tank labels `N2`…`N54`; only the label column changed (checked by comparing old and new tables). `data/README.md` describes the label and has the new SHA-256. The Stage 1 record keeps the historical hash.
- **Deck.** Implemented as approved, 70 slides. Two additions came from the independent review and go beyond the approved list:
  - a „Shrnutí lekce“ divider before „Co si odnést“, so the lesson does not end inside the parallel-study section;
  - „Krok 1–5“ in the headings of the parallel-study slides, with the factor slide (krok 4) before the model formula (krok 5), so the checklist tags have targets.
- **Deck code.** In both the visible and the hidden code, `nadrz` is a factor in numeric tank order, as in the skripta, and `factor(nadrz)` is gone from the formulas.
- **PollsLive.** Q2 evidence is now the L10 kilogram box plot (`l10-hmotnost-savcu-kg-krabicovy-graf.png`, exactly 11 flagged species, deterministic, hash pinned). The Q3 stem is reworded. `validate.mjs` passes. The quiz inputs are not yet pushed, so the sync render waits for the next push.
- **Skripta.** Tank labels, the independence callback, the single-froglet-tank narrative, and the residual-shape message (cause plus robustness). Rendered HTML and PDF, exit 0.
- **Independent reviews.** The model choices follow `behaviour.md`: Sonnet for the complete reviews, Haiku for the glossary check.
  - Skripta, vision-corrector (Sonnet). Fixed:
    - the „mírně šikmý … model je v pořádku“ wording for the all-froglet residuals;
    - a sentence explaining why the day of metamorphosis stays out of the drying model (mediator);
    - four older sequencing words.
  - Skripta, glossary coverage (Haiku). Four wrappers added or moved (`pozorovani`, `histogram`, `prumer`, `nejistota`).
  - Deck, vision-corrector (Sonnet), no content errors. Fixed:
    - the dangling „krok“ tags;
    - the step order;
    - the closing section;
    - the formula overflow on 41;
    - slide 11 code clipped;
    - tank means hidden on 48;
    - the colour cue in the slide 43 caption;
    - the matrix size on 32;
    - the SE wording on 47;
    - „téměř stejné“ on 51.
  - Deck review findings left open, all pre-existing or optional:
    - wide `summary()` outputs cut at the p-value column (18, 21, 31, 45);
    - small arrows on 49;
    - small PollsLive evidence images;
    - some top-heavy slides.
- **Validation.** Live-variant render exit 0, 70 slides; full-canvas screenshots of all slides inspected after the fixes.

## Author review batch 4 (Ondřej Mottl, 2026-10-23)

- Slide 15 („Žabky v nádržích, nádrže v pokusu“): the hierarchy diagram uses the treatment colours (treatment labels, branches and tanks); froglets stay graphite.
- New slide 33 „Kdy může nádrž zůstat v modelu jako pevný faktor?“, requested as an expansion of the overlap matrix and a segue to the day of metamorphosis. It shows the same grid for a hypothetical design: four tanks, each split by a partition into a fed and an unfed half. The treatment column is not the sum of the tank columns, so the model can estimate it beside tank as a fixed factor. A closing fragment bridges to the day of metamorphosis, which varies within every tank. The example is labelled as invented; „blok“ is still named on the slide after the day of metamorphosis.
- Krok 3–5: each answer moved under its question in the left column, and the slide is vertically centred, removing the empty middle.
- The deck now has 71 slides. Live-variant render exit 0; all slides re-shot and the changed ones inspected. The canonical render is still blocked by DeckTape timing out on any deck, including the minimal test deck, so `Presentation/presentation.html` and `presentation.pdf` remain the 09:00 versions.

## Illustration revision 2 and skripta visuals (Ondřej Mottl, 2026-10-23)

- **Deck illustrations.** The author found the first series too uniform and asked for the treatment colours in the pictures.
  - New prompts for T, G2, G3, G6, G7, G8 and G9 are recorded in `Presentation/Materials/GENERATED_IMAGES.md` („Illustration revision 2“).
  - An image-generation agent produced the candidates, and the author approved installing all seven. The first series is archived in `versions/revision-1-20261022/`.
  - The Czech alt texts on the slides were updated (11 occurrences).
- **Skripta visuals.** The author decided that the skripta carries only visuals with practical impact. After a review of all 26 skripta figures, with the author's approval of every recommendation:
  - The four AI illustrations were removed, with `Learning_materials/images/`. Their provenance moved to `Presentation/Materials/versions/skripta-origin/`, because the deck still uses G1, G4 and G5.
  - Two figures were added to „Vyschnutí a nádrž nesou stejnou informaci“: the model-column grid, which explains R's `NA` / singularities, and the hypothetical split-tank grid.
  - A fitted mixed-model figure with visible base R code was added after the `Random effects` interpretation.
  - Visible `stripchart()` code for checking grouped data was added in a collapsed box.
  - Five figures were aligned with the deck: group means on the violin plot, treatment colours in the hierarchy diagram, residual segments in the three-layer figure, tank levels ordered by mean length with a new shift panel, and R² brackets on the variability bar.
  - The random-slope figure and its model were removed; one sentence naming the random slope remains, as in the course outline.
- **Independent review.** vision-corrector, Sonnet, read the full file and the extracted rendered figures. No must-fix items. All six should-fix items were applied:
  - the invisible shifts in the tank-levels figure;
  - the hidden tank mean in the three-tank figure;
  - treatment colours and placement for the fitted-model figure;
  - the locality of four setup objects;
  - a sentence on the reference tank in the grid;
  - a missing space.
  - The two optional alt-text fixes were applied as well.
- **Validation.** `R/render_skripta.R` exit 0, HTML and Typst PDF. Changed figures re-extracted from the HTML and inspected. The PDF pages have not been inspected visually.
- **Still open.** The glossary placeholders (`nahodny-efekt`, `smiseny-model`, `blok`, `marginalni-r2` and others) need `slovnik` entries. The canonical deck render is still blocked by DeckTape timing out on any deck.

## Paused for the L11/L12 swap (Ondřej Mottl, 2026-11-06)

- **Reason.** The 2026/27 zápočtový týden (4.–10. 1. 2027) falls in the week of the last lecture. The lessons are therefore swapped: GLM becomes L11 (lecture 14. 12., with a practical) and this hierarchical-data lesson becomes L12 (lecture 4. 1. 2027, lecture only, no exercise). The decision and its rationale are in `_internal/obecne/nove/plan_zapocet_a_prohozeni_L11_L12_2026-27.md`. This repository is renamed to `L12`, and a new `L11` is created from `_L-template` for the GLM lesson.
- **State at the pause.**
  - The presentation story map is at revision 3, approved.
  - The deck is drafted with 71 slides, and independent review round 1 and author review batches 1–4 are resolved.
  - The skripta visuals have been revised.
- **Still open.**
  - The canonical render and PDF export are blocked by DeckTape.
  - The `slovnik` entries for the glossary placeholders are missing.
  - The deck review findings listed under revision 3 are unresolved.
  - The Stage 5 human review gate has not started.
- **PollsLive.**
  - `pollslive/quiz.json` (lesson `L11`, retrieves L10) and its `l10-*` evidence assets now belong to the GLM L11. They move there unchanged, and the registered poll of the L10 quiz is re-synced from the new `L11` repository.
  - Do not sync this quiz again from this repository.
  - On resumption, replace the opening retrieval block with a new L12 quiz that retrieves the GLM lesson.
- **On resumption (after the GLM release on 14. 12.).**
  1. Renumber the lesson on a separate branch from `main`. This covers:
     - the project file, release manifest, README and titles;
     - dropping `Exercises/cviceni.R`;
     - turning the forward reference to GLM into a backward one;
     - revising the fitting outcome to recognition and interpretation;
     - prior knowledge that now includes GLM.
  2. Merge `main` into this branch and continue Stage 4 here, with the branch renamed to `lesson/l12-presentation`.

## Resumed: `main` merged into this branch (Ondřej Mottl authorised, 2026-12-09)

Resumed before the GLM release, at the author's request to work on L11 and L12 in parallel. `main` at `d6a4786` brings the course conventions for boxes, figures and numbers ([L12#4](https://github.com/CUNI-NATUR-Biostatistics/L12/pull/4)), the content renumbering ([L12#5](https://github.com/CUNI-NATUR-Biostatistics/L12/pull/5)) and the repository identity renumbering ([L12#3](https://github.com/CUNI-NATUR-Biostatistics/L12/pull/3)). The October skripta revisions on this branch (tank labels, figures, removed illustrations and random-slope figure) were made after the skripta was approved and had not reached `main`, so both lines changed `skripta.qmd`.

Conflict resolution in `Learning_materials/skripta.qmd`:

- Alt text of the tanks-by-mean figure: this branch's treatment colour ("cihlově červené") with `main`'s corrected overlap clause ("průměry se překrývají jen u několika nádrží uprostřed").
- The `stripchart()` box from this branch is kept, now `box-data` as the conventions require; the question "Co mají společného žabky z jedné nádrže?" follows `main`'s order (hidden chunk, question, collapsed "Možná odpověď").
- Random-effect explanation after the three-layer figure, and the residual-shape section of the mixed model: this branch's text, which describes the October figures; `main`'s renumbering ("lekce o tvaru rozdělení" for L10) applied to it.
- Random slope: this branch's single sentence (the author removed the random-slope figure and model on 2026-10-23), not `main`'s collapsed box.
- Conclusion: `main`'s open "Odpověď na hlavní otázku" before "Napište závěr" with its collapsed "Možná odpověď".
- `Workflow/STAGE_LOG.md`: both histories kept, with PR numbers; `theme/brand_manifest.json`: `main`'s fingerprint (newer brand sync).

Applied to the October additions after the merge, so that the whole skripta follows the conventions and the renumbering:

- three more references to "předchozí lekce" that meant L10 (residual shape and the normal distribution, checking residual shape, the skewness coefficient) now say "lekce o tvaru rozdělení";
- the box "Doplňující: jak se počet nádrží s jedinou žabkou odhaduje" changed from `box-extra` to `box-data`.

Checked: every figure chunk has `fig-cap` and `fig-alt`; no duplicate chunk labels; every question box has an answer box except the deliberate ones (the crab hook, the prediction questions answered by the next output, including the two October "Odhadněte předem" questions before the effective-sample-size figure and the three-tank figure, and the own-study prompt "Váš návrh na jedné stránce"). `Rscript R/render_skripta.R` with R 4.5.1: exit 0; the HTML contains no "předchozí lekc" or "následující lekc"; the five `NA` occurrences are the intended ones (prose about R's `NA` output and code). Not checked: the PDF by eye; glossary coverage of the October additions.

## Deck renumbering and inventory round (Ondřej Mottl approved the inventory, 2026-12-09)

A 13-item inventory of the deck against the renumbered skripta and the current rules was approved by the author on 2026-12-09. Changes in `Presentation/presentation.qmd`:

- Title-slide number L11 to L12; the plot theme object renamed from `theme_l11` to `theme_l12`; `Presentation/Materials/GENERATED_IMAGES.md` heading renumbered, with a note that the images were made in October 2026 when the lesson was L11.
- Learning outcome changed from fitting to interpreting a random-intercept model, matching the skripta.
- GLM callbacks: the `glmmTMB()` card says that `lm()` and `glm()` cannot estimate random effects and that `glmmTMB()` takes the response distribution through the same `family` argument as `glm()`; the hierarchy examples add the stems of one oak from the previous lesson; the closing survival slide points to the binomial distribution used for the oak infestation and to `family = binomial`.
- Lesson codes removed from visible text and notes ("(L03)", L10 references now "lekce o tvaru rozdělení").
- Conclusion slide: "V našem pokusu ano" and the limitation rewritten to name the overlap of drying with tadpole density (association, not causation).
- Speaker notes: the collinearity slide links to predictor correlation from the multiple-predictor lesson; the residual slide mentions Cook's distance of the tank means and the new skripta box.
- Layout: the coefficient and `confint()` outputs on "Model, který počítá každou žabku zvlášť" and "Model, který počítá každou nádrž jednou" were cut at the right edge; the output class `text-size-tiny` (which enlarged the output beyond the code font) was removed. "Pro vyschnutí zbylo jen `NA`" changed from two columns to one, so the code and the output excerpt fit.
- Figure captions: "·" separators replaced by semicolons on the random-intercept figure, the three-tank figure and the shrinkage figure (author preference recorded 2026-11-27); the random-intercept caption no longer says "Přerušovaná", because the solid treatment-mean line of the first layer covers the dashed model line; the alt text says that the two lines nearly coincide.

Changes in `Learning_materials/skripta.qmd` made in the same round, because the standing-practice check found them missing in both files:

- after the singular fixed-tank model, one sentence naming it an extreme case of predictor correlation (glossary `korelace-predikatoru`);
- a collapsed `box-data` "Doplňující: nestojí závěr na jediné nádrži?" with Cook's distance of the tank-means model (`cooks.distance()`), the most influential tank (N45, 0,29 against the guide value 4/n = 0,25) and the model refitted without it (−3,4 mm, 95% interval −4,6 to −2,2 mm), so the conclusion does not change.

Deferred:

- Item 7, PollsLive: the deck still embeds the old L10 retrieval quiz (`pollslive/config.json`, `quiz.json`, `assets/l10-*.png`), which now belongs to L11. A new retrieval quiz on GLM is a separate step that needs approval of the exact questions; until then the deck is rendered only with `POLLSLIVE_RENDER_MODE=offline` and never synced.
- Item 12, glossary: resolved later the same day (see "Glossary entries" below).
- The other 15 "·" separators in visible text (data-overview slide, observation-unit labels, the two design cards, the six classification cards, the two study-design cards, the facet labels of the feeding figure) were not swept in this round.

Checked: `Rscript R/render_presentation.R` with R 4.5.1 first on `PATH`, `POLLSLIVE_RENDER_MODE=offline` and a process-local `safe.directory` for the PollsLive client cache: exit 0, 71 slides; DeckTape works with `--headless shell` and gave screenshots of all 71 slides; changed and layout slides (1, 7, 15, 18, 20, 21, 31, 44, 49, 50, 51, 61, 71) checked by eye. `Rscript R/check_prior_practices.R L12` from `_internal`: 0 missing practices (42 applied, 4 not triggered; before the round 3 were missing). `Rscript R/render_skripta.R`: exit 0 after the skripta additions. 

### Independent reviews of this round (2026-12-09)

Two read-only reviewer subagents, each with only the canonical prompt, the artifact paths and the recorded decisions: `vision-corrector.md` on the complete deck, the slide screenshots and the two skripta additions (Sonnet, as the complete-presentation tier); `glossary-coverage-reviewer.md` on the changed skripta prose (Haiku, as the narrow-check tier). Reports kept outside the repository.

Resolved:

- Glossary: the first "interval spolehlivosti" in the Cook's distance box now links to `interval-spolehlivosti`.
- Object locality (slide 8): the divider chunk created the whole hidden frog table, the tank summary and the froglet count; it now computes only `pocet_nadrzi`, which the next heading needs. The hidden table and tank summary move to "Které nádrže vyschly a kolik žabek z nich vylezlo?", and `pocet_zabek` to "Na které úrovni se rozhodovalo o vyschnutí?", where they are first used.
- Cut-off output on "Jeden řádek tabulky představuje jednu žabku" (`str()` lines now cut at 50 characters, `colSums()` printed at width 50) and "Jak velký je rozdíl a jak přesně ho známe" (output class `text-size-tiny` removed).
- "Co si odnést": new bullet on fixed versus random factors (learning outcome 3), with the within-group condition for a fixed factor.
- Alt text of the all-froglets line figure: the slope is now computed instead of the hard-coded "3,5 mm".

Not adopted, with reason:

- Slide 61 limitation "vyschnutí se překrývá s hustotou pulců" as unsupported: the approved skripta states the same limitation with its reasoning (equal 50 tadpoles per tank, more survivors in the dried tanks, more competition), and the deck shows the counts on slide 10.
- Slide 47 shows the variance output together with the question: the question asks students to read that output, it is not a prediction.

Left for the author (see the report to Ondřej Mottl, 2026-12-09): the nearly invisible shrinkage on the three-tank and shift figures (add a sentence, zoom the axis or add a shift-by-tank-size panel); empty lower third on slides 28, 31, 42, 46, 47, 54, 57, 61, 70 and 71; orange for the feeding half on slide 33, while orange elsewhere means focus or tank shift; the out-of-date per-slide story-map table (59 rows, revision 2), to be regenerated with the PollsLive replacement; illustration on slide 58 shown before the prediction; eight section dividers; `REML = TRUE` and `parm = "beta_"` unexplained on the slides; the two SE ratios (3,1 and 3,0) from different models; hard-coded numbers in three speaker notes; slide numbers in `GENERATED_IMAGES.md` from before the renumbering; Czech plural in the latent `paste()` branch of the Cook's distance sentence (only reached if two to four tanks exceed the guide value).

Re-checked after the fixes: `Rscript R/render_presentation.R` exit 0 (71 slides, same 13 warnings as before the fixes), `Rscript R/render_skripta.R` exit 0, screenshots of slides 10, 11, 44, 46, 50 and 70 checked by eye.

### Author decisions on the review (Ondřej Mottl, 2026-12-09)

Approved as recommended:

- A fresh `Publish preview` run on `main` (`workflow_dispatch`): [run 48294847032](https://github.com/CUNI-NATUR-Biostatistics/L12/actions/runs/48294847032) succeeded; the earlier push run had failed with two `github-pages` artifacts.
- The remaining 15 "·" separators replaced: semicolons on the data-overview slide, colons in the observation-unit labels, commas in the feeding-figure labels, `card-title` headings for the two design cards on "Kolik nezávislé informace je v 16 nádržích?" and on "Krok 2", and "1." to "6." on the classification cards. The deck has no "·" left.
- Shrinkage made visible: on "Malá, střední a velká nádrž: čemu model věří?" a fragment sentence gives the pull of the smallest tank (computed, 0,47 mm) and the range of froglets per tank; on "Kde leží odhadnuté výchozí úrovně nádrží?" the figure is split into one panel per treatment with free axes, which about doubles the vertical scale (a single zoomed axis is not possible, because the tank means span 8 mm). Figure heights on the three-tank slide (3,3 to 2,6) and on the effective-sample-size slide (3,1 to 2,8) reduced so the text clears the slide number.

Left for the author's Stage 5 read, as recommended: the empty lower third on about ten slides and the orange on slide 33. The per-slide story-map table is to be regenerated together with the PollsLive replacement.

Checked: render exit 0 (71 slides); screenshots of slides 16, 17, 33, 48, 49, 50, 57, 64 and 66 by eye.

Verification of the corrections by the same deck reviewer: corrections 1–5 (locality, cut-off outputs, summary bullet, computed alt text, no "·") confirmed. Three new points, all resolved:

- Slide 50: free y axes exaggerated the pull and made the panels incomparable; both panels now span a y range of the same width (an invisible `geom_blank()` layer centred on each panel's data), and the tanks stay ordered by mean length.
- Slides 49 and 50 read as contradictory ("věří skoro úplně" against "půjčí část informace"); slide 50 now says "jen malou část informace".
- Slide 48: the y title touched the plot frame and the last line reached the slide number; the title is now "Nádrží s 1 žabkou" and the sentence about the ceiling of about 60 tanks, which the figure labels, is left to the speaker.

Checked: render exit 0 (71 slides, same warnings), slides 48 and 50 by eye.

### Glossary entries (Ondřej Mottl approved the drafts, 2026-12-09)

Six new entries added to `slovnik/glossary_data.yaml` (committed and pushed to slovnik `main` as `fa0a91a`, together with other pending glossary entries) and `pojmy.yaml` and the HTML glossary regenerated with `source("R/render_slovnik.R")`: `blok`, `jednotka-nezavisle-replikace`, `smiseny-model`, `nahodny-intercept`, `marginalni-r2`, `podminene-r2`. No `nahodny-efekt` or `pevny-efekt` slug: the existing entries `nahodny-faktor` ("Náhodný faktor (náhodný efekt)") and `pevny-faktor` cover them. `nahodny-faktor` now says it is introduced in L12 and gives the `glmmTMB()` syntax; both factor entries link to `smiseny-model`.

In the skripta, all five TODO notes about missing slugs are removed and 47 first occurrences per `##` section are linked (the six new slugs, and "náhodné/pevné efekty" to the factor entries), skipping callout titles. Checked: `Rscript R/render_skripta.R` exit 0, the links render with their definitions. The release build reads `pojmy.yaml` from slovnik `main`, where the entries now are.

### Fixes after the pull-request review (Ondřej Mottl approved, 2026-12-09)

An independent two-reviewer check of [L12#6](https://github.com/CUNI-NATUR-Biostatistics/L12/pull/6) (purpose and instruction compliance) led to these changes. The author decided that the merge waits for the GLM retrieval quiz, and that the inline deck helpers move to `R/Functions/` in this pull request.

- Helpers: `format_cz_minus()`, `vypsat_vystup()`, `spocitat_efektivni_pocet()` and `nakreslit_tri_nadrze()` moved from the deck setup chunk to one file each in `R/Functions/`, with the standard header and roxygen, ASCII only (`\u` escapes); the two plotting and counting helpers now take their data, colours and theme as arguments instead of reading deck objects. `ai_disclosure.R` and `include_optional_figure.R` got the same header and roxygen and an L12 header line.
- Assignment style: hidden-chunk assignments whose right-hand side is a function call now break after `<-` (62 in the deck, 14 in the skripta).
- Speaker note on "Co prozradí residua a výchozí úrovně nádrží?": the three hard-coded numbers are computed. The day range "72–82" was wrong: the 22 froglets with a residual above two SDs left the water between day 46 and 82. The note now gives the median day of these froglets (72) against the median of all froglets (53). The skewness with the day in the model (0,4) and the changed drying estimate (−5,5 mm) are unchanged. The froglet-count range on the shrinkage slide is computed too.
- Skripta: the Cook's distance sentence chooses the Czech form for one, two to four, or five and more tanks; the panel labels of the three-tank figure keep their order through `forcats::fct_inorder()`; the second `nahodny-faktor` link in "Larvy vážek v tůních: návrh od otázky po model" is plain text again. The review also flagged the link in the summary as a repeat, but "Shrnutí" is its own section, so that link stays.
- `Presentation/Materials/GENERATED_IMAGES.md`: the plan table and the first-series headings give the current slide numbers (illustrations on slides 1, 2, 9, 17, 24, 26, 38, 56, 58, 61, 63 and 64–68). The archive README of illustration revision 2 now says L12 and that its PNG files are kept only locally (`.gitignore`), while the installed images match its hashes.

Checked: `Rscript R/render_presentation.R` (R 4.5.1, offline PollsLive) exit 0, 71 slides, the same 13 warnings; `Rscript R/render_skripta.R` exit 0; the rendered note values and the Cook's distance sentence ("přesahuje jen ona") read in the HTML; slides 11, 49 and 50 by eye. Not checked: the PDF of the skripta by eye.

## Deck as built: story map, ledger and audits (2026-12-09)

The approved story map above is the revision-2 plan (59 rows with lettered inserts); revision 3 and the December rounds changed the deck after it. This section maps the deck as built and rendered on 2026-12-09, one row per rendered slide: 71 slides, of which 8 are H1 dividers (8, 14, 29, 37, 55, 59, 62, 69), 4 are PollsLive slides (3–6) and 1 has a blank heading (25). Rows 3–6 are the retrieval quiz on the GLM lesson, approved and built on 2026-12-09. Speaker notes are summarised, not quoted; numbers in the deck are computed inline.

| Order | Internal role | Student-facing heading | Speaker note |
|---|---|---|---|
| 1 | Question-first title (T) | Vylézají z tůní, které vyschly, menší žabky? | Title question carries the lecture; the illustration shows the cast, a dried pool and the tanks, no result. |
| 2 | Visual hook plus personal prediction (G1) | Jak velké žabky vylezou z tůně, která vyschla? | Show of hands (menší, stejně velké, větší); remember the choice; slide 12 answers the first half, the lecture the second (how sure). |
| 3 | PollsLive collection | Co si pamatujete z minulé lekce? | Generated by the PollsLive include: QR/link plus three self-paced questions on the GLM lesson. |
| 4 | Retrieval Q1 (generated) | Graf ukazuje, kolik kmenů dubu nese 0, 1, 2, … keřů ochmetu. Jaký model zvolíte pro počet keřů na kmeni podle průměru kmene? | Exact text under the L12 PollsLive section; key A. |
| 5 | Retrieval Q2 (generated) | Logistický model predikoval pravděpodobnost napadení kmene ochmetem pro tři průměry kmene. Co z tabulky plyne? | As above; key D. |
| 6 | Retrieval Q3 (generated) | Výstup Poissonova modelu počtu keřů ochmetu podle průměru kmene (dbh_cm, v cm). Co znamená hodnota 1,163 v řádku dbh_cm? | As above; key B. |
| 7 | Learning outcomes | Výsledky učení | Terms are destinations only; the lecture ends with the parallel dragonfly study. |
| 8 | Section divider | Žabky z pokusných nádrží | — |
| 9 | Source and design (G2) | Pokus se `r pocet_nadrzi` nádržemi | Ward et al. (2023); froglets measured as they left the water; only fish-free tanks; the tank as a physical object before the schematic. |
| 10 | Design schematic, noticing task | Které nádrže vyschly a kolik žabek z nich vylezlo? | Drying decided per tank; unequal froglet counts planted for the limitation on slide 61. |
| 11 | Data inspection habit | Jeden řádek tabulky představuje jednu žabku | Unit of observation, variable types, missing values and ranges before any model; `summary()` and dry mass in the skripta. |
| 12 | First data moment, answers slide 2 | Jak velké jsou žabky z vyschlých a nevyschlých nádrží? | How to read the violin plot; answers the first half of the title question; "how sure" stays open. |
| 13 | Same data by tank, think–pair–share (anchor graph) | Stejné žabky rozdělené podle nádrží | Tank means as ticks; each tank shared water, algae and density; this graph returns as residuals by tank. |
| 14 | Section divider | Kolik nezávislých odpovědí máme? | — |
| 15 | Hierarchy named from the design | Žabky v nádržích, nádrže v pokusu | Term after the tank plot; callback to the oak stems that closed the GLM lesson and to the islands of the distribution-shape lesson. |
| 16 | Prediction vote, partner convince | Na které úrovni se rozhodovalo o vyschnutí? | Chance differences between tanks are balanced only by more tanks; circle C after the vote. |
| 17 | Concept naming, contrasted panels (G7) | Žabka je jednotka pozorování, nádrž jednotka nezávislé replikace | Definition of the unit of independent replication; more froglets refine a tank; the crabs met the same situation. |
| 18 | Familiar model on all rows | Model, který počítá každou žabku zvlášť | Read as a categorical predictor; optional merge with slide 21. |
| 19 | Residual check, pair, reveal by tank (anchor graph returns) | Vypadají residua tohoto modelu v pořádku? | A residual plot alone cannot see groups (iris callback); right panel in the tank order of slide 13. |
| 20 | Assumption callback | Lineární model potřebuje nezávislá pozorování | Four checks from the iris line; residual shape was checked in the distribution-shape lesson; here independence fails; shape is checked on the mixed model. |
| 21 | Familiar model on unit means | Model, který počítá každou nádrž jednou | Optional slide; residuals of this model are fine (skripta). |
| 22 | Prediction vote | Který model dá širší interval spolehlivosti? | Show of hands, answer on the next slide. |
| 23 | Evidence reveal and interpretation | Stejný rozdíl, mnohem větší nejistota | Answer B; neither model is "right", they differ in how much independent information they assume. |
| 24 | Explanation and naming (G8) | Proč `r pocet_nadrzi` nádrží nevydá za `r pocet_zabek` žabek | Choir metaphor; pseudoreplication defined; too small SE leads to more false alarms than the significance level. |
| 25 | Misconception MCQ (blank heading) | *(prázdný nadpis)* | Main understanding check; circle B after discussion; reasons on the next slide. |
| 26 | Interpretation with metaphor (G3) | Víc žabek zpřesní nádrž, víc nádrží zpřesní odpověď | Why A, C and D fall short; slide 48 gives the number. |
| 27 | Callback that fulfils an earlier promise | Proč jsme u krabů a křídlatky pracovali s průměry | Crab SE ratio and knotweed populations; optional slide. |
| 28 | Spine return (mid-lecture) | Co už o žabkách víme? | Means also block predictors measured on single froglets; that comes next. |
| 29 | Section divider | Nádrž jako další prediktor? | — |
| 30 | Prediction vote with visible code | Co model vypíše pro vyschnutí, když přidáme nádrž? | Tempting after the multiple-predictor lessons; answer on the next slide. |
| 31 | Evidence reveal | Pro vyschnutí zbylo jen `NA` | Only the start and end of the coefficient table; reversed order gives a number that is only a difference of two tanks (spoken only). |
| 32 | Explanation and naming, rule | Vyschnutí a nádrž nesou stejnou informaci | Extreme case of predictor correlation; the `vyschla` column is the sum of the dried-tank columns; fixed factor defined. |
| 33 | Counter-example (thought experiment) | Kdy může nádrž zůstat v modelu jako pevný faktor? | Divided tanks with feeding inside each tank; the tank becomes a block (named after the day of metamorphosis); no data. |
| 34 | Prediction vote (within-tank predictor) | Souvisí den metamorfózy s délkou žabky? | Longer in water, more time to grow; ask about within-tank afterwards. |
| 35 | Evidence reveal, two panels | Uvnitř nádrží jsou pozdější žabky větší | Within-tank lines from the tank-as-factor model; tank means as large circles show the reverse pattern between tanks. |
| 36 | Interpretation and generalisation, contrasted panels | Proč se vztah ukázal až uvnitř nádrží | Blocks in field trials; confounding callback; drying still needs a model that keeps froglets but counts tanks. |
| 37 | Section divider | Každá nádrž má vlastní výchozí úroveň | — |
| 38 | Groups as a sample (G4) | Zajímá nás konkrétní nádrž, nebo nádrže obecně? | Quick hall question; the illustration appears with the answer because it gives the answer away. |
| 39 | Data built in layers, step 1 | Z čeho se skládají délky žabek? | Same axis and tank order on the next two slides; treatment mean is the mean of tank means. |
| 40 | Data built in layers, step 2 (repeated heading) | Z čeho se skládají délky žabek? | Normal reference shape from the distribution-shape lesson; random factor and random effects named after the picture of shifts. |
| 41 | Data built in layers, step 3 (repeated heading) | Z čeho se skládají délky žabek? | A random effect gives the error term structure; next slide the same decomposition for one froglet. |
| 42 | Words → numbers for one froglet | Z čeho se skládá délka jedné žabky | Values from the mixed model fitted on the next slides; froglet from the middle tank of slide 49. |
| 43 | Symbols and naming (repeated heading) | Z čeho se skládá délka jedné žabky | Every symbol in words; $x_j$ has only $j$; $u_j$ comes from a distribution whose SD is estimated; random intercept and mixed model named. |
| 44 | Software step | Model s náhodným interceptem v R | `REML = TRUE` likened to dividing by n − 1; `glmmTMB()` without the random term equals `lm()`; install once. |
| 45 | Prediction vote | Bude standardní chyba blíž modelu žabek, nebo modelu nádrží? | Circle C after the reveal. |
| 46 | Evidence reveal (fixed effect) | Jak velký je rozdíl a jak přesně ho známe | AIC, BIC and logLik not needed yet; z instead of t, slightly optimistic with 16 tanks; answer C. |
| 47 | Variance components, question then reveal | Liší se víc nádrže, nebo žabky v jedné nádrži? | How to read the two SD rows; the share uses variances of what is left after drying. |
| 48 | Effective sample size | Kolik nezávislé informace je v `r pocet_nadrzi` nádržích? | 100 froglets per tank would give about 58; ceiling about 60; design A is a thought experiment; formula in the skripta only. |
| 49 | Prediction then reveal: three tanks | Malá, střední a velká nádrž: čemu model věří? | The model line always lies between tank mean and treatment mean; small tanks are trusted less. |
| 50 | Partial-pooling overview, pair (anchor graph returns) | Kde leží odhadnuté výchozí úrovně nádrží? | The pull is small with 11–47 froglets per tank, said honestly; arrow length depends on froglet count and on distance from the treatment line. |
| 51 | Diagnostics in known terms, pair | Co prozradí residua a výchozí úrovně nádrží? | Cook's distance of the tank means (skripta box); large residuals from late froglets (median day computed); adding the day removes the tail but changes the drying estimate, a different question. |
| 52 | Prediction, stacked-bar reveal | Kolik variability zachytí vyschnutí a kolik nádrže? | Why the tank share here differs from slide 47; optional merge with slide 53. |
| 53 | Naming and caveat | Marginální a podmíněné R² | Same-response rule for R²; Nakagawa and Schielzeth (2013); the estimate with its interval says most about drying. |
| 54 | Synthesis table | Čtyři způsoby, jak odpovědět na stejnou otázku | Optional slide; the mixed model pays off with unequal group sizes or within-group predictors. |
| 55 | Section divider | Pevný, nebo náhodný faktor? | — |
| 56 | Decision rule card (G9) | Zajímají nás konkrétní úrovně, nebo celý soubor možných úrovní? | Bouquet versus pebbles metaphor; reasons for each of the four questions. |
| 57 | Small-group transfer | Pevný, nebo náhodný? Šest situací z biologie | Reasons for all six cards from the skripta. |
| 58 | Design limit, warning (G10) | Když nepomůže ani model: jedno ošetřené povodí | Optional slide; Hubbard Brook and Mack Creek; a model recognises but cannot create independent units. |
| 59 | Section divider | Závěr | — |
| 60 | Silent write, then pair | Napište závěr o žabkách dvěma větami | 40 s silent writing, then pairs; answer on the next slide. |
| 61 | Spine answer (G1 callback) | Vylézají z vyschlých nádrží menší žabky? | Back to the opening vote; variance shares; drying overlaps with tadpole density (confounding); right-skewed residuals. |
| 62 | Section divider | Paralelní studie: larvy vážek v lesních a polních tůních | — |
| 63 | Design step 1 (G5) | Krok 1: Jakou otázku si položíme a co budeme měřit? | The same questions as for the froglets, asked before data collection; skripta has an own-study box per step and a one-page template. |
| 64 | Design step 2 (G6) | Krok 2: Kolik nezávislých odpovědí dá který návrh? | More larvae refine a pool, more pools refine the answer. |
| 65 | Design step 3 (G6) | Krok 3: Co se mění uvnitř tůní a dá se to využít? | Within-unit predictors (like the day of metamorphosis); a block contains all treatments. |
| 66 | Design step 4 (G6) | Krok 4: Které faktory budou pevné a které náhodné? | The two-random-factor model is not fitted in this lesson. |
| 67 | Design step 5 (G6) | Krok 5: Jak zapíšeme model? | Same structure as the froglet model; region enters if pools are chosen within regions (skripta). |
| 68 | Design checklist (G6) | Sedm otázek před prvním měřením | Useful for a semester project or a first meeting with a supervisor. |
| 69 | Section divider | Shrnutí lekce | — |
| 70 | Key-ideas summary | Co si odnést | Full wording of the bullets from the skripta summary. |
| 71 | Closing transfer to the GLM lesson | Co když nás nezajímá délka, ale přežití pulců? | Back to the previous lesson: a yes/no response needs the binomial distribution and logit, as the oak-stem infestation; `glmmTMB()` takes the same `(1 \| nadrz)`; no model fitted. |

### Knowledge-state ledger of the deck as built

L12 is the last lecture, so no forward reference to a later lesson remains; the closing slide points back to GLM.

| Concept block | May assume before | Introduced or earned here | Must not assume yet | Evidence or experience |
|---|---|---|---|---|
| 1 — Hook, retrieval, outcomes (1–7) | GLM lesson: binomial response, logit, `glm(family = ...)`, Cook's distance, the open question about stems of one oak; distribution-shape lesson: normal reference shape, skewness, Q–Q plots. | Lesson question; personal prediction; retrieved GLM ideas (model by response type, probabilities on a logistic curve, Poisson multiplier). | Hierarchy vocabulary, froglet data, mixed models. | G1, show of hands, three retrieval questions. |
| 2 — Experiment and data (8–13) | Observations, variables, `NA`, `str()`, reference group; graphs by group; violin plot. | Design with drying per tank; froglet as the row; clear treatment difference; froglets of one tank resemble each other. | Unit of replication; the word hierarchie; uncertainty of the difference. | G2, schematic, inspection code, violin plot, tank strip plot. |
| 3 — Independence and pseudoreplication (14–28) | Block 2; SE and the number of independent observations; CI, df, p, type I error; `lm(y ~ skupina)`; group means; residual plots; the four model checks. | Hierarchical data; unit of independent replication; all-froglet and tank-means models; independence as the failed assumption; same estimate with about three times the SE; pseudoreplication; more froglets ≠ more tanks; why crabs and knotweed were averaged; what tank means lose. | Fixed versus random factors; mixed models. | Diagram, votes, contrasted panels, two code-and-output pairs, residuals by tank, comparison table, MCQ, G3, G7, G8, crab SEs, spine card. |
| 4 — Tank as a fixed factor (29–36) | Multiple and categorical predictors; predictor correlation; confounding; block 3. | `NA` for drying with the tank as a factor; fixed factor; a between-group predictor cannot sit beside the group; a within-group treatment or predictor can; block. | Random factors, random intercepts. | Visible code and vote, output excerpt, design-matrix grid, thought experiment, two-panel figure, contrasted panels. |
| 5 — Random intercept (37–54) | Population and sample; normal reference shape; model notation; SD; R² and its comparability rule; histogram and Q–Q reading; `glm()` and `family` from the GLM lesson. | Tanks as a sample; three-layer decomposition; random factor and random effects; the decomposition in words, numbers and symbols; random intercept and mixed model; `glmmTMB()` and `(1 \| nadrz)`; fixed effect with tank-means-like SE; two SDs and the between-tank share; effective number of independent froglets; small tanks pulled towards the treatment mean; residual shape of the mixed model; three variance parts; marginal and conditional R²; when the simpler route suffices. | Random slopes (skripta sentence only); likelihood-ratio tests; the ICC term; the design-effect formula on a slide. | G4, layered build, one-froglet equations, code, votes, output excerpts, effective-sample curve, three-tank panels, shrinkage figure, diagnostic panels, stacked bar, synthesis table. |
| 6 — Fixed or random (55–58) | Blocks 4–5. | Four decision questions; classification of new designs; one treated unit per treatment cannot be rescued. | — | Rule card with G9, six scenario cards, Hubbard Brook with G10. |
| 7 — Conclusion (59–61) | Blocks 2–6; confounding. | Conditional answer with the unit of replication and limitations. | — | Silent write, evidence card, result box with G1. |
| 8 — Parallel study (62–68) | Blocks 2–6. | The froglet reasoning applied before data collection; seven design questions. | Fitting the two-random-factor model; power analysis. | Five planning steps with G5 and G6, checklist. |
| 9 — Summary and close (69–71) | Complete lesson; binomial GLM. | Key ideas; the hierarchy stays when the response changes. | Fitting a binomial mixed model (named, not fitted). | Summary bullets, closing pair question. |

### Audits of the deck as built

Run on the render of 2026-12-09 (`Presentation/presentation.html`), slide by slide.

- **Heading strip (71 headings in order):** the title question leads to the prediction, retrieval and outcomes; the experiment (tanks, drying, one froglet per row, sizes, by tank); independence (how many answers, hierarchy, level of drying, the two units, the all-froglet model and its residuals, independence as an assumption, the tank-means model, the interval vote, same difference with more uncertainty, why 16 tanks are not 485 froglets, the MCQ, more froglets versus more tanks, crabs and knotweed, what we know); the tank as a predictor (what the model prints, only `NA`, same information, when a fixed tank works, day of metamorphosis, later froglets larger, why only within tanks); the random intercept (concrete tank or tanks in general, the three-layer build, one froglet twice, the model in R, the SE vote, size and precision, tanks or froglets, independent information in 16 tanks, three tanks, baselines, residuals, variability, R², four approaches); fixed or random (the decision question, six situations, one treated watershed); the conclusion; the parallel study in five numbered planning questions and the checklist; the summary and the closing question. It reads as a content narrative. Headings that state a result (17, 23, 31, 35) follow a vote or an evidence slide. The "Krok 1–5" prefixes number the planning steps of the parallel study, not the lecture sequence.
- **Visible copy:** no heading, prompt, caption, card or answer option contains nejdřív, nejprve, potom, pak, teď, nyní, dnes, znovu, nakonec, teprve or "ukážeme" (scripted search of the rendered text without speaker notes). Facilitation cues (show of hands, when to circle an answer, optional slides) are in the speaker notes. No lesson codes in visible text; earlier lessons are named by topic.
- **First use (outside the title-slide subtitle and the outcomes, which name destinations):** hierarchická data 15 (after the tank plot on 13); jednotka nezávislé replikace 17 (after the vote on 16); pseudoreplikace 24 (after the comparison on 23); pevný faktor 32 (after the `NA` on 31); blok named 36 (after the within-tank lines on 35); náhodný faktor and náhodné efekty 40 (after the question on 38 and the first layer on 39); náhodný intercept and smíšený model 43 (after the numeric decomposition on 42); marginální and podmíněné R² 53 (after the stacked bar on 52). One earlier use: "plochy v jednom bloku" on 15, an everyday example in a list, as planned in revision 2 (row 15); kept. `glm()` and `family` on 44 and the binomial callback on 71 rely on the GLM lesson, which now precedes this one. `REML = TRUE` and `parm = "beta_"` remain visible in code and explained only in the notes (left for the author, see the review round above).
- **Read-aloud pass:** not done by the assistant; left for the author's Stage 5 read.
- **Comparison with the approved map:** every row of the revision-2 map is present except the five "Vaše vlastní studie" steps, which revision 3 moved into the parallel-study block (62–68), and slide 40 of revision 1, folded into the layered decomposition. Added after the approved map: 20 (assumption callback, revision 3), 33 (fixed-tank counter-example, revision 3), the second one-froglet slide (43) and the parallel-study divider (62).

## Revision 4: detection of non-independence as the spine (proposed 2026-12-09)

- Story-map status: complete
- Human story-map approval: **approved** (Ondřej Mottl, 2026-12-09: „Approved, go with all five recommendations“; no revisions requested)

### Why

Ondřej Mottl, 2026-12-09, after reading the rendered deck: the main learning outcome should be that students detect whether observations are independent, or not; the implementation is less crucial. In the deck as built (71 slides), detection and its consequences take about 15 slides (14–28, 64, 71), all on the froglet data, where the tank structure is pointed out to students. Implementation takes about 25 slides (29–54). Students never judge independence themselves on a new design, and never see a design whose observations *are* independent, so they cannot practise telling the two apart. Ondřej approved drafting this revision on 2026-12-09 („yes, draft the revised story map“).

This reverses part of scope revision 2 (Stage 0, 2026-10-21), which moved the random-intercept model into the core. The model stays, shortened to what a student needs to read its output; the shortened material stays in the skripta, which already covers all of it.

### Structure

- 60 slides instead of 71; 7 H1 dividers instead of 8 (one above the guidance of 3–6, as before).
- New section after the pseudoreplication block: a detection routine of three questions, earned on the froglets, then six new designs (three independent, three not), then the rule that independence comes from how the data were collected.
- "Nádrž jako další prediktor?" and "Každá nádrž má vlastní výchozí úroveň" merge into one section; "Pevný, nebo náhodný faktor?" joins it without its own divider.
- Moved to the skripta only (all already there): the mid-lecture spine card (28), the day-of-metamorphosis sequence (34–36), two of the three layered build slides (40–41), the symbol slide (43), partial pooling (49–50), mixed-model diagnostics (51), variance shares and R² (52–53).
- Unchanged: the opening and PollsLive quiz (1–7, quiz needs no re-sync), the experiment (8–13), the independence and pseudoreplication block (15–27), all generated illustrations (G10 moves with its slide).

### Story map

Old slide numbers refer to "Deck as built" above.

| Order | Old | Internal role | Student-facing heading | Speaker note |
|---|---|---|---|---|
| 1 | 1 | Question-first title (T) | Vylézají z tůní, které vyschly, menší žabky? | Unchanged. |
| 2 | 2 | Visual hook plus personal prediction (G1) | Jak velké žabky vylezou z tůně, která vyschla? | Unchanged. |
| 3 | 3 | PollsLive collection | Co si pamatujete z minulé lekce? | Unchanged (generated). |
| 4 | 4 | Retrieval Q1 (generated) | *(as now)* | Unchanged. |
| 5 | 5 | Retrieval Q2 (generated) | *(as now)* | Unchanged. |
| 6 | 6 | Retrieval Q3 (generated) | *(as now)* | Unchanged. |
| 7 | 7 | Learning outcomes, detection first | Výsledky učení | First outcome: recognise from how the data were collected whether observations are independent, and name the unit of independent replication. Wording depends on open decision 1. |
| 8 | 8 | Section divider | Žabky z pokusných nádrží | — |
| 9 | 9 | Source and design (G2) | Pokus se `r pocet_nadrzi` nádržemi | Unchanged. |
| 10 | 10 | Design schematic, noticing task | Které nádrže vyschly a kolik žabek z nich vylezlo? | Unchanged: unequal froglet counts still return in the limitations of the conclusion (row 51). |
| 11 | 11 | Data inspection habit | Jeden řádek tabulky představuje jednu žabku | Unchanged. |
| 12 | 12 | First data moment, answers slide 2 | Jak velké jsou žabky z vyschlých a nevyschlých nádrží? | Unchanged. |
| 13 | 13 | Same data by tank, think–pair–share (anchor graph) | Stejné žabky rozdělené podle nádrží | Unchanged. |
| 14 | 14 | Section divider | Kolik nezávislých odpovědí máme? | — |
| 15 | 15 | Hierarchy named from the design | Žabky v nádržích, nádrže v pokusu | Unchanged. |
| 16 | 16 | Prediction vote, partner convince | Na které úrovni se rozhodovalo o vyschnutí? | Unchanged. |
| 17 | 17 | Concept naming, contrasted panels (G7) | Žabka je jednotka pozorování, nádrž jednotka nezávislé replikace | Unchanged. |
| 18 | 18 | Familiar model on all rows | Model, který počítá každou žabku zvlášť | Unchanged. |
| 19 | 19 | Residual check, pair, reveal by tank | Vypadají residua tohoto modelu v pořádku? | Unchanged. |
| 20 | 20 | Assumption callback | Lineární model potřebuje nezávislá pozorování | One wording fix: the residuals-against-fitted plot cannot show the problem; the plot by tank shows it only because we know how the data were collected. Today the slide says that neither residuals nor output show it, while slide 19 has just shown it by tank. |
| 21 | 21 | Familiar model on unit means | Model, který počítá každou nádrž jednou | Unchanged. |
| 22 | 22 | Prediction vote | Který model dá širší interval spolehlivosti? | Unchanged. |
| 23 | 23 | Evidence reveal and interpretation | Stejný rozdíl, mnohem větší nejistota | Unchanged. |
| 24 | 24 | Explanation and naming (G8) | Proč `r pocet_nadrzi` nádrží nevydá za `r pocet_zabek` žabek | Unchanged. |
| 25 | 25 | Misconception MCQ (blank heading) | *(prázdný nadpis)* | Unchanged. |
| 26 | 26 | Interpretation with metaphor (G3) | Víc žabek zpřesní nádrž, víc nádrží zpřesní odpověď | Pointer to the number moves from 48 to 45. |
| 27 | 27 | Callback, bridge to the routine | Proč jsme u krabů a křídlatky pracovali s průměry | No longer optional: the crabs and knotweed are the first two "other designs" judged with the same question; bridges to the next section. |
| 28 | new | Section divider | Kdy jsou pozorování nezávislá? | — |
| 29 | new | Rule card earned from the froglets | Tři otázky, které položíte dřív, než spustíte model | Three questions, each answered for the froglets in a second column: (1) at which level is the treatment assigned, or does the predictor of interest change; (2) do some observations share something that others do not (tank, site, individual, nest, year); (3) how many such units are there, and how many received each treatment. A plot of residuals by group can confirm dependence; a plot without a pattern does not prove independence. |
| 30 | new | Small-group drill, part 1, answers in fragments | Nezávislá, nebo ne? Situace 1–3 | Groups of 3–4, about 3 min. Card 1: 40 seedlings, each in its own pot, fertiliser assigned to pots by lot (independent; pot). Card 2: two greenhouses, all 40 seedlings in one fertilised, all 40 in the other not (not; greenhouse, one per treatment, see row 33). Card 3: 12 tit nests in forest or park, 6 nestlings weighed per nest (not; nest, 12). |
| 31 | new | Small-group drill, part 2, answers in fragments | Nezávislá, nebo ne? Situace 4–6 | Card 4: wing length of 60 butterflies, each caught on a different, randomly chosen meadow, males versus females (independent; individual). Card 5 (replaced after the review): one sunlit and one shaded leaf from each of 15 beeches, leaf thickness (not independent; tree, 15; the predictor changes within trees, so each tree carries the comparison). Card 6: 50 plants at least 10 m apart chosen at random in one meadow, plant height and number of flowers (independent for this question; the answer holds for this meadow only). |
| 32 | new | Interpretation, contrasted pairs of cards | Nezávislost určuje sběr dat, ne tabulka | Cards 1 and 2 have the same table of 80 rows but a different number of independent answers; card 6 shows that independence depends on the question. Same rule as for the froglets: the level at which the predictor changes. |
| 33 | 58 | Design limit, warning (G10) | Když nepomůže ani model: jedno ošetřené povodí | Moved from the fixed-or-random section: it answers card 2. Hubbard Brook and Mack Creek; a model recognises dependence but cannot create independent units. |
| 34 | new | Section divider | Jak dostat nádrže do modelu? | Replaces the dividers "Nádrž jako další prediktor?", "Každá nádrž má vlastní výchozí úroveň" and "Pevný, nebo náhodný faktor?". |
| 35 | 30 | Prediction vote with visible code | Co model vypíše pro vyschnutí, když přidáme nádrž? | Unchanged. |
| 36 | 31+32 | Evidence reveal plus rule, two panels | Vyschnutí a nádrž nesou stejnou informaci | Left: the coefficient table ending in `NA`; right: the design-matrix grid. Fixed factor named. |
| 37 | 33 | Counter-example (thought experiment) | Kdy může nádrž zůstat v modelu jako pevný faktor? | Tank halves fed and unfed; the treatment changes within tanks; **block** is named here (it was named on the removed slide 36). |
| 38 | 38 | Groups as a sample (G4) | Zajímá nás konkrétní nádrž, nebo nádrže obecně? | Unchanged. |
| 39 | 39–41 | Data built in layers, one slide with fragments | Z čeho se skládají délky žabek? | Treatment means, tank shifts, froglet residuals on one figure, revealed in three fragments (the PDF shows the last state). Random factor and random effects named after the shifts. |
| 40 | 42+43 | Words and numbers for one froglet, naming | Z čeho se skládá délka jedné žabky | The decomposition in words and numbers; random intercept and mixed model named. Symbols stay in the skripta. |
| 41 | 44 | Software step | Model s náhodným interceptem v R | Unchanged. |
| 42 | 45 | Prediction vote | Bude standardní chyba blíž modelu žabek, nebo modelu nádrží? | Unchanged. |
| 43 | 46 | Evidence reveal (fixed effect) | Jak velký je rozdíl a jak přesně ho známe | Adds one sentence: the skripta checks the residuals of this model (right tail from late froglets). |
| 44 | 47 | Variance components | Liší se víc nádrže, nebo žabky v jedné nádrži? | Now framed as "how strongly froglets of one tank resemble each other", the quantity behind dependence. |
| 45 | 48 | Effective sample size | Kolik nezávislé informace je v `r pocet_nadrzi` nádržích? | Unchanged; answers the section question of row 14 with a number. |
| 46 | 54 | Synthesis table | Čtyři způsoby, jak odpovědět na stejnou otázku | No longer optional. Reasons for the mixed model reduced to what the deck has shown: keeps every froglet, counts tanks, allows predictors that change within tanks (row 37). Unequal group sizes and partial pooling stay in the skripta. |
| 47 | 56 | Decision rule card (G9) | Zajímají nás konkrétní úrovně, nebo celý soubor možných úrovní? | Unchanged. |
| 48 | 57 | Small-group transfer | Pevný, nebo náhodný? Šest situací z biologie | Unchanged cards. |
| 49 | 59 | Section divider | Závěr | — |
| 50 | 60 | Silent write, then pair | Napište závěr o žabkách dvěma větami | Unchanged. |
| 51 | 61 | Spine answer (G1 callback) | Vylézají z vyschlých nádrží menší žabky? | Note drops the residual skew (no longer on a slide); keeps variance shares and confounding with tadpole density. |
| 52 | 62 | Section divider | Paralelní studie: larvy vážek v lesních a polních tůních | — |
| 53 | 63 | Design step 1 (G5) | Krok 1: Jakou otázku si položíme a co budeme měřit? | Unchanged. |
| 54 | 64 | Design step 2 (G6) | Krok 2: Kolik nezávislých odpovědí dá který návrh? | Uses the three questions of row 29 explicitly. |
| 55 | 65 | Design step 3 (G6) | Krok 3: Co se mění uvnitř tůní a dá se to využít? | Within-unit example now the fed tank halves (row 37), not the day of metamorphosis. |
| 56 | 66+67 | Design step 4 (G6) | Krok 4: Které faktory budou náhodné a jak zapíšeme model? | The two-random-factor formula; not fitted. |
| 57 | 68 | Design checklist (G6) | Sedm otázek před prvním měřením | Step references renumbered to four steps; questions 2–4 are the three questions of row 29. |
| 58 | 69 | Section divider | Shrnutí lekce | — |
| 59 | 70 | Key-ideas summary, detection first | Co si odnést | First bullet: before any model, ask whether the observations are independent; it is decided by how the data were collected and the level at which the predictor changes, not by the number of rows. Random-intercept bullet shortened. |
| 60 | 71 | Closing transfer to the GLM lesson | Co když nás nezajímá délka, ale přežití pulců? | Unchanged; it is a detection question in a new setting. |

Heading strip read as one narrative: title question; prediction; retrieval; outcomes; the experiment; how many independent answers (hierarchy, unit of replication, failed assumption, wider interval, pseudoreplication, more tanks not more froglets, crabs and knotweed); when observations are independent (three questions, six designs, data collection decides, one treated watershed); how to get tanks into the model (`NA`, same information, when a fixed tank works, tanks in general, layers, one froglet, R, SE vote, size and precision, tanks or froglets, independent information, four approaches, fixed or random rule and six situations); the conclusion; the parallel study in four steps and the checklist; the summary and the closing question. No row relies on a later concept; "blok" moves to row 37, before row 48 (card 3) and row 55.

### Knowledge-state ledger (changed blocks only)

Blocks 1–3 (rows 1–27) and the conclusion, parallel study and summary (rows 49–60) keep the ledger of the deck as built, with the changes in the notes above.

| Concept block | May assume before | Introduced or earned here | Must not assume yet | Evidence or experience |
|---|---|---|---|---|
| 3b — When observations are independent (28–33) | Block 3: hierarchy, unit of independent replication, pseudoreplication and its effect on SE; crab and knotweed averaging. | Three detection questions; judging independence in six new designs, three of them independent; independence depends on data collection and on the question; one treated unit per treatment cannot be rescued. | Fixed versus random factors; mixed models. | Rule card with froglet answers, six scenario cards in groups, contrasted card pairs, G10. |
| 4 — Getting tanks into the model (34–48) | Blocks 3 and 3b; multiple and categorical predictors; predictor correlation; population and sample; SD; `glm()` and `family` from the GLM lesson. | `NA` for drying with the tank as a factor; fixed factor; block; tanks as a sample; random factor and random effects; random intercept and mixed model in words and numbers; `glmmTMB()` and `(1 \| nadrz)`; fixed effect with tank-means-like SE; between-tank share; effective number of independent froglets; four approaches; fixed or random rule. | Symbolic notation, partial pooling, mixed-model diagnostics, R² (all skripta only); random slopes; likelihood-ratio tests. | Vote with code, two-panel output and grid, thought experiment, G4, layered figure, one-froglet decomposition, code, vote, output excerpts, effective-sample curve, synthesis table, G9, six situations. |

### Audits before approval

- Heading strip: read above; result headings (17, 23, 32, 36) follow a vote or evidence.
- Visible copy: the new headings (28–32, 34, 56) contain none of the banned sequencing words and no lesson codes.
- First use: "nezávislá pozorování" in row 20 before the drill; "blok" in row 37 before rows 48 and 55; "pevný faktor" in row 36 before row 47.
- Time: the drill (rows 29–32) takes about 10 min; removing 17 slides frees about 15 min.

### Open decisions for the author (each with a recommendation)

1. **Outcomes text.** Recommended: merge the first two outcomes in `_internal/osnova_lekci.md` into „Z toho, jak data vznikla, poznat, zda jsou pozorování nezávislá: pojmenovat hierarchii, určit, na které úrovni se mění zkoumaný prediktor, a určit jednotku nezávislé replikace“, keep pseudoreplication as the second, and align the skripta list (line 221) and row 7. The deck, skripta and course outline then match; this is a separate `_internal` commit.
2. **The six drill designs (rows 30–31).** Recommended: approve as listed. Three independent and three dependent designs, none repeating the fixed-or-random cards of row 48.
3. **Skripta.** Recommended: add the three questions and the six designs as one self-check box after „Proč jsme u krabů a křídlatky pracovali s průměry“, so students can practise again before the credit test; no other skripta change. It is a learning-materials change and needs its own approval.
4. **Mixed-model diagnostics (old 51).** Recommended: drop from the deck, with one sentence on row 43 pointing to the skripta; checking residuals is practised throughout the course, and here it does not serve the detection outcome.
5. **Where to build.** Recommended: in the same branch and PR (https://github.com/CUNI-NATUR-Biostatistics/L12/pull/6), still a draft; the quiz slides do not change, so the poll needs no new questions, only the usual sync render before merge.

### Decision and implementation (2026-12-09)

Ondřej Mottl approved the revision-4 story map and ledger on 2026-12-09 („Approved, go with all five recommendations“). Decisions as recommended: (1) the first two outcomes merged into one detection outcome in `_internal/osnova_lekci.md`, the skripta list and slide 7; (2) the six drill designs as listed; (3) one self-check box with the three questions and the six designs in the skripta, after „Proč jsme u krabů a křídlatky pracovali s průměry“; (4) mixed-model diagnostics dropped from the deck, with one sentence in the notes of the fixed-effect reveal; (5) built on the same branch and PR.

Implemented on 2026-12-09 in `Presentation/presentation.qmd` exactly as the rows above (60 slides): new section with rows 28–33, merged slides 36, 39, 40 and 56, removed slides 28, 34–36, 40–41 (folded into 39), 43, 49–53 and the two dividers; speaker notes changed as listed. The deck no longer sources the helper `nakreslit_tri_nadrze()`; nothing else used it, and its file was removed after the pull-request review of 2026-12-10. The quiz slides and their inputs are unchanged.

### Independent review of revision 4 and batch of fixes (2026-12-09)

A separate read-only `vision-corrector` subagent (Sonnet) reviewed the complete deck, the rendered PDF (60 slides), this revision and the skripta outcomes and self-check box. Verdict: the deck achieves the revised vision (detection is the spine, about 20 slides against 15 for the model; nothing relies on removed slides; no banned sequencing words; no overflow), but was not review-ready because of three findings. The authoring assistant checked those three against the deck; all held. 24 findings in all (3 high, 9 medium, 12 low); report kept outside the repository.

- H1: step 4 of the dragonfly study said forest and field ponds must be several *in each area*; a valid block design has one of each per area, and the trap is one unit per treatment in the whole study.
- H2: the SE vote offered „kolem 0,6 mm“ and „víc než 0,6 mm“ while the SE is 0,604 mm; both were true.
- H3: all three dependent drill designs had the predictor changing between groups; none had it changing within groups, so the rule was half-stated.

Ondřej Mottl decided on 2026-12-09: replace drill design 5 (soil sites) with a within-tree design („Replace design 5“), and apply the whole batch („Apply the whole batch“). Applied:

- H1 reworded („několik celkem, nejlépe v několika oblastech … jedna lesní a jedna polní tůň na celou studii“); H2 option D „víc než 1 mm“; H3 design 5 now 15 beeches with a sunlit and a shaded leaf (not independent; tree, 15; side changes within trees), with the slide-32 takeaway naming between- and within-group change.
- Drill headings „Situace 1–3“ and „Situace 4–6“; answers in plain text with the unit in orange; design 6 „vždy aspoň 10 m od sebe“ (clonal plants).
- Slide 44 states that a larger share means more similar froglets of one tank and less independent information per froglet; slide 46 gives the visible reason for the mixed model; slide 20 no longer defers to an unnamed model; slide 29 „naznačí“; slide 17 unit definition covers predictors in observational studies; slide 15 „plochy na jednom poli“ (block is named on 37); slide 56 grammar; slide 40 equation spacing; a hard-coded tank count in a note computed; layout of slides 39, 43 and 50; Hubbard Brook source footer from the Stage 1 dataset record.
- Skripta: the self-check box follows the deck (design 5, design 6 spacing, closing sentence), and the first outcome uses „jednotku nezávislé replikace“ as in the course outline.
- Left as they are (author's decision): the heading „Proč 16 nádrží nevydá za 485 žabek“, `REML = TRUE` explained in the notes only, unused columns in the `str()` output on slide 11.

A second read-only `vision-corrector` pass (Sonnet) on the changed slides confirmed the six designs (answers and unit counts; between-group, within-group and individual-level predictors all covered), the agreement of slides 30–32 with the skripta box, and every listed change except one. Applied, as completion of the approved items: the SE vote option B was also true for 0,604 mm and now reads „kolem 0,4 mm, uprostřed mezi oběma“ (computed); step 4 shows the two-random-factor formula `delka_larvy_mm ~ okoli + (1 | oblast) + (1 | tun)` promised in row 56; design 3 says „v různých lesích … v různých parcích“ (deck and skripta), so habitats are replicated; slide 20 „posoudíme ho u správného modelu“; step 4 wording; the two SDs on slide 44 rounded to one decimal; slide numbers in `Presentation/Materials/GENERATED_IMAGES.md`. Left for the author: a third panel on slide 32 contrasting designs 3 and 5, and the remaining empty space on slides 30–32, 40, 43, 44 and 50. Glossary check of the skripta change (Haiku, read-only): no high findings; the three medium links (hierarchicka-data, opakovana-mereni, prediktor) added.

### Independent review of the pull request and fixes (2026-12-10)

Two read-only reviewers (Opus, because the pull request changes more than 1500 lines) checked pull request #6 at `a0767ac`: one against its stated purpose, one against the course and user rules. Model numbers, the quiz (asset script, verifier, validator), the oak-data copy and the tank relabelling were confirmed. Applied, as the author asked on 2026-12-10:

- Dragonfly step 3 (deck slide 55, skripta study-design section and the planning table): only the sampling date is named as a predictor that changes within a pond. Larval size and stage were removed, because size is circular for a length response and stage lies on the path from habitat to length.
- `R/Functions/nakreslit_tri_nadrze.R` removed: neither the deck nor the skripta calls it (the skripta draws the three-tank figure inline).
- The comment on the one-froglet example no longer says that deck and skripta show the same tank (deck: a dried tank; skripta: N45, not dried).
- `R/render_pollslive_assets.R` sources `R/Functions/format_cz.R` instead of redefining `format_cz()`; the asset script and `R/verify_pollslive_assets.R` were rerun and the three images are unchanged (pinned hashes match).
- Illustration statuses in `Presentation/Materials/GENERATED_IMAGES.md` and the render line of the Stage 5 checklist brought up to date.

Standing practices: `Rscript R/check_prior_practices.R L12` from `_internal` on 2026-12-10: 38 applied, 4 missing, all four in `Presentation/presentation.qmd` and all four applied in `Learning_materials/skripta.qmd`.

- `plot_residual_histogram`: omitted with reason. Revision-4 decision (4) moved model diagnostics to the skripta; the deck keeps the residual plots that test independence (residuals against fitted values and residuals by tank), and the skripta shows the histogram.
- `plot_residual_qq`: omitted with reason, as above; the skripta shows the Q-Q plot.
- `check_influential_observations`: omitted with reason, as above; the skripta box „Doplňující: nestojí závěr na jediné nádrži?“ gives Cook's distance of the tank-means model and shows that the conclusion does not change.
- `consider_interaction`: false positive. The trigger is the fixed-tank model `delka_tela_mm ~ nadrz + vyschnuti`, in which drying is constant within each tank, so an interaction of tank and drying cannot be estimated; the deck shows this model only to explain the `NA`.

## PollsLive retrieval quiz for L12: retrieving the GLM lesson (approved 2026-12-09)

Replaces the L10 quiz that moved to L11 with the lesson swap. Approval: Ondřej Mottl approved the integration map and the three exact questions below as written on 2026-12-09 („Approved as written, build the quiz“); the October approval covered the L10 questions only.

Implementation (2026-12-09):

- `pollslive/quiz.json` rewritten (L12, retrieves L11, lecture date 2027-01-04; key A–D–B). Two typographic changes against the approved text: code is written without Markdown backticks, because PollsLive shows plain text (as the October quiz did), and the space before „%“ is non-breaking, so a number and its sign stay on one line.
- `data/ochmet_duby.csv` copied byte for byte from L11 `main` (SHA-256 `a930455340957c4d91644df3cf0945a2536374518dc958a22e6e69af997dc7f1`, the value pinned in the L11 README); its section in `data/README.md` replaces the Galápagos section; `data/druhy_galapagy.csv` and the three `l10-*.png` removed.
- `R/render_pollslive_assets.R` refits the two L11 models from the copy, stops unless every number used in the questions, explanations and alt texts is reproduced (counts 919, 58, 17, 12, 5, 1, 1, 2; thickest stem 48 cm; probabilities and intervals; multiplier 1,163 and 1,139–1,188), and draws `l11-pocet-keru-ochmetu.png`, `l11-pravdepodobnost-napadeni.png` and `l11-nasobek-poissonova-modelu.png`. The console image prints R's default output, identical to the L11 slide. `R/verify_pollslive_assets.R` pins the three hashes.

Checked at the first build: `Rscript R/render_pollslive_assets.R` (all checks pass), `Rscript R/verify_pollslive_assets.R` exit 0, `node pollslive/validate.mjs` passes, `Rscript R/render_presentation.R` offline exit 0 (71 slides, the same 13 warnings), slides 3–6 checked by eye in screenshots. The first synchronised render followed on 2026-12-09 from source SHA `3e3a254` (PollsLive poll created; `generated/receipt.json`: published, voting closed, results not public). The independent review and the batch of fixes that followed are recorded below; the questions in "Exact questions" are the text after that batch.

### Independent review of the quiz and batch of fixes (2026-12-09)

A separate read-only `vision-corrector` subagent reviewed the quiz block (slides 3–6, `quiz.json`, the three images, the asset and verification scripts, the data section) at head `3e3a254`. It recomputed every number from the CSV, confirmed that each question reads an artefact taught in L11, and confirmed the answer balance. No high findings; three medium and six low. The authoring assistant checked each finding against the files and a recomputation from the data (50 cm gives 82,8 %, 60 cm gives 96,3 %, the logistic curve is steepest at 40,6 cm, 12 stems have 40 cm or more); all held.

- M1: the Q3 image title "Násobek očekávaného počtu ochmetů" gave the answer away.
- M2: Q2 option B (50 cm, about 80 %) was numerically what the model returns (82,8 %), only 2 cm beyond the thickest stem, and the 48 cm limit was not in the evidence.
- M3: the evidence images were small on the slide, and the Q3 console text was not readable at projector distance.
- L1: Q2 option D ("u tlustších kmenů víc než u tenkých") over-generalised; above about 41 cm the increments shrink again.
- L2: the derived numbers in the explanations (11 and 33 percentage points, 4,8krát and 3,3krát, 16 %) were not asserted by the asset script.
- L3: the correct Q3 option was 40 characters longer than the others.
- L4: the ellipsis in Q1 option A wrapped alone onto a third line; minor wording points.
- L5: the Q1 alt text left out the counts for 1–7 shrubs.
- L6: this record still said the sync render was not done; `_pollslive/pollslive/course-map-2026-27.md` still describes the pre-swap L11/L12 rows (outside this repository, to fix separately).

Ondřej Mottl approved the batch on 2026-12-09 („Approved as written, apply the batch“). Applied:

- Q3 image: neutral title "Výstup Poissonova modelu" (no model call; the stem already names the model), console output in one column, larger text.
- Q2 option B: „Kmen o průměru 60 cm bude napaden téměř jistě, protože křivka dál stoupá.“ (option ID `sedesat-cm-temer-jiste`); end of the explanation: „…a za nejtlustší kmen v datech (48 cm) model spolehlivě nepredikuje.“
- Q2 option D: „Stejných 10 cm navíc zvýší pravděpodobnost napadení mezi 30 a 40 cm víc než mezi 20 a 30 cm.“
- Q3 option B: „Na kmeni tlustším o 1 cm čekáme asi o 16 % víc keřů ochmetu.“ („stejně u tenkého i tlustého kmene“ stays in the explanation).
- Wide, low image canvases (10,5 × 3,4 in, 160 dpi), so the shared quiz CSS (maximum height 235 px) shows them larger; larger text in all three images; Q1 alt text with all counts; non-breaking space before „…“ in Q1 option A.
- `R/render_pollslive_assets.R` also stops unless the explanation numbers hold: increments 11 and 33 percentage points, table ratios 4,8 and 3,3, multiplier 16 %, model probability above 95 % at 60 cm, and the thickest stem below 60 cm.

The key stays A–D–B. Checked after the batch: the asset script (all checks pass), `Rscript R/verify_pollslive_assets.R` exit 0 with the new hashes (also in the `quiz.json` provenance), `node pollslive/validate.mjs` passes, offline render exit 0, slides 4–6 checked by eye in screenshots. The Q3 console text now reads at slide size; its size is limited by the shared 235 px evidence height, not by the image. Re-synchronised on 2026-12-09 from source SHA `3c90cb9` (the same poll, updated; `generated/receipt.json`: published, voting closed, results not public); render exit 0. PDF pages 3–6 (collection slide and the three static quiz pages) checked by eye: complete and readable. In the PDF answer box, the text after the „Správná odpověď“ label starts with a stray colon; L10 and L11 show the same, so it comes from the shared quiz styling, not from this lesson.

After the independent review of the pull request (two read-only reviewers, 2026-12-09), Ondřej Mottl approved on 2026-12-09 („Apply the fixes including predikce wording, then re-sync“): Q2 now uses the course term for prediction (`terminology.md`: „predikce“, not „předpověď“). The stem reads „Logistický model predikoval pravděpodobnost napadení kmene ochmetem pro tři průměry kmene. Co z tabulky plyne?“ and the explanation ends „…model spolehlivě nepredikuje.“ The key stays A–D–B; the images are unchanged. In the same round, the poll identity was removed from this record (poll identity stays outside Git), and the decision list below names the approval of the GLM quiz.

### Integration map

- Position unchanged: the include stays after the hook (slide 2) and before "Výsledky učení" (slide 7); it generates slides 3–6 (collection slide, three questions). No other slide changes. The speaker note on "Žabky v nádržích, nádrže v pokusu" (slide 15) already bridges to the open question that closed the GLM lesson (stems of one oak), so the quiz itself stays on GLM reading skills.
- `pollslive/quiz.json`: `lesson` L12, `retrievesLesson` L11, `lectureDate` 2027-01-04, new question and option IDs.
- Evidence, reproduced in this repository from the CC0 data of the GLM lesson (Matula et al. 2015, Dryad): a copy of `L11/data/ochmet_duby.csv` in `data/` with its README section (provenance, licence, SHA-256 pinned to the L11 file); `R/render_pollslive_assets.R` draws three `l11-*.png` images; `R/verify_pollslive_assets.R` pins their hashes.
- Removed: `pollslive/assets/l10-*.png`, `data/druhy_galapagy.csv` and its README section "Galapágy z předchozí lekce".
- Activation stays a separate `_pollslive` step after the lesson PR is merged.

### Exact questions

Each question reads an artefact that the GLM lecture showed. Values are from the L11 skripta and deck on `main`.

#### 1. Which model for the number of mistletoe shrubs? (correct A)

- Evidence: the L11 bar chart "Počet kmenů podle počtu keřů ochmetu na kmeni" (919 stems with 0 shrubs, then 58, 17, 12, 5, 1, 1, 2 stems with 1–7 shrubs), as on the L11 slide "Na většině kmenů neroste žádný ochmet".
- Alt text: „Sloupcový graf počtu kmenů dubu podle počtu keřů ochmetu na kmeni: 919 kmenů bez ochmetu a 58, 17, 12, 5, 1, 1 a 2 kmeny s jedním až sedmi keři.“
- Stem: „Graf ukazuje, kolik kmenů dubu nese 0, 1, 2, … keřů ochmetu. Jaký model zvolíte pro počet keřů na kmeni podle průměru kmene?“
- A ✓ „Poissonův model, `glm(..., family = poisson)`: počet nabývá jen hodnot 0, 1, 2, …“
- B „Lineární model `lm()`: počet keřů je číslo, takže stačí přímka.“ (count treated as a measurement)
- C „Logistický model, `family = binomial`: většina kmenů má nulu.“ (many zeros read as a yes/no response)
- D „Lineární model pro logaritmus počtu, jako u ostrovů v lekci o tvaru rozdělení.“ (the island habit; log(0) is undefined)
- Explanation: „Počet keřů je početní odezva, proto Poissonův model s logaritmem jako link funkcí. Přímka by u tenkých kmenů odhadla záporné počty, logaritmus nuly nejde spočítat a logistický model by počet zúžil na ano/ne.“

#### 2. Reading predicted probabilities of infection (correct D)

- Evidence: the L11 table "Predikovaná pravděpodobnost napadení pro tři průměry kmene" (20 cm: 3,0 %, 95% interval 1,8–4,3 %; 30 cm: 14,4 %, 11,6–17,1 %; 40 cm: 47,3 %, 35,7–59,0 %), as on the L11 slides with the three predictions and "Stejných 10 cm, jiný přírůstek pravděpodobnosti".
- Alt text: „Tabulka se třemi řádky: průměr kmene 20, 30 a 40 cm, predikovaná pravděpodobnost napadení 3,0 %, 14,4 % a 47,3 % a 95% intervaly spolehlivosti 1,8–4,3 %, 11,6–17,1 % a 35,7–59,0 %.“
- Stem: „Logistický model predikoval pravděpodobnost napadení kmene ochmetem pro tři průměry kmene. Co z tabulky plyne?“
- A „Každých 10 cm průměru zvýší pravděpodobnost napadení o stejný počet procentních bodů.“ (straight-line reading)
- B „Kmen o průměru 60 cm bude napaden téměř jistě, protože křivka dál stoupá.“ (extrapolation beyond the thickest stem, 48 cm, as on the L11 extrapolation slide)
- C „Každých 10 cm průměru vynásobí pravděpodobnost napadení stejným číslem.“ (Poisson multiplier carried over to probabilities)
- D ✓ „Stejných 10 cm navíc zvýší pravděpodobnost napadení mezi 30 a 40 cm víc než mezi 20 a 30 cm.“
- Explanation: „Mezi 20 a 30 cm vzroste pravděpodobnost asi o 11 procentních bodů, mezi 30 a 40 cm asi o 33. Logistická křivka je v různých místech různě strmá; násobky se také liší (4,8krát, pak 3,3krát) a za nejtlustší kmen v datech (48 cm) model spolehlivě nepredikuje.“

#### 3. Reading `exp()` of a Poisson coefficient (correct B)

- Evidence: the L11 console output of `exp(x = coef(object = mod_pocet))` and `exp(x = confint(object = mod_pocet))` (row `dbh_cm`: 1.163243259; interval 1.138540415 to 1.188261614), as on the L11 slide "O kolik procent víc ochmetů čekáme na kmeni tlustším o 1 cm?".
- Alt text: „Výstup R: exp(coef) Poissonova modelu počtu keřů ochmetu podle průměru kmene, v řádku dbh_cm 1,163; exp(confint) v řádku dbh_cm od 1,139 do 1,188.“
- Stem: „Výstup Poissonova modelu počtu keřů ochmetu podle průměru kmene (`dbh_cm`, v cm). Co znamená hodnota 1,163 v řádku `dbh_cm`?“
- A „Na kmeni tlustším o 1 cm roste v průměru o 1,163 keře ochmetu víc.“ (additive reading)
- B ✓ „Na kmeni tlustším o 1 cm čekáme asi o 16 % víc keřů ochmetu.“
- C „Kmen tlustší o 1 cm bude napaden s pravděpodobností o 16 % vyšší.“ (count model read as a probability)
- D „Na kmeni o průměru 1 cm čekáme 1,163 keře ochmetu.“ (row read as a prediction at 1 cm)
- Explanation: „`exp(sklon)` je násobek očekávaného počtu: každý centimetr navíc znásobí očekávaný počet asi 1,163krát, tedy o 16 %, a to stejně u tenkého i tlustého kmene. S 95% spolehlivostí leží násobek mezi 1,139 a 1,188.“

### Correct-answer balance

Key A–D–B. Four-option retrieval quizzes L02–L11 on `main` give A 8, B 7, C 8, D 7 (30 questions). With A–D–B: A 9, B 8, C 8, D 8 (33), counts within one. Per question after adding: Q1 A 3, B 2, C 3, D 3; Q2 A 3, B 3, C 2, D 3; Q3 A 3, B 3, C 3, D 2. The key uses three distinct positions and repeats no earlier lesson's key. No evidence image carries option letters.

### Retrieval-block knowledge state

| Block | May assume before | Retrieved here | Must not assume yet | Evidence |
|---|---|---|---|---|
| Slides 3–6 | GLM lesson outcomes: response types and their distributions, `glm()` with `family`, predicted probabilities with intervals, `exp(sklon)` as a multiplier, predictions only within the data. | Choosing a model by response type; reading probabilities on a logistic curve; reading a Poisson coefficient as a multiplier. | Any hierarchy vocabulary or the froglet data. | Three L11 artefacts reproduced from the CC0 oak data. |

## Visual workflow checks

- Story map completed and explicitly human-approved before full slide copy: [x] (Ondřej Mottl, 2026-10-22, revision 2)
- Text-light slides (no dense walls): [ ]
- Staged reveal via fragments/incremental: [ ]
- Figures generated locally near slide blocks: [ ]
- Immediate interpretation after key visuals: [x] (deck as built, 2026-12-09: each evidence reveal is followed by its explanation or interpretation, for example 23, 31–32, 35–36, 46–47, 52–53)
- Interaction cadence present: [ ]

## Slide-role rhythm

Slide numbers of the deck as built (2026-12-09, 71 slides), before revision 4; the 60-slide deck of revision 4 is described in its story map above.

- Main interaction slide form used: prediction votes on equal cards (2, 16, 22, 30, 34, 45, 52), one blank-heading MCQ (25), quick hall questions (11, 27, 38, 47, 58), pair prompts beside figures or code (12, 13, 19, 49, 50, 51), small-group classification (57), silent write (60), pair planning questions (63–67, 71).
- Main evidence reveal form used: same data, new layer (13, 19, 39–41), code plus output excerpt (11, 18, 21, 31, 46, 47), two-panel figure (35), comparison table and interval plot (23), figure reveals (48, 49, 50, 52).
- Main interpretation form used: contrasted panels (17, 36), graph plus takeaway (24, 26, 38), rule boxes (20, 32, 56, 68), the spine card (28), result boxes (46, 61).
- Where the bridge to the next concept happens: 28 (to the fixed factor), 36 (to the random intercept), 54 (to the fixed-versus-random decision), 61 (to the parallel study), 71 (back to the GLM lesson: a yes/no response with the same random term).

## Stage 5 - Human review gate

- Finished slide headings compared with the story map: [x] (2026-12-09, "Deck as built" above; revision 4 compared row by row by the independent review, 2026-12-09)
- Heading-strip, visible-copy, and first-use audits completed: [x] (2026-12-09; read-aloud pass left for the author)
- Lesson-vision review completed: [x] (independent `vision-corrector` review, 2026-12-09, above; revision 4: full review and a second pass on the changed slides, 2026-12-09)
- Human review completed: [x] (Ondřej Mottl, 2026-12-09, Stage 5 read of the revision-4 deck as phone sheets of the render of 21:40)
- Credible findings resolved: [x] (both independent passes and the glossary check; the remaining layout points and the optional third panel on slide 32 were left as they are by the author's approval)
- Presentation rendered and checked: [x] (2026-12-09: revision 4 offline render exit 0, 60 slides, changed slides checked in PDF pages; 2026-12-10: synchronised render with PollsLive from the pushed head `448293f`, exit 0, 60 slides, repeated after the pull-request review fixes)
- Reviewer decision: approved (Ondřej Mottl, 2026-12-09: „I approve“)

## Decision

- [x] Slides ready for review (approved by Ondřej Mottl, 2026-12-09)
- [x] Story-map status is `complete`
- [x] Human story-map approval is `approved` and recorded (Ondřej Mottl, 2026-10-22)
- [x] Revision 4 story map (detection of non-independence as the spine) approved and recorded (Ondřej Mottl, 2026-12-09, with all five open decisions as recommended)
- [x] PollsLive integration map and exact questions approved and recorded (Ondřej Mottl, 2026-12-09, GLM quiz; the approval of 2026-10-22 covered the L10 quiz, which moved to L11)
- [x] Generated illustration plan (T, G1–G6) approved (Ondřej Mottl, 2026-10-22)
- [ ] Diff contains only Stages 4-5 sources, records, and corresponding outputs
- [ ] Presentation PR ready to merge
- Notes:

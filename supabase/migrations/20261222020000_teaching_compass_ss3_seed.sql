-- Teaching Compass SS3 seed: 18 union subjects, 180 weeks.
insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name) values ('ss3', 'SS3', 'SS3 Curriculum', 16, '2nd Term') on conflict (class_key) do update set display_name = excluded.display_name, curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'english-studies', 'English Studies', 'english', 1, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- SS1–SS3 First Term assumed covered; recap lines only. Diagnose before reteaching.\n- WAEC/NECO paper numbering, timing, essay length, summary sentence limits and oral format change by body/year — confirm current syllabus before printing timings/marks as fact. Timings/marks below are practice guidance only.\n- Literature (Week 6) is unseen-analysis preparation; it does not replace prescribed WAEC/NECO Literature-in-English texts/editions for the cycle, and literature is a separate SSCE subject where offered.\n- Oral: assess intelligible contrast, stress and intonation in Nigerian English, not foreign-accent imitation.\n- Topic order/ceilings are an MOA scaffold; re-check school''s approved NERDC document/textbook before printing."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Critical reading: argument, bias, implied meaning; summary synthesis', '["1", "Critical reading: argument, bias, implied meaning; summary synthesis", "Reading"]'::jsonb, '### Week 1 — Critical reading and summary synthesis
- Claim/evidence/reasoning; bias and loaded language; implied meaning; synthesising two short texts; summary of an argument in own words.', '**Meaning.** Critical reading asks not only *what* a writer says but *how* the writer tries to make the reader believe it. An **argument** is a claim supported by evidence and reasoning. **Bias** is a one-sided slant shown by selection of facts, loaded words, or unfair generalisation. **Implied meaning** is what is suggested without being stated directly.

| Element | Question to ask | Signal words |
|---|---|---|
| Claim | What does the writer want me to accept? | should, must, clearly, in fact |
| Evidence | What facts/examples are offered? | figures, for example, research shows |
| Reasoning | How does evidence support claim? | therefore, this proves, as a result |
| Counter-argument | What opposite view is admitted/attacked? | critics argue, however, admittedly |
| Tone/attitude | How does writer feel about subject/reader? | unfortunately, wisely, foolishly |

**Loaded language.** Neutral: "The council changed the market hours." Loaded: "The council recklessly ruined traders'' livelihoods." *Recklessly* and *ruined* judge before evidence is given. In comprehension, vocabulary-in-context answers must fit the writer''s attitude, not merely a dictionary meaning.

**Worked example (original passage).** "Every rainy season, the footbridge at Ilu-Odo disappears under brown water, and children who once crossed in five minutes now walk forty minutes round by the motor park. The council calls the bridge ''a minor seasonal inconvenience''. For a pupil who arrives soaked and late three days a week, there is nothing minor about it." Claim: bridge problem is serious. Evidence: five minutes becomes forty; soaked/late three days weekly. Attitude: critical of council; ironic quotation of "minor seasonal inconvenience". Inference: writer wants repair/replacement, though not stated in these lines — inference must stay tied to evidence, never invent a named contractor or cost.

**Synthesis.** To synthesise two texts: (1) state each writer''s main point in one clause; (2) mark agreement, disagreement, or different aspect; (3) write a combined sentence using *both/whereas/while*. Example: Text A praises school farms for teaching enterprise; Text B warns farms fail without water and supervision. Synthesis: "Both writers see value in school farms, but A stresses enterprise skills whereas B stresses conditions for success."

**Summary of an argument.** Keep claim + main reasons; drop examples, repetition, rhetorical questions. Paraphrase: change structure, not only synonyms. One sentence per point where instructed; count sentences before submitting. A summary that copies a striking phrase word-for-word earns little: examiners reward selection and own words.

**Summary points**
- Separate claim, evidence, reasoning, tone.
- Loaded words reveal bias; inference needs textual support.
- Synthesis compares; summary condenses without opinion.

**Practice exercises**
1. Identify loaded words: "The lazy officials finally dragged themselves to inspect the road." 2. State claim/evidence: "School libraries should open at break; pupils surveyed said they had nowhere quiet to revise." 3. Synthesise: A: "Phones help research." B: "Phones distract in lessons."
**Answers:** 1. *lazy, dragged* — judgement without evidence. 2. Claim: open at break; evidence: survey/revision need. 3. Both see phones as powerful tools, but A stresses research benefit while B stresses lesson distraction; control, not mere presence, is the issue (any accurate synthesis).'),
(2, 'Advanced sentence architecture: nominalisation, clefts, ellipsis, participle clauses', '["2", "Advanced sentence architecture: nominalisation, clefts, ellipsis, participle clauses", "Lexis and Structure"]'::jsonb, '### Week 2 — Advanced sentence architecture
- Nominalisation; it-/what-clefts; ellipsis and substitution; participle/adverbial clauses; dangling modifiers.', '**Meaning.** Final-year structure rewards control of emphasis and economy: saying the same content with focus where you want it.

**Nominalisation** turns a verb/adjective into a noun, making writing formal and dense: *decide → decision; fail → failure; important → importance*. "The council decided to repair the bridge" → "The council''s decision to repair the bridge…" Overuse makes writing heavy; use it in formal/expository prose, not lively narrative.

**Cleft sentences** split a sentence to emphasise one part. It-cleft: "It was the rain that delayed us" (emphasis: rain, not traffic). What-cleft: "What delayed us was the rain." Structure traps: after *It was…* use *that/who*, not *which* for people in careful style; verb agrees with clefted subject: "It is the pupils who **are** responsible."

**Ellipsis and substitution** omit/replace repeated material: "Ada can swim, and Bola can too" (ellipsis of *swim*); "I need a ruler; lend me **one**" (substitution). *So/do so*: "He promised to help and did so." Errors arise when omitted material cannot be recovered: "She is taller than me is" is wrong.

**Participle clauses** compress adverbial clauses when subjects match: "Walking to school, Tunde saw…" (= while he was walking). "Having finished the test, she checked her work" (earlier action). **Dangling modifier:** "Walking to school, the rain soaked Tunde" — rain was not walking. Repair: "Walking to school, Tunde was soaked by the rain."

| Device | Effect | Watch out |
|---|---|---|
| Nominalisation | Formal, abstract | Don''t bury the actor completely |
| Cleft | Emphasis/focus | Agreement after *who/that* |
| Ellipsis | Economy | Omitted words must be recoverable |
| Participle clause | Compression, variety | Same subject both parts |

**Worked transformation.** Plain: "Because the library had no light, pupils could not revise, so the principal bought a generator." Nominalised/cleft: "The absence of light prevented revision; it was this problem that led the principal to buy a generator." Meaning preserved, emphasis sharpened.

**Summary points**
- Choose structure for emphasis, not decoration.
- Check subject identity in participle clauses.
- Formal density must remain clear.

**Practice exercises**
1. Nominalise: "They failed to attend." 2. Cleft emphasising *Ada*: "Ada won the prize." 3. Correct dangling: "Opening the book, the page tore." 4. Ellipsis: complete "He likes rice, and she ___ too."
**Answers:** 1. Their failure to attend… 2. It was Ada who won the prize. 3. Opening the book, she tore the page / As she opened the book, the page tore. 4. does.'),
(3, 'Essay mastery under time: planning, register, editing across types', '["3", "Essay mastery under time: planning, register, editing across types", "Writing"]'::jsonb, '### Week 3 — Essay mastery under time
- Five-minute plan; thesis and topic sentences; register control; narrative/descriptive/argumentative/expository switching; final edit.', '**Meaning.** At SS3 the essay is won in the plan and the final five minutes. Content without organisation reads as a list; organisation without development reads as an outline.

**Five-minute plan.** (1) Underline task words: type, audience, topic, stance. (2) Thesis in one sentence. (3) Three/four points, each with one example. (4) Opening hook and closing line decided before writing. (5) Leave final minutes to edit concord, tense, punctuation, paragraphing.

| Type | Thesis/aim | Development | Fatal error |
|---|---|---|---|
| Narrative | Story with turning point | Scene, dialogue, suspense | Summary of years, no climax |
| Descriptive | Dominant impression | Sensory detail, spatial order | List of objects, no mood |
| Argumentative | Clear stance | Reasons, rebuttal, conclusion | Sitting on fence throughout |
| Expository | Explain how/why | Definition, steps, examples | Opinion without explanation |
| Speech/article | Address audience/readers | Signposting, direct appeal | No audience awareness |

**Topic sentences.** Each paragraph opens with its point: "A second reason is cost." Then evidence, then link back to thesis. Examiners scan topic sentences to map your argument; make the map visible.

**Register switching.** Same content, three registers: Informal: "Kids can''t revise when there''s no light." Formal essay: "Pupils cannot revise effectively without lighting." Official: "The absence of lighting impedes evening revision." Contractions, slang and second-person chat belong only where type/audience permit (speech may address audience directly; official letter may not chat).

**Worked mini-plan.** Topic: "School farms should be compulsory." Stance: agree with conditions. Points: enterprise skills (poultry records); science in practice (soil testing); food/cost (vegetables for kitchen); rebuttal: time/water — timetable slot + borehole rota. Conclusion: compulsory where water/supervision exist. This plan already contains rebuttal — the mark-earning move.

**Editing checklist.** Verb agreement; tense consistency in narrative (past unless dialogue/flashback signalled); pronoun reference clear; every paragraph one idea; conclusion answers title, introduces no new point.

**Summary points**
- Plan points + examples + rebuttal before writing.
- Topic sentences map the essay.
- Reserve editing time; it is part of writing, not extra.

**Practice exercises**
1. Write thesis + three points for "Mobile phones should be banned in school." 2. Rewrite formally: "You can''t learn anything when you''re hungry." 3. Name fatal error: argumentative essay ending "both sides are equally right, so I have no view."
**Answers (sample):** 1. Ban during lessons: distraction, examination malpractice, theft/conflict; rebuttal research use → supervised ICT periods. 2. Learning is impaired by hunger / Pupils learn poorly when hungry. 3. No stance; argumentative writing must commit (discursive may balance, then still conclude).'),
(4, 'Objective mastery: function words, prepositions, concord/tense/conditional traps', '["4", "Objective mastery: function words, prepositions, concord/tense/conditional traps", "Lexis and Structure"]'::jsonb, '### Week 4 — Objective mastery
- Prepositional collocation; phrasal-verb particles; concord with complex subjects; tense sequence; conditional/modal traps; nearest-meaning items.', '**Meaning.** Objective items test precision under speed. Most distractors are *nearly* right: right meaning, wrong collocation; right verb, wrong particle.

**Prepositional collocation** must be learnt as chunks: *depend on, consist of, insist on, accuse of, congratulate on, prevent from, capable of, different from, married to, good at*. Verb + particle changes meaning: *put off* (postpone), *put up with* (tolerate), *look into* (investigate), *look up to* (respect), *take after* (resemble), *take over* (assume control).

**Complex concord.** Ignore intervening phrases: "The quality of the mangoes **is** good." *Each/everybody/neither* singular. "A number of pupils **were** present" but "The number of pupils **was** forty." Proximity with *either…or*: verb agrees with nearer subject.

**Tense sequence traps.** *By the time we arrived, the match **had started**.* *Since* + past point → present perfect: "I have known her since 2022." *For* + duration. Conditional trap: "If I **had known**, I would have come" (third); "If I **were** you…" (second, *were* for all persons in careful style).

**Nearest in meaning.** Read whole sentence; substitute each option; choose the one preserving meaning *and* grammar. "The principal **condoned** the lateness" = overlooked/tolerated, not condemned (opposite trap by sound).

**Elimination method.** (1) Predict answer before options. (2) Cross out grammatically impossible. (3) Cross out meaning opposites. (4) Choose collocation that native usage fixes. Never leave blanks; a reasoned guess beats empty.

| Trap family | Example | Correct |
|---|---|---|
| Sound-alike | condone/condemn | condone = tolerate |
| Particle | look into/up to | investigate / respect |
| Intervening phrase | quality of mangoes | is |
| a/the number | a number of pupils | were |

**Summary points**
- Learn collocations as units.
- Predict, eliminate, then choose.
- Grammar and meaning must both fit.

**Practice exercises**
1. She is capable ___ doing it. (of/for/to) 2. The list of names ___ on the board. (is/are) 3. If he had studied, he ___ passed. (would have/will have) 4. Nearest: "reluctant" — unwilling/eager/careless.
**Answers:** 1. of 2. is 3. would have 4. unwilling.'),
(5, 'Oral mastery: sound contrasts, word-stress patterns, discourse intonation', '["5", "Oral mastery: sound contrasts, word-stress patterns, discourse intonation", "Listening and Speaking"]'::jsonb, '### Week 5 — Oral mastery
- Vowel/consonant minimal contrasts; stress shift in word families; sentence stress and given/new information; intonation in attitude.', '**Meaning.** Oral examination tests whether contrasts are heard and produced intelligibly. Minimal pairs differ by one sound: *ship/sheep* /ɪ/–/iː/, *full/fool* /ʊ/–/uː/, *bat/bet* /æ/–/e/, *thin/tin* /θ/–/t/, *this/dis* is not a standard pair — /ð/ in *this, mother, breathe* vs /d/. Final consonants matter: *test* /test/ must not lose /t/ where contrast is tested; clusters in *asked* /ɑːskt/ need practice slowly then at speed.

| Contrast | Pair | Tip |
|---|---|---|
| /ɪ/–/iː/ | sit/seat | short relaxed vs long tense |
| /ʊ/–/uː/ | pull/pool | short vs long |
| /æ/–/e/ | bad/bed | jaw more open for /æ/ |
| /θ/–/ð/ | thin/this | voiceless vs voiced, tongue at teeth |
| /s/–/z/ | bus/buzz | voice on for /z/ |
| /tʃ/–/ʃ/ | chair/share | stop+ friction vs friction only |

**Word-stress families.** *PHOtograph, phoTOgraphy, photoGRAphic* — stress moves as suffixes add. Noun/verb pairs: *REcord* (noun) / *reCORD* (verb); *PREsent/present*. Stress the wrong syllable and a listener may hear a different word.

**Sentence stress and information.** New/important words carry stress; given words weaken. "I said **blue** pen, not black" (contrast). Weak forms: *a, the, of, to, and* reduce in fluent speech — "a cup of tea" /ə kʌp əv tiː/. Producing every word with equal force sounds unnatural and can obscure meaning.

**Intonation.** Falling tone: statements, wh-questions, commands. Rising: yes/no questions, lists unfinished, polite checking. Fall-rise: reservation — "It''s good↘↗, but…" Tag questions: falling tag seeks agreement ("It''s hot, isn''t it↘"), rising tag asks genuinely.

**Drill method.** Hear → identify (which word?) → produce in phrase → produce in sentence. Record on phone where permitted; compare contrast, not accent.

**Summary points**
- One sound can change meaning; train pairs.
- Stress moves in word families; mark it when learning vocabulary.
- Intonation carries attitude; match tone to intention.

**Practice exercises**
1. Which word has /θ/: this/thin/mother? 2. Stress: photograph/photography. 3. Choose tone: genuine yes/no question. 4. Pair for /ʃ/: chair/share — which is /ʃ/?
**Answers:** 1. thin 2. PHOtograph, phoTOgraphy 3. rising 4. share.'),
(6, 'Comparative unseen literature: poetry, prose, drama', '["6", "Comparative unseen literature: poetry, prose, drama", "Literature"]'::jsonb, '### Week 6 — Comparative unseen literature
- Comparing theme, voice, imagery, structure across two short original extracts; drama subtext; evidence-based judgement.', '**Meaning.** Unseen analysis rewards evidence: quote a word/phrase, name the device, explain its effect, link to theme. Comparison adds a judgement: how two writers treat a shared concern differently.

**Original Extract A (poem).** "The well remembers every bucket, / every dry-season prayer. / When the rope sings against the stone, / the village drinks its history." Devices: personification (well remembers), metaphor (drinks its history), auditory image (rope sings). Theme: water as communal memory.

**Original Extract B (prose).** "Ngozi lowered the bucket and counted the seconds until it struck water. Twelve. Last year it had been eight. She said nothing; the queue behind her was already long, and fear, she had learned, spreads faster than news." Devices: precise detail (twelve/eight seconds), short sentence, simile-like comparison (fear spreads faster than news). Theme: scarcity and quiet anxiety.

**Comparison.** Both use the well to explore community survival. A is celebratory and collective ("the village"), B is anxious and individual (Ngozi counting, silent). A''s imagery is musical/historical; B''s is numerical, measuring decline. Judgement: together they show heritage as both pride and warning.

**Drama subtext.** What a character says vs means: "Fine. Do as you like." spoken while turning away signals hurt/anger, not agreement. Stage directions, pauses, and who interrupts whom are evidence.

| Move | Sentence starter |
|---|---|
| Point | Both writers present… |
| Evidence | In A, "…" suggests… |
| Device/effect | The personification makes… |
| Contrast | Whereas B… |
| Judgement | Overall, A celebrates while B warns… |

**Summary points**
- Quote briefly; explain effect; never retell plot only.
- Compare theme, voice, imagery, structure.
- End with a judgement supported by both texts.

**Practice exercises**
1. Device in "the well remembers"? 2. Effect of "Twelve. Last year… eight." 3. One-sentence comparison of tone A/B.
**Answers:** 1. Personification. 2. Short precise sentences measure falling water, creating anxiety. 3. A is communal/celebratory, B individual/anxious (sample).'),
(7, 'Workplace formal writing: memo, minutes, proposal, review', '["7", "Workplace formal writing: memo, minutes, proposal, review", "Writing"]'::jsonb, '### Week 7 — Workplace formal writing
- Memo, minutes, proposal, book/film review: format, tone, action points, recommendation.', '**Meaning.** Memo, minutes, proposal and review test format + purpose. Content in wrong format loses marks before ideas are read.

**Memo.** Heading: TO / FROM / DATE / SUBJECT. Body: purpose in first line, details, action required with deadline. No salutation/complimentary close of a letter. Example subject: "Subject: Repair of SS3 Classroom Fan — Action by Friday".

**Minutes.** Heading: meeting, date, venue, chair, attendance/apologies. Items numbered; decisions recorded as "It was agreed that…"; action column: who does what by when. Minutes record decisions, not every speech. Past tense, third person, no opinion of secretary.

**Proposal.** Title, background/problem, objectives, plan/activities, budget outline, expected benefits, conclusion/recommendation. Persuade with feasibility: who, what, when, cost, risk control. Vague promises ("it will be wonderful") earn little; specific steps earn marks.

**Review.** Title/author, brief summary without spoiling ending, evaluation of strengths/weaknesses with examples, audience recommendation. Distinguish summary (what happens) from judgement (how well it works).

| Document | Purpose | Key format marks |
|---|---|---|
| Memo | Internal instruction/info | TO/FROM/DATE/SUBJECT, action line |
| Minutes | Record decisions | Attendance, numbered items, actions |
| Proposal | Seek approval/funding | Problem, plan, budget, benefits |
| Review | Evaluate for readers | Summary + judgement + recommendation |

**Worked opening (proposal).** "This proposal seeks approval to establish a school garden on the unused plot behind the science laboratory. It outlines objectives, a term plan, estimated cost, and supervision arrangements." Purpose, place, contents — in two sentences.

**Summary points**
- Format is content in formal writing.
- Minutes = decisions + actions; memo = purpose + action.
- Proposal persuades by feasibility; review judges with evidence.

**Practice exercises**
1. Memo heading lines? 2. Minutes: record "We talked long about fees" properly if decision was increase deferred. 3. Proposal section listing cost?
**Answers:** 1. TO, FROM, DATE, SUBJECT. 2. "It was agreed that any fee increase be deferred pending management review." 3. Budget.'),
(8, 'Editing and proofreading: cohesion, punctuation, sentence variety', '["8", "Editing and proofreading: cohesion, punctuation, sentence variety", "Writing / Structure"]'::jsonb, '### Week 8 — Editing and proofreading
- Cohesion audit; punctuation for clarity; parallelism; sentence variety; common error log.', '**Meaning.** Editing improves meaning/order; proofreading catches surface errors. Do them as separate passes: first sense, then sentences, then spelling/punctuation.

**Cohesion audit.** Every pronoun must point clearly: "Ada told Bola she had won" — who won? Repair with name. Connectors must match logic: *however* contrasts, *therefore* concludes, *moreover* adds. Wrong connector is a logic error, not decoration.

**Parallelism.** Items in a list share form: "She likes reading, writing and **to sing**" → "reading, writing and singing." Correlatives pair: *both…and, either…or, not only…but also* — place them before parallel parts.

**Punctuation for clarity.** Comma after introductory clause; semicolon joins closely related independent clauses; colon introduces list/explanation; apostrophe: *pupils''* (plural possessive) vs *pupil''s* (singular); *its* (possessive) vs *it''s* (it is). Comma splice error: "The rain fell, we stayed in" → add conjunction or semicolon/full stop.

**Sentence variety.** Mix short emphatic sentences with longer complex ones. Three long sentences in a row exhaust; three fragments (outside deliberate style) confuse. Read aloud: where you stumble, reader stumbles.

**Personal error log.** Record your five recurring errors (e.g. *did + past tense*, *more better*, missing article). Before mock, revise log, not whole textbook.

| Error | Wrong | Right |
|---|---|---|
| Double comparative | more better | better |
| Did + past | did not went | did not go |
| Its/it''s | it''s colour | its colour |
| Comma splice | rain fell, we stayed | rain fell; we stayed |
| Parallelism | reading, to write | reading, writing |

**Summary points**
- Edit sense first, surface last.
- Connectors and pronouns carry logic.
- Keep and use a personal error log.

**Practice exercises**
1. Correct: "He did not came." 2. Correct parallelism: "swimming, running and to jump". 3. Its/it''s: "The dog wagged ___ tail." 4. Fix splice: "It was late, we left."
**Answers:** 1. did not come 2. swimming, running and jumping 3. its 4. It was late; we left / It was late, so we left.'),
(9, 'Integrated revision (all strands, mixed timed drills)', '["9", "Integrated revision (all strands, mixed timed drills)", "All strands"]'::jsonb, '### Week 9 — Integrated revision
- Mixed comprehension/summary, lexis/structure, essay plan, oral drill; error-log clinic.', '**Meaning.** Revision is retrieval under mixed conditions, not re-reading notes. Rotate strands daily so examination switching is practised.

**Plan.** Day 1: comprehension + summary timed; mark against points, log inference errors. Day 2: objective set (lexis/structure/oral items on paper); classify every miss by trap family (Week 4). Day 3: essay plan + opening/conclusion only for two titles; peer-check thesis/topic sentences. Day 4: oral pairs/stress/intonation drill aloud. Day 5: unseen comparison paragraph + editing passage. Throughout: update error log; retest yesterday''s errors first.

**Mixed drill (answers below).** 1. "The committee, together with its advisers, ___ decided." (has/have) 2. Nominalise "They refused to pay." 3. Nearest: "candid" = frank/secretive/rude. 4. Stress: REcord (noun) or reCORD? 5. Connector: "It rained; ___, the match continued." (however/therefore)
**Answers:** 1. has 2. Their refusal to pay 3. frank 4. REcord 5. however.

**Technique reminders.** Read instructions twice; allocate time by marks; answer summary in required sentences; leave no objective blank; final edit pass. If a comprehension word is unknown, use context and continue — one word must not consume five minutes.

**Summary points**
- Mixed, timed, marked, logged — that is revision.
- Retest errors; do not only collect them.

**Practice:** Complete the mixed drill above without notes, then write one essay plan in five minutes. Self-mark against Weeks 3–4 checklists.'),
(10, 'Original WAEC/NECO-style mock, answers, marking guide, technique', '["10", "Original WAEC/NECO-style mock, answers, marking guide, technique", "All strands"]'::jsonb, '### Week 10 — Mock
- Original objective set, comprehension/summary, essay choice, oral items; answers, marking guide, technique debrief.', '**Instructions (practice).** Answer all objective items. For writing, choose one essay. Teacher sets timing/marks to match current examination format.

**Section A — Objective (choose correct option).**
1. The quality of these oranges ___ poor. A are B is C were D have been
2. She insisted ___ paying. A for B on C to D at
3. If I ___ known, I would have helped. A have B had C would D did
4. Nearest in meaning: "The manager condoned the delay." A condemned B overlooked C reported D caused
5. It was the pupils who ___ responsible. A is B was C are D be
6. He is good ___ Mathematics. A in B at C for D with
7. By the time we arrived, the film ___. A starts B had started C has start D starting
8. Which word has /θ/? A this B mother C thin D breathe
9. Stress pattern: phoTOgraphy — stressed syllable is A first B second C third D fourth
10. "What delayed us was the rain" emphasises A us B delay C rain D time

**Section B — Comprehension/summary (original passage).** "A school garden teaches more than agriculture. Pupils who measure beds and record rainfall practise Mathematics without noticing; those who sell surplus vegetables learn pricing, honesty and record-keeping. Yet gardens fail when they belong to everybody and therefore to nobody. Without a named teacher, a water rota and a timetable slot, weeds win within a month. The lesson is plain: enterprise grows where responsibility is assigned."
Q1. Two skills besides agriculture learnt (2). Q2. Why do gardens fail? (2) Q3. Writer''s attitude to gardens? Support (2). Q4. Summary: in two sentences, summarise conditions for garden success.

**Section C — Essay (choose one).** (a) Argumentative: "Every secondary school should run a school farm." (b) Speech: Address new SS1 pupils on succeeding in senior school. (c) Narrative: "The day the bridge disappeared."

**Answers A:** 1 B 2 B 3 B 4 B 5 C 6 B 7 B 8 C 9 B 10 C.
**Answers B:** Q1 any two: measurement/recording (Maths), pricing, honesty, record-keeping. Q2 No named owner/responsibility; no teacher/water rota/timetable. Q3 Positive but realistic/conditional — "teaches more than agriculture" yet warns weeds win without responsibility. Q4 Sample two sentences: "A school garden succeeds when a named teacher supervises it. It also needs a water rota and a fixed timetable slot." (Own words, two sentences.)
**Marking guide C:** Content/relevance, organisation (plan, paragraphs, topic sentences), expression (register, sentence variety, cohesion), mechanical accuracy (concord, tense, punctuation, spelling). Speech must address audience; argumentative must take stance + rebuttal; narrative needs turning point. Penalise memorised irrelevant material; reward specific examples.
**Technique debrief.** Predict objective answers before options; summary sentence count checked; essay plan visible in topic sentences; editing pass completed; no blanks. Log every mock error by family and retest within 48 hours.

**Hermes review:** Reviewed jointly with Hermes (Boxd); must-fix corrections applied (economy stress, ship/sheep minimal pair).

## Appendix: Additional Worked Examples and Drills (Weeks 1–8)
### A1 Critical reading drill
Original passage: "Night markets feed a city that never truly sleeps. Traders who pay for stalls, sweep their corners and close by midnight ask only for light and water. Yet every few months, officials arrive with threats of demolition, calling the market an eyesore. An eyesore to whom? To the nurse buying food after a late shift, it is a lifeline." Claim: night market should be supported/regulated, not demolished. Evidence: traders pay, clean, close by midnight; nurse depends on it. Loaded counter-word: *eyesore*, challenged by rhetorical question. Tone: defensive of traders, critical of officials. Inference: writer favours provision of light/water and secure tenure — tied to "ask only for light and water". Summary in one sentence: "The writer argues that orderly night traders who serve late workers deserve light, water and security rather than demolition threats." Note summary keeps claim+reasons, drops nurse example detail, uses own structure.
Vocabulary in context: *lifeline* here means essential support, not rope. *Eyesore* means something ugly to look at. Answer must fit passage, not first dictionary sense.
Bias check: writer selects sympathetic trader/nurse, no official evidence on congestion/safety. Critical reader notes missing side without rejecting claim automatically.

### A2 Sentence architecture transformations
1. Plain: "The rain destroyed the road, so transport stopped." Nominalised: "Destruction of the road by rain brought transport to a halt." Cleft: "It was the rain that destroyed the road and stopped transport." Participle: "Having destroyed the road, the rain stopped transport" — grammatical but rain as deliberate agent sounds odd; better "The road having been destroyed by rain, transport stopped" (absolute construction, formal).
2. Ellipsis: "Some pupils chose Physics; others, Chemistry." Verb *chose* ellipted after semicolon, recoverable.
3. Substitution: "This dictionary is heavier than that one." *One* substitutes dictionary.
4. Fronting for emphasis: "Never have I seen such rain" (inversion after negative adverbial — SS2 link applied). "Only after the bell did we leave."
Error clinic: "It is me who is responsible" — careful examination style prefers "It is I who am responsible" or recast "I am responsible". "What we need are books" — agreement debated; safer "What we need is books" is also awkward; recast "We need books". Teach recasting to avoid trap.

### A3 Essay openings and conclusions
Weak opening: "This essay is about school farms. School farms are good. I will write points." Strong argumentative: "A school without a farm teaches agriculture from a blackboard; a school with one teaches it with soil under the fingernails. Farms should therefore be compulsory where water and supervision exist." Hook + thesis + condition.
Narrative opening in scene: "The bridge was gone. Where planks had crossed the stream at dawn, brown water now tore at the banks." Immediate problem, sensory detail.
Speech opening: "Principal, teachers, fellow pupils — three years ago we entered this hall as strangers…" Audience addressed, occasion anchored.
Conclusion must echo thesis in new words, end with judgement/appeal/image, introduce no new point. Argumentative sample: "Compulsory farms will not solve every school problem, but with water, supervision and a timetable slot, they turn theory into enterprise. That is education a pupil can carry home."
Paragraph development formula: Point → Evidence/example → Explanation → Link. Example point: farms teach record-keeping. Evidence: poultry feed/egg ledger. Explanation: errors show as losses, honesty becomes practical. Link: therefore enterprise skill, not mere labour.

### A4 Objective drill with explanations
1. Neither the teacher nor the pupils ___ present. (was/were) Were — proximity, pupils plural.
2. She prevented him ___ leaving. (from/to) From.
3. Hardly had we arrived ___ rain fell. (when/than) When; *no sooner…than*, *hardly/scarcely…when*.
4. The news ___ encouraging. (is/are) Is — news singular.
5. He denied ___ the money. (to take/taking) Taking — deny + gerund.
6. I look forward to ___ you. (see/seeing) Seeing — *to* preposition here.
7. Nearest: "meticulous" = careful/careless/hasty. Careful.
8. Opposite in context: "The evidence was conclusive" — inconclusive.
Pattern log: proximity concord, prevent from, hardly…when, uncountable news, verb+gerund, look forward to+gerund. Classify misses this way in revision.

### A5 Oral drill sets
Minimal pairs in sentences: "The ship/sheep…" — train /ɪ/ ship, sit, fill vs /iː/ sheep, seat, feel. /æ/ bad, bag, man vs /e/ bed, beg, men. /θ/ thin, three, thank vs /t/ tin, tree, tank (near contrast). /ð/ this, mother, breathe vs /d/ dis- prefix sound in *dismiss* first syllable is /dɪs/ — different word, use for sound awareness only.
Stress families: *eCONomy, ecoNOmic, ecoNOmics*; *PHOtograph, phoTOgrapher, photoGRAphic*; *DEvelop, deVELopment* — stress stays on second syllable in development? de-VEL-op-ment yes. Mark stress in vocabulary notebook.
Intonation practice: list rising until final fall: "We bought rice↗, beans↗ and oil↘." Polite request fall-rise softens: "Could you help me↘↗?" Contrast stress: "I asked for **two** copies, not three."
Oral answer technique: listen whole item, decide contrast tested, eliminate options differing in that sound, do not translate meaning first where sound is tested.

### A6 Comparative literature paragraph model
"Both extracts present water as a measure of community life, but their moods oppose each other. In A the well ''remembers'' and the village ''drinks its history'', personification and metaphor turning a daily task into shared heritage. In B, by contrast, Ngozi counts ''Twelve'' seconds against last year''s eight, precise detail and short sentences measuring decline and private fear. A therefore celebrates continuity, whereas B warns that heritage can run dry." Moves: point, evidence+device+effect A, contrast evidence+effect B, judgement. Imitate structure, never memorise content for unseen text.

### A7 Workplace writing specimens (original)
Memo body sample: "Purpose: to request repair of the SS3 classroom fan before examinations. The fan stopped working on Monday; heat affects afternoon revision. Please approve repair by Friday or provide a temporary fan. I will confirm completion to the Vice Principal." Purpose, evidence, action, deadline, follow-up.
Minutes item sample: "3.2 Examination timetable. The committee agreed that SS3 mock examinations begin on Monday. Action: Examination Officer to publish timetable by Wednesday." Decision + owner + deadline.
Proposal budget outline table: Item | Quantity | Unit cost | Total — always multiply and total, check arithmetic, state source of prices as estimate.
Review judgement sample: "The novel''s strength is dialogue: market women speak in proverbs that reveal character without slowing plot. Its weakness is a rushed final chapter. Recommended for SS2–SS3 readers who enjoy family drama." Strength+evidence, weakness, audience.

### A8 Editing passage
Faulty: "Each of the pupils have submitted their work, which was checked by the teacher whom gave comments." Corrections: Each…has; work checked by teacher who gave comments (who subject). "their" with each accepted in modern usage, examination may prefer his/her — follow school guidance, consistency key.
Faulty: "Being a rainy day, we stayed indoors." Dangling? *Being a rainy day* attaches to we — wrong. Correct: "It being a rainy day, we stayed indoors" or "Because it rained, we stayed indoors."
Proofread backwards sentence by sentence to catch spelling; read forwards for logic. Check names/numbers twice — copying errors cost comprehension marks.

## Appendix B: Quick Reference
Register ladder: slang/chat, informal, neutral, formal, official/legal. Choose by audience/purpose/type. Cohesion devices: reference pronouns, substitution, ellipsis, conjunction, lexical chains synonyms. Summary sins: copying, opinion, examples retained, sentence limit broken, point omitted. Essay sins: no stance, no plan, memorised irrelevant, conclusion new point. Oral sins: final consonant dropped, stress guessed, monotone list. Literature sins: plot retell, device named no effect, quotation too long. Editing pass order sense, paragraph, sentence, word, punctuation, spelling.
Final checklist: instructions read, time allocated, plan made, summary sentences counted, objective no blanks, oral contrast identified, essay edited, name/class details as school requires.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'mathematics', 'Mathematics', 'mathematics', 2, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- Assumes SS1–SS3 First Term (surds, variation, etc. as school scheme placed them); recap lines only — diagnose first.\n- WAEC/NECO paper structure, calculator rules, calculus depth and topic weightings change; confirm current syllabus. Show working: method marks reward it.\n- Angles in degrees unless stated; π = 22/7 or 3.142 as question directs; Earth radius R = 6400 km where used; state units.\n- MOA scaffold order; re-check approved NERDC document/textbook before printing.\n- All arithmetic independently verified; verify by substitution/estimation."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Differentiation: gradient, rules, tangents, stationary points', '["1", "Differentiation: gradient, rules, tangents, stationary points", "Algebra / Calculus"]'::jsonb, '### Week 1 — Differentiation
- Gradient function, power rule, sum/difference, tangent/normal, increasing/decreasing, maximum/minimum.', '**Meaning.** The **derivative** dy/dx is the gradient of a curve at a point — instantaneous rate of change. For y = xⁿ, dy/dx = nxⁿ⁻¹. Constants differentiate to 0; sums differentiate term by term.

| y | dy/dx |
|---|---|
| 5 | 0 |
| 3x | 3 |
| x² | 2x |
| 4x³ − 2x + 7 | 12x² − 2 |
| 1/x = x⁻¹ | −x⁻² = −1/x² |
| √x = x^½ | (1/2)x^−½ = 1/(2√x) |

**Worked example 1.** y = 2x³ − 5x² + 4x − 1. dy/dx = 6x² − 10x + 4. At x = 2, gradient = 24 − 20 + 4 = 8. Point: y = 16 − 20 + 8 − 1 = 3, so (2,3). Tangent: y − 3 = 8(x − 2), i.e. y = 8x − 13. Normal gradient = −1/8 (perpendicular gradients multiply to −1, neither zero): y − 3 = −(1/8)(x − 2).

**Stationary points** occur where dy/dx = 0. Nature by sign change or second derivative d²y/dx²: positive → minimum, negative → maximum (where second derivative ≠ 0).
**Worked example 2.** y = x³ − 3x² − 9x + 5. dy/dx = 3x² − 6x − 9 = 3(x² − 2x − 3) = 3(x−3)(x+1). Stationary at x = 3, x = −1. d²y/dx² = 6x − 6: at x=−1, −12 < 0 → maximum, y = −1 −3 +9 +5 = 10. At x=3, 12 > 0 → minimum, y = 27 −27 −27 +5 = −22. Sketch rises to (−1,10), falls to (3,−22), rises again.

```
y ^        (-1,10) max
  |          /\
  |         /  \
  |        /    \        /
  |       /      \______/
  |                         (3,-22) min
  +----------------------------> x
```
*Labelled sketch (not to scale): cubic with maximum then minimum.*

**Rate problems.** If s = t³ − 6t² (metres, seconds), velocity v = ds/dt = 3t² − 12t; at t=1, v = −9 m/s (negative = direction opposite to positive). Acceleration a = dv/dt = 6t − 12.

**Common errors.** Differentiating x³ as 3x³ (forget −1 in power); treating 4x as 4x⁰=… correctly 4, but 4 alone → 0; tangent using point not on curve — always compute y first.

**Summary points**
- Power rule term by term; gradient at a point needs x substituted.
- Stationary: dy/dx=0; classify by sign/second derivative.
- Tangent/normal gradients are negative reciprocals.

**Practice exercises**
1. Differentiate y = 5x⁴ − 3x² + 2. 2. Gradient of y = x² − 4x at x=3. 3. Stationary points of y = x² − 6x + 8, nature? 4. s = 2t³, v at t=2.
**Answers:** 1. 20x³ − 6x. 2. dy/dx=2x−4 → 2. 3. dy/dx=2x−6=0 → x=3, y=−1, minimum (d²y/dx²=2>0). 4. v=6t²=24 (units/s).'),
(2, 'Integration: reverse process, definite integrals, area', '["2", "Integration: reverse process, definite integrals, area", "Algebra / Calculus"]'::jsonb, '### Week 2 — Integration
- Indefinite integral +c, definite integral, area under curve, area between curve and axis (sign care).', '**Meaning.** **Integration** reverses differentiation. ∫xⁿ dx = xⁿ⁺¹/(n+1) + c, for n ≠ −1. The constant c is required for indefinite integrals because derivative of any constant is 0. **Definite integral** ∫ₐᵇ f(x)dx = F(b) − F(a), no c needed; it gives signed area between curve and x-axis.

**Worked example 1.** ∫(6x² − 4x + 3)dx = 2x³ − 2x² + 3x + c. Check by differentiating: 6x² − 4x + 3 ✓.
**Worked example 2.** ∫₁³ (2x+1)dx = [x²+x]₁³ = (9+3) − (1+1) = 10. This equals area of trapezium under line from x=1 to 3: heights 3 and 7, width 2, area = ½(3+7)(2)=10 ✓ — a useful check for linear integrands.
**Worked example 3 (area).** Area under y = x² from 0 to 2: ∫₀² x²dx = [x³/3]₀² = 8/3 ≈ 2.67 square units.
**Sign care.** If curve lies below axis, definite integral is negative; area is its absolute value. If curve crosses axis in interval, split at roots and add absolute areas. Example: y = x − 1 from 0 to 2 crosses at x=1. ∫₀²(x−1)dx = [x²/2−x]₀² = 0, but total area = two triangles each ½(1)(1)=0.5, total 1. Signed integral ≠ area when crossing.

```
y ^      y=x^2
  |        /
  |       /|
  |      / |  area = 8/3
  |     /__|
  +----0---2----> x
```
*Labelled sketch: area under y=x², 0≤x≤2.*

**Finding curve from gradient.** dy/dx = 4x − 3, curve passes (1,5). y = 2x² − 3x + c; 5 = 2 −3 + c → c=6. y = 2x² −3x +6.

**Summary points**
- Add c (indefinite); subtract F(a) from F(b) (definite).
- Differentiate your answer to check.
- Split intervals where curve crosses axis for area.

**Practice exercises**
1. ∫(3x²+2x)dx. 2. ∫₀² 3x²dx. 3. dy/dx=6x, through (0,4): find y. 4. Area under y=2x, 0 to 3.
**Answers:** 1. x³+x²+c. 2. [x³]₀²=8. 3. y=3x²+4. 4. [x²]₀³=9.'),
(3, 'Linear programming', '["3", "Linear programming", "Algebra / Geometry"]'::jsonb, '### Week 3 — Linear programming
- Constraints, feasible region, objective function, corner-point optimum, integer solutions.', '**Meaning.** **Linear programming** optimises (maximise profit/minimise cost) a linear **objective function** subject to linear **constraints**. Graph constraints; intersection is **feasible region**; optimum (if exists, bounded) occurs at a corner point.

**Worked example.** A tailor makes shirts (x) and trousers (y) daily. Constraints: x + y ≤ 40 (time), 2x + y ≤ 60 (cloth units), x ≥ 0, y ≥ 0. Profit P = 3000x + 4000y (₦, illustrative). Corner points: (0,0) P=0; (0,40) P=160,000; (30,0) P=90,000; intersection x+y=40 and 2x+y=60 → subtract: x=20, y=20, P=60,000+80,000=140,000. Maximum at (0,40): ₦160,000 — check cloth: 0+40=40 ≤60 ✓. Lesson: test every corner; intersection is not automatically optimum.

```
y ^  (0,40)*
  |   |\
  |   | \  x+y=40
  |   |  \___ (20,20)
  |   |      \  2x+y=60
  |   |_______\____> x
  0          (30,0)
  feasible region: shaded polygon incl. axes
```
*Labelled sketch (not to scale).*

**Integer solutions.** Shirts/trousers must be whole; if corner is fractional, test nearby feasible integer points — rounding up may violate a constraint.
**Formulating from words.** Define variables with units; translate "at most" ≤, "at least" ≥, "exactly" =. State non-negativity where quantities cannot be negative.

**Summary points**
- Define variables; list all constraints incl. x,y ≥ 0.
- Shade correct side (test origin if line not through it).
- Evaluate objective at every corner.

**Practice exercises**
1. Maximise P=2x+3y, x+y≤10, x≤6, x,y≥0. 2. Constraint "at least 5": symbol? 3. Why corner points?
**Answers:** 1. Corners (0,0)=0,(6,0)=12,(6,4)=24,(0,10)=30 → max 30 at (0,10). 2. ≥. 3. Objective level lines shift until last contact with polygon is a corner (or whole edge).'),
(4, 'Longitude and latitude: great/small circles, distance, time', '["4", "Longitude and latitude: great/small circles, distance, time", "Geometry"]'::jsonb, '### Week 4 — Longitude/latitude
- Great/small circles, radius r = R cos φ, arc distance, longitude difference and time (15° = 1 hour).', '**Meaning.** **Latitude** φ measures angle north/south of Equator (0–90°). **Longitude** measures east/west of Greenwich meridian (0–180°). A **great circle** (centre = Earth''s centre) gives shortest route; the Equator and each pair of opposite meridians form great circles (a single meridian is a semicircle). Parallels of latitude (except Equator) are **small circles** radius r = R cos φ.

**Distance along meridian / Equator:** arc = (θ/360°) × 2πR. With R=6400 km, 1° ≈ (2π×6400)/360 ≈ 111.7 km. Use π=22/7 if directed: circumference ≈ 40,228 km, 1° ≈ 111.7 km.
**Worked example 1.** Two places on same meridian, latitudes 10°N and 25°N: Δ=15°, distance ≈ 15×111.7 = 1675.5 km.
**Along a parallel:** distance = (Δlongitude/360°) × 2πR cos φ.
**Worked example 2.** Same latitude 60°N, longitudes differ 30°. cos60°=0.5. Distance = (30/360)×2π(6400)(0.5) ≈ (1/12)×20,114 ≈ 1676 km. Note equal to example 1 approximately — coincidence of chosen numbers, check method not memory.
**Time.** Earth rotates 360° in 24h → 15° per hour, 1° per 4 minutes. East is ahead. **Worked example 3.** Place A 15°E, B 45°E: Δ=30° → 2 hours; B ahead. If A time 10:00, B 12:00 same day (ignore date line/political zones — flag: real time zones are political, not pure longitude).
**Shortest distance** between arbitrary points needs great-circle angle; school questions usually restrict to same meridian/parallel or give angle subtended at centre: distance = (θ/360)2πR.

```
        N pole
          |
     .----*----.   parallel (small circle) r=R cos φ
    /   φ      \
   |  Equator   |  great circle
    \          /
     ''--------''
          |
        S pole
```
*Labelled sketch: latitude φ, small vs great circle.*

**Summary points**
- Meridian/Equator: full R. Parallel: R cos φ.
- 15° longitude = 1 hour; east ahead.
- State R and π used.

**Practice exercises**
1. Same meridian Δlat 9°, distance (1°≈111.7km). 2. Latitude 0°, Δlong 45° distance. 3. Δlong 75° time difference. 4. r at φ=60°, R=6400.
**Answers:** 1. ≈1005.3 km. 2. 45×111.7≈5026.5 km. 3. 5 hours. 4. 3200 km.'),
(5, 'Transformations: reflection, rotation, translation, enlargement', '["5", "Transformations: reflection, rotation, translation, enlargement", "Geometry"]'::jsonb, '### Week 5 — Transformations
- Reflection lines, rotation centre/angle, translation vector, enlargement centre/scale factor (incl. negative/fractional), combined outline.', '**Meaning.** A transformation maps object to image. **Congruent** images: reflection, rotation, translation. **Similar** (scaled): enlargement.

| Transformation | Must state | Effect on coordinates (examples) |
|---|---|---|
| Reflection | Mirror line | In y-axis: (x,y)→(−x,y); in x-axis: (x,y)→(x,−y); in y=x: (x,y)→(y,x) |
| Rotation | Centre, angle, direction | 90° anticlockwise about origin: (x,y)→(−y,x); 180°: (−x,−y) |
| Translation | Vector (a,b) | (x,y)→(x+a, y+b) |
| Enlargement | Centre, scale factor k | Lengths ×|k|, areas ×k²; k negative → image opposite side, inverted |

**Worked example.** Triangle A(1,1), B(4,1), C(1,3). Translate by (2,−1): A′(3,0), B′(6,0), C′(3,2). Enlarge from origin k=2: A″(2,2), B″(8,2), C″(2,6); area: original ½(3)(2)=3, image ½(6)(4)=12 = 4× ✓ (k²).
**Finding centre of enlargement:** join corresponding points; lines meet at centre. Scale factor = image length/object length, sign by side of centre.
**Invariant points:** points on mirror line (reflection), centre (rotation/enlargement), none for non-zero translation. Invariant line ≠ pointwise invariant — state which asked.
**Combined transformations:** order matters generally; apply first-named first as instruction states; a single equivalent may exist (outline only unless syllabus requires).

```
y ^  C(1,3)        C''''(2,6)
  |  | \           |  \
  |  A--B          A''''---B''''
  +----------------------> x
  enlargement k=2 about origin (sketch)
```

**Summary points**
- Name transformation fully: line / centre+angle+direction / vector / centre+k.
- Area scale factor k².
- Check one point by construction/measurement.

**Practice exercises**
1. Reflect (3,−2) in y-axis. 2. Rotate (2,5) 90° anticlockwise about origin. 3. Translate (−1,4) by (3,−2). 4. k if lengths 4→10, same side.
**Answers:** 1. (−3,−2). 2. (−5,2). 3. (2,2). 4. k=2.5.'),
(6, 'Financial mathematics: compound interest, depreciation, hire purchase', '["6", "Financial mathematics: compound interest, depreciation, hire purchase", "Number"]'::jsonb, '### Week 6 — Financial mathematics
- Simple vs compound interest, depreciation (straight/reducing balance), hire purchase, percentage change reverse.', '**Meaning.** **Simple interest** I = PRT/100 (P principal, R % per year, T years). **Compound interest:** A = P(1+R/100)ᵀ, interest earns interest. **Depreciation:** reducing balance A = P(1−R/100)ᵀ; straight-line loses fixed amount yearly. **Hire purchase:** deposit + instalments; extra cost = total paid − cash price.

**Worked example 1.** ₦200,000 at 10% compound, 2 years: A=200,000(1.1)²=200,000×1.21=₦242,000. Simple would give ₦240,000. Difference ₦2,000 = interest on first year''s ₦20,000.
**Worked example 2.** Machine ₦500,000 depreciates 20% reducing balance yearly. After 2 years: 500,000(0.8)²=500,000×0.64=₦320,000.
**Worked example 3.** Phone cash ₦180,000; hire purchase deposit ₦30,000 + 12×₦15,000. Total = 30,000+180,000=₦210,000; extra ₦30,000.
**Reverse percentage.** Price after 20% increase is ₦240,000; original = 240,000/1.20 = ₦200,000. Error trap: subtracting 20% of 240,000 gives 192,000 — wrong base.
**Effective comparison.** Compare total paid and timing; a lower instalment over longer period may cost more overall. State assumption: rates fixed, no fees/tax unless given.

| Method | Formula | Growth |
|---|---|---|
| Simple | P+PRT/100 | Linear |
| Compound | P(1+r)ᵀ | Exponential |
| Reducing depreciation | P(1−r)ᵀ | Exponential decay |

**Summary points**
- Identify base for every percentage.
- Compound/depreciation: power = number of periods.
- Hire purchase: deposit + all instalments vs cash.

**Practice exercises**
1. ₦100,000, 5% compound, 2 yrs. 2. ₦80,000 depreciates 10% reducing, 1 yr value. 3. After 25% discount price ₦60,000; original? 4. HP: deposit ₦10,000 + 10×₦9,000; cash ₦90,000; extra?
**Answers:** 1. 100,000×1.1025=₦110,250. 2. ₦72,000. 3. 60,000/0.75=₦80,000. 4. Total ₦100,000, extra ₦10,000.'),
(7, 'Trigonometric graphs and 3-D applications', '["7", "Trigonometric graphs and 3-D applications", "Trigonometry"]'::jsonb, '### Week 7 — Trig graphs and 3-D
- y = a sin bx / a cos bx amplitude/period, graphs 0–360°, angle of elevation/depression in 3-D, diagonal of cuboid.', '**Meaning.** y = a sin bx: **amplitude** |a| (max value), **period** 360°/b. Similarly cos. sin starts 0 rising; cos starts at maximum.

| Function | Amplitude | Period | Max/min |
|---|---|---|---|
| y=sin x | 1 | 360° | 1/−1 |
| y=3 sin x | 3 | 360° | 3/−3 |
| y=sin 2x | 1 | 180° | 1/−1 |
| y=2 cos 3x | 2 | 120° | 2/−2 |

**Worked example.** Sketch y=2 sin 2x, 0–360°: zeros at 0,90,180,270,360; max 2 at x=45,225; min −2 at 135,315. Period 180°, two full cycles.
**Solving from graph:** y=sin x = 0.5 in 0–360° → x=30° or 150°. Always check second solution in range.
**3-D applications.** Diagonal of cuboid a×b×c: d=√(a²+b²+c²). **Worked example:** 3×4×12 box: face diagonal √(9+16)=5; space diagonal √(25+144)=13. Angle between diagonal and base: tan θ = 12/5 → θ≈67.4°. Method: draw right triangle, identify opposite/adjacent/hypotenuse in 3-D — never use a slanted face length as horizontal distance.
**Angle of elevation/depression** measured from horizontal. In 3-D, horizontal distance may itself need Pythagoras first.

```
y ^   /\        /\
  |  /  \      /  \     y=2 sin 2x
  |-/----\----/----\---> x
  |      \  /      \
  |       \/        (0-360, sketch)
```

**Summary points**
- Amplitude = |a|; period = 360/b.
- Trig equations: find all solutions in range.
- 3-D: build right triangles step by step.

**Practice exercises**
1. Amplitude/period y=5 cos 4x. 2. sin x=0, 0–360°. 3. Diagonal 6×8×24? (use method) 4. tan θ=3/4, θ acute.
**Answers:** 1. 5; 90°. 2. 0,180,360°. 3. √(36+64+576)=√676=26. 4. ≈36.9°.'),
(8, 'Permutations and combinations', '["8", "Permutations and combinations", "Probability"]'::jsonb, '### Week 8 — Permutations/combinations
- Factorial, nPr, nCr, arrangements with restrictions/repetition outline, probability using counting.', '**Meaning.** **Permutation** = arrangement, order matters. **Combination** = selection, order does not. Factorial n! = n(n−1)…×1; 0! = 1.
ⁿPᵣ = n!/(n−r)!;  ⁿCᵣ = n!/[r!(n−r)!].

**Worked example 1.** President/secretary from 8 pupils: order matters (roles differ): ⁸P₂=8×7=56. Committee of 2 from 8: ⁸C₂=28. Exactly half — each pair counted in 2 orders.
**Worked example 2.** Arrangements of letters A,B,C,D: 4! = 24. With A first fixed: 3! = 6.
**Repetition.** Code of 3 digits, repetition allowed: 10³=1000. No repetition, first digit ≠0: 9×9×8=648. State repetition/leading-zero rules — they change answer.
**Probability by counting.** Bag 4 red, 6 blue. Choose 2, both red: ⁴C₂/¹⁰C₂ = 6/45 = 2/15 ≈ 0.133. Check with sequential: (4/10)(3/9)=12/90=2/15 ✓.
**Decision test.** Ask: "If I swap two chosen items, is it a different outcome?" Yes → permutation; no → combination.

| Situation | Order? | Count |
|---|---|---|
| Race 1st/2nd/3rd from 10 | Yes | ¹⁰P₃=720 |
| Team of 3 from 10 | No | ¹⁰C₃=120 |
| 4-letter code, repetition | Yes | 26⁴ if letters |

**Summary points**
- Roles/rankings → permutations; groups → combinations.
- State repetition restrictions.
- Cross-check probability by sequential method where possible.

**Practice exercises**
1. ⁵P₂. 2. ⁶C₃. 3. Arrangements of 5 distinct books. 4. Choose 2 from 5 girls+3 boys, both girls probability.
**Answers:** 1. 20. 2. 20. 3. 120. 4. ⁵C₂/⁸C₂=10/28=5/14.'),
(9, 'Integrated revision (mixed timed drills)', '["9", "Integrated revision (mixed timed drills)", "All strands"]'::jsonb, '### Week 9 — Integrated revision
- Mixed objective/theory drills across SS1–SS3; error log; graph/diagram discipline.', '**Meaning.** Mixed retrieval across SS1–SS3: indices/logs, quadratics, functions, coordinate/circle geometry, trig, statistics/probability, progressions, matrices/vectors, calculus, linear programming, earth geometry, transformations, finance, counting.
**Method.** Timed sets; mark by method steps; log errors as concept / algebra slip / diagram / units / misread. Retest logged types next day. Graph questions: label axes, scale, points. Theory: define, formula, substitute, compute, unit, check (substitution/estimation/sign).
**Mixed drill.** 1. dy/dx if y=3x²−7x. 2. ∫₀¹ 4x³dx. 3. ⁷C₂. 4. ₦50,000 at 20% compound 1 yr. 5. Reflect (2,3) in x-axis. 6. Δlong 45° time diff.
**Answers:** 1. 6x−7. 2. 1. 3. 21. 4. ₦60,000. 5. (2,−3). 6. 3 hours.
**Summary points**
- Method marks: show formula and substitution even if arithmetic slips.
- Estimate before calculating; reject impossible signs/sizes.

**Practice:** Complete drill timed, then one past-style theory question from weakest week; self-mark with guide below.'),
(10, 'Original WAEC/NECO-style mock, answers, marking guide, technique', '["10", "Original WAEC/NECO-style mock, answers, marking guide, technique", "All strands"]'::jsonb, '### Week 10 — Mock
- Original objective + theory; answers, marking guide, technique.', '**Section A — Objective.**
1. dy/dx of y=4x³ is A 4x² B 12x² C 12x³ D x²
2. ∫6x²dx = A 2x³+c B 6x³+c C 12x+c D 3x³+c
3. ⁸C₂ = A 16 B 28 C 56 D 64
4. ₦100 at 10% compound 2 yrs = A ₦110 B ₦120 C ₦121 D ₦112
5. Period of y=sin 3x A 120° B 180° C 360° D 60°
6. r=R cos φ at φ=0 gives A 0 B R/2 C R D 2R
7. Translation (2,−3) maps (1,4) to A (3,1) B (−1,7) C (3,7) D (−1,1)
8. Maximise x+y subject x≤3,y≤4,x,y≥0: A 3 B 4 C 7 D 12
9. Diagonal of 2×3×6 cuboid A 7 B 11 C √36 D 6
10. Stationary point of y=x²−4x at x= A −2 B 0 C 2 D 4

**Section B — Theory (show working).**
1. y=x³−3x²+2. Find dy/dx, stationary points and nature, y-values.
2. Find area under y=3x² from x=0 to x=2.
3. Maximise P=5x+4y subject x+y≤20, x≤12, x,y≥0. List corners.
4. Places same latitude 60°N, Δlong 60°, R=6400 km, π=22/7. Distance along parallel; time difference.
5. Committee of 3 from 6 boys and 4 girls: probability all girls.

**Answers A:** 1 B 2 A 3 B 4 C 5 A 6 C 7 A 8 C 9 A (√(4+9+36)=7) 10 C.
**Answers B:** 1. dy/dx=3x²−6x=3x(x−2); x=0,y=2,max (d²=6x−6=−6); x=2,y=8−12+2=−2,min. 2. [x³]₀²=8 sq units. 3. Corners (0,0)=0,(12,0)=60,(12,8)=92,(0,20)=80 → max 92 at (12,8). 4. Distance=(60/360)×2×(22/7)×6400×cos60=(1/6)×40228.6×0.5≈3352 km; time 60/15=4 hours. 5. ⁴C₃/¹⁰C₃=4/120=1/30.
**Marking guide.** Formula/method, substitution, arithmetic, units/statement. Corner list required in Q3; nature justification in Q1; π/R stated in Q4; combination reasoning in Q5. Accept equivalent forms.
**Technique.** Estimate, show working, check by differentiation/substitution, label diagrams, answer in units, never leave objective blank, allocate time by marks, final scan for misread powers/signs.

**Hermes review:** Reviewed jointly with Hermes (Boxd); must-fix corrections applied (great-circle meridian wording, linear-programming label, malformed fragment removed, normal zero-slope exception).

## Appendix: Additional Worked Examples and Drills (Weeks 1–8)
### A1 Differentiation further
Product/quotient/chain rules outline where syllabus includes: d/dx(uv)=u dv/dx+v du/dx; d/dx(u/v)=(v du/dx−u dv/dx)/v²; chain: y=(3x+1)⁴, dy/dx=4(3x+1)³×3=12(3x+1)³. Verify chain factor inner derivative — most common omission.
Optimisation: rectangle perimeter 40 cm, sides x and 20−x, area A=x(20−x)=20x−x². dA/dx=20−2x=0 → x=10, square 10×10, max area100 cm². Second derivative −2<0 confirms maximum. Word problem steps: define variable, constraint, function one variable, differentiate, classify, answer with units.
Gradient sign: dy/dx>0 increasing, <0 decreasing. y=x²−4x+3, dy/dx=2x−4: decreasing x<2, increasing x>2, minimum at (2,−1).
Tangent parallel to line: curve y=x², tangent gradient 6 → 2x=6, x=3, point(3,9), tangent y−9=6(x−3).
Drill answers: differentiate (2x−1)³ → 3(2x−1)²×2=6(2x−1)². y=5/x²=5x⁻² → −10x⁻³. Stationary y=x³−12x: 3x²−12=0 x=±2; max at −2 (y=16), min at2 (y=−16).

### A2 Integration further
∫(x+1)²dx expand: ∫(x²+2x+1)=x³/3+x²+x+c. Or chain reverse: (x+1)³/3+c; differ by constant 1/3, both correct indefinite.
Area between curve and line outline: y=x² and y=x intersect x=0,1; area ∫₀¹(x−x²)=[x²/2−x³/3]₀¹=1/2−1/3=1/6. Top minus bottom.
Distance from velocity: v=3t², s=∫v dt=t³+c; s(0)=0→c=0; distance in first2s=8 units. Definite ∫₀²3t²dt=8 same.
Average value outline: mean of y=2x on0–3: (1/3)∫₀³2xdx=(1/3)(9)=3, equals value at midpoint x=1.5 for linear.
Drill: ∫₁²(3x²−2x)=[x³−x²]₁²=(8−4)−0=4. ∫(4x³−1)dx=x⁴−x+c. Area y=4−x²,0–2: [4x−x³/3]₀²=8−8/3=16/3.

### A3 Linear programming further
Minimisation: diet/materials constraints ≥, feasible region unbounded above, optimum corner nearest origin. Example minimise C=4x+3y, x+y≥10,x≥2,y≥3. Corners (2,8)C=32,(7,3)C=37; intersection x=2,y=8 vs y=3,x=7 → min32 at(2,8). Check (2,3) violates x+y≥10.
Sensitivity: if profit coefficients change, optimum corner may switch; recompute all corners, never assume previous optimum.
Integer: maximise P=3x+5y, 2x+y≤9,x+y≤6,x,y≥0 integers. Corners continuous: (0,6)P30,(3,3)P24,(4.5,0)13.5 → integer optimum (0,6)30 already integer.
Formulation drill: baker cakes x,bread y; flour2x+y≤50, sugar x+2y≤40, profit500x+400y. Corners (0,0)0,(25,0)12500,(0,20)8000,intersection solve2x+y=50,x+2y=40→multiply first2:4x+2y=100 subtract x equation3x=60 x20,y10 P14000 max. Verify constraints equality both.

### A4 Longitude/latitude further
Great-circle angle given: θ=40°,R6400,π22/7 distance40/360×2×22/7×6400≈4470km. Compute circumference40228.6×1/9=4470.0.
Parallel at latitude30°,Δlong90: cos30≈0.8660,distance90/360×40228.6×0.866≈8710km. Steps state cos value.
Time/date: A150°E,B150°W difference through180: Δ60° shortest longitude separation? From150E east to180=30, to150W=30 total60 →4h, B behind A by4h ignoring date line conventions/political zones; date may differ. Flag simplification.
Aircraft speed: distance1676km in2h speed838km/h. Unit consistency.
Drill: Δlat20 distance2234km; φ45 r=6400×0.7071≈4525km; Δlong22.5 time1.5h.

### A5 Transformations further
Reflection in line y=−x: (x,y)→(−y,−x). Rotation90 clockwise origin:(x,y)→(y,−x). Enlargement centre not origin: centre C(1,1), point P(3,2),k2: vector CP=(2,1), image C+2CP=(5,3). Formula image=centre+k(point−centre).
Negative k=−1 about origin equals rotation180: (x,y)→(−x,−y), area unchanged k²=1.
Shear/stretch outline only if syllabus: shear x-direction factor k:(x,y)→(x+ky,y), area preserved. Do not confuse enlargement.
Invariant line reflection mirror line pointwise invariant; enlargement centre only unless k=1 identity.
Drill: reflect(4,−1) in y=x→(−1,4); rotate(1,6)90CW→(6,−1); enlarge centre(0,0)k−2 point(2,3)→(−4,−6); translation vector from(2,2)to(5,−1)=(3,−3).

### A6 Financial mathematics further
Compound periods: ₦100,000,12% nominal compounded quarterly1yr: quarterly3%, A=100000(1.03)⁴=100000×1.12550881=₦112,551 approx. Effective annual12.55%.
Loan repayment outline: equal instalments total interest depends balance declining; do not compute simple interest on full principal whole term unless contract says flat rate. Read terms: fees, insurance, penalties.
Inflation-adjusted: savings earn10%, inflation15% real≈1.10/1.15−1=−4.35% purchasing power falls.
Depreciation straight line: asset₦900,000,residual₦100,000,life8yr annual(800,000/8)=₦100,000 book after3yr₦600,000.
Drill: compound₦50,000,20%,3yr=50000×1.728=₦86,400. Discount successive20% then10%: multiplier0.8×0.9=0.72 total28% not30%. Reverse VAT/price: inclusive₦107,500 at7.5% illustrative: ex-tax100,000 (107500/1.075), verify current rate before real use.

### A7 Trig graphs/3-D further
Transformations outline: y=sin x+2 shifts up2 range1–3; y=sin(x−30) shifts right30. Amplitude/period unchanged.
Equation2cos x=1,0–360 cosx0.5 x60,300. tan x=1 x45,225.
Bearing in3D: tower height20m, horizontal distance30m angle elevation atan20/30≈33.7°. If observer moves, horizontal distance via cosine rule first.
Angle between line and plane: drop perpendicular, angle between line and projection. Cuboid10×6×8 diagonal√200≈14.14; angle with base sinθ=8/14.14 θ≈34.4° (height opposite).
Drill amplitude/period y=4sin6x:4,60°. Max y=3cos2x+1:4. Diagonal1×2×2=3.

### A8 Permutations/combinations further
Arrangements repeated letters: BANANA letters6 A3,N2,B1 arrangements6!/(3!2!)=720/12=60. MISSISSIPPI outline formula only.
Circular arrangements outline: n distinct around table (n−1)! if rotations identical:5→24. State convention.
Selection with condition: committee3 from5 boys4 girls at least1 girl total⁹C3=84 minus all boys⁵C3=10 →74. Complement method.
Probability committee exactly2 girls1boy:⁴C2×⁵C1/⁹C3=6×5/84=30/84=5/14.
Drill: ¹⁰P3=720;¹⁰C3=120; arrangements LEVEL5!/(2!2!)=30; choose2 from9=36.

### A9 Mixed theory rehearsal
1. Curve y=x³−6x²+9x stationary/nature. dy/dx3x²−12x+9=3(x−1)(x−3);x1 y4 max,x3 y0 min.
2. Area y=x³0–2 ∫= [x⁴/4]=4.
3. LP maximise6x+5y x+y≤12,y≤8,x≤9 corners(0,8)40,(4,8)64,(9,3)69,(9,0)54 max69.
4. Parallel60N Δlong45 distance45/360×40228.6×0.5≈2514km time3h.
5. Enlargement area ratio k3=9.
6. Compound₦80k10%2yr₦96,800.
7. y=2cos4x period90 amplitude2.
8. Committee2 from7=21.
Mark each method step; redo missed type next day.

## Appendix B: Formula Sheet, Error Clinic and Diagram Discipline
### Formula sheet (derive, do not merely memorise)
Differentiation: d/dx x^n=nx^(n-1); stationary dy/dx=0; tangent y-y1=m(x-x1); normal m_normal=-1/m_tangent (zero-slope exception: horizontal tangent has vertical normal, no finite gradient).
Integration: integral x^n dx=x^(n+1)/(n+1)+c n not -1; definite F(b)-F(a); area top-bottom.
Linear programming: objective optimised at corner of feasible polygon; constraints from words at most/at least.
Earth: arc theta/360 x2piR; parallel radius Rcos(phi); 15 degrees longitude=1 hour.
Transformations: reflection/rotation/translation preserve length/area; enlargement lengths |k|, areas k^2.
Finance: compound A=P(1+r)^t; depreciation A=P(1-r)^t; reverse percentage divide by multiplier.
Trigonometry: y=a sin bx amplitude |a|, period360/b; cuboid diagonal sqrt(a^2+b^2+c^2).
Counting: nPr=n!/(n-r)!; nCr=n!/(r!(n-r)!); repeated letters divide by factorials of repeats.

### Error clinic with corrections
1. Differentiate 3x^2 as 3x: wrong, 6x. Coefficient multiplies power.
2. Integrate 3x^2 as x^3 without c indefinite: add c.
3. Area integral zero therefore area zero when curve crosses axis: split, absolute areas.
4. LP optimum assumed intersection: test all corners including axes.
5. Parallel distance using R not Rcos(phi): overstates except Equator.
6. Time east/west reversed: east ahead.
7. Enlargement area times k: times k^2.
8. Compound interest simple formula: power periods.
9. Reverse percentage subtract percent of new price: divide multiplier.
10. Trig equation one solution only: check range second solution.
11. Permutation for committee: order irrelevant, combination.
12. Units omitted: km, hours, square units, naira as appropriate.

### Diagram discipline
Axes labelled with variable/unit, scale stated, curves named, intercepts/stationary/corner points marked, shift arrows shown, feasible region shaded and labelled. Sketch not to scale must say so. In 3-D, right angles marked, horizontal projection dashed. Earth diagram labels pole, Equator, parallel, latitude angle. Transformation diagram object/image labelled corresponding vertices in order.

### Estimation checks
Derivative at large x sign follows leading term. Integral area positive estimate height x width. LP corner satisfies every constraint substitute back. Earth 1 degree about112km sanity. Finance compound exceeds simple positive rate. Probability between0 and1. Diagonal longer than each side, shorter than sum sides. If estimate and answer differ order magnitude, recheck powers/decimal.

### Additional mixed drill B
1. dy/dx y=7x^3-2x+9. Answer21x^2-2.
2. Integral0to3 (2x+1)dx [x^2+x]=12.
3. LP maximise x+2y x+y<=8 y<=5 corners(0,5)10 (3,5)13 (8,0)8 max13.
4. Same meridian lat5S to15N delta20 distance2234km.
5. Reflect(-2,7) x-axis (-2,-7).
6. Depreciation200k25% reducing2yr200k x0.5625=112,500.
7. Period y=sin(0.5x)720 degrees.
8. Arrangements AAB 3!/2!=3.
9. Tangent y=x^2 at x=-1 gradient-2 point(-1,1) equation y-1=-2(x+1).
10. Committee at least one girl method complement.
Explain each answer one line; classification error type logged.

### Theory answer structure
State formula/theorem, substitute values, simplify step by step, final answer boxed/underlined with unit, check. For prove/show questions, logical chain no skipped equality that assumes result. For sketch, key points calculated first. For word problems, define variable and constraint before equation. Examiners award method marks visible on page, not intention.

### Revision timetable Week9
Day1 calculus differentiation/integration mixed. Day2 LP earth transformations diagrams. Day3 finance trig counting calculations. Day4 SS1-SS2 retrieval indices quadratics matrices vectors circle statistics probability. Day5 timed mock section, mark, error log, retest missed types. Sleep/materials/calculator rules checked before Week10 per school/examination guidance.

## Appendix C: Worked Theory Set with Full Solutions
1. Optimisation: open box square base side x height h volume 32. Constraint x^2 h=32 so h=32/x^2. Surface base+4 sides S=x^2+4xh=x^2+128/x. dS/dx=2x-128/x^2=0 =>2x^3=128 x=4 h=2 S=16+32=48 square units. Second derivative2+256/x^3 positive minimum. Units and classification required.
2. Area between y=x^2 and y=2x intersections x=0,2 top line bottom curve integral0to2(2x-x^2)=[x^2-x^3/3]=4-8/3=4/3.
3. LP minimise cost 7x+5y constraints x+y>=12 x>=3 y>=4 corners(3,9)66 (8,4)76 min66 check constraints.
4. Earth parallel latitude45 delta longitude36 distance36/360*40228.6*cos45 approx2844km time2.4h=2h24m.
5. Transformation enlargement centre(2,-1) k=-2 point(5,3) vector(3,4) image(2,-1)-2(3,4)=(-4,-9).
6. Finance deposit earns8% compound3yr100k to125971.2; inflation5% yearly price factor1.157625 real approx108,800 base purchasing power. Exact division125971.2/1.157625=108819 approx.
7. Trig y=3sin2x+1 amplitude3 period180 max4 min-2 zeros solve sin2x=-1/3 not special angle graph/table method.
8. Counting committee4 from6men5women exactly2each C6,2*C5,2=15*10=150 total C11,4=330 probability5/11.
9. Velocity v=6t-4 displacement t0to3 integral[3t^2-4t]=27-12=15; distance split v zero t=2/3 signed areas absolute: first magnitude1.333 second16.333 total17.667. Distinguish displacement/distance.
10. Probability without replacement red4 blue6 both same colour red6/45 blue15/45 total21/45=7/15.
Marking: formula substitution arithmetic unit check each.
## Appendix D: SS1-SS2 Retrieval Bank
Indices2^3*2^4=128 log10 1000=3. Quadratic x^2-5x+6 roots2,3 discriminant1. Simultaneous x+y7 x-y1 solution4,3. Function f2x+1 f3=7 inverse(x-1)/2. Coordinate midpoint(2,3)(6,7)=(4,5) gradient1. Sine rule/cosine rule identify included angle. Mensuration sector angle60 r7 area60/360*22/7*49=25.67. Statistics mean data2,4,9=5 median4. Venn probability complement.
Progressions AP3,7 nth4n-1 sum10=210 GP2,6 ratio3 fifth162. Polynomial remainder x^3-2x+5 at x1=4. Matrix determinant [[2,1],[3,4]]5 inverse1/5[[4,-1],[-3,2]]. Vector(3,4)magnitude5 unit(0.6,0.8). Circle semicircle angle90 cyclic opposite180. Trig identity sin^2+cos^2=1 bearing back add/subtract180. Dispersion range IQR standard deviation interpretation. Conditional probability tree replacement changes denominators.
Use retrieval before mock; weak topic return SS1/SS2 source.

## Appendix: Mathematics Revision Question Bank with Answers
Use closed-book, then check. For each miss, return to the week named in scheme, redo one worked example, and retest next day. Explanation must accompany definition in essay answers; calculation must show formula and substitution.
1. **Q:** Differentiate y=6x^4-3x^2+8? **A:** 24x^3-6x. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
2. **Q:** Gradient y=x^3 at x=2? **A:** 12. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
3. **Q:** Stationary y=x^2+8x? **A:** x=-4 minimum. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
4. **Q:** Integrate 9x^2-4x? **A:** 3x^3-2x^2+c. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
5. **Q:** Definite integral0to2 6x dx? **A:** 12. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
6. **Q:** Area y=5x 0to2? **A:** 10. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
7. **Q:** LP corner test principle? **A:** evaluate every corner. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
8. **Q:** Parallel radius latitude0? **A:** R. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
9. **Q:** Time difference45 degrees? **A:** 3 hours. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
10. **Q:** Reflect(5,-3) y-axis? **A:** (-5,-3). Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
11. **Q:** Rotate(4,1)180 origin? **A:** (-4,-1). Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
12. **Q:** Enlargement k4 area ratio? **A:** 16. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
13. **Q:** Compound200 at10%1yr? **A:** 220. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
14. **Q:** Depreciation200 10%1yr? **A:** 180. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
15. **Q:** Amplitude y=7cosx? **A:** 7. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
16. **Q:** Period y=sin5x? **A:** 72 degrees. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
17. **Q:** Diagonal2,6,9? **A:** 11. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
18. **Q:** 8P2? **A:** 56. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
19. **Q:** 8C2? **A:** 28. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
20. **Q:** Arrangements ABCD? **A:** 24. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.

### Self-marking rubric
Award recall for correct answer, method for formula/definition, application for example, evaluation for limitation/condition, communication for clear units/labels/conclusion. Record score by week, not only total, so revision targets weakest topic first.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'digital-technology', 'Digital Technology', 'digital-literacy', 3, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- Practical work assumes school lab/shared devices; every practical has unplugged/paper equivalent — no learner needs personal device or paid software. Python-like pseudocode illustrative; school may teach another approved language.\n- WAEC/NECO Computer Studies paper/practical format and permitted software change; confirm current syllabus.\n- Security content defensive/educational only: no instructions facilitating unauthorised access. Nigerian law (Cybercrimes Act as amended, Nigeria Data Protection Act 2023) in outline — verify current text.\n- AI/product claims date quickly; teach concepts/evaluation, verify facts live. MOA scaffold; re-check approved NERDC document."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Systems development life cycle and project management', '["1", "Systems development life cycle and project management", "Systems"]'::jsonb, '### Week 1 — SDLC/project management
- Feasibility, requirements, design, development, testing, deployment, maintenance; waterfall vs agile; Gantt/risk.', '**Meaning.** The **SDLC** is the ordered process for building a system that solves a real problem, not merely writing code. Stages: (1) **Feasibility** — can/should we build it (technical, economic, operational, legal)? (2) **Requirements analysis** — what must it do? Gather by interview, questionnaire, observation, document review. (3) **Design** — data, interface, architecture, algorithms. (4) **Development** — code/build. (5) **Testing** — verify against requirements. (6) **Deployment** — install, train, migrate data. (7) **Maintenance** — fix, adapt, improve.

| Model | Idea | Suits | Risk |
|---|---|---|---|
| Waterfall | Sequential stages, sign-off each | Stable, well-understood requirements | Late discovery of misunderstanding |
| Agile/iterative | Short cycles, working increments, feedback | Changing requirements, user involvement | Scope creep without discipline |
| Prototype | Build mock-up early | Interface uncertainty | Prototype mistaken for final system |

**Worked example: school library system.** Feasibility: existing PC + barcode scanner? Requirements: register books/members, issue/return, overdue list; librarian must find book in <1 minute. Design: tables Book/Member/Loan; screens Issue/Return/Search. Test: issue same book twice must be rejected. Deploy: import catalogue, train librarian, parallel run one week. Maintenance: backup schedule, new reports.
**Project management:** scope, time, cost, quality — changing one affects others. **Gantt chart** shows tasks/durations/dependencies. **Risk register:** risk, likelihood, impact, mitigation (e.g. power failure → UPS + autosave + backup).
**Documentation:** user manual (how to use), technical documentation (how built/maintained), test records. Undocumented system = unmaintainable system.

```
Feasibility -> Requirements -> Design -> Build -> Test -> Deploy -> Maintain
      ^                                                            |
      |---------------- feedback / new requirements ---------------|
```
*Labelled diagram: SDLC with feedback.*

**Summary points**
- Requirements before code; test against requirements.
- Waterfall vs agile chosen by requirement stability.
- Manage scope/time/cost/quality/risk explicitly.

**Practice exercises**
1. Stage where overdue-list need discovered? 2. Waterfall or agile for examination timetable system with fixed rules? Justify. 3. One feasibility question (economic).
**Answers:** 1. Requirements analysis. 2. Waterfall defensible (stable rules) — accept agile with justification. 3. e.g. Can school afford hardware/maintenance within budget?'),
(2, 'Advanced data structures and algorithm complexity', '["2", "Advanced data structures and algorithm complexity", "Algorithms"]'::jsonb, '### Week 2 — Data structures/complexity
- Trees, graphs, hash tables outline; Big O intuition; choosing structure for task.', '**Meaning.** A **data structure** organises data for efficient operations. SS2 met arrays, stacks, queues. SS3 adds trees, graphs, hash tables (outline) and **Big O** notation describing how operations grow with input size n.

**Tree:** hierarchical nodes; root, parent, children, leaf. Binary search tree (BST): left subtree values < node < right subtree (for distinct keys). Search halves candidates in balanced tree: O(log n). File system folders, organisation charts are trees.
**Graph:** vertices (nodes) + edges (connections); directed/undirected, weighted. Road networks, social networks, web links. Unlike tree, cycles allowed.
**Hash table:** hash function maps key → index; average lookup O(1), collisions handled by chaining/probing outline. Dictionaries/caches use hashing.

| Big O | Name | Example | n=1000 approx steps |
|---|---|---|---|
| O(1) | Constant | Array index access | 1 |
| O(log n) | Logarithmic | Binary search | ~10 |
| O(n) | Linear | Linear search | 1000 |
| O(n log n) | — | Efficient sorts | ~10,000 |
| O(n²) | Quadratic | Bubble sort | 1,000,000 |

**Worked trace BST.** Insert 50,30,70,20,40. Root 50; 30 left, 70 right; 20 left of 30; 40 right of 30. Search 40: 50→30→40, three comparisons. In-order traversal (left,node,right): 20,30,40,50,70 — sorted.
**Choosing structure:** frequent lookup by key → hash; sorted order/range → BST; relationships/routes → graph; undo → stack; waiting line → queue.

```
        50
       /  \
     30    70
    /  \
  20    40
```
*Labelled diagram: binary search tree.*

**Summary points**
- Tree hierarchy, graph relationships, hash fast lookup.
- Big O compares growth, not exact seconds.
- Structure choice follows operations needed.

**Practice exercises**
1. In-order traversal of tree above. 2. Structure for road map? 3. Big O binary search. 4. Search steps for 70 above.
**Answers:** 1. 20,30,40,50,70. 2. Graph. 3. O(log n). 4. 50→70: 2 comparisons.'),
(3, 'Object-oriented programming', '["3", "Object-oriented programming", "Programming"]'::jsonb, '### Week 3 — OOP
- Class/object, attributes/methods, encapsulation, inheritance, polymorphism outline; UML class sketch.', '**Meaning.** **OOP** models a system as **objects** combining data (**attributes**) and behaviour (**methods**), created from a **class** (blueprint). Principles: **encapsulation** (hide internal data, expose controlled interface), **inheritance** (subclass reuses/extends superclass), **polymorphism** (same message, different behaviour by object type), abstraction (essential features only).

**Worked example (pseudocode/Python-like).**
```
class Student:
    def __init__(self, name, score):
        self.name = name
        self.__score = score      # private by convention
    def grade(self):
        if self.__score >= 70: return "A"
        elif self.__score >= 50: return "C"
        else: return "F"
ada = Student("Ada", 82)
print(ada.name, ada.grade())     # Ada A
```
Encapsulation: score changed only through methods that can validate 0–100. Inheritance: `class Prefect(Student)` adds duty attribute, reuses grade(). Polymorphism: `Shape.area()` overridden by Circle/Rectangle.
**UML class sketch:** box with class name, attributes, methods; arrow from subclass to superclass.
**OOP vs procedural:** procedural = functions acting on separate data; OOP bundles data+behaviour, suits large maintainable systems, GUIs, simulations. Overhead unjustified for tiny scripts — judgement, not fashion.

```
+------------------+
| Student          |
+------------------+
| name, __score    |
+------------------+
| grade()          |
+------------------+
        ^  inherits
+------------------+
| Prefect          |
+------------------+
| duty             |
+------------------+
```
*Labelled diagram: class/inheritance sketch.*

**Summary points**
- Class = blueprint; object = instance.
- Encapsulation protects invariants via validation.
- Inheritance reuses; polymorphism varies behaviour.

**Practice exercises**
1. Object vs class in example. 2. Why make score private? 3. Subclass of Vehicle example + added attribute.
**Answers:** 1. Student class; ada object. 2. Prevent invalid score, control changes. 3. e.g. Truck(Vehicle) adds load_capacity.'),
(4, 'Database transactions, security and big data', '["4", "Database transactions, security and big data", "Data"]'::jsonb, '### Week 4 — Databases advanced
- Transactions ACID, concurrency, backup/recovery, access control, data warehouse/big data 3Vs.', '**Meaning.** A **transaction** is a unit of work that must complete wholly or not at all: bank transfer = debit + credit. **ACID:** Atomicity (all/nothing), Consistency (valid state to valid state), Isolation (concurrent transactions don''t corrupt each other), Durability (committed data survives crash).
**Concurrency problems:** lost update (two users overwrite), dirty read (reading uncommitted data). Controls: locking, timestamps (outline). **Backup/recovery:** full/incremental backup, transaction log, restore test — untested backup is a hope, not a backup. Follow 3-2-1 idea outline: copies, media, offsite (adapt to school resources).
**Database security:** authentication (who), authorisation (permissions: SELECT/INSERT/UPDATE/DELETE per role), encryption in transit/at rest, audit trail, least privilege. SQL injection defence: parameterised queries, validation — never build queries by concatenating raw user input (defensive teaching).
**Big data:** Volume (size), Velocity (speed), Variety (structured/unstructured). Data warehouse for analysis vs operational database for transactions. Analytics finds patterns; correlation ≠ causation; privacy/consent under data protection law.

| Threat/failure | Control |
|---|---|
| Power crash mid-transfer | Transaction rollback, log |
| Unauthorised viewing | Roles, least privilege |
| Disk failure | Tested backups |
| Injection via form | Parameterised queries |

**Worked example.** Transfer ₦5,000: BEGIN; debit A; credit B; COMMIT. Crash after debit before credit → rollback restores A. Without atomicity money vanishes.

**Summary points**
- ACID protects integrity under failure/concurrency.
- Least privilege + parameterised queries + tested backup.
- Big data = volume/velocity/variety + governance.

**Practice exercises**
1. ACID letter for all/nothing. 2. Why test restore? 3. Parameterised query defends against?
**Answers:** 1. Atomicity. 2. Verify backup usable. 3. SQL injection.'),
(5, 'Cryptography, network security and subnetting', '["5", "Cryptography, network security and subnetting", "Networks/Security"]'::jsonb, '### Week 5 — Cryptography/subnetting
- Symmetric/asymmetric, hashing, digital signature/certificate outline; IPv4 subnet mask/CIDR calculation.', '**Meaning.** **Cryptography** protects confidentiality/integrity/authenticity. **Symmetric:** same key encrypt/decrypt (fast; key distribution problem). **Asymmetric:** public/private key pair — encrypt with public, decrypt with private; sign with private, verify with public. **Hashing:** one-way fingerprint; passwords stored as salted hashes, never plain. **Digital certificate** binds identity to public key via trusted authority; HTTPS uses TLS (outline).
**Security controls:** MFA, patching, firewall, least privilege, backups, user training against phishing. Encryption does not fix weak passwords or unpatched systems — defence in depth.
**Subnetting (IPv4).** IP address = network + host parts, split by subnet mask. CIDR /24 = mask 255.255.255.0, host bits 8, addresses 2⁸=256, usable hosts 254 (exclude network/broadcast). /26: host bits 6, 64 addresses, 62 usable, subnets in /24 = 4.
**Worked example.** Network 192.168.1.0/26. Block size 64. Subnets: .0, .64, .128, .192. Host range first subnet .1–.62, broadcast .63. Address 192.168.1.70 belongs to .64 subnet (hosts .65–.126, broadcast .127).
**Private addresses** (outline): 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16 — not routed on public internet; NAT translates.

| CIDR | Mask | Usable hosts |
|---|---|---|
| /24 | 255.255.255.0 | 254 |
| /25 | 255.255.255.128 | 126 |
| /26 | 255.255.255.192 | 62 |
| /30 | 255.255.255.252 | 2 |

**Summary points**
- Symmetric fast, asymmetric solves key exchange/signatures.
- Hash ≠ encryption (one-way).
- Usable hosts = 2^(host bits) − 2.

**Practice exercises**
1. Usable hosts /25. 2. Encrypt with which key for confidentiality to owner? 3. Why hash passwords? 4. Subnet of 192.168.1.130/26 network address.
**Answers:** 1. 126. 2. Recipient''s public key. 3. Breach doesn''t reveal plain passwords; verify by hashing attempt (salted). 4. 192.168.1.128.'),
(6, 'Artificial intelligence, machine learning and data science', '["6", "Artificial intelligence, machine learning and data science", "Emerging Tech"]'::jsonb, '### Week 6 — AI/ML/data science
- AI vs ML vs deep learning outline, supervised/unsupervised, training/test data, bias, data pipeline.', '**Meaning.** **AI** = systems performing tasks associated with human intelligence. **Machine learning (ML)** = AI that learns patterns from data rather than explicit rules only. **Deep learning** = ML with multi-layer neural networks (outline). **Data science** = collecting, cleaning, analysing, communicating data insights.

| Type | Learns from | Example |
|---|---|---|
| Supervised | Labelled examples | Spam/not-spam classifier |
| Unsupervised | Unlabelled structure | Customer clustering |
| Reinforcement | Rewards/penalties | Game/robot control outline |

**Pipeline:** problem → data collection → cleaning → features → train model → evaluate on **test data** (unseen) → deploy → monitor. Training accuracy alone misleads: **overfitting** memorises training data, fails new data. **Bias:** unrepresentative/biased training data produces unfair outputs; evaluate by groups, involve humans in high-stakes decisions. Explainability, privacy, consent, accountability: a named human remains responsible.
**Worked example.** Predict pass/fail from attendance/assignments. Train on past cohorts, test on held-out cohort. If test accuracy 78% vs training 99%, overfitting suspected. Features must not leak answer (e.g. final exam score predicting final result).
**Generative AI** produces text/images from patterns; outputs can be fluent and wrong (hallucination). Verify facts, cite sources, disclose assistance per school policy; never submit fabricated references/data.

**Summary points**
- ML learns from data; test on unseen data.
- Bias/overfitting/leakage are examination favourites.
- Human accountability remains.

**Practice exercises**
1. Supervised example. 2. Overfitting sign. 3. Why held-out test set?
**Answers:** 1. Labelled spam classifier. 2. High train, low test accuracy. 3. Estimate performance on new data.'),
(7, 'Cloud computing, IoT and embedded systems', '["7", "Cloud computing, IoT and embedded systems", "Systems/Networks"]'::jsonb, '### Week 7 — Cloud/IoT/embedded
- IaaS/PaaS/SaaS, virtualisation, sensors/actuators, microcontrollers, edge vs cloud.', '**Meaning.** **Cloud computing** delivers computing services over network on demand. Models: **IaaS** (virtual machines/storage), **PaaS** (platform to deploy apps), **SaaS** (ready software). Deployment: public/private/hybrid. Benefits: scalability, no upfront hardware; risks: connectivity, recurring cost, data jurisdiction/privacy, vendor lock-in.
**Virtualisation:** hypervisor runs multiple virtual machines on one physical server, improving utilisation/isolation.
**IoT:** connected devices with **sensors** (input: temperature, motion) and **actuators** (output: motor, valve, alarm) exchanging data. **Embedded system:** dedicated computer inside device (washing machine, ATM, car controller) — constraints: cost, power, real-time response, reliability.
**Edge vs cloud:** edge processes near device (low latency, works offline, less bandwidth); cloud offers heavy analysis/storage. Smart farm example: soil sensor → microcontroller (edge: irrigate if dry) → cloud dashboard/trends. Security: default passwords changed, updates, network segmentation; insecure IoT device endangers whole network.

```
Sensor -> Microcontroller (edge decision) -> Actuator
                    |
                    v
              Cloud storage/analysis/dashboard
```
*Labelled diagram: IoT/edge/cloud.*

**Summary points**
- IaaS/PaaS/SaaS = increasing provider management.
- Embedded = dedicated, constrained, often real-time.
- Edge for latency/offline; cloud for scale/analysis.

**Practice exercises**
1. SaaS example type. 2. Sensor vs actuator in automatic door. 3. Why edge in self-driving braking outline?
**Answers:** 1. Webmail/online office suite (type). 2. Motion sensor input; motor actuator. 3. Latency/safety — cannot wait for cloud round trip.'),
(8, 'HCI, software testing, quality and digital careers', '["8", "HCI, software testing, quality and digital careers", "Design/Project"]'::jsonb, '### Week 8 — HCI/testing/careers
- Usability principles, accessibility, unit/integration/system/acceptance testing, version control, careers/entrepreneurship ethics.', '**Meaning.** **Human-computer interaction (HCI)** designs usable systems: visibility of status, consistency, error prevention/recovery, recognition over recall, accessibility (contrast, text size, keyboard, screen reader, captions), localisation/language. **Usability testing:** real users attempt tasks; measure success/time/errors/satisfaction.
**Testing levels:** unit (function), integration (modules together), system (whole against requirements), acceptance (user confirms fitness). Test types: functional, boundary values, invalid input, performance, security. **Worked boundary test:** score 0–100 valid: test −1,0,100,101. Test case = input, expected output, actual, pass/fail.
**Version control** (e.g. Git concept): history, branches, collaboration, rollback. **Quality:** correctness, reliability, maintainability, security, usability — not only "it runs on my machine".
**Careers/entrepreneurship:** software developer, data analyst, network/security specialist, UI/UX designer, support technician, digital marketer, founder. Portfolio, communication, ethics, continuous learning matter. Freelance: written agreement, scope, payment milestones, intellectual property, no unpaid "exposure" traps, tax/legal duties outline — verify current rules.

| Test level | Question |
|---|---|
| Unit | Does function work alone? |
| Integration | Do modules work together? |
| System | Does whole meet requirements? |
| Acceptance | Does user accept it? |

**Summary points**
- Design for users incl. accessibility; test with users.
- Boundary/invalid tests find errors happy-path misses.
- Version control + documentation = maintainability.

**Practice exercises**
1. Boundary tests age 16–18 inclusive. 2. Acceptance testing by whom? 3. One accessibility feature.
**Answers:** 1. 15,16,18,19. 2. User/client. 3. e.g. captions/high contrast/keyboard navigation.'),
(9, 'Integrated revision (mixed timed drills + practical rehearsal)', '["9", "Integrated revision (mixed timed drills + practical rehearsal)", "All strands"]'::jsonb, '### Week 9 — Integrated revision
- Mixed theory, code trace, SQL, subnet, practical rehearsal; error log.', '**Meaning.** Mixed retrieval: architecture/OS, binary/encoding, programming trace, SQL, networks/subnet, security, web, SDLC/OOP/AI/cloud. Practical rehearsal under lab rules: save early, file naming, backup copy, print/export check.
**Mixed drill.** 1. Usable hosts /24. 2. BST in-order gives? 3. ACID D = ? 4. SaaS vs IaaS management. 5. Boundary tests for mark 0–50. 6. Hash vs encryption.
**Answers:** 1. 254. 2. Sorted order. 3. Durability. 4. SaaS provider manages software; IaaS user manages OS/apps. 5. −1,0,50,51. 6. One-way vs reversible with key.
**Technique.** Code trace with table of variables; SQL keywords order; subnet block size; define-then-example theory answers; practical: read all tasks first, easiest marks first, save/backup.
**Summary points**
- Trace, don''t guess code output.
- Practical marks lost by unsaved/wrongly named files — rehearse.

**Practice:** Complete drill timed; write one SQL SELECT with WHERE/ORDER BY from memory and check syntax.'),
(10, 'Original WAEC/NECO-style mock, answers, marking guide, technique', '["10", "Original WAEC/NECO-style mock, answers, marking guide, technique", "All strands"]'::jsonb, '### Week 10 — Mock
- Objective, theory, practical-style tasks; answers/marking/technique.', '**Section A — Objective.**
1. Requirements stage purpose: A code B discover what system must do C buy hardware D train users
2. Binary search complexity: A O(n) B O(n²) C O(log n) D O(1)
3. Encapsulation means: A inheritance B hiding data behind interface C copying code D sorting
4. ACID atomicity: A all or nothing B fast C encrypted D backed up
5. Usable hosts /26: A 64 B 62 C 126 D 254
6. Supervised learning needs: A labels B rewards only C no data D internet
7. SaaS example: A virtual server B online office suite C raw storage D cable
8. Boundary test for 0–100 includes: A 50 only B −1 and 101 C 200 D none
9. Hash function is: A reversible B one-way C compression only D key pair
10. Graph suits: A road network B stack C queue D register

**Section B — Theory/practical-style.**
1. Library system: two requirements, two test cases (input/expected).
2. Trace BST insert 40,20,60,10; in-order traversal.
3. Explain transfer transaction rollback with ACID.
4. Network 10.0.0.0/25: usable hosts, broadcast of first subnet.
5. Design Student class (attributes/methods) + validation rule; practical-style: write pseudocode to input 5 scores, output average and highest.

**Answers A:** 1 B 2 C 3 B 4 A 5 B 6 A 7 B 8 B 9 B 10 A.
**Answers B:** 1. e.g. issue/return, overdue list; issue already-loaned book → reject; return on time → no fine. 2. Root40,left20,right60,10 left of20; in-order 10,20,40,60. 3. Debit+credit atomic; crash → rollback, consistency preserved. 4. Host bits7 →126 usable; first subnet 10.0.0.0, broadcast 10.0.0.127. 5. Attributes name/score private, methods grade/set_score validating 0–100; pseudocode loop total/max, average=total/5 (accept any correct language/pseudocode).
**Marking guide.** Definitions, labelled diagrams, correct trace/table, units/addresses, validation, file/save steps in practical. Accept equivalent pseudocode; penalise unsafe security advice.
**Technique.** Read all, allocate time, trace code on paper, show subnet working, save/backup practical files, final check filenames/output.

**Hermes review:** Reviewed jointly with Hermes (Boxd); no content must-fix errors found; review-status line corrected.

## Appendix: Additional Worked Examples, Practical Tasks and Drills (Weeks 1-8)
### A1 SDLC case: attendance system
Problem: paper register slow, records lost. Feasibility: school has PC/printer, power backup limited, budget for scanner; operational: teachers need under two minutes per class. Requirements functional: register pupil, mark present/absent/late, daily summary, term report, search. Non-functional: backup daily, password roles, works offline, print A4. Design data Pupil(id,name,class), Attendance(id,pupil_id,date,status). Interface large buttons, class list. Build increment1 register/mark, increment2 reports. Tests: duplicate mark same pupil/date rejected; absent list correct; restore backup. Deployment parallel paper one week, train form teachers, support contact. Maintenance term rollover, archive.
Requirements elicitation table: interview principal goals, questionnaire teachers pain points, observation morning register timing, document existing report format. Conflict: principal wants instant SMS, budget/connectivity limits; prioritise core, phase SMS later. Scope statement prevents creep.
Gantt outline weeks:1 requirements,2 design,3-4 build,5 test,6 train/deploy,7 review. Dependency test after build, training after stable interface. Risk power: offline-first, UPS, autosave. Risk data loss: daily backup two locations. Risk resistance: involve teachers early, simple interface.
Agile sprint: two-week cycle demo working mark-attendance, feedback button size, next sprint reports. Waterfall sign-off requirements before build. Choice justified by changing user needs.

### A2 Structures and complexity further
Queue operations enqueue rear dequeue front: queue A,B,C dequeue A leaves B,C. Stack push A,B,C pop C leaves A,B. Applications queue print jobs, stack undo/browser back.
Graph representation adjacency list: A:B,C; B:A,D; C:A; D:B. Degree A2 B2 C1 D1. Path A-B-D length2 edges. Weighted graph road distances shortest path concept Dijkstra outline, no algorithm memorisation unless syllabus.
Hash collision: keys Ada/Bola hash same index, chaining store list at index, search compares keys. Load factor entries/buckets high slows. Hash function deterministic same key same index.
Big O constants ignored: 3n+5 is O(n), n^2+100n O(n^2) dominant. Small n simple linear may beat complex; complexity asymptotic.
Search comparison n=1,000,000 linear worst1,000,000 binary about20 because2^20=1,048,576. Calculation log2.
Sorting stability outline equal keys order preserved; choosing algorithm data size/order/memory.
Drill: structure undo stack, printer queue, family tree tree, friendship graph, dictionary hash. Complexity nested loops n x n O(n^2).

### A3 OOP further
BankAccount class attributes owner private balance, methods deposit amount>0, withdraw amount<=balance, get_balance. Invariant balance never negative unless overdraft agreed. Test deposit-500 rejected, withdraw excess rejected.
Inheritance SavingsAccount interest_rate add_interest; CurrentAccount overdraft_limit override withdraw. Polymorphism account.withdraw behaves by type.
Composition: School has Students list, Library has Books; has-a vs inheritance is-a. Prefect is-a Student, School has-a Students. Wrong inheritance creates nonsense.
Constructor initialises valid object. Getter/setter validation. Static/class attribute school_name shared outline.
UML relationships multiplicity 1 class many students. Method signature name parameters return.
Code trace object counter: create two Students, each own score, changing one does not change other instance attribute; class attribute shared caution.
Design task: Book title author isbn available methods borrow return; validation cannot borrow unavailable. Library search by title.
OOP errors: accessing private directly, forgetting self, subclass constructor not calling parent outline, inheritance for code reuse only without is-a.

### A4 Database further
Normalisation link SS2 applied: transaction table avoid repeating pupil name every loan, foreign keys integrity. Referential integrity cannot loan nonexistent book. Check constraint score0-100, unique admission number, not null name.
Index speeds search, slows insert/storage; index primary/foreign/search fields. Query plan outline.
Views virtual table restrict columns: teacher view names/class not guardian phone. Stored procedure outline.
Backup types full all, incremental since last backup, differential since full. Restore order full then incrementals. Retention, encryption, offsite, test.
Concurrency two librarians issue last copy: lock row/transaction isolation one succeeds other sees unavailable.
Data quality duplicates, missing, inconsistent formats; validation at entry, cleaning, audit.
Big data pipeline ingest store process analyse visualise; privacy minimisation collect only needed, anonymise aggregate.
SQL drill: SELECT name,class FROM Pupil WHERE class=''SS3'' ORDER BY name; UPDATE Book SET available=0 WHERE isbn=''123''; parameter placeholder ? for user input.
Answers explain WHERE filter ORDER sort, UPDATE without WHERE changes all rows danger.

### A5 Security/subnet further
Password security length unique MFA manager; phishing domain lookalike; software updates patch vulnerabilities; least privilege admin daily account separate.
Encryption at rest disk, in transit TLS, end-to-end messaging outline keys endpoints. Digital signature integrity authenticity non-repudiation outline, encryption confidentiality separate.
Hash salt unique random per password prevents rainbow table; slow hash outline. Checksum detects accidental corruption not malicious if attacker recomputes; signature/HMAC authenticates.
Firewall packet filter/stateful outline, allowlist, default deny. Antivirus/EDR, backup ransomware offline copy.
Subnet drill /27 host bits5 usable30 block32 subnets0,32,64...224. Address192.168.1.100/27 network96 broadcast127 hosts97-126. /29 usable6 block8. VLSM outline largest subnet first.
Private/public NAT port forwarding risk expose service; VPN encrypt tunnel remote access, not anonymity guarantee.
Incident response identify contain eradicate recover lessons, preserve evidence, notify per policy/law.

### A6 AI/data science further
Data types structured table, unstructured text/image, semi-structured JSON. Cleaning missing duplicates outliers encoding categories scaling outline.
Classification vs regression: pass/fail classification, score prediction regression, clustering unsupervised.
Confusion matrix accuracy precision recall outline: false positive spam filter blocks important mail, false negative spam passes; cost decides metric.
Feature leakage future information, target leakage direct answer. Train/test split random stratified outline, cross-validation.
Bias sources historical labels, sampling, measurement, deployment feedback. Fairness audit groups, human appeal.
Generative AI prompt/context, hallucination, copyright/plagiarism, disclosure, verify citations. AI tutor use explain/practice not submit dishonestly per policy.
Data visualisation bar compare line trend scatter relationship histogram distribution; misleading truncated axis.
Project: predict library overdue, features loan duration past returns, label overdue, test future term, privacy minimise.
Drill classify tasks, identify leakage, choose chart.

### A7 Cloud/IoT/embedded further
Cloud responsibility shared: provider physical/network, customer data/accounts/configuration. Misconfigured public storage customer fault.
Scaling vertical bigger machine horizontal more instances; load balancer outline. Availability zones redundancy backup.
Cost model pay-as-go idle resources waste, egress fees outline, budget alerts.
IoT protocol outline MQTT lightweight publish/subscribe sensors, HTTP web. Bandwidth/power constraints.
Embedded real-time hard deadline airbag, soft streaming. Firmware update security signed updates.
Sensor calibration accuracy precision sampling rate; actuator safety interlock.
Smart classroom CO2 sensor ventilation actuator dashboard; privacy camera/microphone consent minimisation.
Edge AI camera counts people locally sends aggregate not video privacy/bandwidth.
Failure modes connectivity power sensor drift; fail-safe state irrigation valve closed/open decision risk.

### A8 HCI/testing/careers further
Usability heuristics visibility status match real world user control consistency error prevention recognition flexibility aesthetic help. Error message specific recovery: Admission number must 6 digits, not Invalid.
Accessibility WCAG outline perceivable operable understandable robust; alt text, captions, contrast, keyboard focus, touch target.
User research persona task scenario prototype test iterate. A/B testing outline ethics consent.
Test design equivalence classes score invalid below valid above, boundary. Regression test after fix. Bug report steps expected actual severity environment screenshot.
Version control commit message branch merge conflict pull request review. Backup not version control history collaboration.
Portfolio projects README screenshots demo tests reflection. CV skills evidence. Interview explain tradeoff.
Freelance contract scope revisions payment IP confidentiality support period. Pricing cost time expenses profit tax outline verify.
Ethics dark patterns manipulative design, addictive features, data sale consent.

### A9 Practical rehearsal tasks
Spreadsheet: scores table formulas AVERAGE MAX MIN COUNTIF pass, conditional format, chart, print titles. Database: create table query report. Word: formatted proposal headings table contents page numbers. Presentation: title agenda content conclusion speaker notes accessibility contrast. Programming: input validation loop function file save. Web: semantic HTML CSS responsive form labels alt. Each save filename backup export PDF where directed check output.
Marking practical accuracy formulas not hard-coded totals, formatting consistent, file opens, print preview.

### A10 Mixed drill answers
1 SDLC requirements.2 graph routes.3 encapsulation.4 atomicity.5 /27 usable30.6 supervised labels.7 IaaS.8 boundary.9 hash one-way.10 stack undo.
Explain each one sentence, log error family.

## Appendix B: Practical and Theory Worked Set
Programming task scores validation: initialise total0 highest0 count0; loop input score while score<0 or >100 re-input; total+=score; if score>highest highest=score; count+=1; average total/count. Test scores80,100,60 average80 highest100; invalid101 rejected. Boundary0,100 accepted.
Database design school loan: Pupil(pupil_id PK,name,class), Book(isbn PK,title,author,available), Loan(loan_id PK,pupil_id FK,isbn FK,issue_date,return_date). Query overdue SELECT name,title,issue_date FROM Loan JOIN Pupil... JOIN Book... WHERE return_date IS NULL AND issue_date<cutoff. Parameter cutoff.
Network design school lab30 PCs subnet/26 usable62 gateway router switch server printer static addresses infrastructure DHCP pupils. Security WPA2/WPA3 strong passphrase verify, guest separation, updates, backup server.
Web page semantic header nav main section footer alt text labels contrast responsive CSS grid media query form validation server side.
Spreadsheet payroll gross hours*rate tax IF formula net; absolute reference tax rate; data validation; chart department totals pivot outline.
Security audit accounts MFA patch backup firewall permissions logs phishing training incident plan.
AI project dataset split leakage bias metric deployment monitoring.
Cloud migration benefits risks cost connectivity data protection exit plan.
HCI redesign error prevention confirmation destructive delete undo accessibility test five users tasks.
SDLC documentation requirements design test user manual maintenance.
Each answer define, apply scenario, justify tradeoff, state limitation.
## Appendix C: Code Tracing Bank
Loop total0 for i1to5 total+=i*i output55. While n>0 digit sum123=6. Array[4,9,2,9] max9 count max2. String length slicing reverse outline. Function factorial recursion base0!=1 5!=120 stack calls. Binary search sorted list mid comparisons. Bubble sort one pass largest end. SQL WHERE ORDER. HTML/CSS selector specificity inline id class element outline. Subnet block. OOP object trace. Trace table variable iteration output; do not run mentally skip.

## Appendix: Digital Technology Revision Question Bank with Answers
Use closed-book, then check. For each miss, return to the week named in scheme, redo one worked example, and retest next day. Explanation must accompany definition in essay answers; calculation must show formula and substitution.
1. **Q:** SDLC first stage? **A:** feasibility. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
2. **Q:** Requirements method? **A:** interview/questionnaire/observation. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
3. **Q:** Waterfall suits? **A:** stable requirements. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
4. **Q:** Agile suits? **A:** changing requirements. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
5. **Q:** BST search complexity balanced? **A:** O(log n). Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
6. **Q:** Graph application? **A:** road network. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
7. **Q:** Hash lookup average? **A:** O(1). Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
8. **Q:** Class definition? **A:** blueprint. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
9. **Q:** Object definition? **A:** instance. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
10. **Q:** Encapsulation? **A:** hide data controlled interface. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
11. **Q:** Inheritance? **A:** subclass reuses superclass. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
12. **Q:** ACID atomicity? **A:** all or nothing. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
13. **Q:** Backup test? **A:** restore verification. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
14. **Q:** SQL injection defence? **A:** parameterised queries. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
15. **Q:** Symmetric key? **A:** same key. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
16. **Q:** Asymmetric sign? **A:** private key. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
17. **Q:** Hash password? **A:** salted one-way. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
18. **Q:** Subnet /24 usable? **A:** 254. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
19. **Q:** Supervised learning? **A:** labelled data. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
20. **Q:** Overfitting? **A:** train high test low. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
21. **Q:** SaaS? **A:** ready software service. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
22. **Q:** IoT sensor? **A:** input device. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
23. **Q:** Actuator? **A:** output device. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
24. **Q:** Boundary test? **A:** edge values. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
25. **Q:** Version control? **A:** history collaboration. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.

### Self-marking rubric
Award recall for correct answer, method for formula/definition, application for example, evaluation for limitation/condition, communication for clear units/labels/conclusion. Record score by week, not only total, so revision targets weakest topic first.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'digital-technology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'economics', 'Economics', 'business', 4, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- Nigerian statistics, tax/policy rates, agency programmes change — teach mechanisms with illustrative numbers, verify current figures from CBN/NBS/Federal Ministry sources before stating as current fact.\n- Diagrams: label axes/curves, shifts vs movements; reward labelled diagram + explanation.\n- Models simplify: state assumptions and limits. MOA scaffold; re-check approved NERDC document/textbook.\n- Arithmetic verified; ₦ examples illustrative."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Aggregate demand, aggregate supply and the multiplier', '["1", "Aggregate demand, aggregate supply and the multiplier", "Macroeconomics"]'::jsonb, '### Week 1 — AD/AS/multiplier
- AD components, AS short/long run outline, equilibrium, MPC/MPS, multiplier k=1/(1−MPC).', '**Meaning.** **Aggregate demand (AD)** = total planned spending: AD = C + I + G + (X − M). AD slopes down: lower price level raises real purchasing power/exports competitiveness (outline). **Aggregate supply (AS)** = total output firms supply at each price level; short-run AS slopes up, long-run AS vertical at potential output (outline model).
**Equilibrium** where AD = AS determines real output and price level. AD increase (e.g. G rises) shifts AD right: output and prices rise (extent depends on spare capacity). Near full employment, mainly prices rise — demand-pull inflation risk. AS increase (productivity) shifts AS right: output rises, prices fall.

```
Price level ^
            |      AS
            |     /  \ AD2
            |    / /\ 
            |   / /  \ AD1
            |  / /
            +----------------> Real output
  AD shift right: higher output + price (labelled sketch)
```

**Multiplier.** Extra income is partly respent. **MPC** = ΔC/ΔY; **MPS** = ΔS/ΔY; MPC+MPS=1 (simple model, ignoring tax/imports). Multiplier k = 1/(1−MPC) = 1/MPS. With leakages (tax, imports) k smaller: k = 1/(MPS+MPT+MPM) outline.
**Worked example.** MPC=0.8 → k=1/0.2=5. Government spends ₦10bn (illustrative) → eventual income rise up to ₦50bn in simple model. If MPC=0.6, k=2.5, rise ₦25bn. Higher MPC → larger multiplier; more leakages → smaller. Time lags and capacity limits reduce real effect — state limits.
**Worked MPC.** Income rises ₦20,000, consumption rises ₦15,000: MPC=0.75, MPS=0.25, k=4.

**Summary points**
- AD=C+I+G+(X−M); shifts from components, not price level.
- Multiplier magnifies injections; leakages shrink it.
- Spare capacity decides output vs price effect.

**Practice exercises**
1. MPC=0.75, k? 2. ΔY=₦40,000, ΔC=₦30,000: MPC/MPS. 3. G rises, AD shift direction? 4. Productivity rises, AS shift?
**Answers:** 1. 4. 2. 0.75/0.25. 3. Right. 4. Right.'),
(2, 'Consumption, investment and the money market', '["2", "Consumption, investment and the money market", "Macroeconomics"]'::jsonb, '### Week 2 — Consumption/investment/money market
- APC/MPC, autonomous/induced investment, interest rate, money demand/supply diagram.', '**Meaning.** **Consumption function:** C = a + bY, a=autonomous consumption (at zero income, from savings/borrowing), b=MPC. **APC**=C/Y falls as income rises if a>0. **Investment** = spending on capital goods; **autonomous** (independent of income, e.g. new technology) vs **induced** (responds to income/demand — accelerator outline). Investment depends on interest rate (cost of borrowing/opportunity cost), expected profit, confidence, technology, tax.
**Money market:** demand for money (transactions, precautionary, speculative motives outline) slopes down against interest rate; money supply set by central bank (vertical in simple model). Equilibrium interest rate where demand=supply. Central bank increases supply → interest rate falls → borrowing/investment/consumption encouraged (transmission, with lags/bank behaviour limits).

```
Interest rate ^
              | \  Md    | Ms
              |  \       |
              |   \______|____ equilibrium
              |          |
              +----------------> Quantity of money
  Labelled sketch: Md down, Ms vertical.
```

**Worked example.** C=20+0.8Y (₦bn illustrative). Y=100 → C=100, APC=1.0. Y=200 → C=180, APC=0.9. MPC constant 0.8, APC falls. Saving S=Y−C=−20+0.2Y; at Y=100, S=0.
**Interest calculation link.** Borrow ₦1,000,000 at 20% simple for 1 year: interest ₦200,000. Project expected return must exceed cost + risk to proceed.
**Evaluation.** Low rates may not raise investment if confidence weak/banks risk-averse; high inflation expectations raise nominal rates. Distinguish nominal vs real interest rate: real ≈ nominal − inflation.

**Summary points**
- C=a+bY; APC falls, MPC is slope.
- Investment sensitive to interest/confidence/expected profit.
- Money supply ↑ → rate ↓ in simple model; transmission has limits.

**Practice exercises**
1. C=10+0.9Y, Y=100: C/APC. 2. Real rate if nominal 18%, inflation 12%. 3. Money supply falls, rate direction? 4. Autonomous investment example.
**Answers:** 1. C=100, APC=1.0. 2. ≈6%. 3. Rises. 4. e.g. firm adopts new technology regardless current income (sample).'),
(3, 'Labour market: wage determination and trade unions', '["3", "Labour market: wage determination and trade unions", "Micro/Macro"]'::jsonb, '### Week 3 — Labour market
- Demand/supply of labour, MRP, wage differentials, minimum wage, trade unions, monopsony outline.', '**Meaning.** Demand for labour is **derived demand** (from demand for product). Firms hire where **marginal revenue product (MRP)** = wage (MRP = MPP × MR; in perfect competition MR=price). Labour demand slopes down (diminishing MPP, substitution). Labour supply slopes up generally (higher wage attracts workers/hours), though backward-bending at very high wages outline.
**Wage differentials:** skill/education, danger/unpleasantness, region/cost of living, union strength, discrimination (inefficient/unfair), compensating differentials. **Minimum wage:** floor above equilibrium in simple model → employment falls, surplus labour; in monopsony (single employer) minimum wage can raise both wage and employment outline — model assumptions matter, evidence mixed, state both.
**Trade unions:** collective bargaining, wage/conditions, training/safety, representation. Benefits: counter employer power, productivity voice. Costs/risks: strikes output loss, insider protection harming unemployed, wage-push inflation if unmatched by productivity. **Collective bargaining** vs individual contract; industrial action lawful procedures outline — verify current labour law.

```
Wage ^
     | \ DL   / SL
     |  \    /
     |   \  /  equilibrium
     |    \/
     +----------------> Employment
  Labelled sketch.
```

**Worked MRP.** Worker adds 20 units/day, price ₦500/unit: MRP=₦10,000/day. Wage ₦8,000 → hire adds profit; wage ₦12,000 → not hire (other costs ignored).

**Summary points**
- Hire while MRP ≥ wage.
- Differentials have economic and institutional causes.
- Minimum wage/union effects depend on market structure.

**Practice exercises**
1. MPP=15, price ₦400: MRP. 2. Derived demand meaning. 3. One compensating differential. 4. Monopsony meaning.
**Answers:** 1. ₦6,000. 2. Labour demanded because product demanded. 3. e.g. danger pay. 4. Single/main buyer of labour.'),
(4, 'Industrialisation, SMEs and agricultural transformation', '["4", "Industrialisation, SMEs and agricultural transformation", "Nigerian Economy"]'::jsonb, '### Week 4 — Industrialisation/SMEs/agriculture
- Import substitution/export promotion, SME finance/constraints, agricultural value chains, mechanisation.', '**Meaning.** **Industrialisation** = rising share/importance of manufacturing/industry. Strategies: **import substitution** (produce locally what was imported) vs **export promotion** (produce for world market). Import substitution saves foreign exchange/builds skills but may shelter inefficiency/high prices. Export promotion earns foreign exchange/discipline of competition but exposed to world demand/standards.
**SMEs** (small/medium enterprises): employment, innovation, local supply chains. Constraints: finance (collateral/high rates), power, infrastructure, skills, multiple levies/regulation outline, market access. Support: credit guarantees, industrial clusters, training, digital payments/markets, standards — evaluate cost/targeting, avoid assuming every subsidy works.
**Agricultural transformation:** subsistence → commercial, mechanisation, improved seeds/fertiliser, irrigation, storage/processing (**value chain**: input→production→storage→processing→transport→market), land tenure, extension services, finance/insurance. Post-harvest loss reduction can raise effective supply without more land. Linkages: agriculture supplies industry raw materials/food; industry supplies tools/fertiliser; incomes create demand both ways.

| Strategy | Advantage | Risk |
|---|---|---|
| Import substitution | FX saving, learning | Inefficient monopoly, high prices |
| Export promotion | FX earning, competition | World shocks, standards barriers |
| Agro-processing | Value added, jobs, less waste | Power/transport/quality control |

**Worked value chain.** Raw cassava ₦100/kg illustrative; processed packaged flour sells equivalent ₦300/kg; value added ₦200 before processing costs — jobs/income stay local if power/quality/logistics solved.

**Summary points**
- Industrial strategy involves trade-offs, not slogans.
- SME constraints are finance + infrastructure + skills + markets.
- Value chains capture more income than raw sales.

**Practice exercises**
1. Import substitution risk. 2. Two SME constraints. 3. Value chain stages. 4. Post-harvest loss effect on supply.
**Answers:** 1. Inefficiency/high prices. 2. Finance, power (sample). 3. Input-production-storage-processing-transport-market. 4. Reduces effective supply, raises prices.'),
(5, 'Energy, diversification and environmental economics', '["5", "Energy, diversification and environmental economics", "Nigerian Economy"]'::jsonb, '### Week 5 — Energy/environment
- Oil dependence/diversification, renewable energy, externalities revisited applied, climate/carbon outline.', '**Meaning.** **Diversification** reduces dependence on one revenue/export source (e.g. oil) by developing agriculture, manufacturing, services, solid minerals, creative/digital economy. Oil dependence risks: price volatility, exchange-rate pressure, neglect of other sectors (**Dutch disease** outline: resource boom appreciates currency, hurts other exports), environmental damage.
**Energy economics:** reliable affordable power lowers production cost; generation/transmission/distribution must all work. Renewable energy (solar/hydro/wind outline) low running emissions but intermittency/storage/grid costs; fossil fuels dispatchable but emissions/price risk. Energy mix judgement weighs cost, reliability, access, environment.
**Environmental economics:** pollution = negative externality; market overproduces polluting good. Remedies: regulation/standards, pollution tax, tradable permits outline, subsidies for clean technology, property rights where feasible. **Climate change:** greenhouse gases, adaptation (flood defences, drought crops) vs mitigation (cut emissions). Costs/benefits across generations — discounting debate outline. Nigerian application: gas flaring, oil spills, flooding, desertification — verify current facts before teaching specifics.

```
Price/Cost ^   MSC (social)
            |    /  MPC (private)
            |   /  /
            |  /  /   Demand
            | /  /   /
            +--------------> Quantity
  Social optimum < market quantity with pollution (sketch)
```

**Worked externality.** Private cost ₦100/unit, external damage ₦30, social cost ₦130. Pollution tax ₦30/unit aligns private with social cost in simple model.

**Summary points**
- Diversification = resilience against shocks.
- Pollution tax internalises external cost.
- Energy choices trade cost/reliability/access/environment.

**Practice exercises**
1. Dutch disease outline. 2. Tax to internalise ₦40 external cost. 3. Adaptation example. 4. Diversification benefit.
**Answers:** 1. Resource boom appreciates currency, harms other exports. 2. ₦40/unit. 3. Flood defences/drought-resistant crops. 4. Stable revenue/exports/jobs.'),
(6, 'International finance, globalisation and AfCFTA', '["6", "International finance, globalisation and AfCFTA", "International"]'::jsonb, '### Week 6 — International finance/globalisation
- IMF/World Bank/AfDB roles outline, FDI, multinational firms, AfCFTA opportunities/risks, globalisation evaluation.', '**Meaning.** **IMF:** monetary cooperation, surveillance, lending for balance-of-payments crises with conditions. **World Bank:** development lending/projects/knowledge. **African Development Bank:** regional development finance. Distinguish crisis lending vs development finance; conditionality debate: reform discipline vs sovereignty/social cost — evaluate with evidence, not slogans.
**FDI** (foreign direct investment): lasting ownership/control (factory, subsidiary) vs portfolio investment (shares/bonds, more mobile). Multinational firms bring capital/technology/jobs/exports; risks profit repatriation, transfer pricing outline, crowding local firms, environmental/labour standards.
**Globalisation:** increasing integration of trade, finance, technology, culture. Benefits: larger markets, cheaper goods, technology transfer. Risks: shocks spread, inequality, cultural/industrial pressure. **AfCFTA** (African Continental Free Trade Area): reduce intra-African tariffs/barriers, larger market, value chains; challenges: infrastructure, rules of origin, standards, adjustment for vulnerable producers, implementation — verify current status/trading facts before teaching.

| Institution/flow | Main role |
|---|---|
| IMF | BOP crisis lending, surveillance |
| World Bank | Development projects/finance |
| FDI | Ownership/control investment |
| Portfolio | Securities, mobile |

**Worked evaluation.** AfCFTA helps Nigerian manufacturer sell to larger market (scale economies) but exposes it to stronger competitors; net effect depends on power/logistics/standards/finance reforms at home.

**Summary points**
- IMF ≠ World Bank; FDI ≠ portfolio.
- Globalisation/AfCFTA create gains and adjustment costs.
- Domestic competitiveness decides who benefits.

**Practice exercises**
1. IMF vs World Bank. 2. FDI example. 3. AfCFTA opportunity + challenge. 4. Portfolio risk.
**Answers:** 1. Crisis/monetary vs development. 2. Foreign firm builds factory. 3. Larger market; infrastructure/standards. 4. Rapid outflow/volatility.'),
(7, 'Economic planning, privatisation and deregulation', '["7", "Economic planning, privatisation and deregulation", "Policy"]'::jsonb, '### Week 7 — Planning/privatisation
- Development planning, privatisation/commercialisation/deregulation arguments, regulation, public-private partnership.', '**Meaning.** **Economic/development planning:** government sets targets/priorities, allocates resources/projects over period. Strengths: coordination, infrastructure, social goals. Weaknesses: poor data, corruption, rigid targets, political change, implementation gap. **Privatisation:** transfer state ownership to private. **Commercialisation:** state firm run commercially without ownership transfer. **Deregulation:** remove/reduce rules restricting entry/prices. **Regulation** remains needed for monopoly/safety/environment. **PPP:** public-private partnership shares finance/risk/operation by contract.
**Arguments privatisation:** efficiency incentives, investment, reduced fiscal burden, competition if market opened. Against: private monopoly, job losses, undervaluation/corruption in sale, neglect of social service/unprofitable areas. Outcome depends on competition + regulator + transparent sale — ownership alone guarantees nothing.
**Worked judgement.** Privatising a firm in competitive market with strong regulator likely improves efficiency; selling sole water provider without price/quality regulation risks exploitation. Same policy, different market structure, different verdict.

| Policy | Ownership | Key condition |
|---|---|---|
| Privatisation | Private | Competition/regulation/transparency |
| Commercialisation | State | Hard budget, managerial autonomy |
| Deregulation | Either | Entry actually possible |
| PPP | Shared contract | Risk allocation clear |

**Summary points**
- Distinguish privatisation/commercialisation/deregulation.
- Market structure + regulation decide outcomes.
- Planning fails at implementation/data, not only ideas.

**Practice exercises**
1. Commercialisation vs privatisation. 2. When privatisation risky? 3. PPP meaning. 4. Planning weakness.
**Answers:** 1. State ownership retained vs transferred. 2. Natural monopoly, weak regulation. 3. Public-private partnership. 4. Poor data/implementation (sample).'),
(8, 'Economic data: index numbers, charts and data response', '["8", "Economic data: index numbers, charts and data response", "Quantitative"]'::jsonb, '### Week 8 — Data/index numbers
- Price index, inflation from CPI, real vs nominal, charts/tables, data-response technique.', '**Meaning.** **Index number** measures change relative to base year (=100). Price index = (current price/base price)×100 for single item; CPI weights basket by spending shares. **Inflation rate** = % change in CPI. **Nominal** values in current prices; **real** values adjusted for inflation: Real ≈ Nominal/(price index/100).
**Worked example 1.** Rice ₦40,000 base, ₦60,000 now: index=150, price rise 50%.
**Worked example 2.** CPI 200 → 220: inflation=(20/200)×100=10%.
**Worked example 3.** Nominal wage ₦150,000, price index 150 (base100): real wage in base prices=150,000/1.5=₦100,000. If nominal wage rises 10% and inflation 15%, real wage falls ≈4.3% (1.10/1.15−1=−0.0435).
**Charts:** bar (compare), line (trend), pie (shares, must sum 100%). Data response: read title/units/base year, quote figures with dates, calculate change, explain cause/effect with theory, evaluate limits (base year, basket, informal economy, revisions).
**Weighted index outline.** Basket: food weight 60%, transport 40%; food index120, transport110: CPI=0.6×120+0.4×110=72+44=116.

| Term | Formula |
|---|---|
| Price index | current/base×100 |
| Inflation | ΔCPI/old CPI×100 |
| Real value | nominal/(index/100) |

**Summary points**
- Base year =100; quote units/dates.
- Inflation is rate of change of CPI, not price level.
- Real vs nominal decides living standards.

**Practice exercises**
1. Price 80→100 index/rise. 2. CPI 250→275 inflation. 3. Nominal ₦200,000 index200 real. 4. Weighted: weights 50/50 indices130/110.
**Answers:** 1. 125; 25%. 2. 10%. 3. ₦100,000. 4. 120.'),
(9, 'Integrated revision (mixed timed drills + diagram clinic)', '["9", "Integrated revision (mixed timed drills + diagram clinic)", "All strands"]'::jsonb, '### Week 9 — Integrated revision
- Diagram clinic, calculation drills, essay plans, Nigerian application.', '**Meaning.** Rotate: micro diagrams (demand/supply, elasticity, costs, markets), macro (AD/AS, multiplier, policy), international (trade/BOP/exchange), Nigerian economy, data/calculations. Essay structure: define, explain with diagram/calculation, Nigerian application, evaluation, conclusion.
**Diagram clinic.** Axes labelled, curves named, shift arrows, equilibrium marked, explanation references diagram. Movement along vs shift of curve is most common diagram error.
**Mixed drill.** 1. MPC0.9 k? 2. CPI100→108 inflation. 3. MRP MPP10 price₦700. 4. AD components. 5. Privatisation condition. 6. Real rate nominal20 inflation14.
**Answers:** 1. 10. 2. 8%. 3. ₦7,000. 4. C+I+G+(X−M). 5. Competition/regulation. 6. ≈6%.
**Summary points**
- Define-explain-apply-evaluate-conclude.
- Every calculation: formula, substitution, unit, interpretation.

**Practice:** Complete drill; draw AD shift + AS shift from memory, label fully.'),
(10, 'Original WAEC/NECO-style mock, answers, marking guide, technique', '["10", "Original WAEC/NECO-style mock, answers, marking guide, technique", "All strands"]'::jsonb, '### Week 10 — Mock
- Objective, essay, data response; answers/marking/technique.', '**Section A — Objective.**
1. MPC=0.8, multiplier A 1.25 B 4 C 5 D 8
2. AD component: A C B savings only C tax only D imports only
3. C=20+0.8Y, Y=100, C= A 80 B 100 C 120 D 20
4. MRP = A MPP×MR B wage×hours C price×quantity sold only D profit−cost
5. Import substitution risk: A inefficiency B FX earning C competition D export growth
6. Pollution tax purpose: A internalise external cost B raise price only C ban production D subsidise pollution
7. IMF main role: A BOP crisis lending B build schools only C set wages D print naira
8. Commercialisation: A state ownership, commercial running B sell firm C remove all rules D foreign ownership
9. CPI 200→230 inflation: A 30% B 15% C 13% D 230%
10. Real wage falls when: A nominal rise < inflation B nominal rise > inflation C prices fall D wage constant, deflation

**Section B — Essay/data (choose as teacher directs).**
1. Explain multiplier with MPC=0.75 and ₦20bn injection; evaluate limits.
2. Discuss privatisation arguments; judgement by market structure.
3. Data: CPI 2022=100, 2023=115, 2024=138 (illustrative). Calculate inflation 2023, 2024; nominal wage ₦138,000 in 2024, real wage base prices; comment living standards if 2022 wage ₦100,000.
4. Evaluate AfCFTA for Nigerian manufacturers.

**Answers A:** 1 C 2 A 3 B 4 A 5 A 6 A 7 A 8 A 9 B 10 A.
**Answers B:** 1. k=4, rise up to ₦80bn simple model; leakages/capacity/lags/confidence limit. 2. Efficiency/investment vs monopoly/jobs/social; competition+regulator decisive. 3. 2023:15%; 2024:(23/115)=20%; real=138,000/1.38=₦100,000; same real as 2022, no gain despite nominal rise. 4. Larger market/scale/value chains vs competition/infrastructure/standards; domestic reforms decide.
**Marking guide.** Definition, mechanism, diagram/calculation with units, Nigerian application, evaluation, conclusion. Data answers must quote figures/dates. No credit for memorised current statistics without source/date.
**Technique.** Plan essay points, label diagrams, formula-substitution-interpretation, allocate time by marks, conclusion judgement.

**Hermes review:** Reviewed jointly with Hermes (Boxd); must-fix correction applied (expenditure vs saving-investment identity).

## Appendix: Additional Worked Examples, Diagrams and Drills (Weeks 1-8)
### A1 AD/AS and multiplier further
Components table C household consumption, I firm investment, G government spending, X exports, M imports. Tax rise reduces C/I AD left. Export rise AD right. Oil price shock raises costs AS left stagflation output down prices up. Productivity AS right.
Output gap recessionary actual below potential unemployment; inflationary above potential pressure prices/wages. Policy demand management limits supply constraints.
Multiplier rounds MPC0.8 injection100: income100 spend80, next64,51.2 sum approaches500. Series100/(1-.8). Leakages tax imports saving each round.
Accelerator outline investment responds change output: demand growth slows investment may fall sharply volatility.
Fiscal crowding out government borrowing raises interest reduces private I partial offset; spare capacity/monetary accommodation conditions.
Drill MPC0.9 k10 injection5bn rise50bn simple. MPS0.4 MPC0.6 k2.5. AD shift tax cut right. AS shift wage cost rise left.
Diagram explanation sentence reference axes equilibrium E1 E2 price/output changes.

### A2 Consumption investment money further
Consumption determinants income wealth interest expectations credit demographics. Investment determinants expected return interest technology capacity utilisation confidence tax political stability.
Marginal efficiency capital outline project return10m cost8m profit2m proceed if finance cost/risk below return. Discounting outline future naira less value present.
Money demand transactions income, precautionary uncertainty, speculative interest opportunity cost bonds. Liquidity preference.
Central bank tools policy rate open market reserve requirements outline transmission bank lending asset prices exchange rate expectations.
Quantitative easing outline asset purchases when rates low, inflation/asset price risks verify context.
Real/nominal drill nominal24 inflation18 real approx6 exact1.24/1.18-1=5.08 percent. Teach approximation label.
Expenditure identity Y=C+I+G+X-M; leakages/injections equilibrium outline (closed economy basic saving-investment equilibrium S=I).

### A3 Labour further
Labour supply determinants population participation education migration retirement childcare transport. Demand determinants product demand productivity wage capital price.
Elasticity labour demand substitution capital share time. Automation complements/substitutes tasks.
Human capital education health training raises productivity wage; signalling debate.
Discrimination taste/statistical outline equal pay law enforcement verify.
Gig/platform work flexibility insecurity benefits classification debate.
Minimum wage diagram floor employment demand quantity surplus supply-demand; monopsony diagram outline.
Union bargaining power scarcity skills strike fund employer alternatives law.
Drill MRP20x600=12000. Wage differential danger. Derived demand. Monopsony single buyer.

### A4 Industrialisation further
Structural transformation agriculture share falls industry/services rise productivity. Premature deindustrialisation outline services low productivity.
Industrial policy clusters special economic zones local content standards finance infrastructure; picking winners corruption risk evaluation sunset clauses.
SME formalisation benefits finance contracts costs tax regulation; graduated compliance.
Agriculture productivity land labour capital technology extension irrigation storage roads market information insurance.
Food security availability access utilisation stability. Import dependence exchange rate.
Value chain upgrading processing branding logistics quality certification export standards.
Cooperatives bulk input bargaining credit governance audit.
Drill import substitution, export promotion, SME constraint, value added calculation raw200 processed550 costs150 net value added200? Gross550-200-150=200.

### A5 Energy environment further
Energy access cooking electricity productive use. Tariff cost reflective affordability subsidy targeting lifeline.
Renewable intermittency storage demand response grid interconnection. Solar mini-grid rural.
Externality positive education vaccination research subsidy; negative pollution congestion tax/regulation.
Carbon tax price certainty emissions uncertain; cap trade quantity certainty price volatile.
Common resources tragedy overfishing grazing quotas rights community management.
Sustainable development meet present without compromising future; intergenerational equity.
Climate adaptation flood drainage early warning resilient crops insurance; mitigation efficiency renewables methane.
Drill external cost50 tax50; Dutch disease; diversification; adaptation vs mitigation.

### A6 International finance further
Exchange rate link exports imports inflation debt foreign currency. Depreciation competitiveness J-curve outline contracts quantities lag.
Capital flows FDI stable technology, portfolio volatile, remittances household consumption investment, aid grants loans conditionality.
Debt sustainability debt service revenue exports growth interest currency. Restructuring relief outline.
Trade finance letters credit payment risk export insurance outline.
AfCFTA rules origin prevent transshipment, tariff phase, services digital trade protocols verify status.
Global value chains design components assembly branding distribution value capture.
Multinational transfer pricing tax base erosion regulation country reporting outline.
Drill IMF World Bank FDI portfolio AfCFTA opportunity challenge.

### A7 Planning privatisation further
Market failure public goods externalities monopoly information equity justify intervention; government failure corruption capture poor information unintended.
Regulatory capture regulator serves industry; independence transparency appointments.
Natural monopoly water electricity network duplication wasteful price cap quality regulation.
Public enterprise reform performance contract board autonomy hard budget audit.
PPP risk construction demand maintenance finance allocation value money contingent liability.
Industrial planning indicative targets private incentives vs command allocation.
Evaluation counterfactual what would happen otherwise, baseline indicators.
Drill commercialisation privatisation deregulation PPP natural monopoly.

### A8 Data further
Mean median mode range data; skewed income median better. Percentage point vs percent: inflation20 to15 fall5 percentage points,25 percent relative.
Growth rate compounding GDP. Per capita total/population. Real GDP deflator.
Correlation scatter causation third variable. Sample survey bias margin.
Index basket weights base revision chain linking outline.
Chart reading title axis unit source date trend anomaly compare calculate.
Data table practice illustrative exports2022 80,2023 100,2024 90 index base2022 100,125,112.5 growth25 percent then-10 percent.
Nominal wage rise12 inflation20 real1.12/1.20-1=-6.67 percent.
Weighted CPI food70 index130 transport30 index110=124.
Essay data quote figures not vague increased greatly.

### A9 Essay plans
Multiplier plan define MPC injection rounds leakages capacity evaluation.
Privatisation plan arguments market structure regulator judgement.
AfCFTA plan market scale competition infrastructure standards domestic reform.
Labour plan MRP demand supply differentials unions minimum wage evaluation.
Environment plan externality diagram tax regulation equity competitiveness.
Data plan calculate interpret theory limits conclusion.
Each point example Nigeria illustrative/current verified source.

### A10 Mixed drill
MPC0.6 k2.5; CPI180-198 inflation10; MRP12x7509000; AD tax rise left; SME finance; pollution tax; IMF crisis; commercialisation state; real wage; AfCFTA market.
Answers explain mechanism one line.

## Appendix B: Worked Essay and Data Set
Multiplier essay: injection road spending income workers suppliers consumption rounds MPC0.75 k4 initial20bn eventual80bn simple. Leakages tax imports saving, capacity inflation, lags, confidence, crowding out evaluation. Conclusion magnitude conditional.
AD/AS essay demand stimulus recession spare capacity output employment; full employment inflation; supply reform productivity long run.
Labour essay wage determination MRP supply institutions differentials minimum wage monopsony union evaluation.
Industrialisation essay strategy finance power skills standards clusters export discipline SME agriculture linkages.
Environment essay externality diagram tax regulation permits equity competitiveness revenue use.
AfCFTA essay market scale value chain competition infrastructure rules origin adjustment domestic reform.
Privatisation essay efficiency monopoly regulation transparency social service judgement.
Data set illustrative GDP nominal2022 100tn2023 120tn price index100 to115 real2023=104.35tn base growth4.35 percent not20. Population growth3 percent real per capita growth approx1.31 percent exact1.0435/1.03-1.
Unemployment data labour force50m unemployed5m rate10 percent; discouraged workers not counted definition limits.
Trade data exports80 imports100 deficit20; export growth25 percent to100 balance if imports constant.
Budget revenue12 expenditure15 deficit3; debt service4 revenue share33.3 percent sustainability depends growth interest.
Each data answer quote calculate interpret evaluate.
## Appendix C: Diagram Bank Descriptions
AD/AS shifts, money market, labour market, externality MSC MPC demand, minimum wage floor, monopoly link SS2, demand supply tax subsidy retrieval, elasticity revenue, cost curves MRMC, indifference budget, BOP exchange rate. Every diagram axes curves equilibrium shift explanation. Practice draw from memory label check.

## Appendix: Economics Revision Question Bank with Answers
Use closed-book, then check. For each miss, return to the week named in scheme, redo one worked example, and retest next day. Explanation must accompany definition in essay answers; calculation must show formula and substitution.
1. **Q:** AD formula? **A:** C+I+G+(X-M). Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
2. **Q:** MPC0.5 multiplier? **A:** 2. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
3. **Q:** MPS0.2 multiplier? **A:** 5. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
4. **Q:** Consumption function slope? **A:** MPC. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
5. **Q:** APC formula? **A:** C/Y. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
6. **Q:** Real interest approx? **A:** nominal-inflation. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
7. **Q:** Money supply rise rate? **A:** falls simple model. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
8. **Q:** MRP formula? **A:** MPP x MR. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
9. **Q:** Derived demand? **A:** product demand causes labour demand. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
10. **Q:** Monopsony? **A:** single labour buyer. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
11. **Q:** Import substitution? **A:** produce locally replace imports. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
12. **Q:** Export promotion? **A:** produce world market. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
13. **Q:** SME constraint? **A:** finance/power/skills. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
14. **Q:** Value chain? **A:** input to market stages. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
15. **Q:** Diversification? **A:** reduce dependence. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
16. **Q:** Dutch disease? **A:** resource boom harms other exports. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
17. **Q:** Pollution tax? **A:** internalise external cost. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
18. **Q:** IMF role? **A:** BOP crisis lending. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
19. **Q:** World Bank role? **A:** development finance. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
20. **Q:** FDI? **A:** ownership control. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
21. **Q:** AfCFTA? **A:** African free trade area. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
22. **Q:** Privatisation? **A:** state to private ownership. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
23. **Q:** Commercialisation? **A:** state firm commercial running. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
24. **Q:** CPI inflation? **A:** percentage change CPI. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
25. **Q:** Real value? **A:** nominal divided index factor. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.

### Self-marking rubric
Award recall for correct answer, method for formula/definition, application for example, evaluation for limitation/condition, communication for clear units/labels/conclusion. Record score by week, not only total, so revision targets weakest topic first.

## Appendix D: Nigerian Application and Evaluation Prompts
For every topic, application must be mechanism-based and dated if statistics used. Multiplier: public works income respent locally, leakages imports/tax, capacity power/materials. Labour: skills mismatch, informal work, productivity, wage floor enforcement. Industrialisation: power, logistics, finance, standards, clusters, export markets. Agriculture: inputs, extension, irrigation, storage, processing, roads, insurance. Energy: generation transmission distribution, tariffs, renewables, gas, diversification revenue. Trade/AfCFTA: competitiveness, rules of origin, border procedures, standards, adjustment support. Privatisation: competition, regulator, transparency, service obligations. Data: source, base year, basket, informal economy, revisions.
Evaluation sentence frames: "Effect depends on...", "In short run... in long run...", "Benefit to... cost to...", "Model assumes... in reality...", "Policy works if complementary reform...". Conclusion judgement conditional, not absolute.
Common essay errors: definition omitted, diagram unlabelled, shift/movement confused, calculation no interpretation, Nigerian example memorised undated, list no explanation, conclusion contradicts body.
Final checklist: define, mechanism, diagram/calculation, application, evaluation, conclusion, units, time.

### Extra data drills
1. Exports index base100 rises to125: growth25%. 2. Imports fall200 to180: -10%. 3. Wage100k to115k inflation20%: real95,833 base, fall4.17%. 4. MPC0.85 k6.67. 5. CPI300 to315 inflation5%. 6. MRP8x900=7200. 7. Budget deficit expenditure18 revenue15=3. 8. Debt service6 revenue20=30%. 9. Real GDP nominal150 index125=120. 10. Unemployment6 labour60=10%. Show formula substitution interpretation each. Source date unit base year quoted. Percentage point distinguished percent. Real nominal distinguished. Correlation causation distinguished.

Teacher note: set one diagram, one calculation and one evaluation paragraph weekly; mark mechanism not memorised phrase; require source/date for any current Nigerian statistic; revisit SS1 elasticity/costs and SS2 policy/trade in Week9 mixed sets so final mock integrates whole senior course rather than SS3 weeks alone. Learners keep formula/error log and retest missed calculations after forty-eight hours.

Teacher note: set one diagram, one calculation and one evaluation paragraph weekly; mark mechanism not memorised phrase; require source/date for any current Nigerian statistic; revisit SS1 elasticity/costs and SS2 policy/trade in Week9 mixed sets so final mock integrates whole senior course rather than SS3 weeks alone. Learners keep formula/error log and retest missed calculations after forty-eight hours.

Teacher note: set one diagram, one calculation and one evaluation paragraph weekly; mark mechanism not memorised phrase; require source/date for any current Nigerian statistic; revisit SS1 elasticity/costs and SS2 policy/trade in Week9 mixed sets so final mock integrates whole senior course rather than SS3 weeks alone. Learners keep formula/error log and retest missed calculations after forty-eight hours.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'economics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'citizenship-heritage-studies', 'Citizenship and Heritage Studies', 'social', 5, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- Topic titles/scope/ceilings not verified document-by-document against live official NERDC revised curriculum in this run. Re-check official document and school approved scheme/textbook before printing.\n- Constitutional references: Constitution of the Federal Republic of Nigeria 1999 (as amended). Verify section numbers/amendments in current official text. Current national anthem \"Nigeria, We Hail Thee\" (re-adopted 29 May 2024).\n- Whether/how WAEC/NECO examine this subject in a given year and paper pattern must be confirmed; practice is WAEC/NECO-style.\n- Ethnic/religious/traditional content factual/respectful; never rank cultures/religions. Current-affairs facts change — verify; notes use offices/institutions, not named current holders.\n- Confirm school position/consent/safeguarding for community service, voter education, heritage visits, guest speakers. Teach lawful civic action; never encourage confrontation with armed actors or unlawful protest."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Constitutional democracy in practice: judicial review, amendment, emergencies', '["1", "Constitutional democracy in practice: judicial review, amendment, emergencies", "Democracy"]'::jsonb, '### Week 1 — Constitutional democracy in practice
- Supremacy applied, judicial review, amendment debate, emergency powers with controls, unconstitutional change.', '**Meaning.** SS2 defined constitution/constitutionalism. SS3 applies them: **judicial review** is courts declaring laws/actions inconsistent with constitution void; **amendment** lawfully changes constitution by special procedure; **emergency powers** temporarily expand executive action within constitutional controls for genuine crisis.
**Supremacy in practice.** Constitution supreme (s.1 outline): inconsistent law void to extent of inconsistency. Every arm, including security agencies and local governments, acts within law. Court orders obeyed even by government that dislikes them — test of constitutionalism.
**Amendment debate.** Arguments for difficulty: stability, minority protection, prevent temporary majority rewriting rules. Against excessive rigidity: outdated provisions, reform blocked, pressure for extra-constitutional change. Nigerian amendment requires legislative supermajorities and state houses concurrence for many provisions (verify exact thresholds/procedure officially; do not teach from memory).
**Emergency.** Genuine threats (war, disaster, breakdown of public order outline) may justify proclamation with legislative approval/time limits/judicial oversight as constitution provides. Emergency inside constitution, not above it: rights restrictions only as law permits, proportionate, temporary.
**Unconstitutional change of government** (coup, refusal to leave after lawful term/election) undermines sovereignty of people; regional bodies (AU/ECOWAS outline) oppose it. Citizens defend constitution by lawful means: vote, courts, peaceful advocacy, accurate information.

```
Constitution (supreme)
   |        |         |
Legislature Executive Judiciary (review)
   \________|________/
     all bound; courts declare inconsistency void
```
*Labelled diagram: supremacy/judicial review.*

**Case scenario.** Governor orders closure of newspaper without court order/law. Analysis: freedom of expression/press (Chapter IV outline), executive exceeds power, court can review/void, damages/apology remedies outline. Define → identify right/power → apply → conclude lawful route.

**Summary points**
- Judicial review enforces supremacy.
- Amendment lawful but deliberately difficult.
- Emergency powers temporary, controlled, proportionate.

**Practice exercises**
1. Judicial review meaning. 2. Why amendment thresholds high? 3. Emergency power limit. 4. Lawful citizen response to unconstitutional order.
**Answers:** 1. Courts void unconstitutional laws/actions. 2. Stability/minority protection. 3. Legislative/judicial control, time/proportionality. 4. Court challenge, peaceful lawful advocacy, vote — no violence.'),
(2, 'Rights enforcement and inclusion: courts, FOI, disability/gender/child rights', '["2", "Rights enforcement and inclusion: courts, FOI, disability/gender/child rights", "Rights"]'::jsonb, '### Week 2 — Rights enforcement/inclusion
- Enforcement routes, legal aid/NHRC outline, Freedom of Information outline, inclusion laws/policies outline, responsibilities.', '**Meaning.** Rights without remedy are promises. Enforcement routes: courts (fundamental rights enforcement procedure outline), National Human Rights Commission (investigate/promote outline), Legal Aid Council (assistance for indigent outline), ombudsman/Public Complaints Commission outline, police complaints/safeguarding routes, media/civil society advocacy. Verify current mandates/procedures officially.
**Freedom of Information** (FOI Act outline): any person may request public records, agencies respond within statutory framework with exemptions (security/privacy outline). Transparency supports accountability; request lawfully, keep records, appeal refusals through proper channels.
**Inclusion.** Disability rights (accessibility, non-discrimination outline — Discrimination Against Persons with Disabilities (Prohibition) Act outline, verify), gender equality/non-discrimination, child rights (Child''s Rights Act/domestication varies by state outline — verify school state position), rights of minorities/older persons. Inclusion is design: ramps, large print, sign interpretation, safe reporting, language access where feasible.
**Duties balance.** Rights exercised with respect for others'' rights/public order as law provides. Restrictions relating to incitement, defamation or privacy depend on applicable law and circumstances; not every instance is automatically unlawful — verify legal definitions; teach respectful speech regardless.
**Worked scenario.** Pupil using wheelchair cannot enter examination hall. Issue: dignity/non-discrimination/accessibility. Action: school management provides accessible venue/adjustment, document need early, escalate through proprietor/ministry if unresolved — dignity, not charity.

| Route | Use |
|---|---|
| Court | Binding declaration/order/compensation outline |
| NHRC | Complaint/investigation/promotion outline |
| Legal Aid | Representation for those who cannot afford |
| FOI request | Public records/transparency |

**Summary points**
- Know route, evidence, timeline, remedy sought.
- Inclusion by design, not favour.
- Rights + duties + lawful limits together.

**Practice exercises**
1. FOI purpose. 2. Legal aid for whom? 3. Inclusion adjustment example. 4. Right limit example.
**Answers:** 1. Access public records/accountability. 2. Indigent persons (outline). 3. Ramp/accessible hall. 4. Expression limited by defamation/incitement law outline.'),
(3, 'Public accountability: audit, anti-corruption and oversight institutions', '["3", "Public accountability: audit, anti-corruption and oversight institutions", "Accountability"]'::jsonb, '### Week 3 — Public accountability
- Separation applied: audit, legislative oversight, anti-graft institutions outline, procurement/transparency, whistleblowing protection outline.', '**Meaning.** **Accountability** = power-holders explain decisions, records are checked, wrongdoing sanctioned. **Oversight:** legislature approves budget, committees summon officials, questions/motions; Auditor-General audits public accounts (outline); judiciary reviews legality; media/civil society scrutinise.
**Anti-corruption institutions outline:** EFCC (economic/financial crimes), ICPC (corrupt practices), Code of Conduct Bureau/Tribunal (public officers'' conduct/assets outline), Nigeria Police/other agencies within mandates — verify current statutes; teach mandates, not current cases/personalities. **Public procurement:** open competition, advertisement, evaluation, award publication (Bureau of Public Procurement outline) reduces inflated contracts. **Whistleblowing:** reporting wrongdoing through protected channels outline; verify current protection/policy, never expose learner to risk — safeguarding first, adult/professional route.
**Budget cycle:** preparation → legislative approval → implementation → audit/report. Citizen role: follow budget, attend town halls, FOI requests, vote, report through proper channels with evidence, avoid false allegations.
**Worked scenario.** School receives government grant for borehole; no borehole, no records. Accountability steps: request records (FOI/management), audit query, legislative/ministry oversight, anti-graft referral if evidence of diversion, court recovery outline. Allegation ≠ proof; due process/fair hearing protects accused too.

```
Budget approval -> Spending -> Audit -> Oversight/sanction
      ^                                  |
      |------ citizen scrutiny ----------|
```
*Labelled diagram: accountability cycle.*

**Summary points**
- Audit + oversight + courts + citizens = accountability system.
- Procurement transparency prevents corruption.
- Evidence and due process, not rumour.

**Practice exercises**
1. Auditor-General role outline. 2. Procurement transparency benefit. 3. Budget cycle stages. 4. Why due process for accused?
**Answers:** 1. Audit public accounts/report. 2. Competition/value, less inflation. 3. Prepare-approve-implement-audit. 4. Fair hearing, prevent wrongful punishment.'),
(4, 'Youth civic action and community development', '["4", "Youth civic action and community development", "Participation"]'::jsonb, '### Week 4 — Youth civic action
- Volunteering, community needs assessment, project planning, voter education (non-partisan), leadership ethics.', '**Meaning.** **Civic action** is lawful participation improving community: volunteering, clean-up, tutoring, voter education (non-partisan), blood donation drives outline, disaster relief support through authorised bodies. **Community development** identifies needs with community, not for them as passive recipients.
**Project cycle:** needs assessment (survey/observation) → prioritise → plan (objective, activities, budget, roles, timeline, safeguarding/consent) → implement → monitor → evaluate/report. **Worked example:** litter near school gate. Baseline count/photos, bins + roster + sensitisation, costed, proprietor/local authority permission, weekly check, report reduction. Success measured, not assumed.
**Leadership ethics:** service, honesty with funds/records, inclusion, no partisan capture of school project, credit shared. **Voter education:** registration, polling process, secrecy of ballot, reject vote-buying/violence — non-partisan, follow INEC/school guidance, verify current procedures/dates.
**Risks:** safeguarding, traffic/water hazards, political exploitation, photo consent. Adult supervision, risk assessment, management approval first.

| Stage | Question |
|---|---|
| Assess | What need, evidence? |
| Plan | Who/what/when/cost/permission? |
| Implement | Roles, safety, records |
| Evaluate | What changed, measured how? |

**Summary points**
- Evidence-based need, permission, safeguarding, evaluation.
- Non-partisan voter education; reject vote-buying.
- Transparent funds/records build trust.

**Practice exercises**
1. First project stage. 2. Vote-buying harm. 3. Safeguarding step. 4. Evaluation evidence example.
**Answers:** 1. Needs assessment. 2. Corrupts choice/accountability. 3. Adult supervision/consent/risk assessment. 4. Before/after litter count.'),
(5, 'Heritage management, cultural tourism and creative economy', '["5", "Heritage management, cultural tourism and creative economy", "Heritage"]'::jsonb, '### Week 5 — Heritage management
- Tangible/intangible heritage, museums/archives, cultural tourism, creative industries, language preservation, intellectual property outline.', '**Meaning.** **Heritage management** identifies, protects, interprets, and sustainably uses heritage. Tangible: sites, artefacts, buildings. Intangible: language, music, festivals, crafts, oral traditions, cuisine. Institutions outline: National Commission for Museums and Monuments, National Archives, state councils for arts/culture, UNESCO listing process — verify current mandates/listings.
**Cultural tourism:** visitors experience heritage; benefits income/jobs/pride, risks commodification, damage, exclusion of custodians, staged inauthenticity. Sustainable principles: community consent/benefit, carrying capacity, conservation first, accurate interpretation, local guides.
**Creative economy:** film, music, fashion, publishing, design, digital content create jobs/exports. **Intellectual property outline:** copyright protects original expression, trademark brands, patent inventions — creators register/license, users respect rights, piracy harms creators. Verify current Nigerian IP law/agencies.
**Language preservation:** mother-tongue documentation, teaching, media, orthography, intergenerational transmission; multilingualism as asset. Record elders with consent; archive responsibly; sacred/restricted knowledge not for public display without custodians'' permission.
**Worked plan.** School heritage day: custodians invited, artefacts labelled with provenance, performances explained, photography consent, sales by local artisans, evaluation. Respectful accuracy over costume spectacle.

**Summary points**
- Conservation + community benefit + accurate interpretation.
- Creative work has IP rights; piracy is theft of livelihood.
- Language carries heritage; document with consent.

**Practice exercises**
1. Intangible heritage example. 2. Cultural tourism risk. 3. Copyright protects? 4. Consent why in recording elders?
**Answers:** 1. Language/festival/craft. 2. Damage/commodification. 3. Original expression. 4. Rights/dignity/restricted knowledge.'),
(6, 'Managing diversity and national cohesion', '["6", "Managing diversity and national cohesion", "Unity"]'::jsonb, '### Week 6 — Diversity/cohesion
- Federal character outline, indigene/settler debate, language/religion in public life, dialogue, national values.', '**Meaning.** Nigeria''s diversity (ethnic, religious, linguistic, regional) is reality; **national cohesion** is shared commitment to common citizenship, fairness, peaceful coexistence. **Federal character principle** (constitution outline) promotes representation in public appointments to prevent domination — debate: inclusion vs merit, implementation transparency. **Indigene/settler debate:** ancestry-based access vs residence/citizenship rights; discrimination risks, reform proposals outline — teach respectfully, verify current law/policy, no learner labelled outsider in class.
**Language/religion in public life:** freedom of religion, state neutrality outline, multilingual communication, respect for worship, no compulsion. Dialogue skills: listen, separate person from argument, verify claims, reject stereotypes/hate speech, mediation.
**National values** (constitution outline): discipline, integrity, dignity of labour, social justice, religious tolerance, self-reliance, patriotism. Patriotism = love of country expressed in honesty/service, not hatred of others or blind praise.
**Worked scenario.** Rumour online claims group X plans attack. Cohesion response: do not forward unverified, check credible/official sources, report threats to authorities/school, reassure/protect neighbours lawfully, correct misinformation calmly.

| Challenge | Cohesion response |
|---|---|
| Stereotype | Counter with facts, personal respect |
| Unfair appointment perception | Transparent criteria, federal character |
| Rumour/incitement | Verify, report, do not forward |
| Language barrier | Interpretation, multilingual notices |

**Summary points**
- Diversity managed by fairness, dialogue, equal citizenship.
- Federal character: inclusion debated with merit.
- Patriotism = service/integrity, not hostility.

**Practice exercises**
1. Federal character purpose. 2. Rumour response. 3. Patriotism example. 4. Indigene/settler issue outline.
**Answers:** 1. Prevent domination, representation. 2. Verify/report, don''t forward. 3. Honest service, tax, volunteering. 4. Ancestry vs residence rights/access.'),
(7, 'Human security, disaster preparedness and cyber safety', '["7", "Human security, disaster preparedness and cyber safety", "Security"]'::jsonb, '### Week 7 — Human security
- Human vs state security, disaster preparedness, road/fire/flood safety, cyber safety/misinformation, safeguarding routes.', '**Meaning.** **Human security** protects people from threats to life, livelihood, dignity: crime, disease, hunger, disaster, environmental harm — broader than state/military security. Agencies/communities share roles within law; citizens cooperate, report, prepare — never confront armed actors.
**Disaster preparedness:** hazards (flood, fire, erosion, epidemic outline), risk = hazard × vulnerability, early warning, evacuation routes/drills, emergency contacts, first aid basics outline, go-bag (documents copies, water, torch), post-disaster hygiene. School drills with management; verify local emergency numbers/routes.
**Road/fire safety:** pedestrian discipline, seatbelts/helmets outline, no overloading, electrical safety, extinguisher types outline (trained adults), exit routes unblocked.
**Cyber safety:** strong unique passwords + MFA, privacy settings, verify sender/links, phishing, sextortion/grooming safeguarding — tell trusted adult, preserve evidence, report platform/authorities; misinformation check (source/date/evidence/other outlets); digital footprint permanence. Law outline: Cybercrimes Act, Data Protection Act — verify.
**Worked scenario.** Message: "Your bank account blocked, click link, enter PIN." Red flags urgency/link/PIN request. Action: do not click, contact bank via official number/app, report phishing, warn family.

**Summary points**
- Prepare, drill, report; do not confront danger.
- Verify before click/forward/pay.
- Safeguarding: trusted adult + preserve evidence.

**Practice exercises**
1. Human security example. 2. Flood preparedness step. 3. Phishing red flags. 4. Misinformation check.
**Answers:** 1. Food/health/disaster protection. 2. Early warning/evacuation route. 3. Urgency, suspicious link, PIN request. 4. Source/date/evidence/corroboration.'),
(8, 'Nigeria and global citizenship applied: SDGs, climate, diaspora', '["8", "Nigeria and global citizenship applied: SDGs, climate, diaspora", "Global"]'::jsonb, '### Week 8 — Global citizenship applied
- Foreign policy applied, ECOWAS/AU/UN in action, SDGs/climate, diaspora/remittances outline, Nigeria''s image.', '**Meaning.** **Foreign policy** protects national interest/sovereignty, promotes peace/trade, citizens abroad. Instruments: diplomacy, trade agreements, peacekeeping outline, consular services. **ECOWAS:** West African integration, free movement/trade protocols outline, peace/security. **AU:** continental unity, Agenda 2063 outline. **UN:** peace, development, human rights; SDGs. Verify current membership/status/protocols before teaching specifics — regional politics change.
**SDGs applied:** quality education, clean water, climate action, decent work — local action linked to global goals, measurable targets. **Climate:** Nigeria vulnerability (flooding, desertification, coastal erosion outline) + mitigation/adaptation, international negotiations equity debate.
**Diaspora:** Nigerians abroad contribute remittances, skills, investment, culture; challenges brain drain, consular protection, voting debate outline. **Nigeria''s image:** citizens/creatives/athletes/diplomats shape reputation; honesty in travel/documents, respect host laws, no fraud — individual crime harms collective image, collective stereotyping remains unfair.
**Worked link.** School tree-planting + water conservation: SDG13 climate, SDG6 water, local flood/heat benefit, records survival rate — global citizenship measured locally.

| Body | Focus outline |
|---|---|
| ECOWAS | West Africa integration/security |
| AU | Africa unity/development |
| UN | Global peace/development/rights |

**Summary points**
- Foreign policy = interest + peace + citizens.
- SDGs/climate: local measurable action.
- Diaspora asset; reputation protected by lawful conduct.

**Practice exercises**
1. ECOWAS region. 2. SDG local action. 3. Diaspora contribution. 4. Consular service example.
**Answers:** 1. West Africa. 2. Tree planting/water saving with records. 3. Remittances/skills/investment. 4. Help citizens abroad, documents/emergency outline.'),
(9, 'Integrated revision (case scenarios, mixed timed drills)', '["9", "Integrated revision (case scenarios, mixed timed drills)", "All strands"]'::jsonb, '### Week 9 — Integrated revision
- Case scenarios across weeks; define-explain-apply-conclude drills.', '**Meaning.** Case-based retrieval: constitution/rights, accountability, participation, heritage, cohesion, security, global. Answer formula: define term, identify issue/right/institution, explain with Nigerian example, lawful action/conclusion.
**Mixed drill.** 1. Judicial review. 2. FOI purpose. 3. Audit role. 4. Intangible heritage. 5. Phishing response. 6. ECOWAS focus.
**Answers:** 1. Courts void unconstitutional acts. 2. Public records/transparency. 3. Check public accounts. 4. Language/festival. 5. Don''t click, verify officially, report. 6. West African integration/security.
**Technique.** Underline command words (define/explain/discuss/evaluate), plan points, one example per point, conclusion judgement. List without explanation = part marks.
**Summary points**
- Define-explain-apply-conclude every essay.
- Lawful, evidence-based, respectful answers.

**Practice:** Complete drill; write one case answer in 15 minutes, self-mark by formula.'),
(10, 'Original WAEC/NECO-style mock, answers, marking guide, technique', '["10", "Original WAEC/NECO-style mock, answers, marking guide, technique", "All strands"]'::jsonb, '### Week 10 — Mock
- Objective, essay, case scenario; answers/marking/technique.', '**Section A — Objective.**
1. Judicial review means courts can: A make laws B void unconstitutional acts C appoint governors D conduct elections
2. FOI supports: A secrecy B access to public records C vote-buying D censorship
3. Auditor-General outline role: A audit public accounts B command army C set prices D register parties
4. Intangible heritage: A building B artefact C language D bridge
5. Federal character promotes: A domination B representation C secession D monarchy
6. Phishing response: A click quickly B enter PIN C verify via official channel D forward
7. ECOWAS is: A West African body B European body C bank only D court only
8. Emergency powers must be: A unlimited B temporary/controlled C secret D permanent
9. Copyright protects: A original expression B land C ideas alone always D government
10. Patriotism is best shown by: A hatred of others B honest service C rumour spreading D tax evasion

**Section B — Essay/case.**
1. Explain judicial review and amendment; why both matter.
2. Discuss public accountability: audit, oversight, procurement, citizens.
3. Case: online rumour incites hostility between groups in school community. Analyse risks, lawful response, cohesion measures.
4. Evaluate cultural tourism for heritage preservation and community income.

**Answers A:** 1 B 2 B 3 A 4 C 5 B 6 C 7 A 8 B 9 A 10 B.
**Marking guide B:** Definition, explained points with Nigerian examples, institutions named correctly in outline, evaluation/judgement, conclusion. Case: verify/report/protect, no forwarding, dialogue, safeguarding. Tourism: income/jobs/pride vs damage/commodification, consent/carrying capacity decisive. Penalise incitement, invented current facts, ranking cultures.
**Technique.** Plan, define first, example per point, lawful action, conclusion; allocate time by marks; respectful precise language.

**Hermes review:** Reviewed jointly with Hermes (Boxd); must-fix corrections applied (FOI ''any person'', rights-limits wording, detention wording).

## Appendix: Additional Cases, Tables and Drills (Weeks 1-8)
### A1 Constitutional practice cases
Case law inconsistency: state law conflicts constitution court voids extent inconsistency. Executive order no legal basis judicial review. Legislative law violating rights court review. Amendment procedure special majority states concurrence verify. Emergency flood evacuation temporary proportionate review.
Separation checks appointment confirmation budget oversight impeachment outline due process, judicial tenure independence salary security.
Constitutional values supremacy sovereignty people rule law rights federalism secularity outline verify wording.
Unconstitutional change sanctions regional mediation restoration democracy.
Citizen constitutional defence voting litigation peaceful assembly accurate information respect court.
Drill define judicial review amendment emergency supremacy constitutionalism.

### A2 Rights inclusion cases
Detention: lawfulness depends on grounds/duration; person arrested on suspicion must be brought before court within constitutionally defined reasonable time; release/bail depends on circumstances/legal process. Privacy phone search lawful authority warrant outline verify. Expression journalist arrest press freedom court. Assembly peaceful permit/notification law verify. Discrimination disability access adjustment. Child labour education protection safeguarding.
Complaint writing facts dates evidence remedy contact keep copies deadlines. Legal aid means merits outline.
FOI request agency records contract budget exemptions appeal court outline.
Inclusion audit school entrance toilet classroom materials communication evacuation.
Gender inclusion leadership opportunities harassment reporting safeguarding.
Minority language interpretation public service feasibility.
Drill route court NHRC legal aid FOI.

### A3 Accountability cases
Budget tracking allocation release expenditure output outcome difference. Procurement red flags single bid inflated price split contracts conflict interest.
Asset declaration code conduct verification tribunal outline. Audit query response surcharge sanction outline verify.
Legislative oversight committee hearing documents questions report.
Media investigative ethics verification right reply defamation.
Whistleblower evidence channel protection retaliation safeguarding.
Corruption forms bribery embezzlement nepotism extortion conflict; effects service cost trust investment.
Integrity systems prevention detection sanction education.
Drill audit procurement oversight due process.

### A4 Civic action project templates
Needs survey questions sample consent tally chart. Objective SMART specific measurable achievable relevant time. Budget items quantity unit total contingency. Roles coordinator treasurer secretary safety publicity. Risk assessment hazard likelihood impact control. Monitoring indicators baseline target actual. Report narrative finance photos consent lessons.
Voter education script registration card polling secrecy queue assistance disability reject inducement violence report.
Volunteering code punctuality confidentiality safeguarding boundaries no gifts exploitation.
Community entry leaders permission cultural respect language.
Fundraising transparency receipts two signatories public report.
Drill project cycle SMART safeguarding evaluation.

### A5 Heritage further
Heritage inventory name location custodian significance condition threat action. Conservation prevent deterioration restoration repair reconstruction distinctions.
Museum functions collect preserve research exhibit educate; provenance looted artefacts repatriation debate outline.
Archive records appraisal preservation digitisation access privacy.
Festival management crowd safety sanitation waste transport community benefit.
Creative industries value chain creation production distribution exhibition consumption; copyright licensing royalties collecting societies outline verify.
Language documentation wordlist recordings grammar stories consent archive orthography teaching materials.
Cultural tourism carrying capacity visitor code local guide revenue sharing.
Drill tangible intangible IP consent repatriation.

### A6 Cohesion further
Dialogue ground rules listen evidence respect time facilitator summary agreement.
Stereotype prejudice discrimination distinctions thought attitude action.
Federal character merit debate transparent criteria training pipeline regional education investment.
Residency rights debate citizenship equality local access political representation.
Interfaith cooperation service projects peace committees early warning.
National symbols anthem pledge flag coat arms currency passport respect protocol verify.
Patriotism critical loyalty improve country.
Social cohesion trust belonging participation fairness.
Drill values rumour federal character patriotism.

### A7 Security further
Hazard map school flood fire traffic electrical. Drill evacuation assembly roll call missing person procedure. First aid bleeding burns choking trained adult emergency call outline not substitute training.
Road safety pedestrian crossing visibility speed seatbelt helmet phone distraction alcohol.
Fire triangle fuel oxygen heat extinguisher PASS trained adult exit.
Cyber password manager MFA updates backup privacy phishing malware ransomware social engineering.
Online safeguarding grooming sextortion cyberbullying evidence block report trusted adult platform police outline.
Misinformation lateral reading source author date evidence image reverse context.
Emergency kit documents water food torch power bank medication list contacts.
Drill human security phishing evacuation misinformation.

### A8 Global further
Diplomacy bilateral multilateral embassy consulate ambassador foreign ministry outline.
Trade diplomacy market access standards investment promotion tourism.
Peacekeeping mandate consent impartiality force outline risks.
SDG indicators local baseline target data.
Climate negotiation mitigation adaptation loss damage finance equity outline verify current.
Diaspora remittance cost investment skills return brain circulation.
Global citizenship rights responsibilities interdependence cultural respect lawful travel.
Nigeria image creative sports scholarship business diplomacy.
Drill ECOWAS AU UN SDG diaspora consular.

### A9 Essay plans
Judicial review plan define supremacy example limits amendment conclusion.
Accountability institutions plan audit oversight procurement citizens due process.
Cultural tourism plan benefits risks consent conservation judgement.
Diversity plan challenge fairness dialogue federal character conclusion.
Youth action plan need project safeguarding evaluation.
Human security plan threats preparedness cyber safeguarding.
Each point Nigerian example institution lawful action.

### A10 Mixed drill
Judicial review, FOI, audit, project cycle, intangible, federal character, phishing, ECOWAS, copyright, emergency.
Answers define explain example.

## Appendix B: Worked Case Answers
Case1 newspaper closure: define expression press rights judicial review, executive action no law/order unconstitutional, court declaration injunction damages outline, government obey order constitutionalism conclusion.
Case2 grant borehole missing: accountability budget procurement audit FOI oversight anti-graft due process evidence recovery sanction conclusion.
Case3 rumour incitement: verify source do not forward report school authorities protect targeted pupils dialogue correction safeguarding discipline lawful conclusion.
Case4 wheelchair examination: dignity non-discrimination accessibility reasonable adjustment management ministry escalation inclusion design conclusion.
Case5 heritage festival tourism: benefits income pride risks damage commodification consent carrying capacity local benefit conservation conclusion.
Case6 youth clean-up: needs assessment permission safeguarding budget roles monitoring evaluation transparency conclusion.
Case7 phishing bank: red flags do not click official contact report warn MFA conclusion.
Case8 diaspora investment: remittance skills consular lawful documents reputation brain drain evaluation conclusion.
Each case define issue institution right lawful action evaluation.
## Appendix C: Key Terms Glossary
Constitutionalism limited government practice. Judicial review court void unconstitutional act. Accountability explain check sanction. Transparency open records decisions. Inclusion participation access all. Heritage inherited cultural natural legacy. Cohesion shared belonging fairness. Human security people protection threats. Civic action lawful community participation. Global citizenship interdependence responsibilities. Federal character representation prevent domination. Due process fair procedure hearing. Rule law law supreme all bound. Sovereignty supreme authority people/state outline. Democracy government people participation rights rule law.
Use glossary define first essay, then explain not list only.

## Appendix: Citizenship Revision Question Bank with Answers
Use closed-book, then check. For each miss, return to the week named in scheme, redo one worked example, and retest next day. Explanation must accompany definition in essay answers; calculation must show formula and substitution.
1. **Q:** Judicial review? **A:** court voids unconstitutional act. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
2. **Q:** Amendment? **A:** lawful constitutional change special procedure. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
3. **Q:** Emergency powers? **A:** temporary controlled crisis powers. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
4. **Q:** FOI? **A:** access public records. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
5. **Q:** Legal aid? **A:** help indigent. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
6. **Q:** NHRC outline? **A:** rights complaint promotion. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
7. **Q:** Audit? **A:** check public accounts. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
8. **Q:** Procurement transparency? **A:** open competition award. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
9. **Q:** Due process? **A:** fair hearing procedure. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
10. **Q:** Civic action? **A:** lawful community participation. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
11. **Q:** Needs assessment? **A:** evidence community need. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
12. **Q:** Safeguarding? **A:** protect children vulnerable. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
13. **Q:** Tangible heritage? **A:** sites artefacts buildings. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
14. **Q:** Intangible heritage? **A:** language festival craft. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
15. **Q:** Copyright? **A:** original expression. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
16. **Q:** Federal character? **A:** representation prevent domination. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
17. **Q:** Patriotism? **A:** honest service country. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
18. **Q:** Human security? **A:** protect people threats. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
19. **Q:** Phishing? **A:** fraudulent message steal data. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
20. **Q:** Misinformation check? **A:** source date evidence corroborate. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
21. **Q:** ECOWAS? **A:** West African integration. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
22. **Q:** AU? **A:** African unity development. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
23. **Q:** UN? **A:** global peace development rights. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
24. **Q:** Diaspora? **A:** citizens abroad. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.
25. **Q:** SDG local action? **A:** measurable community project. Explain the term or show working, give one Nigerian or classroom example where appropriate, and state one limitation, condition or common error. This explanation step converts recall into examination marks.

### Self-marking rubric
Award recall for correct answer, method for formula/definition, application for example, evaluation for limitation/condition, communication for clear units/labels/conclusion. Record score by week, not only total, so revision targets weakest topic first.

## Appendix D: Nigerian Application, Values and Evaluation Prompts
Application must name institution/office in outline, lawful route, evidence, safeguarding. Constitution: court order obeyed, amendment procedure, emergency limits. Rights: complaint route, inclusion adjustment, FOI record. Accountability: budget, procurement, audit, oversight, due process. Youth action: permission, consent, risk assessment, transparent funds, measured outcome. Heritage: custodian consent, conservation, community benefit, IP. Cohesion: verify rumour, dialogue, fairness, respect language/religion. Security: prepare, drill, report, cyber verify, trusted adult. Global: ECOWAS/AU/UN outline verified current, SDG local measurable action, diaspora lawful contribution.
Evaluation frames: "Works if institutions independent...", "Benefit... risk...", "Right balanced by duty/limit...", "Short-term... long-term...", "Community consent decides legitimacy...". Conclusion lawful judgement.
Common errors: list institutions no functions, invented current holders/dates, ranking cultures, encouraging unlawful confrontation, allegation as proof, no example, no conclusion.
Final checklist: define, issue, institution/right, Nigerian example, lawful action, evaluation, conclusion, respectful language.

### Extra case drills
1. Court order ignored: constitutionalism rule law enforcement contempt outline. 2. Records refused: FOI appeal court transparency. 3. Contract inflated: procurement audit oversight sanction due process. 4. Project funds missing: records treasurer report investigation restitution. 5. Sacred artefact photographed without consent: custodian rights respect removal apology. 6. Ethnic slur online: report block support target dialogue discipline. 7. Flood warning: evacuate documents valuables high ground official information. 8. Fake scholarship link: verify institution official site no payment personal data report. Define issue institution lawful action evaluation conclusion each. Safeguarding evidence respectful language throughout.

Teacher note: set one case scenario weekly; mark definition, issue identification, institution/right, Nigerian example, lawful action and conclusion separately; require verification for current affairs and respectful treatment of ethnic, religious and traditional examples; revisit SS1 values/leadership/corruption and SS2 constitution/rights/federalism/elections in Week9 so final mock integrates whole senior course. Learners keep key-terms/error log and retest missed cases after forty-eight hours.

Teacher note: set one case scenario weekly; mark definition, issue identification, institution/right, Nigerian example, lawful action and conclusion separately; require verification for current affairs and respectful treatment of ethnic, religious and traditional examples; revisit SS1 values/leadership/corruption and SS2 constitution/rights/federalism/elections in Week9 so final mock integrates whole senior course. Learners keep key-terms/error log and retest missed cases after forty-eight hours.

Teacher note: set one case scenario weekly; mark definition, issue identification, institution/right, Nigerian example, lawful action and conclusion separately; require verification for current affairs and respectful treatment of ethnic, religious and traditional examples; revisit SS1 values/leadership/corruption and SS2 constitution/rights/federalism/elections in Week9 so final mock integrates whole senior course. Learners keep key-terms/error log and retest missed cases after forty-eight hours.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'citizenship-heritage-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'biology', 'Biology', 'science', 6, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Biology.** No textbook text copied. Verify title, edition and approval before purchase/page references.\n- **Practical safety:** wash hands before/after specimens, soil or pond water; never taste laboratory material; no culturing of unknown microorganisms, no student handling of blood or body fluids — disease, immunity and blood work from charts, models and prepared slides only; scalpels/needles/glassware only as directed; ethanol and iodine teacher-handled away from flames; fieldwork only in supervised, agreed areas; report cuts and spills at once.\n- **Health ceiling:** disease and reproduction taught factually for prevention and hygiene; no diagnosis, treatment or dosage advice. School policy governs depth. Inherited conditions described neutrally; never use class family histories as genetics examples.\n- **Diagram standard:** monospace teaching diagrams here; in examinations draw large in pencil, label lines ruled, labels horizontal, no shading, no arrowheads on label lines. State magnification where a drawing is from a microscope.\n- **Calculations** (keys, incidence, probability, population estimates, percentage change, magnification) are teaching examples with recomputed arithmetic; show working and units.\n- Week 9 is integrated revision, Week 10 an original mock — no new topic in either."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Classification and diversity of living things', '["1", "Classification and diversity of living things", "Place organisms in kingdoms/groups; use and construct dichotomous keys", "Specimen/picture key practical", "Specimens/pictures, hand lens"]'::jsonb, '- **Week 1 — Classification:** Five-kingdom outline, binomial naming, plant/animal groups, dichotomous keys, specimen identification technique.', 'TOPIC: Kingdoms, major groups, binomial names and dichotomous keys

Meaning: Classification is grouping organisms by shared features to show relationships and make identification possible. Modern systems use structure, cell type, nutrition, reproduction and, increasingly, DNA evidence.

Kingdoms and major groups:
1. Five-kingdom outline used at SSCE level: Monera (bacteria — prokaryotic, no true nucleus), Protista/Protoctista (mostly single-celled eukaryotes such as Amoeba, Euglena, Plasmodium), Fungi (yeast, moulds, mushrooms — cell walls of chitin, feed saprophytically or parasitically), Plantae (photosynthetic, cellulose walls), Animalia (heterotrophic, no cell walls, usually move). Viruses are not placed in a kingdom: they are non-cellular, have DNA or RNA in a protein coat, and reproduce only inside living cells.
2. Plants: algae (no true roots/stems/leaves), bryophytes (mosses — no vascular tissue, need water for fertilisation), pteridophytes (ferns — vascular, reproduce by spores), gymnosperms (cone-bearing, naked seeds, e.g. pine, cycad), angiosperms (flowering, seeds enclosed in fruit; monocotyledons — one seed leaf, parallel veins, e.g. maize; dicotyledons — two seed leaves, net veins, e.g. bean, hibiscus).
3. Animals: invertebrates (no backbone) — Cnidaria (Hydra, jellyfish), Platyhelminthes (flatworms, e.g. tapeworm, Schistosoma), Nematoda (roundworms, e.g. Ascaris), Annelida (earthworm), Mollusca (snail, octopus), Arthropoda (jointed legs, exoskeleton: insects, spiders, crustaceans, millipedes/centipedes), Echinodermata (starfish). Vertebrates (backbone): fish, amphibians, reptiles, birds, mammals — separated by covering, breathing, heart chambers, temperature control and reproduction.
4. Binomial nomenclature: every species has a two-part Latinised name — genus (capital letter) then species (small letter), underlined or italicised, e.g. *Homo sapiens*, *Zea mays* (maize), *Anopheles gambiae* (malaria mosquito). It avoids confusion of local names.
5. A dichotomous key is a series of paired choices (couplets) based on observable features; each choice leads to a name or the next couplet. Good keys use clear, constant features (presence/absence, number), not size, colour shade or habitat alone.

**Labelled diagram — classification ladder and key:**
```text
KINGDOM Animalia > PHYLUM Arthropoda > CLASS Insecta > ORDER > FAMILY > GENUS > SPECIES
KEY (example): 1a Has wings ............ go to 2      1b No wings ............ go to 3
               2a One pair of wings .... housefly      2b Two pairs ........... butterfly
               3a Eight legs ........... spider        3b Six legs ............ ant
```

| Group | Key features | Example |
|---|---|---|
| Monocotyledon | 1 cotyledon, parallel veins, fibrous roots | Maize, rice, onion |
| Dicotyledon | 2 cotyledons, net veins, tap root | Bean, hibiscus, mango |
| Insect | 3 body parts, 6 legs, usually wings | Grasshopper, housefly |
| Arachnid | 2 body parts, 8 legs, no antennae | Spider, tick |

Practical technique: observe before naming — count legs/body parts, note wings, antennae, covering, symmetry; record features in a table; then key out. In drawings state magnification = drawing size ÷ actual size. Worked example: a beetle 12 mm long drawn 60 mm long: magnification = 60 ÷ 12 = ×5. Verified.

Summary: Classification groups by shared structure and ancestry; keys identify by paired observable choices; binomial names are universal.

Practice:
1. Why are viruses not placed in any kingdom?
2. Use the key above to identify an animal with wings and one pair only.
3. A leaf 40 mm wide is drawn 100 mm wide. Calculate magnification.
4. Give two differences between monocotyledons and dicotyledons.

Answers:
1. Non-cellular, no cytoplasm/organelles, reproduce only inside host cells.
2. 1a → 2a: housefly.
3. 100 ÷ 40 = ×2.5.
4. One vs two cotyledons; parallel vs net venation (also fibrous vs tap root).'),
(2, 'Microorganisms, disease and immunity', '["2", "Microorganisms, disease and immunity", "Explain transmission, prevention, immunity and vaccination", "Transmission-chain/data exercise", "Charts, prepared slides"]'::jsonb, '- **Week 2 — Microorganisms/disease:** Bacteria, viruses, fungi, protozoa; transmission routes, vectors, prevention, immunity, vaccination, antibiotics and resistance.', 'TOPIC: Pathogens, transmission, prevention, immunity and vaccination

Meaning: A pathogen is a microorganism (or virus) that causes disease. Disease spreads when a pathogen leaves one host, survives transfer, and enters a new host in sufficient numbers.

Microorganisms and disease:
1. Bacteria (single-celled, prokaryotic) cause e.g. cholera, tuberculosis, typhoid, tetanus. Viruses cause e.g. measles, poliomyelitis, influenza, HIV/AIDS, Ebola, yellow fever. Fungi cause ringworm and crop diseases (e.g. maize smut, cassava anthracnose in outline). Protozoa cause malaria (Plasmodium, carried by female Anopheles mosquito), amoebic dysentery, sleeping sickness (Trypanosoma, tsetse fly). Helminth worms (Ascaris, hookworm, Schistosoma) are parasites, not microorganisms, but are studied with disease.
2. Transmission routes: droplet/airborne (tuberculosis, measles), faecal–oral through contaminated water/food/hands (cholera, typhoid), vector-borne (malaria, yellow fever), direct contact/sexual/body fluids (HIV, ringworm), wounds/soil (tetanus), mother-to-child. A vector carries a pathogen between hosts; a reservoir harbours it.
3. Prevention breaks the chain: safe water, sanitation, handwashing, food hygiene, mosquito nets and draining breeding sites, vaccination, screening blood, sterile needles, isolation of infectious cases where advised, health education. State the route first, then the matching prevention — that pairing earns marks.
4. Immunity: the body''s defence — skin and mucus barriers, phagocytes engulfing pathogens, lymphocytes making antibodies specific to antigens, memory cells giving faster secondary response. Active immunity follows infection or vaccination (own antibodies, long-lasting); passive immunity is ready-made antibodies (mother to baby, antiserum) — immediate but short-lived. Vaccination introduces harmless antigen (weakened/killed pathogen or part of it) so memory cells form without disease.
5. Antibiotics kill bacteria or stop their growth; they do not work on viruses. Misuse (incomplete dose, use for viral illness, animal overuse) selects resistant bacteria — an evolution example (Week 3). Antiseptics/disinfectants act on surfaces/skin, not inside the body.

**Labelled diagram — chain of infection and antibody response:**
```text
PATHOGEN -> reservoir/host -> exit -> transmission (water/vector/droplet/contact)
         -> entry (mouth/skin/bite) -> new host        [break any link = prevention]
Antibody level:  primary response (slow, low) ____/‾\____
                 secondary response (fast, high)        _/‾‾‾‾\_
                 memory cells make the second response faster and stronger
```

| Disease | Pathogen type | Transmission | Prevention |
|---|---|---|---|
| Cholera | Bacterium | Contaminated water/food | Safe water, sanitation |
| Malaria | Protozoan (Plasmodium) | Female Anopheles bite | Nets, drain breeding sites |
| Measles | Virus | Droplets | Vaccination |
| Ringworm | Fungus | Contact/shared items | Hygiene, do not share towels |

Worked example (incidence): 45 new cases in a town of 15,000 in one month. Incidence = 45 ÷ 15,000 × 1,000 = 3 cases per 1,000 people per month. Verified.

Summary: Name pathogen type, route and matching prevention together; active immunity makes memory cells, passive does not; antibiotics act on bacteria only.

Practice:
1. Why does an antibiotic not cure influenza?
2. State the transmission route and one prevention for typhoid.
3. Distinguish active from passive immunity.
4. 80 cases occur among 20,000 people. Calculate incidence per 1,000.

Answers:
1. Influenza is viral; antibiotics target bacterial structures/processes.
2. Faecal–oral via contaminated water/food/hands; safe water, sanitation, handwashing, food hygiene.
3. Active: own antibodies and memory cells after infection/vaccination, long-lasting. Passive: ready-made antibodies received, immediate, short-lived, no memory.
4. 80 ÷ 20,000 × 1,000 = 4 per 1,000.'),
(3, 'Evolution', '["3", "Evolution", "Explain variation, natural selection and evidence for evolution", "Selection simulation/data", "Charts, counters"]'::jsonb, '- **Week 3 — Evolution:** Variation and inheritance, natural/artificial selection, fossil, comparative anatomy, embryology and molecular evidence in outline, speciation.', 'TOPIC: Variation, natural selection, evidence and speciation

Meaning: Evolution is change in the inherited characteristics of a population over generations. Natural selection is the mechanism: organisms with advantageous inherited variations survive and reproduce more, passing those alleles on.

Natural selection step by step:
1. Variation exists in a population (SS 2: genetic and environmental). Genetic variation arises from mutation, meiosis (crossing over, independent assortment) and random fertilisation.
2. More offspring are produced than survive — competition for food, space, mates, and pressure from predators, disease and climate.
3. Individuals with advantageous inherited features survive and reproduce more successfully ("survival of the fittest" means reproductive success, not strength).
4. Advantageous alleles increase in frequency over generations; the population changes. Given isolation and time, new species can form (speciation): populations separated by a barrier accumulate differences until they can no longer interbreed to produce fertile offspring.
5. Examples: peppered moth colour change with industrial soot and clean-air recovery; antibiotic resistance in bacteria; pesticide resistance in insects; sickle-cell allele maintained where malaria is common (heterozygotes protected); Darwin''s finches'' beaks. Artificial selection is the same principle directed by humans — selective breeding of crops and livestock (Week 4).

Evidence:
1. Fossils: preserved remains/traces in sedimentary rock show extinct forms and gradual change; older sedimentary layers generally contain older fossils, not necessarily simpler forms. Dating is relative by layer, absolute by radioactive methods in outline.
2. Comparative anatomy: homologous structures (same basic plan, different function — human arm, bat wing, whale flipper) suggest common ancestry; analogous structures (same function, different plan — bird wing, insect wing) show convergent evolution. Vestigial organs (appendix, whale pelvis) are reduced remnants.
3. Embryology: early embryos of vertebrates look similar. Biogeography: island species resemble nearby mainland species. Molecular evidence: shared DNA/protein sequences (e.g. cytochrome c) match the family tree from anatomy — the strongest modern evidence.

**Labelled diagram — selection changing a population:**
```text
Generation 1:  o o O o O O o o    (O = dark, advantageous on sooty bark)
Birds eat mostly pale o  ->  dark O survive, breed
Generation 5:  O O O o O O O O    allele for dark colour now common
Homologous: human arm | bat wing | whale flipper = same bones, different jobs
```

| Evidence | What it shows | Example |
|---|---|---|
| Fossils | Change over time, extinct forms | Archaeopteryx (reptile–bird link) |
| Homologous organs | Common ancestry | Forelimbs of vertebrates |
| Vestigial organs | Descent with modification | Appendix, whale pelvis |
| DNA/proteins | Molecular family tree | Cytochrome c sequences |

Worked example (allele frequency, simple count): in 100 moths, 70 carry the dark form. Dark frequency = 70 ÷ 100 × 100 = 70%. If next generation 85 of 100 are dark, frequency rose by 15 percentage points — selection in action. Verified.

Summary: Variation + competition + differential reproduction + inheritance = evolution by natural selection; fossils, anatomy, embryos, distribution and DNA all point the same way.

Practice:
1. State the four steps of natural selection in order.
2. Distinguish homologous from analogous structures with examples.
3. Explain antibiotic resistance as evolution.
4. In 200 insects, 30 survive a pesticide. Calculate percentage survival.

Answers:
1. Inherited variation; overproduction/competition; advantageous individuals survive and reproduce more; alleles increase over generations.
2. Homologous: same plan, different function (human arm/bat wing) — common ancestry. Analogous: same function, different plan (bird/insect wing) — convergence.
3. Resistant bacteria (by mutation) survive antibiotic, reproduce, pass resistance on; susceptible ones die; resistant allele frequency rises.
4. 30 ÷ 200 × 100 = 15%.'),
(4, 'Applied genetics and biotechnology', '["4", "Applied genetics and biotechnology", "Solve pedigree, sex-linked and probability problems; outline biotechnology", "Cross/pedigree clinic", "Punnett grids, charts"]'::jsonb, '- **Week 4 — Applied genetics:** Pedigrees, sex linkage, multiple alleles, probability, genetic counselling in outline, selective breeding, genetic engineering and ethics.', 'TOPIC: Pedigrees, sex linkage, probability, selective breeding and genetic engineering

Meaning: Applied genetics uses inheritance rules (SS 2) to predict offspring, trace conditions through families, improve crops/livestock and, in biotechnology, use living organisms or their products for human benefit.

Pedigrees and sex linkage:
1. A pedigree chart shows a trait through generations: square = male, circle = female, shaded = affected, horizontal line = mating, vertical line = children. Dominant trait: appears every generation, affected child has an affected parent. Recessive trait: can skip generations, two unaffected carrier parents can have an affected child.
2. Sex determination: females XX, males XY; the father determines sex (X-bearing sperm → girl, Y-bearing → boy), each 50%. Sex-linked genes sit on the X chromosome: colour blindness and haemophilia are recessive X-linked — males (one X) show them more often; carrier females pass the allele to half their sons.
3. Worked cross (colour blindness, C = normal, c = colour-blind): carrier mother X^C X^c × normal father X^C Y. Children: X^C X^C normal girl, X^C X^c carrier girl, X^C Y normal boy, X^c Y colour-blind boy. Each 25%; half the sons colour-blind. Verified by Punnett square.
4. Probability rules: independent events multiply. Two carrier parents (Aa × Aa) each child: 25% AA, 50% Aa, 25% aa. Probability two children are both aa = ¼ × ¼ = 1/16 = 6.25%. Each birth is independent — previous children do not change the chance.
5. Multiple alleles: ABO blood groups (I^A, I^B co-dominant, i recessive) — six genotypes, four phenotypes; used in transfusion matching and parentage exclusion in outline (charts only, no blood handling).

Biotechnology and breeding:
1. Selective breeding: choose parents with desired traits over generations (high-yield maize, dairy cattle, broiler chickens). Risk: inbreeding reduces variation and exposes recessive defects.
2. Genetic engineering outline: cut a gene with restriction enzymes, insert into a plasmid/vector with ligase, transfer into bacteria/crop cells, select transformed cells — e.g. insulin production by bacteria, insect-resistant Bt cotton/maize in outline. Benefits: yield, nutrition, medicine. Concerns: gene flow to wild relatives, resistance, food safety testing, ownership/cost, ethics — state both sides in examinations.
3. Other biotechnology: fermentation (yoghurt, bread, ethanol, antibiotics), tissue culture (rapid disease-free plantlets, e.g. cassava, banana), artificial insemination and embryo transfer in livestock, DNA profiling in outline.

**Labelled diagram — pedigree and carrier cross:**
```text
Pedigree:  []---O        [] male   O female   shaded = affected
            |  |         recessive trait can skip a generation
           []  O(shaded) two carrier parents -> affected child possible
Carrier mother X^C X^c  x  normal father X^C Y
        X^C        X^c
X^C   X^C X^C    X^C X^c     (girls: normal, carrier)
Y     X^C Y      X^c Y       (boys: normal, colour-blind)
```

| Application | Principle | Benefit | Concern |
|---|---|---|---|
| Selective breeding | Choose best parents | Yield/quality | Inbreeding, lost variation |
| Insulin from bacteria | Gene in plasmid | Reliable supply | Cost, regulation |
| Tissue culture | Grow cells on medium | Disease-free plantlets | Cost, skill |
| Bt crops | Insect-resistance gene | Less pesticide | Resistance, gene flow |

Summary: Read pedigrees by pattern, treat X-linked crosses on the X chromosome, multiply independent probabilities, and give benefits with concerns for biotechnology.

Practice:
1. Two unaffected parents have an affected child. Is the trait dominant or recessive? Explain.
2. A haemophilia carrier mother and normal father: what fraction of daughters are carriers?
3. Aa × Aa: probability a child is a carrier.
4. State two benefits and two concerns of genetically modified crops.

Answers:
1. Recessive — both parents carriers (Aa), child aa; dominant would show in a parent.
2. Half (50%): daughters X^H X^H or X^H X^h.
3. 50% (2 of 4 boxes).
4. Benefits: higher yield/pest resistance, improved nutrition. Concerns: gene flow/resistance, safety/ownership and cost.'),
(5, 'Quantitative ecology and conservation management', '["5", "Quantitative ecology and conservation management", "Estimate populations; interpret diversity, cycles and management cases", "Quadrat/mark–recapture data", "Quadrats, tapes"]'::jsonb, '- **Week 5 — Quantitative ecology:** Sampling design, mark–recapture, diversity, energy/nutrient budgets, succession management, Nigerian conservation cases.', 'TOPIC: Sampling, population estimation, diversity, budgets and Nigerian conservation cases

Meaning: Quantitative ecology measures populations and communities with sampling methods whose design — random, repeated, unbiased — decides whether the numbers can be trusted.

Sampling and estimation:
1. Quadrat sampling (plants, slow animals): place quadrats randomly (coordinates from random numbers), count/estimate cover, repeat many times, calculate mean density, scale up to the whole area. Systematic sampling along a transect shows change across a gradient (shore, slope).
2. Mark–release–recapture (mobile animals): catch sample 1, mark harmlessly, release; later catch sample 2 and count marked ones. Population N ≈ (marked in sample 1 × total in sample 2) ÷ marked recaptured. Assumptions: marks not lost, no births/deaths/migration between samples, marked animals mix randomly and are equally catchable.
3. Worked example: 40 grasshoppers marked and released; second catch 50, of which 10 marked. N ≈ 40 × 50 ÷ 10 = 200. Verified. Density: mean 6 plants per 0.25 m² quadrat = 6 ÷ 0.25 = 24 plants/m²; in a 100 m² plot ≈ 2,400 plants.
4. Diversity: species richness (how many species) and evenness (how evenly numbers spread). High diversity usually means a stable, resilient ecosystem; a single-species plantation is species-poor and pest-prone. Indicator species reveal pollution (e.g. lichens and air quality; certain invertebrates and water quality).
5. Energy and nutrient budgets (SS 2 stepped up): producers fix energy; about 10% passes to each trophic level, the rest lost in respiration, egestion, excretion and uneaten parts — hence food chains are short and eating lower on the chain feeds more people. Nitrogen cycle: fixation (lightning, Rhizobium in legume root nodules, fertiliser), nitrification, uptake, decomposition, denitrification. Carbon cycle: photosynthesis, respiration, combustion, decomposition.
6. Conservation management in Nigeria: national parks and game reserves (e.g. Yankari, Cross River, Kainji Lake in outline), afforestation, controlling bush burning, oil-spill clean-up and regulation in the Niger Delta, wetland protection (Hadejia–Nguru in outline), community participation and alternative livelihoods. Threats: habitat loss, poaching, pollution, invasive species, climate change. Management answers need threat → effect → action → who acts.

**Labelled diagram — sampling design:**
```text
Random quadrats:  [ ][x][ ][ ][x]     x = sampled; positions from random numbers
                  [ ][ ][x][ ][ ]     mean per quadrat -> density -> whole area
Transect: shore -----> inland        quadrats at fixed intervals show zonation
Mark-recapture: catch 40, mark, release ... catch 50, 10 marked -> N = 200
```

| Method | Used for | Key assumption |
|---|---|---|
| Quadrat | Plants, slow animals | Random, representative placement |
| Transect | Change across gradient | Regular intervals |
| Mark–recapture | Mobile animals | No migration/birth/death; marks kept |
| Indicator species | Pollution level | Species sensitivity known |

Summary: Random, repeated sampling makes estimates believable; state assumptions; link every conservation threat to a management action.

Practice:
1. State two assumptions of mark–release–recapture.
2. 60 fish marked; second catch 80 with 12 marked. Estimate population.
3. Why are food chains rarely longer than five links?
4. Give one Nigerian conservation area and one threat it faces.

Answers:
1. Marks retained and harmless; no births/deaths/migration; random mixing/equal catchability (any two).
2. N ≈ 60 × 80 ÷ 12 = 400 fish.
3. About 90% of energy is lost at each transfer; too little remains to support another level.
4. E.g. Yankari — poaching/habitat pressure; Cross River — logging/hunting; Niger Delta wetlands — oil pollution (any valid pair).'),
(6, 'Plant physiology integration and experimental design', '["6", "Plant physiology integration and experimental design", "Design fair tests of photosynthesis, transpiration, growth responses", "Alternative-to-practical clinic", "Potted plants, charts"]'::jsonb, '- **Week 6 — Plant integration:** Limiting factors, transpiration experiments, tropisms, mineral nutrition, designing controls/repeats/tables/graphs.', 'TOPIC: Limiting factors, transpiration, tropisms and alternative-to-practical technique

Meaning: This week integrates SS 1 plant physiology at examination standard: the skill tested is designing a fair test, tabulating and graphing results, and concluding only what the data show.

Experiments and limiting factors:
1. Photosynthesis limiting factors: light intensity, carbon dioxide concentration, temperature. Rate rises with the limiting factor, then levels off when another factor limits. Classic tests: starch test on a destarched leaf (variegated leaf, leaf partly covered, leaf in CO₂-free air with soda lime — teacher-handled), oxygen bubbles from pondweed counted per minute or gas collected, iodine test after boiling in water, decolourising in hot ethanol (water bath, no naked flame), rinsing and adding iodine (blue-black = starch).
2. Transpiration: water loss from leaves, mainly through stomata, drives the transpiration stream (xylem). Rate increases with light, temperature, wind and low humidity; estimated with a potometer (air bubble movement measures water uptake, used as a proxy for transpiration rate) or by mass loss of a potted plant with soil sealed. Adaptations reducing loss: thick cuticle, sunken stomata, rolled leaves, few stomata, hairs — xerophytes.
3. Mineral nutrition: nitrogen for proteins/chlorophyll (deficiency: stunted, yellow leaves), phosphorus for roots/energy transfer, potassium for enzymes/stomata, magnesium for chlorophyll. Hydroponics/culture solutions test one missing element against a complete-solution control.
4. Tropisms and hormones: phototropism (shoot to light, auxin redistributes to shaded side, cells elongate), geotropism (root down, shoot up), hydrotropism, thigmotropism (tendrils). Auxins also control apical dominance and fruit development; gibberellins promote stem elongation and seed germination; ethene ripens fruit. Clinostat and unilateral-light experiments test these.
5. Experimental design checklist: state hypothesis; change one independent variable; measure dependent variable with units; keep controls constant (temperature, light, size/age, volume); include a control set-up; repeat and average; present a table with headings/units; plot graph with labelled axes, sensible scale, line of best fit; conclude from data; name sources of error and improvements.

**Labelled diagram — potometer and limiting-factor graph:**
```text
 leafy shoot        capillary tube with air bubble -> movement = water uptake
   \  |  /          [shoot]==seal==[water reservoir]====bubble==== scale (mm)
    stem in water   cut shoot under water; seal joints; keep conditions constant
Rate ^        ________ plateau: another factor now limiting
     |      /
     |    /   rising: this factor limiting
     +----------------> light intensity (or CO2, temperature)
```

| Variable | Photosynthesis test | Transpiration test |
|---|---|---|
| Independent | Light distance/intensity | Wind speed (fan setting) |
| Dependent | Bubbles per minute | Bubble movement mm/min |
| Controls | Temperature, pondweed mass, CO₂ | Light, temperature, humidity, shoot |
| Repeat | 3 counts, average | 3 readings, average |

Worked example: bubble moves 24 mm in 4 minutes: rate = 24 ÷ 4 = 6 mm/min. Pondweed gives 18, 20, 22 bubbles/min: mean = 60 ÷ 3 = 20 bubbles/min. Verified.

Summary: One variable changed, all else controlled, repeats averaged, graph labelled, conclusion tied to data — that sequence earns practical marks.

Practice:
1. Why is a leaf destarched before a photosynthesis experiment?
2. State three factors increasing transpiration rate.
3. In a pondweed experiment, name independent, dependent and two control variables.
4. Bubble moves 45 mm in 5 minutes. Calculate rate.

Answers:
1. To remove existing starch so any starch found was made during the experiment.
2. Higher light, temperature, wind; lower humidity (any three).
3. Independent: light intensity/distance. Dependent: bubbles per minute. Controls: temperature, pondweed amount, CO₂ supply.
4. 45 ÷ 5 = 9 mm/min.'),
(7, 'Animal physiology integration and data interpretation', '["7", "Animal physiology integration and data interpretation", "Link transport, respiration, excretion, coordination in cases/graphs", "Graph/case clinic", "Charts, graph paper"]'::jsonb, '- **Week 7 — Animal integration:** Exercise and breathing/heart data, temperature and water balance cases, feedback loops, interpreting unfamiliar graphs.', 'TOPIC: Exercise, temperature, water balance and feedback in linked cases

Meaning: Animal systems do not work alone. Examination questions link breathing, circulation, respiration, excretion and coordination in one case or graph; answer by tracing the chain.

Linked systems:
1. Exercise: muscles respire faster, need more oxygen and glucose, produce more carbon dioxide, heat and, if oxygen is short, lactic acid (anaerobic respiration, oxygen debt). Breathing rate and depth rise (medulla responds to CO₂/pH), heart rate and stroke volume rise (adrenaline, nerves), blood is diverted to muscles and skin, sweating increases. After exercise, breathing stays fast to repay oxygen debt (oxidise lactic acid, restore ATP and glycogen).
2. Worked example: heart rate rises from 72 to 144 beats/min; cardiac output = heart rate × stroke volume. At rest: 72 × 70 cm³ = 5,040 cm³/min ≈ 5.0 dm³/min. During exercise stroke volume 100 cm³: 144 × 100 = 14,400 cm³/min = 14.4 dm³/min. Percentage increase in heart rate = (144 − 72) ÷ 72 × 100 = 100%. Verified.
3. Temperature control (homeostasis): hypothalamus detects blood temperature; too hot — vasodilation, sweating, hairs lie flat, less shivering/metabolism; too cold — vasoconstriction, shivering, hairs erect (goose pimples, limited in humans), more metabolism, behaviour (clothing, shelter). Fever is a raised set point during infection, not failed control.
4. Water and salt balance: ADH (pituitary) increases kidney tubule permeability — more water reabsorbed, small volume of concentrated urine when dehydrated; opposite when overhydrated. Aldosterone regulates sodium. Glucose control: insulin/glucagon negative feedback (SS 2). Every feedback answer needs: stimulus → receptor → coordinator → effector → response → return to normal (negative feedback switches the correction off).
5. Data interpretation technique: read title, axes, units and scale first; describe the trend with figures ("rose from … to … between …"); calculate change/percentage change; explain with biology; note anomalies and limits. Never invent a cause the graph cannot show (correlation is not proof of causation).

**Labelled diagram — feedback loop and exercise chain:**
```text
        stimulus (e.g. blood glucose rises)
            -> receptor/pancreas -> insulin -> liver/muscles take up glucose
            -> glucose falls to normal -> insulin release stops (negative feedback)
Exercise: muscle respiration up -> CO2/heat up -> medulla -> breathing + heart rate up
          -> more O2/glucose delivered, CO2/heat removed
```

| Variable | Rest (teaching values) | Exercise | Why |
|---|---|---|---|
| Breathing rate | ~14/min | ~30/min | Remove CO₂, take in O₂ |
| Heart rate | 72/min | 144/min | Deliver O₂/glucose faster |
| Cardiac output | ~5.0 dm³/min | 14.4 dm³/min | Rate × stroke volume |
| Sweating | Low | High | Lose heat, control temperature |

Summary: Trace stimulus to response across systems, use figures from graphs, and close every homeostasis answer with negative feedback restoring normal.

Practice:
1. Explain why breathing stays fast after a race.
2. Cardiac output at 90 beats/min and stroke volume 80 cm³.
3. State the ADH response to dehydration and its effect on urine.
4. Breathing rate rises 14 to 35/min. Calculate percentage increase.

Answers:
1. Oxygen debt: extra oxygen oxidises lactic acid and restores ATP/glycogen; CO₂ remains high until cleared.
2. 90 × 80 = 7,200 cm³/min = 7.2 dm³/min.
3. More ADH released; kidney tubules more permeable; more water reabsorbed; small volume of concentrated urine.
4. (35 − 14) ÷ 14 × 100 = 150%.'),
(8, 'Comparative reproduction, development and specimen technique', '["8", "Comparative reproduction, development and specimen technique", "Compare life cycles; draw/label specimens to examination standard", "Timed drawing/specimen drill", "Specimens/models, rulers"]'::jsonb, '- **Week 8 — Comparative reproduction/technique:** Life cycles, fertilisation strategies, parental care, drawing rules, magnification, specimen description.', 'TOPIC: Life cycles compared; drawing and describing specimens to examination standard

Meaning: Comparing reproduction across groups shows the pattern examiners reward: gamete production, fertilisation site, development, parental care and survival strategy.

Comparisons:
1. Asexual reproduction (binary fission in Amoeba/bacteria, budding in yeast/Hydra, vegetative propagation in plants, fragmentation) produces genetically identical offspring fast, no mate needed, but little variation. Sexual reproduction mixes alleles — variation for selection (Week 3) — at the cost of time, energy and finding a mate.
2. Fertilisation: external (fish, amphibians — many eggs, water needed, little care, high loss) versus internal (reptiles, birds, mammals, insects — fewer gametes wasted, embryo protected). Development: egg-laying (oviparous), live-bearing with placenta (viviparous mammals), egg retained hatching inside (ovoviviparous, some sharks/snakes in outline).
3. Life cycles: complete metamorphosis in insects (egg → larva → pupa → adult, e.g. butterfly, mosquito, housefly) versus incomplete (egg → nymph → adult, e.g. grasshopper, cockroach). Amphibians: egg → tadpole (gills, tail) → froglet → adult (lungs, legs) — metamorphosis controlled by thyroxine. Plants: alternation of generations in outline (fern spore → prothallus → fern plant); flowering plants enclose the cycle in flower, seed and fruit (SS 2).
4. Parental care and survival: many offspring with no care (fish, plants) versus few with much care (mammals, birds) — both are successful strategies; state the trade-off. Seed dispersal, dormancy and germination conditions link plant reproduction to ecology.
5. Specimen technique: draw what you see, large (at least half the page width), single clear pencil lines, no shading, proportions correct; label lines ruled horizontally, labels outside the drawing, no arrowheads; title and magnification stated; description in order — shape, size, colour (fresh), parts and functions, habitat/adaptation. For microscope work: low power first, focus away from slide, draw few cells large, label nucleus, cytoplasm, cell wall/membrane as seen.

**Labelled diagram — life cycles and drawing rules:**
```text
Complete metamorphosis:   egg -> larva -> pupa -> adult   (butterfly, mosquito)
Incomplete:               egg -> nymph -> adult           (grasshopper)
Frog:                     egg -> tadpole -> froglet -> adult
Drawing:  [large outline, single lines] ---- label (horizontal, outside)
          title + magnification x5 ; no shading ; proportions true
```

| Feature | External fertilisation | Internal fertilisation |
|---|---|---|
| Site | Water/outside body | Inside female |
| Gametes | Very many | Fewer |
| Parental care | Usually little | Often more |
| Examples | Fish, frog | Bird, mammal, insect |

Worked example: a drawing 90 mm of a specimen 15 mm: magnification = 90 ÷ 15 = ×6. A frog lays 2,000 eggs, 40 reach adulthood: survival = 40 ÷ 2,000 × 100 = 2%. Verified.

Summary: Compare by fertilisation, development and care; draw large, label horizontally, state magnification.

Practice:
1. Give two advantages and one disadvantage of asexual reproduction.
2. Distinguish complete from incomplete metamorphosis with examples.
3. Why do fish produce so many eggs?
4. Specimen 8 mm drawn 64 mm: magnification?

Answers:
1. Fast, no mate needed, identical well-adapted offspring; little variation, disease can wipe out all.
2. Complete: egg–larva–pupa–adult (butterfly). Incomplete: egg–nymph–adult, nymph resembles adult (grasshopper).
3. External fertilisation and little care mean most eggs/young are lost; many eggs ensure some survive.
4. 64 ÷ 8 = ×8.'),
(9, 'Integrated revision', '["9", "Integrated revision", "Answer linked questions across all themes; correct weak areas", "Topic-circuit revision", "Past-style questions"]'::jsonb, '- **Week 9 — Integrated revision:** Linked-theme questions, diagram/cross/data circuits, error log, timing plan.', 'TOPIC: Linked-theme revision across SS 1–SS 3 Biology

Meaning: Revision week links themes the way WAEC/NECO theory and practical papers do. No new topic; every answer must connect at least two themes.

Revision circuits:
1. Cell → physiology: organelles to photosynthesis/respiration; membrane transport to kidney, root hair and alveolus adaptations (large surface area, thin, moist, rich blood supply — the exchange-surface pattern).
2. Coordination → homeostasis: reflex, hormones, feedback loops for glucose, temperature, water; sense organs and defects.
3. Genetics → evolution → ecology: variation, selection, resistance, diversity, conservation; crosses and pedigrees under time.
4. Reproduction → classification → disease: life cycles, vectors and their classification, transmission and prevention; plant reproduction and dispersal.
5. Practical circuit: one key identification, one experimental design, one graph interpretation, one specimen drawing, one population estimate — each timed, each marked against the Week 6/8 checklists. Keep an error log: topic, mistake type (fact, calculation, diagram, timing), correction, retest date.
6. Command words: define (exact meaning), state (short fact), explain (reason with because/therefore), describe (what happens in order), compare (both sides, point by point), suggest (apply knowledge to new case), calculate (working, units). Marks follow points: one clear point per mark, diagrams labelled for their own marks.

**Labelled diagram — exchange-surface pattern and error log:**
```text
Exchange surface: large area + thin + moist + good blood/air supply
  alveolus | villus | root hair | leaf mesophyll | gill filament
Error log: | Topic | Mistake | Correction | Retest |
```

| Circuit | Must produce | Time guide |
|---|---|---|
| Diagram drill | 2 labelled diagrams | 15 min each |
| Cross/pedigree | 2 solved with ratios | 10 min each |
| Data/graph | Trend + figures + explanation | 15 min |
| Experimental design | Variables, control, repeats, table | 15 min |
| Objective sweep | 40 questions, error log | 30 min |

Worked example (timing): a 2-hour theory paper of 100 marks allows 120 ÷ 100 = 1.2 minutes per mark; a 20-mark question gets about 24 minutes including reading. Verified — confirm actual paper length/marks from the current syllabus.

Summary: Link themes, practise every question type timed, log and retest errors; allocate time by marks.

Practice:
1. State the exchange-surface pattern and two examples.
2. A 15-mark question in a 100-mark, 2-hour paper: time allowed?
3. Write one point each linking genetics to evolution and ecology to disease.
4. Define "explain" as a command word.

Answers:
1. Large surface area, thin, moist, rich supply; alveolus, villus (root hair, gill).
2. 15 × 1.2 = 18 minutes.
3. Mutation/variation supplies alleles selection acts on; vector habitat (standing water) controls malaria transmission.
4. Give reasons — state what happens and why, using because/therefore.'),
(10, 'Mock WAEC/NECO-style examination', '["10", "Mock WAEC/NECO-style examination", "Answer objective/theory/practical-style questions timed", "Timed mock and review", "Mock paper, graph paper"]'::jsonb, '- **Week 10 — Mock:** Original objective/theory/practical-style paper, answers, marking guide, technique. No new topic.', 'TOPIC: Original mock paper, answers, marking guide and technique

Meaning: An original, timed rehearsal in WAEC/NECO style. Confirm the current official paper structure, duration and permitted materials before sitting; this mock is practice, not a prediction.

**Section A — Objective (answer all; 1 mark each).**
1. Which structure is absent in a bacterial cell? A Cell wall B Ribosome C True nucleus D Cytoplasm
2. A dichotomous key is based on: A habitat B paired observable features C size only D local names
3. Malaria is transmitted by: A male Anopheles B female Anopheles C tsetse fly D housefly
4. Active immunity differs from passive because it: A is immediate B makes memory cells C uses ready-made antibodies D lasts days
5. Antibiotic resistance spreads because resistant bacteria: A mutate on demand B survive and reproduce C are stronger D avoid the drug
6. Homologous structures indicate: A convergent evolution B common ancestry C identical function D recent mutation
7. Carrier mother (X^C X^c) × normal father: fraction of sons colour-blind is: A 0 B ¼ C ½ D all
8. Mark–recapture: 50 marked, second catch 60 with 15 marked. Population ≈ A 125 B 200 C 300 D 450
9. Plateau on a photosynthesis graph means: A reaction stopped B another factor limits C light is absent D enzyme destroyed
10. Cardiac output equals: A rate ÷ stroke volume B rate × stroke volume C rate + stroke volume D stroke volume ÷ rate

**Section B — Theory (answer Question 1 and any three others; 20 marks each).**
1. (a) Construct a dichotomous key to separate: spider, grasshopper, snail, earthworm. (8) (b) State four features of insects. (4) (c) A specimen 10 mm is drawn 75 mm. Calculate magnification and state three drawing rules. (8)
2. (a) Explain how cholera spreads and how each step can be broken. (10) (b) Distinguish active and passive immunity. (6) (c) Why must antibiotics not be used for viral diseases? (4)
3. (a) Explain natural selection using antibiotic resistance. (10) (b) State three lines of evidence for evolution with examples. (6) (c) Distinguish homologous and analogous structures. (4)
4. (a) Two carrier parents (Aa × Aa): draw the cross, give genotype and phenotype ratios, and the probability that two children are both aa. (12) (b) Explain why haemophilia is commoner in males. (8)
5. (a) Design an experiment to test the effect of light intensity on pondweed photosynthesis: hypothesis, variables, control, repeats, table headings, expected graph shape explained. (14) (b) State three factors affecting transpiration. (6)

**Answers and marking guide.**
Section A: 1 C, 2 B, 3 B, 4 B, 5 B, 6 B, 7 C, 8 B (50 × 60 ÷ 15 = 200), 9 B, 10 B. One mark each, no half marks.
Section B: award one mark per clear point up to the subtotal; diagrams earn their labelled points only. Q1(a) any workable key: legs present → spider (8 legs) vs grasshopper (6 legs); no legs → shell (snail) vs segmented, no shell (earthworm) — 2 marks per correct couplet. (b) three body parts, six legs, antennae, wings usually, exoskeleton (any four). (c) 75 ÷ 10 = ×7.5 (2); large, single lines, no shading, ruled horizontal labels, title/magnification (any three, 2 each with explanation). Q2(a) faecal–oral chain with matching breaks: safe water, sanitation, hand/food hygiene, treatment/isolation per guidance. (b) own antibodies + memory, long-lasting vs ready-made, immediate, short. (c) viruses lack bacterial targets; misuse selects resistance. Q3(a) variation/mutation, antibiotic kills susceptible, resistant survive/reproduce, allele frequency rises. (b) fossils, homologous organs, vestigial organs, embryos, biogeography, DNA — example each. (c) same plan/different function vs same function/different plan. Q4(a) Punnett square 1 AA : 2 Aa : 1 aa; phenotypes 3 normal : 1 affected; both aa = ¼ × ¼ = 1/16. (b) X-linked recessive; males have one X, one recessive allele shows; females need two. Q5(a) hypothesis stated; independent light intensity/distance, dependent bubbles/min, controls temperature/pondweed/CO₂, repeats averaged, table with units, rising-then-plateau graph explained by limiting factor. (b) light, temperature, wind, humidity.

**Technique:** read the whole paper first; answer compulsory questions; allocate minutes by marks; one point per line in theory; label every diagram; show calculation working with units; in practical-style questions name variables, control and repeats before describing apparatus; leave no objective blank; reserve final minutes to check names, units and that each sub-question was attempted.

Summary: The mock tests classification, disease, evolution, genetics, ecology and practical design together — the SS 3 standard is linking themes under time.

Practice (post-mock): rework every lost mark from the error log within 48 hours; redraw any diagram that lost label marks; redo any calculation without looking at the guide.

Answers: see marking guide above; a reworked answer is correct only when it earns the guide''s points unaided.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'biology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'physics', 'Physics', 'science', 7, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Physics.** No textbook text copied. Verify title, edition and approval before purchase/page references.\n- **Practical/lab safety:** low-voltage DC only for student circuits; mains electricity, transformers and cathode-ray/high-voltage apparatus teacher-demonstration only; never look directly at the Sun or laser beams; hot objects, steam and heated wires handled with tongs/insulation as directed; projectiles only in a cleared, supervised area with eye protection; no radioactive sources in student hands — nuclear work is data/graph work; report damaged insulation, spills and breakages at once.\n- **Calculations** are teaching examples with recomputed arithmetic; show formula, substitution, answer and unit. State g, and convert cm/mm and minutes before substituting.\n- **Diagram standard:** monospace teaching diagrams here; in examinations draw circuits with standard symbols, rays with arrows and normals, graphs with labelled axes, units and sensible scales.\n- Week 9 is integrated revision, Week 10 an original mock — no new topic in either."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Momentum, collisions and projectiles', '["1", "Momentum, collisions and projectiles", "Apply conservation of momentum, impulse; resolve projectile motion", "Trolley/air-track data; calculations", "Trolleys, timers, charts"]'::jsonb, '- **Week 1 — Momentum/projectiles:** p = mv, impulse, elastic/inelastic collisions, recoil, horizontal/vertical projectile components, range and time of flight.', 'TOPIC: Conservation of momentum, impulse, recoil and projectile motion

Meaning: Momentum is mass × velocity, p = mv (kg m/s), a vector. When the resultant external force on a system is zero, total momentum before an interaction equals total momentum after — the law behind collisions, recoil and rocket propulsion.

Momentum and collisions:
1. Impulse = force × time = change in momentum, FΔt = mΔv. Extending the time of impact (airbags, crumple zones, bending knees on landing, gloves in cricket) reduces the force for the same momentum change.
2. Elastic collision: kinetic energy and momentum both conserved (idealised balls). Inelastic: momentum conserved, kinetic energy not (vehicles crumpling, objects sticking). Perfectly inelastic: objects stick and move together.
3. Worked example (sticking): trolley A 2 kg at 3 m/s hits stationary trolley B 1 kg; they stick. Momentum before = 2 × 3 = 6 kg m/s. Combined mass 3 kg, so v = 6 ÷ 3 = 2 m/s. KE before = ½ × 2 × 9 = 9 J; after = ½ × 3 × 4 = 6 J; 3 J lost to heat/sound/deformation — inelastic. Verified.
4. Recoil: gun 4 kg fires bullet 0.02 kg at 400 m/s. Bullet momentum = 8 kg m/s, so gun recoils at 8 ÷ 4 = 2 m/s backwards. Rockets expel gas backwards; rocket gains forward momentum.
5. Newton''s second law in momentum form: F = Δp/Δt. A 0.5 kg ball hitting a wall at 10 m/s and rebounding at 10 m/s in 0.1 s: Δp = 0.5 × (10 − (−10)) = 10 kg m/s; average force = 10 ÷ 0.1 = 100 N. Sign/direction matters.

Projectiles:
1. Resolve initial velocity into horizontal (constant, no air resistance assumed) and vertical (acceleration g downward) components: u_x = u cosθ, u_y = u sinθ.
2. Time of flight (level ground) T = 2u sinθ/g; maximum height H = u²sin²θ/(2g); range R = u²sin2θ/g, maximum at 45°.
3. Worked example: u = 20 m/s at 30°, g = 10. u_y = 10 m/s, u_x ≈ 17.3 m/s. T = 2 × 10 ÷ 10 = 2.0 s. H = 100 ÷ 20 = 5 m. R = 17.3 × 2.0 ≈ 34.6 m. Verified (sin60° ≈ 0.866; R = 400 × 0.866 ÷ 10 = 34.6 m).
4. Horizontal projection: time to fall from height h is t = √(2h/g); range = u × t. Ball thrown horizontally at 15 m/s from 20 m: t = √(40/10) = 2 s; range = 30 m. Verified.

**Labelled diagram — collision and projectile:**
```text
[2 kg -> 3 m/s] [1 kg rest]  ==>  [3 kg -> 2 m/s]   momentum 6 = 6 kg m/s
Projectile:        _--‾‾--_        H = max height
                _-        -_       R = range, T = time of flight
             _-              -_    u_x constant, u_y changes by g
          launch 30deg          landing (same level)
```

| Quantity | Formula | Unit |
|---|---|---|
| Momentum | p = mv | kg m/s |
| Impulse | FΔt = mΔv | N s |
| Range | R = u² sin2θ / g | m |
| Time of flight | T = 2u sinθ / g | s |

Summary: Momentum is conserved in collisions and recoil; impulse spreads force over time; projectile motion is constant horizontal plus accelerated vertical.

Practice:
1. A 3 kg mass moves at 4 m/s and sticks to a stationary 1 kg mass. Final velocity?
2. Why do airbags reduce injury? Use impulse.
3. Projectile u = 30 m/s at 30° (g = 10): time of flight and maximum height.
4. Ball projected horizontally at 10 m/s from 45 m: range?

Answers:
1. p = 12; v = 12 ÷ 4 = 3 m/s.
2. Same momentum change over longer time → smaller average force.
3. u_y = 15; T = 30 ÷ 10 = 3 s; H = 225 ÷ 20 = 11.25 m.
4. t = √(90/10) = 3 s; range = 30 m.'),
(2, 'Equilibrium, centre of gravity and rotational motion', '["2", "Equilibrium, centre of gravity and rotational motion", "Apply torque balance, stability; use ω, v = rω, rotational KE outline", "Beam/balance practical", "Metre rules, masses"]'::jsonb, '- **Week 2 — Equilibrium/rotation:** Torque, couples, conditions for equilibrium, centre of gravity and stability, angular quantities, moment of inertia in outline.', 'TOPIC: Torque, stability and angular quantities

Meaning: A body is in equilibrium when resultant force is zero (no linear acceleration) and resultant torque is zero (no angular acceleration). Torque (moment) = force × perpendicular distance from the pivot.

Equilibrium and stability:
1. Principle of moments: for a balanced beam, clockwise moments = anticlockwise moments. Worked example: 40 N at 0.30 m left of pivot balances W at 0.20 m right: 40 × 0.30 = W × 0.20, so W = 12 ÷ 0.20 = 60 N. Verified.
2. A couple is two equal, opposite, parallel forces producing rotation only; torque of a couple = force × distance between forces (steering wheel, tap).
3. Centre of gravity (CG) is the point where total weight acts. Stability: stable if CG rises when displaced (wide base, low CG — bus, racing car); unstable if CG falls; neutral if CG stays level (ball on flat surface). A body topples when the line of action of weight falls outside the base.
4. Three-force equilibrium: forces form a closed triangle (Lami''s theorem in outline). Ladder, suspended sign and beam problems: resolve vertically, horizontally, and take moments about a convenient point to eliminate an unknown.

Rotational motion:
1. Angular displacement θ (radians), angular velocity ω = θ/t = 2πf = 2π/T, linear speed v = rω, centripetal acceleration a = v²/r = rω² (SS 2 link).
2. Worked example: wheel radius 0.35 m rotating at 2 revolutions/s: ω = 2π × 2 ≈ 12.6 rad/s; rim speed v = 0.35 × 12.6 ≈ 4.4 m/s. Verified.
3. Torque and angular acceleration: τ = Iα in outline, where I is moment of inertia (depends on mass distribution — mass far from axis gives larger I, harder to spin up: flywheel, figure skater pulling arms in spins faster as I falls and angular momentum Iω is conserved).
4. Rotational kinetic energy = ½Iω² in outline; rolling bodies have translational plus rotational KE. Gears/belts transfer torque and speed inversely (power = torque × ω).

**Labelled diagram — moments and stability:**
```text
 40 N v                 v 60 N
------+-----------------+------  beam, pivot at +
    0.30 m           0.20 m     40x0.30 = 60x0.20 = 12 N m
Stable: wide base, low CG   |   Topples when weight line falls outside base
      \  CG  /              |        CG
       \____/  base         |       /  \  <- weight line outside base
```

| Quantity | Formula | Unit |
|---|---|---|
| Torque/moment | F × d (perpendicular) | N m |
| Angular velocity | ω = 2πf | rad/s |
| Linear speed | v = rω | m/s |
| Couple torque | F × separation | N m |

Summary: Balance forces and moments; stability needs low CG and wide base; rotation mirrors linear motion with θ, ω and torque.

Practice:
1. A 50 N weight at 0.4 m balances W at 0.25 m. Find W.
2. State two ways to make a bus more stable.
3. Disc rotates 5 rev/s. Find ω.
4. Why does a skater spin faster pulling arms in?

Answers:
1. 50 × 0.4 = 20 = W × 0.25, W = 80 N.
2. Lower CG, widen base (also reduce top load).
3. ω = 2π × 5 ≈ 31.4 rad/s.
4. Moment of inertia falls; angular momentum Iω conserved, so ω rises.'),
(3, 'Heat transfer and thermal applications', '["3", "Heat transfer and thermal applications", "Explain conduction/convection/radiation; solve cooling, vapour and humidity sums", "Cooling-curve practical", "Thermometers, calorimeters"]'::jsonb, '- **Week 3 — Heat transfer:** Conduction, convection, radiation, emissivity, Newton''s cooling in outline, evaporation, saturated vapour, humidity/dew point.', 'TOPIC: Conduction, convection, radiation, cooling, evaporation and humidity

Meaning: Heat transfers from hotter to colder by conduction (through matter, no bulk movement), convection (bulk movement of fluid) and radiation (electromagnetic waves, no medium needed).

Mechanisms and applications:
1. Conduction: vibrations and free electrons pass energy; metals good conductors (free electrons), wood/plastic/air poor (insulators). Applications: saucepan metal base with plastic handle, lagging, double walls, vacuum flask (vacuum stops conduction/convection, silvering cuts radiation, stopper cuts convection/evaporation).
2. Convection: heated fluid expands, density falls, rises; cooler fluid sinks — convection currents (sea/land breezes, heating a room, refrigerator cooling unit at top). Cannot occur in solids or vacuum.
3. Radiation: infrared; good emitters are good absorbers (matt black), poor emitters/absorbers are shiny silver. Rate rises steeply with temperature. Applications: white/light roofs and clothing in hot climates, solar heaters (black absorber, glass cover), cooling fins blackened.
4. Newton''s law of cooling in outline: rate of cooling proportional to temperature excess over surroundings — cooling curve falls steeply then flattens. Worked reading: liquid cools 80°C → 60°C in 2 min (excess over 30°C room: 50 → 30), then 60°C → 48°C in next 2 min (excess 30 → 18): cooling slows as excess falls. Verified pattern.
5. Evaporation: fastest molecules escape a liquid surface, cooling the remainder (sweating, earthen pot cooling, refrigerator). Rate increases with temperature, surface area, wind, low humidity. Boiling occurs throughout at fixed temperature at given pressure; evaporation at surface at any temperature.
6. Saturated vapour and humidity: air holds a maximum water vapour at each temperature; relative humidity = (vapour present ÷ vapour at saturation at that temperature) × 100%. Dew point is the temperature at which vapour saturates and condenses (dew, fog, mist). Worked example: air contains 12 g/m³, saturation value 20 g/m³: RH = 12 ÷ 20 × 100 = 60%. Verified.

**Labelled diagram — vacuum flask and cooling curve:**
```text
Vacuum flask: [stopper] stops convection/evaporation
  silvered walls: cut radiation | vacuum: no conduction/convection
Temp ^ 80 *\
     |     *\___          cooling slows as excess over room falls
  30 | - - - - - - - - room temperature
     +----------------> time
```

| Method | Needs medium? | Good/bad example |
|---|---|---|
| Conduction | Yes (best in metals) | Copper base; wood handle |
| Convection | Fluid only | Sea breeze; room heating |
| Radiation | No | Matt black emitter; silver reflector |

Summary: Match mechanism to application; black/shiny, conductor/insulator choices are the examination points; humidity is a percentage of saturation.

Practice:
1. Why is a vacuum flask silvered and evacuated?
2. Explain sea breeze by convection.
3. Air holds 9 g/m³, saturation 15 g/m³. Relative humidity?
4. Give two differences between evaporation and boiling.

Answers:
1. Silvering reduces radiation; vacuum prevents conduction and convection.
2. Land heats faster, air above rises, cooler sea air moves in to replace it.
3. 9 ÷ 15 × 100 = 60%.
4. Evaporation: surface only, any temperature, cooling. Boiling: throughout liquid, fixed temperature, bubbles form.'),
(4, 'Waves II: interference, diffraction, resonance, Doppler', '["4", "Waves II: interference, diffraction, resonance, Doppler", "Explain superposition, Young slits, pipes/strings, Doppler shifts", "Ripple/slinky, sonometer outline", "Ripple tank/slinky, forks"]'::jsonb, '- **Week 4 — Waves II:** Superposition, interference, diffraction, polarisation, standing waves in strings/pipes, beats, Doppler effect.', 'TOPIC: Superposition, standing waves in strings and pipes, beats and Doppler effect

Meaning: When waves meet they superpose: displacements add. This produces interference, standing waves, beats and, with motion, Doppler shifts — all stepped up from SS 1 waves and SS 2 SHM.

Superposition phenomena:
1. Interference: coherent sources (same frequency, constant phase difference) give constructive interference (path difference = whole wavelengths, loud/bright) and destructive (path difference = half wavelength, quiet/dark). Young''s double-slit: fringe spacing x = λD/d. Worked example: λ = 600 nm = 6.0 × 10⁻⁷ m, D = 1.0 m, d = 0.50 mm = 5.0 × 10⁻⁴ m: x = 6.0 × 10⁻⁷ × 1.0 ÷ 5.0 × 10⁻⁴ = 1.2 × 10⁻³ m = 1.2 mm. Verified.
2. Diffraction: waves spread through a gap/round an obstacle; strongest when gap ≈ wavelength. Explains sound heard round corners (long λ) and limits of optical instruments. Polarisation (transverse waves only): polaroid sunglasses, stress analysis; proves light is transverse.
3. Standing waves: two identical waves travelling oppositely form nodes (no displacement) and antinodes (maximum). String fixed both ends: fundamental λ = 2L, harmonics f, 2f, 3f…; frequency rises with tension, falls with length and mass per unit length (sonometer, guitar). Open pipe: λ = 2L fundamental, all harmonics. Closed pipe: λ = 4L fundamental, odd harmonics only (f, 3f, 5f).
4. Worked example: closed pipe length 0.25 m, speed of sound 340 m/s: fundamental λ = 4 × 0.25 = 1.0 m; f = v/λ = 340 Hz. Next resonance 3f = 1,020 Hz. Verified.
5. Beats: two close frequencies produce loudness pulsing at the difference frequency (440 Hz and 444 Hz → 4 beats/s) — used in tuning. Resonance: a system driven at natural frequency vibrates with large amplitude (SS 2 link; bridges, radio tuning, microwave oven in outline).
6. Doppler effect: relative motion changes observed frequency — approaching source higher pitch, receding lower (ambulance siren, radar speed traps, red shift of galaxies in outline). No change in wave speed in the medium.

**Labelled diagram — standing waves and interference:**
```text
String (fixed ends):  N----A----N     fundamental: one loop, lambda = 2L
Closed pipe:  [closed] N----A (open)  fundamental: lambda = 4L
Two sources:  ) ) )  +  ( ( (   constructive: crest+crest = larger
              crest+trough = cancel (destructive)
```

| System | Fundamental λ | Harmonics |
|---|---|---|
| String, both ends fixed | 2L | f, 2f, 3f, … |
| Open pipe | 2L | f, 2f, 3f, … |
| Closed pipe | 4L | f, 3f, 5f, … |

Summary: Path difference decides interference; boundaries decide standing-wave harmonics; motion shifts observed frequency, not wave speed.

Practice:
1. State conditions for clear interference.
2. Open pipe 0.50 m, v = 340 m/s: fundamental frequency.
3. Forks 256 Hz and 260 Hz sounded together: beat frequency?
4. Why is sound heard round a corner but light does not bend noticeably?

Answers:
1. Coherent sources: same frequency/wavelength, constant phase difference, similar amplitude.
2. λ = 2L = 1.0 m; f = 340 ÷ 1.0 = 340 Hz.
3. 260 − 256 = 4 beats/s.
4. Sound wavelength (~1 m) is comparable to the opening, diffracting strongly; light wavelength (~10⁻⁷ m) is far smaller, negligible diffraction.'),
(5, 'AC circuits: reactance, impedance, resonance, power', '["5", "AC circuits: reactance, impedance, resonance, power", "Calculate X_L, X_C, Z, phase, power factor; explain resonance", "Calculations, phasor diagrams", "Calculators, charts"]'::jsonb, '- **Week 5 — AC circuits:** Reactance, impedance, phasors, resonance, power and power factor, household supply safety in outline.', 'TOPIC: Inductors and capacitors in AC, phasors, power factor

Meaning: In AC circuits, inductors and capacitors oppose current with reactance, and voltage and current may be out of phase. Impedance Z is the total opposition, combining resistance and reactance as phasors (vectors), not simple addition.

Reactance and impedance:
1. Inductive reactance X_L = 2πfL (ohms): rises with frequency; voltage leads current by 90° in a pure inductor. Capacitive reactance X_C = 1/(2πfC): falls with frequency; current leads voltage by 90° in a pure capacitor. Resistor: voltage and current in phase.
2. Series RLC impedance: Z = √(R² + (X_L − X_C)²); current I = V/Z; phase angle tanφ = (X_L − X_C)/R.
3. Worked example: R = 30 Ω, X_L = 50 Ω, X_C = 10 Ω, supply 100 V (rms). Net reactance = 40 Ω. Z = √(900 + 1,600) = √2,500 = 50 Ω. I = 100 ÷ 50 = 2.0 A. tanφ = 40/30, φ ≈ 53°, voltage leads current (inductive). Verified.
4. Resonance: X_L = X_C, so Z = R (minimum), current maximum, phase zero. Resonant frequency f₀ = 1/(2π√(LC)). Worked example: L = 0.10 H, C = 10 μF = 1.0 × 10⁻⁵ F: LC = 1.0 × 10⁻⁶, √(LC) = 1.0 × 10⁻³, f₀ = 1 ÷ (2π × 10⁻³) ≈ 159 Hz. Verified. Radio/TV tuning selects a station by resonance.
5. Power: only resistance dissipates average power, P = V_rms I_rms cosφ, where cosφ = R/Z is the power factor. In the worked example cosφ = 30/50 = 0.60; P = 100 × 2.0 × 0.60 = 120 W (check: I²R = 4 × 30 = 120 W). Low power factor wastes supply capacity; capacitors correct it in industry.
6. Household supply (outline, teacher-demonstration only for mains): live, neutral, earth; fuses/circuit breakers in live wire, earthing of metal cases, double insulation. Never work on mains circuits; student work is low-voltage only.

**Labelled diagram — phasor/impedance triangle:**
```text
        X_L - X_C (net reactance, 40 ohm)
           /|
          / |
     Z=50/  |        tan(phi) = 40/30, phi = 53 deg
        /___|
          R = 30 ohm     cos(phi) = R/Z = 0.60 (power factor)
Series RLC: --[R]--[L]--[C]--  same current; voltages add as phasors
```

| Component | Reactance | Phase |
|---|---|---|
| Resistor | R | V and I in phase |
| Inductor | X_L = 2πfL | V leads I by 90° |
| Capacitor | X_C = 1/(2πfC) | I leads V by 90° |

Summary: Add reactance as phasors, resonance cancels X_L with X_C, and only the resistive part consumes power.

Practice:
1. Calculate X_L for L = 0.20 H at f = 50 Hz (π ≈ 3.14).
2. R = 6 Ω, net reactance 8 Ω, supply 50 V: Z and I.
3. State two conditions at resonance.
4. Why do power companies penalise low power factor?

Answers:
1. X_L = 2 × 3.14 × 50 × 0.20 = 62.8 Ω.
2. Z = √(36 + 64) = 10 Ω; I = 50 ÷ 10 = 5 A.
3. X_L = X_C; Z minimum (= R), current maximum, V and I in phase (any two).
4. Larger current needed for same useful power, wasting capacity and heating cables.'),
(6, 'Electronics: semiconductors, diodes, transistors, logic', '["6", "Electronics: semiconductors, diodes, transistors, logic", "Explain p–n junction, rectification, transistor action, logic gates", "Low-voltage diode circuit", "Diodes, cells, meters"]'::jsonb, '- **Week 6 — Electronics:** Intrinsic/doped semiconductors, diode characteristics and rectification, transistor as switch/amplifier, logic gates and truth tables.', 'TOPIC: Doping, p–n junction, rectification, transistor action and logic gates

Meaning: Electronics controls current with semiconductor devices. Pure (intrinsic) silicon/germanium conducts poorly; doping with impurities creates n-type (extra electrons) and p-type (holes) material.

Devices:
1. p–n junction diode: forward bias (p positive) conducts easily after ~0.7 V for silicon; reverse bias blocks except tiny leakage until breakdown. Used for rectification: half-wave (one diode), full-wave bridge (four diodes), smoothed by a capacitor to give steadier DC (power supplies, chargers).
2. Worked reading: diode in series with 6 V supply and 100 Ω resistor, diode drop 0.7 V: resistor voltage = 5.3 V, current = 5.3 ÷ 100 = 0.053 A = 53 mA. Verified. LED needs a series resistor to limit current; never connect an LED directly across a supply.
3. Transistor (npn/pnp): small base current controls larger collector current, current gain h_FE = I_C/I_B. As a switch (cut-off/saturation: light/temperature sensors switching relays, alarms) and as an amplifier (small AC input, larger output). Worked example: I_B = 0.20 mA, I_C = 20 mA, gain = 20 ÷ 0.20 = 100. Verified.
4. Logic gates: NOT (inverter), AND (output 1 only if all inputs 1), OR (output 1 if any input 1), NAND, NOR, XOR in outline. Truth tables list all input combinations. Combinations build alarms, counters and computers; integrated circuits pack millions of transistors.
5. Sensors and systems: input (LDR, thermistor, microphone) → process (transistor/logic/amplifier) → output (lamp, buzzer, motor, relay). State the chain in that order in examinations.

**Labelled diagram — diode, rectifier and gates:**
```text
Diode symbol:  ----|>|----   triangle = p side, bar = n side; conducts p -> n
Half-wave: AC ~ -> diode -> pulsed DC (one half only) -> capacitor smooths
AND gate:  A --\        OR gate: A --\        NOT: A --|>o-- (output = not A)
           B --| AND )-- Y        B --| OR )-- Y
```

| Gate | Inputs A B | Output Y |
|---|---|---|
| AND | 0 0 / 0 1 / 1 0 / 1 1 | 0 / 0 / 0 / 1 |
| OR | 0 0 / 0 1 / 1 0 / 1 1 | 0 / 1 / 1 / 1 |
| NOT | 0 / 1 | 1 / 0 |

Summary: Doping makes n- and p-type; diodes rectify, transistors switch/amplify, gates decide — input, process, output.

Practice:
1. Distinguish n-type from p-type semiconductor.
2. Why is a capacitor placed across a rectifier output?
3. Transistor I_B = 0.5 mA, gain 80: I_C?
4. AND gate inputs 1 and 0: output? OR gate same inputs?

Answers:
1. n-type: electrons majority carriers (donor impurity). p-type: holes majority carriers (acceptor impurity).
2. Charges at peaks, discharges between, smoothing DC ripple.
3. I_C = 80 × 0.5 = 40 mA.
4. AND: 0. OR: 1.'),
(7, 'Quantum physics and applications', '["7", "Quantum physics and applications", "Use E = hf, photoelectric equation; outline X-rays, lasers, applications", "Data/graph work", "Charts, graph paper"]'::jsonb, '- **Week 7 — Quantum/applications:** Photons, photoelectric effect, stopping potential, X-ray production/uses/safety, lasers, electron diffraction in outline.', 'TOPIC: Photons, photoelectric effect, X-rays and lasers

Meaning: Quantum physics treats light as packets of energy (photons) as well as waves. The photoelectric effect — electrons emitted from a metal by light — cannot be explained by waves alone and is a favourite WAEC/NECO topic.

Photons and photoelectric effect:
1. Photon energy E = hf = hc/λ (h = 6.63 × 10⁻³⁴ J s, c = 3.0 × 10⁸ m/s). Einstein''s equation: hf = φ + KE_max, where φ is the work function (minimum energy to free an electron) and KE_max = ½mv_max² = eV_s (stopping potential).
2. Observations wave theory fails on: emission is instant; below threshold frequency f₀ = φ/h no electrons however bright the light; KE_max depends on frequency, not intensity; brighter light (more photons) gives more electrons (larger current), same KE_max.
3. Worked example: light f = 1.0 × 10¹⁵ Hz on metal φ = 3.0 × 10⁻¹⁹ J. E = 6.63 × 10⁻³⁴ × 1.0 × 10¹⁵ = 6.63 × 10⁻¹⁹ J. KE_max = 6.63 × 10⁻¹⁹ − 3.0 × 10⁻¹⁹ = 3.63 × 10⁻¹⁹ J. Stopping potential V_s = KE/e = 3.63 × 10⁻¹⁹ ÷ 1.6 × 10⁻¹⁹ ≈ 2.27 V. Verified.
4. Graph of KE_max against f is a straight line: gradient = h, intercept on f-axis = threshold frequency, intercept on KE axis = −φ. Applications: photocells (automatic doors, light meters, solar cells in outline — photovoltaic effect), photomultipliers.
5. X-rays: produced when fast electrons strike a metal target in a vacuum tube; short-wavelength EM radiation, ionising, penetrating. Uses: medical imaging, airport security, crystal structure, cancer therapy. Safety: shielding (lead), distance, minimum exposure, trained operators only — ionising radiation damages cells (SS 2 radioactivity link).
6. Lasers: monochromatic, coherent, parallel beam by stimulated emission in outline. Uses: surgery, barcode scanners, fibre-optic communication, cutting/welding, holography. Never look into a laser beam. Electron diffraction shows matter waves (de Broglie λ = h/mv in outline).

**Labelled diagram — photoelectric cell and KE–f graph:**
```text
 light hf ---> [metal cathode]  e- ---> anode -> current (stopping voltage Vs)
KE_max ^        /  gradient = h
       |       /
       |______/________> f     f0 = threshold frequency, KE=0 at f0
       |    f0
```

| Change | Effect on photocurrent | Effect on KE_max |
|---|---|---|
| Brighter light (same f) | Increases | No change |
| Higher frequency | Depends on photon flux (at fixed power, fewer photons) | Increases |
| Below threshold f | Zero | No emission |

Summary: E = hf; one photon frees one electron; frequency sets energy, intensity sets number.

Practice:
1. Photon energy for f = 5.0 × 10¹⁴ Hz (h = 6.63 × 10⁻³⁴).
2. Why does very bright red light not eject electrons from a metal that dim ultraviolet does?
3. State two uses and two safety rules for X-rays.
4. What do gradient and f-intercept of KE_max–f graph represent?

Answers:
1. E = 6.63 × 10⁻³⁴ × 5.0 × 10¹⁴ = 3.32 × 10⁻¹⁹ J.
2. Each red photon has energy below work function; brightness adds photons, not energy per photon. UV photons exceed φ.
3. Uses: imaging, security scanning (therapy, crystallography). Safety: lead shielding, distance, short exposure, trained operator (any two).
4. Gradient = Planck constant h; intercept = threshold frequency f₀.'),
(8, 'Practical investigation, errors and graph technique', '["8", "Practical investigation, errors and graph technique", "Design experiments, estimate errors, plot and interpret graphs", "Practical clinic", "Standard lab apparatus"]'::jsonb, '- **Week 8 — Practical technique:** Variables, repeats, parallax/zero errors, significant figures, straight-line graphs, gradient/intercept meaning.', 'TOPIC: Designing experiments, uncertainty, straight-line graphs

Meaning: Practical marks reward method: variables controlled, readings repeated, tables with units, graphs that yield a physical quantity from gradient or intercept, and honest error discussion.

Method:
1. Design: state aim/hypothesis; independent variable changed in steps; dependent variable measured; controls kept constant; suitable range and intervals; repeats and averages; safety named. Record raw readings as taken — never adjust to fit expectation.
2. Errors: systematic (zero error, calibration, parallax always one way — correct by zeroing, eye level) versus random (timing, reading scatter — reduce by repeats/averaging, larger quantities: time 20 oscillations, not one). Accuracy (closeness to true value) versus precision (closeness of repeats). Percentage uncertainty = (uncertainty ÷ reading) × 100%; e.g. length 50.0 ± 0.1 cm: 0.1 ÷ 50.0 × 100 = 0.2%. Verified.
3. Significant figures: answer to the precision of the least precise measurement; keep one extra digit during working. Units in table headings, not repeated in every cell; decimal places consistent.
4. Graphs: title, axes labelled with quantity and unit, sensible scale using most of the page, points plotted as crosses, line of best fit (straight or smooth curve) balancing points, gradient from a large triangle on the line (not between two data points), intercept read and interpreted. Linearise where needed: pendulum T² against l gives gradient 4π²/g; V against I gives resistance; 1/v against 1/u for lenses.
5. Worked example (pendulum): T²–l gradient measured 4.0 s²/m. g = 4π² ÷ gradient = 39.5 ÷ 4.0 ≈ 9.9 m/s². Verified. State what gradient/intercept mean physically — that sentence earns the mark.

**Labelled diagram — graph rules:**
```text
 y/unit ^            /  line of best fit through balanced points
        |          x/    gradient = rise/run from large triangle ON line
        |        x /     intercept: value where line meets y-axis
        |      x  /
        +--------------> x/unit     title, scales, crosses for points
```

| Experiment | Plot | Gradient gives |
|---|---|---|
| Pendulum | T² vs l | 4π²/g |
| Ohm''s law | V vs I | Resistance R |
| Lens | 1/v vs 1/u | −1 (intercept 1/f) |
| Cooling | Temperature vs time | Cooling rate (tangent) |

Summary: Control, repeat, tabulate with units, plot large, gradient from the line, interpret physically, discuss errors honestly.

Practice:
1. Distinguish systematic from random error with examples.
2. Time for 20 oscillations is 36.0 s: period? Why time 20?
3. Reading 25.0 ± 0.5 cm: percentage uncertainty?
4. T²–l gradient 4.1 s²/m: estimate g.

Answers:
1. Systematic: same bias each reading (zero error). Random: scatter either way (reaction time).
2. T = 36.0 ÷ 20 = 1.80 s; timing error spread over 20 periods, smaller percentage error.
3. 0.5 ÷ 25.0 × 100 = 2.0%.
4. g = 39.5 ÷ 4.1 ≈ 9.6 m/s².'),
(9, 'Integrated revision', '["9", "Integrated revision", "Answer linked questions across all themes under time", "Topic-circuit revision", "Past-style questions"]'::jsonb, '- **Week 9 — Integrated revision:** Linked mechanics/heat/waves/electricity/modern questions, error log, timing plan.', 'TOPIC: Linked-theme revision across SS 1–SS 3 Physics

Meaning: Revision links themes as WAEC/NECO papers do. No new topic; every answer connects formula, diagram/graph and physical meaning.

Revision circuits:
1. Mechanics: motion, momentum, circular motion, SHM, gravitation, energy — one problem, several principles; check units and direction/signs.
2. Heat/gas/waves/optics: calorimetry with heat transfer, gas laws with graphs, waves with interference/standing waves, mirrors/lenses with ray diagrams drawn to scale.
3. Electricity/magnetism/electronics: Kirchhoff with internal resistance, induction/transformers, AC impedance, diode/transistor/logic chains.
4. Modern: photoelectric with atomic structure, radioactivity half-life graphs, X-ray/laser applications and safety.
5. Practical circuit: one graph plotted and gradient interpreted, one experimental design, one error/uncertainty sum, one circuit diagram with meter readings — each timed, marked against Week 8 rules. Error log: topic, mistake type (formula, units, algebra, graph, timing), correction, retest date.
6. Command words: define, state, explain, describe, calculate (formula, substitution, unit), sketch (shape and labels, not to scale), draw (accurate, to scale where stated). Marks follow points; show working — method marks survive arithmetic slips.

**Labelled diagram — formula web:**
```text
Mechanics: F=ma  p=mv  E=1/2mv^2=mgh  a=v^2/r  T=2pi sqrt(l/g)
Waves: v=f lambda   x=lambda D/d   closed pipe lambda=4L
Electricity: V=IR  E=I(R+r)  Z=sqrt(R^2+(XL-XC)^2)  P=VI cos(phi)
Modern: E=hf  hf=phi+KE_max  N=N0(1/2)^(t/T_half)
```

| Circuit | Must produce | Time guide |
|---|---|---|
| Calculation set | 5 multi-step sums with units | 40 min |
| Graph | Plot, gradient, interpretation | 25 min |
| Diagram set | Circuit + ray + phasor | 20 min |
| Objective sweep | 40 questions, error log | 30 min |

Worked example (timing): 2-hour paper, 100 marks: 120 ÷ 100 = 1.2 min/mark; 20-mark question ≈ 24 min. Verified — confirm actual paper length/marks from the current syllabus.

Summary: Link principles, show working with units, log and retest errors, allocate time by marks.

Practice:
1. State the four steps of a calculation answer.
2. A 10-mark question in a 100-mark 2-hour paper: time?
3. Sketch vs draw: difference?
4. Half-life 6 h: fraction remaining after 18 h?

Answers:
1. Formula, substitution with units converted, arithmetic, answer with unit (and direction where vector).
2. 10 × 1.2 = 12 minutes.
3. Sketch: shape/labels, not to scale. Draw: accurate, ruler/scale as instructed.
4. 18 ÷ 6 = 3 half-lives; (½)³ = ⅛ remains.'),
(10, 'Mock WAEC/NECO-style examination', '["10", "Mock WAEC/NECO-style examination", "Answer objective/theory/practical-style questions timed", "Timed mock and review", "Mock paper, graph paper"]'::jsonb, '- **Week 10 — Mock:** Original objective/theory/practical-style paper, answers, marking guide, technique. No new topic.', 'TOPIC: Original mock paper, answers, marking guide and technique

Meaning: An original, timed rehearsal in WAEC/NECO style. Confirm current official paper structure, duration and permitted materials before sitting; this mock is practice, not a prediction. Take g = 10 m/s².

**Section A — Objective (answer all; 1 mark each).**
1. Momentum unit is: A N B kg m/s C J D W
2. 2 kg at 6 m/s sticks to stationary 4 kg. Final speed: A 1 B 2 C 3 D 4 m/s
3. Projectile range is maximum at: A 30° B 45° C 60° D 90°
4. Stability is increased by: A high CG B narrow base C low CG, wide base D top load
5. Heat transfer needing no medium: A conduction B convection C radiation D evaporation
6. Closed pipe fundamental λ = A L B 2L C 3L D 4L
7. At series resonance: A Z maximum B current maximum C X_L = 0 D phase 90°
8. Diode conducts easily when: A reverse biased B forward biased C unbiased D heated
9. Photoelectric KE_max increases with: A intensity B frequency C area D time
10. Gradient of T²–l graph equals: A g B 4π²/g C 2π/g D 1/g

**Section B — Theory (answer Question 1 and any three others; 20 marks each).**
1. (a) Trolley 3 kg at 4 m/s sticks to stationary 1 kg trolley. Find final velocity and KE lost. (8) (b) Explain airbag protection using impulse. (6) (c) Projectile 40 m/s at 30°: time of flight, maximum height, range. (6)
2. (a) Beam balances: 60 N at 0.25 m from pivot against W at 0.30 m. Find W; state equilibrium conditions. (8) (b) Explain stability with CG and base. (6) (c) Wheel radius 0.50 m, 3 rev/s: ω and rim speed. (6)
3. (a) Explain conduction, convection, radiation with one application each. (12) (b) Closed pipe 0.40 m, v = 340 m/s: fundamental and next resonance frequency. (8)
4. (a) Series circuit R = 40 Ω, X_L = 70 Ω, X_C = 40 Ω, supply 100 V rms: Z, I, power factor, power. (12) (b) Explain rectification and smoothing. (8)
5. (a) Light f = 8.0 × 10¹⁴ Hz, work function 2.0 × 10⁻¹⁹ J (h = 6.63 × 10⁻³⁴, e = 1.6 × 10⁻¹⁹): photon energy, KE_max, stopping potential. (12) (b) State three observations supporting photon theory. (8)

**Answers and marking guide.**
Section A: 1 B, 2 B (12 ÷ 6 = 2), 3 B, 4 C, 5 C, 6 D, 7 B, 8 B, 9 B, 10 B. One mark each.
Section B: one mark per point; method marks for correct formula/substitution even if arithmetic slips. Q1(a) p = 12, v = 12 ÷ 4 = 3 m/s; KE before 24 J, after ½ × 4 × 9 = 18 J, lost 6 J. (b) same Δp, longer Δt, smaller F. (c) u_y = 20, T = 4 s; H = 400 ÷ 20 = 20 m; R = 40² × sin60 ÷ 10 ≈ 138.6 m. Q2(a) 60 × 0.25 = 15 = W × 0.30, W = 50 N; resultant force and torque zero. (b) low CG, wide base, weight line inside base. (c) ω = 2π × 3 ≈ 18.8 rad/s; v = 0.50 × 18.8 ≈ 9.4 m/s. Q3(a) mechanism + application each (metal pan/insulated handle; sea breeze; black solar absorber/silver flask). (b) λ = 4 × 0.40 = 1.6 m, f = 340 ÷ 1.6 = 212.5 Hz; next 3f = 637.5 Hz. Q4(a) net reactance 30 Ω, Z = √(1,600 + 900) = 50 Ω, I = 2 A, cosφ = 40/50 = 0.80, P = 100 × 2 × 0.80 = 160 W. (b) diode passes one direction; bridge full-wave; capacitor smooths. Q5(a) E = 6.63 × 10⁻³⁴ × 8.0 × 10¹⁴ = 5.30 × 10⁻¹⁹ J; KE_max = 3.30 × 10⁻¹⁹ J; V_s = 3.30 ÷ 1.6 ≈ 2.06 V. (b) threshold frequency, instant emission, KE depends on frequency not intensity, current depends on intensity (any three).

**Technique:** read the whole paper; compulsory question first; minutes by marks; formula–substitution–unit on every calculation; convert cm/mm/minutes before substituting; diagrams labelled (circuit symbols, ray arrows, phasor triangle); graphs titled with units and gradient from a large triangle on the line; leave no objective blank; final check for units, signs/directions and attempted sub-questions.

Summary: The mock tests momentum, equilibrium, heat, waves, AC, electronics and quantum physics together — SS 3 standard is linked principles under time.

Practice (post-mock): rework every lost mark from the error log within 48 hours; redo calculations unaided; redraw any diagram that lost label marks.

Answers: see marking guide; a reworked answer counts only when it earns the guide''s points unaided.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'physics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'chemistry', 'Chemistry', 'science', 8, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Practical/lab safety:** eye protection for all wet work; dilute reagents only for student work, concentrated acids/alkalis, bromine, chlorine generation and flammable solvents teacher-demonstration in fume cupboard where required; never taste or pipette by mouth (use pipette filler); add acid to water, never water to concentrated acid; heat flammables in water bath, no naked flame; label every bottle, dispose of waste as directed, wash hands after practical work, report spills/breakages at once. No student preparation of gases beyond the approved syllabus practicals.\n- **Calculations** are teaching examples with recomputed arithmetic; show formula, substitution, answer and unit (mol/dm³, g, cm³). State relative atomic masses used.\n- **Diagram standard:** monospace teaching diagrams here; in examinations draw apparatus in section with labels, structures with all bonds/atoms shown, and state observations separately from inferences in qualitative work.\n- Week 9 is integrated revision, Week 10 an original mock — no new topic in either."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Acid–base equilibria, pH and buffers', '["1", "Acid–base equilibria, pH and buffers", "Calculate pH, Ka; explain indicators and buffers", "pH/indicator practical (dilute)", "pH paper/meter, indicators"]'::jsonb, '- **Week 1 — Acid–base equilibria:** Strong/weak acids and bases, pH scale calculations, Ka/Kb in outline, indicators, buffers and applications.', 'TOPIC: Strong and weak acids/bases, pH calculations, indicators and buffers

Meaning: Acids donate protons (H⁺), bases accept protons (Brønsted–Lowry). Strong acids ionise completely in water; weak acids ionise partially, setting up an equilibrium — that difference drives pH, conductivity and reaction rate with metals/carbonates.

pH and equilibria:
1. pH = −log₁₀[H⁺]; [H⁺] in mol/dm³. pH 0–14 at room temperature: below 7 acidic, 7 neutral, above 7 alkaline. Each pH unit is a tenfold change in [H⁺].
2. Worked examples: 0.010 mol/dm³ HCl (strong, [H⁺] = 0.010 = 10⁻²): pH = 2. 0.0010 mol/dm³ HCl: pH = 3. Solution pH 5: [H⁺] = 10⁻⁵ mol/dm³. 0.010 mol/dm³ NaOH: [OH⁻] = 10⁻², pOH = 2, pH = 14 − 2 = 12. Verified.
3. Weak acid equilibrium: HA ⇌ H⁺ + A⁻, Ka = [H⁺][A⁻]/[HA]. Larger Ka (smaller pKa) = stronger weak acid. Ethanoic acid Ka ≈ 1.8 × 10⁻⁵ mol/dm³ in outline. Diluting a weak acid increases percentage ionisation but pH still rises towards 7.
4. Comparing equal concentrations: strong acid has lower pH, higher conductivity, faster reaction with magnesium/zinc and carbonate than weak acid; total moles of H⁺ available for neutralisation can still be equal — rate and extent are different ideas.
5. Indicators change colour over a pH range: methyl orange (red–yellow, ~3–4.5, strong acid–weak base), litmus (red–blue, ~5–8, rough), phenolphthalein (colourless–pink, ~8–10, weak acid–strong base). Choose indicator whose range matches the steep pH jump at equivalence.
6. Buffer solution resists pH change on adding small amounts of acid/alkali: weak acid + its salt (ethanoic acid/sodium ethanoate) or weak base + its salt (ammonia/ammonium chloride). Added H⁺ is removed by A⁻ → HA; added OH⁻ is removed by HA → A⁻ + H₂O. Blood (hydrogencarbonate buffer), soils and shampoos use buffers.

**Labelled diagram — pH scale and buffer action:**
```text
pH: 0 ---- 2 ---- 4 ---- 7 ---- 10 ---- 12 ---- 14
    strong  weak   neutral   weak    strong
    acid    acid             alkali  alkali
Buffer HA/A-:  add H+ -> A- + H+ -> HA (removed) ; add OH- -> HA + OH- -> A- + H2O
```

| Solution (0.1 mol/dm³) | Approx. pH | Conductivity |
|---|---|---|
| HCl (strong acid) | 1 | High |
| Ethanoic acid (weak) | ~3 | Low |
| NaCl (neutral salt) | 7 | High |
| Ammonia solution (weak base) | ~11 | Low |
| NaOH (strong base) | 13 | High |

Summary: pH is logarithmic; strong means complete ionisation, weak means equilibrium; buffers are weak acid/base plus its salt.

Practice:
1. Calculate pH of 0.10 mol/dm³ HCl and of 0.0010 mol/dm³ NaOH.
2. [H⁺] = 10⁻⁴ mol/dm³: pH? Acidic or alkaline?
3. Why is phenolphthalein unsuitable for HCl–ammonia titration?
4. Explain how ethanoic acid/ethanoate buffer resists added alkali.

Answers:
1. HCl: [H⁺] = 10⁻¹, pH 1. NaOH: [OH⁻] = 10⁻³, pOH 3, pH 11.
2. pH 4, acidic.
3. Equivalence pH is below 7 (acidic salt); phenolphthalein changes at pH 8–10 — use methyl orange.
4. Added OH⁻ reacts with HA forming A⁻ and water; [H⁺] barely changes.'),
(2, 'Solubility equilibria and salt hydrolysis', '["2", "Solubility equilibria and salt hydrolysis", "Use Ksp, common-ion effect; predict salt solution pH", "Precipitation practical (dilute)", "Dilute solutions, test tubes"]'::jsonb, '- **Week 2 — Solubility:** Solubility product Ksp, predicting precipitation, common-ion effect, hydrolysis of salts, water hardness in outline.', 'TOPIC: Solubility product, common-ion effect and pH of salt solutions

Meaning: Even "insoluble" salts dissolve slightly, setting up equilibrium between solid and its ions. The solubility product Ksp measures that equilibrium and predicts precipitation.

Ksp and precipitation:
1. For AgCl(s) ⇌ Ag⁺(aq) + Cl⁻(aq), Ksp = [Ag⁺][Cl⁻] (solid omitted), constant at fixed temperature. For CaF₂(s) ⇌ Ca²⁺ + 2F⁻, Ksp = [Ca²⁺][F⁻]² — powers equal stoichiometric coefficients.
2. Worked example: saturated AgCl has [Ag⁺] = [Cl⁻] = 1.3 × 10⁻⁵ mol/dm³. Ksp = (1.3 × 10⁻⁵)² = 1.69 × 10⁻¹⁰ mol²/dm⁶. Verified. Smaller Ksp = less soluble (compare salts of same formula type only).
3. Predicting precipitation: calculate ionic product Q with actual concentrations; if Q > Ksp precipitate forms until Q = Ksp; if Q < Ksp no precipitate, more solid can dissolve. This underlies qualitative tests (Ba²⁺ with sulfate, Ag⁺ with chloride).
4. Common-ion effect: adding an ion already in the equilibrium shifts it left (Le Chatelier, SS 2), reducing solubility — e.g. adding NaCl to saturated AgCl precipitates more AgCl; adding ethanoate to ethanoic acid suppresses ionisation (buffer link).
5. Salt hydrolysis: salt of strong acid + strong base (NaCl) neutral; strong acid + weak base (NH₄Cl) acidic (NH₄⁺ + H₂O ⇌ NH₃ + H₃O⁺); weak acid + strong base (sodium ethanoate, Na₂CO₃) alkaline; weak + weak depends on relative strengths. Predict titration indicator from this (Week 1).
6. Hard water contains Ca²⁺/Mg²⁺ (temporary hardness: hydrogencarbonates, removed by boiling; permanent: sulfates/chlorides). Softening: washing soda (precipitates CaCO₃), ion-exchange resin. Hard water wastes soap (scum) and furs kettles/boilers, but supplies calcium and tastes better in outline.

**Labelled diagram — solubility equilibrium:**
```text
AgCl(s)  <====>  Ag+(aq) + Cl-(aq)      Ksp = [Ag+][Cl-]
add Cl- (common ion) -> equilibrium shifts left -> more AgCl(s) precipitates
Q > Ksp: precipitate   Q = Ksp: saturated   Q < Ksp: unsaturated
```

| Salt type | Example | Solution pH |
|---|---|---|
| Strong acid + strong base | NaCl, KNO₃ | 7 |
| Strong acid + weak base | NH₄Cl, CuSO₄ | < 7 |
| Weak acid + strong base | CH₃COONa, Na₂CO₃ | > 7 |

Summary: Ksp with correct powers, Q compared with Ksp predicts precipitation, common ions suppress solubility, parent acid/base strength sets salt pH.

Practice:
1. Write Ksp expression for PbCl₂ and for BaSO₄.
2. Saturated Ca(OH)₂: [Ca²⁺] = 0.010, [OH⁻] = 0.020 mol/dm³. Calculate Ksp.
3. Predict pH (acidic/neutral/alkaline) of NH₄NO₃ and K₂CO₃ solutions.
4. Explain common-ion effect with saturated AgCl + HCl.

Answers:
1. Ksp = [Pb²⁺][Cl⁻]²; Ksp = [Ba²⁺][SO₄²⁻].
2. Ksp = 0.010 × (0.020)² = 0.010 × 4.0 × 10⁻⁴ = 4.0 × 10⁻⁶ mol³/dm⁹.
3. NH₄NO₃ acidic; K₂CO₃ alkaline.
4. Added Cl⁻ shifts equilibrium left; AgCl precipitates, solubility falls.'),
(3, 'Transition metals and complex ions', '["3", "Transition metals and complex ions", "Explain variable oxidation states, coloured ions, complexes, catalysts", "Colour/complex observations", "Dilute salts, ammonia solution"]'::jsonb, '- **Week 3 — Transition metals:** d-block properties, oxidation states, coloured compounds, complex ions/ligands, catalytic and industrial uses.', 'TOPIC: d-block properties, coloured compounds, ligands and catalysis

Meaning: Transition metals (d-block, e.g. Fe, Cu, Zn, Cr, Mn, Ni, Co) show properties unlike s-block metals: variable oxidation states, coloured compounds, complex formation and catalytic activity.

Properties:
1. Variable oxidation states: Fe²⁺/Fe³⁺, Cu⁺/Cu²⁺, Mn from +2 to +7 (MnO₄⁻), Cr +3/+6 (Cr₂O₇²⁻). This allows redox cycling — the basis of catalysis (Fe in Haber, V₂O₅ in Contact, Ni in hydrogenation, MnO₂ in peroxide decomposition) and of redox titrations (Week 5).
2. Coloured ions/compounds: Cu²⁺ blue, Fe²⁺ green, Fe³⁺ yellow-brown, Cr³⁺ green/violet, MnO₄⁻ purple, CrO₄²⁻ yellow, Cr₂O₇²⁻ orange. Colour arises from d-electron transitions in outline; zinc compounds (full d subshell) are white/colourless — Zn is often excluded from strict transition-metal definition.
3. Complex ions: central metal ion bonded to ligands (molecules/ions donating lone pairs): [Cu(NH₃)₄]²⁺ deep blue (excess ammonia on Cu²⁺, after pale-blue precipitate dissolves), [Fe(SCN)]²⁺ blood-red (test for Fe³⁺), [Ag(NH₃)₂]⁺ (Tollens'' reagent, Week 6), [Zn(OH)₄]²⁻ in excess NaOH (zinc hydroxide is amphoteric; in excess ammonia zinc instead forms an ammine complex, [Zn(NH₃)₄]²⁺). Coordination number = number of ligand bonds (commonly 4 or 6).
4. Hydroxide precipitates with NaOH/ammonia (qualitative analysis): Cu²⁺ pale blue, Fe²⁺ green (browns in air), Fe³⁺ red-brown, Zn²⁺/Al³⁺ white dissolving in excess NaOH (only zinc hydroxide also dissolves in excess ammonia; aluminium hydroxide does not), Ca²⁺ white with carbonate. Observation first, inference second (Week 8).
5. Uses and issues: iron/steel, copper wiring and plumbing, nickel alloys, chromium plating/stainless steel, manganese steel; catalysts save energy; heavy-metal pollution (lead, mercury, cadmium) is toxic and bioaccumulates — disposal and recycling matter (Week 7).

**Labelled diagram — complex ion formation:**
```text
Cu2+ (pale blue) + NH3 -> Cu(OH)2 pale-blue precipitate
   + excess NH3 -> [Cu(NH3)4]2+ deep-blue solution (complex ion)
        NH3   NH3
          \   /
           Cu2+        ligands donate lone pairs; coordination number 4 here
          /   \
        NH3   NH3
```

| Ion | Colour | Test/notes |
|---|---|---|
| Cu²⁺ | Blue | Pale-blue ppt with NaOH; deep blue with excess NH₃ |
| Fe²⁺ | Green | Green ppt, browns in air |
| Fe³⁺ | Yellow-brown | Red-brown ppt; blood-red with SCN⁻ |
| Zn²⁺ | Colourless | White ppt, dissolves in excess NaOH/NH₃ |

Summary: Variable oxidation states, colour, complexes and catalysis define transition metals; hydroxide/complex tests identify their ions.

Practice:
1. Give three characteristic properties of transition metals with examples.
2. Observations when ammonia is added dropwise then excess to CuSO₄ solution?
3. Why are zinc compounds white?
4. Name catalyst and process: Fe, V₂O₅, Ni.

Answers:
1. Variable oxidation states (Fe²⁺/Fe³⁺), coloured compounds (Cu²⁺ blue), complex formation ([Cu(NH₃)₄]²⁺), catalysis (any three).
2. Pale-blue precipitate forms, then dissolves in excess to deep-blue solution.
3. Zn²⁺ has a full d subshell; no d-electron transitions to absorb visible light (outline).
4. Fe — Haber ammonia; V₂O₅ — Contact sulfuric acid; Ni — hydrogenation of oils/alkenes.'),
(4, 'Nitrogen and sulfur chemistry', '["4", "Nitrogen and sulfur chemistry", "Describe ammonia, nitric acid, sulfur and sulfuric acid chemistry/uses", "Chart/model work", "Charts, models"]'::jsonb, '- **Week 4 — Nitrogen/sulfur:** Nitrogen cycle link, Haber conditions revisited as equilibrium, nitric acid, sulfur allotropes/oxides, Contact process, acid rain.', 'TOPIC: Ammonia, nitric acid, sulfur oxides, sulfuric acid and acid rain

Meaning: Nitrogen and sulfur compounds link fertilisers, industry and environment. Examination answers need process conditions, equations and uses together.

Nitrogen chemistry:
1. Nitrogen is unreactive (strong N≡N triple bond). Haber process: N₂ + 3H₂ ⇌ 2NH₃, iron catalyst, ~450°C, ~200 atm, unreacted gases recycled (SS 2 equilibrium: high pressure favours NH₃, low temperature favours yield but slow rate — compromise). Ammonia: fertilisers (ammonium nitrate/sulfate, urea), nitric acid manufacture, refrigerant, cleaning agent in dilute solution.
2. Ammonia properties: alkaline gas, very soluble, turns damp red litmus blue, white fumes with HCl (NH₄Cl). Laboratory preparation from ammonium salt + alkali, dried over quicklime (CaO), collected by upward delivery (less dense than air) — teacher-directed.
3. Nitric acid (Ostwald process in outline: NH₃ oxidised over Pt/Rh catalyst to NO, then NO₂, absorbed in water). Concentrated HNO₃ is a strong oxidising agent; nitrates are fertilisers and explosives precursors — handle/store only as directed. Test for nitrate: brown ring test in outline (teacher demonstration).
4. Sulfur: allotropes (rhombic/monoclinic), burns in air to SO₂ (acidic, reducing, bleaching by reduction, preservative). Contact process: S → SO₂ → SO₃ (V₂O₅ catalyst, ~450°C, excess air/O₂) → absorbed in concentrated H₂SO₄ to oleum, diluted carefully to sulfuric acid (never add water to concentrated acid).
5. Sulfuric acid uses: fertilisers (superphosphate, ammonium sulfate), detergents, paints, car batteries (dilute), dehydrating agent (concentrated: chars sugar, dries gases except NH₃). Acid rain: SO₂/NOₓ + water/oxygen → sulfurous/sulfuric/nitric acids; damages buildings (limestone), lakes, forests, metals; control by low-sulfur fuels, flue-gas desulfurisation, catalytic converters, renewable energy.

**Labelled diagram — Haber and Contact flow:**
```text
Haber:   N2 + 3H2 --Fe, 450C, 200 atm--> NH3 (condensed out, gases recycled)
Contact: S -> SO2 --V2O5, 450C, O2--> SO3 -> oleum -> H2SO4 (dilute with care)
Acid rain: SO2/NOx + H2O/O2 -> acids -> limestone, lakes, forests damaged
```

| Process | Reaction | Catalyst | Product use |
|---|---|---|---|
| Haber | N₂ + 3H₂ ⇌ 2NH₃ | Iron | Fertilisers |
| Ostwald | NH₃ → NO → NO₂ → HNO₃ | Pt/Rh | Fertilisers, explosives |
| Contact | 2SO₂ + O₂ ⇌ 2SO₃ | V₂O₅ | H₂SO₄ manufacture |

Worked example: Haber yield — 28 g N₂ (1 mol, N = 14) can form 2 mol NH₃ = 2 × 17 = 34 g at 100% conversion; at 15% conversion per pass, 34 × 0.15 = 5.1 g per pass, hence recycling. Verified.

Summary: Conditions are compromises between yield, rate and cost; SO₂/NOₓ link industry to acid rain and its control.

Practice:
1. Why is 450°C used in Haber despite lower yield than 200°C?
2. Test for ammonia gas.
3. Why is SO₃ absorbed in concentrated acid, not water?
4. State two effects and two controls of acid rain.

Answers:
1. Rate too slow at low temperature even with catalyst; 450°C balances rate and yield.
2. Damp red litmus turns blue; white fumes with concentrated HCl (teacher).
3. Direct absorption in water forms dangerous acid mist; oleum route is controlled and efficient.
4. Effects: limestone corrosion, lake acidification/forest damage. Controls: low-sulfur fuel, flue-gas desulfurisation, catalytic converters (any two each).'),
(5, 'Halogens and redox titrations', '["5", "Halogens and redox titrations", "Compare halogen reactivity; calculate permanganate/iodine titrations", "Titration practical (dilute)", "Burettes, pipettes"]'::jsonb, '- **Week 5 — Halogens/redox titration:** Group 7 trends, displacement, hydrogen halides, bleaching; KMnO₄ and iodine–thiosulfate titrations.', 'TOPIC: Group 7 trends, displacement reactions, permanganate and iodine titrations

Meaning: Halogens (F, Cl, Br, I) are reactive non-metals whose oxidising power falls down the group. Redox titrations measure reducing/oxidising agents quantitatively — a core WAEC practical calculation.

Halogens:
1. Trends down Group 7: colour deepens (F₂ pale yellow gas, Cl₂ greenish-yellow gas, Br₂ red-brown liquid, I₂ grey-black solid/purple vapour), melting/boiling points rise, reactivity/oxidising power falls (atoms larger, harder to gain an electron), hydrogen halides become stronger acids (HF weak, HCl/HBr/HI strong) and less thermally stable.
2. Displacement: more reactive halogen displaces less reactive from its salt: Cl₂ + 2KBr → 2KCl + Br₂ (orange); Br₂ + 2KI → 2KBr + I₂ (brown). Fluorine is too reactive for aqueous displacement. Test for halides with AgNO₃ then ammonia: AgCl white (soluble in dilute NH₃), AgBr cream (soluble in concentrated NH₃), AgI yellow (insoluble).
3. Chlorine uses: water disinfection, bleach (sodium chlorate(I)), PVC manufacture, solvents. Bleaching by chlorine water is oxidation (hypochlorous acid), permanent; SO₂ bleaching is reduction, temporary. Chlorine is toxic — generation/handling teacher-only in fume cupboard.

Redox titrations:
1. Potassium permanganate(VII), KMnO₄, purple, self-indicating: in acid solution MnO₄⁻ + 8H⁺ + 5e⁻ → Mn²⁺ + 4H₂O (purple → colourless); endpoint first permanent pale pink. Used for Fe²⁺ (MnO₄⁻ + 5Fe²⁺ + 8H⁺ → Mn²⁺ + 5Fe³⁺ + 4H₂O) and oxalate (warm, acidified).
2. Worked example: 25.0 cm³ Fe²⁺ solution needs 20.0 cm³ of 0.020 mol/dm³ KMnO₄. Moles MnO₄⁻ = 0.020 × 20.0/1,000 = 4.0 × 10⁻⁴ mol. Fe²⁺ moles = 5 × 4.0 × 10⁻⁴ = 2.0 × 10⁻³ mol in 25.0 cm³. Concentration = 2.0 × 10⁻³ ÷ 0.0250 = 0.080 mol/dm³. Verified.
3. Iodine–thiosulfate: oxidising agent liberates I₂ from KI; I₂ + 2S₂O₃²⁻ → 2I⁻ + S₄O₆²⁻, starch indicator added near endpoint (blue-black → colourless). Used for Cu²⁺, chlorate(I) in bleach, dissolved oxygen in outline.
4. Worked example: I₂ from a sample needs 24.0 cm³ of 0.10 mol/dm³ thiosulfate. Moles S₂O₃²⁻ = 0.10 × 0.0240 = 2.4 × 10⁻³ mol; moles I₂ = half = 1.2 × 10⁻³ mol. Verified.

**Labelled diagram — titration set-up:**
```text
        [burette: KMnO4, read meniscus at eye level]
              |  dropwise near endpoint, swirl flask
        (conical flask: Fe2+ + dilute H2SO4, on white tile)
   endpoint: first permanent pale pink (permanganate self-indicating)
```

| Titration | Indicator | Endpoint |
|---|---|---|
| KMnO₄ vs Fe²⁺/oxalate | Self (MnO₄⁻ purple) | Colourless → pale pink |
| I₂ vs thiosulfate | Starch (near end) | Blue-black → colourless |
| Acid–alkali | Methyl orange/phenolphthalein | Sharp colour change |

Summary: Halogen reactivity falls down the group; redox titration calculations follow mole ratio from the balanced ionic equation.

Practice:
1. Predict observation: chlorine water added to potassium iodide solution.
2. 25.0 cm³ oxalate needs 15.0 cm³ 0.020 mol/dm³ KMnO₄ (ratio MnO₄⁻:C₂O₄²⁻ = 2:5). Oxalate concentration?
3. Why add starch only near the endpoint in iodine titration?
4. Distinguish chlorine bleaching from SO₂ bleaching.

Answers:
1. Brown iodine formed (Cl₂ displaces I₂); blue-black with starch.
2. Moles MnO₄⁻ = 0.020 × 0.0150 = 3.0 × 10⁻⁴; oxalate = 3.0 × 10⁻⁴ × 5/2 = 7.5 × 10⁻⁴ mol in 25.0 cm³; concentration = 7.5 × 10⁻⁴ ÷ 0.0250 = 0.030 mol/dm³.
3. Starch–iodine complex releases iodine slowly at high I₂; near endpoint gives sharp blue-black → colourless.
4. Chlorine: oxidation, permanent. SO₂: reduction, temporary (colour returns in air).'),
(6, 'Organic III: carbonyls, amines, polymers, biochemistry', '["6", "Organic III: carbonyls, amines, polymers, biochemistry", "Name/test aldehydes, ketones, amines, amides; explain polymerisation", "Food-test practical", "Models, food-test reagents"]'::jsonb, '- **Week 6 — Organic III:** Aldehydes/ketones tests, carboxylic derivatives, amines/amides, addition/condensation polymers, proteins/carbohydrates/fats tests.', 'TOPIC: Aldehydes, ketones, nitrogen compounds, polymerisation and food tests

Meaning: Functional groups decide reactions. Carbonyl compounds (C=O), amines/amides and polymers complete the organic syllabus; biochemistry links them to food and life.

Carbonyls and nitrogen compounds:
1. Aldehydes (—CHO, end of chain: methanal, ethanal) and ketones (C=O within chain: propanone). Tests distinguishing aldehyde from ketone: Tollens'' reagent (ammoniacal silver nitrate, freshly prepared, never stored — stored residues can form explosive silver compounds; dispose promptly by the approved lab procedure) — silver mirror with aldehyde only; Fehling''s/Benedict''s solution — brick-red precipitate with aldehyde on warming, ketone no reaction. Both burn; aldehydes oxidise easily to carboxylic acids, ketones resist oxidation.
2. Amines (—NH₂: methylamine, ethylamine) are weak bases (like ammonia), form salts with acids, smell fishy. Amides (—CONH₂: ethanamide; peptide link —CONH— in proteins) hydrolyse with acid/alkali on heating. Nylon is a polyamide; proteins are natural polyamides of amino acids.
3. Polymerisation: addition — alkene monomers join, no by-product (ethene → poly(ethene), propene → poly(propene), chloroethene → PVC, styrene → polystyrene). Condensation — monomers join losing small molecule, usually water (dicarboxylic acid + diol → polyester/Terylene; diamine + dicarboxylic acid → nylon; amino acids → protein; glucose → starch/cellulose).
4. Plastics: thermosoftening (poly(ethene), PVC — melt and remould, recyclable in principle) versus thermosetting (Bakelite, melamine — cross-linked, do not melt). Problems: non-biodegradable, litter, burning releases toxic gases (PVC → HCl); solutions: reduce, reuse, recycle, biodegradable polymers, proper disposal — never burn plastics in open air.
5. Food tests (biochemistry): starch — iodine blue-black; reducing sugar — Benedict''s, warm, blue → green/yellow/brick-red; protein — Biuret (NaOH + CuSO₄ dilute), violet; fat/oil — ethanol emulsion test (cloudy white) or grease spot on paper; non-reducing sugar after acid hydrolysis then Benedict''s.

**Labelled diagram — functional groups and polymerisation:**
```text
Aldehyde:  R-C(=O)-H     Ketone: R-C(=O)-R''    Amine: R-NH2    Amide: R-C(=O)-NH2
Addition:  n CH2=CH2  ->  -[CH2-CH2]n-        (poly(ethene), no by-product)
Condensation: HOOC-R-COOH + HO-R''-OH -> polyester + H2O (repeated)
```

| Test | Reagent | Positive result | Identifies |
|---|---|---|---|
| Tollens'' | Ammoniacal AgNO₃, warm | Silver mirror | Aldehyde |
| Benedict''s | Benedict''s, warm | Brick-red ppt | Reducing sugar/aldehyde |
| Iodine | Iodine solution | Blue-black | Starch |
| Biuret | NaOH + dilute CuSO₄ | Violet | Protein |
| Emulsion | Ethanol then water | Cloudy white | Fat/oil |

Worked example: poly(ethene) from 1,000 ethene monomers (C₂H₄, Mr = 28): polymer Mr ≈ 1,000 × 28 = 28,000 (addition, no atoms lost). Verified.

Summary: Test the functional group, name the polymerisation type, and match food test to nutrient with reagent and result.

Practice:
1. Distinguish ethanal from propanone by one test.
2. Addition or condensation: nylon, poly(ethene), protein, PVC?
3. Food sample: iodine blue-black, Biuret violet. Nutrients present?
4. Why should PVC not be burnt in open air?

Answers:
1. Tollens'' (silver mirror) or Fehling''s/Benedict''s (brick-red) with ethanal only; propanone no reaction.
2. Nylon condensation; poly(ethene) addition; protein condensation; PVC addition.
3. Starch and protein.
4. Releases toxic hydrogen chloride gas (and other pollutants); disposal must be controlled.'),
(7, 'Environmental, petrochemical and analytical chemistry', '["7", "Environmental, petrochemical and analytical chemistry", "Explain pollution control, cracking products, chromatography", "Chromatography practical", "Chromatography paper, dyes"]'::jsonb, '- **Week 7 — Environment/analysis:** Air/water pollution, greenhouse gases, petrochemicals, chromatography, flame tests revisited, green chemistry.', 'TOPIC: Pollution and control, crude-oil products, chromatography and green chemistry

Meaning: Chemistry serves industry and environment together. Answers must pair pollutant, source, effect and control — the same discipline as acid rain (Week 4).

Environment and industry:
1. Air pollution: CO (incomplete combustion, poisonous — binds haemoglobin), SO₂/NOₓ (acid rain), particulates/smoke, unburnt hydrocarbons, CO₂/methane (greenhouse gases — global warming, climate change). Controls: complete combustion, catalytic converters (CO/NOₓ → CO₂/N₂), low-sulfur fuels, filters/electrostatic precipitators, renewable energy, afforestation.
2. Water pollution: sewage/fertiliser runoff (eutrophication — algae bloom, oxygen depletion, fish death), oil spills (Niger Delta: coating, oxygen blockage, toxicity), industrial effluent/heavy metals, detergents, plastics. Treatment: screening, sedimentation, biological treatment, chlorination; prevention at source beats clean-up.
3. Petrochemicals: crude oil fractional distillation (SS 2 link) gives refinery gas, petrol, kerosene, diesel, lubricating oil, bitumen; cracking long alkanes → shorter alkanes + alkenes for petrol and polymer feedstock; reforming/isomerisation improve petrol quality. Petrochemical products: plastics, detergents, fertilisers, solvents, synthetic fibres, medicines. Finite resource — conservation, recycling, alternatives.
4. Chromatography separates mixtures by different solubility/adsorption: paper chromatography for dyes/amino acids, Rf = distance moved by substance ÷ distance moved by solvent front. Worked example: dye moves 4.5 cm, solvent front 6.0 cm: Rf = 4.5 ÷ 6.0 = 0.75. Verified. Same Rf under same conditions suggests same substance; compare with known standards.
5. Green chemistry principles in outline: prevent waste, atom economy (SS 2 link), safer solvents/reagents, energy efficiency, renewable feedstocks, design for degradation. Analytical chemistry: flame tests, precipitation tests, titration, chromatography — identify, then quantify.

**Labelled diagram — chromatography and eutrophication:**
```text
Paper chromatography: solvent front ---- 6.0 cm
                     dye spot      ---- 4.5 cm   Rf = 4.5/6.0 = 0.75
                     start line    ---- 0       (spots above solvent level)
Eutrophication: fertiliser -> algae bloom -> algae die -> bacteria use O2 -> fish die
```

| Pollutant | Source | Effect | Control |
|---|---|---|---|
| CO | Incomplete combustion | Poisoning | Ventilation, complete combustion, converters |
| SO₂/NOₓ | Fossil fuels | Acid rain | Low-S fuel, scrubbers, converters |
| Nitrate/phosphate | Fertiliser/sewage | Eutrophication | Controlled use, sewage treatment |
| Oil | Spills, refining | Coating, toxicity | Prevention, booms, clean-up, regulation |

Summary: Pollutant–source–effect–control in every environmental answer; Rf identifies separated substances against standards.

Practice:
1. Explain eutrophication in four steps.
2. Rf calculation: substance 3.2 cm, solvent 8.0 cm.
3. Why crack long-chain alkanes?
4. Two green-chemistry principles with examples.

Answers:
1. Nutrients enter water; algae bloom; algae die; decomposers consume oxygen; fish/aquatic life die.
2. Rf = 3.2 ÷ 8.0 = 0.40.
3. Demand for short-chain petrol/polymer feedstock exceeds supply from distillation; cracking converts surplus long chains to alkenes + short alkanes.
4. Prevent waste (high atom economy), safer solvents (water instead of organic), renewable feedstocks, energy efficiency (any two).'),
(8, 'Practical clinic: quantitative and qualitative analysis', '["8", "Practical clinic: quantitative and qualitative analysis", "Plan titrations, identify unknowns, handle errors/endpoints", "Unknown-analysis clinic", "Standard practical kit"]'::jsonb, '- **Week 8 — Practical clinic:** Titration planning, concordant titres, qualitative unknown scheme, observation/inference, error sources.', 'TOPIC: Planning titrations, identifying unknowns, errors and endpoints

Meaning: WAEC practical/alternative-to-practical papers test planning, observation and calculation together. This clinic rehearses the full routine.

Quantitative routine:
1. Plan: choose apparatus (pipette for fixed volume, burette for variable), indicator matching equivalence pH (Week 1), concentration range giving titre 15–35 cm³, repeats until concordant (within 0.10 cm³), average concordant titres only, calculation from mole ratio.
2. Technique: rinse burette with solution to be used, pipette with solution measured; fill burette below eye level, remove funnel, expel air from jet; read meniscus bottom at eye level; white tile; swirl; add dropwise near endpoint; wash flask walls with distilled water (does not change moles).
3. Errors: parallax, air bubble in jet (titre too large), overshooting endpoint, indicator excess, wet flask with analyte solution (extra moles) versus distilled water (harmless). State direction of error where asked.
4. Worked example: 25.0 cm³ NaOH needs mean titre 22.5 cm³ of 0.10 mol/dm³ HCl. Moles HCl = 0.10 × 0.0225 = 2.25 × 10⁻³ mol = moles NaOH in 25.0 cm³. Concentration NaOH = 2.25 × 10⁻³ ÷ 0.0250 = 0.090 mol/dm³. Verified.

Qualitative routine:
1. Observe appearance/solubility; flame test (Na yellow, K lilac, Ca brick-red, Cu green/blue); add dilute acid (carbonate effervesces, CO₂ turns limewater milky; sulfite gives SO₂); NaOH then ammonia tests for cations (Week 3 table); AgNO₃/BaCl₂ tests for halides/sulfate (Week 5); organic tests (Week 6). Record observation and inference in separate columns.
2. Unknown scheme: anion first or cation first consistently; confirmatory test before concluding; never conclude from one test where a second distinguishes (e.g. white precipitate with NaOH: Zn²⁺/Al³⁺/Pb²⁺ separated by excess NaOH/ammonia behaviour).
3. Safety in clinic: eye protection, dilute reagents, small quantities, labelled waste, handwashing (Flags). Alternative-to-practical: describe exactly what would be seen, with colours and precipitates named.

**Labelled diagram — burette reading and analysis columns:**
```text
Burette: read bottom of meniscus at eye level; record to 0.05 cm3
   \___/  meniscus        titre = final - initial reading
Table: | Test | Observation | Inference |   (never mix observation with inference)
```

| Error | Effect on titre/result |
|---|---|
| Air bubble expelled during titration | Titre too large |
| Overshoot endpoint | Titre too large |
| Pipette rinsed with water only | Analyte diluted, titre too small |
| Distilled water added to flask | No effect on moles/result |

Summary: Concordant titres, correct indicator, observation separate from inference, confirmatory test before conclusion.

Practice:
1. Titres: 24.80, 24.70, 25.60 cm³. Which average, and mean?
2. 25.0 cm³ HCl needs 20.0 cm³ 0.050 mol/dm³ Na₂CO₃ (ratio 2 HCl : 1 Na₂CO₃). HCl concentration?
3. White precipitate with NaOH dissolves in excess NaOH but not excess ammonia: cation?
4. Why rinse pipette with the solution it will measure?

Answers:
1. Average concordant 24.80 and 24.70: mean 24.75 cm³; reject 25.60.
2. Moles Na₂CO₃ = 0.050 × 0.0200 = 1.0 × 10⁻³; HCl moles = 2.0 × 10⁻³ in 25.0 cm³; concentration = 0.080 mol/dm³.
3. Al³⁺ (zinc dissolves in both excess NaOH and ammonia).
4. Prevents dilution of measured solution by residual water.


### Examination focus — linked calculations and tests (Weeks 1–8)
Weak-acid and buffer questions often hide the mole ratio: first write the equilibrium or neutralisation equation, then substitute concentrations in mol/dm³, converting cm³ to dm³ by dividing by 1,000. In Ksp questions, check powers from the formula before arithmetic, and compare ionic product Q with Ksp in words — precipitate, saturated, or unsaturated — because the conclusion earns its own mark. Transition-metal answers should move in order: reagent added, observation (colour and precipitate), excess reagent observation, inference. Writing "blue solution" without stating precipitate formation/dissolving loses the distinguishing point for copper, zinc and aluminium. Industrial-process answers need four linked items every time: raw materials, equation, conditions with catalyst, and use or environmental control; conditions without a reason (rate, yield, cost, safety) earn only part credit. Organic identification answers should state test, reagent, conditions (warm, acidified, excess) and result for each compound, then a conclusion naming the functional group. A common error is naming a product instead of the group tested, or omitting warming for Benedict''s/Fehling''s and Tollens'' tests. In titration calculations, state the mole ratio from the balanced equation before using volumes; permanganate ratios are not 1:1 with iron(II) or oxalate, and iodine–thiosulfate is 1:2. Concordant titres are averaged, rough/outlier titres rejected with a reason, and concentration answers carry mol/dm³. For environmental questions, pair pollutant, source, effect and control in one chain; a list of effects without controls, or controls without the pollutant they address, is incomplete. Finally, check charges in ionic equations, state symbols where asked, and whether an observation is truly observable — colour, precipitate, gas, temperature change — rather than an inference dressed as observation.'),
(9, 'Integrated revision', '["9", "Integrated revision", "Answer linked questions across all themes under time", "Topic-circuit revision", "Past-style questions"]'::jsonb, '- **Week 9 — Integrated revision:** Linked physical/inorganic/organic/practical questions, error log, timing plan.', 'TOPIC: Linked-theme revision across SS 1–SS 3 Chemistry

Meaning: Revision links physical, inorganic, organic and practical chemistry as WAEC/NECO papers do. No new topic.

Revision circuits:
1. Physical: mole/stoichiometry, kinetics/equilibrium/energetics graphs, electrolysis calculations, pH/Ksp — units and powers checked.
2. Inorganic: periodic trends, transition-metal tests, nitrogen/sulfur/halogen processes with conditions and equations.
3. Organic: functional-group map (alkane → alkene → alkanol → alkanal/alkanoic acid → ester; amine/amide/polymer), tests and naming.
4. Practical: one titration calculation, one qualitative unknown, one experimental design, one chromatography/Rf — timed, marked against Week 8 routine.
5. Error log: topic, mistake type (equation balance, mole ratio, units, observation/inference, timing), correction, retest date. Command words: define, state, explain, describe, calculate (working + unit), suggest (apply to new case), deduce (use data given).
6. Equation discipline: balance atoms and charge, state symbols where asked, ionic equations for precipitation/redox, conditions over the arrow (catalyst, temperature, pressure).

**Labelled diagram — functional-group map:**
```text
alkane --cracking--> alkene --hydration--> alkanol --oxidation--> alkanal
   ^                    |                     |                       |
   hydrogenation        addition              esterification     oxidation
                        polymers          alkanoic acid <-------------+
amine -> amide -> polyamide (nylon, protein) ;  tests at every step (Week 6)
```

| Circuit | Must produce | Time guide |
|---|---|---|
| Calculation set | 5 multi-step sums | 40 min |
| Equations/processes | 3 processes with conditions | 25 min |
| Practical | Titration + unknown scheme | 30 min |
| Objective sweep | 40 questions, error log | 30 min |

Worked example (timing): 2-hour paper, 100 marks: 1.2 min/mark; 20-mark question ≈ 24 min. Verified — confirm actual paper length/marks from the current syllabus.

Summary: Link themes, balance every equation, log and retest errors, allocate time by marks.

Practice:
1. Balance: MnO₄⁻ + Fe²⁺ + H⁺ → Mn²⁺ + Fe³⁺ + H₂O (coefficients only).
2. A 15-mark question in a 100-mark 2-hour paper: time?
3. Name reagent/test distinguishing alkanal from alkanone.
4. State symbols for precipitation of BaSO₄ ionic equation.

Answers:
1. MnO₄⁻ + 5Fe²⁺ + 8H⁺ → Mn²⁺ + 5Fe³⁺ + 4H₂O.
2. 18 minutes.
3. Tollens'' reagent (silver mirror) or Fehling''s/Benedict''s (brick-red) — alkanal only.
4. Ba²⁺(aq) + SO₄²⁻(aq) → BaSO₄(s).'),
(10, 'Mock WAEC/NECO-style examination', '["10", "Mock WAEC/NECO-style examination", "Answer objective/theory/practical-style questions timed", "Timed mock and review", "Mock paper, periodic table"]'::jsonb, '- **Week 10 — Mock:** Original objective/theory/practical-style paper, answers, marking guide, technique. No new topic.', 'TOPIC: Original mock paper, answers, marking guide and technique

Meaning: An original, timed rehearsal in WAEC/NECO style. Confirm current official paper structure, duration and permitted materials before sitting; this mock is practice, not a prediction.

**Section A — Objective (answer all; 1 mark each).**
1. pH of 0.001 mol/dm³ HCl is: A 1 B 2 C 3 D 11
2. Buffer contains: A strong acid + salt B weak acid + its salt C strong base only D indicator
3. Ksp expression for CaF₂: A [Ca²⁺][F⁻] B [Ca²⁺][F⁻]² C [Ca²⁺]²[F⁻] D [CaF₂]
4. NH₄Cl solution is: A acidic B neutral C alkaline D amphoteric
5. Deep-blue complex with excess ammonia indicates: A Fe³⁺ B Zn²⁺ C Cu²⁺ D Ca²⁺
6. Haber catalyst is: A V₂O₅ B Ni C Fe D Pt
7. Most reactive halogen listed: A I₂ B Br₂ C Cl₂ D F₂
8. KMnO₄ titration endpoint: A blue-black to colourless B first permanent pale pink C orange to green D yellow to red
9. Silver mirror test identifies: A ketone B aldehyde C alkane D ester
10. Rf value is always: A > 1 B = 1 C between 0 and 1 D negative

**Section B — Theory (answer Question 1 and any three others; 20 marks each).**
1. (a) Calculate pH of 0.010 mol/dm³ HNO₃ and 0.010 mol/dm³ KOH. (6) (b) Explain buffer action of ethanoic acid/sodium ethanoate with added acid and alkali. (8) (c) Choose indicators for HCl–NaOH and ethanoic acid–NaOH titrations, with reasons. (6)
2. (a) Saturated PbCl₂: [Pb²⁺] = 0.010, [Cl⁻] = 0.020 mol/dm³. Calculate Ksp with units. (6) (b) Explain common-ion effect. (6) (c) Predict and explain pH of Na₂CO₃ and CuSO₄ solutions. (8)
3. (a) State four transition-metal properties with examples. (8) (b) Describe observations adding ammonia dropwise then excess to CuSO₄, and NaOH to FeSO₄. (8) (c) Name two industrial catalysts and processes. (4)
4. (a) 25.0 cm³ Fe²⁺ needs 18.0 cm³ 0.020 mol/dm³ KMnO₄ (ratio 1:5). Calculate Fe²⁺ concentration. (10) (b) Explain halogen displacement with equation. (6) (c) Test distinguishing chloride from iodide. (4)
5. (a) Distinguish aldehyde from ketone, addition from condensation polymerisation, with examples. (12) (b) Food tests for starch, protein, reducing sugar: reagent and result. (8)

**Answers and marking guide.**
Section A: 1 C, 2 B, 3 B, 4 A, 5 C, 6 C, 7 D, 8 B, 9 B, 10 C. One mark each.
Section B: one mark per point; method marks for formula/substitution. Q1(a) pH 2 and pH 12. (b) A⁻ removes H⁺; HA removes OH⁻; equations. (c) either indicator for strong–strong (steep jump); phenolphthalein for weak acid–strong base. Q2(a) Ksp = 0.010 × (0.020)² = 4.0 × 10⁻⁶ mol³/dm⁹. (b) added common ion shifts equilibrium left, solubility falls. (c) Na₂CO₃ alkaline (weak acid + strong base hydrolysis), CuSO₄ acidic (strong acid + weak base). Q3(a) variable oxidation states, colour, complexes, catalysis. (b) pale-blue ppt → deep-blue solution; green ppt browning in air. (c) Fe/Haber, V₂O₅/Contact, Ni/hydrogenation (any two). Q4(a) moles MnO₄⁻ = 0.020 × 0.0180 = 3.6 × 10⁻⁴; Fe²⁺ = 1.8 × 10⁻³ mol in 25.0 cm³; concentration = 0.072 mol/dm³. (b) Cl₂ + 2KBr → 2KCl + Br₂ type example, reactivity order. (c) AgNO₃: white ppt soluble in dilute NH₃ (Cl⁻) vs yellow insoluble (I⁻). Q5(a) Tollens''/Fehling''s; addition no by-product (poly(ethene)) vs condensation loses water (nylon/polyester). (b) iodine blue-black; Biuret violet; Benedict''s warm brick-red.

**Technique:** read the whole paper; compulsory question first; minutes by marks; balance equations with state symbols/conditions; calculation working with units and mole ratio stated; observations separate from inferences; indicator/endpoint named in practical answers; leave no objective blank; final check for units, charges and attempted sub-questions.

Summary: The mock tests equilibria, transition metals, industrial chemistry, redox titration and organic tests together — SS 3 standard is linked themes under time.

Practice (post-mock): rework every lost mark from the error log within 48 hours; rebalance equations unaided; redo calculations without the guide.

Answers: see marking guide; a reworked answer counts only when it earns the guide''s points unaided.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'chemistry' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'literature-in-english', 'Literature in English', 'english', 9, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. **Check the current WAEC and NECO prescribed-text lists for the candidates'' exact examination year before printing.** The list above is the WAEC harmonised 2026–2030 list carried from SS1/SS2; NECO may use the same or a different list, and candidates sitting outside 2026–2030 may face different texts. Verify titles, author spellings and compulsory/optional status against the official syllabus documents, not websites alone.\n> 2. No prescribed text, poem or past-paper passage is reproduced here. All unseen passages in this file are original MOA writing. Study points are scaffolds in original words; verify every character, event and image in the edition the school uses. Where a scaffold and the book differ, the book wins. Do not invent quotations; any short quotation used in class must be checked in the edition in hand.\n> 3. Confirm WAEC/NECO paper structure, timing, number of questions to answer and which categories are compulsory in the candidates'' year. Mock timings here are class rehearsals, not a statement of the official paper.\n> 4. Texts treat war, racism, sexual violence, death and political oppression. Teach factually and sensitively, follow school policy, never require personal disclosure.\n> 5. Known misreading checks (carried from SS1/SS2 Hermes reviews): Bendu Lewis is not a returnee; Anansewa has no other lover and the test is mock death; \"The Telephone Call\" prize is only the experience; \"The Stone\" is quarry death and grief; \"The Breast of the Sea\" is history/Sierra Leone, not a coastal nature poem. WAEC list typos include \"J. D. Priestley\" for J. B. Priestley and Gibson/Gipson variation — check the anthology.\n> 6. Pacing: Weeks 2–8 each cover a full category. They assume SS1 reading and SS2 comparison are secure. Diagnose in Week 1; assign catch-up reading the same week. Do not close-read twelve poems in Weeks 7–8 from zero."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Unseen appreciation masterclass: prose, drama, poetry', '["1", "Unseen appreciation masterclass: prose, drama, poetry", "Analyse unseen extracts under time; objective accuracy", "Timed unseen set", "Original extracts below"]'::jsonb, '- **Week 1 — Unseen:** Three-pass method; speaker/narrator, situation, technique, effect; objective traps (negatives, "best", device naming vs effect).', 'TOPIC: Reading what you have never seen, under time, and answering exactly

Meaning: **Literary appreciation** is the disciplined explanation of how a text creates meaning and effect: who speaks, what situation is presented, which techniques are used, and what those techniques do to the reader/audience. In the final examination the unseen extract tests transfer — the same skills used on prescribed texts, applied to new material without memorised notes.

The three-pass method: (1) **Situation pass** — who, where, what is happening, what changes; (2) **Technique pass** — mark imagery, diction, structure, dialogue, rhythm, point of view; (3) **Effect pass** — for each marked technique write "this creates/shows/reveals … because …". Naming a device without its effect earns little; effect without evidence earns little. Both together earn marks.

```text
UNSEEN ANSWER ENGINE
Question wording -> underline command + focus
        |
Situation (2 lines) -> Evidence (short reference) -> Technique -> Effect -> Judgement
        |
One paragraph = one point, proved. Repeat 3-4 times. Conclude on the question.
```

Original unseen prose (MOA writing, for class use): "The market women had folded their umbrellas long before the rain decided to fall. Mama Sade counted her change twice, not because she distrusted the boy, but because counting was how she prayed. When the first drops struck the zinc roof of her stall, she smiled at the sound she had known for forty years and pulled her tomatoes under the tarpaulin, one by one, like children being called in from play."
Appreciation points: (1) personification of rain "decided" and simile of tomatoes as children create warmth and routine; (2) counting as prayer reveals character — faith expressed through work, not speech; (3) sound imagery (zinc roof) and the forty years compress a lifetime into one gesture; (4) tone is affectionate, not pitying — the narrator respects her competence.

Original unseen drama extract (MOA writing):
```
CHIDI: You locked the gate?
MRS EZE: I locked it against thieves.
CHIDI: And locked me out with them.
MRS EZE: (after a pause) Then knock like a son, not like a stranger.
```
Points: (1) short exchanges create tension; (2) Chidi''s reply turns her defence into an accusation — verbal irony; (3) the stage direction "(after a pause)" signals softening before words do; (4) final line redefines the conflict as belonging, not security.

Objective technique: (1) read the stem before options; (2) watch negatives ("NOT", "EXCEPT"); (3) device questions need the line''s actual device, not a familiar one; (4) "best" means most complete, not merely true; (5) eliminate two, then choose between two by returning to the text; (6) never leave blanks — guess after elimination.

| Skill | Weak answer | Examination answer |
|---|---|---|
| Device | "There is a simile" | "The simile of tomatoes as children shows protective, maternal care" |
| Character | "She is good" | "Counting as prayer shows disciplined faith shown through work" |
| Theme | Retells events | "Routine becomes a form of dignity against uncertainty" |
| Drama | Summarises dialogue | "The pause and final line shift conflict from security to belonging" |

Summary: Unseen marks come from situation + evidence + technique + effect, repeated in focused paragraphs, plus objective discipline: stem first, negatives watched, elimination used.

Practice:
1. In the prose extract, explain two techniques and their effects.
2. In the drama extract, how does the final line change the conflict?
3. Objective drill: "Counting was how she prayed" is best described as (a) hyperbole (b) metaphor revealing character (c) onomatopoeia (d) apostrophe.

Answers:
1. Any two proved points from the appreciation points above, each with evidence and effect.
2. It reframes locking-out as exclusion from family; knocking "like a son" restores belonging and softens blame.
3. (b).'),
(2, 'African prose final workshop: Hollist; Shaw', '["2", "African prose final workshop: Hollist; Shaw", "Write character/theme/technique/title essays", "Essay-type drills", "Prescribed texts"]'::jsonb, '- **Week 2 — African prose:** Hollist (home, migration, women, community) and Shaw (post-war justice, healing, lost daughter) as single-text essay material; title significance.', 'TOPIC: Single-text essay types on Hollist and Shaw

Meaning: Final prose questions usually take four shapes: **character** (how a person is presented/develops), **theme** (how an idea is explored), **technique** (narration, structure, symbolism, language), and **title/context** (significance of title or a given episode). The same evidence bank serves all four; the question decides the arrangement. Build, for each novel, a one-page bank: five key episodes, three character traits with proof, three themes with proof, two techniques, title meaning. Verify every item in the text.

Hollist — examination angles (verify in text): home and migration (leaving, returning, belonging — note the carried correction: Bendu Lewis is not a returnee, so do not build an answer on that error); women, agency and community expectation; tradition and change; the path image in the title — continuity, ancestry, a way kept open for those who follow. Strong answers connect personal choice to community pressure and show change over time, not a list of events.

Shaw — examination angles (verify in text): aftermath of war in Liberia as presented in the novel; justice, revenge and healing; the lost daughter and the search as structure; female resilience; whether healing is presented as possible, partial or fragile. Strong answers weigh evidence on both sides before judging — "the novel suggests healing is possible but never complete because …".

| Essay type | Opening move | Body unit | Closing move |
|---|---|---|---|
| Character | Trait + judgement | Episode -> trait -> development | Final assessment of character |
| Theme | Definition of theme in this novel | Episode -> theme deepened/complicated | Judgement on author''s view |
| Technique | Name technique + purpose | Example -> effect on reader | Overall success |
| Title | Literal + figurative meaning | Episodes testing the title | Title justified/challenged |

Technique points to be able to prove from the texts: narrative viewpoint and its limits; structure (journey/search pattern, shifts in time/place); symbolism (path; road/redemption); dialogue as character revelation; setting as pressure on character. For each, prepare one precise episode reference — examiners reward selection, not quantity.

Summary: One evidence bank per novel, four essay shapes. Hollist: home, women, community, path. Shaw: war aftermath, justice, healing, search. Judge, do not retell.

Practice:
1. "Home is both a refuge and a burden." Discuss with reference to So the Path Does Not Die. (Plan only: thesis, three points, evidence.)
2. How far does Redemption Road present healing as possible? (Plan only.)
3. Explain the significance of either title in four proved points.

Answers (marking points):
1. Thesis taking a position; points on belonging, expectation, gender/community pressure, change; each point one episode; conclusion weighing refuge vs burden.
2. Evidence for healing (search, confrontation, forgiveness/community) balanced against scars, loss, incomplete justice; qualified judgement.
3. Literal meaning, figurative meaning, two episodes that test it, final judgement.'),
(3, 'Non-African prose final workshop: Lee; Bellefeuille', '["3", "Non-African prose final workshop: Lee; Bellefeuille", "Write narration/conscience/endurance essays", "Essay-type drills", "Prescribed texts"]'::jsonb, '- **Week 3 — Non-African prose:** Lee (child narration, conscience, prejudice) and Bellefeuille (endurance, family, journey structure); narrator reliability.', 'TOPIC: Narration, conscience and endurance as examination material

Meaning: Lee''s novel is examined through its **child narrator**: Scout''s limited understanding, corrected by adult retrospect, creates irony — the reader often understands more than the narrator. Bellefeuille''s novel is examined through **endurance**: a life-journey structure in which hardship, family duty and perseverance accumulate. Both reward answers about *how* the story is told, not only what happens. Verify all episodes in the texts.

Lee — angles: conscience (Atticus as moral centre, tested by community pressure); prejudice and the courtroom as its exposure; childhood innocence meeting adult injustice (the mockingbird symbol — innocence harmed); courage redefined (moral rather than physical); Boo Radley and judging by rumour vs knowledge. Technique: first-person child narration, humour softening grave material, symbolism, foreshadowing. Sensitive handling: racism and the trial''s subject matter are taught factually; no learner is asked for personal experience.

Bellefeuille — angles: endurance through poverty, loss and labour (verify sequence in text); family responsibility and sacrifice; faith/duty as sustaining forces where presented; the journey/path structure and the title''s "journey he endured"; dignity of ordinary life. Technique: episodic accumulation, plain narration, recurring hardship-and-response pattern. Strong answers avoid praising endurance in general terms; they show its cost.

| Focus | Lee | Bellefeuille |
|---|---|---|
| Narrator | Child Scout, adult retrospect, irony | Journey narration, accumulation |
| Central pressure | Prejudice, community judgement | Hardship, duty, survival |
| Symbol | Mockingbird = innocence | Path/journey = endured life |
| Judgement to reach | Conscience vs community | Endurance: triumph, cost, or both |

Narrator-reliability method: (1) What does the narrator know/not know? (2) Where does the reader know more? (3) What does the gap make us feel/judge? (4) How does narration change by the end? Apply to any narration question in either novel.

Summary: Lee = child narration, conscience, prejudice, innocence symbol. Bellefeuille = endurance, duty, journey structure, cost. Prove narration effects; do not summarise plots.

Practice:
1. How does Scout''s narration shape the reader''s judgement of Maycomb? (Plan: thesis + three proved points.)
2. "Endurance in Path of Lucas is shown as costly, not glorious." Discuss. (Plan.)
3. Explain the mockingbird symbol with two episodes.

Answers (marking points):
1. Innocent observation exposes adult prejudice; humour/irony; retrospect adds judgement; reader sides with conscience.
2. Hardships with costs (health, family, dreams deferred — verify), sustaining duty/faith, qualified conclusion.
3. Innocence that does no harm; episodes of harm to the innocent (verify in text); Atticus''s moral rule; judgement.'),
(4, 'Shakespeare final workshop: Antony and Cleopatra', '["4", "Shakespeare final workshop: Antony and Cleopatra", "Answer context, character, language, tragedy questions", "Scene/context drills", "Prescribed text"]'::jsonb, '- **Week 4 — Shakespeare:** Context-question method; Antony/Cleopatra/Octavius; imagery of empire and love; tragic structure; staging.', 'TOPIC: Context questions, character, language and tragedy

Meaning: Shakespeare questions reward three things together: knowledge of the scene in context, analysis of language/imagery, and judgement about character and tragedy. The play''s central tension is **Rome vs Egypt** — duty, discipline and empire against love, pleasure and display — embodied in Antony torn between Octavius Caesar''s Rome and Cleopatra''s Egypt. Verify every scene reference in the school edition; gloss difficult language from that edition, never invent quotations.

Context-question method: (1) place the extract — who speaks, to whom, what has just happened; (2) explain the language — image, contrast, tone; (3) connect forward/backward — what it reveals or foreshadows; (4) judge — how it shapes our view of character or theme. Answers that only translate the extract score in the middle band; context plus effect scores high.

Character banks (verify in text): **Antony** — great soldier/general, divided loyalty, decline through indulgence and indecision, grandeur even in defeat; **Cleopatra** — intelligence, theatricality, political skill, love and self-preservation intertwined, dignity in death; **Octavius** — cold efficiency, patience, empire as system rather than passion; **Enobarbus** — clear-eyed loyalty, desertion and remorse as a measure of Antony''s fall; **Charmian/Iras** — loyalty in the final scene.

Language and imagery to prove: empire/world imagery (characters speak as if the world is theirs to divide); sea/land contrasts; feasting, gold and display for Egypt vs plain discipline for Rome; hyperbole in love-speech; swift scene changes between Rome and Egypt enacting the divided world. Staging: short scenes, messengers, offstage battle reports, the monument scene — discuss effect on pace and sympathy.

```text
ROME                          EGYPT
duty - discipline - empire    love - display - pleasure
Octavius (system)             Cleopatra (theatre)
        \                    /
         ANTONY (divided)
   tragedy = greatness destroyed by the division
```

Tragedy judgement: Antony''s fall is not simple weakness; Shakespeare keeps his stature visible so the loss is felt. Cleopatra''s death is staged as triumph as well as defeat — she chooses the manner of it. Strong essays hold both truths.

Summary: Rome/Egypt tension, Antony divided, Cleopatra theatrical and dignified, Octavius systematic. Context method: place, explain language, connect, judge.

Practice:
1. How is Antony presented as a divided man? (Plan: three proved points.)
2. Discuss Cleopatra''s presentation in the final act. (Plan.)
3. Explain how imagery of empire shapes the play''s themes. (Plan.)

Answers (marking points):
1. Soldier vs lover; Rome/Egypt scenes; indecision in war and marriage politics (verify); grandeur retained; judgement.
2. Preparation, costume/display, control of the scene, loyalty of attendants, death as chosen dignity; audience sympathy.
3. World-dividing language, hyperbole, contrast with private love; empire makes private choices public and fatal.'),
(5, 'African drama final workshop: Ademilua-Afolayan; Sutherland', '["5", "African drama final workshop: Ademilua-Afolayan; Sutherland", "Answer satire/folklore/stagecraft questions", "Staged reading; essays", "Prescribed texts"]'::jsonb, '- **Week 5 — African drama:** Elephant satire of power/greed; Anansewa folklore, trickster, mock-death test; audience participation and stage devices.', 'TOPIC: Satire, folklore and stagecraft as examination material

Meaning: Drama answers must talk about the **stage**, not only the story: dialogue, dramatic irony, audience address, music/dance where present, props and symbols, entrances/exits, and what the audience sees that characters do not. Both African plays use familiar forms — satire/fable and folklore/trickster tale — to judge power, greed, marriage and social expectation. Verify all episodes and devices in the texts.

Ademilua-Afolayan — angles: the elephant image and power/greed in the community (verify how the image operates in the text); satire of leadership and self-interest; ordinary people vs the powerful; humour as a weapon that makes criticism safe and sharp; ending as judgement. Technique: allegorical/satirical presentation, choric or communal voices where present, proverb and idiom, direct audience engagement.

Sutherland — angles: Ananse the trickster father and the marriage game; Anansewa herself — obedience, feeling and agency (carried correction: she has no other lover; the test is mock death, so answers must be built on the pretended death and what it reveals about the suitors); suitors judged by their response; folklore structure, storytelling, music and audience participation (mboguo/interludes where the edition presents them — verify terms). Comedy with a serious core: marriage as transaction vs love.

| Focus | Once Upon an Elephant | The Marriage of Anansewa |
|---|---|---|
| Form | Satire/fable of power | Folklore trickster comedy |
| Target | Greed, leadership, self-interest | Marriage as bargain, suitors'' motives |
| Key device | Elephant image, communal judgement | Mock-death test, storytelling, music |
| Audience role | Judge of the powerful | Participant in the tale |

Stagecraft paragraph formula: device named -> moment in play -> audience effect -> theme revealed. Use it in every drama paragraph; plot-only paragraphs are capped low.

Summary: Elephant = satire of power/greed. Anansewa = trickster folklore, mock-death test of suitors. Always write about stage effect, not story alone.

Practice:
1. How does satire work in Once Upon an Elephant? (Plan.)
2. What does the mock-death test reveal in The Marriage of Anansewa? (Plan.)
3. Compare the audience''s role in the two plays. (Plan.)

Answers (marking points):
1. Exaggeration/image, humour, target exposed, communal judgement, ending verdict.
2. Each suitor''s true motive, Ananse''s cleverness, Anansewa''s position, comedy turning serious, final choice justified.
3. Judging vs participating; direct address/music/storytelling (verify); effect on theme in each.'),
(6, 'Non-African drama final workshop: Priestley; Bolt', '["6", "Non-African drama final workshop: Priestley; Bolt", "Answer responsibility/conscience/structure questions", "Scene study; essays", "Prescribed texts"]'::jsonb, '- **Week 6 — Non-African drama:** Inspector as catalyst, Birling family, dramatic irony, time; More''s conscience, law, silence, Common Man device.', 'TOPIC: Responsibility, conscience and dramatic structure

Meaning: Both plays put a moral question on stage and force characters — and the audience — to answer it. Priestley uses a visitor who may not be what he seems; Bolt uses history and a narrator-figure. Examination success comes from structure analysis: how the playwright arranges revelations, time and sympathy. Verify all details in the texts.

Priestley — angles: the Inspector as catalyst (each Birling and Gerald exposed in turn — verify order and each link to Eva Smith/Daisy Renton in the text); responsibility — individual acts, collective guilt; generations (older Birlings vs Sheila/Eric); dramatic irony (audience and Inspector know more); the ending''s twist and the final phone call — time, warning, whether lessons are learned; setting (one room, one evening) as pressure chamber; lighting/stage directions where the edition gives them.

Bolt — angles: Thomas More''s conscience against king, law and family pressure; silence as action; law as protection ("the law" speeches — verify wording in edition, do not quote from memory); the Common Man as narrator, commentator and survivor; historical distance used to judge the present; family scenes (Alice, Margaret, Roper) showing cost; martyrdom presented without simple hero-worship.

| Focus | An Inspector Calls | A Man for All Seasons |
|---|---|---|
| Moral engine | Inspector''s questions | More''s conscience/silence |
| Structure | Chain of revelations, twist ending | Episodic history, Common Man links |
| Audience position | Jury over the family | Witness to conscience under pressure |
| Theme judgement | Responsibility is shared | Integrity has a price |

Structure paragraph formula: structural choice -> moment -> suspense/sympathy effect -> theme. E.g. Priestley''s order of questioning builds collective guilt; Bolt''s Common Man breaks illusion and makes the audience judge its own compromises.

Summary: Priestley = responsibility, chain revelations, irony, twist. Bolt = conscience, law, silence, Common Man. Analyse structure and audience effect in every paragraph.

Practice:
1. How does Priestley present responsibility in An Inspector Calls? (Plan.)
2. Discuss More''s silence as a dramatic device. (Plan.)
3. Compare how the two playwrights involve the audience. (Plan.)

Answers (marking points):
1. Each character''s link, Inspector''s message, generational contrast, ending warning, judgement.
2. Refusal to swear/speak (verify), legal logic, pressure scenes, family cost, final outcome.
3. Inspector as interrogator/jury-making; Common Man as commentator; direct address and irony in both.'),
(7, 'African poetry final workshop (six poems)', '["7", "African poetry final workshop (six poems)", "Answer prescribed-poem questions with close evidence", "Annotation; timed essays", "Anthology"]'::jsonb, '- **Week 7 — African poetry:** Voice and image in Okara, Kamara, Soyinka, Osundare, Afriyie-Vidza, Cheney-Coker; prescribed-poem essay shape.', 'TOPIC: Voice, image and theme under examination conditions

Meaning: Prescribed-poem questions ask how a poem works: speaker/voice, imagery, diction, structure, tone, theme — proved from the poem in the anthology. The six African poems: Okara "Once Upon a Time", Kamara "New Tongue", Soyinka "Night", Osundare "Not My Business", Afriyie-Vidza "Hearty Garlands", Cheney-Coker "The Breast of the Sea". No poem is reproduced here; teach with the anthology open and verify every image. The notes below are angle banks, not substitutes for the poems.

Angle banks (verify in anthology): **Okara** — lost innocence, performed smiles/laughter, father addressing son, desire to relearn sincerity; contrast past/present. **Kamara** — language, identity and the "new tongue"; what a language carries and costs. **Soyinka "Night"** — night imagery, fear/vulnerability and the speaker''s plea; darkness as more than setting. **Osundare** — bystander apathy, repetition/refrain effect, political warning: silence until it reaches you. **Afriyie-Vidza** — praise/garlands, honour and its terms; who deserves celebration. **Cheney-Coker** — carried correction: history and Sierra Leone, the sea as witness to suffering/history, not a simple coastal nature poem.

Poetry essay shape: (1) opening judgement on theme + tone; (2) three proved points — image/diction/structure each with effect; (3) shift/ending — how the poem turns or closes; (4) conclusion judging success. For comparison questions, alternate poems point by point; never write one poem fully then the other.

```text
POEM -> speaker? situation? images? structure/refrain? tone shift? ending?
Each answer paragraph: point -> short evidence (from anthology) -> effect -> theme
```

Common losses: paraphrasing the poem line by line; naming devices without effect; ignoring the ending; inventing lines. Common gains: noticing refrain/repetition, pronoun shifts (I/we/you), tense shifts, final-line turn.

Summary: Six voices, one method: speaker, image, structure, tone, ending — proved from the anthology, judged in conclusion. Osundare = apathy warning; Cheney-Coker = history/sea witness; Okara = lost sincerity.

Practice:
1. How does Osundare present the danger of apathy? (Plan.)
2. Compare the speakers'' attitudes to the past in Okara and Cheney-Coker. (Plan.)
3. Analyse the effect of repetition/refrain in any one of the six poems. (Plan.)

Answers (marking points):
1. Refrain, escalating examples (verify), second-person turn, warning conclusion.
2. Okara: personal/cultural loss, desire to relearn; Cheney-Coker: collective history, sea as witness; tone contrast; judgement.
3. Where repetition occurs, what changes each time, emotional/political build, ending effect.'),
(8, 'Non-African poetry final workshop (six) + unseen poetry', '["8", "Non-African poetry final workshop (six) + unseen poetry", "Answer prescribed and unseen poetry questions", "Annotation; timed unseen", "Anthology; original poem"]'::jsonb, '- **Week 8 — Non-African poetry:** Byron, Chaucer, Heaney, Angelou, Adcock, Gibson; form (sonnet-like praise, tale, refrain, monologue); unseen poetry transfer.', 'TOPIC: Form, voice and transfer to unseen poems

Meaning: The six non-African poems: Byron "She Walks in Beauty", Chaucer "The Nun''s Priest''s Tale" (shortened), Heaney "Digging", Angelou "Still I Rise", Adcock "The Telephone Call", Gibson "The Stone" (spelling varies — check anthology). No poem reproduced; anthology open, every image verified. This week adds form awareness and unseen-poetry transfer.

Angle banks (verify in anthology): **Byron** — praise of beauty as balance of light/dark, regular form mirroring harmony, idealisation questioned. **Chaucer (shortened tale)** — beast fable, pride and flattery, mock-heroic humour, moral of the tale; archaic language glossed from edition. **Heaney** — digging as inheritance: father/grandfather''s spade, speaker''s pen; work, memory, identity. **Angelou** — refrain and rising, defiance against oppression, body/history imagery, triumphant tone. **Adcock** — carried correction: the prize is only the experience; telephone voice, suspense, anticlimax, satire of hope/competition culture. **Gibson** — carried correction: quarry death and grief; the stone, labour, loss, restrained emotion.

Form points to prove: rhyme/metre regularity vs disruption; refrain (Angelou, Osundare link); narrative tale structure (Chaucer); monologue/dramatic voice (Adcock); short lines/stanzas and pause. Always tie form to meaning: "the regular beat enacts control", "the refrain enacts refusal to stay down".

Original unseen poem (MOA writing, for class use):
```
The generator coughs, then finds its song,
and every window in the street turns gold.
My mother lifts her head from the dark kitchen —
"Light has come," she says, as if it were a guest
who must be greeted properly, and fed.
```
Appreciation: personification (generator coughs/sings; light as guest), domestic ritual turning inconvenience into dignity, mother''s voice as centre, gold windows widening private relief to the street. Timed drill: three proved points in twelve minutes.

Summary: Byron balance, Chaucer fable/pride, Heaney inheritance/pen, Angelou refrain/defiance, Adcock anticlimax/experience-prize, Gibson quarry grief. Form must be tied to meaning; unseen transfer uses the Week 1 engine.

Practice:
1. How does Angelou''s refrain create defiance? (Plan.)
2. Compare work and inheritance in Heaney and Gibson. (Plan.)
3. Timed unseen: three proved points on the MOA poem above.

Answers (marking points):
1. Repetition with escalation, address to oppressor, body/history images, final triumph.
2. Digging/pen vs quarry/stone; fathers/labour; pride vs grief; tone contrast.
3. Any three: personification, guest metaphor/dignity, mother''s voice, gold windows/community, tone.'),
(9, 'Integrated revision: all categories', '["9", "Integrated revision: all categories", "Plan any question type; objective mastery", "Question-bank sprint", "All texts"]'::jsonb, '- **Week 9 — Integrated revision:** Thematic map across genres (power, conscience, identity, home, justice); question decoding; objective sprint.', 'TOPIC: Thematic map, question decoding and objective mastery

Meaning: Final revision is integration: the same themes recur across genres, and any question type can appear on any category. Learners must decode wording fast, choose their strongest material, and plan before writing. No new texts this week.

Thematic map (build on board, verify episodes from texts):
| Theme | Prose | Drama | Poetry |
|---|---|---|---|
| Power | Community/authority pressures | Elephant satire; Octavius; Birlings | Osundare apathy; Angelou defiance |
| Conscience | Atticus; Shaw''s justice/healing | More; Inspector''s charge | Okara sincerity |
| Identity/home | Hollist home; Lucas endurance | Anansewa marriage bargain | Kamara tongue; Heaney digging |
| Innocence harmed | Mockingbird symbol | Eva Smith (verify links) | Gibson grief; Soyinka night fear |
| Love/duty | Family duty in Lucas | Antony/Cleopatra; More''s family | Byron praise; Afriyie-Vidza garlands |

Question decoding: underline command (discuss / how far / compare / analyse), focus (character/theme/technique/title), and limits (one text or two, named episode or whole work). "How far" demands balance and a qualified judgement. "Compare" demands point-by-point alternation. "Analyse" demands technique + effect. Write the plan in the margin: thesis, three points, evidence tags, conclusion judgement — four minutes that save the essay.

Objective sprint method: mixed-category sets under time; mark immediately; log error types (device naming, character confusion, negative stems, invented detail). Re-drill the top error type next lesson. Character-confusion guard: keep a cast list per text with one-line roles, checked against the texts.

Essay timing discipline (class rehearsal): plan 4 minutes, write in focused paragraphs, reserve final minutes to check that every paragraph answers the question and the conclusion judges. If a question is misread, the whole essay fails — decoding is not optional.

Objective drill bank (original, mixed categories — answer from the texts, then verify): (1) Which device is at work when a refrain returns with greater force each time? (2) A narrator who knows less than the reader creates what effect? (3) In drama, information the audience holds but a character lacks is called what? (4) Which question command requires a balanced, qualified judgement? (5) A symbol differs from a mere object in a story because it does what? Answers: (1) repetition/refrain building intensity; (2) dramatic/ situational irony and reader judgement; (3) dramatic irony; (4) "how far"; (5) it carries meaning beyond itself, gathering theme each time it appears. Learners who miss two or more repeat the Week 1 engine drill before the mock, because objective losses are usually method losses, not knowledge losses. Record each learner''s top error type and set one targeted drill per type in the final lesson of the week.

Summary: Themes cross genres; decoding decides marks; plan before writing; objective errors are logged and re-drilled. This week produces readiness, not new notes.

Practice:
1. Decode and plan: "How far is conscience shown to be costly?" (Choose one prose and one drama text.)
2. Objective sprint: 20 mixed questions, timed, error log completed.
3. Cast-list check: one-line roles for Antony and Cleopatra and An Inspector Calls from memory, then verified.

Answers (marking points):
1. Balanced thesis; cost evidence vs reward evidence in both texts; qualified judgement; point-by-point plan.
2. Score plus named top error type and correction rule.
3. Verified against texts; corrections made in a different colour.'),
(10, 'Mock examination', '["10", "Mock examination", "Write a full timed mock; self-mark against scheme", "Timed mock; marking", "Practice paper below"]'::jsonb, '- **Week 10 — Mock:** Timed original mock, marking scheme, technique debrief. No new topic.', 'TOPIC: Full timed rehearsal, marking scheme and technique debrief

Meaning: No new topic. Learners write under examination conditions, then mark against the scheme so the standard becomes visible. This is an original class mock in WAEC/NECO style — confirm the official paper structure, timing and compulsory categories for the candidates'' year separately (Flag 3).

Mock paper (class rehearsal, 2 hours, 100 marks). Answer FOUR questions: Q1 (unseen, compulsory) and any three others, at least one from drama and one from poetry.
**Q1 Unseen (25).** Using the Week 1 prose extract and Week 8 poem (teacher reprints both): (a) Explain two techniques in the prose extract and their effects (10). (b) Analyse how the poem presents dignity (10). (c) Compare the tone of the two pieces (5).
**Q2 African prose (25).** "Healing is presented as possible but incomplete." Discuss with reference to Redemption Road OR So the Path Does Not Die.
**Q3 Non-African prose (25).** How does narration shape the reader''s judgement in To Kill a Mockingbird OR Path of Lucas?
**Q4 Shakespeare (25).** Discuss the presentation of Antony as a divided man in Antony and Cleopatra.
**Q5 Drama (25).** How does the playwright involve the audience in The Marriage of Anansewa OR An Inspector Calls OR A Man for All Seasons OR Once Upon an Elephant?
**Q6 Poetry (25).** Analyse how any ONE prescribed African poem and ONE prescribed non-African poem present resistance or endurance. (Name both poems.)

Marking scheme (per 25): Content/evidence 10 (accurate, selected, verified detail; invented detail penalised), Analysis 10 (technique + effect, question focus maintained), Organisation/judgement 5 (thesis, paragraph focus, qualified conclusion). Q1: (a) two proved technique-effect points; (b) three proved points on dignity (guest metaphor, mother''s voice, ritual); (c) tone contrast named and proved (affectionate warmth vs quiet celebration, or justified alternative). Bands: 20–25 excellent (judgement + precise evidence), 15–19 good, 10–14 fair (retelling creeping in), below 10 weak (plot only / misread question).

Mock answers — expected lines: Q2 balance healing evidence against scars/incompleteness, qualified judgement. Q3 narrator knowledge gaps, irony/accumulation, reader judgement. Q4 Rome/Egypt division, soldier/lover, grandeur in fall. Q5 device -> moment -> audience effect -> theme, at least three moments. Q6 point-by-point comparison of the two named poems, refrain/image/structure proved from anthology.

Examination technique debrief: (1) decode every question before choosing; choose by evidence strength, not title familiarity; (2) plan four minutes per essay; (3) paragraph = point + evidence + effect; (4) "how far/compare" must balance; (5) never invent quotations or episodes; (6) objective: stem first, watch negatives, eliminate, never blank; (7) reserve checking time; (8) handwriting and paragraphing are part of communication — make the marker''s job easy.

End of SS3 Second Term Literature in English source. Teacher verification flags are at the head of this file; check the current WAEC/NECO prescribed lists, paper structure and anthology spellings for the candidates'' year before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'literature-in-english' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'government', 'Government', 'social', 10, true, '["Week", "Topic", "Key content", "WAEC/NECO foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal, the school''s approved state scheme and the current WAEC/NECO Government syllabus for the candidates'' year before printing. If the approved scheme places any week elsewhere, move whole weeks.\n2. **Dates and institutions must be verified.** Constitutional dates, organisation membership/founding years and Nigerian institutional details below are standard textbook outline; confirm against the approved textbook before printing. No current office-holder, party position or election result is asserted.\n3. **Sensitive history is taught factually and non-partisanly.** Colonialism, the civil war, military rule and ethnic/regional politics are taught as history with causes and consequences, never as campaign material and never by blaming any present-day group. Follow school policy on political discussion.\n4. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 9 is integrated revision; Week 10 introduces no new topic — timed mock, answers, marking and technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Pre-colonial political systems', '["1", "Pre-colonial political systems", "Hausa/Fulani emirate system, Yoruba (Oyo) monarchy, Igbo acephalous system; features, checks, comparison", "Pre-colonial systems questions"]'::jsonb, '- **Week 1 — Pre-colonial:** Centralised (emirate, Oyo) vs decentralised (Igbo) systems; rulers, councils, checks, age grades/titles; comparison table.', 'TOPIC: Hausa/Fulani emirate, Yoruba (Oyo) monarchy and Igbo acephalous systems

Meaning: **Pre-colonial political systems** are the indigenous systems of government in the territory now called Nigeria before British colonisation. WAEC examines three types: the **centralised** Hausa/Fulani emirate system and Yoruba monarchy (Oyo as the classic example), and the **decentralised/acephalous** Igbo system, which had no single central ruler. "Acephalous" means without a head — authority was dispersed, not absent.

Hausa/Fulani emirate system: (1) the **Emir** as political and religious head of the emirate; (2) a council of officials — e.g. Waziri (chief adviser/prime minister in outline), Galadima, Magajiya and other titled officers (verify titles in textbook); (3) Islamic law (Sharia) administered by Alkali judges; (4) taxation and tribute supporting the state; (5) a standing army/cavalry; (6) districts/villages under subordinate heads answerable to the Emir. Strength: clear hierarchy and unity of religion and state. Weakness in examination terms: power concentrated, succession disputes, heavy taxation grievances.

Yoruba (Oyo) system: (1) the **Alaafin** as king, sacred and political head; (2) the **Oyo Mesi** — council of chiefs headed by the Bashorun — which could check and even reject a tyrannical king (the famous "empty calabash" signal in textbook outline); (3) the **Ogboni** society as a further check and judicial/religious body; (4) provincial rulers (Oba/Baale in outline) and military commanders (Aare Ona Kakanfo); (5) tribute from subject towns. Key examination point: monarchy **with institutional checks** — the king reigned but did not rule unchecked.

Igbo acephalous system: (1) no central king; authority in the **village assembly** of adult males (and women''s organisations with their own spheres in outline); (2) **council of elders** and titled men (e.g. Ozo title holders); (3) **age grades** performing communal duties — sanitation, security, public works; (4) **umunna** (kindred) as basic political unit; (5) oracles and priestly influence in some communities; (6) decisions by consensus/discussion. Strength: participation and accountability. Weakness: slow decisions, difficulty uniting for large-scale defence or projects.

| Feature | Emirate | Oyo (Yoruba) | Igbo acephalous |
|---|---|---|---|
| Head | Emir | Alaafin | None (dispersed) |
| Council/check | Officials, Alkali courts | Oyo Mesi, Ogboni | Elders, assembly, age grades |
| Law | Sharia in outline | Customary, checks on king | Customary, consensus |
| Type | Centralised | Centralised with checks | Decentralised |

```text
CENTRALISED                          DECENTRALISED
Emir / Alaafin                       Village assembly
   |  council & officials               |  elders & titled men
   v                                    v
Districts / provinces                Age grades & umunna
   |                                    |
Tax, courts, army                    Consensus, communal duties
```
Examination trap: do not call the Igbo system "no government". It had government without a king — dispersed, participatory and consensus-based. Likewise do not call Oyo an absolute monarchy: the whole point of the Oyo Mesi and Ogboni in the syllabus is institutional checking of the Alaafin. And do not confuse the emirate''s unity of religion and state with theocracy in the abstract; in examination answers, name the concrete institutions — Emir, officials, Alkali courts, taxation, army — and then evaluate. Comparison questions earn full marks only when the same feature (head, council, law, taxation, succession) is treated for each system in the same order, so the marker can see the contrast without hunting for it.

Summary: Two centralised monarchies differed in checks — emirate hierarchy under Emir and Sharia; Oyo kingship restrained by Oyo Mesi and Ogboni — while the Igbo system dispersed authority through assembly, elders, titles and age grades.

Practice:
1. State four features of the Hausa/Fulani emirate system.
2. How was the Alaafin''s power checked in old Oyo? Give three ways.
3. State three merits and two demerits of the Igbo acephalous system.

Answers:
1. Emir as head; titled officials/council; Sharia/Alkali courts; taxation/tribute; army; district heads (any four).
2. Oyo Mesi council; Ogboni society; rejection signal/removal custom in outline; provincial/military structure limiting direct rule (any three).
3. Merits: participation, accountability, consensus, no tyranny. Demerits: slow decisions, weak large-scale unity/defence (any three/two).'),
(2, 'Colonial administration', '["2", "Colonial administration", "Indirect rule (British), direct rule/assimilation/association (French) in outline, warrant chiefs, effects", "Colonial administration questions"]'::jsonb, '- **Week 2 — Colonial:** Why indirect rule in the North, its distortion in the East (warrant chiefs, Aba Women''s protest 1929 in outline); French assimilation/association contrast.', 'TOPIC: Indirect rule, direct rule, assimilation and association

Meaning: **Colonial administration** is how European powers governed African territories. Britain mainly used **indirect rule** — governing through indigenous rulers and institutions under British supervision, associated with Lord Lugard in Northern Nigeria. France used **assimilation** (making Africans French citizens culturally/politically, applied narrowly, e.g. the Four Communes of Senegal in outline) and later **association** (ruling through chiefs while keeping French supremacy). Verify details in the approved textbook.

Why indirect rule suited the North: (1) existing centralised emirate system with recognised rulers, courts and taxation; (2) shortage of British personnel and funds; (3) desire to avoid disturbing religion/custom and provoking resistance; (4) Lugard''s administrative convenience. Features: Resident/District Officers supervising, Native Authorities, Native Courts, native treasury/taxation.

Where it distorted: in the Igbo East there were no central kings, so the British created **warrant chiefs** — appointed men given warrants, often without traditional legitimacy — leading to abuse, corruption and resentment, one background to the **Aba Women''s protest of 1929** (taxation fears and warrant-chief abuses in outline; teach factually). In the Yoruba West, existing Obas were used but their checks (councils) were weakened, making chiefs more powerful than tradition allowed.

Effects of colonial administration (examination list): (1) artificial boundaries and amalgamation (1914, Northern and Southern protectorates — verify); (2) new administrative structures, courts, police, taxation; (3) cash-crop economy and infrastructure for extraction/export; (4) Western education and new elites; (5) weakening/distortion of indigenous institutions; (6) seeds of nationalism — educated elites, press, grievances. Merits claimed by colonisers (order, infrastructure, education) must be balanced against exploitation, forced labour in places, and loss of sovereignty.

| System | Power | Method | Example in outline |
|---|---|---|---|
| Indirect rule | Britain | Through indigenous rulers, supervised | Northern Nigeria emirates |
| Assimilation | France | Africans to become French in culture/citizenship | Four Communes, Senegal |
| Association | France | Through chiefs, French supremacy kept | Most French West Africa |

Summary: Indirect rule worked administratively where centralised rulers existed and distorted authority where they did not (warrant chiefs). French assimilation was narrow; association was indirect rule with French supremacy. Effects were structural and long-lasting.

Practice:
1. Define indirect rule and state three reasons Britain adopted it in Northern Nigeria.
2. State three problems created by warrant chiefs.
3. Distinguish assimilation from association in three paired points.

Answers:
1. Governing through indigenous rulers under British supervision. Reasons: existing emirate system, few personnel/funds, avoid resistance, convenience (any three).
2. No traditional legitimacy, abuse/corruption, resentment/protest, distorted custom (any three).
3. Citizenship/culture vs chiefs/supremacy; equality in theory vs hierarchy; narrow application vs general policy (paired).'),
(3, 'Nationalism and decolonisation', '["3", "Nationalism and decolonisation", "Causes, movements, parties and leaders in Nigeria/West Africa in outline, conferences", "Nationalism questions"]'::jsonb, '- **Week 3 — Nationalism:** Internal/external causes, press, parties (NNDP, NCNC, AG, NPC in outline), leaders, constitutional conferences, regionalism.', 'TOPIC: Causes, movements, parties and leaders in Nigeria and West Africa in outline

Meaning: **Nationalism** is the organised desire of a people to govern themselves and end foreign rule. **Decolonisation** is the process by which colonies gained independence. WAEC answers need causes, methods, parties/leaders, and problems (especially regionalism and ethnicity in party formation).

Causes: (1) colonial exploitation and taxation; (2) racial discrimination and exclusion from senior posts; (3) Western education creating elites who read ideas of self-determination; (4) the press and educated associations; (5) ex-servicemen after the World Wars expecting reward; (6) external influences — UN charter principles, independence of India/Pakistan (1947) and Ghana (1957) in outline, Pan-African congresses; (7) economic grievances — produce prices, marketing boards in outline.

Nigerian movement in outline (verify dates/names in textbook): early nationalists and press (Herbert Macaulay and the NNDP, 1923 — first political party in outline); Azikiwe''s journalism and the NCNC (1944, as National Council of Nigeria and the Cameroons); Action Group (AG, 1951) associated with Awolowo in the West; Northern People''s Congress (NPC, 1951) associated with Ahmadu Bello in the North. Methods: newspapers, petitions, delegations to London, constitutional conferences, elections, strikes (e.g. 1945 general strike in outline), boycotts. Problems: parties became largely regional/ethnic in base, delaying unity and shaping post-independence politics; disagreements over timing and structure (unitary vs federal, regional autonomy).

West African parallels in outline: Ghana under Nkrumah (CPP, independence 1957) encouraged others; French West Africa''s path differed (association, 1958 referendum, most independences 1960 in outline). Keep parallels brief unless the approved syllabus requires depth.

```text
CAUSES -> ORGANISATION -> METHODS -> CONFERENCES/ELECTIONS -> INDEPENDENCE
grievance  parties/press   petition, press,   constitutional      1960 Nigeria
education  unions          strikes, votes     negotiations        (verify outline)
```

Leaders and contributions in outline (verify in textbook): Herbert Macaulay — early nationalism, press and the NNDP, electioneering in Lagos; Nnamdi Azikiwe — journalism, NCNC, pan-Nigerian rhetoric and the demand for self-government; Obafemi Awolowo — AG, regional development programmes in the West (free education in outline), federalist thought; Ahmadu Bello — NPC, Northern unity and gradualism, regional development; Tafawa Balewa — NPC federal leadership, first Prime Minister at independence in outline; Aminu Kano — NEPU and talakawa (commoner) politics in the North in outline; Anthony Enahoro — moved the self-government motion in 1953 in outline, a favourite examination detail. Women in nationalism must not be omitted: Funmilayo Ransome-Kuti and women''s organisations campaigned on taxation, representation and education in outline. A balanced answer names leaders across regions and notes that nationalism was a movement of parties, press, unions, students and women''s groups — not of great men alone.

Summary: Nationalism grew from grievance plus education plus external example; it organised through press and parties, used constitutional and protest methods, and was weakened by regional party bases.

Practice:
1. State five causes of nationalism in Nigeria.
2. Name three nationalist parties and one leader associated with each.
3. State three methods used by nationalists and two problems they faced.

Answers:
1. Exploitation/taxation, discrimination, education/elites, press, ex-servicemen, external examples, economic grievances (any five).
2. NNDP—Macaulay; NCNC—Azikiwe; AG—Awolowo; NPC—Ahmadu Bello (any three, verify).
3. Press, petitions/delegations, conferences, elections, strikes/boycotts. Problems: regional/ethnic bases, repression, disagreement on structure/timing (any three/two).'),
(4, 'Constitutional development I', '["4", "Constitutional development I", "Clifford 1922, Richards 1946, Macpherson 1951, Lyttleton 1954, independence 1960, republic 1963", "Constitutional development"]'::jsonb, '- **Week 4 — Constitutions I:** Each constitution: provisions, merits, criticisms; elective principle, regionalism, federalism, independence/republic.', 'TOPIC: Clifford, Richards, Macpherson, Lyttleton, independence and republic constitutions

Meaning: **Constitutional development** is the step-by-step growth of Nigeria''s constitutions from colonial grants to sovereign documents. WAEC pattern: for each constitution give provisions, merits/advances and criticisms. Learn the timeline first; details hang on it.

```text
1922 Clifford -> 1946 Richards -> 1951 Macpherson -> 1954 Lyttleton
      -> 1960 Independence -> 1963 Republic -> (1979 / 1999 in Week 6)
```

**Clifford Constitution (1922):** introduced the **elective principle** — elected African members to the Legislative Council for Lagos and Calabar in outline (first elections in Nigeria); official members outnumbered unofficial members in the Legislative Council in outline. Criticisms: very limited franchise (property/income qualifications), Governor retained great power, North largely excluded from the Legislative Council.

**Richards Constitution (1946):** created regional houses (North, West, East) and a central Legislative Council including Northern representatives — first step to regionalism and national legislature together. Criticisms: imposed without adequate consultation, Governor''s reserve powers, limited African participation in executive.

**Macpherson Constitution (1951):** wider consultation; regional legislatures with more powers, central House of Representatives, Council of Ministers with Nigerian ministers in outline; expanded franchise. Criticisms: regionalism deepened, ministers lacked full control, crisis of 1953 in outline showed fragility.

**Lyttleton Constitution (1954):** established a **federal** structure — regions with premiers and defined powers, residual powers to regions in outline, Lagos as federal capital territory. Significance: foundation of Nigerian federalism; regional self-government followed (West/East 1957, North 1959 in outline).

**Independence Constitution (1960):** parliamentary system, Governor-General representing the Queen, Prime Minister (Tafawa Balewa in outline), fundamental rights chapter, federal structure retained. **Republican Constitution (1963):** Nigeria became a republic; President (Azikiwe, ceremonial in outline) replaced Governor-General; Privy Council appeals ended in outline. Problems carried forward: regional parties, census and election disputes, minority fears — the road to Week 5.

| Constitution | Advance | Main criticism |
|---|---|---|
| Clifford 1922 | Elective principle | Narrow franchise, Governor dominant |
| Richards 1946 | Regions + centre together | Imposed, reserve powers |
| Macpherson 1951 | Ministers, wider franchise | Regionalism deepened |
| Lyttleton 1954 | Federalism | Regional imbalance fears |
| 1960 / 1963 | Sovereignty, then republic | Regional-party politics persisted |

Summary: Each constitution widened participation — election, regions, ministers, federalism, sovereignty, republic — while regionalism and executive reserve powers remained the recurring criticisms.

Practice:
1. State three provisions and two criticisms of the Clifford Constitution.
2. Why is the Lyttleton Constitution called federal? Give three reasons.
3. State three differences between the 1960 and 1963 constitutions.

Answers:
1. Elective principle, Legislative Council elections Lagos/Calabar, unofficial members; criticisms: narrow franchise, Governor''s power, Northern exclusion (any three/two).
2. Regions with own governments/premiers, division of powers, residual powers to regions, federal capital territory (any three).
3. Governor-General vs President; Queen as head vs republic; Privy Council appeals ended; (verify) (any three).'),
(5, 'Crises and military rule', '["5", "Crises and military rule", "Post-independence crises in outline, military intervention: causes, features, effects, transition", "Military rule questions"]'::jsonb, '- **Week 5 — Military:** 1966 and after in outline, civil war causes/consequences in outline, features of military government, merits claimed, demerits, transitions.', 'TOPIC: Causes, features, effects and transitions — taught as factual history

Meaning: **Military rule** is government by armed forces officers who seize power, usually suspending the constitution and ruling by decree. Nigeria''s First Republic collapsed amid crises; military interventions followed over several decades, with civilian transitions between. Teach causes and consequences factually, without partisan or ethnic blame. Verify chronology in the approved textbook.

Crises in outline: regional party rivalry; census controversies (1962/63 in outline); federal election crisis (1964) and Western Region crisis (1965) in outline; corruption and economic grievances; minority and resource fears. First military intervention January 1966, counter-coup July 1966, and civil war 1967–1970 in outline — causes (political breakdown, ethnic tensions, secession of Biafra), consequences (massive loss of life, displacement, post-war reconciliation policy of "no victor, no vanquished" in outline, later state creation). No graphic detail; no learner pressed for family views.

Features of military government: (1) constitution suspended/modified, rule by decree; (2) Head of State as commander-in-chief, Supreme Military Council/Armed Forces Ruling Council in outline; (3) legislature dissolved, judiciary restricted (ouster clauses in outline); (4) state governors as military administrators; (5) bans on party politics; (6) hierarchical command style. Claimed merits: speed of decision, discipline, anti-corruption drives, national unity projects (state creation, NYSC 1973 in outline — verify). Demerits: no democratic legitimacy, human-rights abuses, corruption within regimes, policy instability, weakened institutions, difficulty of exit.

Transitions in outline: Murtala/Obasanjo transition to 1979 Second Republic; Babangida transition programme and the annulled June 12, 1993 election crisis in outline; Abacha period; Abdulsalami transition to 1999 Fourth Republic. Examination judgement: military rule repeatedly promised correction and exit; its record must be weighed whole, including institutional damage.

| Question | Answer frame |
|---|---|
| Causes of intervention | Political crisis + corruption + ethnic/regional tension + military ambition |
| Features | Decrees, councils, dissolved legislature, administrators |
| Effects | Order/projects claimed vs rights/institution damage |
| Exit | Transition programmes; 1979 and 1999 handovers |

Summary: Crises of the First Republic opened the door to military rule; its features are decree, council and command; its legacy is debated between claimed correction and institutional/human cost.

Practice:
1. State four causes of military intervention in Nigeria.
2. State four features of military government.
3. Give three demerits of military rule and two claimed merits.

Answers:
1. Election/census crises, regional rivalry, corruption, ethnic tension, economic grievance, ambition (any four).
2. Constitution suspended, decrees, military council, legislature dissolved, administrators, party ban (any four).
3. Demerits: illegitimacy, rights abuses, institutional weakening, instability. Claimed merits: speed/discipline, unity projects (any three/two).'),
(6, 'Constitutional development II', '["6", "Constitutional development II", "1979 and 1999 constitutions in outline, federal character, key institutions", "Modern constitutional order"]'::jsonb, '- **Week 6 — Constitutions II:** Presidential system entrenched, federal character, fundamental rights, institutions (INEC, judiciary, EFCC/ICPC in outline — verify status).', 'TOPIC: Presidential order, federal character and key institutions in outline

Meaning: The **1979 Constitution** began the Second Republic and the **1999 Constitution** (with amendments since) governs the Fourth Republic. Both chose a **presidential system** (SS1 link: separation of powers, fixed term) and federalism, learning from First Republic parliamentary/regional crises. Verify provisions and amendment position before printing; assert no current office-holder.

Key features in outline: (1) President as head of state and government, elected nationally with spread requirements in outline; (2) National Assembly (Senate and House of Representatives), state Houses of Assembly; (3) independent judiciary and fundamental human rights chapter; (4) **federal character principle** — appointments and distribution should reflect Nigeria''s diversity (Federal Character Commission in outline); (5) local government recognised (SS2 link); (6) revenue allocation and derivation debates in outline; (7) electoral commission (INEC in outline) and election tribunals; (8) anti-corruption and other agencies (EFCC/ICPC in outline — verify status and functions).

1979 vs 1999: 1979 was the first presidential constitution, drafted after military transition, with parties required to be national in character in outline; it fell with the Second Republic in 1983. 1999 restored civilian rule after military government, largely modelled on 1979, and has been amended several times (electoral, judiciary and other matters in outline — verify). Recurring examination debates: true federalism/resource control, state police, local-government autonomy, electoral reform — teach arguments on both sides, no partisan verdict.

```text
1999 ORDER IN OUTLINE
President (executive) | National Assembly (legislature) | Courts (judiciary)
States + FCT          | Federal character / rights     | INEC + tribunals
Local governments     | Revenue allocation debate      | Agencies (verify)
```

Fundamental rights in outline (verify chapter and limits): right to life, dignity of the human person, personal liberty, fair hearing, private and family life, freedom of thought/conscience/religion, freedom of expression, peaceful assembly and association, freedom of movement, and freedom from discrimination — each subject to lawful limitations for public order, safety and the rights of others. Examination answers should link rights to institutions that protect them: courts (enforcement actions), the National Human Rights Commission in outline, free press and civil society (SS2 pressure-group link), and periodic elections (SS2 link). Rights on paper versus rights in practice is the standard evaluation: legal provision is strong, enforcement is the recurring weakness, and remedies — judicial independence, legal aid, civic education, accountable security agencies in outline — complete the answer. Do not assert present-day cases or office-holders; argue from structure and textbook outline.

Summary: 1979 introduced presidential federalism with federal character; 1999 restored it after military rule with amendments. Debates continue over federal balance, policing, local autonomy and elections.

Practice:
1. State four features common to the 1979 and 1999 constitutions.
2. Explain the federal character principle and give two arguments for and against it.
3. State three differences between the 1963 and 1999 constitutional orders.

Answers:
1. Presidential system, federalism, bicameral National Assembly, rights chapter, independent judiciary, federal character (any four).
2. Diversity reflected in appointments/distribution; for: unity, inclusion; against: merit concerns, quota rigidity (two each).
3. Parliamentary vs presidential; ceremonial president vs executive president; regions vs states structure (any three, outline).'),
(7, 'Foreign policy; AU and ECOWAS', '["7", "Foreign policy; AU and ECOWAS", "Determinants, Nigeria''s Afrocentric policy in outline, OAU→AU, ECOWAS structure/aims", "Foreign policy/regional bodies"]'::jsonb, '- **Week 7 — Foreign policy/AU/ECOWAS:** Determinants, objectives, instruments; AU organs in outline; ECOWAS aims, organs, problems.', 'TOPIC: Nigeria in Africa — determinants, Afrocentric policy, regional organisations

Meaning: **Foreign policy** is a state''s planned relations with other states and international bodies. **Determinants** include geography, population, resources, economy, military capacity, ideology/leadership and domestic politics. Nigeria''s policy is conventionally described as **Afrocentric** — Africa as centrepiece — in textbook outline.

Nigeria''s foreign policy in outline: support for decolonisation and anti-apartheid struggles historically; promotion of African unity and regional integration; peacekeeping contributions; economic diplomacy and protection of Nigerians abroad; non-alignment historically in outline. Instruments: diplomacy/embassies, treaties, trade, aid, mediation, peacekeeping, membership of organisations. Verify examples in textbook; assert no current policy position.

**OAU to AU:** Organisation of African Unity founded 1963 (Addis Ababa) to promote unity, defend sovereignty and end colonialism/apartheid; replaced by the **African Union** launched 2002 (Durban) with stronger integration and intervention provisions in outline. AU organs in outline: Assembly of Heads of State and Government, Executive Council, Commission, Pan-African Parliament, Peace and Security Council, African Court (verify status). Achievements/problems: continental voice, peace missions vs funding, sovereignty tensions, slow integration.

**ECOWAS:** Economic Community of West African States, founded by the Lagos Treaty 1975 in outline, to promote economic integration, free movement and development; later added peace/security roles (ECOMOG interventions historically in outline). Organs in outline: Authority of Heads of State, Council of Ministers, Commission (formerly Executive Secretariat), Community Parliament, Community Court of Justice (verify). Problems: overlapping memberships, trade barriers, funding, political instability, free-movement implementation. Verify current membership before printing — membership has been in flux in recent years; do not assert a present list from memory.

| Body | Founded (outline) | Main aim | Key organs in outline |
|---|---|---|---|
| OAU → AU | 1963 → 2002 | Unity, sovereignty, integration | Assembly, Commission, PSC |
| ECOWAS | 1975 Lagos | West African economic integration | Authority, Commission, Court |

Instruments of foreign policy, with Nigerian illustrations in outline: (1) diplomacy — embassies, high commissions, negotiation and mediation in African disputes; (2) economic instruments — trade agreements, aid/technical assistance (e.g. Technical Aid Corps in outline), oil diplomacy historically; (3) military instruments — peacekeeping contingents under AU/UN/ECOWAS mandates historically; (4) cultural/educational exchange — scholarships and training for other Africans historically in outline; (5) multilateral membership — AU, ECOWAS, UN, Commonwealth, OPEC (Nigeria joined OPEC in 1971 in outline — verify) used to amplify voice. A strong answer matches instrument to objective: decolonisation was pursued by diplomacy and material support; regional integration by ECOWAS institutions; peace by mediation and peacekeeping. Objectives without instruments, or instruments without objectives, earn half marks.

Summary: Foreign policy is shaped by capacity and interest; Nigeria''s is Afrocentric in outline. AU pursues continental unity/integration; ECOWAS pursues West African integration — both limited by funding, sovereignty and instability.

Practice:
1. State four determinants of a country''s foreign policy.
2. State three aims and three problems of ECOWAS.
3. Distinguish OAU from AU in three paired points.

Answers:
1. Geography, population, resources/economy, military capacity, leadership/ideology, domestic politics (any four).
2. Aims: integration, free movement, development, peace. Problems: funding, barriers, instability, overlapping bodies (any three each).
3. 1963 vs 2002; sovereignty/non-interference emphasis vs integration/intervention provisions; Secretariat vs Commission structure (paired, outline).'),
(8, 'UN and Commonwealth', '["8", "UN and Commonwealth", "Organs, functions, achievements, problems; Commonwealth in outline", "International organisations"]'::jsonb, '- **Week 8 — UN/Commonwealth:** General Assembly, Security Council, ECOSOC, ICJ, Secretariat in outline; veto debate; Commonwealth aims.', 'TOPIC: Global organisation — organs, functions, achievements and problems

Meaning: The **United Nations**, founded 1945 after the Second World War (San Francisco Charter in outline), exists to maintain international peace and security, develop friendly relations, and promote human rights and development. Nigeria joined on independence in 1960 in outline. The **Commonwealth** is a voluntary association of mainly former British colonies (plus others) promoting democracy, development and cooperation in outline; its headship and membership must be verified before printing.

UN organs in outline: (1) **General Assembly** — all member states, discussion, recommendations, budget; (2) **Security Council** — peace/security decisions, five permanent members with **veto** (verify membership), elected non-permanent members; (3) **Economic and Social Council (ECOSOC)** — development, specialised agencies; (4) **International Court of Justice (ICJ)** at The Hague — disputes between states, advisory opinions; (5) **Secretariat** headed by the Secretary-General; (6) Trusteeship Council largely inactive in outline. Specialised agencies in outline: WHO (health), UNESCO (education/culture), FAO (food/agriculture), ILO (labour), IMF/World Bank (finance/development — status as specialised agencies in outline).

Achievements: peacekeeping, decolonisation support, human-rights norms, health/education programmes, refugee relief, international law. Problems: veto paralysis, funding arrears, great-power dominance, enforcement limits, reform debates (Security Council expansion, African representation). Examination judgement: imperfect but indispensable — argue with evidence both ways.

Commonwealth in outline: aims — democracy, human rights, development, youth and trade cooperation; Commonwealth Heads of Government Meeting (CHOGM), Secretariat in London, Commonwealth Games. Nigeria''s membership history (including suspension in the 1990s and readmission in outline — verify) is a favourite examination illustration of values enforcement.

Summary: UN organs divide labour — Assembly deliberates, Council decides on security (veto debate), ECOSOC/agencies develop, ICJ adjudicates. Commonwealth links members by shared values and cooperation.

Practice:
1. State the functions of three UN organs.
2. Give three achievements and three problems of the UN.
3. State three aims of the Commonwealth.

Answers:
1. Assembly: debate/recommendations/budget. Council: peace/security decisions. ICJ: state disputes. ECOSOC: development/agencies. Secretariat: administration (any three).
2. Achievements: peacekeeping, decolonisation, rights, health/education. Problems: veto, funding, dominance, enforcement (any three each).
3. Democracy, human rights, development, cooperation/trade, youth (any three).'),
(9, 'Integrated revision', '["9", "Integrated revision", "SS1–SS3 whole-syllabus map, question decoding, objective mastery", "Whole-paper readiness"]'::jsonb, '- **Week 9 — Revision:** Whole-syllabus map, paired-contrast drills, objective sprint, essay planning.', 'TOPIC: SS1–SS3 map, question decoding and objective mastery

Meaning: The final paper draws on all three years. Revision now is integration: connect systems (SS1) to parties/elections/institutions (SS2) to Nigerian history and international bodies (SS3), and drill the answer shapes WAEC rewards. No new topics.

Whole-syllabus map:
| Strand | Must be able to do unaided |
|---|---|
| SS1 systems/organs | Define, features, merits/demerits, paired comparisons; organograms |
| SS2 parties/elections/institutions | Parties, pressure groups, electoral systems with worked examples; civil service, corporations, local government |
| SS3 Nigeria/international | Pre-colonial, colonial, nationalism, constitutions timeline, military, foreign policy, AU/ECOWAS/UN |

Question decoding: command words decide shape — "define" (precise meaning), "state/list" (points), "explain/discuss" (points developed), "distinguish/differentiate" (paired contrasts in same order), "compare" (similarities and differences), "examine/evaluate" (both sides plus judgement), "account for" (causes). Each point needs development: point + explanation/example. Nigerian examples in outline; never invent current parties, office-holders or statistics.

Objective sprint: mixed SS1–SS3 sets under time, immediate marking, error log by strand. Timeline drill: constitutions 1922–1999 and organisations 1945–2002 from memory, then verified. Paired-contrast drill: unitary/federal, presidential/parliamentary, party/pressure group, assimilation/association, OAU/AU.

Summary: Integration beats re-reading: map, decode, paired contrasts, timeline, objective error log. Weakest strand gets the next lesson.

Practice:
1. Timeline from memory: eight constitutional/organisational dates, then verify.
2. Paired contrast in five rows: indirect rule vs assimilation.
3. Objective sprint: 30 mixed questions, error log by strand.

Answers:
1. 1922, 1946, 1951, 1954, 1960, 1963, 1979, 1999; 1945 UN, 1963 OAU, 1975 ECOWAS, 2002 AU (verify).
2. Power, method, citizenship, chiefs'' role, examples — paired in same order.
3. Score plus weakest strand named with correction plan.'),
(10, 'Mock examination', '["10", "Mock examination", "Timed original mock, answers, marking scheme, technique", "WAEC rehearsal"]'::jsonb, '- **Week 10 — Mock:** No new topic. Timed mock, marking, technique.', 'TOPIC: Timed original mock, marking scheme and technique

Meaning: No new topic. Original class mock in WAEC/NECO style — confirm official paper structure, sections and timing for the candidates'' year separately. Mark against the scheme in class so standards are visible.

Mock paper (class rehearsal, 2 hours, 100 marks). Answer FIVE questions, at least one from Section A and one from Section B. 20 marks each.
**Section A — Elements (SS1/SS2):**
Q1. (a) Define federal government. (b) State four features of a federation. (c) Give three merits and two demerits of federalism.
Q2. (a) Distinguish a political party from a pressure group in four paired points. (b) State four functions of political parties. (c) Explain two methods of pressure groups.
Q3. (a) What is universal adult suffrage? (b) State five conditions for free and fair elections. (c) A constituency votes A 45%, B 35%, C 20%: explain the simple-majority result and two criticisms of that system.
**Section B — Nigeria and the world (SS3):**
Q4. (a) State four features of the Igbo acephalous system. (b) How was the Alaafin''s power checked in old Oyo? (c) Give three reasons Britain adopted indirect rule in Northern Nigeria.
Q5. (a) State three provisions of the Lyttleton Constitution. (b) Give three criticisms of the Richards Constitution. (c) State four features common to the 1979 and 1999 constitutions.
Q6. (a) State four causes of military intervention in Nigeria. (b) Give four features of military government. (c) State three demerits of military rule.
Q7. (a) State three aims of ECOWAS. (b) Give three problems facing ECOWAS. (c) State four functions of UN organs (name the organ each time).

Marking scheme (per 20): accurate points 12 (each point developed with explanation/example), organisation/paired order where required 4, judgement/examples in outline 4. Expected lines: Q1 division of powers, written/rigid constitution, bicameral legislature, independent judiciary; merits unity/diversity, demerits cost/conflict. Q2 capture power vs influence; candidates vs none; manifesto vs narrow interest. Q3 A wins on plurality, 55% chose others; wasted votes, disproportionality. Q4 assembly, elders, age grades, titles; Oyo Mesi/Ogboni; emirate system, personnel, avoid resistance. Q5 federalism provisions; imposed/reserve powers; presidential/federal/rights/federal character. Q6 crises/corruption/tension/ambition; decrees/council/dissolved legislature; illegitimacy/rights/institutions. Q7 integration/free movement/development; funding/barriers/instability; Assembly/Council/ECOSOC/ICJ functions named.

Examination technique: (1) decode command words; paired contrasts in same order; (2) define first, then features/functions, then evaluation — do not mix; (3) electoral systems need a worked numerical example; (4) draw labelled organograms/timelines where structure is asked; (5) dates must be right — timeline drill before the paper; (6) Nigerian/international examples in outline, nothing invented about the present; (7) attempt every required question; budget time by marks; (8) sensitive history factually, no partisan language.

Final-week discipline: learners revise from the timeline, the paired-contrast tables and their objective error log, not from re-reading every note. Each learner names their weakest strand, completes one timed essay plan for it, and checks every date they intend to use against the Week 9 timeline. In the examination hall, time is budgeted by marks, required questions are all attempted, and no answer invents a current party, office-holder, statistic or institutional status. Calm accuracy on definitions, paired contrasts in the same order, developed points and a clear judgement will always outscore hurried length. That discipline, practised in the mock debrief, is the last lesson of the term and the habit learners carry into the final paper.

End of SS3 Second Term Government source. Teacher verification flags are at the head of this file; re-check pacing, dates, memberships and institutional status against the approved scheme and textbook before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'government' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 11, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live official NERDC revised curriculum or the current WAEC/NECO Islamic Studies syllabus in this run. Re-check against official documents, the school''s approved textbook and the prescribed Qur''an/Hadith portions for the candidates'' year before printing; move whole weeks to match the approved scheme.\n> 2. Qur''an references are by surah/verse with paraphrased meaning, not a substitute for the mushaf. Verify every Arabic term, transliteration and verse reference with a qualified Islamic Studies/Arabic teacher. Recitation and memorisation are checked from the mushaf, tajwid taught orally.\n> 3. Hadith are summarised by theme with the collection named in outline only. Verify exact wording, narrator, numbering and grading in the approved textbook. Never present a paraphrase as the Prophet''s ﷺ exact words, and never invent a hadith reference or number.\n> 4. Fiqh of nikah, sawm and hajj: schools of fiqh differ in details (e.g. wali, conditions, rites). Teach the school community''s approved position, state that valid differences exist, and do not issue fatwas or personal rulings in class. Marriage, fasting-exemption and pilgrimage cases go privately to qualified scholars/guardians and medical advice where health is involved.\n> 5. Seerah and history dates/names are outline. Verify chronology in the approved textbook. Contemporary-issues week is taught factually and peacefully; no learner is pressed about personal/family views, and extremist claims are corrected from Qur''an/Hadith evidence, never debated as equal options.\n> 6. Term assumption: 10 teaching weeks; midterm/examination weeks sit outside these 10. Week 9 is integrated revision; Week 10 is a timed mock with answers, marking and technique. No new topic in Weeks 9–10."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Qur''an: Surah Al-Mulk (67)', '["1", "Qur''an: Surah Al-Mulk (67)", "Explain sovereignty, creation, death/life, provision themes", "Recitation; theme mapping", "Mushaf, chart"]'::jsonb, '- **Week 1 — Al-Mulk:** Allah''s sovereignty (67:1–2), perfect creation (67:3–4), death and life as test (67:2), provision and trust (67:15, 21), warning and gratitude (67:22–30 outline).', 'TOPIC: Sovereignty, creation, the test of life and trust in provision

Meaning: **Surah Al-Mulk** ("The Sovereignty", chapter 67, Makki in outline — verify) opens by declaring that sovereignty belongs to Allah, who created death and life to test human deeds (67:1–2, paraphrased). It is widely memorised and recited; examination questions ask for its themes, lessons and application, with verse references. Teach from the mushaf; meanings here are paraphrase only.

Themes with references (verify wording in mushaf): (1) **Sovereignty and power** — dominion in Allah''s hand, He has power over all things (67:1). (2) **Life as test** — death and life created to test who is best in deed; Allah is Mighty, Forgiving (67:2). (3) **Perfect creation** — seven heavens in layers, no flaw to be found; look again and sight returns humbled (67:3–4). (4) **Signs and warning** — stars, the fate of deniers and the keepers'' question whether a warner came (67:5–11 outline). (5) **Knowledge and forgiveness** — Allah knows what is concealed and declared; forgiveness and great reward for those who fear Him unseen (67:12–14). (6) **Provision and trust** — earth made manageable, walk in its paths and eat of His provision, resurrection to Him (67:15); none can provide if He withholds (67:21). (7) **Guidance vs misguidance** — walking upright vs fallen on the face (67:22); hearing, sight and hearts given, yet little gratitude (67:23). (8) **Final dependence** — if water sinks away, who can bring flowing water (67:30)?

Lessons/application: humility before the Creator; deeds matter because life is a test; gratitude for senses and provision; trust (tawakkul) joined to effort — walk the paths *and* rely on Allah; environmental care as gratitude for water and earth (link Week 8). Hadith theme in outline: a surah of thirty verses interceding for its reciter is reported in collections such as At-Tirmidhi and Abu Dawud — verify wording, narrator and grading in the approved textbook before teaching it as evidence; never quote from memory.

| Verse (outline) | Theme | Application |
|---|---|---|
| 67:1–2 | Sovereignty; life/death as test | Deeds with ihsan; accountability |
| 67:3–4 | Perfect creation | Reflection, humility |
| 67:12–14 | Fear unseen; forgiveness | Sincerity in private |
| 67:15, 21 | Provision; trust | Effort + tawakkul |
| 67:22–23 | Guidance; gratitude | Use senses rightly |
| 67:30 | Water dependence | Gratitude, conservation |

Memorisation discipline for the final term: Al-Mulk recitation is checked from the mushaf in short portions, with meaning attached to each portion so memorisation and understanding grow together. Learners keep a reference notebook — theme, surah:verse, one-line paraphrase, application — verified weekly by the teacher. That notebook, not memory of unverified quotations, is what they revise from in the final weeks before the examination.

Summary: Al-Mulk teaches sovereignty, tested life, perfect creation, provision and gratitude. Examination answers quote references, paraphrase accurately, and apply each theme.

Practice:
1. Explain three themes of Surah Al-Mulk with verse references.
2. "Life is a test" (67:2 outline): explain its effect on a student''s conduct.
3. State two lessons from 67:15 and 67:30 for daily life.

Answers:
1. Any three from the table, reference + paraphrase + explanation.
2. Deeds weighed, sincerity, patience in hardship, gratitude in ease, preparation for akhirah.
3. Work and trust together; gratitude for water/provision, no waste, dependence on Allah.'),
(2, 'Seerah I: Makkah period', '["2", "Seerah I: Makkah period", "Outline call, persecution, patience, Hijrah background", "Timeline work", "Seerah chart"]'::jsonb, '- **Week 2 — Makkah:** Birth/early life in outline, first revelation, secret then open call, persecution, Abyssinia migration, boycott, Ta''if, Isra'' and Mi''raj in outline, pledges of Aqabah.', 'TOPIC: The call, persecution and patience before the Hijrah

Meaning: **Seerah** is the biography of the Prophet Muhammad ﷺ. The Makkah period (birth to Hijrah, 570–622 CE in conventional outline — verify dates) shows the call to tawhid (SS2 link) under persecution, and the Prophet''s ﷺ patience, truthfulness and mercy as the model. Dates are outline; verify chronology in the approved textbook.

Outline sequence: (1) birth in the Year of the Elephant (c. 570), orphaned early, raised by grandfather Abd al-Muttalib then uncle Abu Talib; known as **Al-Amin** (the trustworthy); marriage to Khadijah (RA). (2) First revelation in Cave Hira at age forty (c. 610): Surah Al-''Alaq opening verses (96:1–5 outline); Khadijah''s (RA) support; first believers including Abu Bakr (RA), Ali (RA), Zayd (RA) in outline. (3) Secret call, then open call; Quraysh opposition — mockery, boycott of Banu Hashim, persecution of weak believers (Bilal RA, Sumayyah RA in outline). (4) Migration of some believers to **Abyssinia** under a just king (An-Najashi) in outline. (5) Year of Sorrow: deaths of Khadijah (RA) and Abu Talib; journey to **Ta''if** and rejection, answered with patience and prayer in outline. (6) **Isra'' and Mi''raj** in outline — night journey and ascension, five daily prayers enjoined. (7) **Pledges of Aqabah** with people of Yathrib (Madinah), preparing the Hijrah.

Lessons: truthfulness before prophethood (Al-Amin) as foundation of trust; patience (sabr) without retaliation; protection of the weak; seeking lawful refuge (Abyssinia) — Islam honours just authority; prayer as strength in hardship. Examination trap: do not present miracles or events with invented detail; outline plus lesson earns marks, embellishment loses them.

```text
c.570 birth -> Al-Amin -> c.610 first revelation -> open call & persecution
-> Abyssinia migration -> boycott / Year of Sorrow / Ta''if -> Isra'' & Mi''raj
-> Aqabah pledges -> Hijrah (Week 3)        [all dates outline - verify]
```

Character study for examination essays: the Prophet ﷺ in Makkah is presented as truthful (Al-Amin before revelation), merciful under abuse (Ta''if outline), protective of the weak, consultative with companions, and constant in prayer and trust in Allah. Khadijah (RA) is presented as believing, comforting and supporting with her wealth — the first believer and a model of spousal support. Abu Bakr (RA) as immediate belief and freeing of persecuted slaves in outline; Bilal (RA) as steadfastness under torture with the declaration of Allah''s oneness in outline. Essay method: trait, event, lesson, application — four traits proved this way outscore a long retelling with no judgement. Learners must verify each event in the approved seerah text and avoid adding dialogue or detail the text does not give.

Summary: Makkah = call to tawhid, persecution, patience, refuge-seeking, prayer, and preparation for Madinah. Character before power is the central lesson.

Practice:
1. Outline four events of the Makkah period in order.
2. State three lessons from the Prophet''s ﷺ patience in Makkah.
3. Why did some believers migrate to Abyssinia? Give two reasons.

Answers:
1. Any four in correct sequence from the outline.
2. Sabr, mercy, truthfulness, prayer, protection of weak, lawful refuge (any three explained).
3. Escape persecution; just king who would not oppress; preserve faith/community (any two).'),
(3, 'Seerah II: Madinah period', '["3", "Seerah II: Madinah period", "Explain community building, Charter, treaties in outline", "Timeline; document study", "Chart"]'::jsonb, '- **Week 3 — Madinah:** Hijrah, mosque, mu''akhah (brotherhood), Charter of Madinah, change of qiblah, Badr/Uhud/Khandaq in outline, Hudaybiyyah, conquest of Makkah, Farewell Sermon themes.', 'TOPIC: Community building, the Charter, defence and the Farewell Sermon

Meaning: The Madinah period (622–632 CE in outline) shows Islam building a community: worship, brotherhood, a written charter, defence under attack, treaties, and final guidance. It is the syllabus model for leadership (SS2 amanah/shura link) and plural community life.

Outline sequence: (1) **Hijrah** (622) with Abu Bakr (RA); arrival at Quba then Madinah; building the Prophet''s Mosque. (2) **Mu''akhah** — brotherhood pairing Muhajirun and Ansar (SS1 ukhuwwah link). (3) **Charter (Sahifah) of Madinah** — written agreement defining rights and duties of Muslims, Jewish tribes and others in outline: one community for defence, religious freedom, justice, no treachery. (4) Change of qiblah to the Kaaba; fasting and zakah obligations in this period in outline. (5) Battles in outline as defence: **Badr** (2 AH), **Uhud** (3 AH), **Khandaq/Trench** (5 AH) — causes, conduct limits (SS2 jihad limits link), lessons (obedience at Uhud, consultation/shura at Khandaq — Salman''s trench suggestion in outline). (6) **Treaty of Hudaybiyyah** (6 AH): peace accepted on hard terms, opening space for da''wah — patience as strategy. (7) Conquest of Makkah (8 AH) with general amnesty in outline. (8) **Farewell Sermon** (10 AH) themes: sanctity of life and property, rights of women, equality of peoples (SS2 Al-Hujurat 49:13 link), holding to Qur''an and Sunnah. Death in Madinah (11 AH/632 CE outline).

Lessons: institutions before expansion (mosque, charter, brotherhood); written agreements and keeping treaties; consultation in leadership; mercy in victory; equality and rights in final guidance. Teach battles factually in outline with limits, never glorifying violence (SS2 flag carried).

| Madinah institution | Purpose | Lesson |
|---|---|---|
| Mosque | Worship + community centre | Faith builds community |
| Mu''akhah | Muhajirun–Ansar brotherhood | Sacrifice and sharing |
| Charter | Rights/duties of all groups | Written justice, plural peace |
| Shura in defence | Consultation (Khandaq outline) | Leadership listens |
| Hudaybiyyah | Peace treaty | Patience as strategy |

Summary: Madinah = mosque, brotherhood, charter, defended community, treaty patience, amnesty, farewell equality. Leadership as amanah is the examination thread.

Practice:
1. State four features of the Charter of Madinah in outline.
2. Give three lessons from Hudaybiyyah.
3. State four themes of the Farewell Sermon.

Answers:
1. One community for defence, religious freedom, justice, duties of each group, no treachery (any four).
2. Patience, peace over pride, long-term da''wah space, keeping agreements (any three).
3. Sanctity of life/property, women''s rights, equality, Qur''an/Sunnah adherence, brotherhood (any four).'),
(4, 'Aqidah: Iman, Qadar, Akhirah', '["4", "Aqidah: Iman, Qadar, Akhirah", "Explain articles of faith, divine decree, accountability", "Chart completion", "Chart"]'::jsonb, '- **Week 4 — Aqidah:** Six articles of iman, qadar and human responsibility, barzakh/akhirah, judgement, Jannah/Jahannam in outline, effect on conduct.', 'TOPIC: Articles of faith, divine decree and accountability

Meaning: **Aqidah** is Islamic creed — what a Muslim believes. **Iman** (faith) has six articles, reported in the Hadith of Jibril (in Sahih Muslim in outline — verify wording/numbering in textbook): belief in Allah, His angels, His books, His messengers, the Last Day, and **qadar** (divine decree), its good and its bad. SS2 covered tawhid/shirk; this week completes iman with qadar and akhirah and their effect on conduct.

Articles in outline: (1) **Allah** — tawhid (SS2 link). (2) **Angels (mala''ikah)** — created from light, obedient, roles in outline (Jibril revelation, Mika''il provision, Israfil trumpet, Malak al-Mawt death — verify). (3) **Books (kutub)** — revealed scriptures: Tawrah, Zabur, Injil and the Qur''an as final, preserved guidance in outline. (4) **Messengers (rusul)** — prophets sent to nations, Muhammad ﷺ final; respect for all prophets (AS). (5) **Last Day (Yawm al-Akhirah)** — resurrection, judgement, accountability. (6) **Qadar** — Allah''s knowledge, writing, will and creation of all things in outline, joined to real human choice and responsibility.

Qadar without fatalism: Islam teaches both divine decree and human accountability — the Qur''an holds people responsible for deeds (e.g. 99:7–8, atom''s weight of good/evil, paraphrased) while affirming Allah''s complete knowledge and power. Examination answer: qadar produces patience in hardship, gratitude in ease, humility in success, and effort without despair; it never excuses sin or laziness ("tie your camel and trust" is a reported theme — verify source/wording in textbook before citing).

Akhirah in outline: death and **barzakh** (intermediate state), resurrection (**ba''th**), gathering (**hashr**), record of deeds, **mizan** (scales), **sirat** (bridge), intercession by Allah''s permission in outline, **Jannah** and **Jahannam**. Effect: honesty when unseen (Al-Mulk 67:12 link), justice, charity, preparation. Teach with reverence, no graphic embellishment, no claims about any individual''s fate.

Angels, books and messengers in fuller outline: angels are honoured servants who do not disobey Allah (66:6 paraphrased in outline), with named roles verified in textbook; belief in them produces awareness that deeds are recorded (82:10–12 outline) and comfort that believers are guarded by Allah''s leave. Revealed books before the Qur''an are believed in as originally revealed, while the Qur''an is the final and preserved criterion; Muslims therefore respect earlier prophets and scriptures without following abrogated rulings. Messengers share one message — worship Allah alone (21:25 outline) — with miracles by Allah''s permission and human nature preserved; Muhammad ﷺ is the final messenger (33:40 outline), so no prophet comes after him. Examination answers on any article must end in conduct: recorded deeds produce honesty, finality of prophethood produces adherence to Qur''an and Sunnah, respect for prophets produces reverent speech about all of them (AS).

Summary: Six articles complete iman; qadar balances decree with responsibility; akhirah makes deeds matter. Conduct is the proof of creed in examination answers.

Practice:
1. List the six articles of iman and explain two.
2. How does belief in qadar affect a Muslim in hardship and in success?
3. State four stages of akhirah in outline and one effect of belief in it.

Answers:
1. Allah, angels, books, messengers, Last Day, qadar; any two explained.
2. Patience/gratitude, effort without despair, humility, no excuse for sin/laziness.
3. Barzakh, resurrection, gathering, scales, sirat, Jannah/Jahannam (any four); honesty/justice/charity/preparation.'),
(5, 'Fiqh: Nikah (marriage)', '["5", "Fiqh: Nikah (marriage)", "State purpose, pillars/conditions in outline, rights", "Scenario discussion", "Fiqh chart"]'::jsonb, '- **Week 5 — Nikah:** Purpose (sakinah, mawaddah, rahmah — 30:21), mahr, wali/consent in outline, rights of spouses, prohibited degrees in outline, wedding simplicity.', 'TOPIC: Purpose, contract, rights and responsibilities in outline

Meaning: **Nikah** is the marriage contract in Islam — described in the Qur''an as a solemn covenant (mithaq ghaliz, 4:21 paraphrased) whose purpose is **sakinah** (tranquillity), **mawaddah** (love) and **rahmah** (mercy) between spouses (30:21). SS1 covered talaq/iddah; this week covers entering marriage rightly. Schools differ in details — teach the approved position, note valid differences, no personal rulings.

Purpose and encouragement: companionship, chastity, family and children, social stability; marriage is encouraged for those able, with simplicity and without extravagance (israf link, Week 8). Choosing a spouse: character and religion as priority in reported hadith themes (verify source/wording in textbook), compatibility, lawful looking/meeting within limits in outline, consent of both parties.

Contract elements in outline (verify school position): (1) offer and acceptance (**ijab** and **qabul**); (2) **wali** (guardian) — requirement and role differ by school; (3) witnesses; (4) **mahr** (dower) — the wife''s right, given to her (4:4 paraphrased), amount by agreement, not a price; (5) public announcement; a simple walimah (wedding feast) is recommended practice in outline, not a universal condition of the contract. **Prohibited degrees** in outline (4:23): close blood relatives, relations by marriage and by breastfeeding (rada''ah) — list only as textbook gives it.

Rights and responsibilities: mutual kindness (**ma''ruf**, 4:19 outline), maintenance and housing by husband according to means in outline, wife''s property remains hers, mutual fidelity, consultation in family matters, children''s upbringing, privacy and dignity — spouses as garments for one another (2:187 paraphrased). Disputes: reconciliation and family arbiters before breakdown (4:35 outline; SS1 talaq safeguards link). Forced marriage has no place: consent matters, cases go to guardians/scholars privately.

| Element | Meaning | Examination point |
|---|---|---|
| Sakinah/mawaddah/rahmah (30:21) | Tranquillity/love/mercy | Purpose of nikah |
| Mithaq ghaliz (4:21) | Solemn covenant | Seriousness of contract |
| Mahr (4:4) | Wife''s dower right | Not a purchase price |
| Ma''ruf (4:19) | Kindness/equity | Daily conduct standard |
| Garments (2:187) | Mutual protection/privacy | Dignity of both spouses |

Summary: Nikah is a solemn covenant for tranquillity, love and mercy, contracted with consent, mahr and witnesses in outline, lived by ma''ruf. Details differ by school; principles do not.

Practice:
1. Explain the purpose of nikah with Qur''an references.
2. State four elements/conditions of the marriage contract in outline.
3. State four mutual rights/responsibilities of spouses.

Answers:
1. Sakinah/mawaddah/rahmah (30:21), covenant (4:21), family/chastity/stability.
2. Ijab/qabul, wali (school difference noted), witnesses, mahr, announcement (any four).
3. Ma''ruf kindness, maintenance, fidelity, consultation, privacy/dignity, children (any four).'),
(6, 'Fiqh: Sawm and Hajj', '["6", "Fiqh: Sawm and Hajj", "Explain fasting and pilgrimage rulings/wisdom in outline", "Rites sequence work", "Chart"]'::jsonb, '- **Week 6 — Sawm/Hajj:** Ramadan fast (2:183–185), exemptions, zakat al-fitr link; hajj (3:97), ihram, tawaf, sa''i, Arafah, Mina rites in outline, wisdom.', 'TOPIC: Fasting Ramadan and pilgrimage to Makkah in outline

Meaning: **Sawm** is fasting — abstaining from food, drink and marital relations from dawn to sunset with intention. **Hajj** is pilgrimage to Makkah in Dhul-Hijjah, obligatory once in a lifetime for a Muslim who is able (3:97 paraphrased). Both are pillars of Islam (SS1 zakah link completes the set with shahadah and salah). Rites and exemptions differ in detail by school and circumstance; outline only, health cases to qualified advice.

Sawm: Ramadan fast prescribed so believers attain **taqwa** (2:183); Qur''an revealed in Ramadan (2:185 outline); suhur and iftar, tarawih prayers, Laylat al-Qadr described in 97:1–5, sought in the last ten nights on Hadith evidence (verify in textbook), i''tikaf in outline. Exemptions/concessions in outline (2:184–185): illness, travel, pregnancy/breastfeeding, old age, menstruation — make up days (qada) or feed the poor (fidyah) as applicable by school/medical guidance. Invalidators in outline: deliberate eating/drinking, marital relations, deliberate vomiting — details per textbook. **Zakat al-fitr** before Eid prayer in outline purifies the fast and feeds the poor. Wisdom: taqwa, self-discipline, empathy with the hungry, gratitude, community.

Hajj rites sequence in outline (verify order/details in textbook): **ihram** with intention and talbiyah; **tawaf** around the Kaaba; **sa''i** between Safa and Marwah (remembering Hajar AS); day of **Arafah** (9 Dhul-Hijjah) — standing in prayer, the heart of hajj in reported theme (verify); **Muzdalifah** night and pebble collection in outline; **Mina** — stoning (rami), sacrifice (qurbani, required for some hajj types — verify), shaving/cutting hair, Eid al-Adha; farewell tawaf. Conditions: Islam, maturity, sanity, ability (health, provision, safety — istita''ah), mahram rules for women differ by school/age in outline. Wisdom: unity and equality in ihram, remembrance of Ibrahim (AS) and family, sacrifice, renewal.

```text
SAWM: intention -> dawn abstention -> sunset iftar -> tarawih -> zakat al-fitr -> Eid
HAJJ (order varies by type): ihram -> Arafah -> Muzdalifah -> Mina rites -> tawaf al-ifadah and sa''i as applicable -> farewell tawaf
```

Salah and zakah completion note (one-line links only, taught in earlier terms): the five daily prayers structure the Muslim day and were enjoined in the Mi''raj account in outline (Week 2); zakah purifies wealth and supports the poor (SS1 finance link), distinct from voluntary sadaqah and from zakat al-fitr (Week 6). A pillars question therefore expects: shahadah (testimony), salah (prayer), zakah (almsgiving), sawm (fasting), hajj (pilgrimage) — with conditions and wisdom for each in outline. Learners who can state the five pillars, one Qur''an reference for sawm and hajj, and the ability condition for hajj are ready for any pillars question; learners who confuse zakah with zakat al-fitr, or hajj with umrah (lesser pilgrimage, performable through the year in outline, without Arafah), must correct that confusion this week.

Summary: Sawm trains taqwa through disciplined abstention with merciful exemptions; hajj unites believers in rites remembering Ibrahim''s (AS) family. Ability and health govern obligation.

Practice:
1. State the purpose of sawm with a Qur''an reference and four wisdoms of fasting.
2. Outline the hajj rites in sequence.
3. Who is exempted from fasting, and what must they do instead (outline)?

Answers:
1. Taqwa (2:183); discipline, empathy, gratitude, health of soul, community (any four).
2. Ihram, tawaf, sa''i, Arafah, Muzdalifah, Mina rites, farewell tawaf in order.
3. Ill, traveller, pregnant/breastfeeding, elderly, menstruating (outline); qada or fidyah per school/medical guidance.'),
(7, 'Islamic civilisation', '["7", "Islamic civilisation", "Outline Umayyad/Abbasid and contributions to learning", "Map/timeline work", "Map, chart"]'::jsonb, '- **Week 7 — Civilisation:** Umayyad/Abbasid outline, Baghdad, translation, medicine, mathematics, astronomy, architecture, libraries, Timbuktu link (SS2 West Africa).', 'TOPIC: Umayyad and Abbasid outline and contributions to learning

Meaning: **Islamic civilisation** is the culture of learning, cities, art and institutions built under Muslim rule, especially under the **Umayyads** (661–750 CE) and **Abbasids** (750–1258 CE) in outline, with parallel flourishing in al-Andalus (Muslim Spain) and later West African centres such as Timbuktu (SS2 link). SS2 covered Khulafa'' ar-Rashidun and West Africa; this week covers what followed and what it contributed. Verify dates/names in textbook.

Outline: Umayyads — Damascus capital, expansion, administration, Arabic as state language, coinage, Dome of the Rock and Umayyad Mosque architecture in outline. Abbasids — Baghdad founded 762 CE in outline, **Bayt al-Hikmah** (House of Wisdom) translation movement from Greek, Persian and Indian works; libraries, hospitals (bimaristan), observatories. Decline factors in outline: internal division, luxury, succession struggles, Mongol sack of Baghdad 1258.

Contributions (name field + figure/example in outline, verify): **mathematics** — al-Khwarizmi, algebra and algorithms (words derived from his name/work in outline), Arabic numerals transmission; **medicine** — Ibn Sina (Avicenna), al-Razi (Rhazes), hospitals and clinical observation; **astronomy/optics** — observatories, Ibn al-Haytham on optics in outline; **chemistry** — Jabir ibn Hayyan in outline; **geography/travel** — al-Idrisi maps, Ibn Battuta travels; **philosophy/logic** — al-Farabi, Ibn Rushd (Averroes) commentaries in outline; **architecture/art** — mosques, geometric pattern, calligraphy, gardens; **education** — madrasas, waqf-funded institutions (SS2 waqf link), libraries in Baghdad, Cordoba and Timbuktu. Examination judgement: civilisation grew where faith encouraged seeking knowledge, endowments funded it, and translation absorbed others'' learning without fear.

| Field | Contribution in outline | Figure/example (verify) |
|---|---|---|
| Mathematics | Algebra, algorithms, numerals | Al-Khwarizmi |
| Medicine | Canon, hospitals | Ibn Sina, al-Razi |
| Optics/astronomy | Scientific method in outline | Ibn al-Haytham |
| Geography | Maps, travel accounts | Al-Idrisi, Ibn Battuta |
| Institutions | Libraries, madrasas, waqf | Bayt al-Hikmah, Timbuktu |

Summary: Umayyad administration and Abbasid Baghdad turned translation, endowment and inquiry into lasting contributions in mathematics, medicine, science and institutions.

Practice:
1. State four contributions of Islamic civilisation to learning, with examples.
2. What was Bayt al-Hikmah and why did it matter?
3. State three causes of Abbasid decline in outline.

Answers:
1. Any four rows of the table explained.
2. Baghdad translation/research institution; preserved and advanced Greek/Persian/Indian learning, basis for new work.
3. Internal division, succession struggles, luxury/weak rulers, Mongol invasion 1258 (any three).'),
(8, 'Islam and contemporary life', '["8", "Islam and contemporary life", "Apply Qur''an/Hadith ethics to peace, environment, technology", "Scenario discussion", "Chart"]'::jsonb, '- **Week 8 — Contemporary:** Peace and justice, environment (no israf), honesty online, family/social media ethics, correcting misconceptions with evidence.', 'TOPIC: Peace, environment, technology and correcting misconceptions with evidence

Meaning: Final-year learners must apply Qur''an and Hadith ethics to present life: peace and justice, care of the earth, honest use of technology, and answering misconceptions from evidence. This week is application, not new doctrine. Teach factually and peacefully; no learner pressed for personal views.

Peace and justice: Islam''s greeting is peace (salam); justice (**''adl**) is commanded even against self and kin (4:135 paraphrased; SS2 leadership link); reconciliation between people (49:9–10, SS2 link); sanctity of life — killing one soul unjustly is as killing mankind, saving one as saving mankind (5:32 paraphrased). Extremist violence therefore contradicts the sources it claims; correction is by evidence, scholars and lawful authority, never by classroom debate treating violence as an option.

Environment: humans as **khalifah** (stewards, 2:30 outline); corruption on land and sea from human hands (30:41); prohibition of **israf** (waste/extravagance) in eating, drinking and resources (7:31; 6:141 outline); water gratitude (Al-Mulk 67:30 link); planting and animal kindness as reported hadith themes (verify source/wording). Application: no waste of water/food, tree planting, clean surroundings as faith practice.

Technology and social media: honesty (**sidq**) and verification before sharing (49:6, SS2 link — verify news); guarding tongue and keyboard — backbiting (**ghibah**, 49:12 link) includes posts and forwards; privacy and dignity, no mockery (49:11 link); time as amanah; seeking beneficial knowledge; avoiding haram content and fraud (SS1 finance/riba link for online scams and gambling). Family: kindness to parents (17:23–24 outline), maintaining ties (**silat ar-rahim**).

Misconception correction method: (1) state the claim fairly; (2) give Qur''an/Hadith evidence by reference; (3) explain context; (4) conclude with the taught position. Topics in outline: Islam and peace, women''s dignity and rights (education, property, mahr — Weeks 3/5 links), science and faith (Week 7), other faiths and neighbourliness (SS1 human brotherhood link). Never mock another faith; Islamic Studies only, taught positively.

Work, wealth and honesty in contemporary life (SS1 finance link applied): earning halal income, written contracts and witnesses for debts (2:282 outline — the longest verse, on recording transactions), full measure and weight (83:1–3 outline against fraud), prohibition of riba and gambling (SS1 link) including online forms, and excellence (**ihsan**) in work as reported hadith theme (verify). Youth application: examination honesty as amanah, no cheating or impersonation; respect for teachers and parents; choosing companions carefully as reported themes teach (verify); using free time and health before they are lost as reported theme teaches (verify source). Each application answer follows the same shape: principle, reference, present-day example, conduct. Vague moralising without reference or example earns part marks only.

Summary: ''Adl, sanctity of life, stewardship without israf, verified and honest speech online, and evidence-based correction — contemporary application of the same sources.

Practice:
1. Give Qur''an evidence for peace/justice and sanctity of life.
2. State four Islamic environmental duties with references.
3. A false message is spreading online: state four duties of a Muslim before sharing.

Answers:
1. 4:135 justice; 49:9–10 reconciliation; 5:32 sanctity of life (paraphrased, references given).
2. Khalifah stewardship 2:30; no israf 7:31/6:141; water gratitude 67:30; planting/animal kindness themes verified (any four).
3. Verify (49:6), no ghibah/mockery (49:11–12), honesty, privacy/dignity, stop harm (any four).'),
(9, 'Integrated revision', '["9", "Integrated revision", "Answer across SS1–SS3 strands under time", "Question-bank sprint", "All notes"]'::jsonb, '- **Week 9 — Revision:** Whole-syllabus map, evidence-reference drills, objective sprint.', 'TOPIC: SS1–SS3 strands, evidence drills and objective mastery

Meaning: The final paper draws on all strands. Revision integrates: Qur''an themes, hadith method, aqidah, fiqh, seerah/history, tahdhib — and trains evidence-reference accuracy, the commonest mark-loser.

Whole-syllabus map:
| Strand | Must be able to do unaided |
|---|---|
| Qur''an | Al-Insan (76), Al-Hujurat (49), Al-Mulk (67) themes with references |
| Hadith | Isnad/matn, classification outline, themes without invented wording |
| Aqidah | Tawhid/shirk, six articles, qadar, akhirah |
| Fiqh | Talaq/iddah, mirath/waqf, nikah, sawm/hajj — outline, school differences noted |
| History | Khulafa'', West Africa, Seerah Makkah/Madinah, civilisation |
| Tahdhib | Ukhuwwah, finance ethics, tazkiyah, leadership, contemporary application |

Evidence drill: for twenty common points, learners write reference only (surah:verse or collection theme), then verify in mushaf/textbook. Any reference they cannot verify is removed from their answer bank — an unverified reference is worse than none. Objective sprint: mixed strands under time, error log by strand, re-drill weakest strand.

Answer shape rehearsal: define term -> evidence by reference -> explain -> apply -> conclude. Two-minute plans before timed essays: points, references, application, judgement.

Summary: Integration plus verified evidence. Remove unverifiable references; drill weakest strand; rehearse the five-step answer shape.

Practice:
1. Evidence drill: references for ten set points, verified.
2. Objective sprint: 30 mixed questions, error log by strand.
3. Timed plan: two essay questions, two minutes each.

Answers:
1. Verified references only retained.
2. Score plus weakest strand and correction plan.
3. Plans show points, references, application, judgement.'),
(10, 'Mock examination', '["10", "Mock examination", "Write timed mock; self-mark against scheme", "Timed mock; marking", "Practice paper below"]'::jsonb, '- **Week 10 — Mock:** Timed original mock, marking scheme, technique. No new topic.', 'TOPIC: Timed original mock, marking scheme and technique

Meaning: No new topic. Original class mock in WAEC/NECO style — confirm official paper structure, prescribed portions and timing for the candidates'' year separately. Mark in class against the scheme.

Mock paper (class rehearsal, 2 hours, 100 marks). Answer FIVE questions, at least one from each section. 20 marks each.
**Section A — Qur''an, Hadith, Aqidah:**
Q1. (a) Explain three themes of Surah Al-Mulk with verse references. (b) State two lessons of Al-Mulk for daily life. (c) Why must hadith wording be verified before quoting?
Q2. (a) List the six articles of iman. (b) Explain qadar and human responsibility. (c) State three effects of belief in akhirah.
**Section B — Fiqh:**
Q3. (a) Explain the purpose of nikah with Qur''an references. (b) State four elements of the marriage contract in outline. (c) Give three mutual rights of spouses.
Q4. (a) State the purpose of sawm with a reference. (b) Outline hajj rites in sequence. (c) Give three wisdoms of hajj.
**Section C — History and contemporary life:**
Q5. (a) Outline four events of the Makkah period. (b) State three features of the Charter of Madinah. (c) Give three themes of the Farewell Sermon.
Q6. (a) State four contributions of Islamic civilisation to learning. (b) Give Qur''an evidence for sanctity of life and justice. (c) State four duties of a Muslim using social media.

Marking scheme (per 20): accurate content 10, Qur''an/Hadith evidence by verified reference 5, explanation/application/judgement 5. Invented hadith wording/numbers penalised; paraphrase presented as exact quotation penalised. Expected lines: Q1 sovereignty/test/provision/gratitude; verification protects the Sunnah. Q2 six articles; decree plus accountability; honesty/justice/preparation. Q3 30:21/4:21; ijab/qabul, wali (difference noted), witnesses, mahr; ma''ruf rights. Q4 taqwa 2:183; rite sequence; unity/equality/remembrance/sacrifice. Q5 sequence accuracy; charter rights/duties; farewell themes. Q6 table contributions; 5:32/4:135; verify/no ghibah/honesty/privacy.

Examination technique: (1) define the Arabic term first; (2) evidence by reference, paraphrase honestly, never invent wording or numbers; (3) fiqh answers note school differences in outline and give the taught position; (4) seerah answers keep sequence and lesson together; (5) application earns the final marks — always end with conduct; (6) objective: watch negatives, eliminate, never blank; (7) budget time by marks, attempt every required question.

Final-week discipline: learners revise from their verified reference notebook, the whole-syllabus map and their objective error log, not from unverified quotations remembered under pressure. Each learner names their weakest strand, completes one timed answer plan for it with references checked in the mushaf or approved textbook, and removes any reference they cannot verify. In the examination hall, every answer defines its term, cites evidence honestly by reference, explains, applies to conduct and concludes; fiqh answers note school differences in outline, seerah answers keep sequence and lesson together, and no hadith wording or number is invented. Calm, verified accuracy will always outscore hurried length in this subject.

End of SS3 Second Term Islamic Studies source. Teacher verification flags are at the head of this file; verify references, fiqh positions, chronology and prescribed portions against the mushaf, approved textbook and official syllabus before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'financial-accounting', 'Financial Accounting', 'business', 12, true, '["Week", "Topic", "Key content", "WAEC/NECO final standard"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal, the school''s approved state scheme and the current WAEC/NECO syllabus before printing; do not label this \"the NERDC scheme\" until seen. Move whole weeks to match the approved scheme.\n2. **Ceiling flag — Week 8:** club/society income-and-expenditure and co-operative appropriation are taught in full as they are the examinable core in most WAEC/NECO treatments; **simple government/public-sector accounts are within WAEC scope** and are taught here to vote-book/commitment-control level (approved estimate, expenditure, commitments, balance available) as the simple-accounts core. Advanced government accounting (consolidated revenue fund, treasury returns, IPSAS presentation) is beyond the ceiling assumed here — confirm depth against the current syllabus and do not examine the advanced material unless listed. Likewise cash-flow statement (Week 7) is indirect-method outline to IAS 7 headings — **Hermes review flag: WAEC cash-flow coverage has been identified as Ghana-only in syllabus material; do not claim it as a Nigerian WAEC requirement.** Teach it as NECO/school-scheme or enrichment only where the current applicable syllabus lists it, and verify before examining.\n3. **Terminology:** WAEC/NECO still use trading account, profit and loss account, appropriation account, balance sheet, stock/debtors/creditors; modern texts say income statement, statement of financial position, inventory, receivables/payables. Both are given. Nigerian company references are to CAMA 2020 in outline only; verify before printing. Tax, dividend and interest rates below are exam assumptions stated in each question, not current rates.\n4. Term assumption: 10 teaching weeks; midterm/examination weeks sit outside. Week 9 is integrated revision, Week 10 an original timed mock with answers, marking guide and technique. No new topic after Week 8."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Branch accounts', '["1", "Branch accounts", "Goods at cost, branch account, branch trading/P&L, debtors, stock reserve in outline", "Branch profit; branch account balancing"]'::jsonb, '- **Week 1 — Branch:** Dependent branch vs independent branch; goods invoiced at cost (full) and at selling price with stock reserve (outline); branch account in head-office books; branch trading and profit & loss account; branch debtors control; remittances; proving branch profit two ways.', 'TOPIC: Dependent branch — goods at cost; branch profit proved two ways

A **branch** is an outlet of the same business in another place; a **dependent branch** keeps no full double entry — head office (HO) keeps the branch account. HO sends goods, pays major expenses, and the branch remits cash takings. Two questions must both be answered: (i) what profit did the branch make (branch trading and profit & loss account), and (ii) does the branch account in HO books balance with closing branch assets (the control proof)? If goods are invoiced **at cost**, branch gross profit is real. If invoiced **above cost** (at selling price), HO must hold a **stock reserve** for unrealised profit in closing branch stock — outline at the end of this week; examine the cost method in full first.

Worked example — Ade Stores, Ibadan branch, year ended 31 Dec (₦''000). Opening: stock 80, debtors 50, cash 20, fittings (net) 50. Goods sent by HO 480, returns to HO 32. Sales: cash 420, credit 180. Receipts from debtors 160, discount allowed 6, bad debts 4. Closing stock 96. Expenses: rent 60 and salaries 45 paid by HO; general expenses 15 paid from branch cash; depreciation of branch fittings 10. Remittance to HO 570.

First the branch debtors control (SS2 skill, now inside branch): opening 50 + credit sales 180 − receipts 160 − discount 6 − bad debts 4 = **closing debtors 60**. Check: 50+180 = 230; 160+6+4+60 = 230. ✓ Branch cash: opening 20 + cash sales 420 + receipts 160 − general expenses 15 − remittance 570 = **closing cash 15** ✓. Fittings: 50 − depreciation 10 = **40** ✓.

| Branch Trading and Profit & Loss Account — Dr | ₦''000 | Branch Trading and Profit & Loss Account — Cr | ₦''000 |
|---|---:|---|---:|
| Opening stock | 80 | Sales (cash 420 + credit 180) | 600 |
| Goods from HO (480 − returns 32) | 448 | Closing stock | 96 |
| Gross profit c/d | 168 | | |
| **Total** | **696** | **Total** | **696** |
| Rent | 60 | Gross profit b/d | 168 |
| Salaries | 45 | | |
| General expenses | 15 | | |
| Depreciation | 10 | | |
| Discount allowed | 6 | | |
| Bad debts | 4 | | |
| Net profit | 28 | | |
| **Total** | **168** | **Total** | **168** |

Check: cost of sales = 80 + 448 − 96 = 432; gross profit = 600 − 432 = 168 ✓. Expenses = 60+45+15+10+6+4 = 140; net profit = 168 − 140 = **28** ✓.

| Branch Account (in HO books) — Dr | ₦''000 | Branch Account (in HO books) — Cr | ₦''000 |
|---|---:|---|---:|
| Balance b/d (stock 80 + debtors 50 + cash 20 + fittings 50) | 200 | Returns to HO | 32 |
| Goods sent to branch | 480 | Remittance from branch | 570 |
| Expenses paid by HO (rent 60 + salaries 45) | 105 | Balance c/d (stock 96 + debtors 60 + cash 15 + fittings 40) | 211 |
| Net profit (to HO P&L) | 28 | | |
| **Total** | **813** | **Total** | **813** |
| Balance b/d | 211 | | |

Check: Dr 200+480+105+28 = 813; Cr 32+570+211 = 813 ✓ **balances**. Discount, bad debts, depreciation and branch-paid general expenses do not appear again in the branch account — they are already inside net profit 28 and inside the closing cash/fittings/debtors figures. If a branch account does not balance, an asset or expense has been omitted; never force it with a suspense figure.

**Goods at selling price (outline):** if HO invoices at cost plus 25% (mark-up 25% = margin 20% of invoice price), closing stock at invoice price contains 20% unrealised profit; HO debits branch adjustment / credits stock reserve for that 20%, and releases last year''s reserve. Branch gross profit at invoice prices must be adjusted by the movement in reserve before it is real profit. Examine only if the approved scheme lists it; the cost method above is the core.

Summary: Branch profit comes from the branch trading/P&L; the branch account proves it against assets, goods, expenses and remittances. Include every branch asset (fittings too) or the account will not balance.

Practice: 1. Opening stock 60, goods sent 360, returns 20, closing stock 80, sales 480, expenses 95. Find gross and net profit. 2. State two differences between a dependent branch and a subsidiary company. 3. Why must depreciation appear in both the branch P&L and, through fittings, the branch account proof?
Answers: 1. COS = 60+340−80 = 320; GP = 160; net = 65. ✓ 2. Branch is same legal entity, HO controls records/cash; subsidiary is separate legal person with own accounts/shareholders. 3. P&L charges the using-up of the asset; the branch account closing balance must carry fittings at reduced value, otherwise assets are overstated by the depreciation.'),
(2, 'Consignment accounts', '["2", "Consignment accounts", "Consignor/consignee, expenses, commission, unsold stock valuation, account sales", "Consignment profit; amount due"]'::jsonb, '- **Week 2 — Consignment:** Meaning vs sale; pro forma invoice, account sales; consignor expenses capitalised into stock, consignee selling expenses not; ordinary and del credere commission; valuation of unsold stock; consignee personal account and remittance.', 'TOPIC: Goods sent to an agent to sell; commission; unsold stock

In a **consignment**, the **consignor** sends goods to a **consignee** (agent) who sells them on the consignor''s behalf. Ownership stays with the consignor until sale — this is not a sale to the consignee, so no sale is recorded on despatch. The consignee renders an **account sales** showing sales, expenses deducted, commission and balance remitted. Commission may be **ordinary** (% of sales) and **del credere** (extra %, in return for guaranteeing debtors pay — bad debts then fall on the consignee).

Worked example — Bello Textiles consigns goods costing ₦400,000 to an agent in Kano. Consignor pays freight ₦30,000 and insurance ₦10,000. Agent pays landing charges ₦15,000 and selling expenses ₦20,000, sells 80% of the goods for ₦560,000, charges 5% commission on sales, and had earlier paid an advance of ₦200,000. Figures ₦''000.

Unsold stock valuation — the WAEC trap: stock is valued at cost **plus a proportion of expenses incurred to bring it to its present location and condition** (consignor freight/insurance and consignee landing charges), but **not** selling expenses. Unsold cost = 20% × 400 = 80; proportionate expenses = 20% × (30+10+15) = 11; **closing stock = 91**. ✓ Commission = 5% × 560 = 28.

| Consignment Account — Dr | ₦''000 | Consignment Account — Cr | ₦''000 |
|---|---:|---|---:|
| Goods sent on consignment | 400 | Sales by consignee | 560 |
| Freight and insurance (consignor) | 40 | Closing stock (80 + 11) | 91 |
| Landing charges (consignee) | 15 | | |
| Selling expenses (consignee) | 20 | | |
| Commission (5% of 560) | 28 | | |
| Profit on consignment | 148 | | |
| **Total** | **651** | **Total** | **651** |

Check: Cr 560+91 = 651; Dr before profit 400+40+15+20+28 = 503; profit = 651−503 = **148** ✓.

| Consignee Personal Account — Dr | ₦''000 | Consignee Personal Account — Cr | ₦''000 |
|---|---:|---|---:|
| Sales proceeds | 560 | Advance received | 200 |
| | | Landing charges | 15 |
| | | Selling expenses | 20 |
| | | Commission | 28 |
| | | Bank (balance remitted) | 297 |
| **Total** | **560** | **Total** | **560** |

Check: amount due = 560 − 15 − 20 − 28 − 200 = **297** ✓. Note the mirror: every consignee expense/commission is a debit in consignment account and a credit in consignee account. Goods sent account is credited 400 and closed to trading account (goods sent are not a sale; unsold stock 91 appears as a current asset, and the 400 is deducted in arriving at cost of sales in HO trading account).

Summary: Consignment profit = sales + closing stock (cost + proportionate non-selling expenses) − goods, all expenses and commission. Account sales proves the remittance.

Practice: Goods cost 250, consignor expenses 20, consignee landing 10, selling 12, sales 340 (75% sold), commission 4%. Find closing stock, profit, amount due (no advance).
Answers: Unsold cost 62.5; proportionate expenses 25%×30 = 7.5; stock = 70. Commission 13.6. Profit = 340+70 − (250+20+10+12+13.6) = 410 − 305.6 = **104.4**. Due = 340−10−12−13.6 = **304.4** (₦''000). ✓'),
(3, 'Joint venture accounts', '["3", "Joint venture accounts", "Memorandum JV account, personal accounts, stock taken over, settlement", "JV profit share; cash settlement proof"]'::jsonb, '- **Week 3 — Joint venture:** Meaning vs partnership; separate-books and memorandum methods; contributions in cash and goods; expenses paid personally; unsold stock taken by a venturer; profit sharing; cash settlement proof.', 'TOPIC: A temporary partnership for one venture; memorandum method

A **joint venture** is a temporary association of two or more persons for a specific undertaking (e.g. buying and reselling one consignment, one contract), sharing profit in an agreed ratio. Unlike a partnership it ends with the venture and usually has no firm name. Each venturer keeps a personal account; the **memorandum joint venture account** (in one venturer''s books, or a separate set) collects all costs and proceeds to find profit.

Worked example — Ada and Bola venture to trade in building materials, profits Ada 60%, Bola 40% (₦''000). Ada contributes goods 300 and cash 100; Bola contributes cash 200. Cash purchases 350. Expenses paid personally: Ada 40, Bola 30. Sales 900. Unsold stock taken over by Bola at 60.

| Memorandum Joint Venture Account — Dr | ₦''000 | Memorandum Joint Venture Account — Cr | ₦''000 |
|---|---:|---|---:|
| Goods contributed by Ada | 300 | Sales | 900 |
| Cash purchases | 350 | Stock taken by Bola | 60 |
| Expenses (Ada 40 + Bola 30) | 70 | | |
| Profit: Ada 60% 144; Bola 40% 96 | 240 | | |
| **Total** | **960** | **Total** | **960** |

Check: proceeds 960 − costs 720 = profit **240**; shares 144 + 96 = 240 ✓.

| Ada Personal Account — Dr | ₦''000 | Ada Personal Account — Cr | ₦''000 |
|---|---:|---|---:|
| Cash received in settlement | 584 | Goods contributed | 300 |
| | | Cash contributed | 100 |
| | | Expenses paid | 40 |
| | | Share of profit | 144 |
| **Total** | **584** | **Total** | **584** |

| Bola Personal Account — Dr | ₦''000 | Bola Personal Account — Cr | ₦''000 |
|---|---:|---|---:|
| Stock taken over | 60 | Cash contributed | 200 |
| Cash received in settlement | 266 | Expenses paid | 30 |
| | | Share of profit | 96 |
| **Total** | **326** | **Total** | **326** |

Cash proof: cash in = Ada 100 + Bola 200 + sales 900 = 1,200; cash out = purchases 350 + Ada 584 + Bola 266 = 1,200 ✓ **balances to nil** — the venture cash is fully distributed. This proof is compulsory: if settlement figures do not exhaust the cash, profit or a contribution is wrong.

Summary: JV account finds profit; personal accounts find settlement; cash account proves both. Stock taken over is a debit to that venturer, not cash.

Practice: X and Y share equally. X contributes cash 150, Y goods 200. Purchases 100 cash, expenses X 20, sales 560, no closing stock. Find profit and settlements.
Answers: Costs 200+100+20 = 320; profit 240; each 120. X due 150+20+120 = 290 cash. Y due 200+120 = 320 cash. Cash proof: in 150+560 = 710; out 100+290+320 = 710 ✓.'),
(4, 'Hire purchase', '["4", "Hire purchase", "Cash price, interest apportionment (sum of digits), asset and HP creditor accounts, depreciation", "Interest per year; balances each year"]'::jsonb, '- **Week 4 — Hire purchase:** Cash price vs hire-purchase price; deposit and instalments; total interest and sum-of-the-digits apportionment; asset account at cash price, depreciation, hire-purchase creditor account; default/repossession in outline; instalment sale contrast.', 'TOPIC: Cash price, interest apportionment, asset and creditor accounts

Under **hire purchase**, the buyer (hirer) pays a deposit and instalments, uses the asset at once, but ownership passes only with the final instalment; the seller can repossess on default. Accounting rule: capitalise the asset at **cash price** (never hire-purchase price), charge depreciation on cash price, and treat the excess of instalments over cash price as **interest** spread over the term. In an **instalment sale** ownership passes immediately — contrast in one line in theory answers.

Worked example (₦''000): machine cash price 900; deposit 180; four annual instalments of 216. Total paid = 180 + 864 = 1,044; total interest = 1,044 − 900 = **144**. Apportion by **sum of the digits**: weights 4+3+2+1 = 10 (most interest early, when most is owed). Year 1: 4/10×144 = 57.6; Year 2: 43.2; Year 3: 28.8; Year 4: 14.4. Sum = 144 ✓. Depreciation 20% reducing balance on cash price: NBV 900 → 720 → 576 → 460.8 → 368.64 ✓.

| Hire-Purchase Creditor Account — Dr | ₦''000 | Hire-Purchase Creditor Account — Cr | ₦''000 |
|---|---:|---|---:|
| Deposit (bank) | 180 | Machine at cash price | 900 |
| Instalment Year 1 | 216 | Interest Year 1 | 57.6 |
| Balance c/d (end Year 1) | 561.6 | | |
| **Total Year 1** | **957.6** | **Total Year 1** | **957.6** |
| Instalment Year 2 | 216 | Balance b/d | 561.6 |
| Balance c/d (end Year 2) | 388.8 | Interest Year 2 | 43.2 |
| **Total Year 2** | **604.8** | **Total Year 2** | **604.8** |
| Instalment Year 3 | 216 | Balance b/d | 388.8 |
| Balance c/d (end Year 3) | 201.6 | Interest Year 3 | 28.8 |
| **Total Year 3** | **417.6** | **Total Year 3** | **417.6** |
| Instalment Year 4 | 216 | Balance b/d | 201.6 |
| | | Interest Year 4 | 14.4 |
| **Total Year 4** | **216** | **Total Year 4** | **216** |

Check each closing balance: 720 owed after deposit; +57.6−216 = 561.6; +43.2−216 = 388.8; +28.8−216 = 201.6; +14.4−216 = **0** ✓. Asset account: Dr machine 900; Cr depreciation 180 (Yr1), 144 (Yr2), 115.2 (Yr3), 92.16 (Yr4); NBV as above. P&L each year bears depreciation **plus** that year''s interest (Yr1: 180+57.6 = 237.6). Balance sheet: asset at NBV; HP creditor split current (next instalment''s capital element) and non-current in outline.

**Default/repossession (outline):** on repossession, close asset NBV and creditor balance to a repossession account; difference is profit/loss on repossession. Examine only if listed in the approved scheme.

Summary: Cash price to asset account; interest spread by sum of digits (or actuarial where stated); creditor account must run to exactly nil.

Practice: Cash price 600, deposit 120, three instalments of 184. Find total interest, yearly interest (sum of digits), creditor balance after Year 1.
Answers: Total paid 120+552 = 672; interest 72. Weights 3+2+1 = 6: Yr1 36, Yr2 24, Yr3 12 (sum 72 ✓). Owed after deposit 480; +36−184 = **332** after Year 1.'),
(5, 'Bills of exchange', '["5", "Bills of exchange", "Drawer/drawee/payee, acceptance, discounting, endorsement, dishonour, renewal, retirement", "Ledger entries both parties"]'::jsonb, '- **Week 5 — Bills of exchange:** Parties and terms (tenor, maturity, days of grace in outline); bills receivable/payable accounts; discounting and discount charge; endorsement; dishonour and noting charges; renewal with interest; retirement under rebate.', 'TOPIC: Acceptance, discounting, endorsement, dishonour, renewal

A **bill of exchange** is a written unconditional order by the **drawer** (creditor) to the **drawee** (debtor) to pay a stated sum to the **payee** at a stated future date (**tenor**). On **acceptance** the drawee signs and becomes **acceptor**, primarily liable. The drawer records **bills receivable**; the acceptor records **bills payable**. A bill may be held to maturity, **discounted** at a bank (bank deducts discount for the unexpired period; drawer remains contingently liable), or **endorsed** to a creditor in settlement.

Worked example (₦''000): Chidi sells goods 240 to Ngozi on credit; Ngozi accepts a 3-month bill for 240. Chidi discounts it at 12% per annum. Discount = 240 × 12% × 3/12 = **7.2**; proceeds = **232.8** ✓.

| Chidi (drawer) — Bills Receivable Account Dr | ₦''000 | Bills Receivable Account Cr | ₦''000 |
|---|---:|---|---:|
| Ngozi (acceptance received) | 240 | Bank (discounted: 232.8 + discount 7.2) | 240 |
| **Total** | **240** | **Total** | **240** |

Entries in words (show as journal in the exam): Chidi Dr bills receivable 240 / Cr Ngozi 240 on acceptance; on discounting Dr bank 232.8, Dr discount charges (P&L) 7.2 / Cr bills receivable 240. Ngozi Dr Chidi 240 / Cr bills payable 240 on acceptance; at maturity Dr bills payable 240 / Cr bank 240.

**Dishonour:** if Ngozi fails to pay at maturity and noting charges are 5, the bank debits Chidi 245 (240+5). Chidi: Dr Ngozi 245 / Cr bank 245 — the debt revives in full plus charges; discount already charged stays in P&L. Ngozi: Dr bills payable 240, Dr noting charges 5 / Cr Chidi 245. Check both sides 245 ✓.

**Renewal:** instead of paying, Ngozi asks for a new 2-month bill and pays interest at 12% p.a. on 240 for 2 months = 240×12%×2/12 = **4.8** in cash, new bill 240. Chidi: Dr bank 4.8 / Cr interest received 4.8; Dr bills receivable (new) 240 / Cr Ngozi 240, having first reversed the old bill Dr Ngozi 240 / Cr bills receivable 240. **Retirement** is early payment by the acceptor under **rebate** (discount allowed for early settlement) — mirror of discounting. **Endorsement:** Chidi endorses a bill to his creditor: Dr creditor / Cr bills receivable; if later dishonoured, the holder claims back through the chain of endorsers.

Summary: Acceptance swaps personal debt for bill debt; discount is a finance charge, not a reduction of sales; dishonour revives the personal debt plus charges.

Practice: Bill 180, 4 months, discounted at 15% p.a. after 1 month (3 months unexpired). Find discount and proceeds. State entries on dishonour with noting charges 3.
Answers: Discount = 180×15%×3/12 = **6.75**; proceeds **173.25** ✓. Dishonour: Dr drawee 183 / Cr bank 183.'),
(6, 'Company final accounts in full', '["6", "Company final accounts in full", "Income statement, appropriation, reserves, dividends, tax provision, SFP, statement of changes in equity outline", "Full final accounts that balance"]'::jsonb, '- **Week 6 — Company final accounts:** From trial balance to income statement, appropriation (tax, dividends proposed/paid, transfers to reserves), retained earnings, statement of financial position; debenture interest; share premium; prior-year adjustments in outline.', 'TOPIC: Income statement, appropriation, statement of financial position

SS2 introduced share issues and company final accounts in outline. SS3 standard is the complete set from a trial balance, with adjustments: closing stock, depreciation, accrued/prepaid expenses (SS1), debenture interest accrued, tax provision, proposed dividend, transfers to reserves. Order of work: (1) income statement to profit before tax; (2) tax charge to profit after tax; (3) appropriation — dividends and reserve transfers, retained earnings carried forward; (4) statement of financial position, which must balance with retained earnings from (3). Proposed dividend is a current liability (in WAEC presentation); dividend paid during the year is an appropriation, never an expense. Debenture interest is a finance cost **before** profit before tax; ordinary dividend is **after** tax. That distinction earns marks every year.

Worked example — Sahel Foods Plc, year ended 31 Dec (₦''000). Revenue 2,400; opening stock 180; purchases 1,450; closing stock 210; other income 20; distribution costs 260; administrative expenses 340; depreciation 120; 10% debentures 400 (interest 40, charged here and **paid** during the year, so no interest payable remains at year end); tax charge for the year 60; retained earnings b/f 90; ordinary dividend proposed 60; transfer to general reserve 50 (general reserve b/f 60). Share capital: 800,000 ordinary shares of ₦1 = 800; share premium 80. Plant cost 1,800, accumulated depreciation 520. Debtors 280, bank 80, creditors 180.

| Income Statement and Appropriation — Dr | ₦''000 | Income Statement and Appropriation — Cr | ₦''000 |
|---|---:|---|---:|
| Cost of sales (180 + 1,450 − 210) | 1,420 | Revenue | 2,400 |
| Gross profit c/d | 980 | | |
| **Total** | **2,400** | **Total** | **2,400** |
| Distribution costs | 260 | Gross profit b/d | 980 |
| Administrative expenses | 340 | Other income | 20 |
| Depreciation | 120 | | |
| Debenture interest (10% of 400) | 40 | | |
| Profit before tax c/d | 240 | | |
| **Total** | **1,000** | **Total** | **1,000** |
| Tax charge | 60 | Profit before tax b/d | 240 |
| Profit after tax c/d | 180 | | |
| **Total** | **240** | **Total** | **240** |
| Ordinary dividend proposed | 60 | Retained earnings b/f | 90 |
| Transfer to general reserve | 50 | Profit after tax b/d | 180 |
| Retained earnings c/d | 160 | | |
| **Total** | **270** | **Total** | **270** |
| | | Retained earnings b/d | 160 |

Checks: COS 1,420, GP 980 ✓; PBT = 980+20−260−340−120−40 = 240 ✓; PAT = 180 ✓; retained c/d = 90+180−60−50 = 160 ✓.

| Statement of Financial Position | ₦''000 | ₦''000 |
|---|---:|---:|
| Plant at cost | 1,800 | |
| Less accumulated depreciation | (520) | 1,280 |
| Stock | 210 | |
| Debtors | 280 | |
| Bank | 80 | |
| Current assets | | 570 |
| **Total assets** | | **1,850** |
| Ordinary share capital | 800 | |
| Share premium | 80 | |
| General reserve (60 + 50) | 110 | |
| Retained earnings | 160 | |
| Total equity | | 1,150 |
| 10% debentures (non-current) | | 400 |
| Creditors | 180 | |
| Tax payable | 60 | |
| Dividend payable | 60 | |
| Current liabilities | | 300 |
| **Total equity and liabilities** | | **1,850** |

Check: assets 1,280+570 = 1,850; equity and liabilities 1,150+400+300 = 1,850 ✓ **balances**. Note: debenture interest 40 was paid during the year (consistent with Week 7 interest paid 40), so no interest payable appears in current liabilities and bank 80 is after that payment. If a question states interest is unpaid, add interest payable to current liabilities and bank will be correspondingly higher — both sides rise equally and still balance; state the assumption. **Statement of changes in equity (outline):** opening equity + profit after tax − dividends + share issues = closing equity; it must agree with total equity above.

Summary: Interest before tax, dividend after tax; appropriation decides retained earnings; SFP proves the whole set.

Practice: Revenue 1,800, COS 1,080, expenses 420, debenture interest 30, tax 70, retained b/f 50, dividend 80, reserve transfer 40. Find PBT, PAT, retained c/d.
Answers: GP 720; PBT = 720−420−30 = 270; PAT = 200; retained = 50+200−80−40 = **130** ✓.'),
(7, 'Ratio analysis and cash flow', '["7", "Ratio analysis and cash flow", "Profitability, liquidity, efficiency, gearing, investor ratios; indirect cash-flow statement", "Interpretation, not just calculation"]'::jsonb, '- **Week 7 — Ratios and cash flow:** Gross/net margin, ROCE, ROE, current/quick ratios, stock turnover, debtor/creditor days, gearing, EPS, DPS, dividend cover/yield, P/E; limitations; indirect cash-flow statement (operating/investing/financing) reconciled to bank movement.', 'TOPIC: Interpretation; indirect cash flow reconciled to bank

A ratio without interpretation earns half marks. Always: formula, figure, meaning, comparison (prior year/industry), limitation. Using Sahel Foods Plc (Week 6, ₦''000):

| Ratio | Formula | Working | Result | Reading |
|---|---|---|---|---|
| Gross margin | GP/Revenue×100 | 980/2,400×100 | 40.8% | Pricing/cost control |
| Net margin | PAT/Revenue×100 | 180/2,400×100 | 7.5% | After all costs and tax |
| ROCE | PBIT/Capital employed×100 | (240+40)/(1,150+400)×100 | 18.1% | Return on long-term funds |
| ROE | PAT/Equity×100 | 180/1,150×100 | 15.7% | Return to shareholders |
| Current ratio | CA/CL | 570/300 | 1.90:1 | Liquidity; 2:1 is a guide, not a law |
| Quick ratio | (CA−stock)/CL | 360/300 | 1.20:1 | Liquidity without stock |
| Stock turnover | COS/Average stock | 1,420/195 | 7.28 times | Stock held ≈ 50 days (365/7.28) |
| Debtor days | Debtors/Revenue×365 | 280/2,400×365 | 42.6 days | Credit control |
| Creditor days | Creditors/Purchases×365 | 180/1,450×365 | 45.3 days | Paying suppliers slower than collecting — cash-flow help, supplier risk |
| Gearing | Long-term debt/Capital employed×100 | 400/1,550×100 | 25.8% | Moderate; interest must be paid in bad years too |
| EPS | PAT/Shares | ₦180,000/800,000 | 22.5k | Earnings per ₦1 share |
| DPS | Dividend/Shares | ₦60,000/800,000 | 7.5k | Dividend cover = 22.5/7.5 = 3 times |
| Dividend yield | DPS/Market price×100 | 7.5k/150k×100 (price ₦1.50) | 5.0% | P/E = 150/22.5 = 6.67 |

All Python-verified; rounding stated. Limitations: historic cost, inflation, different accounting policies, one-year snapshot, window dressing at year end, ratios show *what* not *why*.

**Cash-flow statement (indirect method, outline):** profit is not cash. Start with profit before tax, add back non-cash depreciation and finance cost, adjust for working-capital movements, deduct interest and tax **paid** → operating cash flow; then investing (asset purchases/sales) and financing (share/debenture issues, dividends paid); net movement reconciles opening to closing bank. Worked example (Sahel, ₦''000, assumed movements): PBT 240 + depreciation 120 + finance cost 40 − stock increase 30 − debtors increase 40 + creditors increase 20 = 350 cash from operations; interest paid 40 and tax paid 50 → **net operating cash 260**. Investing: plant purchased (300). Financing: debentures issued 100, dividend paid (40) → +60. Net movement = 260−300+60 = **+20**; opening bank 60 → closing bank **80**, agreeing with Week 6 SFP ✓. If closing bank does not agree, the statement is wrong — that reconciliation is the proof.

Summary: Calculate, interpret, compare, caveat. Cash flow explains why a profitable company can still run out of cash.

Practice: CA 450, stock 150, CL 250, revenue 2,000, GP 700, PAT 120. Find current ratio, quick ratio, gross and net margins.
Answers: 1.80:1; 1.20:1; 35.0%; 6.0% ✓.'),
(8, 'Club, co-operative and public sector', '["8", "Club, co-operative and public sector", "Receipts & payments vs income & expenditure, accumulated fund, bar account; co-operative appropriation; vote control outline", "Surplus/deficit; appropriation; ceiling flag"]'::jsonb, '- **Week 8 — Not-for-profit, co-operative, public sector:** Receipts & payments vs income & expenditure; accumulated fund; subscriptions adjustments; bar/trading activity of a club; co-operative surplus appropriation (reserve, education fund, dividend, patronage refund); public-sector vote control in outline only — see Flag 2.', 'TOPIC: Income & expenditure; co-operative appropriation; vote control (outline)

**Clubs/societies** do not trade for profit: they earn a **surplus** (or deficit), and members'' funds are the **accumulated fund** (opening assets − liabilities). **Receipts and payments account** is a summary of the cash book — cash in/out, capital and revenue mixed, opening/closing bank balances. **Income and expenditure account** is the club''s profit & loss account — revenue income earned and expenditure incurred for the year, accruals basis, capital items excluded (equipment is capitalised, depreciation charged). Subscriptions must be adjusted: income = received + arrears at end − arrears at start − advance at end + advance at start.

Worked example — Unity Social Club, year ended 31 Dec (₦''000). Subscriptions received 320; arrears b/f 15, arrears c/f 25; advance b/f 5, advance c/f 10. Donations 50, entrance fees 20 (revenue treatment stated). Bar: sales 180, opening stock 20, purchases 110, closing stock 30, bar wages 30. Rent 120, general wages 60 (total wages 90 less bar 30), general expenses 35, depreciation 10. Receipts & payments: opening bank 40; receipts subscriptions 320 + donations 50 + entrance 20 + bar sales 180 = 570; payments rent 120 + wages 90 + bar purchases 110 + equipment 80 + general 35 = 435; closing bank = 40+570−435 = **175** ✓.

Subscriptions income = 320+25−15−10+5 = **325** ✓. Bar profit = 180 − (20+110−30) − 30 = 180−100−30 = **50** ✓.

| Income and Expenditure Account — Dr | ₦''000 | Income and Expenditure Account — Cr | ₦''000 |
|---|---:|---|---:|
| Rent | 120 | Subscriptions (adjusted) | 325 |
| General wages | 60 | Donations | 50 |
| General expenses | 35 | Entrance fees | 20 |
| Depreciation | 10 | Bar profit | 50 |
| Surplus for the year | 220 | | |
| **Total** | **445** | **Total** | **445** |

Check: income 445 − expenditure 225 = surplus **220** ✓, added to accumulated fund. Equipment 80 does **not** appear above (capital); only its depreciation 10 does. That exclusion is the favourite trap.

**Co-operative societies:** surplus is appropriated by rule — statutory reserve fund, education fund, dividend on shares, patronage refund (rebate to members in proportion to purchases), balance retained. Example: surplus 300 appropriated reserve 25% 75, education 5% 15, dividend on shares 80, patronage refund 100, retained 30. Check: 75+15+80+100+30 = 300 ✓. Percentages/rates are as stated in the question/bylaws — do not quote them as law without checking.

**Public sector — simple government accounts (Flag 2):** government spends only what the legislature approves. **Vote control:** approved estimate 1,200; expenditure to date 1,050; balance of vote = 150; commitments entered but not yet paid 80; **balance available for new commitments = 70** ✓. Teach accountability, audit and the rule "no approval, no spending"; advanced government final accounts are beyond the ceiling assumed here — confirm syllabus depth before examining beyond simple accounts.

Summary: Club surplus on accruals basis; co-operative surplus appropriated by rule; public money controlled by approved vote.

Practice: Subscriptions received 200, arrears b/f 10 c/f 18, advance b/f 6 c/f 4. Find subscriptions income. Co-operative surplus 240: reserve 25%, education 5%, dividend 60, patronage 70, retained = ?
Answers: 200+18−10−4+6 = **210** ✓. Reserve 60, education 12; retained = 240−60−12−60−70 = **38** ✓.'),
(9, 'Integrated revision', '["9", "Integrated revision", "Linked cross-topic drills, error clinic, timed sections", "Whole-syllabus integration"]'::jsonb, '- **Week 9 — Integrated revision:** No new topic. Cross-topic sets (branch + control, consignment + stock, company + ratios + cash flow), common-error clinic, timed objective and theory sections.', 'TOPIC: No new topic — cross-topic sets and error clinic

Work these as timed sections (suggested 35 minutes each), then mark against the checks. **Set A (branch + control):** redo Week 1 with sales cash 500, credit 200, receipts 190, discount 5, bad debts 5, opening debtors 60 — closing debtors = 60+200−190−5−5 = 60 ✓; state what happens to branch profit if closing stock is overvalued by 10 (gross and net profit both overstated by 10; branch account closing balance overstated by 10). **Set B (consignment + stock):** Week 2 with only 60% sold — unsold cost 160, proportionate expenses 40%×55 = 22, stock 182; explain why selling expenses stay out. **Set C (company + ratios + cash flow):** from Week 6/7 figures, write five interpreted ratios and prove closing bank from the cash-flow statement (80). **Set D (hire purchase + bills):** Week 4 creditor balance after Year 2 (388.8) and Week 5 discount (7.2) from memory, then check.

Error clinic — the ten that cost most marks: (1) consignment stock including selling expenses; (2) hire-purchase asset at HP price; (3) dividend as expense before tax; (4) debenture interest in appropriation; (5) club equipment in income & expenditure; (6) subscriptions unadjusted; (7) branch account missing fittings/cash; (8) JV stock taken over treated as cash; (9) bill dishonour forgetting noting charges; (10) ratio with no interpretation or wrong denominator (creditor days on revenue instead of purchases). For each, write the correct rule in one line before the mock.

Objective drill (answers in brackets): 1. Del credere commission guarantees (debtors'' payment). 2. Sum-of-digits interest is highest in (first year). 3. Quick ratio excludes (stock). 4. Accumulated fund is club equivalent of (capital). 5. Patronage refund is based on (members'' purchases). 6. Stock reserve arises when branch goods are invoiced (above cost). 7. EPS uses profit (after tax). 8. Renewal of a bill usually involves (interest for extension). 9. Vote balance available deducts (commitments). 10. Cash-flow operating section starts with (profit before tax, indirect method).'),
(10, 'Mock examination', '["10", "Mock examination", "Original paper, answers, marking guide, technique", "WAEC/NECO rehearsal"]'::jsonb, '- **Week 10 — Mock:** No new topic. Timed original paper, full answers, marking guide, examination technique.', 'TOPIC: Original timed paper, answers, marking guide, technique

**Instructions:** Time 2 hours. Section A: answer all objective questions (20 marks in school mock scaling). Section B: answer three of four theory/practical questions. Show all workings. Figures ₦''000 unless stated.

**Section A (sample objectives):** 1. Consignment closing stock includes proportionate (A selling expenses B freight inward C commission D discount). 2. HP interest total = (A cash price B instalments only C total paid − cash price D deposit). 3. Branch net profit appears in HO books as (A debit branch account B credit branch account C liability D stock reserve). 4. Dividend cover = (A DPS/EPS B EPS/DPS C price/EPS D PAT/revenue). 5. Income & expenditure account excludes (A depreciation B subscriptions arrears C equipment purchase D bar profit). Answers: 1B, 2C, 3A, 4B, 5C.

**Section B:**
Q1. Branch: opening stock 70, debtors 40, cash 10, fittings 60; goods sent 420, returns 20; sales cash 380 credit 160; receipts 150, discount 5, bad debts 5; closing stock 90; HO pays rent 50 salaries 40; branch pays general 12; depreciation 12; remittance 520. Prepare branch trading/P&L and branch account. **Answer:** debtors close 40+160−150−5−5 = 40; cash close 10+380+150−12−520 = 8; fittings 48; COS 70+400−90 = 380; sales 540; GP 160; expenses 50+40+12+12+5+5 = 124; net profit **36**. Branch account Dr opening 180 + goods 420 + HO expenses 90 + profit 36 = 726; Cr returns 20 + remittance 520 + closing (90+40+8+48=186) = 726 ✓ balances.
Q2. Consignment: goods 300, consignor expenses 30, consignee landing 12, selling 18, sales 430 (70% sold), commission 5%, advance 150. **Answer:** unsold cost 90, proportionate expenses 30%×42 = 12.6, stock 102.6; commission 21.5; profit = 430+102.6−(300+30+12+18+21.5) = 532.6−381.5 = **151.1**; due = 430−12−18−21.5−150 = **228.5** ✓.
Q3. Company: revenue 2,000, COS 1,200, expenses 480, debenture interest 50, tax 65, retained b/f 70, dividend 90, reserve transfer 30, shares 1,000,000. Find PBT, PAT, retained c/d, EPS, DPS, cover, and two liquidity ratios if CA 520 (stock 200), CL 260. **Answer:** GP 800; PBT 270; PAT 205; retained 70+205−90−30 = **155**; EPS 20.5k; DPS 9k; cover 2.28; current 2.00:1; quick 320/260 = 1.23:1 ✓.
Q4. Club/co-operative/public sector: subscriptions received 260, arrears b/f 12 c/f 20, advance b/f 8 c/f 6 — subscriptions income? Co-operative surplus 360 appropriated reserve 25%, education 5%, dividend 90, patronage 110, retained? Vote approved 900, spent 780, commitments 70 — balance available? **Answer:** 260+20−12−6+8 = **270**; reserve 90, education 18, retained 360−90−18−90−110 = **52**; vote balance 120, available **50** ✓.

**Marking guide:** Award method marks for correct account format, each correct entry, workings shown, and balancing totals, even if an arithmetic slip carries forward (own-figure rule — state it before the mock). Full credit requires the check/balance line. Theory: one mark per distinct point, examples where asked.

**Technique:** Read the whole paper first; do the question you can balance first; rule accounts before writing figures; label ₦''000 once and stay consistent; never leave an account unbalanced without a written note of the difference and likely cause; reserve last 10 minutes to re-add totals and check SFP/cash proofs. In objectives, eliminate two options before guessing; watch "except/not" stems.

**End of SS3 Second Term Financial Accounting.** Balances proved in this file: branch 813, consignment 651/560, joint venture 960/1,200 cash, hire-purchase creditor to nil, company SFP 1,850, cash flow to bank 80, club surplus 220, co-operative appropriation 300, mock Q1 branch 726. All Python-verified.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'financial-accounting' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'commerce', 'Commerce', 'business', 13, true, '["Week", "Topic", "Key content", "WAEC/NECO final standard"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check against the live NERDC portal, approved state scheme and current WAEC/NECO syllabus; move whole weeks to match. Some schemes place capital market or business ownership earlier — then use these weeks as final-standard application, not first teaching.\n2. **Institutions, laws and platforms change.** Regulator/agency names (e.g. securities, consumer protection, SME support), exchange names, company-law references (CAMA 2020 outline) and e-commerce examples must be confirmed current before printing; none is asserted here as current law or current market data. Teach functions, not memorised current figures.\n3. Money figures are teaching figures, round for arithmetic — not current prices, yields or fees.\n4. Diagrams are labelled ASCII in monospace blocks; copy labels exactly — unlabelled diagrams earn little in WAEC.\n5. Week 9 integrated revision, Week 10 original mock with answers/marking/technique. No new topic after Week 8."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Business ownership & formation', '["1", "Business ownership & formation", "Sole trader, partnership, company, co-operative, public corporation; formation documents; dissolution", "Compare forms; choose for a case"]'::jsonb, '- **Week 1 — Ownership:** Features, merits/demerits, liability, capital, control, continuity for each form; partnership deed; memorandum/articles and incorporation in outline; co-operative principles; public corporation vs government department; choosing a form for given capital/risk/control needs.', 'TOPIC: Choosing a form of business; formation documents

The form of ownership decides who provides capital, who bears loss, who controls decisions and whether the business continues when an owner dies or leaves. **Sole trader:** one owner, unlimited liability, full control, limited capital, no continuity. **Partnership:** 2–20 persons (professional partnerships excepted in outline — verify current law), agreement in a **partnership deed** (capital, profit ratio, salaries, interest, admission/retirement), generally unlimited liability, more capital/skills, disputes possible. **Limited company:** separate legal personality, limited liability, share capital, continuity, directors manage; private company restricts share transfer, public company may offer shares to the public. Formation in outline: **memorandum of association** (name, objects, liability, capital clauses — external charter) and **articles of association** (internal rules), registration with the companies registry, certificate of incorporation. **Co-operative society:** member-owned, democratic control (one member one vote), surplus shared by patronage/dividend rules, service motive. **Public corporation:** state-owned for public service (utilities in outline), financed by government, accountable to legislature; contrast government department (direct ministry control, civil-service staffing).

```text
CHOOSING A FORM — ASK FOUR QUESTIONS
Capital needed? ---- large --> company / co-operative pool
Risk if it fails? -- high ---> limited liability (company)
Control wanted? ---- total --> sole trader / partnership deed
Continuity needed? - yes ----> company (separate personality)
```

| Feature | Sole trader | Partnership | Limited company | Co-operative |
|---|---|---|---|---|
| Liability | Unlimited | Generally unlimited | Limited to shares | Limited (as registered) |
| Capital | Small, personal | Pooled partners | Shares/debentures, largest | Members'' shares |
| Control | Owner alone | Partners per deed | Directors/shareholders | Members democratically |
| Continuity | Ends with owner | Deed governs | Continues | Continues |
| Formation | Minimal | Deed advisable | Incorporation documents | Registration, bylaws |

Case drill: three friends need ₦30m for a cold-store, fear personal loss, want equal say. Verdict: private limited company (limited liability, shares equal, articles lock in equal voting) or co-operative if member-service motive dominates; partnership rejected on unlimited liability at that scale. WAEC rewards the rejected alternatives with reasons, not only the choice.

**Final-standard extension — dissolution and conversion:** A sole trader converting to a company gains limited liability and continuity but accepts incorporation cost, annual filings, disclosure and separation between personal and company money; drawings become salary/dividend decisions, not casual cash-taking. A partnership dissolves by agreement, expiry, death/bankruptcy of a partner, illegality or court order in outline; assets pay outside creditors first, then partner loans, then capital — the deed should state this before dispute arises. A company winds up voluntarily or by court in outline; secured creditors, preferential debts, unsecured creditors and shareholders rank in that broad order (verify current insolvency detail before printing). Co-operative dissolution follows its bylaws and registrar supervision in outline. Exam trap: "limited liability" protects shareholders'' personal assets; it does not protect directors who trade fraudulently or give personal guarantees to a bank — state both sides. Another trap: a private company is not a partnership with a new name; it is a separate legal person that owns its assets, sues and is sued in its own name, and continues despite shareholder change. When a case gives numbers (capital needed, number of owners, risk), quote them in the verdict: "₦30m and fear of personal loss point away from partnership because..." earns application marks that a generic list cannot.

Summary: Match liability, capital, control and continuity to the case; name formation documents correctly.

Practice: 1. Distinguish memorandum from articles. 2. State four merits and three demerits of a public corporation. 3. A trader wants full control but needs a partner''s capital without sharing management — suggest and justify a form/arrangement.
Answers: 1. Memorandum = external charter (name/objects/liability/capital); articles = internal management rules. 2. Merits: public service motive, large capital from state, continuity, economies of scale; demerits: bureaucracy, political interference, weak profit motive/losses borne by taxpayers. 3. Limited/sleeping partner arrangement or private company with majority shares — capital in, management retained, liability addressed; justify from case facts.'),
(2, 'Capital market', '["2", "Capital market", "Shares, debentures, stock exchange functions, issuing, investors, yield", "Securities distinguished; yield calculated"]'::jsonb, '- **Week 2 — Capital market:** Primary vs secondary market; ordinary/preference shares, debentures; stock exchange functions and listing in outline; brokers/jobbers in outline; speculation vs investment; dividend, yield and capital gain calculations.', 'TOPIC: Securities, stock exchange, investor returns

The **capital market** raises long-term finance. **Primary market:** new securities issued (public offer, rights issue in outline). **Secondary market:** existing securities traded on the **stock exchange**, giving liquidity — investors can sell without the company repaying. **Ordinary shares:** ownership, variable dividend, voting, last claim. **Preference shares:** fixed dividend priority, usually no vote, priority over ordinary on winding up. **Debentures:** loan stock, fixed interest payable whether profit or not, secured/unsecured, no ownership. Exchange functions: mobilise savings, provide liquidity, price discovery, encourage listing/disclosure, barometer of the economy, channel funds to productive use. **Speculation** (short-term price gamble) vs **investment** (income + long-term growth) must be distinguished with risk stated.

```text
CAPITAL MARKET
Company needs long-term funds
        |
PRIMARY market: new shares/debentures issued -> company receives cash
        |
SECONDARY market: investors trade existing securities
        (company receives nothing; investor gains liquidity)
```

Calculation — investor return: buy 8,000 ordinary shares at ₦1.50 each; dividend 12k per share. Cost = 8,000×1.50 = ₦12,000. Dividend = 8,000×0.12 = **₦960**. Dividend yield = 0.12/1.50×100 = **8.0%** ✓. If price rises to ₦1.80, capital gain = 8,000×0.30 = ₦2,400; total return before costs = 960+2,400 = ₦3,360 on ₦12,000 = 28% — state that price can also fall; yield is not guaranteed for ordinary shares. Debenture contrast: ₦12,000 in 10% debentures pays ₦1,200 interest yearly regardless of profit (if company solvent), no vote, no capital growth promise.

**Final-standard extension — raising and trading:** A company may issue shares at par, at a premium (above nominal value; premium is capital reserve, not profit for dividend) or, where law permits in outline, at a discount — do not assert current permissibility without checking CAMA. A **rights issue** offers new shares to existing holders in proportion, protecting their percentage if they subscribe. **Bonus/scrip issue** capitalises reserves into free shares — number of shares rises, total equity unchanged, price per share adjusts. Listing on an exchange requires disclosure, audited accounts and public float in outline; benefits are capital access and profile, costs are compliance and market scrutiny. Market intermediaries in outline: brokers buy/sell for clients, dealers/jobbers make prices, registrars keep share registers, issuing houses arrange offers. Price movements reflect earnings, dividends, interest rates, sector news, general economy and sentiment — a rising price is not proof of a good company, and past yield does not guarantee future dividend. Investor protection in outline: securities regulator, disclosure rules, insider-dealing prohibition (verify names/rules before printing). Calculation discipline: yield uses dividend per share divided by price paid (or current price if stated — say which); total return adds capital gain/loss and deducts dealing costs where given.

Summary: Shares own, debentures lend; primary market funds the company, secondary market frees the investor.

Practice: 5,000 shares bought at ₦2.40, dividend 18k, sold at ₦2.10. Find yield and total gain/loss.
Answers: Cost ₦12,000; dividend ₦900; yield 0.18/2.40×100 = **7.5%**; capital loss 5,000×0.30 = ₦1,500; net = 900−1,500 = **−₦600** ✓. Lesson: dividend does not guarantee total profit.'),
(3, 'Location, size & growth applied', '["3", "Location, size & growth applied", "Location factors and scoring, size measures, economies/diseconomies, merger case", "Justified location/size decision"]'::jsonb, '- **Week 3 — Location/size:** Factors (market, raw materials, labour, power, transport, government policy); weighted scoring table; measures of size; internal/external economies and diseconomies applied; growth by merger/takeover case (SS2 integration applied, not retaught).', 'TOPIC: Weighted location decision; economies of scale in a case

**Location factors:** nearness to market (weight-losing vs weight-gaining industry), raw materials, labour supply/skills, power/water, transport, land cost, government incentives/policy, agglomeration (near related firms), environment/community. A **weighted scoring table** turns argument into evidence: weight each factor, score each site, multiply, total.

Worked example — food-processing plant, sites A (near farms) and B (near city market). Weights: raw materials 3, market 2, labour 2. Scores out of 5: A raw-materials 4, market 3, labour 3; B raw-materials 2, market 5, labour 4.

| Factor | Weight | Site A score | A weighted | Site B score | B weighted |
|---|---:|---:|---:|---:|---:|
| Raw materials | 3 | 4 | 12 | 2 | 6 |
| Market | 2 | 3 | 6 | 5 | 10 |
| Labour | 2 | 3 | 6 | 4 | 8 |
| **Total** | | | **24** | | **24** |

Check: A 12+6+6 = 24; B 6+10+8 = 24 — **tie** ✓. A tie is a teaching gift: weights/scores are judgements, so add a deciding factor (power reliability, transport cost per tonne, expansion land) and sensitivity-test: if raw-material weight rises to 4 (perishable input), A = 16+6+6 = 28, B = 8+10+8 = 26, A wins. State the assumption that decides it. **Size** is measured by capital, output, sales, employees or market share — state which. **Internal economies:** technical, managerial, marketing, financial, risk-bearing. **External economies:** skilled labour pool, suppliers, infrastructure. **Diseconomies:** communication breakdown, low morale, bureaucracy, rising unit cost beyond optimum size. Growth case: merger gains (scale, market share, finance) vs risks (culture clash, monopoly scrutiny, job losses) — SS2 integration applied to facts, not definitions repeated.

**Final-standard extension — optimum size and relocation:** The **optimum size** is where long-run average cost is lowest; below it economies are unexploited, above it diseconomies raise unit cost. A firm can be large in sales yet small in employees (automated plant) — always name the size measure. Relocation is justified only if savings (rent, labour, transport, incentives) exceed moving cost, disruption, loss of skilled staff/customers and new-site risk over a stated period; a one-year saving rarely justifies a permanent move. Government location policy (industrial estates, tax holidays, infrastructure in outline) can change the scoring — include policy as a factor with weight, and verify any incentive named. Agglomeration cuts both ways: cluster benefits (suppliers, labour, customers) against congestion, high rent and poaching of workers. In growth cases distinguish **internal growth** (expand own capacity — slower, controlled) from **external growth** (merger/takeover — faster, integration risk) and horizontal, vertical (forward/backward) and conglomerate integration applied to the facts (SS2 definitions assumed). Monopoly concern: growth that dominates a market may attract regulator attention and harm consumers through price/choice — state the consumer angle, not only firm profit.

Summary: Score, total, sensitivity-test, then decide; size claims need a measure.

Practice: Re-score with transport weight 3, A score 2, B score 5, added to totals above. Who wins and by how much?
Answer: A 24+6 = 30; B 24+15 = 39; **B by 9** ✓ — transport dominates; question whether weight 3 is justified.'),
(4, 'Entrepreneurship & business plan', '["4", "Entrepreneurship & business plan", "Entrepreneur qualities/functions, SME importance/problems/support, business plan and budget", "Plan outline; budget profit proved"]'::jsonb, '- **Week 4 — Entrepreneurship:** Meaning, qualities, functions, risks; small business importance and problems (finance, management, infrastructure, marketing); support institutions in outline (verify names); business plan sections; start-up/operating budget with proved profit.', 'TOPIC: Small business, support, plan and budget

An **entrepreneur** organises land, labour and capital, innovates and bears risk for profit. Qualities: initiative, risk-taking (calculated), perseverance, creativity, leadership, financial discipline. Functions: identify opportunity, mobilise resources, manage, innovate, bear uncertainty. **Small/medium enterprises** matter for employment, local supply, innovation and income distribution; problems: inadequate finance/collateral, poor records/management, infrastructure cost, marketing reach, multiple levies (state generically), competition. Support in outline: SME development agency, development banks, co-operative finance, training/mentoring, government procurement set-asides — **verify current institution names/programmes before printing** (Flag 2); examine functions.

A **business plan** contains: executive summary, product/service, market/competition, marketing plan, operations, management, financial plan (start-up costs, operating budget, cash-flow forecast), risks. Budget proof — bakery, one month: sells 500 units in the month; revenue 500 units × ₦2,000 = ₦1,000,000; variable cost 500 × ₦1,200 = ₦600,000; fixed costs ₦250,000; total cost ₦850,000; **profit ₦150,000** ✓. Break-even units = fixed/(price−variable per unit) = 250,000/800 = 312.5 → **313 units**; margin of safety = 500−313 = 187 units. If price falls 10% to ₦1,800, contribution ₦600, break-even 417 units (250,000/600 = 416.7) — plan must show this sensitivity.

```text
BUSINESS PLAN FLOW
Idea -> Market evidence -> Operations -> People -> Money (budget/cash flow)
  ^                                                    |
  +--------------- Risks and sensitivity <-------------+
```

**Final-standard extension — finance and records for SMEs:** Start-up finance sources in outline: owner savings, family, co-operative/thrift, bank loans (collateral, interest, repayment discipline), supplier credit, leasing/hire purchase for equipment, grants/competitions where genuinely available, retained profit for expansion. Match finance to purpose: long-term assets need long-term finance; using short-term overdraft for a building creates repayment crisis even in a profitable business. Records are not bureaucracy: daily cash book, stock records, debtor/creditor lists and monthly profit check allow pricing, loan applications and tax compliance, and reveal theft/leakage early. Pricing must cover variable cost, share of fixed cost and profit; selling below total cost to "win customers" is sustainable only as a timed, funded promotion. Cash-flow forecast differs from profit budget: a profitable month can still lack cash if customers pay late while suppliers demand cash — show timing of receipts/payments by month. Support institutions must be named only after verification (Flag 2); in the exam, describing the function (training, credit guarantee, market access) earns marks even if a programme name has changed. Failure causes to diagnose in cases: undercapitalisation, poor location, no market research, mixing personal/business cash, uncontrolled credit sales, single-customer dependence.

Summary: Plan is evidence plus money proof; break-even and sensitivity separate a plan from a wish.

Practice: Fixed ₦180,000, price ₦1,500, variable ₦900, sales 450 units. Profit and break-even?
Answers: Revenue ₦675,000; variable ₦405,000; total cost ₦585,000; profit **₦90,000**; break-even 180,000/600 = **300 units** ✓.'),
(5, 'Contract, agency, sale of goods, negotiable instruments', '["5", "Contract, agency, sale of goods, negotiable instruments", "Offer/acceptance/consideration, agent authority, buyer/seller rights, cheque/bill/promissory note", "Applied law to short cases"]'::jsonb, '- **Week 5 — Business law applied:** Contract elements and vitiating factors in outline; agency types and authority; sale of goods — conditions/warranties, rights of unpaid seller; negotiable instruments — cheque, bill of exchange, promissory note distinguished (accounting entries are in Financial Accounting, not repeated here).', 'TOPIC: Business law applied to cases (SS2 foundations, final application)

**Contract** essentials: offer, acceptance, consideration, intention to create legal relations, capacity, legality. Vitiating factors in outline: mistake, misrepresentation, duress, illegality. **Agency:** agent acts for principal; actual authority (express/implied), apparent/ostensible authority (principal held agent out), ratification; types — general, special, del credere, factor, broker (distinguish possession vs negotiation). **Sale of goods:** condition (vital term, breach may repudiate) vs warranty (minor, damages); implied terms in outline — seller''s title, fitness/quality where applicable; unpaid seller''s rights — lien, stoppage in transit, resale in outline. **Negotiable instruments:** cheque (order to bank, payable on demand), bill of exchange (order to drawee, future date — accounting in Financial Accounting Week 5, not repeated), promissory note (maker''s promise to pay). Negotiability: transfer by delivery/endorsement, holder in due course takes free of defects in outline.

| Instrument | Parties | Nature | When payable |
|---|---|---|---|
| Cheque | Drawer, bank, payee | Order to bank | On demand |
| Bill of exchange | Drawer, drawee/acceptor, payee | Order to drawee | Future stated date |
| Promissory note | Maker, payee | Promise by maker | Stated date/on demand as drawn |

Case drills: (1) Shop displays price tag — invitation to treat, customer makes offer at till (state rule generically, verify). (2) Agent exceeds authority but principal previously honoured similar acts — apparent authority may bind principal. (3) Buyer rejects goods for breach of condition vs claims damages for warranty. Answer: rule, apply to facts, conclude — three moves, every case.

**Final-standard extension — applying law without overclaiming:** Commerce law answers are outline applications, not legal advice; state the general rule, apply, conclude, and note where a court/statute would decide detail. Consideration must be sufficient, not necessarily adequate — a peppercorn can support a contract if genuinely bargained in classic outline. Past consideration and mere social/domestic agreements generally do not create enforceable contracts in outline. An agent who contracts for a disclosed principal normally binds the principal, not personally; for an undisclosed principal the position differs in outline. Ratification must be by a principal who existed and had capacity when the agent acted, with full knowledge, within reasonable time. In sale of goods, risk generally passes with property unless otherwise agreed in outline — insurance during transit therefore matters and links to SS1/SS2 insurance. A cheque crossed "account payee" restricts negotiation for safety; a dishonoured cheque generally leaves the underlying debt unpaid (it was not discharged unless the cheque was accepted as absolute payment) and may attract bank charges and legal consequences in outline (verify current banking practice). Never invent section numbers or penalties in an answer; examiners reward correct principle over fabricated citation.

Summary: Law marks come from applying rules to facts, not reciting lists alone.

Practice: Distinguish condition/warranty; del credere agent/broker; cheque/promissory note — two points each with example.
Answers (outline): Condition vital/repudiate, warranty minor/damages; del credere guarantees debtors for extra commission, broker negotiates without possession; cheque orders bank on demand, note is maker''s promise.'),
(6, 'Marketing & merchandising (commerce angle)', '["6", "Marketing & merchandising (commerce angle)", "Marketing functions, market research outline, merchandising, branding/packaging", "Functions applied to a trader"]'::jsonb, '- **Week 6 — Marketing/merchandising:** Marketing functions (buying, selling, transport, storage, finance, risk, information, standardisation/grading); merchandising — display, assortment, stock turnover link; branding and packaging functions; price determination in outline (detail in Marketing subject).', 'TOPIC: Marketing functions; display, assortment, branding

Commerce asks what functions move goods from producer to consumer and who performs them: **buying/assembling, selling, transport, storage, finance, risk-bearing, market information, standardisation and grading**. Each function adds cost and value; eliminating an intermediary does not eliminate the function — someone must still store, finance and bear risk. **Merchandising** is presenting the right assortment, in the right quantity, at the right place/time/price: display, shelf arrangement, stock rotation (FIFO for perishables), assortment width/depth, seasonal planning. **Branding** identifies and differentiates, builds loyalty, allows premium pricing, but creates responsibility for consistent quality. **Packaging** protects, preserves, informs (label: contents, weight, expiry, maker), promotes and eases handling. Stock-turn link: average stock ₦400,000, cost of sales ₦2,400,000 → turnover **6 times/year**, average holding ≈ 61 days (365/6) ✓; faster turn frees cash but risks stock-outs.

```text
PRODUCER -> [buy/assemble] -> [store] -> [transport] -> [display/merchandise] -> CONSUMER
              finance + risk-bearing + information run through every stage
```

**Final-standard extension — assortment, service and information:** Assortment decisions balance width (range of product lines) against depth (variants within a line) and the cash locked in slow stock. **Stock rotation** and expiry discipline protect customers and profit; damaged/expired stock written off honestly is cheaper than reputation destroyed by selling it. After-sales service, warranties, installation and spare parts are part of the product offer and a reason customers pay more at one outlet than another. Market information functions — price reporting, grading standards, trade publications, digital analytics in outline — reduce uncertainty for producers deciding what to grow/make and traders deciding what to stock. Standardisation and grading (by size, quality, moisture in outline) allow sale by description without inspecting every unit, essential for commodity and export trade (SS1 commodity exchange applied). Branding risks: counterfeiting, brand dilution by poor quality extensions, and advertising claims that must be truthful. Packaging must also consider environment: excessive plastic, recyclability and labelling honesty now affect customer and regulator judgement — link to Week 7 ethics. Merchandising calculation extension: if average stock falls from ₦400,000 to ₦300,000 at same cost of sales ₦2,400,000, turnover rises 6 to 8 times and cash released is ₦100,000 ✓ — but service level must be monitored.

Summary: Functions can move between traders; they cannot vanish. Merchandising turns stock into sales without waste.

Practice: Cost of sales ₦3,600,000, average stock ₦300,000. Turnover and days? Two risks of pushing turnover higher.
Answers: **12 times**, ≈30 days ✓. Risks: stock-outs/lost sales, higher ordering/delivery cost, no buffer for supply delay.'),
(7, 'Trade associations, ethics & social responsibility', '["7", "Trade associations, ethics & social responsibility", "Chambers, trade unions/associations, business ethics, CSR, environment", "Stakeholder analysis"]'::jsonb, '- **Week 7 — Associations/ethics:** Chambers of commerce, manufacturers''/traders'' associations, co-operative unions, labour unions in outline; business ethics, consumer/social/environmental responsibility; whistle-blowing and codes in outline.', 'TOPIC: Collective bodies; stakeholder duties

**Chambers of commerce** represent business interests to government, provide trade information, certificates/documentation support in outline, exhibitions and training. **Trade/manufacturers'' associations** set standards, lobby, share market data, discipline members. **Co-operative unions** audit, train and finance member societies. **Labour unions** bargain collectively over pay/conditions — distinguish from employers'' associations. Benefits of association: voice, information, standards, dispute settlement; risks: restrictive practices, price-fixing (illegal/unethical — state generically), excluding newcomers.

**Business ethics** is doing right beyond legal minimum: honest advertising, fair weights/prices, prompt payment, no bribery, safe products. **Corporate social responsibility** extends to stakeholders — owners (fair return), workers (safe conditions, fair pay), customers (quality, redress), community (jobs, infrastructure support), environment (pollution control, waste, resource care), government (tax, law). Case method: identify stakeholders, harm/benefit to each, law, ethical duty, decision and justification. Example: factory saves ₦2m yearly dumping untreated waste into a stream used by farmers. Short-term profit vs health/livelihood harm, legal liability, reputation and long-term cost — verdict must weigh all, not profit alone. Green practices: reduce/reuse/recycle, energy efficiency, responsible sourcing — with cost stated honestly.

| Stakeholder | Legitimate interest | Firm''s duty |
|---|---|---|
| Owners | Fair return, honest accounts | Stewardship, disclosure |
| Workers | Safety, fair pay | Conditions, training |
| Customers | Quality, safety, redress | Honest product/information |
| Community/environment | Health, livelihood | No pollution, local respect |
| Government | Tax, compliance | Obey law, pay tax |

**Final-standard extension — codes, governance and whistle-blowing:** A code of ethics states expected conduct (gifts/conflicts of interest, fair dealing, confidentiality, safety) and sanctions; a code without enforcement is decoration. Corporate governance in outline — board oversight, audit, separation of chairman/chief executive roles in larger companies, shareholder rights — protects investors and the public from management abuse. Whistle-blowing channels let workers report fraud/safety danger without retaliation in principle; verify current legal protection before asserting it. Trade associations must not become cartels: agreeing prices, sharing markets or boycotting entrants harms consumers and may breach competition law in outline. Collective bargaining by labour unions and employers'' associations should be distinguished from political activity; strikes/lockouts are last resorts with costs to workers, firm and public — balanced answers state all three. CSR spending should be distinguished from core duty: a firm that pollutes but donates to a school has not discharged its environmental duty. Philanthropy is additional; honesty, safety, tax and fair pay are foundational. In case answers, propose a remedy (recall, compensation, clean-up, disclosure, discipline) not only condemnation.

Summary: Associations give business a collective voice; ethics/CSR govern how that voice and profit are used.

Practice: A trader re-bags expired goods with new dates. Identify stakeholders harmed, law/ethics breached in outline, and two consequences for the trader.
Answer: Customers (health), honest competitors, regulators/community; fraud/food-safety breach in outline; prosecution/closure, loss of reputation/custom — verify specific law names before printing.'),
(8, 'Globalisation, regional trade & e-commerce applied', '["8", "Globalisation, regional trade & e-commerce applied", "Trade blocs, export promotion, e-commerce models, risks, digital payment outline", "Opportunities/risks balanced"]'::jsonb, '- **Week 8 — Global/regional/digital:** Globalisation meaning, drivers, gains/risks; regional/continental arrangements (ECOWAS as regional bloc, AfCFTA as continental free-trade area, African Union as continental union — not itself a trade bloc; verify current status); export promotion; e-commerce B2B/B2C/C2C, benefits/risks, fraud prevention; digital payment outline.', 'TOPIC: Opportunities, risks, safeguards

**Globalisation** is growing integration of markets, production and finance across borders, driven by transport, ICT, trade liberalisation and multinational firms. Gains: larger markets, cheaper inputs, technology transfer, jobs, consumer choice. Risks: local firms undercut, import dependence, cultural/environmental pressure, shock transmission. **Regional integration** (ECOWAS, African Union/AfCFTA named in outline — verify current status/membership before printing) aims at larger markets, free movement in stages, common standards and bargaining power; obstacles include infrastructure, non-tariff barriers, differing rules. **Export promotion:** quality/standards, packaging/labelling for target market, trade fairs, export finance/insurance in outline, market research. Foreign-trade procedure/documents were SS1 — apply, do not reteach.

**E-commerce models:** B2B (business to business), B2C (business to consumer), C2C (consumer to consumer via platform), plus government services in outline. Benefits: reach, lower overhead, 24-hour trading, data. Risks: fraud, payment/card theft, fake goods, delivery failure, data privacy, digital exclusion. Safeguards: verify seller/platform, secure payment, escrow where available, strong passwords/two-factor, keep records, consumer-protection redress (SS2 applied). Calculation — landed cost discipline: goods ₦400,000 + freight ₦30,000 + insurance ₦20,000 = **₦450,000** before duty/taxes as stated in question ✓; quote terms (FOB/CIF in outline from SS1) decide who bears each cost — never compare prices on different terms.

```text
GLOBAL OPPORTUNITY vs RISK
Larger market / cheaper inputs / technology
              BALANCE
Local competition / dependence / shocks / fraud
Decision = evidence + safeguards, not slogans
```

**Final-standard extension — export readiness and digital trust:** Export readiness checklist: product standards/certification for target market, consistent volume/quality, export packaging and labelling (language, weights, expiry), pricing on stated terms, payment security (advance, letter of credit in outline from SS1, escrow), logistics and insurance, after-sales/returns plan. A single large export order that the firm cannot repeat reliably can damage reputation more than a smaller fulfilled order. Regional trade benefits depend on rules of origin, standards harmonisation and border efficiency — naming a bloc without these mechanisms earns little. Digital trust: clear identity/address, transparent total price including delivery, privacy/data protection, secure payment, order confirmation, tracking, returns/refund policy and responsive complaint handling. Data is an asset and a liability: collecting customer data creates duty to protect it; selling data without consent breaches trust and possibly law in outline. Platform dependence risk: fees, algorithm changes, account suspension — SMEs should keep own customer records (lawfully) and more than one sales channel. Currency risk in outline: exchange-rate movement between order and payment can erase margin; pricing validity period and payment terms must state who bears it.

Summary: Global and digital trade reward prepared firms and punish careless ones; terms and safeguards decide outcomes.

Practice: State B2B/B2C/C2C with example each; three e-commerce fraud safeguards; landed cost if goods ₦650,000, freight ₦45,000, insurance ₦15,000.
Answers: Examples as defined; verify seller, secure/escrow payment, records/two-factor; landed **₦710,000** before duty ✓.

**Cross-week case — from ownership to global sale:** A co-operative of processors incorporates a private company to limit liability, raises debenture finance for equipment (interest fixed, no vote), scores two factory sites with weighted factors, writes a business plan with break-even sensitivity, contracts through an agent whose authority is written, merchandises through wholesalers, protects stakeholders through waste treatment, and sells online abroad on stated delivery terms with fraud safeguards. Each decision uses a different week; WAEC case questions reward linking them: finance choice affects control, location affects cost/price, contract authority affects liability, ethics affects market access. Practise writing one paragraph per decision with figure or rule quoted, then a final verdict paragraph. That structure — decision, evidence, risk, verdict — is the SS3 commerce answer shape.'),
(9, 'Integrated revision', '["9", "Integrated revision", "Case sets across weeks, error clinic", "Whole-syllabus integration"]'::jsonb, '- **Week 9 — Revision:** Case-based integration, comparison-table drills, calculation clinic.', 'TOPIC: No new topic — case sets and comparison drills

**Case 1 (ownership + capital + plan):** Two siblings expand a bakery needing ₦18m, limited liability wanted, outside investors later. Choose form, securities to issue now/later, and prove monthly profit from Week 4 figures scaled ×2 (revenue ₦2,000,000, variable ₦1,200,000, fixed ₦500,000, profit **₦300,000** ✓). **Case 2 (location + ethics):** Week 3 tie broken by power reliability; then factory waste case — decide location and waste policy with stakeholders. **Case 3 (law + instruments):** Agent exceeds authority; buyer pays by cheque later dishonoured — rights of principal, seller, holder in outline. **Case 4 (global/digital):** SME sells online abroad — model, terms, landed cost, fraud safeguards.

Comparison drills (two-column, timed): shares/debentures; primary/secondary market; condition/warranty; cheque/bill/note; chamber/trade union; B2B/B2C. Calculation clinic: yield, break-even, location scoring, stock turnover, landed cost — one of each, checks stated. Error clinic: comparing prices on different delivery terms; calling dividend guaranteed; unlimited liability forgotten in partnership cases; function eliminated with intermediary; CSR as charity only (it includes legal/ethical duties to all stakeholders).

Objective drill (answers in brackets): 1. Secondary market funds (investor liquidity, not company). 2. Debenture holder is (creditor). 3. One member one vote (co-operative). 4. Break-even contribution = (price − variable cost). 5. Del credere agent (guarantees debtors). 6. Merchandising includes (display/assortment). 7. Chamber of commerce (represents business). 8. C2C example (consumer selling via platform). 9. Memorandum is (external charter). 10. Stock turnover rises when average stock (falls, sales constant).'),
(10, 'Mock examination', '["10", "Mock examination", "Original paper, answers, marking, technique", "WAEC/NECO rehearsal"]'::jsonb, '- **Week 10 — Mock:** Timed original paper, answers, marking guide, technique.', 'TOPIC: Original timed paper, answers, marking guide, technique

**Instructions:** Abbreviated school practice paper (not full WAEC format — full WAEC Commerce structure, 50 objectives and five of eight essays, must be confirmed from current syllabus and rehearsed separately). Time 2 hours. Section A sample objectives below; Section B answer three of four. Cases must be applied, calculations checked.

**Section A:** 1. Limited liability means owner loses at most (A all property B amount invested C nothing D company assets only). 2. Preference shares usually have (A fixed dividend B unlimited vote C no priority D interest). 3. Weighted location total is found by (A adding scores B weight×score summed C highest score D weight alone). 4. Unpaid seller''s lien is right to (A retain goods B print money C dissolve company D fix price). 5. CSR stakeholders include (A owners only B customers only C all affected groups D government only). Answers: 1B, 2A, 3B, 4A, 5C.

**Section B:**
Q1. Three friends need large capital, limited liability, continuity. Recommend a form, formation documents, two merits/two demerits, and why partnership is rejected. **Answer outline:** private/public limited company justified; memorandum/articles, registration, certificate; merits limited liability/continuity/capital, demerits formalities/disclosure/separation of ownership-control; partnership unlimited liability/no separate personality at scale.
Q2. Investor buys 6,000 shares at ₦2.00, dividend 15k, sells at ₦2.30. Yield, dividend, capital gain, total return %. **Answer:** cost ₦12,000; dividend ₦900; yield 0.15/2.00×100 = **7.5%**; gain 6,000×0.30 = ₦1,800; total ₦2,700 = **22.5%** before costs ✓.
Q3. Business plan: fixed ₦300,000/month, price ₦2,500, variable ₦1,500, sales 500 units. Profit, break-even, margin of safety, two plan sections beyond finance. **Answer:** revenue ₦1,250,000; variable ₦750,000; total ₦1,050,000; profit **₦200,000**; contribution ₦1,000; break-even **300 units**; safety 200 units ✓; market/operations/management/risk sections explained.
Q4. SME exports via e-commerce: model, three benefits, three risks with safeguards, landed cost goods ₦800,000 freight ₦60,000 insurance ₦25,000. **Answer:** B2C/B2B as case states; reach/cost/hours; fraud/payment/delivery with verification/secure payment/records; landed **₦885,000** before duty ✓.

**Marking guide:** Case application marks exceed definition marks; calculation method + check line required for full credit; comparison answers need paired points. **Technique:** Plan each answer (points before prose), pair comparisons in tables, state assumptions in calculations, conclude cases with a verdict, leave 10 minutes to re-add figures.

**End of SS3 Second Term Commerce.** Checks proved: yield 8.0%/7.5%, location tie 24–24 and sensitivity 28–26, bakery profit ₦150,000 break-even 313, stock turnover 6×, landed costs ₦450,000/₦710,000/₦885,000, mock returns 22.5%. All Python-verified.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'commerce' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'geography', 'Geography', 'science', 14, true, '["Week", "Topic", "Key content", "WAEC/NECO foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal, current WAEC/NECO syllabus and the school''s approved state scheme before printing; do not label this \"the NERDC scheme\" until seen. Move whole weeks to match the approved scheme.\n2. **Facts that change:** population figures, census results, state/LGA counts, production statistics and climate normals must be confirmed from current official sources before printing; none is asserted here as current. Worked examples use round teaching figures for fictional districts/stations.\n3. **Fieldwork safety:** supervised, agreed areas only; traffic, water bodies, quarries, construction sites and steep/unstable ground are observation-from-safe-distance only; sun/heat, hydration and footwear planned; permission obtained for farm/factory visits; no student enters floodwater, pits or restricted industrial areas.\n4. **Diagrams are labelled ASCII maps, cross-sections and climographs in monospace blocks**, not surveyed maps. Students must still practise with a real atlas and topographic maps for WAEC mapwork; sketch maps in examinations need title, north point, scale statement and labelled features.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks outside these 10. Week 9 is integrated revision, Week 10 a timed original mock — no new topic in either."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Nigeria integrated: relief, drainage, climate', '["1", "Nigeria integrated: relief, drainage, climate", "Relief regions, river systems/basins, climate zones linked to farming/settlement", "Sketch map of Nigeria; linked explanation"]'::jsonb, '- **Week 1 — Nigeria integrated:** Basement complex and sedimentary basins, highlands/lowlands, Niger–Benue system and other basins, south–north climate/vegetation transect, links to agriculture, settlement and transport.', 'TOPIC: How relief, rivers and climate fit together in Nigeria

Nigeria''s relief (SS1–SS2 assumed) falls into highlands and lowlands. The **basement complex** (old crystalline rocks — granite, gneiss) forms the Western and Eastern Highlands, the Jos Plateau (highest area, cool climate) and the North Central Highlands. **Sedimentary basins** (younger layered rocks) form the Sokoto Basin (northwest), Chad Basin (northeast), Benue Trough (centre-east), Niger Delta and coastal lowlands (south) — the basins hold water, coal, limestone and oil/gas. Relief controls drainage direction, farming (plateau cool-climate crops, lowland rice/fadama), settlement and transport routes (passes, bridges).

Drainage: the **Niger–Benue system** dominates — Niger enters from the northwest, Benue from the east, they meet at Lokoja and flow south through the delta to the Atlantic. Other basins: Chad Basin rivers (Hadejia, Yobe) flowing inland to Lake Chad; coastal rivers (Cross, Imo, Ogun, Osun) short and fast to the sea; Sokoto–Rima system in the northwest. Rivers provide water supply, irrigation, hydroelectric power (Kainji, Jebba, Shiroro on the Niger system in outline), fishing, transport where navigable, and floodplain farming — and flood risk.

Climate transect south to north: equatorial/coastal south (rain most of the year, high humidity), Guinea savanna middle belt (distinct wet/dry seasons), Sudan savanna north (short wet season, long dry, harmattan), Sahel far north (semi-arid). The Inter-Tropical Convergence Zone (ITCZ) migration and the two air masses — moist southwesterly (maritime tropical) and dry northeasterly harmattan (continental tropical) — explain the seasons. Farming, vegetation (SS2), disease patterns, building styles and water problems all follow this transect.

```text
NIGERIA SCHEMATIC (not to scale)          N
        Sahel/Sudan: short rains, harmattan  ^
   Sokoto Basin      Chad Basin (Lake Chad)  |
        Jos Plateau (high, cool)             |
   Western Highlands   Benue Trough          |
        Niger \      / Benue                 |
               Lokoja (confluence)           |
        Eastern Highlands   Cross River      |
   coastal lowlands + NIGER DELTA -> Atlantic (south, wettest)
```

| Zone | Climate | Farming/settlement link |
|---|---|---|
| Coastal south/delta | Wet most of year | Oil palm, fishing, dense settlement, flood risk |
| Middle belt | Wet/dry seasons | Yam, maize, cassava, mixed farming |
| Northern savanna | Short wet season | Sorghum, millet, groundnut, cotton, livestock |
| Jos Plateau | Cool highland | Irish potato, vegetables, tin-mining history |

Worked example (rainfall gradient, teaching figures): Station A (south) 2,400 mm/year, Station B (north) 600 mm/year, distance 900 km. Gradient = (2,400 − 600) ÷ 900 = 2 mm per km northward decrease. Verified.

Summary: Basement highlands and sedimentary basins shape rivers; the ITCZ/air masses shape climate; together they explain farming and settlement patterns.

Practice:
1. Name Nigeria''s two main rock/relief divisions with one area each.
2. Trace the Niger–Benue system from entry to sea.
3. Explain harmattan using air masses.
4. Rainfall falls 1,800 mm over 600 km: gradient per km?

Answers:
1. Basement complex (Jos Plateau/Western Highlands); sedimentary basins (Niger Delta/Chad Basin).
2. Niger enters northwest, Benue from east, meet at Lokoja, flow south through delta distributaries to Atlantic.
3. Dry northeasterly continental tropical air from Sahara brings dust, low humidity, cool nights in dry season.
4. 1,800 ÷ 600 = 3 mm/km.'),
(2, 'Agriculture and food security in Nigeria', '["2", "Agriculture and food security in Nigeria", "Farming systems, crops/livestock zones, problems, food security, irrigation", "Case explanation; data interpretation"]'::jsonb, '- **Week 2 — Agriculture:** Subsistence/commercial, shifting cultivation, mixed farming, plantation, irrigation (fadama, dams), crop/livestock distribution, problems (inputs, credit, storage, climate), food security and solutions.', 'TOPIC: Farming systems, distribution, problems and solutions

Farming systems: **subsistence** (family labour, small plots, food first — shifting cultivation with fallow where land allows, bush fallowing, mixed cropping), **commercial** (plantations of cocoa, oil palm, rubber; mechanised grain farms; poultry/fish enterprises), **mixed farming** (crops + livestock, manure and draught/feed links), **irrigation farming** (fadama dry-season farming, dam schemes in outline), **pastoralism** (nomadic/semi-settled cattle herding in the north, transhumance for pasture/water). Distribution follows Week 1 climate: cocoa/oil palm/rubber south; yam/cassava/maize middle belt and south; sorghum/millet/groundnut/cotton north; cattle north, tsetse limits livestock in humid south.

Problems of Nigerian agriculture: small fragmented holdings, low mechanisation, poor inputs (seed, fertiliser cost/availability), credit access, storage losses and pests, poor rural roads/marketing, land tenure, climate variability/drought/flood, herder–farmer conflict over land/water in outline, ageing farm population/rural–urban migration. **Food security** means all people have physical and economic access to sufficient, safe, nutritious food at all times — availability, access, utilisation, stability. Solutions: irrigation expansion with maintenance, improved seed/extension, fertiliser/input supply, credit/cooperatives, storage/processing/value addition, rural roads, mechanisation hire services, climate-smart practices (drought-tolerant varieties, agroforestry, soil conservation SS2), livestock ranching/feed reserves in outline, data and early warning.

```text
CROP ZONES (schematic, south -> north)
 coast/delta: oil palm, fishing, cassava | south: cocoa, rubber, yam
 middle belt: yam, maize, cassava, rice  | north: sorghum, millet,
 groundnut, cotton, cattle (tsetse-free) | fadama/irrigation: dry-season veg/rice
Food security: AVAILABILITY + ACCESS + UTILISATION + STABILITY
```

| System | Features | Example |
|---|---|---|
| Shifting cultivation | Clear, burn, crop, fallow | Forest zone subsistence |
| Plantation | Large, single cash crop, wage labour | Cocoa, oil palm, rubber |
| Mixed farming | Crops + livestock integrated | Middle belt/north |
| Irrigation | Water controlled, dry-season crops | Fadama, dam schemes |

Worked example (yield and storage loss, teaching figures): 2 ha maize at 1.8 t/ha = 3.6 t harvested; 15% storage loss = 0.54 t; available = 3.6 − 0.54 = 3.06 t. Verified. Cutting loss is often cheaper than growing more.

Summary: Systems and crops follow climate; problems are inputs, credit, storage, roads and climate; food security is access as well as production.

Practice:
1. Distinguish subsistence from commercial farming.
2. Why is cattle rearing concentrated in the north?
3. Define food security; name its four pillars.
4. 5 ha at 2.4 t/ha, 10% loss: tonnes available?

Answers:
1. Subsistence: family labour, small scale, food for household. Commercial: large scale, wage labour/mechanisation, produce for sale/profit.
2. Drier climate, savanna pasture, absence/low tsetse (which transmits animal trypanosomiasis in humid south).
3. All people always have access to sufficient safe nutritious food; availability, access, utilisation, stability.
4. Harvest 12 t; loss 1.2 t; available 10.8 t.'),
(3, 'Industry, energy and minerals', '["3", "Industry, energy and minerals", "Industrial location, manufacturing types, power sources, mineral exploitation", "Location factors; case studies"]'::jsonb, '- **Week 3 — Industry/energy/minerals:** Location factors, agro-based/mineral-based/manufacturing, industrial centres, hydro/thermal/solar/wind energy, mineral exploitation benefits/problems.', 'TOPIC: Industrial location, power sources and mineral exploitation

Industrial location factors: raw materials (weight-losing industries near source — cement near limestone, sugar near cane), market (weight-gaining/bulky products near consumers — soft drinks, baking), power, labour (cost/skill), transport, water, capital, government policy (industrial estates, incentives), agglomeration (industries cluster for shared services). Types: **primary/extractive** (mining, quarrying), **manufacturing** (food processing, textiles, cement, steel, petrochemicals, vehicle assembly in outline), **construction**, and small-scale/cottage industries. Major centres in outline: Lagos–Ogun axis (largest concentration, port/market), Kano (textiles, food processing), Kaduna, Port Harcourt (oil/petrochemicals), Aba/Onitsha/Nnewi (commerce, small-scale manufacturing), Ibadan, Jos, Enugu (coal history). Verify current status before quoting any plant as operating.

Energy: hydroelectric (Niger system dams), thermal (gas/coal/oil), solar (high potential, especially north), wind (limited), biomass/firewood (major household source, deforestation link), nuclear (not in operation — do not assert). Power problems: generation/transmission shortfalls, gas supply, maintenance, losses, cost — effects on industry (generators raise costs) and households. Solutions: diversify (solar mini-grids, hydro rehabilitation), reduce losses, metering/payment discipline, energy efficiency.

Minerals (SS2 locations assumed): crude oil/gas (delta/offshore — revenue, foreign exchange, pollution, price volatility, Dutch-disease risk in outline), limestone (cement), coal (Enugu), tin/columbite (Jos), iron ore (Itakpe/Ajaokuta area), gold, lead/zinc, kaolin, barytes. Benefits: revenue, jobs, raw materials, infrastructure. Problems: environmental degradation, health, displacement, illegal mining, exhaustion, price swings. Management: regulation, reclamation, local processing/value addition, diversification, community agreements, safety enforcement.

```text
LOCATION LOGIC
 weight-losing (cement, sugar) -> near RAW MATERIAL
 weight-gaining/bulky (drinks)  -> near MARKET
 footloose (electronics)        -> labour, power, transport, policy decide
Energy mix: hydro + gas thermal + solar growing + biomass (households)
```

| Industry | Location pull | Nigerian example type |
|---|---|---|
| Cement | Limestone + market/transport | Near limestone deposits |
| Petrochemicals | Oil/gas + port | Niger Delta coast |
| Soft drinks | Market (bulky) | Major cities |
| Textiles | Cotton/labour/market history | Kano/Kaduna in outline |

Worked example (location cost, teaching figures): factory needs 10 t raw material making 4 t product (weight-losing). Transport ₦5,000/t over the route either way: at raw material, ship 4 t product = ₦20,000; at market, ship 10 t raw material = ₦50,000. Saving ₦30,000 by locating at source. Verified.

Summary: Weight change, market, power, labour and policy locate industry; energy and minerals bring revenue with environmental cost to manage.

Practice:
1. Why do cement plants locate near limestone?
2. State four industrial location factors.
3. Two benefits and two problems of oil exploitation.
4. Weight-losing industry: 20 t in, 5 t out, transport ₦4,000/t: cost at source vs market?

Answers:
1. Weight-losing: limestone bulky/heavy, cement lighter; cheaper to ship product.
2. Raw materials, market, power, labour, transport, water, capital, policy (any four).
3. Benefits: revenue/foreign exchange, jobs/infrastructure. Problems: spills/pollution, gas flaring, displacement, price volatility (any two each).
4. At source ship 5 t = ₦20,000; at market ship 20 t = ₦80,000.'),
(4, 'Transport, trade and tourism', '["4", "Transport, trade and tourism", "Modes compared, ports/airports, internal/external trade, tourism potentials/problems", "Comparison tables; sketch maps"]'::jsonb, '- **Week 4 — Transport/trade/tourism:** Road/rail/water/air/pipeline comparison, seaports and airports in outline, trade balance, ECOWAS trade, tourism assets/problems/development.', 'TOPIC: Modes compared, ports, trade patterns and tourism development

Transport modes compared: **road** (flexible, door-to-door, dominant for passengers/freight, congestion/accidents/road condition), **rail** (bulk, long distance, cheaper per tonne-km, fixed routes, rehabilitation in outline), **water** (cheapest bulk, ports/inland waterways Niger–Benue, slow, seasonal depth), **air** (fastest, expensive, perishables/passengers, airports in major cities), **pipeline** (oil/gas, continuous, vandalism/theft risk). Choice depends on distance, bulk, value, speed, terrain and cost. Seaports in outline: Lagos (Apapa/Tin Can), Onne/Port Harcourt, Warri, Calabar, Lekki deep seaport — verify current status. Transport problems: poor maintenance, congestion, safety, funding, intermodal links; solutions: maintenance culture, rail/water revival for bulk, traffic management, safety enforcement, private participation.

Trade: internal trade moves food north–south and manufactured goods city–rural; external trade exports (oil/gas dominant, cocoa, sesame, etc. in outline) and imports (machinery, vehicles, food, refined products historically). **Balance of trade** = exports − imports; surplus positive, deficit negative. Diversification (non-oil exports, local refining/manufacturing) reduces oil-price vulnerability. ECOWAS promotes West African free movement/trade (Week 8); smuggling and border infrastructure are challenges in outline.

Tourism: assets — beaches/coast, waterfalls (Erin-Ijesha, Gurara in outline), plateau/hill scenery, wildlife/national parks (Yankari, Cross River), cultural festivals, historic sites (Benin, Ile-Ife, Kano walls in outline), conferences/business travel. Benefits: foreign exchange, jobs, infrastructure, cultural preservation. Problems: infrastructure, security perception, funding, seasonality, environmental pressure. Development: access roads, accommodation standards, marketing, safety, community involvement, conservation funding.

```text
MODE CHOICE:  bulk+cheap+slow = water/rail | flexible = road
              fast+valuable = air           | oil/gas continuous = pipeline
Trade: exports - imports = balance (surplus + / deficit -)
```

| Mode | Advantage | Disadvantage | Best for |
|---|---|---|---|
| Road | Flexible, door-to-door | Congestion, accidents | Passengers, general freight |
| Rail | Bulk, long distance | Fixed route | Bulk freight, mass transit |
| Water | Cheapest bulk | Slow, seasonal | Oil, bulk imports/exports |
| Air | Speed | Cost | Passengers, perishables |

Worked example (trade balance, teaching figures): exports ₦900 billion, imports ₦1,100 billion: balance = 900 − 1,100 = −₦200 billion (deficit). Verified.

Summary: Match mode to cargo; trade balance is exports minus imports; tourism needs access, safety and conservation together.

Practice:
1. Best mode for 10,000 t of cement Lagos–Kano, and why not air?
2. Define balance of trade; exports 500, imports 350: balance?
3. Three tourism assets and two problems in Nigeria.
4. Two transport problems and solutions.

Answers:
1. Rail (or road/rail combination): bulk, long distance, cost per tonne; air far too expensive for bulk.
2. Exports − imports; 500 − 350 = +150 (surplus, units as given).
3. Assets: waterfalls, national parks/wildlife, beaches, festivals, historic sites. Problems: infrastructure, security, funding, marketing (any).
4. Poor maintenance/congestion/safety; funded maintenance, modal shift to rail/water, enforcement/traffic management.'),
(5, 'World climate types and climographs', '["5", "World climate types and climographs", "Equatorial, savanna, desert, Mediterranean, temperate; climograph construction/reading", "Climograph drawing and interpretation"]'::jsonb, '- **Week 5 — World climates:** Controls revisited at world scale, five climate types with characteristics, vegetation, human activities; climograph construction, annual range, rainfall totals.', 'TOPIC: Five climate types, construction and interpretation of climographs

Meaning: A climograph shows monthly temperature (line) and rainfall (bars) for a station. Reading it — totals, range, season pattern — identifies climate type and human activities possible.

Climate types:
1. **Equatorial** (Amazon, Congo Basin, coastal West Africa): hot all year (~26–28°C, small annual range), heavy rain all year (>2,000 mm, double maximum near equator), rainforest, plantation agriculture, disease/humidity challenges.
2. **Savanna/tropical continental** (northern Nigeria, East African savanna): hot, distinct wet/dry seasons, rain 500–1,500 mm, grassland with scattered trees, grazing/cereal farming, drought risk in dry season.
3. **Hot desert** (Sahara, Arabian, Australian interior): very hot days, cold nights (large diurnal range), rain <250 mm unreliable, sparse vegetation, oases/irrigation, nomadism, mineral/oil wealth in places.
4. **Mediterranean** (Mediterranean coast, Cape Town, California, SW Australia): hot dry summers, mild wet winters (rain in winter — the reverse pattern), sclerophyll vegetation, vines/olives/citrus, tourism.
5. **Temperate** (NW Europe oceanic: mild, rain all year; continental interiors: hot summers, cold winters, larger annual range): deciduous forest/grassland, mixed farming, dense settlement/industry in outline. Polar/tundra and mountain climates in outline only.

Climograph technique: rainfall bars from zero, temperature line on second axis, months labelled, title with station; calculate annual rainfall total (sum bars), annual temperature range (hottest − coldest month), mean temperature; describe season pattern with figures; infer hemisphere (hottest month July = northern, January = southern), climate type, vegetation and farming.

```text
CLIMOGRAPH (schematic savanna station)
Rain mm ^  |        ### ###          Temp line: high all year, dip in rains
        |        ### ### ###        Rain: wet season peak, dry months ~0
        |    ##  ### ### ###  ##
        +----------------------------> J F M A M J J A S O N D
Reading: total rain = sum bars; range = hottest - coldest month
```

| Climate | Rain pattern | Temp range | Vegetation/activity |
|---|---|---|---|
| Equatorial | Heavy, all year | Small | Rainforest, plantations |
| Savanna | Wet/dry seasons | Moderate | Grassland, cereals/livestock |
| Hot desert | <250 mm, unreliable | Large diurnal | Sparse, oases, nomadism |
| Mediterranean | Winter rain | Moderate | Vines/olives, tourism |
| Temperate oceanic | All year, moderate | Moderate | Deciduous, mixed farming |

Worked example (teaching station): monthly rain (mm) 0,0,10,40,120,220,300,280,180,60,10,0. Total = 1,220 mm. Hottest month 32°C, coldest 24°C: annual range = 8°C. Wet season roughly May–September, northern-hemisphere savanna. Verified sum: 10+40=50, +120=170, +220=390, +300=690, +280=970, +180=1,150, +60=1,210, +10=1,220.

Summary: Totals, range and season pattern identify climate; Mediterranean winter rain and equatorial all-year rain are the classic contrasts.

Practice:
1. Station rain total 2,600 mm, range 2°C, rain all year: climate type?
2. Winter rain, dry hot summer: climate and two crops.
3. Monthly temps hottest 28°C, coldest −2°C: annual range? Likely climate?
4. Hottest month January: hemisphere? Explain.

Answers:
1. Equatorial.
2. Mediterranean; vines/grapes, olives, citrus (any two).
3. Range 30°C; temperate continental (cold winter).
4. Southern hemisphere — seasons reversed, summer in January.'),
(6, 'Environmental hazards and climate change', '["6", "Environmental hazards and climate change", "Flooding, erosion, desertification, drought; causes, effects, management", "Hazard case answers"]'::jsonb, '- **Week 6 — Hazards/climate change:** Flood (coastal, riverine, urban), gully erosion, desertification, drought, heat; vulnerability, mitigation/adaptation, Nigerian cases in outline.', 'TOPIC: Flooding, erosion, desertification, drought and responses

Meaning: A hazard becomes a disaster when it meets vulnerability — people, property and livelihoods exposed with low capacity to cope. Management reduces exposure and vulnerability, not only the hazard.

Hazards in Nigeria and responses:
1. **Flooding:** riverine (Niger–Benue floodplains, heavy rain/dam releases in outline), coastal (sea-level rise, storm surge, delta subsidence), urban (blocked drains, building on floodplains/wetlands, intense rain). Effects: deaths, displacement, disease, crop/property loss. Management: floodplain zoning, drainage maintenance, early warning, embankments/dredging where appropriate, wetland/mangrove protection, resilient building, insurance/relief planning. Never enter floodwater.
2. **Gully erosion** (southeast especially): intense rain on fragile soils, deforestation, poor drainage/construction; gullies swallow land/roads/houses. Control: vegetation cover, contour/terrace, check dams, proper drainage channels, land-use planning (SS2 soil conservation link).
3. **Desertification/drought** (far north/Sahel): rainfall variability, overgrazing, deforestation/firewood, over-cultivation; effects: crop failure, livestock loss, migration, conflict over resources. Responses: afforestation/shelter belts (Great Green Wall in outline), drought-tolerant crops, water harvesting/irrigation efficiency, grazing management, alternative energy, early warning and food reserves.
4. **Climate change:** greenhouse gases (CO₂, methane) from fossil fuels, deforestation, agriculture; warming, sea-level rise, changing rainfall, heat stress. Mitigation: renewable energy, efficiency, afforestation, public transport, methane control. Adaptation: flood/drought planning, climate-smart agriculture, resilient infrastructure, health preparedness. Nigeria''s dual challenge: development needs with low historical emissions — state both mitigation and adaptation.
5. Hazard answer structure: type/cause → area/example → effects (social, economic, environmental) → management (before/during/after) → evaluation (cost, feasibility, community role).

```text
DISASTER RISK: HAZARD x EXPOSURE x VULNERABILITY, reduced by capacity to cope
flood + houses on floodplain, blocked drains -> disaster
flood + zoning, warning, wetlands, raised building -> reduced loss
Desertification chain: drought + overgrazing/deforestation -> bare soil
  -> wind/water erosion -> poorer land -> more pressure (feedback loop)
```

| Hazard | Main causes | Management |
|---|---|---|
| Urban flooding | Blocked drains, floodplain building, intense rain | Drainage, zoning, warning, wetlands |
| Gully erosion | Fragile soil, deforestation, runoff | Cover, terraces, check dams, drainage |
| Desertification | Drought, overgrazing, tree loss | Shelter belts, grazing control, water harvesting |
| Climate change | Greenhouse gases, deforestation | Mitigation + adaptation |

Worked example (runoff, teaching figures): 50 mm rain on 1 ha (10,000 m²) = 0.050 × 10,000 = 500 m³ water; if 60% runs off on paved/blocked ground, runoff = 300 m³ to drains/streets. Verified — explains urban flash flooding.

Summary: Cause–effect–management with vulnerability named; mitigation cuts emissions, adaptation cuts harm.

Practice:
1. Distinguish hazard from disaster.
2. Three causes of urban flooding; three controls.
3. Explain desertification feedback loop.
4. Mitigation vs adaptation with one example each.

Answers:
1. Hazard: potentially damaging event/process. Disaster: hazard impacts vulnerable people/property causing serious loss.
2. Blocked drains, building on floodplains/wetlands, intense rain/paved surfaces; drainage maintenance, zoning, early warning, wetland protection (any three each).
3. Vegetation loss exposes soil; erosion reduces fertility/water holding; poorer land supports less vegetation; cycle worsens.
4. Mitigation: solar energy/afforestation (cut emissions). Adaptation: flood zoning/drought crops (reduce harm).'),
(7, 'Advanced mapwork', '["7", "Advanced mapwork", "Topographic interpretation, cross-sections, intervisibility, drainage/settlement siting", "Timed mapwork calculations"]'::jsonb, '- **Week 7 — Mapwork:** Contours, gradient, cross-section, vertical exaggeration, intervisibility, river/settlement/transport interpretation from topographic maps, sketch-map technique.', 'TOPIC: Topographic interpretation, cross-sections, intervisibility and sketch maps

Meaning: WAEC mapwork tests measuring, calculating and interpreting a topographic map. Technique is marks: state method, convert scale, give units, and tie interpretation to evidence on the map (contours, symbols, drainage, settlement pattern).

Core skills:
1. Scale/distance/direction (SS1 assumed, now timed): representative fraction conversion, straight and curved distance (string/paper edge), bearing clockwise from north, back bearing ±180°, grid references (eastings before northings, four- then six-figure).
2. Contours and relief: close contours = steep, wide = gentle; V-shapes point upstream in valleys, U/rounded on spurs; hill, ridge, saddle/col, plateau, escarpment, cliff recognised from pattern; spot heights and triangulation pillars.
3. Gradient = vertical interval ÷ horizontal distance (same units), expressed as 1 in X or percentage. Worked example: rise 120 m over 2.4 km (2,400 m): gradient = 120 ÷ 2,400 = 1 in 20 = 5%. Verified.
4. Cross-section: draw line between points, mark contour crossings on paper edge, transfer to graph with vertical scale chosen and stated, plot heights, join smoothly, label features (river, road, settlement), title and scales. Vertical exaggeration = vertical scale ÷ horizontal scale; state it — exaggeration distorts slopes.
5. Intervisibility: draw cross-section between observer and target; if intervening ground rises above the sight line, not intervisible. Drainage interpretation: pattern (dendritic, radial, trellis, centripetal), direction, valley form, floodplain width. Settlement siting: water, relief, route junction, defence, soil — evidence from map symbols/contours. Land use from symbols/vegetation, transport route choice (gradient, bridging point, passes).

```text
CROSS-SECTION A-B
height ^        hill
       |      _/‾‾\__        river in valley, road on gentle slope
       |   _-/       \___\/‾‾‾ settlement on flat, near water/road
       +--------------------------------> distance A -> B
contours close = steep | contours wide = gentle | V points upstream
```

| Feature | Contour evidence | Interpretation |
|---|---|---|
| Steep slope | Contours close together | Escarpment/cliff if very close |
| Valley | V-shaped contours, stream | V points upstream |
| Spur | Rounded/U contours | High ground between valleys |
| Plateau | Wide contours on top, close at edge | Flat top, steep sides |

Worked example (scale): map scale 1:50,000; measured distance 6.0 cm: ground = 6.0 × 50,000 = 300,000 cm = 3.0 km. Area: 1 cm² on map = (0.5 km)² = 0.25 km². Verified.

Summary: Measure, convert, calculate with units, interpret from contour/symbol evidence; cross-sections need both scales and labels.

Practice:
1. Scale 1:25,000, map distance 8.0 cm: ground distance.
2. Rise 90 m over 1.8 km: gradient as 1 in X.
3. Bearing from A to B is 070°: back bearing?
4. How do contours show a valley and a steep slope?

Answers:
1. 8.0 × 25,000 = 200,000 cm = 2.0 km.
2. 90 ÷ 1,800 = 1 in 20.
3. 070 + 180 = 250°.
4. Valley: V-shaped contours pointing upstream, stream along floor. Steep: contours close together.'),
(8, 'Regional geography', '["8", "Regional geography", "Nigeria zones compared, West Africa/ECOWAS, one world region comparison", "Regional comparison essays"]'::jsonb, '- **Week 8 — Regions:** Nigeria north/central/south compared; West Africa physical/human outline and ECOWAS; comparison with a contrasting world region (e.g. Mediterranean or temperate) using the Week 5 climates.', 'TOPIC: Nigeria zones compared, West Africa and ECOWAS, world comparison

Meaning: Regional geography compares areas by the same headings — location, relief, climate, vegetation, resources, population, economy, problems — so comparison points match.

Comparisons:
1. Nigeria north/central/south: north (savanna/Sahel, cereals/livestock, irrigation need, desertification), central/middle belt (transition, yam/maize, mixed farming, mineral/transport corridor), south (forest/coast, tree crops, oil/delta, ports, flooding/erosion). Unity through trade, migration, federal institutions; challenges of balanced development in outline — answer geographically, not politically.
2. West Africa: coastal forest to Sahel transect mirrors Nigeria; Niger River shared basin; resources (oil, cocoa, gold, bauxite in outline by country — verify before printing specifics); ECOWAS aims: free movement of people/goods, trade liberalisation, common infrastructure, peace/security cooperation. Challenges: infrastructure, border procedures, differing currencies/languages, security.
3. World comparison (choose one contrast): Mediterranean region (winter rain, vines/olives/tourism, water scarcity in summer) versus Nigeria savanna (summer rain, cereals/livestock, dry-season water scarcity) — same headings, opposite rainfall season. Or temperate NW Europe (mild, rain all year, mixed farming/industry, ageing population) versus Nigeria (tropical, young population, agriculture/oil). Comparison must be point-by-point, not two separate essays.
4. Regional answer structure: sketch map first (title, north, labelled features), then headings in same order for each region, explicit comparative words (whereas, similarly, in contrast), conclusion judging similarity/difference.

```text
WEST AFRICA TRANSECT (schematic)
Atlantic coast: forest, ports, cocoa/oil | savanna: cereals, livestock
Sahel: semi-arid, pastoralism, desertification | Sahara: desert, oases
ECOWAS: free movement + trade + infrastructure + security cooperation
```

| Heading | Northern Nigeria | Southern Nigeria |
|---|---|---|
| Climate | Short wet season, harmattan | Long wet season, humid |
| Vegetation | Sudan/Sahel savanna | Rainforest/mangrove |
| Farming | Sorghum, millet, cattle | Cocoa, oil palm, fishing |
| Main hazard | Drought/desertification | Flooding/erosion |
| Resources | Groundnut, cotton, livestock | Oil/gas, timber, ports |

Worked example (comparison data, teaching figures): Region A rainfall 1,800 mm, Region B 600 mm: A receives 1,800 ÷ 600 = 3 times B''s rainfall; difference = 1,200 mm. State both ratio and difference where useful. Verified.

Summary: Same headings, point-by-point comparison, sketch map first, comparative language throughout.

Practice:
1. Compare north and south Nigeria by climate, farming and hazard.
2. Three ECOWAS aims; two challenges.
3. Mediterranean vs savanna rainfall season contrast.
4. Why must comparison use same headings?

Answers:
1. North: short rains/harmattan, sorghum/millet/cattle, drought/desertification. South: long rains/humid, cocoa/oil palm/fishing, flooding/erosion.
2. Free movement, trade liberalisation, infrastructure, security; infrastructure gaps, border procedures, currency/language differences, security (any).
3. Mediterranean rain in winter, dry summer; savanna rain in summer (wet season), dry winter.
4. Ensures like-for-like points and explicit comparison, earning comparison marks.


### Examination focus — sketch maps, data and case answers (Weeks 1–8)
Sketch maps should be drawn before essay text, large enough to label, with title, north point, outline shape recognisable, and only features the question needs: relief or climate zones, Niger–Benue drainage, crop/industrial centres, ports or hazard areas. Labelling everything known wastes time and clutters marks; labelling nothing relevant earns none. Data questions require figures quoted from the table, climograph or map, with working for totals, ranges, gradients, density or trade balance, and a conclusion tied to those figures. Describing a trend without values, or calculating without interpreting, each loses half the available credit. Case answers — agriculture, industry, transport, tourism, hazards — follow the same chain: location/example, factors or causes, effects or importance, problems, solutions, and a brief judgement of the most important factor or most feasible solution. Nigerian examples must be geographically plausible and hedged where current status is uncertain; do not invent production statistics, population figures or completion dates. Comparison answers use identical headings for both regions or modes and comparative language in every paragraph. Mapwork answers state scale conversion before distance, bearing direction clockwise from north, gradient units converted to the same measure, and interpretation evidence quoted from contours or symbols rather than general knowledge. Cross-sections need both scales, vertical exaggeration where required, labelled features along the line, and a smooth profile through plotted heights. In climographs, rainfall bars start at zero, temperature uses its own axis, and hemisphere, climate type, vegetation and farming are inferred from season pattern, total and range together — not from one month alone.
 Time is allocated by marks, and unfinished comparison or mapwork sections are returned to only after every compulsory part has been attempted and checked for labels, units, north point and quoted evidence.

Fieldwork and local-study answers, where set, should state the question investigated, site and sampling method, data collected, presentation (table, graph, sketch map or photograph description), pattern found, explanation, limitations and conclusion. Sampling must be described as random, systematic or stratified with a reason, and safety, permission and weather conditions named where relevant. A local study that only describes a place without data, method or evaluation earns description credit only; the strongest answers test an expectation against evidence and admit where the evidence is weak, biased or incomplete. The same discipline applies to questionnaire work: sample size, question wording, non-response and leading questions all affect reliability and should be evaluated honestly rather than hidden.'),
(9, 'Integrated revision', '["9", "Integrated revision", "Linked physical/human/mapwork questions, error log, timing", "Whole-syllabus circuits"]'::jsonb, '- **Week 9 — Revision:** Linked circuits, climograph/mapwork drills, error log, timing by marks.', 'TOPIC: Linked physical, human and mapwork revision

Meaning: Revision links themes as WAEC/NECO papers do. No new topic; every answer uses a sketch map/diagram, figures and named examples.

Revision circuits:
1. Physical: landforms, soils, vegetation, climate types/climographs, hazards — diagram labelled, process explained in order.
2. Human: population, settlement, agriculture, industry, transport/trade/tourism — location factors and case examples.
3. Nigeria/regions: sketch map of Nigeria from memory (relief, Niger–Benue, climate zones, major centres in outline), regional comparison headings.
4. Mapwork drill: one distance/bearing/gradient set, one cross-section, one interpretation paragraph with map evidence — timed.
5. Data drill: climograph totals/range, population density/dependency (SS2), trade balance, rainfall gradient — working shown, units stated.
6. Error log: topic, mistake type (fact, calculation, diagram labels, map evidence, timing), correction, retest date. Command words: define, describe, explain, compare, assess/evaluate (judge with evidence both sides), sketch (labelled, not to scale).

```text
ANSWER SHAPE: sketch/diagram -> points in order -> named example/figures
              -> link to human activity/problem -> conclusion/judgement
Mapwork: measure -> convert scale -> calculate -> unit -> interpret evidence
```

| Circuit | Must produce | Time guide |
|---|---|---|
| Sketch maps | Nigeria + one region | 20 min |
| Climograph/data | Totals, range, interpretation | 20 min |
| Mapwork | Calculations + cross-section | 30 min |
| Essay plan | Two comparison plans | 20 min |
| Objective sweep | 40 questions, error log | 30 min |

Worked example (timing): 2-hour paper, 100 marks: 1.2 min/mark; 20-mark question ≈ 24 min. Verified — confirm actual paper length/marks and mapwork allocation from the current syllabus.

Summary: Diagram first, figures and examples in every answer, map evidence quoted, time by marks.

Practice:
1. State the answer shape for a hazard question.
2. A 10-mark mapwork question in a 100-mark 2-hour paper: time?
3. Assess vs describe: difference?
4. Density: 45,000 people in 150 km².

Answers:
1. Type/cause, area/example, effects, management, evaluation.
2. 12 minutes.
3. Describe: what/where in order. Assess: judge importance/effectiveness with evidence both sides and conclusion.
4. 45,000 ÷ 150 = 300 people/km².'),
(10, 'Mock examination', '["10", "Mock examination", "Timed original paper with mapwork, answers, technique", "WAEC/NECO rehearsal"]'::jsonb, '- **Week 10 — Mock:** No new topic. Timed original mock including mapwork calculations, full answers and WAEC/NECO technique.', 'TOPIC: Original mock paper, answers, marking guide and technique

Meaning: An original, timed rehearsal in WAEC/NECO style including mapwork calculations. Confirm current official paper structure, duration and map materials before sitting; this mock is practice, not a prediction.

**Section A — Objective (answer all; 1 mark each).**
1. Niger and Benue meet at: A Onitsha B Lokoja C Makurdi D Jebba
2. Harmattan is caused by: A maritime tropical air B continental tropical air C polar air D monsoon from Asia
3. Food security pillar not listed: A availability B access C stability D export
4. Cement industry locates mainly near: A limestone B coal only C seaport only D university
5. Cheapest bulk transport: A air B road C water D pipeline for passengers
6. Mediterranean rain falls mainly in: A summer B winter C harmattan D all year equally
7. Urban flooding is worsened by: A wetlands B blocked drains C zoning D early warning
8. Close contours indicate: A flat land B gentle slope C steep slope D river
9. ECOWAS promotes: A closed borders B free movement/trade C single army only D desertification
10. Gradient 60 m over 3 km is: A 1 in 5 B 1 in 20 C 1 in 50 D 1 in 500

**Section B — Theory/mapwork (answer Question 1 and any three others; 20 marks each).**
1. Mapwork (teaching map data): scale 1:50,000. (a) Map distance school–river 7.0 cm: ground distance. (4) (b) Bearing school to market 115°: back bearing. (4) (c) Rise 150 m over 3.0 km: gradient 1 in X and %. (6) (d) Explain how contours show valley, spur and steep slope; state cross-section steps. (6)
2. (a) With a sketch map, explain Nigeria''s south–north climate transect and farming links. (12) (b) State four problems of Nigerian agriculture and solutions. (8)
3. (a) Explain industrial location factors with Nigerian examples. (12) (b) Compare road and rail transport. (8)
4. (a) Station rain (mm): 0,0,20,60,140,240,320,300,200,80,20,0; hottest 33°C, coldest 25°C. Total rain, annual range, climate type with reasons. (10) (b) Contrast Mediterranean climate. (10)
5. (a) Explain causes, effects and management of flooding in Nigeria. (12) (b) Compare northern and southern Nigeria by climate, farming and hazard. (8)

**Answers and marking guide.**
Section A: 1 B, 2 B, 3 D, 4 A, 5 C, 6 B, 7 B, 8 C, 9 B, 10 C (60 ÷ 3,000 = 1 in 50). One mark each.
Section B: one mark per point; sketch maps earn title/north/label points. Q1(a) 7.0 × 50,000 = 350,000 cm = 3.5 km. (b) 115 + 180 = 295°. (c) 150 ÷ 3,000 = 1 in 20 = 5%. (d) V contours upstream, rounded spur, close contours steep; cross-section: line, contour crossings, transfer, vertical scale stated, plot, join, label. Q2(a) ITCZ/air masses, zones south–north, crops/livestock per zone, sketch labelled. (b) inputs, credit, storage, roads, climate, tenure with matching solutions. Q3(a) raw material, market, power, labour, transport, policy with examples (cement/limestone, drinks/market, petrochemicals/delta). (b) flexibility/cost/bulk/distance comparison point-by-point. Q4(a) total: 20+60+140+240+320+300+200+80+20 = 1,380 mm; range 33 − 25 = 8°C; savanna — hot, wet/dry seasons, northern hemisphere peak mid-year. (b) winter rain/dry summer, vines/olives/tourism vs savanna summer rain/cereals. Q5(a) riverine/coastal/urban causes, effects, zoning/drainage/warning/wetlands management with evaluation. (b) same-heading comparison as Week 8 table.

**Technique:** read the whole paper and map first; compulsory/mapwork question timed strictly; sketch map/diagram before essay text; figures and named examples in every answer; mapwork working with scale conversion and units; comparison point-by-point with comparative words; leave no objective blank; final check for north point, labels, units and attempted sub-questions.

Summary: The mock tests Nigeria integrated, human geography, climates, hazards, regions and mapwork together — SS3 standard is linked explanation with map evidence under time.

Practice (post-mock): rework every lost mark from the error log within 48 hours; redraw sketch maps unaided; redo mapwork calculations without the guide.

Answers: see marking guide; a reworked answer counts only when it earns the guide''s points unaided.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'geography' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'agricultural-science', 'Agricultural Science', 'agriculture', 15, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Practical/field safety:** supervised school-farm work only; wash hands after soil, manure, animals or chemicals; pesticides, herbicides, veterinary drugs and fertiliser concentrates are teacher/adult-handled with label directions, protective equipment, locked storage and no student mixing/spraying unless the approved practical and supervision explicitly allow it; never taste farm chemicals or treated seed; sharp tools, machinery, ponds, beehives and large animals adult-supervised with agreed boundaries; report cuts, stings, spills and animal incidents at once. No student administers injections or handles sick animals — health work is observation, records and charts.\n- **Money figures** in budgets/prices are round teaching examples, not current market prices; confirm local prices before any real enterprise decision. Calculations show working and units (ha, kg, ₦, %).\n- **Diagram standard:** monospace teaching diagrams here; in examinations draw labelled plans/sections (soil profile, irrigation layout, housing, digestive system) with title and key features.\n- Week 9 is integrated revision, Week 10 an original mock — no new topic in either."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Soil physics, irrigation and drainage', '["1", "Soil physics, irrigation and drainage", "Calculate water needs; compare irrigation/drainage methods", "Soil-moisture/plot exercise", "Soil samples, tapes, cans"]'::jsonb, '- **Week 1 — Soil/water:** Texture/structure revisited as water behaviour, field capacity/wilting point, infiltration, irrigation methods/scheduling, drainage, salinity in outline.', 'TOPIC: Soil water behaviour, irrigation methods and scheduling, drainage

Meaning: Crops need water in the root zone, neither drought nor waterlogging. Soil physics explains how texture, structure and organic matter store and release water; irrigation adds water, drainage removes excess.

Soil water:
1. Soil water forms: gravitational water drains quickly through large pores; capillary water is held in small pores, of which only the fraction between field capacity and permanent wilting point is plant-available; hygroscopic water held tightly on particles is unavailable. Field capacity is water held after free drainage; permanent wilting point is where plants cannot recover; available water = field capacity − wilting point. Sandy soils drain fast, hold little; clay holds much but drains/aerates poorly; loam with organic matter balances both.
2. Infiltration rate falls as soil wets/compacts; surface crusting, slope and cover decide runoff/erosion. Mulch, cover crops, contour practices and organic matter improve infiltration and storage (SS 2 conservation link).
3. Irrigation methods: surface (furrow, basin, border — cheap, labour/water losses, levelling needed), sprinkler (even, costly, wind/evaporation losses, disease splash), drip/trickle (water to root zone, highest efficiency, clogging/cost, fertigation possible), subsurface in outline. Choice by crop, soil, water quantity/quality, slope, cost, skill.
4. Scheduling: irrigate before wilting, replace evapotranspiration losses, avoid wetting foliage late (disease), check soil moisture by feel/auger/tensiometer in outline. Worked example: crop needs 5 mm/day; plot 0.5 ha = 5,000 m². Volume/day = 0.005 m × 5,000 = 25 m³ = 25,000 litres. At drip efficiency 90%, supply = 25 ÷ 0.90 ≈ 27.8 m³/day. Verified.
5. Drainage: surface drains, subsurface tile/pipe drains in outline, raised beds/ridges in wet areas; removes waterlogging, improves aeration/root growth, controls salinity where irrigation water leaves salts. Salinity: excess salts raise osmotic pressure, plants wilt despite wet soil; manage by leaching with drainage, salt-tolerant crops, water quality testing.

**Labelled diagram — soil water and drip layout:**
```text
Soil pores: large = gravitational (drains) | small = capillary (available)
            film on particles = hygroscopic (unavailable)
Drip layout: [tank/pump]--filter--main line--laterals with emitters at roots
             mulch over soil; check emitters for clogging weekly
Field capacity ---- available water ---- wilting point
```

| Method | Efficiency (outline) | Best for | Main problem |
|---|---|---|---|
| Furrow/basin | Low–medium | Rice, vegetables, level land | Losses, levelling, labour |
| Sprinkler | Medium | Cereals, pasture, vegetables | Cost, wind, evaporation |
| Drip | High | Vegetables, orchards, dry areas | Clogging, initial cost |

Summary: Available water is between field capacity and wilting point; match irrigation method to crop/soil/cost; drainage and salinity control complete water management.

Practice:
1. Define field capacity, wilting point, available water.
2. Crop needs 4 mm/day on 1 ha: volume in m³/day?
3. Compare drip and furrow irrigation (two points each).
4. Why does saline soil wilt crops despite water present?

Answers:
1. Water held after free drainage; point plants cannot recover; difference available to plants.
2. 0.004 × 10,000 = 40 m³/day.
3. Drip: high efficiency, root-zone delivery; clogging/cost. Furrow: cheap/simple; losses, levelling/labour.
4. High salt concentration raises osmotic pressure; roots cannot absorb water easily (physiological drought).'),
(2, 'Crop physiology and climate-smart production', '["2", "Crop physiology and climate-smart production", "Explain growth factors, protected cropping, adaptation choices", "Growth-data exercise", "Charts, seedlings"]'::jsonb, '- **Week 2 — Crop physiology:** Photosynthesis/respiration balance, growth stages, temperature/light/water/nutrient limits, greenhouse/nursery protection, climate-smart adaptation.', 'TOPIC: Growth factors, protected cropping and adaptation to climate variability

Meaning: Yield is growth accumulated over time: photosynthesis minus respiration, partitioned to the harvested part. Managing light, temperature, water, nutrients and pests keeps growth near its potential.

Physiology and management:
1. Growth stages: germination (water, oxygen, temperature), vegetative growth (leaf area builds), flowering/pollination (sensitive to heat/drought), grain/fruit filling (water/nutrients critical), maturity/senescence. Stress at flowering/filling costs more yield than early stress — schedule water/fertiliser accordingly.
2. Limiting factors: light (spacing, weeds, orientation), temperature (planting date, variety maturity), water (Week 1), nutrients (soil test, split application), CO₂ rarely limiting in field. Harvest index = economic yield ÷ total biomass; modern varieties partition more to grain.
3. Worked example: maize biomass 12 t/ha, grain 4.8 t/ha: harvest index = 4.8 ÷ 12 = 0.40 (40%). Plant population: spacing 75 cm × 25 cm, one plant/stand: area/plant = 0.75 × 0.25 = 0.1875 m²; population = 10,000 ÷ 0.1875 ≈ 53,333 plants/ha. Verified.
4. Protected cropping: nursery shade, greenhouse/screenhouse (vegetables, seedlings), mulching, windbreaks, netting against insects/birds. Benefits: season extension, quality, pest exclusion; costs: structure, ventilation/heat, disease humidity, skill. Ventilate, sanitise, rotate even under protection.
5. Climate-smart agriculture: drought/heat/flood-tolerant varieties, early-maturing varieties escaping terminal drought, adjusted planting dates with forecasts, agroforestry, soil cover/organic matter, water harvesting, diversification (crops + livestock + trees), index insurance in outline, early-warning information. Mitigation co-benefits: trees, efficient fertiliser use, reduced burning.

**Labelled diagram — growth and limiting factors:**
```text
Growth curve: slow start -> rapid vegetative -> flowering (sensitive)
              -> filling -> maturity        yield = biomass x harvest index
Limiting factor: the scarcest input caps yield (light/water/N/temperature)
   [light][water][nutrients][pests] -> raise the limiting one first
```

| Stage | Critical need | Stress effect |
|---|---|---|
| Germination | Water, oxygen, warmth | Poor stand |
| Vegetative | Nitrogen, water, light | Small leaf area |
| Flowering | Water, moderate temperature | Poor pollination, abortion |
| Filling | Water, potassium, leaf health | Small/shrivelled grain |

Summary: Protect flowering/filling, raise the limiting factor first, and adapt variety/date/water/soil cover to climate risk.

Practice:
1. Why is drought at flowering especially damaging?
2. Spacing 60 cm × 30 cm, 2 plants/stand: population/ha?
3. Biomass 10 t/ha, grain 3.5 t/ha: harvest index?
4. Four climate-smart practices.

Answers:
1. Pollination/fertilisation fails, flowers/fruits abort, grain number set low.
2. Area/stand 0.18 m²; stands = 10,000 ÷ 0.18 ≈ 55,556; plants ≈ 111,111/ha.
3. 3.5 ÷ 10 = 0.35 (35%).
4. Tolerant/early varieties, forecast-based planting, mulching/soil cover, water harvesting, agroforestry, diversification (any four).'),
(3, 'Advanced crop protection and pesticide safety', '["3", "Advanced crop protection and pesticide safety", "Plan IPM, calculate spray dilution, explain resistance", "Scouting/threshold exercise", "Specimens/pictures, labels"]'::jsonb, '- **Week 3 — Crop protection:** Pest/disease/weed ecology, economic threshold, IPM design, pesticide groups/labels/safety, resistance management, storage protection.', 'TOPIC: Integrated pest management, thresholds, resistance and safe chemical use

Meaning: Crop protection aims to keep pest, disease and weed damage below economic loss, not to kill every organism. Integrated pest management (IPM) combines cultural, biological, mechanical and, only where needed, chemical control.

IPM design:
1. Identify correctly first: pest life cycle, disease signs (spots, wilt, rot, mosaic), weed type; scout fields regularly, record incidence/severity. Economic threshold: pest level at which control should begin to prevent the population reaching the economic injury level (where damage value equals control cost) — spray decisions follow scouting, not calendar alone.
2. Cultural: resistant varieties, clean seed, rotation, planting date, spacing, sanitation (remove crop residues/diseased plants), water/nutrient balance. Biological: conserve predators/parasitoids (ladybirds, spiders, parasitoid wasps), biopesticides in outline, avoid broad-spectrum sprays killing beneficials. Mechanical/physical: handpicking, traps, nets, mulches, weeding timing (critical weed-free period early).
3. Chemical control last resort: correct product for target, label rate, timing, protective equipment, weather (no wind/rain), pre-harvest interval, storage locked away from food/children, empty containers disposed as directed, never decant into drink bottles. Adult/teacher handling per Flags.
4. Worked dilution example (teaching label): rate 50 ml product per 15-litre knapsack; field needs 6 knapsacks: product = 6 × 50 = 300 ml; water = 90 litres. Area: one knapsack covers 0.1 ha, so 6 cover 0.6 ha. Verified. Always follow the actual product label and local regulation — this is arithmetic practice only.
5. Resistance management: repeated same-mode-of-action sprays select resistant pests/weeds/pathogens (evolution); rotate modes of action, use thresholds/refuges in outline, integrate non-chemical methods, correct dose (underdosing selects resistance and fails). Storage pests: dry grain, clean stores, hermetic bags/containers, inspection; fumigation only by trained, authorised persons.

**Labelled diagram — IPM pyramid and threshold:**
```text
IPM:  [chemical: last resort, targeted]
      [biological: predators, biopesticides]
      [mechanical: traps, nets, weeding]
      [cultural: variety, rotation, sanitation, dates]  <- foundation
Scout -> compare with threshold -> act only if damage value > control cost
```

| Method | Example | Advantage |
|---|---|---|
| Cultural | Rotation, resistant variety | Cheap, preventive |
| Biological | Ladybirds vs aphids | Self-sustaining, safe |
| Mechanical | Nets, traps, hand weeding | No residues |
| Chemical | Label-rate targeted spray | Fast, effective if correct |

Summary: Scout, threshold, integrate methods, chemical last with label safety, rotate to prevent resistance.

Practice:
1. Define economic threshold.
2. Label rate 40 ml/15 L, 5 knapsacks: product and water needed?
3. Four pesticide safety rules.
4. How does resistance develop and how is it delayed?

Answers:
1. Pest level at which control should begin to prevent reaching the economic injury level (damage value equals control cost).
2. Product 200 ml; water 75 litres.
3. Read label, PPE, correct rate/timing, locked storage, pre-harvest interval, safe disposal, wash hands (any four).
4. Resistant individuals survive repeated sprays and reproduce; rotate modes of action, thresholds, IPM, correct dose.'),
(4, 'Animal breeding, genetics and selection', '["4", "Animal breeding, genetics and selection", "Use selection, crossbreeding, AI outline; solve inheritance sums", "Records/pedigree exercise", "Record books, charts"]'::jsonb, '- **Week 4 — Breeding:** Heredity terms, selection methods, inbreeding/crossbreeding, heterosis, artificial insemination/embryo transfer in outline, breeding records.', 'TOPIC: Selection, crossbreeding, heterosis and breeding records

Meaning: Breeding improves herd/flock performance over generations by choosing parents with desired heritable traits. Management (feeding/health) reveals genetic potential; genetics sets the ceiling.

Breeding methods:
1. Terms: genotype/phenotype, dominant/recessive, heritability in outline (proportion of variation due to genetics — milk yield moderate, fertility low), selection differential, generation interval. Traits: growth, milk/egg yield, fertility, disease resistance, conformation, temperament.
2. Selection methods: mass selection (own performance), pedigree selection (ancestors), progeny testing (offspring performance — accurate, slow, used for sires), index selection (several traits weighted). Keep records: identity, parentage, birth/weaning weights, yields, health, culling reasons.
3. Inbreeding (mating relatives) fixes traits but risks inbreeding depression (fertility, vigour fall, defects exposed). Crossbreeding (different breeds) gives heterosis/hybrid vigour — crossbreds outperform average of parents, especially fertility/survival. Grading up: repeated mating to purebred sires improves local stock gradually while retaining adaptation.
4. Worked example: local cow 800 L/lactation, exotic 2,400 L, crossbred 1,800 L. Mid-parent average = (800 + 2,400) ÷ 2 = 1,600 L. Heterosis = 1,800 − 1,600 = 200 L (12.5% above mid-parent). Verified. Adaptation matters: exotic yield needs feed, health and heat management to be realised.
5. Artificial insemination: semen collected, tested, frozen, inseminated at oestrus — spreads superior sires, can reduce venereal-disease transmission when semen is properly screened and handled, needs heat detection/skill/cold chain. Embryo transfer and sexed semen in outline. Oestrus signs, gestation periods (cow ~283 days, goat/sheep ~150, pig ~114, rabbit ~31 in outline — verify by species/breed) belong in breeding calendars.

**Labelled diagram — breeding choices:**
```text
Selection: measure -> rank -> breed best -> record offspring -> repeat
Inbreeding: relatives -> uniform, defect risk | Crossbreeding: heterosis
Grading up: local female x pure sire -> 50% -> 75% -> 87.5% pure (adaptation kept early)
AI: superior sire -> frozen semen -> many herds (heat detection critical)
```

| Method | Benefit | Risk/cost |
|---|---|---|
| Mass selection | Simple, cheap | Slow for low-heritability traits |
| Progeny testing | Accurate sire proof | Time, cost |
| Crossbreeding | Heterosis, adaptation blend | Variable offspring, needs plan |
| AI | Superior genetics widely | Skill, cold chain, heat detection |

Worked genetics: polled (P) dominant over horned (p). Heterozygous polled Pp × horned pp: offspring 50% Pp polled, 50% pp horned. Verified by Punnett square.

Summary: Select on records, cross for heterosis, avoid close inbreeding, match genetics to feed/health environment.

Practice:
1. Distinguish inbreeding from crossbreeding with effects.
2. Parents 600 and 1,000 L, crossbred 900 L: heterosis in litres and %.
3. Four advantages/requirements of AI (two each).
4. Pp × Pp: genotype and phenotype ratios.

Answers:
1. Inbreeding: relatives, uniformity but depression/defects. Crossbreeding: different breeds, heterosis/vigour.
2. Mid-parent 800 L; heterosis 100 L = 12.5%.
3. Advantages: superior sires widely, disease control, records. Requirements: heat detection, trained inseminator/cold chain.
4. 1 PP : 2 Pp : 1 pp; phenotypes 3 polled : 1 horned.'),
(5, 'Digestion and advanced feed analysis', '["5", "Digestion and advanced feed analysis", "Compare ruminant/non-ruminant digestion; formulate/cost rations", "Feed-label analysis", "Sealed feed samples, calculators"]'::jsonb, '- **Week 5 — Digestion/feed:** Ruminant four compartments vs monogastric, enzymes, feed analysis (dry matter, crude protein), Pearson square stepped up, least-cost thinking, feed conversion.', 'TOPIC: Ruminant and monogastric digestion, feed evaluation and ration costing

Meaning: Animals convert feed nutrients to meat, milk, eggs and work. Digestive system decides which feeds can be used: ruminants ferment fibre with microbes; monogastrics need concentrated, digestible feeds.

Digestion compared:
1. Ruminant (cattle, sheep, goat): rumen (microbial fermentation of fibre → volatile fatty acids, microbial protein, gas), reticulum (hardware trap, cud formation), omasum (water absorption), abomasum (true stomach, acid/enzymes). Rumination (cud chewing) reduces particle size, buffers rumen with saliva. Sudden rich feed → acidosis/bloat risk; introduce changes gradually, keep effective fibre.
2. Monogastric (pig, poultry, rabbit hindgut fermenter in outline): stomach acid/pepsin, small intestine enzymes (amylase, proteases, lipase) and absorption in villi, large intestine water absorption/microbial action. Poultry: crop (storage), proventriculus (acid), gizzard (grinding), caeca. Enzymes are specific: amylase starch, protease protein, lipase fat; bile emulsifies fat.
3. Feed analysis: dry matter (DM) basis for fair comparison (fresh forage mostly water), crude protein, crude fibre, energy (digestible/metabolisable), minerals/vitamins. Worked example: fresh grass 20% DM, animal eats 30 kg fresh: DM intake = 30 × 0.20 = 6.0 kg DM. Silage 35% DM, 10 kg fresh = 3.5 kg DM. Verified — compare feeds on DM, not fresh weight.
4. Ration formulation stepped up (Pearson square SS 1): balance energy and protein for class of animal (maintenance + production), include minerals, water always, least-cost ingredients available, avoid toxic feeds (mouldy grain, excess urea — adult/veterinary guidance only, never student mixing of urea). Feed conversion ratio FCR = feed intake ÷ weight gain; lower is better.
5. Worked ration/cost: broiler eats 3.6 kg feed to gain 1.8 kg: FCR = 3.6 ÷ 1.8 = 2.0. Feed ₦600/kg (teaching price): feed cost per bird = 3.6 × 600 = ₦2,160; per kg gain = ₦1,200. Verified.

**Labelled diagram — digestive systems:**
```text
Ruminant: mouth -> RUMEN (fermentation) -> reticulum -> omasum
          -> abomasum (acid) -> small intestine (absorption) -> large intestine
          cud returns to mouth for re-chewing
Poultry:  beak -> crop -> proventriculus -> gizzard -> intestine -> caeca
Pig:      mouth -> stomach -> small intestine (villi) -> large intestine
```

| Feature | Ruminant | Monogastric |
|---|---|---|
| Fibre use | High (rumen microbes) | Low in pig/poultry; rabbit uses fibre by hindgut fermentation |
| Stomach | Four compartments | Single (poultry specialised) |
| Protein source | Microbial + dietary | Dietary amino acids |
| Feed type | Forage-based possible | Concentrate-based |

Summary: Rumen microbes unlock fibre; compare feeds on dry matter; formulate for maintenance plus production and cost by FCR.

Practice:
1. Name ruminant compartments and one function each.
2. Forage 25% DM, intake 24 kg fresh: DM intake?
3. FCR: 4.5 kg feed, 1.5 kg gain. Feed cost/kg gain at ₦500/kg feed?
4. Why introduce concentrate gradually to ruminants?

Answers:
1. Rumen fermentation; reticulum cud/hardware; omasum water absorption; abomasum acid digestion.
2. 24 × 0.25 = 6.0 kg DM.
3. FCR = 3.0; cost = 4.5 × 500 = ₦2,250 per animal, ₦1,500/kg gain.
4. Rumen microbes need adaptation; sudden rich feed causes acidosis/bloat.'),
(6, 'Animal health, biosecurity and zoonoses', '["6", "Animal health, biosecurity and zoonoses", "Plan prevention, vaccination, quarantine, safe handling", "Health-calendar exercise", "Charts, record books"]'::jsonb, '- **Week 6 — Health:** Disease causes, immunity/vaccination, parasites, biosecurity/quarantine, zoonoses, housing hygiene, health records and when to call a veterinarian.', 'TOPIC: Prevention, vaccination, quarantine and safe animal handling

Meaning: Healthy animals convert feed efficiently and produce safe food. Prevention — biosecurity, vaccination, nutrition, housing hygiene — costs less than treatment and protects people from zoonoses (diseases shared between animals and humans).

Health management:
1. Disease causes: bacteria (anthrax, brucellosis, mastitis), viruses (foot-and-mouth disease, Newcastle disease, avian influenza, rabies), protozoa (coccidiosis, trypanosomiasis), fungi, parasites (worms, ticks, lice), nutritional/metabolic (milk fever/calcium, bloat), injuries/poisoning. Signs are not diagnosis — isolate sick animals, record signs, call a veterinarian; students do not treat or inject.
2. Biosecurity: quarantine new/sick animals (separate, observe period per veterinary guidance), control visitors/vehicles, disinfect footwear/equipment, all-in/all-out batches where possible, clean water/feed storage, rodent/bird control, safe carcass/manure disposal, no mixing species/ages carelessly. Vaccination: correct vaccine, cold chain, age/schedule, records (date, batch, animals); immunity takes time, boosters where required.
3. Parasite control: rotational grazing, pasture spelling, deworming by veterinary plan (avoid overuse/resistance), tick control (dipping/spraying by trained adults), housing dryness/cleanliness against coccidiosis, liver fluke control by draining snail habitats in outline.
4. Zoonoses and food safety: rabies (dog bites — urgent medical care), brucellosis/TB (unpasteurised milk), anthrax (sudden death, do not open carcass — report), salmonella/campylobacter (poultry hygiene, cook thoroughly), avian influenza (report unusual bird deaths, do not handle). Wash hands, cook meat/eggs, pasteurise/boil milk, separate raw/cooked foods.
5. Health calendar/records: vaccination dates, deworming, breeding/parturition, treatments (by authorised persons), mortality and causes, production drops as early warning. Worked example: flock 500 birds, 15 die in a week: mortality = 15 ÷ 500 × 100 = 3.0% that week — investigate cause immediately. Verified.

**Labelled diagram — biosecurity barriers:**
```text
Outside -> [gate/footbath, visitor control] -> [quarantine new animals]
        -> [clean housing, water, feed] -> [healthy herd/flock]
Sick animal -> isolate -> record signs -> veterinarian (students observe only)
```

| Measure | Purpose | Example |
|---|---|---|
| Quarantine | Stop new disease entry | Isolate bought animals |
| Vaccination | Immunity before exposure | Newcastle, FMD schedules |
| Hygiene | Reduce pathogen load | Dry litter, clean drinkers |
| Records | Early warning, proof | Mortality, vaccination dates |

Summary: Biosecurity plus vaccination plus records prevent most loss; zoonoses demand hygiene and urgent reporting, not student treatment.

Practice:
1. Define biosecurity; give four measures.
2. Mortality: 24 deaths from 800 birds in a month: percentage?
3. Three zoonoses and one prevention each.
4. Why keep vaccination records?

Answers:
1. Practices preventing disease entry/spread; quarantine, visitor control, disinfection, clean water/feed, isolation of sick (any four).
2. 24 ÷ 800 × 100 = 3.0%.
3. Rabies (vaccinate dogs, urgent care after bite), brucellosis (pasteurise milk), salmonella (cook poultry/eggs, hygiene) (any three).
4. Proof of coverage, booster timing, traceability during outbreaks, management decisions.'),
(7, 'Farm accounts, risk, land tenure and law', '["7", "Farm accounts, risk, land tenure and law", "Prepare budgets/accounts, assess risk/insurance, explain tenure", "Enterprise account exercise", "Budget templates"]'::jsonb, '- **Week 7 — Accounts/tenure:** Farm records, profit/loss, balance sheet in outline, budgeting, risk/uncertainty/insurance, land tenure systems and Land Use Act in outline.', 'TOPIC: Records, budgeting, insurance, tenure systems

Meaning: A farm is a business: records show whether enterprises profit, budgets plan cash, risk management protects against loss, and land tenure decides security to invest.

Accounts and budgets:
1. Records: physical (inputs, yields, livestock numbers, labour), financial (receipts, payments), inventory (assets/stock). Profit = total revenue − total cost; gross margin = revenue − variable costs (SS 2 link); net profit deducts fixed costs (rent, depreciation, interest). Depreciation spreads asset cost over useful life.
2. Worked enterprise account (teaching figures): maize 1 ha revenue ₦850,000; variable costs seed/fertiliser/labour/transport ₦520,000; gross margin = ₦330,000. Fixed costs allocated ₦110,000; net profit = ₦220,000. Break-even yield at ₦425/kg: total cost ₦630,000 ÷ 425 ≈ 1,482 kg. Verified.
3. Budget types: enterprise budget (one crop/livestock), whole-farm budget, cash-flow budget (timing of money in/out — profitable farms can still fail on cash flow), partial budget (change analysis: added returns/costs vs reduced returns/costs).
4. Risk/uncertainty: production (drought, pest, disease), price/market, financial (interest, credit), human (illness, labour), institutional (policy). Responses: diversification, insurance (crop/livestock index or indemnity in outline), savings, contracts, staggered planting/marketing, biosecurity/IPM, records for credit access.
5. Land tenure: communal/family land (allocation by community/family head, inheritance fragmentation), leasehold/rent, freehold/title documents, government allocation. Nigeria Land Use Act in outline: land vested in state governors, rights of occupancy/certificates — verify current legal detail before advising; secure tenure encourages long-term investment (trees, irrigation, soil building), insecure tenure discourages it. Cooperative societies pool land, inputs, credit, marketing and bargaining power.

**Labelled diagram — farm money flow:**
```text
Revenue (sales) - variable costs = GROSS MARGIN
Gross margin - fixed costs (rent, depreciation, interest) = NET PROFIT
Cash flow: money IN timing vs money OUT timing (plan month by month)
Break-even: total cost / price per unit = units needed to cover costs
```

| Term | Meaning | Example |
|---|---|---|
| Variable cost | Changes with output | Seed, fertiliser, feed |
| Fixed cost | Same regardless of output | Rent, depreciation |
| Gross margin | Revenue − variable costs | Enterprise comparison |
| Cash flow | Timing of receipts/payments | Loan repayment planning |

Summary: Gross margin compares enterprises, net profit judges the farm, cash flow keeps it alive, tenure security drives investment.

Practice:
1. Revenue ₦1,200,000, variable ₦700,000, fixed ₦200,000: gross margin and net profit?
2. Break-even: total cost ₦900,000, price ₦600/kg.
3. Four farm risks and one response each.
4. Why does secure tenure encourage tree planting?

Answers:
1. Gross margin ₦500,000; net profit ₦300,000.
2. 900,000 ÷ 600 = 1,500 kg.
3. Drought (irrigation/insurance), pest/disease (IPM/biosecurity), price fall (contracts/diversification), credit cost (records/savings) (any four).
4. Trees pay back over years; farmer must be sure of harvesting benefit without losing land.'),
(8, 'Research, extension, ICT and value chains', '["8", "Research, extension, ICT and value chains", "Explain trials, extension evaluation, value addition, food security", "Value-chain mapping", "Charts, market data exercise"]'::jsonb, '- **Week 8 — Research/value chains:** On-farm trials, extension methods/evaluation, ICT/market information, processing/packaging/standards, cooperatives and food security.', 'TOPIC: Trials, advisory services, market information and value addition

Meaning: Productivity rises when research findings reach farmers and produce reaches buyers in better form. Value chains connect input supply, production, processing, transport, marketing and consumption — value added at each step.

Research and extension:
1. Agricultural research: institutes/universities breed varieties, test agronomy, livestock, soil and processing; on-farm trials adapt findings to local conditions (replicated plots, control treatment, measured yield/cost — experimental design links Biology/Chemistry technique). Worked trial reading: new variety 3.2 t/ha vs local 2.4 t/ha: increase = 0.8 t/ha = 33.3% above local; adopt only if seed cost, taste, maturity and risk also acceptable. Verified: 0.8 ÷ 2.4 × 100 = 33.3%.
2. Extension methods: individual (farm visit, result demonstration), group (field day, farmer field school, cooperative meeting), mass media/ICT (radio, SMS, social media, weather/market alerts). Good extension is two-way: farmer problems feed research; adoption measured by practice change/yield/income, not attendance alone.
3. ICT: weather forecasts, pest alerts, market prices, mobile money/credit records, digital extension videos, soil-test and ration apps in outline. Limits: network, cost, literacy/language, misinformation — verify advice with extension/veterinary sources.
4. Value chains/value addition: cleaning, grading, drying, milling, packaging, branding, cold chain, processing (cassava → garri/flour, milk → yoghurt, tomato → paste in outline), standards/food safety, aggregation by cooperatives, contracts with buyers. Losses fall, prices rise, jobs created — especially youth/women enterprises. Food security (Geography link) needs production plus access, nutrition and stability.
5. Practical clinic: map a local value chain (actors, costs, losses, margins), identify the weakest link, propose one improvement with cost/benefit. Worked margin: farmer sells tomatoes ₦8,000/basket, retailer sells ₦14,000 after ₦2,000 transport/losses: retailer margin = 14,000 − 8,000 − 2,000 = ₦4,000/basket (teaching figures). Verified.

**Labelled diagram — value chain:**
```text
Inputs -> Production -> Aggregation -> Processing -> Transport -> Retail -> Consumer
 seed/     farm        cooperative    drying/       cold chain    grading/
 fertiliser             bulking        milling                     packaging
Value added + jobs at each step; losses and costs must be counted too
```

| Step | Value addition | Loss/risk controlled |
|---|---|---|
| Drying | Longer storage life | Mould, storage pests |
| Grading/packaging | Higher price, trust | Damage, contamination |
| Processing | New products, jobs | Perishability |
| Cold chain | Quality retained | Spoilage of milk/meat/veg |

Summary: Research must be tested on farm, extension must be two-way, and value is added step by step along the chain.

Practice:
1. New variety 4.5 t/ha vs local 3.6 t/ha: percentage increase?
2. Three extension methods, one per type.
3. Map cassava value chain in five steps.
4. Why measure adoption, not attendance, in extension?

Answers:
1. Increase 0.9; 0.9 ÷ 3.6 × 100 = 25%.
2. Individual farm visit; group field day/farmer field school; mass/ICT radio/SMS alerts.
3. Inputs/planting → harvest → transport/aggregation → processing (garri/flour) → packaging/marketing → consumer (any five in order).
4. Attendance shows contact; adoption/yield/income show real impact and problems to fix.


### Examination focus — enterprise cases, labels and figures (Weeks 1–8)
Enterprise case answers should begin from resources actually given — land area, soil, water, capital, labour, market distance — and justify crop or livestock choice from those resources, not from general preference. Every recommendation then carries a figure where possible: plant population, seed/fertiliser quantity, water volume, ration amount, expected yield, gross margin or break-even. Label-reading questions (fertiliser grade, pesticide rate, feed composition) require the rate, area or animal number, total quantity, safety interval and storage rule; arithmetic without the safety point is incomplete in protection and health topics. Fertiliser grade NPK percentages are by mass: a 50 kg bag of 15:15:15 contains 7.5 kg each of N, P₂O₅ and K₂O by label convention, so nutrient-based calculations divide required nutrient by the percentage before ordering bags, rounding up to whole bags only at the end. Livestock answers link breed, feed, housing, health calendar and records; recommending exotic genetics without feed, heat and disease management, or concentrate feeding without fibre and gradual introduction for ruminants, shows the system is not understood. Health answers isolate, record, report and prevent; they never prescribe student-administered treatment, dosage or injection. Business answers separate variable from fixed costs, state the period and unit (per hectare, per bird, per kilogram), and distinguish profit from cash flow. Value-chain answers count losses and costs at each step, not only selling prices. Finally, convert hectares, tonnes, litres and percentages before substituting, keep money figures labelled as teaching examples where prices are assumed, and end case answers with the main risk and its management.
 Time is allocated by marks, and calculation answers are checked for unit, base of percentage, and whether the result is per hectare, per animal or for the whole enterprise before moving on.

Record-book and practical-identification answers should be exact about names, quantities, dates and units, because farm decisions and examination marks both depend on traceability. Seed, feed, fertiliser and chemical labels are read in full before use: product name, analysis or active ingredient, rate, target crop or animal, safety interval, expiry and storage. Specimens are described by observable features first — leaf shape, seed coat, feed texture and smell where safe, soil colour and feel — and only then named, with one use and one management point. Plot measurement uses length × breadth for rectangles, divides irregular plots into regular shapes, and converts square metres to hectares before seed, fertiliser or yield calculations. Yield is harvested mass divided by harvested area, adjusted for moisture or storage loss only where the question states it, and never confused with total biomass or standing-crop estimate.'),
(9, 'Integrated revision', '["9", "Integrated revision", "Answer linked enterprise questions under time", "Topic-circuit revision", "Past-style questions"]'::jsonb, '- **Week 9 — Revision:** Linked soil–crop–livestock–business cases, calculation circuits, error log, timing.', 'TOPIC: Linked soil–crop–livestock–business revision

Meaning: Revision links enterprises as WAEC/NECO case questions do. No new topic; every answer connects production, health/protection and money.

Revision circuits:
1. Soil–crop: water/fertility, variety, spacing/population, IPM threshold, harvest/storage — one crop case with calculations.
2. Livestock: breeding choice, ration/FCR, housing/health calendar, records/mortality — one enterprise case.
3. Business: enterprise budget, gross margin, break-even, cash flow, risk/insurance, marketing/value chain.
4. Practical: soil/seed/feed identification, label reading (fertiliser/pesticide/feed), plot measurement/population, record-book completion — timed.
5. Error log: topic, mistake type (unit conversion ha/m², percentage, ration ratio, safety, timing), correction, retest date. Command words: define, state, explain, describe, calculate (working + unit), suggest (apply to farm case), outline (main points only).
6. Unit discipline: 1 ha = 10,000 m²; 1 t = 1,000 kg; percentages state base; money answers state per ha/per animal/per kg as asked.

**Labelled diagram — enterprise case shape:**
```text
CASE: land/soil/water -> crop/livestock choice -> inputs/protection/health
      -> yield/output -> storage/marketing -> budget/profit -> risk plan
Every arrow needs a figure, a reason and a safety/quality point
```

| Circuit | Must produce | Time guide |
|---|---|---|
| Crop case | Population, input, IPM, yield sums | 30 min |
| Livestock case | Ration, FCR, health calendar | 30 min |
| Business | Budget, break-even, cash flow | 25 min |
| Objective sweep | 40 questions, error log | 30 min |

Worked example (timing): 2-hour paper, 100 marks: 1.2 min/mark; 20-mark question ≈ 24 min. Verified — confirm actual paper length/marks from the current syllabus.

Summary: Production, protection/health and profit in every case; units converted; time by marks.

Practice:
1. Convert 2.5 ha to m²; 3,400 kg to tonnes.
2. A 15-mark question in a 100-mark 2-hour paper: time?
3. State case-answer shape in six steps.
4. Gross margin vs net profit difference?

Answers:
1. 25,000 m²; 3.4 t.
2. 18 minutes.
3. Resources, enterprise choice, inputs/protection/health, output, marketing, budget/risk.
4. Gross margin deducts variable costs only; net profit also deducts fixed costs.'),
(10, 'Mock WAEC/NECO-style examination', '["10", "Mock WAEC/NECO-style examination", "Answer objective/theory/practical-style questions timed", "Timed mock and review", "Mock paper, calculators"]'::jsonb, '- **Week 10 — Mock:** Original objective/theory/practical-style paper, answers, marking guide, technique. No new topic.', 'TOPIC: Original mock paper, answers, marking guide and technique

Meaning: An original, timed rehearsal in WAEC/NECO style. Confirm current official paper structure, duration and permitted materials before sitting; this mock is practice, not a prediction. Money figures are teaching examples.

**Section A — Objective (answer all; 1 mark each).**
1. Available soil water is between: A saturation and field capacity B field capacity and wilting point C wilting point and dry soil D surface and subsoil
2. Most water-efficient irrigation: A furrow B basin C sprinkler D drip
3. Harvest index equals: A biomass ÷ grain B grain ÷ biomass C grain × biomass D biomass − grain
4. IPM chemical control is: A first step B calendar-based C last resort, targeted D banned always
5. Heterosis is: A inbreeding depression B crossbred superiority over mid-parent C mutation D culling
6. Rumen function is: A acid digestion only B microbial fermentation C grinding only D water absorption only
7. FCR improves when it: A rises B falls C equals price D is ignored
8. Quarantine means: A vaccinating B isolating new/sick animals C deworming D culling all animals
9. Gross margin equals: A revenue − fixed costs B revenue − variable costs C revenue + costs D fixed − variable
10. Value addition example: A selling raw cassava only B processing cassava to flour C wasting produce D price fall

**Section B — Theory (answer Question 1 and any three others; 20 marks each).**
1. (a) Crop needs 6 mm/day on 0.8 ha. Calculate water volume/day in m³; supply needed at 75% efficiency. (8) (b) Compare drip and sprinkler irrigation. (6) (c) Explain drainage and salinity control. (6)
2. (a) Spacing 90 cm × 30 cm, 2 plants/stand: population/ha. Biomass 14 t/ha, grain 5.6 t/ha: harvest index. (8) (b) Explain IPM with threshold and resistance management. (12)
3. (a) Local 700 L, exotic 2,100 L, crossbred 1,680 L: mid-parent and heterosis %. (8) (b) Compare ruminant and poultry digestion. (12)
4. (a) Broilers: feed 4.2 kg/bird, gain 2.1 kg, feed ₦650/kg. FCR, feed cost/bird, cost/kg gain. (10) (b) Plan biosecurity and vaccination records for a poultry farm. (10)
5. (a) Enterprise: revenue ₦1,500,000, variable ₦950,000, fixed ₦250,000. Gross margin, net profit, break-even kg at ₦500/kg. (10) (b) Map a value chain and state extension/ICT roles. (10)

**Answers and marking guide.**
Section A: 1 B, 2 D, 3 B, 4 C, 5 B, 6 B, 7 B, 8 B, 9 B, 10 B. One mark each.
Section B: one mark per point; method marks for working/units. Q1(a) area 8,000 m²; volume 0.006 × 8,000 = 48 m³/day; supply 48 ÷ 0.75 = 64 m³/day. (b) efficiency, cost, clogging/wind/evaporation, crop suitability. (c) remove waterlogging/aeration; leaching with drainage, tolerant crops, water testing. Q2(a) area/stand 0.27 m²; stands ≈ 37,037; plants ≈ 74,074/ha; harvest index 5.6 ÷ 14 = 0.40. (b) scout/threshold, cultural/biological/mechanical, chemical last/label safety, rotate modes of action. Q3(a) mid-parent 1,400 L; heterosis 280 L = 20%. (b) rumen fermentation/compartments/cud vs crop/proventriculus/gizzard/caeca, fibre use. Q4(a) FCR 2.0; cost/bird ₦2,730; cost/kg gain ₦1,300. (b) quarantine, visitor/disinfection, clean water/feed/litter, all-in/all-out, vaccination schedule/records, isolate/report sick. Q5(a) gross margin ₦550,000; net profit ₦300,000; total cost ₦1,200,000; break-even 2,400 kg. (b) inputs→production→aggregation→processing→transport→retail→consumer; extension two-way, ICT weather/prices/alerts with verification.

**Technique:** read the whole paper; compulsory question first; minutes by marks; convert ha/m², t/kg before substituting; state per ha/animal/kg; safety and label points in protection/health answers; budget answers show revenue, variable, fixed separately; diagrams labelled (soil, irrigation, digestion, value chain); leave no objective blank; final check units and attempted sub-questions.

Summary: The mock tests water, crop physiology/protection, breeding, digestion/feed, health and farm business together — SS 3 standard is enterprise decisions with figures under time.

Practice (post-mock): rework every lost mark from the error log within 48 hours; redo calculations unaided; redraw diagrams that lost label marks.

Answers: see marking guide; a reworked answer counts only when it earns the guide''s points unaided.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'agricultural-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'livestock-farming', 'Livestock Farming', 'agriculture', 16, true, '["Week", "Topic", "Key content", "WAEC/NECO final standard"]', '["## Alignment and Flags — Read Before Printing\nFinal Second Term source. It assumes SS1 (systems, housing/biosecurity, poultry, ruminants, pigs/rabbits/grasscutters/snails, fish, bees, feeds/ration formulation, breeding, health/records/marketing) and SS2 (advanced housing/waste, hatchery/performance indices, dairy/beef, small ruminant/pig enterprises, rabbits/grasscutters/snails/emerging stock, aquaculture water chemistry/economics, apiculture queen rearing/products/pollination, advanced nutrition, breeding genetics/health programmes/value chain) — none retaught as new. SS3 is final-standard **enterprise selection and business planning, species performance and enterprise budgets, feed and pasture economics, health/biosecurity/zoonoses and drug safety, breeding selection/culling, value addition, marketing and climate resilience**, examined as integrated WAEC/NECO cases. Textbook families, **named for reference only — nothing copied**: *Essential Agricultural Science for Senior Secondary Schools* (Tonad; check authors/edition), WAEC syllabus reading-list agricultural texts in use, and livestock production texts in the school library. All farms and figures are original MOA writing; calculations were arithmetic-checked in Python and checks are stated.\n\n**Flags:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check against live NERDC portal, approved state scheme and current WAEC/NECO syllabus; move whole weeks to match.\n2. **Animal-health safety:** vaccination, medication, withdrawal periods and disease-control measures are taught as principles. **No drug, dose, vaccine schedule or chemical rate in this file is a prescription.** Follow current veterinary guidance, product labels and state veterinary services; verify before any practical. Sick animals, zoonotic risk and notifiable-disease suspicion go to a veterinarian/authorities, not classroom treatment.\n3. Prices, feed costs and performance figures are teaching figures, round for arithmetic — not current market prices or guaranteed performance. Breeds/systems named generically; confirm local availability/adaptation.\n4. Practical work: hygiene, protective clothing, handwashing, no eating in animal houses, supervised handling, humane treatment. Diagrams are labelled ASCII; copy labels exactly.\n5. Week 9 integrated revision, Week 10 original mock with answers/marking/technique. No new topic after Week 8."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Enterprise selection & business plan', '["1", "Enterprise selection & business plan", "Site, capital, market, records, budget, risk", "Justified enterprise choice; budget proved"]'::jsonb, '- **Week 1 — Enterprise/business:** Opportunity, market, site/water/power/access, capital (fixed/working), labour, records (production, health, feed, finance), enterprise budget, gross margin, risk/insurance outline.', 'TOPIC: Choosing livestock enterprise; records; enterprise budget

Choose enterprise by evidence, not fashion: market demand/price stability, feed availability/cost, water, land/housing, labour/skills, capital and cash-flow timing, disease risk, distance to buyers/inputs, legal/environmental constraints (odour, waste, neighbours). A broiler cycle returns cash in weeks but feed price risk is high; dairy gives daily cash but needs daily labour, feed and milk market; snails need little feed cash but slow turnover and specialised market. **Fixed capital** (housing, equipment, breeding stock) vs **working capital** (feed, chicks/fingerlings, drugs/veterinary, labour, transport) — underfunded working capital kills more school/farm enterprises than housing design. Records: stock inventory, births/deaths, feed issued, production (eggs/milk/weight), health treatments (product, date, withdrawal — Flag 2), sales/expenses. Without records, selection and profit claims are guesses.

Enterprise budget structure: revenue (main product + by-products) − variable costs = **gross margin**; gross margin − fixed costs (depreciation, rent, interest, permanent labour) = profit. Worked example — 1,000 broilers, teaching figures: mortality 4% → 960 sold at ₦6,000 = ₦5,760,000; manure sales ₦40,000; total revenue ₦5,800,000. Variable costs: chicks 1,000×₦800 = ₦800,000; feed 3,600 kg×₦900 = ₦3,240,000; veterinary/litter/utilities ₦360,000; transport/marketing ₦200,000; total variable ₦4,600,000. Gross margin = **₦1,200,000**. Fixed costs per cycle (depreciation/rent/interest allocation) ₦450,000; profit = **₦750,000** ✓. Sensitivity: feed price +10% adds ₦324,000 cost, profit falls to ₦426,000; selling price −10% cuts revenue ₦576,000, profit ₦174,000. A plan that only shows the good case is not a plan.

```text
ENTERPRISE CHOICE FUNNEL
Market? -> Feed/water? -> Capital + cash timing? -> Skills/labour?
   -> Disease/environment risk? -> Budget + sensitivity -> DECIDE / REJECT
```

**Records that decide:** A one-page weekly dashboard — stock numbers, deaths, feed used, production, sales, cash balance — reviewed against budget exposes drift while correction is cheap. Variance analysis asks: price, quantity, mortality or efficiency — which moved, why, what action, who owns it, by when? Benchmarks must be like-for-like (same species, system, season, feed) and teaching figures here are not benchmarks. Land/site tenure, water rights, waste disposal and neighbour relations belong in enterprise selection before animals arrive; relocating a stocked farm is costlier than choosing well. Family labour has opportunity cost even when unpaid — state whether budget includes it, or profit is overstated compared with hired-labour farms.

Summary: Market, feed, cash timing and risk decide enterprise; gross margin and sensitivity prove it.

Practice: Revenue ₦2,400,000, variable costs ₦1,750,000, fixed ₦400,000. Gross margin, profit, profit if revenue falls 10%?
Answers: GM **₦650,000**; profit **₦250,000**; revenue ₦2,160,000, profit **₦10,000** ✓ — thin margin, high risk.

**Extension — cash-flow timing:** Profit over a cycle is not cash in hand each week. Broiler cash goes out for chicks/feed weeks before sale; layer/dairy cash comes in regularly after start-up; pig finishing locks cash for months. A monthly cash-flow forecast (inflows, outflows, balance, borrowing need) must accompany the budget. Credit is a tool with cost: interest, repayment date and collateral risk belong in the plan; borrowing for feed that will be eaten before birds are sold requires sale proceeds to clear it — if mortality/price falls, debt remains. Insurance in outline (livestock/fire) transfers some risk for a premium; read exclusions. Co-operative/group marketing can improve input prices and buyer bargaining, but governance and record transparency decide whether it helps.'),
(2, 'Poultry final', '["2", "Poultry final", "Broiler/layer performance, egg quality, health programme principles", "FCR, mortality, lay %, margin"]'::jsonb, '- **Week 2 — Poultry:** Broiler cycle, FCR, mortality, average daily gain; layer lay %, egg mass, feed per dozen, egg quality/grading/storage; lighting/ventilation principles; vaccination/biosecurity principles only (Flag 2).', 'TOPIC: Broiler and layer performance; egg quality

**Broiler indices:** mortality % = deaths/placed×100; feed conversion ratio FCR = feed consumed (kg)/liveweight gain (kg); average daily gain = final weight/age days (state if chick weight deducted); feed cost per kg gain = FCR×feed price/kg. Worked example: 1,000 placed, 40 deaths → mortality **4.0%**; feed per bird 3.6 kg, gain 1.8 kg → FCR **2.00** ✓; at feed ₦900/kg, feed cost per kg gain = **₦1,800**. If FCR worsens to 2.20, feed per bird for same gain = 3.96 kg, extra 0.36 kg×₦900 = ₦324/bird — across 960 birds ₦311,040, wiping much of Week 1 profit. FCR is money. Causes of poor FCR: poor feed quality, disease, heat stress, feed wastage, wrong feeder height, overcrowding, poor water.

**Layer indices:** hen-day lay % = eggs collected/hens present×100; example 850 eggs from 1,000 hens = **85%** ✓. Egg mass, feed per dozen eggs, mortality/culling, shell quality. Egg quality: clean intact shell, firm albumen, centred yolk, no blood/meat spots in outline; grading by size/quality, storage cool/dry, first-in-first-out, reject cracked/dirty eggs from premium packs. Lighting, ventilation, stocking density, calcium/protein balance and water affect lay — principles only, follow breed/veterinary guidance for programmes. Health programme principles: all-in/all-out where possible, cleaning/disinfection between batches, quarantine new birds, visitor control, vaccination/deworming only per veterinary schedule (Flag 2), prompt isolation/reporting of unusual deaths.

| Index | Formula | Good use |
|---|---|---|
| Mortality % | Deaths/placed×100 | Health/management alarm |
| FCR | Feed kg/gain kg | Feed efficiency = profit |
| Lay % | Eggs/hens×100 | Layer performance daily |
| Feed/dozen | Feed kg/dozen eggs | Egg cost control |

**Egg and meat quality link:** Shell strength needs calcium, vitamin D and healthy hens in principle; thin/cracked shells increase loss and contamination risk. Table eggs are not fertile hatching eggs — storage, turning and incubation rules differ; do not mix enterprises in answers. Broiler catching/transport in cool hours, crate density and journey time affect bruising, mortality and meat quality; feed withdrawal before slaughter follows processor/veterinary guidance in outline, water and welfare protected. Litter/manure from poultry is valuable fertiliser but must be stored/applied without contaminating water or spreading disease to other flocks; composting principles and setback from watercourses apply. Lighting programmes, beak treatment and any medication are specialist/veterinary matters — principles and welfare only in class (Flag 2).

Summary: Measure mortality, FCR and lay % daily/weekly; small index slips are large money.

Practice: 500 broilers, 15 deaths, feed 1,750 kg, total gain 875 kg. Mortality and FCR? Layers: 720 eggs, 900 hens — lay %?
Answers: Mortality **3.0%**; FCR **2.00**; lay **80%** ✓.

**Extension — housing environment:** Temperature, ventilation, litter moisture and ammonia decide whether genetic potential is expressed. Chicks need warmth without draught; older birds need heat removal. Wet litter causes foot/skin damage, ammonia, disease pressure and dirty eggs; drinker leaks, overcrowding and poor ventilation are usual causes. Stocking density must match house type/climate/breed guidance — overcrowding raises heat, competition, mortality and FCR even if feed is good. Egg collection frequency reduces breakage/dirt and broodiness in layers; nest design and perch/slat management in outline. Record house temperature, mortality, feed/water intake daily: falling water intake often warns before deaths rise. Humane culling of suffering birds by trained persons and safe carcass disposal (burial/incineration per local rules) are biosecurity and welfare duties — never sell sick/dead birds for food.'),
(3, 'Cattle, sheep & goats final', '["3", "Cattle, sheep & goats final", "Milk recording, beef/offtake, carcass, small-ruminant budget", "Yield/margin; selection decisions"]'::jsonb, '- **Week 3 — Ruminants:** Dairy milk recording, lactation, mastitis prevention principles, beef finishing/offtake, carcass/dressing %; sheep/goat prolificacy, weaning, parasite control principles, budget.', 'TOPIC: Milk, beef, small-ruminant performance and budgets

**Dairy:** milk recording per cow (yield, lactation stage, fat/quality where tested), calving interval, dry period, body condition. Mastitis prevention principles: clean milking routine, teat hygiene, dry clean bedding, prompt veterinary attention to abnormal milk/udder, withhold milk during treatment/withdrawal (Flag 2). Margin example (teaching figures): cow gives 20 litres/day sold at ₦600/litre = ₦12,000; feed cost ₦7,000/day; margin over feed = **₦5,000/day** before labour/veterinary/fixed costs ✓. If yield falls to 14 litres, revenue ₦8,400, margin ₦1,400 — feed quality/quantity, heat stress, disease and lactation stage must be investigated, not simply more concentrate blindly. **Beef:** liveweight gain, finishing ration, offtake rate, dressing percentage = carcass weight/liveweight×100; example live 400 kg, carcass 220 kg → **55%** ✓. Buyers pay for carcass/meat, farmers feed live animal — dressing % links them.

**Sheep/goats:** prolificacy (lambs/kids per female), weaning weight/rate, mortality, parasite burden (grazing management, faecal monitoring/veterinary guidance in outline), housing dry/ventilated, mineral supplementation principles, controlled breeding to match feed season. Budget discipline as Week 1: kids/lambs sold + milk/manure − feed, health, labour, housing depreciation. Selection: keep replacements from dams with good mothering, growth, health and fertility records; cull chronic mastitis, infertility, poor feet/udder, repeated parasite susceptibility — on records, humanely, through proper channels.

```text
RUMINANT PROFIT CHAIN
Pasture/feed quality -> body condition -> fertility -> births
 -> survival/growth/milk -> carcass or litres sold -> margin
Break any link (parasites, dry-season feed) and profit falls.
```

**Reproduction efficiency:** Days open, calving/lambing/kidding interval, conception rate and abortion investigation (veterinary) decide how many productive young/milk days a female gives per year. A high-yielding cow that fails to conceive may earn less than a moderate regular breeder. Sire selection by progeny records, semen/AI hygiene and trained insemination in outline, pregnancy diagnosis by trained persons, and birth assistance hygiene reduce losses. Young-stock rearing is investment: colostrum soon after birth (mammals), navel hygiene, dry bedding, gradual weaning, parasite monitoring. Culling decisions compare keep-cost (feed, housing, labour, disease risk) with expected future margin and replacement cost; sentiment keeps unproductive animals eating profit. Humane transport/slaughter and meat inspection through approved channels protect consumers and market access.

Summary: Record milk, births, deaths, weights; margin over feed and dressing % turn biology into money.

Practice: Cow 16 L/day at ₦550, feed ₦6,200/day — margin over feed? Steer live 360 kg, carcass 198 kg — dressing %?
Answers: Revenue ₦8,800; margin **₦2,600/day**. Dressing **55%** ✓.

**Extension — dry-season feeding:** Tropical ruminant profit is often decided in the dry season: conserved hay/silage, crop residues treated/stored safely in outline, browse, strategic supplementation for pregnant/lactating females and young stock, water access. Body-condition scoring (hands-on, trained) guides feeding before animals become thin and infertile. Overgrazing destroys pasture and increases parasite/erosion risk; rotational grazing with rest periods, stocking matched to forage growth, and fodder banks in outline protect both animal and land. Mineral deficiencies vary by soil/region — use local veterinary/livestock advice, not blanket recipes. Breeding season planned so births meet feed abundance improves survival more than expensive rescue feeding later. Manure returned to pasture/crops closes nutrient loop; kraal manure handling must avoid water contamination.'),
(4, 'Pigs, rabbits, snails, grasscutters final', '["4", "Pigs, rabbits, snails, grasscutters final", "Enterprise budgets, housing/feed/health integration", "Comparative budget verdict"]'::jsonb, '- **Week 4 — Monogastrics/mini-livestock:** Pig farrowing-to-finish budget, rabbit kindling/litter, snail/grasscutter enterprise comparison, feed/housing/health integration, humane handling.', 'TOPIC: Comparative enterprise budgets; integration

**Pigs:** prolific, fast growth, high feed demand, disease/biosecurity critical (African swine fever risk principles: no swill feeding where prohibited/risky, quarantine, visitor/vehicle control, report unusual deaths to veterinary authorities — verify current rules). Budget example (teaching figures): 10 finishers sold at ₦90,000 = ₦900,000; costs piglets ₦250,000, feed ₦380,000, health/housing/labour/transport ₦120,000; total ₦750,000; profit **₦150,000** ✓ before fixed-cost allocation as stated. Feed is largest cost; FCR and mortality decide margin. **Rabbits:** kindling, litter size, weaning, doe productivity (litters/year, kits weaned/doe/year), forage+concentrate feeding, dry ventilated hutches, coccidiosis hygiene principles. **Snails:** low feed cash, slow growth, humidity/shade, calcium for shell, predator control, market size/price critical. **Grasscutters:** forage-based, housing/escape control, breeding records, legal/wildlife rules verify before keeping/selling. Mini-livestock is not "no-cost livestock": housing, labour, mortality and market access still decide profit.

| Enterprise | Cash cycle | Main cost/risk | Market key |
|---|---|---|---|
| Pigs | Months | Feed, disease | Weight, pork demand |
| Rabbits | Weeks–months | Feed, hygiene | Meat/breeding stock buyers |
| Snails | Slow | Time, predators, humidity | Size, seasonal price |
| Grasscutters | Slow–medium | Housing, forage, legality | Niche demand, permits |

**Feed conversion across species:** Pigs and poultry convert concentrate efficiently but compete for grain; ruminants convert forage humans cannot eat; rabbits/grasscutters use forage plus supplement; snails use leaves/fruit/calcium sources in outline; fish FCR depends on feed quality and water. Sustainability answers must state feed source, land/water use, waste and local food competition, not only growth rate. Breeding stock purchase: source health status, quarantine, records, breed suitability to climate/feed — cheap breeding animals with disease are the dearest. Housing design: ventilation without draught, dry floor, shade, predator/escape proofing, easy cleaning, separation by age/sex/health status. Stocking density overcrowding raises disease, aggression, heat and FCR in every species. Manure/urine management, fly/odour control and neighbour relations are part of enterprise licence to operate.

Summary: Compare cycle, feed cost, disease risk and market before choosing mini-livestock.

Practice: Rabbit unit revenue ₦480,000, variable ₦310,000, fixed ₦90,000 — profit? Pig feed rises ₦60,000 in example above — new profit?
Answers: **₦80,000**; pig profit **₦90,000** ✓.

**Extension — welfare and handling:** Humane handling is productivity: rough handling bruises meat, stresses breeding animals, increases injury/disease and loses buyers. Space, dry lying area, clean water, enrichment/forage where appropriate, shade/ventilation, gentle movement with boards/ramps in outline, transport density/journey planning and slaughter only through approved humane/legal channels. Breeding females need body-condition management — too thin fails to conceive, too fat has farrowing/kindling difficulty. Young stock need warmth, colostrum (mammals), creep feed principles and protection from crushing/predators. Records by litter/batch reveal sire/dam performance and disease patterns. Antibiotic use only on veterinary advice with withdrawal observed (Flag 2); growth promotion misuse creates resistance and residue risk — never teach doses in class.'),
(5, 'Aquaculture final', '["5", "Aquaculture final", "Broodstock/hatchery outline, stocking, water, harvest economics", "Stocking, survival, biomass, feed"]'::jsonb, '- **Week 5 — Fish:** Species/site, pond preparation, broodstock/hatchery outline, stocking density, feeding rate, water quality (oxygen, pH, ammonia principles), survival/biomass/harvest, partial harvesting.', 'TOPIC: Stocking, water quality, biomass and harvest economics

Site/pond: reliable clean water, soil holds water, flood/drought risk, access to fingerlings/feed/market, security. Pond preparation, liming/fertilisation only per local guidance/testing in outline — no rates prescribed here. Species choice by market, growth, feed, temperature and legal status; broodstock/hatchery principles: healthy mature broodfish, spawning/induction only by trained persons, fry nursing, grading to reduce cannibalism/size variation. **Stocking:** pond 1,000 m² at 3 fish/m² = **3,000 fish** ✓ (density must match system/aeration/feed — teaching figure only). Survival 85% → 2,550 fish; average harvest weight 0.8 kg → biomass **2,040 kg**; FCR 1.6 → feed required ≈ 2,040×1.6 = **3,264 kg** ✓ (ignoring initial fingerling weight as stated). Revenue at ₦3,500/kg = ₦7,140,000; feed at ₦1,200/kg = ₦3,916,800; margin over feed ₦3,223,200 before fingerlings, labour, pond, energy, transport — state exclusions.

Water quality principles: dissolved oxygen (dawn lowest, fish gasping = emergency), pH, ammonia from waste/uneaten feed, temperature, turbidity/algal bloom. Overfeeding wastes money and pollutes water; feeding rate as % body weight adjusted by sampling/temperature per guidance, feed trays/observation in outline. Partial harvesting/seining, grading, live transport oxygen, cold chain for dead fish, hygiene. Effluent/manure management protects downstream users.

```text
POND BALANCE
Feed in -> fish growth + waste
Waste -> ammonia/algae -> oxygen demand
Too much feed = cost + low oxygen + deaths
Sample fish, watch dawn behaviour, test water.
```

**Fingerling-to-harvest management:** Grading by size reduces feed competition and cannibalism in predatory/uneven stocks; partial harvest of large fish can improve growth of remainder and cash flow. Sampling with seine/net, weighing a counted sample, estimating biomass and adjusting feed ration is core skill: sampled average weight × estimated survival = biomass. Mortality recording in ponds is imperfect (dead fish sink/decompose) — survival estimate uncertainty must be stated in budgets. Predators (birds, snakes, otters in outline), poaching, flood escape and inlet screening are production risks with physical controls. Water source testing, upstream pollution, pesticide runoff and dry-season water level belong in site selection. Fish health: observe feeding response, skin/gills, swimming; isolate/sample for expert diagnosis, do not dose pond chemicals from classroom notes (Flag 2).

Summary: Stocking × survival × weight = biomass; biomass × FCR = feed; water quality protects all three.

Practice: Pond 500 m², 4/m², survival 90%, harvest 0.6 kg, FCR 1.5. Fish stocked, harvested, biomass, feed?
Answers: Stocked **2,000**; harvested **1,800**; biomass **1,080 kg**; feed **1,620 kg** ✓.

**Extension — integrated and recirculating systems in outline:** Fish–poultry/livestock integration can recycle nutrients but risks pathogen/water-quality problems if manure loading uncontrolled; integrated does not mean unmeasured. Recirculating aquaculture systems (RAS) save water/land and control environment but need capital, power reliability, biofilter management and technical skill — power failure can kill stock quickly without backup/aeration. Cage culture needs water-body permission, mooring, theft/predator control and environmental carrying capacity. Fingerling quality (uniform, healthy, right species/sex where relevant) decides uniformity at harvest; cheap poor fingerlings are expensive. Record daily feed, mortality, water observations and sample weights fortnightly; adjust ration from sampled biomass, not guesswork. Harvest planning with buyer before draining pond avoids distress sale of perishable fish.'),
(6, 'Apiculture & value addition', '["6", "Apiculture & value addition", "Honey quality, hive products, processing/packaging all species", "Yield/revenue; quality control"]'::jsonb, '- **Week 6 — Bees/value addition:** Colony inspection principles, honey harvesting hygiene, moisture/quality, wax/propolis/pollen in outline, pollination value; meat/milk/egg/fish processing, packaging, labelling, cold chain outline.', 'TOPIC: Honey quality; processing and packaging across species

**Beekeeping final:** site away from disturbance, water/forage, hive inspection principles (calm, protective clothing, smoker use by trained persons, minimal opening in bad weather), colony strength, queen presence, disease/pest signs referred to experienced beekeepers/extension. Harvest only ripe capped honey frames in outline, hygienic extraction, settling/filtering, moisture control (unripe honey ferments), clean food-grade containers, labelling (product, net weight, producer, date/batch). Never adulterate honey; overheating damages quality. Yield example: 20 hives × 15 kg/hive = 300 kg; at ₦4,000/kg revenue **₦1,200,000** ✓ before hive, labour, packaging, transport costs. Wax, propolis, pollen and pollination services add value in outline — pollination benefit to crops may exceed honey value and must be protected from pesticide misuse (spray timing/communication principles).

**Value addition all species:** grading eggs, chilling milk, yoghurt/cheese in outline with hygiene/food-safety rules, meat cutting/packaging/cold chain, smoked/dried fish, honey bottling, manure compost/biogas in outline. Value addition adds cost and risk: equipment, energy, packaging, spoilage, food-safety compliance, working capital. Calculation discipline: raw milk 100 L at ₦600 = ₦60,000; processed product revenue must exceed raw value + processing/packaging/labour/losses, or sell raw. Packaging protects, informs (label, expiry, storage), brands and eases transport; false labels/weights destroy trust and breach rules in outline.

| Product | Value-add step | Quality control |
|---|---|---|
| Eggs | Grading, trays, branding | Crack/dirt rejection, FIFO |
| Milk | Chilling, yoghurt | Hygiene, cold chain, expiry |
| Meat/fish | Cutting, smoking, freezing | Approved slaughter, temperature |
| Honey | Extraction, filtering, bottling | Ripe honey, moisture, clean jars |
| Manure | Composting | Maturity, no water contamination |

**Pollination and pesticide stewardship:** Bees pollinate many crops; farmers and beekeepers should communicate spraying plans, avoid spraying flowering crops/bee-active hours where labels/guidance require, and protect water/forage strips. Hive placement considers shade, wind, flooding, theft, livestock disturbance and flight paths away from paths/schools. Colony records — inspection date, queen/brood, stores, supers added, harvest kg, disease signs — turn beekeeping from luck to management. Honey quality tests in outline: moisture, cleanliness, taste/smell, labelling; fermented, smoky or adulterated honey must not be sold as pure. Value-addition equipment sharing through co-operatives can cut unit cost, but hygiene scheduling and maintenance responsibility must be agreed. Brand reputation is built by consistent weight/quality and honest origin.

Summary: Value addition must earn more than it costs, with food safety non-negotiable.

Practice: 12 hives, 18 kg each, ₦4,500/kg — yield and revenue? Milk processing adds ₦25,000 revenue but costs ₦31,000 — verdict?
Answers: 216 kg; **₦972,000** ✓. Processing loses ₦6,000 — sell raw or cut cost/raise price/quality.

**Extension — food safety chain:** Farm-to-consumer safety links animal health, withdrawal observance, clean water, hygienic milking/slaughter/processing, temperature control, pest control, worker hygiene/health, traceability (batch/date/source) and recall readiness. A single contamination incident can close a market for many farmers. School practicals must not sell food unless school/local rules permit and hygiene supervised. Cold chain breaks (warm transport, power failure) must trigger quality judgement, not relabelling. Packaging materials must be food-grade; reused chemical containers for food/feed are prohibited practice in principle. Labels must be truthful: net weight, ingredients/allergens where applicable, storage, expiry/best-before, producer contact — verify current labelling rules before printing examples.'),
(7, 'Feeds, pasture & ration economics', '["7", "Feeds, pasture & ration economics", "Pearson square, least-cost thinking, forage conservation, FCR", "Ration % proved; feed cost per kg gain"]'::jsonb, '- **Week 7 — Feeds/pasture:** Nutrient classes applied, Pearson square, ration balancing limits, feed quality/storage, pasture establishment/rotational grazing, hay/silage principles, feed cost economics.', 'TOPIC: Pearson square; least-cost thinking; forage conservation

Nutrients applied: energy, protein/amino acids, fibre (ruminants), minerals/vitamins, water — most important and most forgotten. **Pearson square** balances two feeds for one nutrient. Example: maize 8% crude protein, soybean meal 44% CP, target 20% CP. Parts maize = 44−20 = 24; parts soybean meal = 20−8 = 12; total 36. Maize = 24/36×100 = **66.7%**, soybean meal **33.3%** ✓. Proof: (24×8 + 12×44)/36 = (192+528)/36 = **20.0% CP** ✓. Limits: Pearson square ignores energy, amino acids, minerals, fibre, palatability, anti-nutritional factors and cost — a ration correct for protein can still be wrong overall. **Least-cost thinking:** compare cost per unit nutrient and animal performance, not bag price: feed A ₦900/kg FCR 2.0 costs ₦1,800/kg gain; feed B ₦800/kg FCR 2.4 costs ₦1,920/kg gain — cheaper bag, dearer gain ✓.

Feed quality/storage: dry, ventilated, pallets off floor, FIFO, pest/mould control; mouldy feed (mycotoxin risk) rejected, not diluted into good feed as classroom advice. Pasture: establishment, species/legume mix in outline, rotational grazing, rest/recovery, weed control, hay (dry) and silage (fermented, airtight) conservation principles, fodder trees/banks. Feed budgeting: animal numbers × daily intake × days = requirement; compare with pasture/conserved feed before dry season, buy/plant early.

```text
PEARSON SQUARE
Soybean meal 44% \          / 24 parts maize
                  TARGET 20%
Maize 8%         /          \ 12 parts soybean meal
Parts = diagonal differences. Prove by weighted average.
```

**Pasture measurement:** Estimate forage available (height, density, quadrat cuts in outline), animal intake requirement and grazing days before turnout; move stock before pasture is grazed to bare soil. Legumes fix nitrogen and raise protein but need establishment care, phosphorus/soil conditions in outline and bloat awareness in ruminants (veterinary principles). Conserved forage quality depends on cutting stage, drying/ensiling speed, storage losses and mould rejection. Crop residues are feed only if safe (pesticide interval, mould, soil contamination) and supplemented for protein/minerals where deficient. Feed mill/on-farm mixing: accurate weighing, mixing order, batch records, ingredient quality, no prohibited substances, label/store finished feed by species — feed for one species may harm another. Cost per nutrient example: protein supplement at ₦1,200/kg with 40% CP costs ₦3,000/kg CP; at ₦1,000/kg with 25% CP costs ₦4,000/kg CP ✓ — dearer bag can be cheaper nutrient, subject to amino acids/energy.

Summary: Balance nutrient, prove percentage, then judge cost per kg gain/litre/dozen.

Practice: Feed X 10% CP, feed Y 40% CP, target 18%. Parts and percentages, with proof.
Answers: X parts 40−18 = 22; Y parts 18−10 = 8; total 30; X **73.3%**, Y **26.7%**; proof (22×10+8×40)/30 = 540/30 = **18%** ✓.

**Extension — feed resources and safety:** Local feed resources (crop residues, agro-industrial by-products, forage legumes, kitchen waste where safe/legal) can cut cost but vary in quality and may carry mould, pesticide, salt or disease risk; swill feeding rules and heat treatment must follow current veterinary guidance. Formulation by species/stage: starter/grower/finisher poultry, lactating vs dry ruminant, gestating vs lactating sow — one ration for all wastes money or starves production. Water intake drives feed intake; trough/drinker space, cleanliness and temperature matter. Feed additives/enzymes/probiotics in outline only, evidence and label directions required; no classroom dose recommendations. Record feed issued by house/batch and refusals/wastage; feeder adjustment can save more than ration reformulation. Climate-smart feeding: shade, feeding cooler hours in heat stress principles, drought feed reserves.'),
(8, 'Health, breeding, marketing & climate', '["8", "Health, breeding, marketing & climate", "Biosecurity, zoonoses, withdrawal, selection/culling, value chain, resilience", "Integrated farm plan"]'::jsonb, '- **Week 8 — Health/breeding/marketing/climate:** Biosecurity zones, quarantine, zoonoses, drug withdrawal/resistance principles, selection/culling/records, marketing channels/pricing, waste/manure value, heat/drought/flood resilience.', 'TOPIC: Integrated farm plan at final standard

**Biosecurity:** zones (clean/dirty), controlled entry, footbaths/hand hygiene principles, quarantine/isolation of new/sick stock, all-in/all-out, cleaning/disinfection between batches, carcass/manure disposal, pest/wild-bird control, vehicle/equipment hygiene. **Zoonoses** (diseases transmissible animal–human in outline: rabies, brucellosis, anthrax, avian influenza named as examples — verify current guidance) require protective handling, no consumption of sick/dead animals, prompt veterinary/public-health reporting. **Drug safety:** veterinary diagnosis, label dose/route only by trained persons, withdrawal period for milk/meat/eggs, record treatments, antimicrobial resistance from misuse — Flag 2 governs all practicals. **Breeding:** selection on records (growth, fertility, milk/eggs, mothering, health), avoid inbreeding, cull unproductive/chronically ill humanely, replacement rearing, sire/queen/broodstock quality. Genetic gain without feed/health/housing is wasted.

**Marketing:** channel choice (farm gate, middleman, co-operative, processor, direct/online), grading, timing (festive demand in outline), transport welfare, price information, contracts, value addition (Week 6). **Climate resilience:** shade/ventilation, water storage, drought feed reserve, flood-safe housing/pond bunds, heat-tolerant breeds/systems in outline, manure/biogas, tree planting, diversified enterprises/income. Waste is resource and pollutant: compost/manure to crops, biogas in outline, never discharge untreated waste to streams.

```text
INTEGRATED FARM PLAN
Records -> Breeding/selection -> Feed/pasture -> Housing/biosecurity
   ^                                                        |
   +---- Marketing/value addition <- Production/health <----+
Climate/water/energy risk checked at every step.
```

**One Health and market access:** Animal health, human health and environment connect: safe manure/water, zoonosis control, antimicrobial stewardship, wildlife contact management and food hygiene protect farm family and buyers. Disease outbreak communication must be prompt and honest to veterinary authorities and buyers; hiding disease spreads loss and destroys trust. Marketing contracts should state quantity, quality/weight, price/formula, delivery, payment timing, rejection rules and dispute process — verbal festive-season promises are risk. Price seasonality: plan production timing for demand peaks only if feed/health/housing support it; chasing peak price with overcrowding or immature stock backfires. Climate adaptation is budgeted (shade, water storage, feed reserve, insurance outline, diversified income), not improvised during drought/flood. Review farm plan after each cycle/season with records and update budgets.

Summary: Health, genetics, feed, marketing and climate form one system; weakest link sets profit.

Practice: State five biosecurity measures for a poultry farm receiving visitors; two zoonosis precautions; two climate adaptations for dairy goats.
Answers: Controlled entry, protective clothing/footbath, quarantine new birds, all-in/all-out cleaning, carcass disposal/pest control; gloves/handwashing, no sick-animal consumption/reporting; shade/water storage, drought forage reserve/flood-safe housing.

**Extension — farm assurance and traceability:** Buyers increasingly ask source, feed, treatment and welfare records. Batch identification (house, pond, hive, litter), movement records, treatment/withdrawal log and sales invoices allow tracing problems and proving quality. Good agricultural practice in outline: safe inputs, worker welfare, environmental care, record keeping. Youth/women enterprise access, land tenure and finance constraints should be discussed factually in cases without stereotypes. Technology in outline: mobile records, price information, solar lighting/pumping, sensors — adopt only where power, maintenance, skills and cost-benefit support it; technology does not replace stockmanship. Final farm plan must name responsible person, daily/weekly/monthly tasks, emergency contacts (veterinary, feed, buyer), and review date.

**Cross-week case — integrated farm review:** A mixed farm keeps layers, goats, pond fish and bees. Review meeting uses records: lay % and feed per dozen, goat kidding/weaning and dry-season forage stock, fish survival/biomass/feed remaining, honey kg/hive and pollination benefit to crops. Cash from eggs/milk funds fish feed; goat manure composts crop land; bee forage strips protect pollinators; biosecurity separates poultry visitors from other stock; marketing staggers sales so cash arrives monthly. Weakest link this season is dry-season feed and water — budget therefore prioritises forage conservation and water storage before expanding animal numbers. Expansion without feed, housing, labour and market is not growth; it is larger loss. SS3 answers should always name limiting resource and sequence improvements.'),
(9, 'Integrated revision', '["9", "Integrated revision", "Cross-species cases, calculation clinic", "Whole-syllabus integration"]'::jsonb, '- **Week 9 — Revision:** Integrated cases and calculation clinic. **Week 10 — Mock:** Timed paper, answers, marking, technique.', 'TOPIC: No new topic — cross-species cases and calculation clinic

**Case 1 (poultry money):** Week 1 budget with FCR worsening cost ₦311,040 — profit falls ₦750,000 to **₦438,960** ✓; propose three management corrections. **Case 2 (ruminant dry season):** dairy margin ₦5,000/day at 20 L vs ₦1,400 at 14 L — feed conservation, body condition, breeding timing plan. **Case 3 (fish feed):** biomass 2,040 kg, FCR 1.6, feed 3,264 kg; if survival falls to 75% (2,250 fish, biomass 1,800 kg, feed at same FCR 2,880 kg) state revenue/feed change at Week 5 prices: revenue ₦6,300,000, feed ₦3,456,000 ✓. **Case 4 (ration):** Pearson square proof from memory, then cost-per-kg-gain comparison. **Case 5 (health/marketing):** unusual poultry deaths before sale — biosecurity, reporting, no sale of sick birds, buyer communication, records.

Calculation clinic: mortality %, FCR, lay %, dressing %, margin over feed, stocking/biomass/feed, Pearson square, gross margin/profit, honey revenue. Error clinic: FCR inverted (gain/feed); lay % using hens housed vs present without stating; dressing % on carcass denominator; Pearson parts assigned to wrong feed; gross margin called profit; drug doses invented (Flag 2); prices quoted as current. Objective drill (answers in brackets): 1. FCR unit (kg feed/kg gain). 2. Dressing % numerator (carcass weight). 3. Pearson proof (weighted average). 4. Zoonosis (animal–human transmission). 5. Withdrawal period protects (consumer from residues). 6. All-in/all-out aids (disease break). 7. Egg FIFO (oldest sold first). 8. Margin over feed excludes (fixed costs). 9. Dawn fish gasping suggests (low oxygen). 10. Adulterated honey (quality/fraud failure).'),
(10, 'Mock examination', '["10", "Mock examination", "Original paper, answers, marking, technique", "WAEC/NECO rehearsal"]'::jsonb, '### Week 10 — Mock examination\n- See the full weekly notes for teaching detail, practice, answers and review.', 'TOPIC: Original timed paper, answers, marking guide, technique

**Instructions:** Time 2 hours. Section A objectives (sample); Section B answer three of four. Show workings; state exclusions in budgets; no drug doses.

**Section A:** 1. FCR 2.0 means (A 2 kg gain/kg feed B 2 kg feed/kg gain C 2% mortality D 2 eggs/day). 2. Pearson square balances (A price B one nutrient C housing D market). 3. Dressing % = (A live/carcass B carcass/live C feed/gain D eggs/hens). 4. Biosecurity includes (A quarantine B selling sick birds C visitor free entry D mixing batches). 5. Gross margin = revenue − (A fixed B variable C tax D capital). Answers: 1B, 2B, 3B, 4A, 5B.

**Section B:**
Q1. Broilers: 2,000 placed, 60 deaths, feed 7,200 kg, gain 3,600 kg, feed ₦850/kg. Mortality, FCR, feed cost/kg gain, total feed cost. **Answer:** mortality **3.0%**; FCR **2.00**; ₦1,700/kg gain; total **₦6,120,000** ✓.
Q2. Dairy cow: 18 L/day at ₦650, feed ₦7,500/day; dressing steer live 420 kg carcass 231 kg. Margin over feed, dressing %, two mastitis-prevention principles. **Answer:** revenue ₦11,700; margin **₦4,200/day**; dressing **55%** ✓; clean milking/teat hygiene, bedding, veterinary referral/withdrawal.
Q3. Fish: pond 800 m², 3/m², survival 85%, harvest 0.7 kg, FCR 1.5, price ₦3,200/kg, feed ₦1,100/kg. Stocked, harvested, biomass, feed, revenue, margin over feed. **Answer:** stocked 2,400; harvested 2,040; biomass 1,428 kg; feed 2,142 kg; revenue ₦4,569,600; feed cost ₦2,356,200; margin over feed **₦2,213,400** ✓ (exclusions stated).
Q4. Ration + enterprise: maize 9% CP, groundnut cake 45% CP, target 21% CP — parts, %, proof; honey 15 hives×16 kg×₦4,200 revenue; two value-addition quality controls. **Answer:** maize parts 24, cake parts 12, total 36; 66.7%/33.3%; proof (24×9+12×45)/36 = 756/36 = **21%** ✓; honey 240 kg, **₦1,008,000** ✓; ripe honey/moisture, clean food-grade packaging/labelling.

**Marking guide:** Method + unit + check for calculations; budget exclusions stated; health answers principle-based with veterinary referral, no invented doses; case verdicts justified. **Technique:** Formula first, substitute, unit, interpret; compare enterprises on same basis; leave 10 minutes to re-check arithmetic and units.

**End of SS3 Second Term Livestock Farming.** Checks proved: broiler margin/profit and sensitivity, FCR 2.00, lay 85%, dressing 55%, pig profit ₦150,000, fish biomass 2,040 kg/feed 3,264 kg, honey ₦1,200,000, Pearson 20% proof, mock fish margin ₦2,213,400. All Python-verified.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'livestock-farming' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'yoruba-language', 'Yoruba Language', 'yoruba', 17, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching (Yoruba orthography)**\n> 1. Yoruba tone marks and underdots in this file must be verified word by word by a qualified Yoruba teacher against the school''s approved textbook/dictionary before printing. Mid tone is normally unmarked; high tone takes acute (á), low tone grave (à); underdots distinguish ẹ, ọ, ṣ from e, o, s. A missing tone/underdot can change meaning. English glosses do not replace correct Yoruba spelling.\n> 2. **Check the current WAEC and NECO Yoruba syllabus and prescribed-text lists for the candidates'' exact examination year.** Topic titles, grammar terms, paper structure and set books were not verified document-by-document against official documents in this run. Do not teach titles or paper details from websites alone.\n> 3. Dialect variation is real: standard written Yoruba (èdè àjùmọ̀lò) is the examination target. Respect home dialects; never mock dialect forms while teaching the standard.\n> 4. Àṣà content on marriage, origin traditions, death/funeral and traditional religion is taught factually and respectfully in outline. No learner is required to participate in any rite against their faith, disclose family practice, or practise divination. Ifá/oríkì are studied as literature/culture in outline only.\n> 5. Proverbs/examples are short commonly taught forms in original explanation; verify exact wording, tones and meanings in approved texts. Comprehension/translation passages here are original MOA writing; do not lift WAEC/NECO past-paper passages without checking copyright/examination rules."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Èdè: Àròkọ àpèjúwe àti ìròyìn', '["1", "Èdè: Àròkọ àpèjúwe àti ìròyìn", "Write descriptive essay and report in correct form", "Planning; drafting", "Model outlines"]'::jsonb, '- **Week 1 — Àpèjúwe/ìròyìn:** Sensory detail, order (space/time), figurative language; report form — headline, who/what/when/where, facts, conclusion.', 'TOPIC: Painting with words; reporting facts in form

Meaning: **Àròkọ àpèjúwe** (descriptive composition) makes the reader see, hear and feel a person, place, object or scene. **Ìròyìn** (report) records an event factually for a reader who was not there. SS1 did narrative (oníròyìn), SS2 expository/argumentative (alálàyé/àríyànjiyàn) and letters; these two complete the composition family. Verify Yoruba labels against the school glossary.

Àpèjúwe method: (1) choose a clear focus — one market at dawn, one person, one room; (2) organise by space (near to far, outside to inside) or time (before, during, after); (3) use the senses — ìrí (sight), ìgbọ́ (sound), òórùn (smell), ìtọ́wò (taste), ìfọwọ́kàn (touch) in outline vocabulary (verify); (4) use figurative language sparingly — àfiwé (simile), ìṣàpèjúwe-type metaphor terms per glossary — and apt òwe (proverb) only where it fits; (5) specific detail beats general praise: not "ọjà náà dára" but the trader, the goods, the sounds, the light. Opening hooks the reader; closing leaves one lasting impression.

Ìròyìn method: (1) headline/title stating the event; (2) opening answering ta ni (who), kí ni (what), nígbà wo (when), níbo (where), and where apt kí ló dé (why/how); (3) body in order of importance or time, facts only, names/titles correct, figures accurate; (4) quotations attributed, not invented; (5) conclusion — outcome or next step. Register is formal and neutral; no slang, no personal opinion unless the task asks for comment. A school report (e.g. inter-house sports, a visit, a club activity) is the common examination form in outline.

| Feature | Àpèjúwe | Ìròyìn |
|---|---|---|
| Purpose | Make reader experience | Inform reader accurately |
| Language | Sensory, figurative | Factual, neutral, formal |
| Order | Space/time impression | Importance/time, 5 questions first |
| Opinion | Writer''s impression allowed | Excluded unless asked |

Worked planning example (original): àpèjúwe title "Ọjà ní àárọ̀" (the market in the morning — verify tones). Focus: one market waking. Order: time — darkness and first traders, sunrise and full noise, mid-morning bargaining. Senses: sight (lamps, colours of cloth and peppers), sound (greetings, bargaining, a radio), smell (roasted corn, spices), touch (cool morning air, rough yam skin), taste (first taste of àkàrà in outline). Figurative language: one àfiwé only, placed where it earns its keep; one òwe at the close if it truly fits the scene. Weak plan lists everything in the market; strong plan selects one route through it and lets detail accumulate. The same selection discipline serves ìròyìn: a report of inter-house sports selects results, records and incidents that matter, in order, and leaves out the writer''s feelings about the weather unless weather affected the event.

Summary (àkótán): Àpèjúwe = focus, order, senses, specific detail. Ìròyìn = headline, five questions, facts in order, neutral register. Form marks are lost before content marks — obey the form.

Practice:
1. Plan an àpèjúwe of a market at dawn: focus, order, five sensory details.
2. Write the headline and opening paragraph of an ìròyìn on a school inter-house sports day (original details).
3. State three differences between àpèjúwe and ìròyìn.

Answers (ìdáhùn):
1. Focus stated; spatial/temporal order; sight/sound/smell/taste/touch details in standard orthography.
2. Headline + who/what/when/where in opening; neutral formal register.
3. Any three rows of the table.'),
(2, 'Èdè: Ògbufọ̀ àti àkótán timed', '["2", "Èdè: Ògbufọ̀ àti àkótán timed", "Translate and summarise accurately under time", "Timed drills", "Original passages"]'::jsonb, '- **Week 2 — Ògbufọ̀/àkótán:** Meaning over word-for-word, idiom/proverb handling, register; summary own words, limit, no examples/opinion.', 'TOPIC: Translation and summary under time

Meaning: **Ògbufọ̀** (translation, also ìtumọ̀ in some glossaries — verify) transfers meaning between Yoruba and English preserving sense, register and tone. **Àkótán** (summary, SS2 link) restates main points in own words within a limit. SS3 adds speed and traps: idioms, proverbs, culture-bound words.

Ògbufọ̀ rules: (1) read the whole sentence/passage first; translate meaning, not word order; (2) idiom/proverb — give equivalent meaning, not literal nonsense; where no equivalent exists, translate sense and keep image if clear; (3) culture-bound terms (oyè titles, foods, ceremonies) — keep the Yoruba term and gloss briefly where the task allows; (4) register match — formal stays formal, dialogue stays spoken; (5) tone marks/underdots in Yoruba output are part of accuracy; (6) check names, numbers, negation — a dropped "kò" reverses meaning.

Original drill passage (MOA writing): "Ní àárọ̀ ọjọ́ Ajé, ìyá mi jí ní kùtùkùtù. Ó se oúnjẹ, ó sì múra àwọn ọmọ rẹ̀ sílẹ̀ fún ilé-ìwé. Bí ó tilẹ̀ jẹ́ pé òjò ń rọ̀, kò jẹ́ kí ìrẹ̀wẹ̀sì bá wa; ó ní, ''Ẹni tí ó bá ṣe iṣẹ́ rẹ̀ ní àkókò, kò ní bẹ̀rù ọjọ́ ọ̀la.''" Translate into English. Marking points: Monday morning, early rising, cooking and preparing children for school, rain without discouragement, the saying rendered by meaning (whoever does their work on time need not fear tomorrow). Verify every tone in class against the dictionary.

Àkótán speed method: (1) read twice, underline main points only; (2) list points in own words, merge repeats, drop examples/illustrations; (3) write in connected sentences within the word limit, third person, no opinion, no new information; (4) count words, proofread tones/underdots. Common losses: copying sentences, including examples, exceeding limit, adding conclusion the passage did not make.

Àkàyé at examination speed (SS1/SS2 link, final drill): read questions before the passage so reading is purposeful; literal questions answered from the text, inferential questions answered from text plus reasoning stated, vocabulary questions answered by context not dictionary memory; "explain in your own words" forbids copying the phrase. Time allocation in class rehearsal: passage and questions scanned first, easy questions answered first, summary points underlined during first reading so àkótán drafting starts from marked points, final five minutes reserved for tone/underdot proofreading. Learners log whether losses came from vocabulary, inference, copying, word limit or orthography — each loss type has a different drill, and final-term lessons target the logged type, not general re-reading.

Summary: Ògbufọ̀ = meaning, idiom by sense, register, negation/numbers checked. Àkótán = main points, own words, limit obeyed. Both are accuracy-under-time skills.

Practice:
1. Translate the MOA passage above into English.
2. Translate into Yoruba: "The market was full, but the old woman sold all her oranges before noon." (Standard orthography, tones marked.)
3. State four àkótán rules and two ògbufọ̀ traps.

Answers:
1. Marking points above; meaning preserved, saying by sense.
2. Teacher-verified rendering, e.g. "Ọjà kún, ṣùgbọ́n arúgbó obìnrin náà ta gbogbo ọsàn rẹ̀ tán kí ọ̀sán tó pé" — verify tones/wording in class; alternatives accepted if accurate.
3. Own words, main points, limit, no examples/opinion; traps: literal idiom, dropped negation, register shift, numbers (any two).'),
(3, 'Èdè: Gírámà — gbólóhùn oníbọ̀', '["3", "Èdè: Gírámà — gbólóhùn oníbọ̀", "Analyse complex sentences, particles, negation/question", "Sentence analysis", "Chart"]'::jsonb, '- **Week 3 — Gírámà:** Main/subordinate clauses (verify terms), conjunctions in depth, question/negation forms, ẹ̀yán (qualifier) in complex sentences.', 'TOPIC: Clauses, conjunctions, question and negation in depth

Meaning: **Gbólóhùn** is the sentence (SS2 link: simple/compound/complex in outline, subject–verb–object order). SS3 analyses **complex sentences** — a main clause joined to subordinate clause(s) — and the particles that build questions, negation and emphasis. Grammar terms vary by textbook; verify every Yoruba term against the school glossary before printing.

Clause method: (1) find the main verb and its subject — the clause that can stand alone; (2) find subordinate clauses introduced by linkers such as nígbà tí (when), bí (if/as), nítorí (because), kí (so that/in order to, in outline), tí (that/which, relative) — verify forms/tones; (3) state each clause''s function — time, reason, condition, purpose, description (ẹ̀yán, qualifier, SS2 link); (4) check word order inside each clause — Yoruba order is not English order, and translation must not import English structure.

Question forms in outline: ṣé (yes/no question particle), ta ni (who), kí ni (what), níbo (where), nígbà wo (when), báwo (how), mélòó (how many/much), èwo (which) — verify tones. Negation in outline: kò (not, before verb), kì í ṣe (is not), má ṣe (do not, imperative), kò tíì (not yet) — verify. Emphasis/focus: fronting with ni (e.g. "Ìwé ni mo rà" — it is a book I bought, verify tones) — a favourite examination structure. Serial verb constructions in outline: chained verbs sharing a subject (e.g. "Ó mú ìwé wá" — he brought the book, verify) must be analysed as Yoruba structure, not translated word by word.

| Structure | Example (verify tones) | Function |
|---|---|---|
| Time clause | Nígbà tí mo dé, ó ti lọ | When I arrived, he had left |
| Reason clause | Ó dúró nítorí pé òjò ń rọ̀ | He waited because of rain |
| Focus with ni | Ìwé ni mo rà | It is a book that I bought |
| Negation | Kò wá | He/she did not come |
| Question | Ṣé ó ti wá? | Has he/she come? |

Summary: Find main clause, name subordinate functions, respect Yoruba order, master question/negation/focus particles. Analysis marks come from function labels proved on the sentence.

Practice:
1. Analyse: "Nígbà tí mo dé ilé, ìyá mi ti se oúnjẹ." (Clauses and functions; verify tones.)
2. Turn into a question and a negative: "Ó ti lọ sí ọjà."
3. Explain focus with ni using an original example.

Answers:
1. Main clause "ìyá mi ti se oúnjẹ"; subordinate time clause "nígbà tí mo dé ilé".
2. "Ṣé ó ti lọ sí ọjà?" / "Kò tíì lọ sí ọjà" (not yet) or "Kò lọ sí ọjà" — teacher-verified forms.
3. Fronted element + ni + rest; emphasis on fronted element; example verified.'),
(4, 'Èdè: Àkọtọ́ àti ohùn examination traps', '["4", "Èdè: Àkọtọ́ àti ohùn examination traps", "Apply tone/underdot/elision rules in writing", "Error-hunt drills", "Sound chart"]'::jsonb, '- **Week 4 — Àkọtọ́:** Minimal pairs, syllabic nasal, elision in writing, common spelling traps, proofreading method.', 'TOPIC: Tone, underdots, elision and proofreading

Meaning: **Àkọtọ́** is orthography/spelling; **ohùn** is tone (SS1/SS2 fonọ́lọ́jì links). In the final examination, tone/underdot errors cost marks in every Èdè answer and can change meaning. This week is an error-hunt: find, correct, and learn the rule.

Core rules recap: three tones — high (á), mid (unmarked), low (à); underdots ẹ/ọ/ṣ distinct from e/o/s; nasalised vowels written with n after vowel in standard orthography in outline (e.g. ìn, ọn-type forms — verify); syllabic nasal m/n carrying tone (e.g. ń, ṅ-type forms per textbook — verify); vowel elision/assimilation in speech (ìsúnkì/ìjẹyọ outline, SS2 link) versus what standard writing keeps — write the standard form the school requires, not casual speech spelling.

Minimal-pair awareness (verify each pair in dictionary): words distinguished only by tone or underdot must be drilled as pairs, e.g. forms of igbá/ìgbà-type contrasts and ẹ̀/è-type vowel contrasts as the textbook gives them. Do not invent pairs; take them from the approved dictionary and mark tones fully in drills, then practise writing them in sentences.

Proofreading method for examination scripts: (1) first pass meaning — negation, numbers, names; (2) second pass underdots — every e/o/s checked: should it be ẹ/ọ/ṣ?; (3) third pass tones — high/low marked where school requires, mid left unmarked; (4) fourth pass sentence order and punctuation. Four short passes beat one long stare.

| Trap | Wrong habit | Examination habit |
|---|---|---|
| Underdots | Writing e/o/s everywhere | Check each vowel/consonant |
| Tone | Marking every syllable or none | High/low marked, mid unmarked |
| Elision | Speech spelling in formal essay | Standard written form |
| Negation | Dropping kò in translation | Negation checked first |

Summary: Tone and underdot are meaning. Drill minimal pairs from the dictionary, write standard forms, proofread in four passes.

Practice:
1. Correct and explain: a teacher-supplied paragraph with ten planted tone/underdot errors.
2. State the three tones and how each is written.
3. Write five sentences using ẹ, ọ and ṣ correctly (teacher-verified).

Answers:
1. Errors found with rule stated for each.
2. High acute, mid unmarked, low grave.
3. Sentences verified word by word.'),
(5, 'Àṣà: Ìgbéyàwó', '["5", "Àṣà: Ìgbéyàwó", "Explain traditional marriage stages/values in outline", "Chart discussion", "Chart"]'::jsonb, '- **Week 5 — Ìgbéyàwó:** Ìfojúsọ́nà/ìdána-type stages in outline (verify terms/order locally), ìjọhẹn/ẹ̀rù ìyàwó in outline, values, modern changes.', 'TOPIC: Stages, values and change in outline

Meaning: **Ìgbéyàwó** is marriage. Traditional Yoruba marriage joins two families, not only two individuals, through staged inquiry, agreement and celebration. Stages, terms and items vary by locality and family; teach the approved textbook outline, verify terms/order locally, and treat every family''s practice with respect. No learner discloses family arrangements.

Stages in outline (verify terms, tones and order): (1) **ìfojúsọ́nà / ìwádìí** — inquiry into character and family background of both sides (verify label); (2) courtship/consent of the couple, with family knowledge; (3) **ìdána** — formal introduction/engagement where families meet and intentions are declared (verify); (4) **ẹ̀rù ìyàwó** — bride''s gifts/items presented by groom''s family (verify list in textbook; items symbolise honour and provision, not purchase); (5) **ìjọhẹn**-type presentation/acceptance proceedings in outline where the textbook gives them; (6) wedding celebration, prayers/blessings according to family faith, feasting, oríkì and music; (7) **ìkómọjáde**-type outing/presentation customs in outline where applicable. Modern practice often combines traditional, religious (church/mosque) and court/registry marriage; examination answers note combination and change without mocking either.

Values: family unity and alliance, character investigation before commitment, honour of the bride and her family, public witness, blessing and fertility prayers in outline, responsibility of the groom to provide, respect between in-laws (àná). Roles: **alárinà** (intermediary/matchmaker figure in outline), family heads, **olórí ẹbí**, friends (**àwọn ọ̀rẹ́**) supporting with aso-ebi in modern outline. Ìwà ọmọlúàbí (SS1 link) governs conduct throughout: honesty in inquiry, no extravagance that indebts families, consent respected.

Change and examination judgement: education, urban life, cost and faith have changed timing, items and scale; core values — family involvement, character, public honour, blessing — persist. Balanced answers give continuity and change, each with examples in outline.

| Stage (outline) | Purpose | Value shown |
|---|---|---|
| Ìwádìí (inquiry) | Know character/family | Prudence, honesty |
| Ìdána (introduction) | Families meet, intent declared | Alliance, respect |
| Ẹ̀rù ìyàwó (gifts) | Honour bride/family | Provision, gratitude |
| Celebration/blessing | Public witness, prayers | Community, faith |
| Combined modern forms | Traditional + religious/court | Adaptation |

Roles and speech in outline: the **alárinà** carries messages between families with discretion and truthfulness; family heads speak for their houses; the bride''s family receives and blesses; the groom''s family presents ẹ̀rù ìyàwó with humility; friends support with presence, music and aso-ebi in modern practice. Examination answers that name roles and their duties outscore answers that only list items. Items themselves are symbolic: foodstuffs for provision, cloth for honour and covering, money/gifts for support — the meaning, not the price, is the syllabus point, and extravagance that indebts either family contradicts ìwà ọmọlúàbí. Consent and character inquiry protect both parties; a marriage built on deception in inquiry is presented in teaching as a warning, whatever the celebration looked like.

Summary: Ìgbéyàwó joins families through inquiry, introduction, gifts, blessing and celebration; values persist through modern change. Terms/order verified locally.

Practice:
1. Outline four stages of traditional marriage and the purpose of each.
2. State four values shown in ìgbéyàwó.
3. Give three ways modern marriage practice has changed and two continuities.

Answers:
1. Any four stages in order with purposes (textbook outline).
2. Family unity, character, honour, witness, blessing, responsibility (any four).
3. Changes: combined ceremonies, timing/education, cost/scale, registry; continuities: family involvement, blessing/honour (any three/two).'),
(6, 'Àṣà: Iṣẹ́, ọjà, oúnjẹ, aṣọ, ilé', '["6", "Àṣà: Iṣẹ́, ọjà, oúnjẹ, aṣọ, ilé", "Explain work, market, food, dress, housing culture", "Discussion; vocabulary", "Chart"]'::jsonb, '- **Week 6 — Iṣẹ́/ọjà:** Farming, crafts, trading, market organisation, food/dress/housing vocabulary and values (ìwà ọmọlúàbí link).', 'TOPIC: Material culture and the values inside it

Meaning: **Àṣà** includes material culture — how people work, trade, eat, dress and build — and the values those practices carry. Examination answers combine accurate vocabulary (standard orthography) with explanation, not lists alone.

**Iṣẹ́ (work):** farming (**àgbẹ̀** — cocoa, yam, cassava, maize in outline), crafts (blacksmithing **alágbẹ̀dẹ**, weaving **aṣọ òkè** production, carving, pottery in outline), trading, and modern professions. Values: diligence, apprenticeship (**ìkọ́ṣẹ́** in outline), honesty in measure, communal labour (**ààrọ̀** cooperative work in outline — verify). **Ọjà (market):** periodic markets, market women/men, **ìyálọ́jà** (market leader in outline), haggling (**ìnáwó**-type bargaining vocabulary per textbook — verify), credit and trust, market as social/news centre. Proverbs on work/market only as textbook verifies wording/tones.

**Oúnjẹ (food):** staples and dishes in outline — àmàlà, ẹ̀bà, ìyán (pounded yam), fùfú, àkàrà, mọ́ínmọ́ín, ẹ̀fọ́ rírò, ewédú, gbẹ̀gìrì (verify spellings/tones); hospitality to guests, eating together, gratitude, no waste. **Aṣọ (dress):** aṣọ òkè, àdìrẹ (tie-dye), aṣọ ẹbí for occasions, men''s agbádá/ṣòkòtò/fìlà and women''s ìró/bùbá/gèlè in outline (verify); dress as identity, modesty, celebration, status without extravagance. **Ilé (housing):** traditional compound (**agbo ilé**) with courtyard, extended family living, modern flats/duplexes; values of togetherness, respect for elders, hospitality (**àlejò**).

| Area | Vocabulary focus (verify) | Value |
|---|---|---|
| Iṣẹ́ | Àgbẹ̀, alágbẹ̀dẹ, ìkọ́ṣẹ́ | Diligence, skill |
| Ọjà | Ìyálọ́jà, ìnáwó-type terms | Trust, honesty |
| Oúnjẹ | Àmàlà, ìyán, ewédú, gbẹ̀gìrì | Hospitality, gratitude |
| Aṣọ | Aṣọ òkè, àdìrẹ, agbádá, gèlè | Identity, celebration |
| Ilé | Agbo ilé, àlejò | Togetherness, respect |

Vocabulary building for àṣà answers: learners keep a strand notebook — term in standard orthography with tones, meaning, one sentence using it, topic it belongs to — verified weekly. Fifty verified terms across ìgbéyàwó, ọjà, oúnjẹ, aṣọ, ilé, oyè and ìsọmọlórúkọ cover most short-answer needs. Unverified vocabulary from memory is the commonest source of tone/underdot loss in àṣà answers; the notebook removes that risk before the examination.

Summary: Work, market, food, dress and housing carry diligence, trust, hospitality, identity and togetherness. Vocabulary accuracy plus value explanation earns marks.

Practice:
1. State four traditional occupations and one value each shows.
2. Explain the role of ìyálọ́jà and two functions of the market beyond buying/selling.
3. Name four foods and four items of dress in standard orthography (teacher-verified).

Answers:
1. Farming, smithing, weaving, carving, pottery, trading with values (any four).
2. Market leadership/order/welfare in outline; news, social meeting, credit/trust, dispute settlement (any two).
3. Verified spellings with underdots/tones.'),
(7, 'Àṣà: Ìtàn ìṣẹ̀dálẹ̀; ikú àti ìsìnkú outline', '["7", "Àṣà: Ìtàn ìṣẹ̀dálẹ̀; ikú àti ìsìnkú outline", "Explain origin traditions; funeral customs respectfully", "Discussion", "Chart"]'::jsonb, '- **Week 7 — Ìṣẹ̀dálẹ̀/ìsìnkú:** Ilé-Ifẹ̀/Odùduwà traditions as traditions, migration accounts; funeral stages/values in outline, respectful treatment.', 'TOPIC: Origin traditions and funeral customs, taught factually and respectfully

Meaning: **Ìtàn ìṣẹ̀dálẹ̀** are origin traditions — accounts a people tells of its beginnings. They are taught as traditions with meaning and identity value, distinguished from documented history where the textbook does so. **Ikú** (death) and **ìsìnkú** (burial/funeral) customs express grief, honour and family unity. Both topics are outline only, respectful, with no participation in rites and no disclosure of family practice.

Origin traditions in outline (verify textbook account): Ilé-Ifẹ̀ as ancestral home; **Odùduwà** as founding figure in Yoruba tradition, with princes dispersing to found kingdoms (e.g. Ọ̀yọ́, Ìjẹ̀bú, Ẹ̀gbá, Kétu-type lists as textbook gives them — verify); creation account involving Olódùmarè and the descent/earth-spreading motif in outline; migration accounts from the east/northeast in some traditions. Examination handling: "according to tradition…" language, what the account explains (unity of Yoruba peoples, kingship legitimacy, Ifẹ̀ centrality), and variation between accounts noted without ridicule. SS2 oyè/ìjọba link: kingship traces legitimacy to these traditions.

Death and funeral in outline: announcement and mourning, condolence visits (**ìkẹ́dùn**-type vocabulary per textbook — verify), burial timing varying by faith/age/status, funeral celebration for the aged (**òkú àgbà**-type concepts in outline — verify terms), oríkì and praise of the deceased, inheritance and care of dependants, remembrance. Values: honouring elders in life and death, family unity in grief, dignity, support for bereaved, belief in accountability/afterlife according to faith. Modern changes: mortuary keeping, printed programmes, combined religious services, cost concerns — balanced judgement as in Week 5.

Sensitive handling: some learners will have recent bereavement. Teach in outline, allow quiet non-participation in discussion, never ask for personal experience, follow school policy and faith sensitivity throughout.

Summary: Origin traditions explain identity and kingship legitimacy ("according to tradition"); funeral customs honour the dead and unite the bereaved. Outline, respect, no participation, no disclosure.

Practice:
1. Outline the Odùduwà/Ilé-Ifẹ̀ tradition and state two things it explains.
2. State four values shown in ìsìnkú customs in outline.
3. Give two modern changes in funeral practice and two continuities.

Answers:
1. Tradition outline with "according to tradition" framing; explains unity, kingship, Ifẹ̀ centrality (any two).
2. Honour, unity, dignity, support, remembrance (any four).
3. Changes: mortuary, programmes, combined services, cost; continuities: family gathering, honour/praise (any two each).'),
(8, 'Lítíréṣọ̀ examination workshop', '["8", "Lítíréṣọ̀ examination workshop", "Answer oral/written literature questions with evidence", "Timed essays", "Prescribed texts"]'::jsonb, '- **Week 8 — Lítíréṣọ̀:** Àlọ́ Ìjàpá, Ẹ̀gún Aláré, Oríkì Ifá as literature; written prose/drama/poetry appreciation; evidence method.', 'TOPIC: Evidence method for àlọ́, ẹ̀gún, oríkì Ifá and written texts

Meaning: Final lítíréṣọ̀ questions test appreciation with evidence: form, character, theme, language, performance and judgement. Prescribed oral texts named only (verify current WAEC/NECO list): Àkójọpọ̀ Aló Ìjàpá (Apá Kẹjọ) (Adébóyè Babalọlá), Ẹ̀gún Aláré (Lawuyi Ogunniran), Ojúlówó Oríkì Ifá Apá Kínní (Akano Fasina Agboola); written prose/drama/poetry set books confirmed from the official list. No text reproduced; teach with texts open.

**Àlọ́ Ìjàpá (tortoise tales):** Ìjàpá as trickster — cleverness, greed, pride and their consequences; animal characters as human types; structure (problem, trick, reversal, moral); language — òwe, songs/refrains where present, dialogue; audience participation in performance. Examination angles: character judgement (clever vs greedy), moral teaching, humour and satire of human faults. Verify each tale''s plot in the text; do not invent episodes.

**Ẹ̀gún Aláré (masquerade drama in outline):** ẹ̀gún as ancestral masquerade figure in literature/culture outline; drama elements — character, dialogue, costume, music/dance, audience; themes of ancestry, morality, community correction. Studied as literature only; no participation, no ritual instruction. Verify content in the text.

**Oríkì Ifá (praise/verse corpus in outline):** oríkì as praise poetry — naming, epithets, compressed imagery, historical/moral memory; Ifá verses as repository of wisdom, proverb and story in outline; form — parallelism, repetition, metaphor. Studied as literature/culture in outline only; no divination practised or taught as practice. Verify selections in the text.

Written literature method (prose/drama/poetry): character, theme, plot/structure, language (òwe, àfiwé, imagery terms per glossary), setting, judgement — proved from the set book. Comparative questions alternate texts point by point (SS2 link).

```text
LITERATURE ANSWER ENGINE
Point -> evidence from text (episode/line reference) -> technique -> effect -> judgement
Oral texts add: performance (voice, music, audience) -> effect
```

Òwe (proverbs) in final answers: a proverb earns marks only when apt, correctly worded with tones verified, and explained in relation to the point. Decorative proverbs dropped into every paragraph lose marks for irrelevance and error. Method: state point, give òwe as textbook verifies it, explain its bearing in one sentence, return to evidence. The same discipline governs oríkì epithets and àfiwé in written texts: quote or reference accurately from the text in hand, explain effect, judge. Learners keep a verified bank — ten òwe, five oríkì features, five àlọ́ morals, each checked against approved texts — and revise from that bank rather than inventing traditional material in the examination hall, which markers penalise as fabrication.

Summary: Àlọ́ = trickster/moral; Ẹ̀gún = masquerade drama/ancestry; Oríkì Ifá = praise/wisdom corpus. All answers: point, evidence, technique, effect, judgement.

Practice:
1. How is Ìjàpá presented in the tales studied? (Plan: three proved points.)
2. Analyse oríkì as praise poetry: form and effect. (Plan.)
3. Compare oral and written literature as examination material: three paired points.

Answers (marking points):
1. Cleverness, greed/pride, reversal/consequence, moral — episodes verified from text.
2. Epithets, parallelism/repetition, imagery, memory/identity effect.
3. Performance vs print, audience role, fixed text vs variation, shared themes/techniques (paired).'),
(9, 'Integrated revision', '["9", "Integrated revision", "Answer Èdè/Lítíréṣọ̀/Àṣà across SS1–SS3 under time", "Question-bank sprint", "All notes"]'::jsonb, '- **Week 9 — Revision:** Whole-syllabus map, timed Èdè drills, objective/grammar sprint.', 'TOPIC: Whole-syllabus readiness under time

Meaning: The final paper draws on all three years and all three strands. Revision integrates and drills weakest areas; no new topics.

Whole-syllabus map:
| Strand | Must be able to do unaided |
|---|---|
| Èdè | Àkàyé, àkótán, àròkọ (all types), lẹ́tà, ògbufọ̀, gírámà, fonọ́lọ́jì/àkọtọ́ |
| Lítíréṣọ̀ | Àlọ́, ẹ̀gún, oríkì Ifá, òwe; written prose/drama/poetry appreciation |
| Àṣà | Ìsọmọlórúkọ, ìwà ọmọlúàbí, oyè/ìjọba, ọdún/ẹ̀sìn outline, ìgbéyàwó, iṣẹ́/ọjà, ìṣẹ̀dálẹ̀/ìsìnkú outline |

Timed drills rotation: àkàyé + àkótán set; àròkọ plan in five minutes for each type; ògbufọ̀ paragraph; grammar analysis set; àṣà short-answer set; lítíréṣọ̀ essay plan. Mark immediately, log errors by type (tone, underdot, form, evidence, fact), re-drill top error type next lesson.

Objective and short-answer readiness: grammar items (ìsọ̀rí ọ̀rọ̀, gbólóhùn analysis, tone/underdot choice), àṣà fact items, and lítíréṣọ̀ identification items are drilled in mixed sets under time. Method: read stem fully, watch negation in Yoruba stems as carefully as in English, eliminate two options, choose by rule or text evidence, never leave blanks. Short answers: point first, brief explanation, standard orthography — a correct point in broken orthography still loses language marks, so proofreading passes (Week 4) apply to every answer, however short.

Letter and speech forms final check (SS2 lẹ́tà link): formal letter layout, addresses, date, salutation and closing are revised in one timed drill, because form marks are the easiest marks in the paper to secure and the most commonly thrown away by haste. Speech/debate-type tasks where the syllabus sets them follow àríyànjiyàn structure: greeting and protocol, clear position, points with evidence, respectful answer to opponents, conclusion. Register throughout is formal standard Yoruba; slang and dialect forms, respected in speech at home, are not examination writing. Learners finish the week with a personal form checklist — àròkọ type, lẹ́tà layout, àkótán limit, ìròyìn headline — taped inside their notebook for final revision.

Final-week discipline for every learner in the class, without exception: sleep, materials ready, dictionary-checked notebook revised, no new unverified material crammed the night before the paper.

Calm, prepared and accurate beats hurried, crowded and careless in every strand of this final examination.

Summary: Integration plus error-log drilling. Form, accuracy and evidence are the three mark-protectors.

Practice:
1. Àròkọ plans: one each for oníròyìn, alálàyé, àríyànjiyàn, àpèjúwe, ìròyìn (five minutes each).
2. Grammar/àkọtọ́ sprint: 20 items, error log completed.
3. Àṣà short answers: five topics, three proved points each.

Answers:
1. Plans show form, order, register, closing.
2. Score plus top error type and correction rule.
3. Factual points in standard orthography.'),
(10, 'Mock examination', '["10", "Mock examination", "Write timed mock; self-mark against scheme", "Timed mock; marking", "Practice paper below"]'::jsonb, '- **Week 10 — Mock:** No new topic. Timed mock, marking, technique.', 'TOPIC: Timed original mock, marking scheme and technique

Meaning: No new topic. Original class mock in WAEC/NECO style — confirm official paper structure, strands and prescribed texts for the candidates'' year separately. Mark in class against the scheme; Yoruba answers in standard orthography with tones as school requires.

Mock paper (class rehearsal, 2 hours 30 minutes, 100 marks).
**Èdè (40):** Q1 Àkàyé/àkótán on a teacher-supplied original passage: five comprehension questions (15) and summary in not more than 60 words (10). Q2 Àròkọ: choose ONE — àpèjúwe of a place you know well OR ìròyìn of a school event OR àríyànjiyàn on a set topic (15).
**Gírámà/Fonọ́lọ́jì (20):** Q3 Analyse five sentences (clauses, question/negation/focus) (10). Q4 Correct ten planted tone/underdot errors and state the rule each time (10).
**Lítíréṣọ̀ (20):** Q5 Choose ONE: presentation of Ìjàpá in the tales studied OR oríkì as praise poetry OR appreciation of a written set text (name it) (20).
**Àṣà (20):** Q6 Choose TWO, 10 each: stages/values of ìgbéyàwó; ìyálọ́jà and functions of ọjà; Odùduwà/Ilé-Ifẹ̀ tradition and what it explains; values in ìsìnkú outline.

Marking scheme: Èdè comprehension — accurate inference/vocabulary, own words; summary — main points, limit, no examples/opinion (over-limit penalised). Àròkọ — form/register 5, content/organisation 5, language accuracy (tone/underdot/sentence) 5. Gírámà — function labels proved; àkọtọ́ — correction plus rule. Lítíréṣọ̀ — evidence 8, technique/effect 7, judgement/organisation 5; invented episodes penalised. Àṣà — factual points in outline, standard orthography, balanced judgement where change is asked.

Examination technique: (1) obey form first — headline, letter layout, summary limit; (2) plan àròkọ five minutes; (3) proofread in passes — meaning/negation, underdots, tones, order; (4) lítíréṣọ̀ evidence from text, never invented; (5) àṣà factual, respectful, "according to tradition" where apt; (6) budget time by marks, attempt every required question; (7) standard Yoruba (èdè àjùmọ̀lò) throughout, dialect respected but not written.

Final-week discipline: learners revise from their verified vocabulary notebook, form checklist and error log, not from unverified material crammed under pressure. Each learner names their weakest strand, completes one timed drill for it, and proofreads that drill in the four passes — meaning and negation, underdots, tones, sentence order. In the examination hall, form is obeyed first, àròkọ is planned before writing, summary limits are counted, literature evidence comes only from texts actually studied, and àṣà answers stay factual, respectful and in standard orthography. Calm accuracy in tone, underdot, form and evidence will always outscore hurried length in every strand of this final paper.

Learners also confirm their materials, rest properly, and arrive ready to write carefully from the first minute of the paper, strand by strand, without panic or rushing.

End of SS3 Second Term Yoruba Language source. Teacher verification flags are at the head of this file; verify every tone, underdot, term, prescribed text and paper detail against the approved textbook/dictionary and official WAEC/NECO syllabus before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss3', 'marketing', 'Marketing', 'business', 18, true, '["Week", "Topic", "Key content", "WAEC/NECO final standard"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check against live NERDC portal, approved state scheme and current WAEC/NECO syllabus; move whole weeks to match. Confirm which SS2 enrichment topics (STP, PLC, break-even, services) the current syllabus examines before mock weighting.\n2. Platforms, regulators, payment systems, trade-bloc status and document requirements change — confirm current before printing; none asserted as current. Teach functions/principles.\n3. Money figures are teaching figures, not current prices/margins. Diagrams labelled ASCII; copy labels exactly.\n4. Week 9 integrated revision, Week 10 original mock with answers/marking/technique. No new topic after Week 8."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'History, functions, markets & facilitators', '["1", "History, functions, markets & facilitators", "Evolution, marketing functions, market types/outlets, unions/facilitators", "Functions applied; market classified"]'::jsonb, '- **Week 1 — Foundations final:** Production/selling/marketing eras (SS2 orientations applied historically), functions (exchange, physical supply, facilitating), consumer/industrial/reseller/government markets, outlets (open market, shop, supermarket, online), facilitators (agents, brokers, auctioneers, market unions/associations — roles, benefits, abuses).', 'TOPIC: How marketing evolved; who helps markets work

Marketing evolved with production and competition: **production era** (make efficiently, demand exceeds supply), **selling era** (output rises, firms push products), **marketing era** (research customer needs first — SS2 concept), **societal/relationship era** (long-term customer and society welfare, retention, data). Eras overlap by industry/country; do not present as rigid dates. **Functions:** exchange (buying, selling), physical supply (transport, storage), facilitating (finance, risk-bearing, market information, standardisation/grading). Every function costs money and adds value; removing an intermediary transfers functions, not abolishes them.

**Markets:** consumer (personal use), industrial (production inputs), reseller (buy to resell), government/institutional (public procurement in outline). **Outlets:** open/street market, kiosk/shop, supermarket/department store, wholesale depot, online store/platform, direct/farm gate. **Facilitators:** agents (act for principal), brokers (bring buyer/seller together, no possession), auctioneers (competitive bidding), commission agents, market unions/associations (order, levies/dues in outline, dispute settlement, representation — and possible abuses: restrictive entry, price fixing, illegal levies; state both sides generically). Commodity grading/standardisation allows sale by description and fair price comparison.

```text
MARKETING FUNCTIONS
Exchange: buying + selling
Physical: transport + storage
Facilitating: finance + risk + information + grading
All three groups must be performed by someone.
```

**Outlets and channel conflict:** Manufacturers selling direct online may undercut retailers who provide display/service; channel conflict managed by price policy, exclusive lines, service fees or territory agreements in outline. Market facilitators earn commission/fees for information, aggregation, grading, finance or risk — fee must be less than value created (higher price, lower loss, faster sale) or producer should bypass/replace them. Rural markets, periodic markets and urban supermarkets differ in assortment, credit, grading, opening rhythm and transport links; marketing plan must fit buying rhythm (daily, weekly, monthly salary cycle generically). Government/institutional buying emphasises tender, specification, documentation and payment process; relationship alone is insufficient and bribery is prohibited. Reseller market decisions (assortment, margin, turnover) differ from consumer desire — sell-in to retailer must become sell-out to consumer or stock returns as dead inventory.

Summary: Classify market/outlet, name functions and facilitator, state benefit and possible abuse.

Practice: Classify buyers: mother buying rice; bakery buying flour; wholesaler buying rice to resell; ministry buying vehicles. Broker vs agent?
Answers: Consumer; industrial; reseller; government/institutional. Broker negotiates without possession/authority to bind in outline; agent acts for principal with authority as agreed.

**Extension — market information and grading:** Price information by phone/platform reduces cheating and search cost but can spread rumour; verify source/date/grade/place before acting. Grades must be objective (size, moisture, purity, weight) with inspection/appeal process, or grading becomes extortion. Market unions can maintain sanitation/security and settle disputes, but democratic accountability, published dues and freedom of entry distinguish association from cartel. Facilitator commission must be disclosed/agreed; hidden double commission (from buyer and seller without consent) is unethical. Auction advantages: price discovery for unique/perishable goods; risks: collusion, emotional overbidding, no warranty in outline — terms must be announced. Direct marketing removes some intermediaries but producer then bears transport, storage, credit and returns.'),
(2, 'Merchandising & retail/wholesale marketing', '["2", "Merchandising & retail/wholesale marketing", "Assortment, display, store layout, stock turnover, service", "Merchandising plan for a store"]'::jsonb, '- **Week 2 — Merchandising:** Assortment width/depth, display principles, layout/traffic flow, signage, stock rotation, shrinkage, service quality, retail/wholesale marketing decisions.', 'TOPIC: Assortment, display, layout, stock and service

**Merchandising** is planning and presenting assortment to maximise profitable sales: right product, quantity, place, time, price and display. **Assortment width** = number of product lines; **depth** = variants within a line. Too wide/deep locks cash in slow stock; too narrow loses customers. Display principles: visibility, accessibility, grouping by use/brand/price, eye-level for promoted lines, clean/undamaged packs, clear price labels, rotation FEFO for dated perishables, security for high-value small items. **Store layout:** entrance/aisle traffic flow, staple goods drawing customers through store, impulse items near till, heavy/bulky accessible, checkout queue management, safety/fire exits never blocked. Wholesale merchandising emphasises bulk display, loading access, credit/ordering systems, assortment for retailers.

Stock calculation: cost of sales ₦4,800,000, average stock ₦600,000 → turnover **8 times/year**, average holding ≈46 days (365/8 = 45.6) ✓. Gross margin return on stock in outline: gross profit ₦1,200,000/average stock ₦600,000 = **200%** — state formula if used. **Shrinkage** (theft, damage, expiry, recording error) control: receiving checks, stock counts, expiry discipline, staff procedures, security proportionate and lawful. Service quality: greeting, product knowledge, honest advice, queue speed, complaint handling, returns policy — service is part of offer, especially where prices equal.

```text
STORE LAYOUT (schematic)
Entrance -> promotional display -> aisles by category -> staples at rear
                                      |
Till/impulse items <--- queue <-------+
Fire exits and aisles kept clear always.
```

**Pricing and promotion in store:** Shelf-edge price, promotional mechanics and unit pricing must be clear; buy-one-get-one, bundle and loyalty offers costed against margin and stock availability — advertising unavailable stock damages trust. End-of-aisle and checkout displays earn space by incremental profit, not supplier habit. Private-label quality control, supplier audit and recall process protect retailer brand. Wholesale cash-and-carry vs delivered wholesale: retailer transport/credit cost shifts, compare total cost. Store security and staff safety: cash handling, lone working, robbery procedure in outline, insurance. Customer complaints data coded by cause (quality, price, service, stock-out) and reviewed monthly; complaint handled well can retain customer, ignored complaint becomes public review. Merchandising success measured by sales, margin, turnover, shrinkage, stock-outs and satisfaction together.

Summary: Merchandising balances assortment, display, stock turn and service; shrinkage is silent profit loss.

Practice: Cost of sales ₦3,000,000, average stock ₦500,000 — turnover/days? Two display rules for perishable food.
Answers: **6 times**, ≈61 days ✓. FEFO rotation, clean/temperature-appropriate display with expiry/price labels (food-safety rules verify).

**Extension — category and space management:** Shelf space allocated by sales/profit per metre, not supplier pressure alone; planograms in outline, local taste/season adjustment. Private label/own brand can raise margin and loyalty but retailer bears quality responsibility. Promotional display must not mislead (false "was" price, hidden conditions) — ethics/law outline. Accessibility: step-free entry, readable labels, staff assistance widen market and are right. Wholesale/retail credit: credit increases sales but ties cash and creates bad-debt risk; credit policy (limit, terms, screening, collection) belongs in merchandising plan. Seasonal assortment (festive, school resumption, rainy season generically) planned with stock clearance after peak to avoid dead stock.'),
(3, 'Warehousing & transport documents', '["3", "Warehousing & transport documents", "Warehouse types/functions, documents, logistics cost", "Document matched to movement; cost/unit"]'::jsonb, '- **Week 3 — Warehousing/transport:** Private/public/bonded warehouse in outline, functions, location, inventory control; waybill, consignment note, bill of lading, delivery note, invoice distinguished; transport mode choice, logistics cost per unit.', 'TOPIC: Storage decisions; paper that moves goods

**Warehousing functions:** storage, breaking bulk, assortment building, price stabilisation (store in plenty, release in scarcity), financing collateral (warehouse receipt in outline), processing/packing, risk bearing. Types: private (own goods), public (rent space/services), bonded (duty unpaid goods under customs control in outline), cold storage. Location near market/port/production, access, security, fire/flood risk, handling equipment, inventory system. Inventory control: reorder level, safety stock, FEFO (first-expiry, first-out), stock counts, ABC analysis in outline (high-value items controlled tightly).

**Documents distinguished:** invoice (seller''s bill: goods, quantity, price, terms), delivery note (accompanies goods, receiver signs for quantity/condition), waybill/consignment note (carrier contract/receipt for road transport in outline), bill of lading (sea transport: receipt, contract, document of title in outline), packing list, certificate of origin/quality in outline for export. Document errors delay payment/release; quantities, marks, weights must agree across documents. Transport mode choice: cost, speed, reliability, capacity, fragility/perishability, distance, infrastructure. Logistics cost example: warehouse+transport ₦180,000 for 6,000 units = **₦30/unit** ✓; if volume falls to 4,500 units at same fixed logistics cost, cost/unit = **₦40** — volume spreads fixed cost, state assumption.

| Document | Issued by | Main purpose |
|---|---|---|
| Invoice | Seller | Demand payment, terms |
| Delivery note | Seller/carrier | Proof of delivery quantity |
| Waybill | Carrier | Transport contract/receipt |
| Bill of lading | Shipping line | Sea receipt/contract/title outline |
| Packing list | Seller | Contents per package |

**Transport choice worked logic:** Perishable high-value goods justify fast expensive mode; bulky low-value goods need cheap slow mode; fragile goods need handling quality; urgent spare part justifies courier. Total logistics cost includes freight, warehousing, inventory carrying (capital, insurance, obsolescence), damage/loss, administration and stock-out cost — cheapest freight can be dearest total. Consolidation (groupage) cuts unit cost but adds waiting/handling; direct shipment faster but costlier for small loads. Carrier selection: reliability, tracking, claims process, coverage, references — not price alone. Delivery promise to customer must match carrier reality; marketing overpromise creates refunds/reviews. Packaging for transport (strength, moisture, stacking, labelling, handling marks) prevents damage that no discount can repair.

Summary: Warehouse stores value and time; documents prove goods, movement and title — match document to job.

Practice: Match: sea shipment title document; goods received signature; seller''s bill. Logistics ₦240,000/8,000 units = ?
Answers: Bill of lading; delivery note; invoice. **₦30/unit** ✓.

**Extension — inventory and service trade-off:** Safety stock protects service against demand/supply variation but locks cash and risks obsolescence/expiry; service level chosen by product criticality and margin. Just-in-time in outline reduces stock but needs reliable suppliers/transport and fails badly under disruption — resilience may justify buffer. Warehouse safety: stacking limits, forklift discipline, fire equipment, pest control, insurance, restricted access, incident records. Cold chain: pre-cooling, temperature monitoring, door discipline, backup power plan; a broken cold chain is quality/safety failure, not only cost. Reverse logistics: returns, repairs, recycling, expired-goods withdrawal — planned, costed, lawful disposal. Digital warehouse systems (barcode/inventory software outline) help only with disciplined receiving/counting; garbage data in, garbage decisions out.'),
(4, 'Price determinants & haggling', '["4", "Price determinants & haggling", "Demand/cost/competition, negotiation, discounts, price control outline", "Net price calculated; haggling analysed"]'::jsonb, '- **Week 4 — Pricing final:** Determinants (cost, demand, competition, objectives, regulation, product life in outline), haggling/negotiation process and ethics, trade/cash/quantity discounts, price control/subsidy in outline, net price chains.', 'TOPIC: What sets price; negotiation; discounts

**Determinants:** cost (floor in long run), demand/elasticity, competition/substitutes, product quality/differentiation, objectives (profit, share, survival — SS2), distribution channel margins, regulation/tax, season, exchange rate for imported inputs, customer income/perceived value. Price is not cost-plus alone: a price customers reject earns nothing; a price below total cost destroys firm. **Haggling/negotiation:** buyer/seller exchange offers toward settlement, common where prices not fixed, quality variable, relationship matters. Process: opening offer, justification (quality, quantity, cash payment, repeat custom), concessions shrinking, agreement, record terms. Ethics: no false claims, fake competing offer, hidden defects, coercion; walk-away alternative strengthens position. Haggling costs time and creates price uncertainty; fixed pricing saves time and builds trust — compare by context.

Discount chain calculation: list ₦100,000 less trade discount 20% = ₦80,000; less cash discount 10% for prompt payment = **₦72,000** ✓. Discounts are sequential, not added (20+10 ≠ 30% off; effective discount 28%). Haggling example: list ₦50,000, settled 15% below list = **₦42,500** ✓; seller must check margin at settled price before agreeing. **Price control/subsidy outline:** government maximum price can protect consumers but cause shortage/quality fall/black market if below cost; subsidy lowers consumer price at fiscal cost — balanced analysis, verify current policy examples before printing.

```text
PRICE SETTING BALANCE
Cost floor ---- PRICE ---- Customer value ceiling
Competition and regulation narrow the feasible band.
```

**Reference price and value communication:** Customers judge price against reference (last price, competitor, expected fair price) and total cost of ownership (fuel, maintenance, lifespan, resale). Marketing communicates value with evidence — durability test, warranty, cost per use — not adjectives alone. Cost per use example: shoe ₦30,000 lasting 300 wears = ₦100/wear; shoe ₦18,000 lasting 100 wears = ₦180/wear ✓ — dearer shoe cheaper per use if durability claim true. Price endings, pack sizes and good-better-best tiers guide choice; decoy/tier design must not mislead. Tender pricing: specification compliance, total evaluated cost, delivery/payment terms, not lowest headline alone. Dynamic pricing (demand-based) needs fairness/transparency limits, especially essentials/emergencies — ethics and regulation outline.

Summary: Price between cost floor and value ceiling; discounts multiply sequentially; haggling needs margin check and ethics.

Practice: List ₦80,000 less 25% trade, less 5% cash — net and effective discount %. Settled price 12% below ₦75,000?
Answers: 80,000×0.75×0.95 = **₦57,000**; effective **28.75%** ✓. Settled **₦66,000**.

**Extension — price discrimination and fairness:** Different prices by segment/time/quantity (student, off-peak, bulk) can expand market if segments separable and resale prevented; unfair/exploitative discrimination damages trust and may breach rules in outline. Psychological pricing, bundle pricing, loss leaders and promotional pricing (SS2 strategies applied) must state total cost clearly; drip pricing (hidden fees) is abuse. Price war: matching competitor cuts can destroy industry profit; differentiate service/quality/assortment instead where possible. Inflation/cost pass-through: communicate, phase, shrinkflation (smaller pack same price) must not mislead — label weight clearly. Negotiation preparation: target, limit, alternatives, concessions traded not given, written confirmation for large orders (quantity, quality, delivery, payment, returns).'),
(5, 'Sales management', '["5", "Sales management", "Salesforce recruitment/training/motivation, territory, quota, evaluation", "Quota/commission calculated"]'::jsonb, '- **Week 5 — Sales management:** Job analysis, recruitment/selection, training, territory design, quota setting, compensation (salary/commission/bonus), supervision, evaluation, sales ethics.', 'TOPIC: Building, directing and evaluating the salesforce

Sales management plans, recruits, trains, motivates, supervises and evaluates salespeople. **Territory design:** geographic/customer potential, workload, travel time, existing relationships — equal potential, not merely equal area. **Quota:** target sales for period/territory; example national target ₦1,200,000 across 4 equal-potential territories = **₦300,000 each** ✓; unequal potential needs weighted quotas summing to national target. **Compensation:** salary (security, service tasks), commission (% of sales/collection — collection-based commission discourages bad credit sales), bonus for target, expenses; total cost must leave margin. Commission example: 5% on ₦300,000 collected = **₦15,000** ✓; if only ₦240,000 collected, commission ₦12,000 on collection basis vs ₦15,000 on invoiced basis — state basis.

Recruitment: job analysis/description, sourcing, selection (interview, aptitude, references in outline), induction/product/selling-skills training, field coaching. Motivation: pay, recognition, promotion, autonomy, fair territories/quotas, tools (samples, transport, data). Evaluation: sales vs quota, collection, new accounts, customer retention/complaints, activity quality — not sales alone, or mis-selling follows. Ethics: no bribery, false claims, disparaging competitors falsely, overselling unsuitable credit; gifts/hospitality policy in outline.

| Tool | Purpose | Risk if badly designed |
|---|---|---|
| Territory | Coverage, accountability | Cherry-picking, neglected areas |
| Quota | Target, motivation | Unrealistic = demotivation/gaming |
| Commission | Reward results | Push unsuitable sales/credit |
| Training | Skill, product knowledge | Cost without coaching follow-up |
| Evaluation | Improve, reward fairly | Sales-only = mis-selling |

**Sales pipeline and activity management:** Pipeline stages (lead, qualified, proposal, negotiation, won/lost) with conversion rates forecast revenue and expose where deals stall. Activity measures (visits, demonstrations, proposals) are leading indicators; results (orders, collection, retention) lag — manage both. Coaching ride-alongs, call preparation and post-call review improve skill more than exhortation. Compensation fairness: territory potential changes (new estate, competitor entry, road closure) require quota review or demotivation/gaming follows. Salesperson expenses, samples and discount authority limits controlled with audit. Dismissal/discipline for fraud/mis-selling follows fair process and documentation in outline. Team selling for complex products (technical, finance, service specialists) needs shared credit rules agreed before sale.

Summary: Territory, quota, pay and evaluation must align with profitable, ethical, collected sales.

Practice: Target ₦2,000,000, territories weighted 40/35/25% — quotas? Commission 4% on ₦500,000 collected?
Answers: **₦800,000 / ₦700,000 / ₦500,000** (sum ₦2,000,000 ✓). Commission **₦20,000**.

**Extension — selling process and key accounts:** Prospecting, preparation, approach, presentation/demonstration, handling objections, closing, follow-up/service (SS2 personal selling applied in management). Key-account management for large customers: joint planning, service levels, credit control, profitability per account after discounts/delivery/service cost — largest customer is not always most profitable. Sales forecasting methods in outline: salesforce composite, executive judgement, market test, time-series — forecast is planning assumption with error range, production/stock decisions need contingency. Customer relationship management (CRM) records contacts, orders, complaints, preferences lawfully; data privacy and consent apply. Remote/digital selling complements field visits; travel cost/time saved must not destroy trust where physical inspection matters. Safety of sales staff on road/in field is management duty.'),
(6, 'International marketing', '["6", "International marketing", "Entry modes, export procedure/documents, adaptation, risks", "Export plan with safeguards"]'::jsonb, '- **Week 6 — International:** Reasons/risks, entry modes (export, agent/distributor, licensing, joint venture, subsidiary in outline), product/price/promotion adaptation, export documents/payment outline, cultural/legal environment.', 'TOPIC: Entering foreign markets; adaptation; export discipline

Reasons: larger market, excess capacity, diversify risk, follow customers, higher margin. Risks: political/legal, currency, payment default, cultural misunderstanding, logistics, product standards, intellectual property. **Entry modes** rising commitment/risk: indirect export (via merchant/agent), direct export, foreign distributor/agent, licensing/franchising in outline, joint venture, wholly owned subsidiary. Choice by control, capital, knowledge, risk, speed. **Adaptation vs standardisation:** product (taste, size, voltage/standards in outline), price (landed cost, taxes, competition, income), promotion (language, culture, media, law), place (distributor, retail structure). Standardise where possible for scale, adapt where customer/law requires.

Export costing: ex-works ₦400,000 + inland transport/packing ₦30,000 + freight/insurance ₦20,000 = **₦450,000** delivered-before-duty teaching figure ✓; state terms (who pays freight/insurance/duty) — comparing quotes on different terms is error. Documents/payment in outline: pro forma/commercial invoice, packing list, certificate of origin, bill of lading/waybill, insurance; payment advance, letter of credit, open account by trust/risk (SS1 foreign trade applied, verify current requirements). Market research: demand, competition, standards, price, channel, payment behaviour; small trial order before large commitment.

```text
ENTRY MODE LADDER (commitment/risk rises downward)
Indirect export -> Direct export -> Distributor/agent
 -> Licensing/joint venture -> Subsidiary
More control = more capital + more risk.
```

**Export market selection:** Screen countries by demand size/growth, competition, price level, standards, tariff/non-tariff barriers, payment risk, logistics, cultural/legal distance and distributor availability; score like location table (Commerce Week 3 method) and sensitivity-test. Trade fairs/missions, export promotion bodies and chambers in outline provide contacts/information — verify current bodies/programmes. Samples, trial order, reference customer and after-sales arrangement reduce buyer risk. Intellectual property, product liability insurance and recall plan considered before first shipment. Export pricing must include distributor/retailer margins in target market working backward from shelf price to ex-works feasibility; if margin chain leaves loss, redesign product/pack/channel or reject market. Diaspora demand can be entry segment for food/cultural products in outline, with mainstream expansion later.

Summary: Enter gradually, adapt what customer/law demands, cost on stated terms, secure payment.

Practice: Ex-works ₦650,000, packing/transport ₦45,000, freight/insurance ₦35,000 — total before duty? Two entry modes compared by control/risk.
Answers: **₦730,000** ✓. Indirect export low control/risk; subsidiary high control/capital/risk (distributor middle).

**Extension — culture, law and brand protection:** Language translation must be checked by native/local reviewer; colours, symbols, names, humour and religious/cultural sensitivities can destroy a launch. Product liability, labelling, advertising, data and competition rules differ by country — local legal/distributor advice before shipment. Trademark registration in target market before distributor builds brand and claims it; contracts state territory, targets, termination, intellectual property, payment, dispute process. Currency risk: invoice currency, payment period, price validity, hedging in outline for larger firms. Grey imports/parallel trade and counterfeiting undermine authorised channels; packaging/batch coding and distributor support help. Regional trade (ECOWAS/AfCFTA outline — verify status) may reduce tariffs but standards, rules of origin and border logistics still decide landed competitiveness.'),
(7, 'ICT/e-marketing & abuses', '["7", "ICT/e-marketing & abuses", "Digital channels, metrics outline, fraud/privacy, consumer protection", "Campaign + safeguards"]'::jsonb, '- **Week 7 — Digital:** Website/social/search/email/messaging marketing in outline, content, analytics (reach, conversion), e-commerce fulfilment, abuses (fraud, fake reviews, spam, data misuse), safeguards/consumer rights.', 'TOPIC: Digital channels, metrics, fraud and consumer protection

**E-marketing channels:** website/e-commerce store, search, social media, messaging, email (with consent), online marketplaces, video/content, influencers in outline. Digital complements physical: discover online, buy/collect in store; order online, deliver; service/complaints online. Metrics outline: reach/impressions, click-through, conversion rate = orders/visits×100; example 450 orders from 15,000 visits = **3.0%** ✓. Cost per order: campaign ₦180,000 producing 450 orders = **₦400/order**; margin per order must exceed acquisition + fulfilment cost. Vanity metrics (likes) without sales/retention mislead.

**Abuses:** fake shops/reviews, impersonation, phishing, spam, hidden fees, false scarcity/discounts, data harvesting/misuse, counterfeit goods, non-delivery, card fraud. Safeguards for firms: honest claims/prices, secure payment, privacy/consent, order confirmation/tracking, returns/refund policy, complaint channel, staff access control. Safeguards for consumers: verify seller, pay securely/escrow where available, keep records, strong passwords/two-factor, scepticism of too-good offers. Consumer rights in outline: information, safety, choice, redress — verify current regulator/law names before printing.

```text
DIGITAL FUNNEL
Reach -> Visit -> Enquiry/cart -> Order -> Payment -> Delivery -> Repeat
Measure conversion at each step; fix weakest step first.
```

**Search, social and messaging roles:** Search captures existing intent (customer already looking); social creates discovery/demand; messaging closes/service; email retains. Budget by role and measured conversion, not platform fashion. Content calendar tied to customer questions, seasons, stock availability; every post needs action path (call, order, visit) and response owner — unanswered enquiries waste campaign spend. Reviews/testimonials: request honestly, never buy fake reviews, respond to negative reviews with remedy. Live selling/video demonstration suits products needing explanation; claims, price, delivery and returns stated on record. Data dashboard weekly: spend, visits, conversion, cost/order, average order, repeat rate, complaints. Stop-loss rule agreed before campaign: if cost/order exceeds margin after stated test budget, pause and fix offer/page/price.

Summary: Digital marketing measured by profitable conversion and trust, not likes; abuses prevented by verification and honest design.

Practice: 600 orders, 20,000 visits, campaign ₦240,000 — conversion and cost/order? Three abuses with safeguards.
Answers: **3.0%**; **₦400/order** ✓. Fake reviews (verified purchase), phishing (verify sender/secure payment), hidden fees (total price upfront).

**Extension — content, retention and accessibility:** Content marketing educates (how-to, comparison, care) and earns search/social trust; advertising claims still need evidence. Email/messaging lists built by consent, easy opt-out, frequency discipline — spam destroys brand and deliverability. Customer retention: service recovery, loyalty, replenishment reminders, reviews responded to professionally; acquiring new customer usually costs more than retaining satisfied one (state as general principle, measure own figures). Accessibility: mobile-first design, low-data pages, clear language, readable contrast, alternative payment/delivery for digital-excluded customers. Analytics privacy: collect minimum data, secure it, explain use, honour deletion/opt-out in outline. Platform dependence: algorithm/fee/account risk — own website/customer list (lawful) and multiple channels reduce fragility. Influencer disclosure: paid promotion labelled, claims truthful, audience fit over follower count.'),
(8, 'Entrepreneurship & SME marketing applied', '["8", "Entrepreneurship & SME marketing applied", "Opportunity, marketing plan/budget, market share, ethics final", "Budget/share proved; plan verdict"]'::jsonb, '- **Week 8 — SME applied:** Opportunity screening, lean marketing plan, budget allocation, market share/sales growth, customer retention, ethics/social responsibility final case.', 'TOPIC: Lean plan, budget, market share, ethics final

SME marketing is focused, not miniature big-company marketing: narrow segment, clear promise, personal service, local/community presence, partnerships, disciplined small budget measured by result. **Opportunity screening:** customer pain, willingness to pay, reachable segment, competitor gap, capability, margin, cash timing. **Lean marketing plan:** objective (SMART), segment, offer/positioning, price, channel, promotion, budget, timetable, measure/review. Budget example: monthly marketing ₦200,000 allocated social/content ₦80,000 (40%), market/shop promotion ₦60,000 (30%), samples/demonstrations ₦40,000 (20%), customer retention/messages ₦20,000 (10%); total **₦200,000, 100%** ✓. Each line needs expected result (orders, repeat rate) and stop/scale rule.

**Market share:** firm sales ₦45m, market sales ₦300m → **15%** ✓. Sales growth: ₦40m to ₦46m = **15% growth** ✓; share can fall while sales grow if market grows faster — interpret both. Repeat-customer rate example: 800 customers in the period, 640 repeat = **80% repeat-customer rate** ✓ (true retention needs a defined starting cohort tracked over a stated period). Ethics final case: SME can win contract by bribe/false claim or grow slower honestly — analyse stakeholders, law, reputation, long-term value; verdict with remedy/alternative (better offer, references, trial). Social responsibility proportionate: honest weights/prices, safe products, fair staff treatment, waste care, community support within means.

| Plan element | SME question | Measure |
|---|---|---|
| Segment | Who exactly? | Customers reached/converted |
| Offer | Why choose us? | Repeat rate, complaints |
| Price | Margin after all costs? | Gross margin, collection |
| Channel | Where do they buy? | Sales by channel |
| Promotion | What action, what cost? | Cost/order, conversion |
| Review | Stop/scale/change? | Monthly dashboard |

**Customer lifetime and referral:** Lifetime value in outline = margin per order × orders per year × years retained, minus service/acquisition cost; retention and referral can justify service investment that single-order margin cannot. Referral programme rewards both referrer and new customer transparently, tracks source, prevents fake referrals. Win-back lapsed customers with reason inquiry (price, quality, service, moved) before discount. SME brand basics: consistent name/logo/colours, signage, packaging, invoice/receipt, phone manner, uniform/appearance where appropriate — trust signals cost little. Community marketing: school/club/faith/community presence genuinely helpful, not exploitative; sponsorship chosen by audience fit and measured. Succession/key-person risk: customer relationships and records belong to business system, not only owner''s memory/phone.

Summary: SME marketing wins by focus, trust and measured small budgets; share, growth and repeat-customer rate interpreted together.

Practice: Firm sales ₦72m, market ₦480m; growth from ₦60m; budget ₦150,000 split 50/30/20% — share, growth, amounts?
Answers: Share **15%**; growth **20%**; **₦75,000/₦45,000/₦30,000** ✓.

**Extension — pricing and cash for SMEs:** Underpricing to win work can leave no margin for service, tax, replacement equipment or bad debts; price from cost, value and market, review when input costs move. Deposits/progress payments, credit limits and prompt invoicing protect cash; marketing that creates uncollectable sales destroys firm. Partnerships: complementary businesses cross-refer, shared stall/delivery, co-operative buying — written agreement on money/quality/customer ownership. Location/online presence: map listing, opening hours, phone/messaging response time, reviews — basic accuracy beats expensive campaign with wrong number. Seasonal planning: stock, staff, cash reserve for peak/trough; promotion timed to demand and capacity, not only discount depth. Record source of each customer (walk-in, referral, social, market) to fund channels that actually produce profitable orders.

**Cross-week case — SME to export, measured at each step:** A packaged-food SME starts in local outlets (facilitators/grading Week 1), wins shelf space by merchandising and stock turn (Week 2), stores safely with documents for distributor delivery (Week 3), negotiates price/discounts without breaking margin (Week 4), sets territory quotas paid on collection (Week 5), trials export through distributor on stated terms (Week 6), builds demand online with conversion/cost-per-order discipline and fraud safeguards (Week 7), and reviews share, growth, repeat-customer rate and budget monthly (Week 8). At each step one number decides continue/stop: turnover, net price, collection, landed cost, conversion, share. Marketing management is that chain of measured decisions, not a pile of promotional activities. In examination cases, follow the chain in order, quote the deciding figure, name the risk, and end with a verdict that a manager could act on Monday morning. Answers that list promotion tools without market, price, channel, budget and measure are SS2 recall, not SS3 final standard.

**Final checklist before mock:** Can you, without notes, classify a market and facilitator, plan merchandising with turnover, match five documents to jobs, calculate net price after sequential discounts, set weighted quotas and collection commission, cost an export on stated terms, compute conversion and cost per order, and prove share/growth/repeat-customer rate/budget? Each is one formula or table in this file. Practise each once timed, mark against checks, and write the error you made in one line. That error log, reviewed the morning of the paper, is worth more than rereading whole notes.

**Worked dashboard example:** SME month: visits 10,000, orders 320, conversion 3.2%; average order ₦25,000, revenue ₦8,000,000; campaign spend ₦256,000, cost per order ₦800; gross margin 30% of revenue = ₦2,400,000; repeat customers 55% of orders. Checks: 320/10,000×100 = 3.2%; 320×25,000 = 8,000,000; 256,000/320 = 800 ✓. Interpretation: acquisition cost ₦800 against gross margin per order ₦7,500 (30% of ₦25,000) leaves room for fulfilment/service, but only if delivery/returns/complaint costs stay controlled and repeat rate holds. If conversion falls to 2.0% at same spend/visits, orders 200, cost per order ₦1,280, revenue ₦5,000,000 — fix offer/page/price before buying more traffic. Dashboard reviewed weekly with stock availability: promoting out-of-stock lines wastes spend and trust. This single table integrates Weeks 2, 4, 7 and 8 and is ideal mock practice.

**Answer-shape reminder:** SS3 marketing answers follow decision, evidence, risk, verdict. Decision names the action (enter via distributor, cut discount, reallocate budget). Evidence quotes case fact, formula result or rule. Risk states what could go wrong and safeguard. Verdict is actionable and conditional where facts require ("proceed if collection terms are secured; otherwise trial smaller"). Generic lists without case evidence are capped in marking guide above. Practise converting one SS2 definition answer into this shape for each week; the content is familiar, the judgement is the new standard. Time allocation follows marks: calculation questions need workings and interpretation, case questions need stakeholder/segment analysis before recommendation. Never recommend spending without budget source and measure; never recommend price cut without margin check; never recommend export/digital expansion without payment, fulfilment and fraud safeguards. That discipline is the difference between describing marketing and managing it.'),
(9, 'Integrated revision', '["9", "Integrated revision", "Cross-topic cases, calculation clinic", "Whole-syllabus integration"]'::jsonb, '- **Week 9 — Revision:** Cases/clinic. **Week 10 — Mock:** Timed paper, answers, marking, technique.', 'TOPIC: No new topic — cross-topic cases and calculation clinic

**Case 1 (store):** assortment/display/layout/stock turn 8×, shrinkage control, service — merchandising plan with measures. **Case 2 (price/sales):** list ₦100,000 discount chain to ₦72,000, territory quota ₦300,000, commission on collection — margin and ethics check. **Case 3 (export/digital):** entry mode, adaptation, landed cost ₦450,000, online conversion 3%, fraud safeguards. **Case 4 (SME):** budget ₦200,000 allocation, share 15%, repeat-customer rate 80% — stop/scale decisions. Calculation clinic: stock turnover, logistics/unit, discount chain, quota/commission, export cost, conversion/cost per order, market share/growth/repeat-customer rate. Error clinic: discounts added not multiplied; quota without potential weighting; commission basis unstated; likes as sales; export quotes on different terms; share/growth confused; facilitator/union benefit without abuse side.

Objective drill (answers in brackets): 1. Broker (no possession). 2. Bill of lading (sea title outline). 3. Effective discount 20% then 10% (28%). 4. Quota basis (potential). 5. Conversion (orders/visits). 6. Market share (firm/market sales). 7. Bonded warehouse (duty unpaid outline). 8. Haggling risk (time/uncertainty). 9. FEFO (earliest expiry first). 10. Subsidiary entry (highest commitment).'),
(10, 'Mock examination', '["10", "Mock examination", "Original paper, answers, marking, technique", "WAEC/NECO rehearsal"]'::jsonb, '### Week 10 — Mock examination\n- See the full weekly notes for teaching detail, practice, answers and review.', 'TOPIC: Original timed paper, answers, marking guide, technique

**Instructions:** Time 2 hours. Section A objectives (sample); Section B answer three of four. Apply to cases, show calculation workings/checks.

**Section A:** 1. Facilitating functions include (A finance/risk B only selling C only transport D manufacturing). 2. Assortment depth means (A lines B variants in line C shop size D price). 3. Delivery note proves (A title B quantity delivered C profit D tax). 4. Discounts 10% then 10% effective (A 20% B 19% C 10% D 21%). 5. Market share uses (A firm/market B market/firm C profit/sales D stock/sales). Answers: 1A, 2B, 3B, 4B (0.9×0.9=0.81), 5A.

**Section B:**
Q1. Store merchandising: cost of sales ₦6,000,000, average stock ₦750,000 — turnover/days; assortment, display, layout, shrinkage measures. **Answer:** **8 times**, ≈46 days ✓; applied measures with service/safety.
Q2. Pricing/sales: list ₦120,000 less 20% trade less 5% cash; quota national ₦3,000,000 weighted 50/30/20%; commission 3% on ₦900,000 collected. **Answer:** net 120,000×0.80×0.95 = **₦91,200**, effective 24%; quotas **₦1,500,000/₦900,000/₦600,000**; commission **₦27,000** ✓.
Q3. Export/digital: ex-works ₦900,000, packing/transport ₦70,000, freight/insurance ₦50,000; online 900 orders/25,000 visits, campaign ₦360,000. Delivery cost before duty and other destination charges, conversion, cost/order, entry mode and safeguards. **Answer:** **₦1,020,000**; conversion **3.6%**; cost/order **₦400** ✓; justified mode, adaptation, payment/fraud safeguards.
Q4. SME plan: sales ₦90m, market ₦600m, prior sales ₦75m, customers 1,000 repeat 820 in period, budget ₦250,000 split 40/35/25%. Share, growth, repeat-customer rate, budget amounts, lean plan outline. **Answer:** share **15%**; growth **20%**; repeat-customer rate **82%**; **₦100,000/₦87,500/₦62,500** ✓.

**Marking guide:** Application to case, paired comparisons, calculation method/unit/check, balanced benefits/risks, ethical/legal outline without invented citations. **Technique:** Plan points, table comparisons, formula-substitute-unit-interpret, conclude with verdict, re-check percentages (discounts multiply; share denominator is market).

**End of SS3 Second Term Marketing.** Checks proved: stock turnover 8×, logistics ₦30/unit, discount chain ₦72,000, quota/commission, export ₦450,000, conversion 3.0%, share/growth/repeat-customer rate 15%/15%/80%, mock net ₦91,200. All Python-verified.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss3' and s.subject_key = 'marketing' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;

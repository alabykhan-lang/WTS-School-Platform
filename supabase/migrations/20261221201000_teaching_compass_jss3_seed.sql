-- Teaching Compass JSS3 seed: 12 subjects, 120 weeks.
insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name) values ('jss3', 'JSS3', 'JSS3 Curriculum', 13, '2nd Term') on conflict (class_key) do update set display_name = excluded.display_name, curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'english-studies', 'English Studies', 'english', 1, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** Progression assumes JSS1 (parts of speech I, tenses I and concord, main-point summary, narrative/descriptive writing and letters, genres/devices I, sounds/stress/intonation I), JSS2 (inference/tone/fact-opinion and word formation, parts of speech II, modals/phrasal verbs/conditionals, passive/reported speech, phrases/clauses/sentence types, prose summary/note-making, argumentative/expository/speech writing, conflict/viewpoint/characterisation/devices II, diphthongs/clusters/weak forms/emphatic stress) and JSS3 First Term foundations. Earlier topics recur only in recap lines and Weeks 9–10 revision.\n- **BECE exam-year flag:** Weeks 1–8 teach new stepped-up material; Week 9 integrates JSS1–JSS3 revision; Week 10 is an original mock in past-question style. Paper format, marks and timings vary by examining body/year — confirm the school''s current BECE format before printing timings as fact. Timings here are practice guidance.\n- Topic titles, order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the approved NERDC BEC document and textbook before printing; do not label this file “official NERDC” until seen.\n- Week 10 is mock practice/examination technique only; no new topic. Content-only notes in plain language."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Comprehension III: critical reading', '["1", "Comprehension III: critical reading", "Reading / Vocabulary"]'::jsonb, '### Week 1 — Comprehension III: critical reading
- Subtopics: technique and effect; audience/register; evaluating evidence; two-text comparison; cohesion and reference.', '**TOPIC:** Judging how a text works, whom it is for, and how far it can be trusted.
*Brief recap:* JSS1 read for literal and simple inferential meaning; JSS2 added purpose, tone, fact versus opinion and word formation. This week steps up to evaluation: technique, audience, register, quality of evidence and comparison of two texts.

#### Meaning
Critical reading asks: **What is said? How is it said?** (technique — word choice, imagery, sentence length, repetition, statistics, anecdote) **For whom?** (audience/register) **How far can it be trusted?** (evidence). Naming a technique without its effect earns little; the full shape is **technique + quotation + effect**.

**Register** is language variety chosen for a situation: a notice (“Students are to assemble by 7.30 a.m.”), a text message and a formal letter can carry one message in three registers. Audience clues: vocabulary difficulty, sentence length, slang/technical terms, direct address, and what is explained or assumed known.

#### Worked example: two texts on one subject (original)
> **Text A (school notice):** “The school library will open on Saturdays from 9 a.m. to 1 p.m. beginning next week. Students must present their identity cards. Silence is to be observed at all times.”
>
> **Text B (student magazine):** “Finally! Our library is opening on Saturdays — four whole hours to finish that project, chase the novel everybody is talking about, or simply escape the noise at home. Bring your ID card, keep the volume down, and the place is ours.”

- **Audience/register:** A is formal/official (impersonal “Students must…”, passive “is to be observed”); B addresses peers informally/persuasively (“Finally!”, “our”, direct imperatives).
- **Technique/effect:** B lists three benefits (project, novel, escape) so different readers find a reason; “the place is ours” creates ownership. A gives rules only, suiting a notice.
- **Selection:** both share Saturday opening, ID card and silence; hours appear in A only. Each writer keeps what serves the purpose.

#### Evaluating evidence
| Weak evidence | Stronger evidence |
|---|---|
| “Everybody knows…” / “People say…” | Named source: “the head teacher announced…” |
| One person''s experience presented as general truth | Numbers with a base: “38 of the 50 students asked…” |
| Superlatives without comparison: “the best school” | Comparison stated: “the highest score in the local government area this year” |
| Only one side presented | Counter-view acknowledged and answered |

Exaggeration signals: *always, never, everybody, nobody, completely*. Ask: always? everybody? A “how far do you agree?” answer states a position, supports it from the passage, admits the strongest opposing point, and concludes.

#### Cohesion across a passage
**Reference** (pronouns pointing back), **substitution** (*one, so*), **ellipsis** and **linking words** (*however, therefore, in contrast*) hold a passage together. For *it/this/they/the former/the latter* questions, substitute the candidate noun into the sentence and check sense. *The former* = first of two just mentioned; *the latter* = second.

#### Summary points
- Critical reading = content + technique + audience/register + trustworthiness of evidence.
- Name the technique, quote it, state its effect — all three.
- Register clues: vocabulary, sentence length, slang or technical terms, direct address.
- Test evidence by source, numbers with a base, exaggeration words and whether the other side is heard.
- Reference questions are solved by substitution into the sentence.

#### Practice exercises
1. In Text B, quote one technique and state its effect on student readers.
2. Which text is more formal? Give two language clues.
3. Weak or strong evidence? “Nine out of every ten parents surveyed at the gate supported Saturday opening.” Explain.
4. “The former” in: “The school bought desks and chairs; the former were delivered on Monday.” What was delivered?
5. Rewrite Text A''s silence rule in the register of Text B, keeping the meaning.

**Answers:** 1. List of three benefits — different readers find a personal reason; or “the place is ours” (ownership). 2. Text A: passive/impersonal forms, no peer address. 3. Stronger: proportion with stated base/place; limited to gate parents. 4. The desks. 5. E.g. “Keep the volume down while you are in there.”'),
(2, 'Grammar III: advanced verb forms', '["2", "Grammar III: advanced verb forms", "Grammar"]'::jsonb, '### Week 2 — Grammar III: advanced verb forms
- Subtopics: perfect/continuous combinations; tense sequence; gerunds, infinitives, participles.', '**TOPIC:** Verb forms that show time relationships precisely, and verb forms that are not tied to a subject.
*Brief recap:* JSS1 covered present/past/future forms, present perfect introduction and concord; JSS2 covered modals and conditionals. This week completes the tense system and adds non-finite forms, both heavily tested by transformation and gap-fill items.

#### Meaning
A **finite verb** carries tense and agrees with a subject (*she writes, they wrote*). A **non-finite verb** does not: the **infinitive** (*to write*), the **gerund** (*writing* used as a noun) and the **participle** (*writing / written* used as adjective or in phrases). Perfect forms look back from a point in time; continuous forms show an action in progress around a point in time. Combining them gives precision about duration up to a point.

#### Perfect and continuous combinations
| Form | Structure | Use | Example |
|---|---|---|---|
| Present perfect continuous | has/have been + -ing | action begun in past, still going or just stopped, duration emphasised | *We have been revising since January.* |
| Past perfect | had + past participle | earlier of two past actions | *The match had ended before we arrived.* |
| Past perfect continuous | had been + -ing | duration up to a past point | *She had been waiting for an hour when the bus came.* |
| Future perfect (awareness) | will have + past participle | completed before a future point | *By June, we will have finished the syllabus.* |

*Since* takes a starting point, *for* a length. State verbs (*know, believe, own*) avoid continuous forms: *I have known him since 2020*, not “have been knowing”. Past perfect marks the earlier of two past actions, especially in transformation items: *After he had eaten, he left.*

**Tense sequence:** keep narrative tense consistent — *He opened the door and saw a stranger*, not “opened… sees”. Reported speech backshift (JSS2) is one case of tenses stepping back together.

#### Non-finite verbs
- **Gerund** (noun): subject (*Reading improves vocabulary*), object (*enjoys reading*), after prepositions (*before leaving*).
- **Infinitive:** purpose (*came to help*), after adjectives (*ready to start*) and verbs (*decide/hope/refuse to go*).
- Gerund verbs: *enjoy, finish, avoid, practise, mind, suggest*. Infinitive verbs: *want, decide, hope, promise, refuse, learn*. Meaning changes: *remember to lock* (future act) / *remember locking* (past recall); *stop to rest* / *stop resting*.
- **Participle phrases** must attach to the main subject: *Walking home, she was soaked* — not “Walking home, the rain soaked her” (dangling participle).
- Bare infinitive after modals and *let/make*: *must go; let him speak; made us repeat* (passive: *were made to repeat*).

#### Summary points
- Perfect = looking back from a point; continuous = in progress; combined forms show duration up to a point.
- *Since* takes a starting point, *for* a length; state verbs avoid continuous forms.
- Past perfect marks the earlier of two past actions.
- Gerund behaves as a noun; infinitive often shows purpose; learn which verbs take which.
- A participle phrase must attach to the subject that performs it.

#### Practice exercises
1. Complete: “They ___ (revise) since dawn, and they are still at it.”
2. Complete: “When I reached the hall, the programme ___ (already begin).”
3. Choose: “She enjoys (to swim / swimming).” “He decided (to leave / leaving) early.”
4. Correct the dangling participle: “Opening the book, the pages were torn.”
5. Explain the difference: *He stopped to talk* / *He stopped talking*.

**Answers:** 1. *have been revising*. 2. *had already begun*. 3. *swimming; to leave*. 4. E.g. *Opening the book, she saw that the pages were torn.* 5. *Stopped to talk* = paused (another activity) in order to talk; *stopped talking* = ended his talking.'),
(3, 'Transformation, synthesis, advanced concord', '["3", "Transformation, synthesis, advanced concord", "Grammar"]'::jsonb, '### Week 3 — Transformation, synthesis and advanced concord
- Subtopics: joining/splitting; nominalisation; apposition; meaning-preserving transformation; difficult concord; error correction.', '**TOPIC:** Saying the same thing in a different structure, joining ideas economically, and making subjects and verbs agree in difficult cases.
*Brief recap:* JSS2 Week 5 analysed phrases, clauses and sentence types; JSS1 Week 4 introduced concord. This week applies both under examination conditions: transformation without change of meaning, and concord where the subject is not straightforward.

#### Meaning
**Transformation** rewrites a sentence in a required structure while keeping the meaning exactly. **Synthesis** joins two or more sentences into one, using subordination, participles, apposition or nominalisation so the result is economical, not merely long. Marks are lost for changing meaning, for keeping both structures half-finished, and for punctuation that breaks the new sentence.

#### Core transformations
| Pattern | Example |
|---|---|
| too…to ↔ so…that…not | *He is too young to vote* = *He is so young that he cannot vote.* |
| unless ↔ if…not | *Unless you revise, you will fail* = *If you do not revise, you will fail.* |
| although ↔ despite / in spite of (+ noun/-ing) | *Although it rained, we played* = *Despite the rain, we played* / *Despite raining, we played* is wrong here (implied subject would be *we*); use *Despite/In spite of the rain*. |
| because ↔ because of (+ noun) | *Because he was ill, he stayed home* = *Because of his illness, he stayed home.* |
| so that (purpose) | *He whispered so that the baby would not wake.* |
| No sooner…than / Hardly…when | *No sooner had he arrived than the meeting began.* (inversion after the negative opener) |
| Question ↔ statement of wonder | *How tall he is!* ↔ *He is very tall.* |

**Nominalisation** turns verbs/adjectives into noun phrases (*decide → decision, fail → failure*), the engine of formal style and summary. **Apposition** identifies a noun beside it, between commas: *Mrs Bello, our principal, addressed us.* Synthesis: “Ade is our captain. He scored twice.” → *Ade, our captain, scored twice.* Relative reduction awareness: *students who are revising → students revising*.

#### Advanced concord
- **Collective nouns** (*team, committee*): singular as one unit (*The team has won*); plural only when members act separately.
- **Either…or / neither…nor:** verb agrees with nearer subject: *Neither the students nor the teacher was present.*
- **Each/every/everyone/one of…:** singular: *Each of the boys has a book.*
- **Amounts** singular (*Ten thousand naira is a lot*); fractions follow the noun after *of* (*Two-thirds of the students are present*).
- **Inversion:** find the real subject: *There are three reasons…*
- *Mathematics/news* singular; *scissors/trousers* plural, but *a pair of scissors is…*. Intervening words do not change agreement: *The box of chocolates is…*

#### Error correction method
Check in order: agreement, tense consistency, pronoun case (*between you and me*), preposition pairs (*interested in, good at*), adjective/adverb (*drive carefully*), double comparatives (*more better* ✗), redundancy (*return back* ✗). Change only what is wrong.

#### Summary points
- Transformation keeps meaning exactly and completes the new structure fully.
- *Despite/in spite of/because of* are followed by noun or -ing, never a full clause.
- Nominalisation and apposition make synthesis economical and formal.
- Concord: find the true subject; nearer-subject rule for *either/neither*; amounts singular, fractions follow the noun after *of*.
- Error correction follows a fixed checklist; change only what is wrong.

#### Practice exercises
1. Rewrite with *unless*: “If you do not hurry, you will miss the bus.”
2. Rewrite with *despite*: “Although he was tired, he finished the work.”
3. Join into one sentence: “My uncle is a farmer. He lives in Oyo.”
4. Correct: “Neither the prefects nor the captain were in the hall.”
5. Correct: “Each of the girls have submitted their work.”

**Answers:** 1. *Unless you hurry, you will miss the bus.* 2. *Despite his tiredness, he finished the work* (or *Despite being tired, he finished the work*). 3. E.g. *My uncle, a farmer, lives in Oyo.* 4. *was* (nearer subject *captain*). 5. *has submitted her work* (or *their work* accepted in some usage; examination standard expects *has… her*).'),
(4, 'Vocabulary III: collocation and precision', '["4", "Vocabulary III: collocation and precision", "Vocabulary"]'::jsonb, '### Week 4 — Vocabulary III
- Subtopics: collocation; synonym precision; homophones/confused pairs; British spelling; register; proverbs/idioms.', '**TOPIC:** Choosing the exact word, the word that naturally partners it, and the spelling and register the situation demands.
*Brief recap:* JSS1 taught vocabulary in context; JSS2 taught word formation and idioms. This week is about precision at BECE level: near-synonyms are not interchangeable, words travel in partnerships, and formal writing has its own vocabulary discipline.

#### Meaning
**Collocation** is the natural partnership of words: we *make* a decision but *do* homework; *heavy* rain but *strong* wind; *deeply* sorry but *highly* likely. A sentence can be grammatically correct and still sound wrong because the collocation is wrong: “I did a mistake” should be “I made a mistake.” Examination vocabulary items and composition marking both reward collocation.

#### Collocation families
| Pattern | Examples |
|---|---|
| Verb + noun | make progress, take a photograph, pay attention, keep a promise, break a record, reach a conclusion |
| Adjective + noun | heavy traffic, strong tea, bright idea, deep sleep, close friend |
| Adverb + verb/adjective | strongly recommend, fully understand, highly successful, bitterly disappointed |
| Verb + preposition | depend on, consist of, insist on, apologise for, congratulate on |

**Synonym precision:** *say* is neutral, *claim* suggests doubt, *admit* concedes unwillingly, *announce* is public/formal. Antonyms form scales (*warm–cool, hot–cold*). Comprehension options test the shade matching the passage, not the dictionary area alone.

#### Homophones and confused pairs
**Homophones:** *their/there/they''re; your/you''re; its/it''s; principal/principle; stationary/stationery; practice/practise* (British noun/verb, same sound). **Homonyms:** *bank, bat, fair*. Confused pairs: *advice* /ədˈvaɪs/ (noun)/*advise* /ədˈvaɪz/ (verb) — not homophones; *affect/effect, lose/loose, quite/quiet, beside/besides, fewer* (countable)/*less* (uncountable).

#### Spelling patterns (British)
- *i before e except after c*: *believe, receive, ceiling*; exceptions *seize, foreign, height*.
- Double final consonant: *stop–stopped, begin–beginning*, but *open–opening*. Drop silent *e*: *make–making* (keep in *dyeing* vs *dying*).
- *-able/-ible* by family: *readable* but *possible*. British: *organise, centre, colour, programme* (but *computer program*). Silent letters: *knee, island, honest, receipt*.

#### Register and proverbs
Formal writing avoids slang, vague words (*thing, nice, a lot of*) and padding (“I want to use this medium to…”). Informal writing may use contractions deliberately. **Proverbs** must fit exactly — “A stitch in time saves nine” (act early) — one well-placed proverb beats three forced ones; never invent one.

#### Summary points
- Collocation: words partner naturally — *make a decision, heavy rain, strongly recommend*.
- Synonyms differ in shade and attitude; choose for the context, not the dictionary alone.
- Homophones are separated by meaning and spelling: *principal/principle, stationary/stationery*.
- British spelling patterns have rules and named exceptions; learn families.
- Formal register: precise words, no slang; proverbs only where they fit exactly.

#### Practice exercises
1. Choose the collocation: “Please (do / make) an effort.” “There was (heavy / strong) rain.”
2. Complete: “The ___ of the school spoke on the ___ of honesty.” (*principal/principle*)
3. Complete: “Keep the ___ in the cupboard; the car remained ___.” (*stationery/stationary*)
4. Correct the spelling: “She is writting a letter about the reciept.”
5. Rewrite formally: “A lot of kids got stuff from the shop.”

**Answers:** 1. *make; heavy*. 2. *principal; principle*. 3. *stationery; stationary*. 4. *writing; receipt*. 5. E.g. *Many children bought items from the shop.* (Precise quantity/noun if known is better still.)'),
(5, 'Summary III: examination summary', '["5", "Summary III: examination summary", "Reading / Writing"]'::jsonb, '### Week 5 — Summary III: examination summary
- Subtopics: set demand; point selection; paraphrase; generalisation; titles; word limits; timing.', '**TOPIC:** Selecting only what the question demands, paraphrasing it faithfully, and presenting it within the word limit.
*Brief recap:* JSS1 selected main points; JSS2 joined them into prose within a limit and made notes. This week is the examination discipline itself: demand, selection, paraphrase, limit, title and timing.

#### Meaning
A summary is a shortened version that keeps the writer''s main points **on the aspect asked about**, in the candidate''s own words, without added opinion, examples or repetition. The commonest BECE losses are: summarising the whole passage when only one aspect was asked (for example, “the causes” but not “the effects”); lifting whole sentences; including examples, quotations and figures that merely illustrate a point; exceeding the word limit; and adding personal comment (“I think the writer is right”).

#### Method in content terms
1. **Read the demand twice:** aspect asked (causes/benefits/steps) and limit. The rest is scenery.
2. **Read for gist, then mark points** answering the demand. A point is an idea, not a sentence.
3. **List points in own phrases;** merge duplicates; generalise lists (*rice, beans, yam → foodstuffs*).
4. **Draft in prose** (unless point form is demanded), keeping the writer''s order.
5. **Count every word.** Over limit: cut adjectives/repetition before points.
6. **Title** if required: short, aspect-covering, not a sentence.

**Paraphrase without lifting:** change vocabulary (*purchase → buy*), change structure (active ↔ passive, clause → phrase, nominalisation — Week 3), and change order where safe. Changing one word in a copied sentence is still lifting. Direct speech becomes reported statement; examples become the general point they illustrate.

#### Worked example (original passage)
> “Saturday opening has changed the library. Students who work on weekdays can now borrow books. The reading room gives final-year students a quiet place to revise away from noisy homes. Teachers, too, use Saturday mornings to mark and prepare lessons. Against this, the school pays two staff for weekend duty, and some neighbours complain about noise from students leaving at closing time.”
>
> **Demand:** In not more than 30 words, summarise the **benefits**. Points: weekday-working students borrow; quiet revision space; teachers mark/prepare. Costs/complaints excluded.
>
> **Summary (25 words):** “Saturday opening lets students who work on weekdays borrow books, gives final-year students a quiet revision room, and allows teachers to mark and prepare lessons.”

#### Timing discipline
Practice guidance only: roughly one-third reading/point-listing, one-third drafting, one-third counting/fair copy. Drafting without a point list invites lifting.

#### Summary points
- Answer the aspect asked, not the whole passage.
- Points are ideas; examples, quotations and opinion are excluded.
- Paraphrase changes words and structure; one-word changes are still lifting.
- Count every word; cut padding before points.
- Title: short, aspect-covering, not a sentence.

#### Practice exercises
1. In the worked passage, which two details must be excluded from a benefits summary, and why?
2. Paraphrase without lifting: “Students who work on weekdays can now borrow books.”
3. Generalise: “pens, pencils, rulers, erasers and sharpeners” into one word.
4. Give a suitable title for a summary of the problems of Saturday opening.
5. A candidate writes 48 words for a 30-word limit with all points present. What is the marking risk, and what should be cut first?

**Answers:** 1. Weekend staff pay and neighbours'' noise complaints — they are disadvantages, outside the demand. 2. E.g. *Borrowing is now possible for students employed during the week.* 3. *Stationery.* 4. E.g. “Problems of Saturday Library Opening.” 5. Words beyond the limit may not be marked, so later points can be lost; cut adjectives, repetition and linking padding before removing any point.'),
(6, 'Composition IV: formal writing', '["6", "Composition IV: formal writing", "Composition"]'::jsonb, '### Week 6 — Composition IV: formal writing
- Subtopics: application letter; complaint letter; article; report; planning and formal register.', '**TOPIC:** Four formal types with distinct purposes, layouts and registers, planned before they are written.
*Brief recap:* JSS1 wrote narrative/descriptive compositions and informal/formal letters; JSS2 added argumentative, expository and speech writing. This week completes the formal family most likely to be set: application, complaint, article and report.

#### Meaning
Formal writing is judged on **fitness for purpose** first: does the reader know who is writing, to whom, about what, and what is wanted or reported — in a register that respects the reader? Layout is part of the message: addresses, date, salutation, subject heading where appropriate, paragraphed body, fitting close and signature.

#### Letter of application
Layout: writer''s address/date; receiver''s address; salutation; heading naming the post; opening stating post and where seen; body matching evidence to the post, one point per paragraph; close offering interview availability with thanks; *Yours faithfully* (unnamed) / *Yours sincerely* (named); signature and full name. Confident and specific: “I have kept the class register for two terms” beats “I am very responsible.”

#### Letter of complaint
Heading names item/service and date. Body: facts (what, when, cost, receipt), fault and effect, remedy requested (repair/replacement/refund) with reasonable time frame. Firm and polite; abuse and exaggeration weaken it. One fault per letter.

#### Article
Magazine/newspaper piece: **title**, hook opening (question, striking fact, scene), paragraphed development with examples, closing returning to the opening. Byline where expected. Lively but Standard English; direct address/rhetorical questions allowed here, unlike formal letters.

#### Report
For a reader not present: event, incident or survey report. Title; introduction (purpose, date, place, people); ordered body with figures; conclusion/recommendations if asked. Past tense, third person, no invented detail. Survey findings as proportions (“24 of the 40 students…”).

#### Planning and register
Plan five lines: reader, purpose, three points with evidence, closing move. Link paragraphs (*furthermore, however, consequently*). Say the thing directly: “I write to apply for…”

#### Summary points
- Fitness for purpose and layout are marked, not decoration.
- Application: match evidence to the post; complaint: facts, effect, remedy, firm politeness.
- Article: title, hook, development, closing return; lively but standard.
- Report: title, introduction, ordered facts with figures, conclusion; no invention.
- Plan reader–purpose–points–evidence–close before writing any of the four.

#### Practice exercises
1. Opening line for an application for school librarian assistant, naming where the vacancy was seen.
2. A complaint letter says: “Your company is useless and wicked.” Rewrite the sentence firmly but politely, keeping the demand for a refund.
3. Give a magazine article title and a one-sentence hook on “Saturday Library Opening.”
4. A survey asked 50 students; 35 favour Saturday opening. Write the finding as a report sentence with the proportion.
5. *Yours faithfully* or *Yours sincerely*? (a) Dear Sir, (b) Dear Mrs Adeyemi,

**Answers:** 1. E.g. *I write to apply for the post of library assistant advertised on the school noticeboard on Monday.* 2. E.g. *I am disappointed with the service and request a full refund within seven days.* 3. E.g. Title: “Our Saturdays Belong to Books”; hook: “What if the quietest room in school opened when you needed it most?” (Any fitting pair.) 4. *Thirty-five of the 50 students surveyed (70%) favour Saturday opening.* 5. (a) *Yours faithfully*; (b) *Yours sincerely*.'),
(7, 'Literature III: theme, style, form', '["7", "Literature III: theme, style, form", "Literature"]'::jsonb, '### Week 7 — Literature III
- Subtopics: theme; style; drama terms; poetry form; unseen prose and poem response.', '**TOPIC:** Reading literature as made language — what it means, how it is shaped, and how to prove a reading from the text.
*Brief recap:* JSS1 met genres and devices I; JSS2 met conflict, viewpoint, characterisation and devices II with an unseen poem. This week adds theme, style, drama terms and poetry form, and sets unseen prose beside unseen poetry.

#### Meaning
**Subject** is surface content (a girl leaves her village). **Theme** is the idea explored, stated generally: not “love” but “love that demands possession destroys what it claims to protect.” **Style** is characteristic choice: diction, imagery patterns, sentence rhythm, structure.

#### Drama terms
| Term | Meaning |
|---|---|
| Dialogue | Speech between characters; reveals character and moves action |
| Soliloquy | A character alone speaks thoughts aloud to the audience |
| Aside | A brief remark the audience hears but other characters supposedly do not |
| Stage directions | Instructions in brackets/italics for movement, tone, setting |
| Tragedy | Serious drama ending in the downfall/death of the main character |
| Comedy | Drama of humour and misunderstanding, usually ending happily; not merely “funny” |
| Act / scene | Major division / subdivision, often marked by change of place or time |

Drama must show through speech and action, so stage directions carry weight.

#### Poetry form
**Stanza** = verse paragraph. **Rhyme scheme** labels end-rhymes (ABAB, AABB). **Rhythm/metre awareness:** regular beats or free movement; a broken pattern often signals disturbance. Short lines fragment/quicken, long lines accumulate; regular rhyme against grim content can be ironic. Always state the form''s **effect**.

#### Unseen response method
Read for situation, then technique. Annotate striking words, images, shifts, ending. Answer **point + quotation + effect**, one paragraph per point, ending in a theme judgement. Never retell; never quote without explaining.

**Worked example (original poem):**
> The harmattan came with dust on its shoes,
> and the mango tree let fall its leaves —
> not in anger, not in grief,
> but the way an elder sets down a load
> he has carried long enough.

- Harmattan personified (“dust on its shoes”): season as familiar traveller.
- Elder simile: leaf-fall as earned rest, not death; negations (“not in anger, not in grief”) steer from sorrow.
- Five unrhymed uneven lines slowing to “long enough”: form enacts setting down a load.
- Theme: change as dignified rest/acceptance.

#### Summary points
- Theme is a general idea explored, not a one-word topic.
- Style = diction, imagery patterns, sentence rhythm, structure — always tied to effect.
- Drama shows through dialogue, soliloquy, aside and stage directions.
- Rhyme scheme, stanza and line length create effects; name the effect, not only the form.
- Unseen answer: point, quotation, effect; no retelling.

#### Practice exercises
1. Subject or theme? “A boy steals mangoes.” “Poverty tests honesty.” 
2. A character alone on stage reveals her plan to the audience. Term?
3. Rhyme scheme of lines ending *day / light / way / night*.
4. In the worked poem, quote the simile and state its effect.
5. Write one point–quotation–effect sentence on “dust on its shoes.”

**Answers:** 1. Subject; theme. 2. Soliloquy. 3. ABAB (*day/way* A, *light/night* B). 4. “the way an elder sets down a load / he has carried long enough” — presents leaf-fall as earned rest, dignified and peaceful. 5. E.g. The harmattan is personified as a traveller with “dust on its shoes”, making the season feel familiar and expected rather than threatening.'),
(8, 'Oral English III: contrasts and listening', '["8", "Oral English III: contrasts and listening", "Oral English"]'::jsonb, '### Week 8 — Oral English III
- Subtopics: consonant contrasts; vowel length; intonation functions; listening comprehension.', '**TOPIC:** The sound contrasts that most affect intelligibility, the tunes that carry attitude, and listening as an examined skill.
*Brief recap:* JSS1 introduced the sound system, stress and intonation; JSS2 refined diphthongs, clusters, weak forms and emphatic stress. This week targets remaining consonant contrasts, intonation by function, and formal listening comprehension.

#### Meaning
Oral English at BECE level tests whether candidates can **hear** and **produce** contrasts that change meaning, and whether they understand spoken English as communication — main idea, detail and attitude — not only as isolated sounds. A contrast is only learned when it survives inside sentences at natural speed.

#### Difficult consonant contrasts
| Contrast | Examples | Watch point |
|---|---|---|
| /θ/ – /ð/ | *think–this, three–these, bath–bathe* | Tongue tip between teeth; /θ/ voiceless, /ð/ voiced. Not /t/ or /d/: *three* is not “tree”. |
| /ʃ/ – /ʒ/ | *she–vision, wash–measure* | /ʒ/ is the voiced partner, common in *television, decision, pleasure*. |
| /tʃ/ – /dʒ/ | *church–judge, cheap–jeep* | Voiceless versus voiced; final position: *rich–ridge, batch–badge* — vowel shorter before /tʃ/, longer before /dʒ/. |
| /s/ – /z/ | *bus–buzz, price–prize, loose–lose* | Final /z/ also carries plural/possessive grammar: *books* /s/, *bags* /z/, *classes* /ɪz/. |
| Final voiced/voiceless | *cap–cab, back–bag, safe–save* | The vowel is longer before a voiced final consonant; clipping it makes *cab* sound like *cap*. |

**Vowel length:** *ship–sheep* /ɪ–iː/, *full–fool* /ʊ–uː/, *cut–cart* /ʌ–ɑː/ (accent-dependent). Length and quality change together; learn pairs inside sentences: “The ship reached the shore” versus “The sheep reached the shore” — context rescues listeners, but examination items remove that rescue.

#### Intonation functions
- **Falling:** statements, commands, wh-questions — finality.
- **Rising:** yes/no questions, polite requests, list items before the last, surprise/checking.
- **Question tags:** falling tag expects agreement; rising tag genuinely asks.
- Same words, different tune, different message: “Fine.” (satisfied) / “Fine?” (doubtful).

#### Listening comprehension method
Read questions first and predict targets (names, numbers, reasons). First listening: gist/order. Second: detail and tone. Distractors repeat recording words in wrong combinations; correct options often paraphrase. Homophones are settled by context.

#### Summary points
- /θ–ð/, /ʃ–ʒ/, /tʃ–dʒ/, /s–z/ and final voicing change meaning; practise in sentences.
- Vowel length pairs (*ship/sheep*) need quality and length together.
- Falling tune: finality; rising: questions, lists, checking, surprise.
- Question-tag tune shows whether agreement is expected or information sought.
- Listening: predict from questions, gist first, detail second, beware word-repeating distractors.

#### Practice exercises
1. Which word has /ð/: *think, this, three*?
2. Plural ending sound in *books, bags, classes*.
3. Tune for a list before the last item: rising or falling?
4. “It''s late, isn''t it?” with a falling tag — is the speaker sure or checking?
5. Listening trap: recording says “The match was postponed because of rain.” Which option is a distractor? (a) Rain caused the postponement. (b) The match was played in the rain.

**Answers:** 1. *this*. 2. /s/; /z/; /ɪz/. 3. Rising. 4. Sure — expecting agreement. 5. (b) repeats words but reverses the meaning; (a) paraphrases correctly.'),
(9, 'BECE revision integration', '["9", "BECE revision integration", "All strands"]'::jsonb, '### Week 9 — BECE revision integration
- Subtopics: JSS1–JSS3 strand map; integrated passage across strands; error log and repair.', '**TOPIC:** Pulling JSS1–JSS3 together the way the examination does — strands combined, weaknesses named and repaired.
*Brief recap:* This is revision by design. New learning ended at Week 8; Weeks 9–10 convert coverage into examination performance.

#### Meaning
BECE combines strands: passages carry vocabulary/grammar items; summary tests reading and writing together; composition marking rewards grammar, vocabulary and organisation at once. Revision must practise **integration**. Keep a personal **error log** by type (concord, tense, lifting, misread demand, weak evidence) and spend time on your top three types.

#### JSS1–JSS3 strand map
| Strand | JSS1 | JSS2 | JSS3 |
|---|---|---|---|
| Comprehension | Literal/inferential | Inference, tone, fact/opinion | Technique, register, evidence, two texts |
| Grammar | Parts of speech I, tenses, concord | Parts II, modals, voice, clauses | Perfect/continuous, non-finite, transformation, synthesis, advanced concord, error correction |
| Vocabulary | Context meaning | Word formation, idioms | Collocation, precision, homophones |
| Summary | Main points | Prose summary, notes | Timed examination summary |
| Composition | Narrative, letters | Argument, exposition, speech | Application, complaint, article, report |
| Literature | Genres, devices I | Conflict, viewpoint, devices II | Theme, style, drama, poetry form |
| Oral | Sounds, stress, intonation | Diphthongs, weak forms | Consonant contrasts, listening |

#### Integrated practice (original passage)
> When the borehole committee met on Saturday, the chairman announced that the pump, which had broken twice since January, would be repaired within a week. “We have been waiting too long,” said Mrs Eze, who sells provisions beside the market. “Customers ask for water before they ask for bread.” The treasurer, however, warned that the repair fund held only enough for the spare part, not for the technician''s transport. Despite the disagreement, the meeting ended with a decision: each shop would contribute a small levy, and the work would begin on Monday.

Questions across strands:
1. Comprehension: Why does Mrs Eze mention bread? (Inference from her trade.)
2. Vocabulary: *levy* in context means — (a) a tax/contribution (b) a loan (c) a fine.
3. Grammar: “which had broken twice since January” — name the clause type and the tense, and say why that tense is used.
4. Transformation: Rewrite “Despite the disagreement, the meeting ended with a decision” beginning “Although…”.
5. Summary: In not more than 20 words, summarise the committee''s problem.
6. Literature/style: What does the dialogue add that narration alone would not?
7. Oral: In “We have been waiting too long,” which words carry the main stress, and what attitude does heavy stress on *too* add?

**Answers:** 1. Water is needed even before food; her shop feels shortage daily. 2. (a). 3. Relative clause; past perfect for action earlier than the meeting. 4. *Although there was disagreement, the meeting ended with a decision.* 5. “The pump has broken twice, and the fund covers the spare part but not the technician''s transport.” (17 words) 6. Named trader''s experience makes the problem concrete. 7. Stress on *waiting/long*; heavy *too* adds impatience.

#### Final-weeks revision order
Repair error-log top types daily; one timed summary and composition plan weekly; oral contrasts aloud in sentences; then full mock conditions. Revision that never meets a clock is unfinished.

#### Summary points
- The examination integrates strands; revision must integrate too.
- Error log by type directs revision to personal weaknesses.
- The strand map shows what “stepped up” means at each level; gaps are located by cell.
- Timed, marked practice converts knowledge into performance.

#### Practice exercises
1. From the strand map, name the JSS2 step-up that Week 3 transformation depends on most.
2. A student''s log shows lifting in summary, concord errors and misread demands. Which single habit attacks two of the three?
3. In the integrated passage, find one example of nominalisation.
4. Why is “revise everything equally” poor advice in the final month?

**Answers:** 1. Phrases/clauses and sentence types (with voice/reported speech for transformation range). 2. Reading and underlining the demand, then listing points in own phrases before drafting — attacks lifting and misread demand. 3. *disagreement* (from *disagree*), *decision* (from *decide*), *contribution* implied by *contribute/levy* — *decision/disagreement* are the clear cases. 4. Marks are recovered fastest where errors actually occur; equal spread wastes time on already-secure areas.'),
(10, 'Mock practice (original, past-question style)', '["10", "Mock practice (original, past-question style)", "All strands"]'::jsonb, '### Week 10 — Mock practice in past-question style (original)
- Subtopics: objective and theory-style sections; answers; marking guidance; examination techniques. No new topic.', '**TOPIC:** A full rehearsal under examination discipline. All items are original MOA questions written in BECE style; no actual past question is reproduced.
*Brief recap:* No new topic. Confirm current BECE format/marks/timings before treating any timing here as official.

#### Meaning
A timed rehearsal of the whole paper; no new language content. The mock below is this week''s practice section.

#### Examination techniques
- **Read instructions first:** questions to answer, word limits, “in your own words”.
- **Budget time by marks** (practice guidance); reserve final minutes for checking.
- **Order of attack:** start with a strong section, but never leave high marks last. Objective: easy first, mark hard, return; never spend three minutes on one item.
- **Comprehension:** questions before second reading; brief quotation as evidence.
- **Summary/composition:** demand–points–count; plan five lines before writing.
- **Transformation:** complete the new structure, meaning unchanged, concord repaired.
- **Checking:** agreement, tense, homophones, word count. Change objective answers only for a reason.

#### Mock Section A — Objective style (choose the best option)
1. The chairman''s speech was so long that many students ___ asleep. (a) fall (b) fell (c) falls (d) falling
2. Neither the teacher nor the students ___ in the laboratory. (a) was (b) were (c) is (d) has
3. She has been revising ___ January. (a) for (b) since (c) from (d) by
4. The word *stationery* means: (a) not moving (b) writing materials (c) a railway stop (d) standing still
5. “He is too weak to lift the bag” means: (a) He is so weak that he cannot lift the bag. (b) He lifted the bag weakly. (c) The bag is too weak. (d) He will lift it later.
6. Which word contains /ð/? (a) think (b) three (c) mother (d) bath
7. A character alone on stage speaking thoughts aloud is delivering a: (a) dialogue (b) soliloquy (c) aside (d) chorus
8. Choose the correct collocation: “Please ___ attention to the instructions.” (a) do (b) make (c) pay (d) take
9. Despite ___ tired, he finished the work. (a) he was (b) being (c) he is (d) was
10. The main stress in *photography* falls on: (a) PHO- (b) -TOG- (c) -ra- (d) -phy

**Answers A:** 1. (b) *fell* (past narrative, *so…that* result). 2. (b) *were* (nearer subject *students*). 3. (b) *since* + starting point. 4. (b). 5. (a). 6. (c) *mother* (/ð/; *think/three/bath* have /θ/). 7. (b). 8. (c) *pay attention*. 9. (b) *being* (*despite* + -ing). 10. (b) pho-TOG-ra-phy.

#### Mock Section B — Comprehension and summary (original passage)
> The school farm began with two ridges of vegetables behind the science block. In the first term, the harvest was small, but the agriculture teacher kept careful records of rainfall, planting dates and yields. By the second year, students could compare the records and see that ridges mulched with dry grass kept moisture longer and produced heavier tomatoes. The farm now supplies the school kitchen twice a week and sells the surplus to parents. Its greatest lesson, the principal says, is not the tomatoes: it is that records turn guessing into knowledge.

1. Why did record-keeping matter to the farm''s improvement? (2 marks)
2. What did mulching do, according to the passage? (2 marks)
3. Explain “records turn guessing into knowledge” in your own words. (2 marks)
4. Summary: In not more than 25 words, summarise the benefits of the school farm.

**Answers B:** 1. Records of rainfall, dates and yields allowed comparison across seasons, so students could identify what worked (mulching) instead of guessing. 2. Mulched ridges kept moisture longer and produced heavier tomatoes. 3. Written evidence lets farmers/students decide from facts rather than opinion or memory. 4. Model (23 words): “The farm supplies the school kitchen twice weekly, sells surplus produce to parents, and teaches students to decide from records rather than guesswork.” Count: The1 farm2 supplies3 the4 school5 kitchen6 twice7 weekly,8 sells9 surplus10 produce11 to12 parents,13 and14 teaches15 students16 to17 decide18 from19 records20 rather21 than22 guesswork23.

#### Mock Section C — Grammar, composition plan, literature and oral
1. Transformation: Rewrite beginning “No sooner…”: “As soon as he arrived, the meeting began.”
2. Correct: “Each of the students have brought their books.”
3. Composition plan (five lines only): “Write a letter to the principal applying for the post of library prefect.” Give reader/purpose, three evidence points, closing move.
4. Literature: A poem ends every stanza with the line “and still the river flows.” Name the device and state one effect.
5. Oral: “It''s raining, isn''t it?” — falling tag versus rising tag: what does each show?

**Answers C:** 1. *No sooner had he arrived than the meeting began.* 2. *Each of the students has brought his/her book.* 3. Model plan, five lines: (1) Reader principal; purpose: library prefect post. (2) Evidence: kept class library register two terms. (3) Evidence: Saturday library user, knows shelving system. (4) Evidence: punctual, no disciplinary record. (5) Close: available for interview; thanks. 4. Refrain — fixes continuity theme, structures poem. 5. Falling: sure, expects agreement. Rising: checking, unsure.

#### Marking guidance for the mock
Objective: one mark each. Comprehension: point + evidence. Summary: points within limit only. Plan: fitness/specificity/shape. Literature/oral: term + effect.

#### Summary points
- Instructions, time by marks, order of attack and checking are themselves examinable skills.
- Every section rewards the same habits: read the demand, answer with evidence, keep meaning exact, respect limits.
- Log mock errors by type; repair top types next.

*End of English Studies JSS3 Second Term source.*')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'mathematics', 'Mathematics', 'mathematics', 2, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** Progression assumes JSS1 (fractions, decimals/%/simple interest, ratio/scale, expressions, simple equations, angles, mensuration basics, averages/pie charts, directed numbers/coordinates), JSS2 (indices/standard form, factorisation/quadratics, simultaneous equations, inequalities, Pythagoras/trig, bearings, mensuration II, statistics II/probability, coordinate geometry) and JSS3 First Term foundations. Earlier topics recur only in recap lines and Weeks 9–10 revision.\n- **BECE exam-year flag:** JSS3 is the Basic Education Certificate Examination year. Weeks 1–8 teach new, stepped-up material at BECE demand; Week 9 is integrated BECE revision across JSS1–JSS3; Week 10 is an original mock in past-question style with answers and examination techniques. Paper structure, question numbers, marks, timings and calculator rules vary by examining body and year — confirm the current BECE format for the school''s state/body before printing any timing, mark allocation or calculator rule as fact.\n- **Stretch/enrichment label:** surd rationalising with conjugates, partial variation, composite functions, two-observation trigonometry, frustum/density and box plots are stretch items — recognise and describe them; multi-step mastery is not assumed for every candidate. Awareness items elsewhere are treated the same way.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC BEC document and approved textbook before printing.\n- π is taken as 22/7 where radius is a multiple of 7, otherwise 3.142. Money examples use naira (₦). Trigonometric values are taken from tables/calculator to 3–4 significant figures as stated; where a non-calculator method is expected, angles and ratios are chosen to be exact or table-friendly.\n- Week 10 is mock practice and examination technique only; no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Approximation, bounds and surds', '["1", "Approximation, bounds and surds", "Number"]'::jsonb, '### Week 1 — Approximation, bounds and surds
- Subtopics: s.f./d.p.; bounds; percentage error; simplifying/rationalising surds.', '**TOPIC:** How accurate a number is, what range it could really lie in, and exact forms for irrational roots.
*Brief recap:* JSS1 rounded decimals and met squares/square roots; JSS2 met indices including fractional index as square root. This week makes accuracy itself the topic and treats surds exactly.

#### Meaning
**Decimal places (d.p.)** count digits after the decimal point. **Significant figures (s.f.)** count meaningful digits from the first non-zero digit. 0.004072 to 2 s.f. is 0.0041 (the zeros before 4 are placeholders, not significant); 40,728 to 3 s.f. is 40,700. Rounding rule: look at the next digit; 5 or more rounds up. In context, rounding direction can matter: material to buy is rounded **up**, full boxes that can be packed are rounded **down** — examination questions test the context, not only the rule.

A measurement rounded to a given accuracy lies within **bounds**: 12.4 cm to 1 d.p. means the true length is at least 12.35 cm and less than 12.45 cm. Lower bound = value − half the rounding unit; upper bound = value + half the rounding unit. Bounds combine: for a rectangle 12.4 cm by 3.2 cm (both 1 d.p.), maximum area uses both upper bounds: 12.45 × 3.25 = 40.4625 cm²; minimum area uses both lower bounds: 12.35 × 3.15 = 38.9025 cm². For division, maximum quotient uses largest numerator over smallest denominator. **Percentage error** = error ÷ true value × 100% (awareness): an error of 0.04 in a true 8.64 is 0.04 ÷ 8.64 × 100 ≈ 0.46%.

#### Surds
A **surd** is an irrational root left in exact form, such as √2, √3, 5√2. Simplify by extracting square factors: √50 = √(25 × 2) = **5√2**; √72 = √(36 × 2) = **6√2**. Like surds add: 2√3 + 5√3 = **7√3**; unlike surds do not merge: √2 + √3 stays as it is. Multiply: √3 × √12 = √36 = **6**; 2√5 × 3√5 = 6 × 5 = **30**. Expand: (3 + √5)(3 − √5) = 9 − 5 = **4** (difference of two squares, JSS2 Week 2). **Rationalising the denominator** removes a surd from the bottom of a fraction: 6/√3 = 6√3/3 = **2√3**; 1/(2 + √3) = (2 − √3)/((2 + √3)(2 − √3)) = (2 − √3)/(4 − 3) = **2 − √3**. Keep surd form until the final line; convert to decimals only if the question asks.

#### Summary points
- Significant figures count from the first non-zero digit; context decides rounding up or down.
- Bounds are value ± half the rounding unit; combine upper/lower bounds to suit max/min.
- Simplify surds by extracting square factors; only like surds add.
- Rationalise by multiplying top and bottom by the surd (or its conjugate).

#### Practice exercises
1. Write 0.003864 to 2 s.f. and 73,519 to 3 s.f.
2. A mass is 8.6 kg to 1 d.p. Give its lower and upper bounds.
3. Simplify √98 and 3√7 + 4√7.
4. Rationalise 10/√5.
5. A rope of 25 m is cut into 0.9 m pieces. How many full pieces? Explain the rounding.

**Answers:** 1. 0.0039; 73,500. 2. 8.55 kg ≤ mass < 8.65 kg. 3. √98 = √(49 × 2) = 7√2; 7√7. 4. 10√5/5 = 2√5. 5. 25 ÷ 0.9 = 27.77…, so **27 full pieces** — rounded down, because a part-piece is not a full piece.'),
(2, 'Algebraic fractions, formulae, variation', '["2", "Algebraic fractions, formulae, variation", "Algebra"]'::jsonb, '### Week 2 — Algebraic fractions, formulae, variation
- Subtopics: algebraic fractions; change of subject; direct/inverse/joint/partial variation.', '**TOPIC:** Fractions with algebra in them, rearranging formulae, and quantities that grow or shrink together in fixed patterns.
*Brief recap:* JSS1 simplified expressions and solved simple equations; JSS2 factorised quadratics and solved equations with numerical fractions. This week puts algebra in the denominator and treats formulae and variation generally.

#### Meaning
Algebraic fractions obey ordinary fraction rules, with factorising replacing cancelling of numbers; a formula is rearranged by undoing operations; variation describes quantities linked by a constant pattern.

#### Algebraic fractions
Simplify by factorising first, then cancelling common **factors** (never terms): (x² − 9)/(x + 3) = (x − 3)(x + 3)/(x + 3) = **x − 3** (x ≠ −3). (2x + 6)/(x² + 3x) = 2(x + 3)/(x(x + 3)) = **2/x**. Add/subtract over a common denominator: 3/x + 2/(x + 1) = (3(x + 1) + 2x)/(x(x + 1)) = **(5x + 3)/(x(x + 1))**. Multiply: (x/4) × (8/x²) = **2/x**. Divide: flip the second fraction: (x/3) ÷ (x²/6) = (x/3) × (6/x²) = **2/x**. Equations: clear denominators by multiplying through by the LCM: (x + 2)/3 − (x − 1)/2 = 1 → 2(x + 2) − 3(x − 1) = 6 → 2x + 4 − 3x + 3 = 6 → −x = −1 → **x = 1**. Check by substitution: 3/3 − 0/2 = 1 ✓. Any value making a denominator zero is excluded.

#### Change of subject of formula
Undo operations in reverse order, doing the same to both sides. v = u + at → v − u = at → **t = (v − u)/a**. A = πr² → r² = A/π → **r = √(A/π)** (positive root for a radius). s = ut + ½at² with u = 0 gives s = ½at² → t² = 2s/a → **t = √(2s/a)**. If the new subject appears twice, collect it first: y = 3x + xy → y = x(3 + y) → **x = y/(3 + y)**. If it appears under a square root, isolate the root, then square both sides: T = 2π√(l/g) → T/(2π) = √(l/g) → T²/(4π²) = l/g → **l = gT²/(4π²)**.

#### Variation
- **Direct:** y ∝ x means y = kx. If y = 30 when x = 5, k = 6, so y = 6x; when x = 12, y = **72**.
- **Inverse:** y ∝ 1/x means y = k/x, i.e. xy = k constant. If y = 5 when x = 12, k = 60; when x = 15, y = **4**. More workers, fewer days is the classic inverse setting.
- **Joint:** z ∝ xy means z = kxy. **Partial:** y = a + bx (part constant, part varying). If y = 11 when x = 2 and y = 20 when x = 5: subtracting, 9 = 3b, so b = 3 and a = 11 − 6 = 5; y = 5 + 3x, and when x = 10, y = **35**.
Method every time: write the equation with k (or a and b), substitute the given pair(s), find the constant(s), then answer the question asked.

#### Summary points
- Factorise, then cancel factors only; excluded values make denominators zero.
- Clear algebraic-fraction equations with the LCM; check by substitution.
- Change of subject: reverse operations; collect the subject if it appears twice; square to undo a root.
- Variation: equation with constant first, substitute, then evaluate.

#### Practice exercises
1. Simplify (x² − 16)/(x − 4).
2. Solve x/2 + x/3 = 10.
3. Make r the subject of C = 2πr.
4. y varies inversely as x; y = 8 when x = 9. Find y when x = 12.
5. Make x the subject of y = (x + 3)/4.

**Answers:** 1. x + 4 (x ≠ 4). 2. Multiply by 6: 3x + 2x = 60, x = **12**. 3. r = C/(2π). 4. k = 72; y = 72/12 = **6**. 5. 4y = x + 3, so x = **4y − 3**.'),
(3, 'Sequences (AP and GP), functions and quadratic graphs', '["3", "Sequences (AP and GP), functions and quadratic graphs", "Algebra"]'::jsonb, '### Week 3 — Sequences, functions, quadratic graphs
- Subtopics: AP/GP nth term and sum; f(x); parabola roots/turning point.', '**TOPIC:** Patterns with a rule for every term, machines that turn inputs into outputs, and the parabola.
*Brief recap:* JSS2 solved quadratics by factorising and graphed straight lines. This week sequences generalise pattern-spotting, functions formalise input–output rules, and quadratic graphs show what factorising found.

#### Meaning
A sequence is a pattern with a rule for the nth term; a function turns each input into exactly one output; a quadratic graph is a parabola whose intercepts are the equation''s roots.

#### Arithmetic and geometric progressions
An **arithmetic progression (AP)** adds a constant difference d: 3, 7, 11, 15, … (d = 4). nth term: a + (n − 1)d; the 10th term is 3 + 9 × 4 = **39**. Sum of n terms: n/2 × (2a + (n − 1)d); sum of the first 10 is 5 × (6 + 36) = **210**. Check by pairing: first + last = 3 + 39 = 42, five pairs, 5 × 42 = 210 ✓. A **geometric progression (GP)** multiplies by a constant ratio r: 2, 6, 18, 54, … (r = 3). nth term: arⁿ⁻¹; the 6th term is 2 × 3⁵ = 2 × 243 = **486**. Sum awareness: Sₙ = a(rⁿ − 1)/(r − 1); first 5 terms sum to 2 × (243 − 1)/2 = **242** (check: 2 + 6 + 18 + 54 + 162 = 242 ✓). Identify the type before choosing a formula: constant difference or constant ratio — neither means neither formula.

#### Functions
A **function** f assigns exactly one output to each input. f(x) = 2x² − 3x + 1: f(3) = 18 − 9 + 1 = **10**; f(−1) = 2 + 3 + 1 = **6** (careful: (−1)² = 1, −3 × (−1) = +3). Solving f(x) = 10 gives 2x² − 3x − 9 = 0 → (2x + 3)(x − 3) = 0 → x = 3 or x = −3/2: one output can come from two inputs. **Domain** is the set of allowed inputs; **range** the outputs produced (awareness level). Composite awareness: fg(x) means apply g first, then f.

#### Quadratic graphs
y = x² − 5x + 6 factorises as (x − 2)(x − 3), so the graph crosses the x-axis at **x = 2 and x = 3** (the roots), crosses the y-axis at y = 6, and its turning point (vertex) lies midway between roots at x = 2.5, where y = 6.25 − 12.5 + 6 = **−0.25**. Labelled diagram description: an upward-opening parabola crossing the x-axis at 2 and 3, dipping to a minimum at (2.5, −0.25), crossing the y-axis at 6. Positive x² coefficient opens upward (minimum); negative opens downward (maximum). Graphical solution: roots of x² − 5x + 6 = 0 are where the curve meets y = 0; solutions of x² − 5x + 6 = 2 are where it meets the line y = 2. Simultaneous equations can likewise be read from intersecting graphs (JSS2 Week 3 intersection, now with a curve).

#### Summary points
- AP: nth term a + (n − 1)d; sum n/2(2a + (n − 1)d). GP: nth term arⁿ⁻¹.
- Identify difference versus ratio before using any formula.
- f(a) means substitute a everywhere; signs need care with negatives.
- Quadratic roots are x-intercepts; vertex x is midway between roots.

#### Practice exercises
1. AP 4, 7, 10, …: find the 20th term.
2. GP 5, 10, 20, …: find the 8th term.
3. f(x) = x² − 4x; find f(5) and f(0).
4. Roots and y-intercept of y = x² − 7x + 12.
5. Sum of the first 12 terms of AP with a = 2, d = 3.

**Answers:** 1. a = 4, d = 3: 4 + 19 × 3 = **61**. 2. 5 × 2⁷ = 5 × 128 = **640**. 3. f(5) = 25 − 20 = **5**; f(0) = **0**. 4. (x − 3)(x − 4): roots **3 and 4**; y-intercept **12**. 5. 6 × (4 + 33) = 6 × 37 = **222**.'),
(4, 'Circle geometry, constructions and loci', '["4", "Circle geometry, constructions and loci", "Geometry"]'::jsonb, '### Week 4 — Circle geometry, constructions, loci
- Subtopics: circle theorems; tangent–radius; constructions; loci regions.', '**TOPIC:** Angle theorems inside circles, accurate construction with compasses, and paths of points obeying a rule.
*Brief recap:* JSS1 met angle facts and polygons; JSS2 used Pythagoras and trigonometry in triangles. This week the circle''s own theorems do the work, always with reasons stated.

#### Meaning and theorems
Name parts precisely: centre O, radius, diameter, chord, arc, segment, sector, tangent (touches at one point), circumference. Theorems, each to be quoted as a reason:
1. **Angle at centre = twice angle at circumference** on the same chord/arc. If angle at circumference is 35°, angle at centre is **70°**. The reflex angle at centre pairs with the angle in the opposite segment.
2. **Angles in the same segment are equal** (same chord, same side).
3. **Angle in a semicircle is a right angle**: any angle subtended by a diameter at the circumference is 90°.
4. **Cyclic quadrilateral** (all four vertices on the circle): opposite angles sum to 180°. If one angle is 95°, the opposite is **85°**. Exterior angle equals interior opposite angle.
5. **Tangent–radius:** the radius to a point of contact is perpendicular to the tangent (90°). Two tangents from the same external point are equal in length.
6. **Alternate segment awareness:** angle between tangent and chord equals the angle in the alternate segment.
7. Equal chords are equidistant from the centre; the perpendicular from the centre to a chord bisects the chord (awareness/application).

**Worked example:** AB is a diameter, C on the circumference, angle CAB = 30°. Angle ACB = 90° (angle in semicircle), so angle CBA = 180 − 90 − 30 = **60°**. If BC = 5 cm, then AB = 10 cm because in a 30–60–90 triangle the side opposite 30° is half the hypotenuse — here BC opposite the 30° angle at A. Labelled diagram description: horizontal diameter AB with centre marked, C on the upper circumference, right-angle mark at C, 30° marked at A.

**Worked example 2:** Tangents from external point P touch the circle at T and S; OT is a radius. Angle OTP = 90° (tangent–radius). If OT = 6 cm and OP = 10 cm, then PT = √(10² − 6²) = √64 = **8 cm** (Pythagoras, JSS2 Week 5, inside circle geometry — the integration BECE loves).

#### Constructions and loci
Constructions use compasses and straight edge only; arcs must be left visible as evidence. Core skills: perpendicular bisector of a line segment; angle bisector; perpendicular from a point to a line; triangle given three sides (SSS) or two sides and included angle (SAS); copying an angle. A **locus** is the path of points satisfying a condition: points at fixed distance from a point form a circle; points equidistant from two points lie on the perpendicular bisector; points equidistant from two intersecting lines lie on the angle bisector; points at fixed distance from a line form two parallel lines. Examination items combine loci (“shade the region within 5 cm of A and nearer to B than to C”) — draw each boundary, then shade the overlap.

#### Summary points
- Quote the theorem as the reason for every angle step.
- Centre angle doubles circumference angle; semicircle angle is 90°; cyclic opposite angles sum to 180°.
- Tangent meets radius at 90°; tangents from one external point are equal.
- Constructions keep their arcs; loci are boundaries plus shading logic.

#### Practice exercises
1. Angle at circumference on chord PQ is 48°. Find the angle at the centre on the same chord.
2. Cyclic quadrilateral angles: 110° and opposite angle x. Find x.
3. AB diameter, C on circle, angle ABC = 40°. Find angle BAC.
4. Tangent from P, radius 9 cm, OP = 15 cm. Find tangent length.
5. Describe the locus of points 4 cm from a fixed point A.

**Answers:** 1. **96°**. 2. 180 − 110 = **70°**. 3. Angle ACB = 90°, so BAC = 180 − 90 − 40 = **50°**. 4. √(225 − 81) = √144 = **12 cm**. 5. A circle centre A, radius 4 cm.'),
(5, 'Financial mathematics II', '["5", "Financial mathematics II", "Number"]'::jsonb, '### Week 5 — Financial mathematics II
- Subtopics: compound interest; depreciation; hire purchase; discount/VAT/tax; exchange.', '**TOPIC:** Money growing, money shrinking, buying on instalments, and conversions — with honest comparison of offers.
*Brief recap:* JSS1 met percentages, profit/loss and simple interest. This week interest earns interest, values fall by percentage, and every offer is reduced to total cost.

#### Meaning
Financial mathematics reduces every offer to total cost or final value: growth and depreciation by repeated percentage change, instalments by addition, conversions by the stated rate.

#### Compound interest and depreciation
**Compound amount** A = P(1 + r/100)ⁿ for principal P, rate r% per year, n years. ₦200,000 at 10% for 2 years: A = 200,000 × 1.1² = 200,000 × 1.21 = **₦242,000**; compound interest = ₦42,000. Simple interest would give ₦40,000 — the extra ₦2,000 is interest on the first year''s interest. Three years on ₦100,000 at 10%: 100,000 × 1.331 = **₦133,100** against ₦130,000 simple. **Depreciation** is the same formula with a minus: value = P(1 − r/100)ⁿ. A machine worth ₦500,000 depreciating at 20% yearly is worth 500,000 × 0.8² = 500,000 × 0.64 = **₦320,000** after 2 years. A car bought for ₦2,000,000 depreciating at 15% yearly: 2,000,000 × 0.85² = 2,000,000 × 0.7225 = **₦1,445,000** after 2 years. Year-by-year tables and the formula must agree; use the table to check the formula in examinations.

#### Hire purchase, discount, VAT and tax
**Hire purchase total** = deposit + (instalment × number of instalments). Cash price ₦180,000; hire purchase: ₦30,000 deposit plus 12 monthly payments of ₦14,000. Total = 30,000 + 168,000 = **₦198,000**, which is **₦18,000 more** than cash — the cost of spreading payment. **Discount:** 15% off ₦25,000 leaves 0.85 × 25,000 = **₦21,250**. Successive discounts multiply, they do not add: 20% then 10% off is × 0.8 × 0.9 = × 0.72, a 28% total reduction, not 30%. **VAT awareness:** 7.5% VAT on a ₦40,000 item adds 0.075 × 40,000 = **₦3,000**, total ₦43,000; confirm the rate in force before treating any rate as current. **Income tax with allowance:** tax is charged on income above a tax-free allowance. Income ₦600,000, allowance ₦200,000, taxable ₦400,000; at 10%, tax = **₦40,000**. Rates and allowances in exercises are illustrative; real Nigerian tax bands change and must be checked before real-world use.

#### Currency exchange (illustrative rates; use the rate given in the question)
Multiply or divide by the rate, and let units decide: at ₦1,550 to $1, $250 costs 250 × 1,550 = **₦387,500**; ₦775,000 buys 775,000 ÷ 1,550 = **$500**. Buying and selling rates differ in real bureaux; examination questions state the rate to use. Sanity check: naira amounts should be much larger numbers than dollar amounts at such rates — if the answer reverses that, the operation is upside down.

#### Comparing offers honestly
Reduce every offer to the same basis: total cost, or cost per unit, or effective yearly rate. A “free” first month, a large deposit, or a longer repayment period can hide a higher total. State the comparison in naira, not adjectives.

#### Summary points
- Compound: A = P(1 + r/100)ⁿ; depreciation uses (1 − r/100)ⁿ.
- Hire purchase total = deposit + instalments; compare with cash price.
- Successive percentage changes multiply.
- Tax applies above the allowance; exchange direction is checked by units and size.

#### Practice exercises
1. ₦50,000 at 10% compound interest for 2 years: find the amount.
2. A phone worth ₦120,000 depreciates 25% in a year. Value after 1 year?
3. Hire purchase: ₦20,000 deposit, 10 payments of ₦9,500. Total? Cash price ₦105,000 — how much extra?
4. 30% discount on ₦60,000: price paid?
5. At ₦1,600 to $1, how many dollars is ₦480,000?

**Answers:** 1. 50,000 × 1.21 = **₦60,500**. 2. 120,000 × 0.75 = **₦90,000**. 3. Total 20,000 + 95,000 = **₦115,000**; extra **₦10,000**. 4. 0.7 × 60,000 = **₦42,000**. 5. 480,000 ÷ 1,600 = **$300**.'),
(6, 'Trigonometry applications', '["6", "Trigonometry applications", "Geometry"]'::jsonb, '### Week 6 — Trigonometry applications
- Subtopics: elevation/depression; bearings with Pythagoras/trigonometry.', '**TOPIC:** Heights and distances that cannot be measured directly, found from angles — combined with bearings journeys.
*Brief recap:* JSS2 defined sine, cosine and tangent, introduced elevation/depression, and taught three-figure bearings. This week applies all three together in multi-step problems.

#### Meaning
The **angle of elevation** is measured upward from the horizontal to the line of sight; the **angle of depression** downward from the horizontal. The angle of depression from a top equals the angle of elevation from the bottom (alternate angles between parallel horizontals) — the single most useful fact in two-observation problems. Always draw the diagram, mark the horizontal, label opposite/adjacent/hypotenuse **relative to the angle used**, then choose the ratio containing the known and unknown sides.

#### Worked examples
**Example 1:** From a point 40 m from the foot of a tower, the angle of elevation of the top is such that tan = 0.75 (about 36.9°). Height = 40 × 0.75 = **30 m**. With a stated angle of 30° instead: height = 40 × tan 30° ≈ 40 × 0.5774 ≈ **23.1 m**. State which value source (exact ratio or table) the answer uses.
**Example 2 (depression):** From a cliff 60 m high, a boat is seen at an angle of depression of 45°. Horizontal distance = 60 ÷ tan 45° = 60 ÷ 1 = **60 m**.
**Example 3 (bearings + Pythagoras):** A walker goes 30 km north, then 40 km east. Distance from start = √(30² + 40²) = √2,500 = **50 km**. Bearing of the finishing point from the start: tan θ = 40/30, θ ≈ 53.1°, so bearing ≈ **053°**. Back bearing = 53 + 180 = **233°**. Labelled diagram description: start point with north arrow, vertical leg 30 km, horizontal leg 40 km east, hypotenuse closing the triangle, angle at start between north line and hypotenuse marked θ.
**Example 4 (two observations, awareness):** Angles of elevation of a tower top from two points 20 m apart on the same side are 45° and 30°. Let height be h. Distances from foot: h/tan 45° = h and h/tan 30° = h√3 ≈ 1.732h. Difference: 1.732h − h = 20, so 0.732h = 20 and h ≈ **27.3 m**. Set up one equation in h; do not guess.

Common errors: measuring elevation from the vertical; labelling opposite/adjacent from the wrong angle; bearings measured anticlockwise or from south; forgetting three figures (053°, not 53°); mixing metres and kilometres in one triangle.

#### Summary points
- Elevation up from horizontal, depression down; depression from top equals elevation from bottom.
- Diagram first; label sides from the angle used; choose the ratio with known + unknown.
- Bearings: clockwise from north, three figures; back bearing ±180°.
- Two observations give one equation in the unknown height.

#### Practice exercises
1. Angle of elevation 45°, distance from foot 25 m. Height?
2. From a 50 m building, angle of depression to a car is 30° (tan 30° ≈ 0.5774). Horizontal distance to car?
3. Journey 9 km north, 12 km east: distance from start and bearing (tan θ = 12/9).
4. Back bearing of 315°.
5. Hypotenuse 20 m, angle 60°, find adjacent side (cos 60° = 0.5).

**Answers:** 1. 25 × tan 45° = **25 m**. 2. 50 ÷ 0.5774 ≈ **86.6 m**. 3. √(81 + 144) = **15 km**; θ = arctan(1.333) ≈ 53.1°, bearing **053°**. 4. 315 − 180 = **135°**. 5. 20 × 0.5 = **10 m**.'),
(7, 'Mensuration III: similarity, composite solids and rates', '["7", "Mensuration III: similarity, composite solids and rates", "Mensuration"]'::jsonb, '### Week 7 — Mensuration III
- Subtopics: similarity scaling; composite solids; rates/unit conversion.', '**TOPIC:** How areas and volumes scale, solids built from solids, and quantities measured per unit of another.
*Brief recap:* JSS1 found perimeter, area and volume of basic shapes; JSS2 added surface area, arcs and sectors. This week scales shapes, combines solids and converts rates.

#### Meaning
Similarity scales lengths, areas and volumes by different powers; composite solids split into known parts; a rate compares quantities in different units.

#### Similarity and scale factors
Similar shapes have equal angles and sides in a constant **length scale factor** k. Areas scale by **k²**, volumes by **k³**. Two similar triangles with sides in ratio 3 : 2 have areas in ratio 9 : 4; if the smaller area is 20 cm², the larger is 20 × 9/4 = **45 cm²**. A model at scale 1 : 50 (k = 50 from model to real) has real volume 50³ = 125,000 times the model volume. Map scale (JSS1 Week 3) is similarity applied: lengths by the scale, areas by its square — the classic trap is applying the length scale to an area. Worked check: a field 4 cm by 3 cm on a 1 : 10,000 map is 400 m by 300 m in reality, area 120,000 m²; by scaling, map area 12 cm² × (10,000)² cm² = 12 × 10⁸ cm² = 120,000 m² ✓ (since 1 m² = 10,000 cm²).

#### Composite solids
Split the solid into known parts; add volumes; for surface area count only exposed faces — joined faces disappear from the surface. **Example:** a cylinder radius 7 cm, height 10 cm, with a hemisphere of radius 7 cm on top (π = 22/7). Cylinder volume = (22/7) × 49 × 10 = 1,540 cm³. Hemisphere volume = ⅔ × (22/7) × 343 = 2,156/3 ≈ 718.7 cm³. Total ≈ **2,258.7 cm³**. Surface area: curved cylinder 2 × (22/7) × 7 × 10 = 440 cm²; hemisphere curved surface 2 × (22/7) × 49 = 308 cm²; base circle (22/7) × 49 = 154 cm²; total = 440 + 308 + 154 = **902 cm²**. The circle where hemisphere meets cylinder is internal and is not counted. **Frustum awareness:** a frustum (cone with top cut off) volume = big cone − small cone; surface likewise by subtraction.

#### Rates and unit conversion
A **rate** compares quantities in different units: speed (km/h), flow (litres/minute), density (g/cm³, awareness), price per kilogram. Convert before calculating: 90 km in 1.5 h is 90 ÷ 1.5 = **60 km/h**; 60 km/h = 60,000 m ÷ 3,600 s ≈ **16.7 m/s** (divide km/h by 3.6 to get m/s). A tap delivering 600 litres in 25 minutes flows at **24 litres/minute**; to fill a 1,200-litre tank takes 1,200 ÷ 24 = **50 minutes**. Density awareness: mass 240 g, volume 30 cm³, density = **8 g/cm³**. Every answer carries its unit; a rate without units is unfinished.

#### Summary points
- Lengths scale by k, areas by k², volumes by k³.
- Composite volume adds; surface area counts exposed faces only.
- Frustum = big solid minus removed solid.
- Rates: convert units first, state units in the answer; km/h ÷ 3.6 = m/s.

#### Practice exercises
1. Similar solids, length ratio 2 : 5. Volume ratio?
2. Model volume 8 cm³, scale 1 : 10. Real volume?
3. Cube side 4 cm with a square pyramid (base 4 cm × 4 cm, height 3 cm) on top: total volume?
4. Convert 72 km/h to m/s.
5. A pump moves 900 litres in 30 minutes. Flow rate? Time for 1,500 litres?

**Answers:** 1. 8 : 125. 2. 8 × 1,000 = **8,000 cm³**. 3. Cube 64 + pyramid ⅓ × 16 × 3 = 16; total **80 cm³**. 4. 72 ÷ 3.6 = **20 m/s**. 5. **30 litres/minute**; 1,500 ÷ 30 = **50 minutes**.'),
(8, 'Statistics III and probability II', '["8", "Statistics III and probability II", "Statistics"]'::jsonb, '### Week 8 — Statistics III and probability II
- Subtopics: cumulative frequency/quartiles; combined probability; expected frequency.', '**TOPIC:** Reading spread from grouped data, and probabilities of events that happen together or in sequence.
*Brief recap:* JSS1 found averages and drew pie charts; JSS2 found mean from tables, met grouped data, histograms and single-event probability. This week cumulative frequency gives median and quartiles, and probability combines events.

#### Meaning
Cumulative frequency reads median and quartiles (spread) from grouped data; combined probability multiplies along a sequence and adds across alternatives.

#### Cumulative frequency and quartiles
Marks of 40 students: 0–9: 4 students; 10–19: 7; 20–29: 12; 30–39: 9; 40–49: 8. Cumulative frequencies: 4, 11, 23, 32, 40 (check total 4 + 7 + 12 + 9 + 8 = 40 ✓). An **ogive** plots cumulative frequency against upper class boundaries (9.5, 19.5, 29.5, 39.5, 49.5 for these classes). Median position = 40/2 = 20th value, in class 20–29. By linear interpolation: median ≈ 19.5 + ((20 − 11)/12) × 10 = 19.5 + 7.5 = **27.0**. Lower quartile Q1 at 10th value: ≈ 9.5 + ((10 − 4)/7) × 10 ≈ **18.1**. Upper quartile Q3 at 30th value: ≈ 29.5 + ((30 − 23)/9) × 10 ≈ **37.3**. **Interquartile range** = Q3 − Q1 ≈ 37.3 − 18.1 = **19.2 marks** — the spread of the middle half, resistant to extreme values in a way the range is not. Reading from a drawn ogive gives estimates; interpolation and graph should agree approximately, and answers are accepted within a sensible range. **Box-plot awareness:** five numbers — minimum, Q1, median, Q3, maximum — drawn as a box with whiskers to compare two distributions at a glance.

#### Combined probability
Independent events multiply: P(A and B) = P(A) × P(B). Two coins: P(two heads) = ½ × ½ = **¼**. A bag holds 3 red and 2 blue balls. Two draws **without replacement**: P(both red) = 3/5 × 2/4 = 6/20 = **3/10**. P(one red and one blue, either order) = (3/5 × 2/4) + (2/5 × 3/4) = 6/20 + 6/20 = 12/20 = **3/5**. Tree diagrams organise the branches; probabilities along a branch multiply, alternative branches add. **With replacement** the fractions stay constant: P(both red) = 3/5 × 3/5 = **9/25**. The words “without replacement” change the second fraction — the commonest examination trap in this topic. **Expected frequency** = probability × number of trials: a fair die rolled 300 times expects 300 × 1/6 = **50** sixes, approximately, not exactly.

#### Summary points
- Ogive plots cumulative frequency at upper class boundaries; median/quartiles are read or interpolated.
- IQR = Q3 − Q1 measures middle-half spread.
- Independent/and events multiply; alternative/or branches add.
- Without replacement changes the second fraction; expected frequency = p × trials.

#### Practice exercises
1. From the marks table, which class contains the median? Which contains Q1?
2. IQR if Q1 = 15 and Q3 = 38.
3. Bag: 4 green, 6 yellow. P(green then yellow) without replacement.
4. Two dice: P(both show 6).
5. A spinner lands on red with probability 0.3. Expected reds in 200 spins?

**Answers:** 1. Median class 20–29 (20th value; cumulative reaches 11 then 23); Q1 class 10–19 (10th value). 2. **23**. 3. 4/10 × 6/9 = 24/90 = **4/15**. 4. 1/6 × 1/6 = **1/36**. 5. 0.3 × 200 = **60**.'),
(9, 'BECE revision integration', '["9", "BECE revision integration", "All strands"]'::jsonb, '### Week 9 — BECE revision integration
- Subtopics: strand map; multi-strand problems; error log; fluency drills.', '**TOPIC:** Problems that refuse to stay inside one strand, and a revision plan aimed at personal error types.
*Brief recap:* Revision by design. New learning ended at Week 8; Weeks 9–10 convert coverage into examination performance.

#### Meaning
BECE theory questions routinely combine strands: Pythagoras inside circle geometry (Week 4), percentages inside compound interest (Week 5), algebra inside mensuration (unknown radius from volume), statistics with probability (expected frequency from a table). Revision must practise recognising the **second topic hiding inside the first**. The tool is a personal **error log** by type: sign errors, wrong ratio chosen, units dropped, bounds reversed, replacement ignored, bearing figures missing. Revision time goes to the student''s own top error types.

#### JSS1–JSS3 strand map
| Strand | JSS1 foundation | JSS2 step-up | JSS3 examination level |
|---|---|---|---|
| Number | Fractions, decimals, %, simple interest, ratio | Indices, standard form | Bounds, surds, compound interest, tax, exchange |
| Algebra | Expressions, simple equations | Factorisation, simultaneous, inequalities | Algebraic fractions, formulae, variation, sequences, functions, quadratic graphs |
| Geometry | Angles, triangles, polygons | Pythagoras, trig ratios, bearings, coordinates | Circle theorems, constructions, loci, elevation/depression |
| Mensuration | Perimeter, area, volume | Surface area, arcs, sectors | Similarity scaling, composite solids, rates |
| Statistics | Averages, charts, pie charts | Frequency mean, grouped data, probability | Cumulative frequency, quartiles, combined probability |

#### Integrated practice
1. **Algebra in mensuration:** A cylinder of radius r cm and height 10 cm has volume 1,540 cm³ (π = 22/7). Find r. Volume = (22/7)r² × 10 = 1,540, so r² = 1,540 × 7 ÷ 220 = 49, r = **7 cm**.
2. **Geometry in trigonometry:** A ladder 13 m leans with its foot 5 m from a wall. Height reached = √(169 − 25) = √144 = **12 m**; angle with the ground has cos = 5/13 ≈ 0.385, angle ≈ **67.4°**.
3. **Finance with percentages:** A trader buys at ₦80,000, sells at 25% profit, then the buyer resells at 10% loss on that price. First selling price = 80,000 × 1.25 = ₦100,000; resale = 100,000 × 0.9 = **₦90,000**. Percentages apply to changing bases — they do not cancel.
4. **Statistics with probability:** In the Week 8 marks table, P(a randomly chosen student scored 30 or more) = (9 + 8)/40 = 17/40. Expected number scoring 30+ in a class of 80 at the same rate = 80 × 17/40 = **34**.
5. **Number with algebra:** Simplify √45 + √20. √45 = 3√5, √20 = 2√5, sum = **5√5**.

#### Non-calculator fluency
Whether or not calculators are permitted in a given paper (confirm current rules), fluency protects marks: multiplication tables to 15, squares to 25, common fraction–decimal–percentage equivalents, 10%/5%/1% building blocks for percentages, and estimation before calculation so an impossible answer is spotted. Estimate first, calculate, compare: 49 × 21 ≈ 50 × 21 = 1,050, so 1,029 is plausible and 10,290 is not.

#### Summary points
- Expect a second topic inside the first; name both before calculating.
- Error log by type directs final revision.
- Percentages act on changing bases; units and estimates guard every answer.
- Fluency drills are mark protection, whatever the calculator rule.

#### Practice exercises
1. Sphere radius 7 cm volume (π = 22/7, V = 4/3πr³). Then halve the radius: new volume as a fraction of the old?
2. Price rises 20%, then falls 20%. Net change on ₦50,000?
3. Solve simultaneously: x + y = 20, x − y = 4. Then find xy.
4. Bearing journey: 6 km east, then 8 km north. Distance and bearing from start?

**Answers:** 1. V = 4/3 × (22/7) × 343 = 4,312/3 ≈ **1,437.3 cm³**; halving radius scales volume by (½)³ = **1/8**. 2. 50,000 × 1.2 × 0.8 = **₦48,000**, a net loss of ₦2,000 (4%). 3. x = 12, y = 8; xy = **96**. 4. Distance √(36 + 64) = **10 km**; tan θ = 6/8 = 0.75, θ ≈ 36.9°, bearing **037°** (angle from north line; east leg is opposite).'),
(10, 'Mock practice (original, past-question style)', '["10", "Mock practice (original, past-question style)", "All strands"]'::jsonb, '### Week 10 — Mock practice (original, past-question style)
- Subtopics: objective/theory sections; answers; marking guidance; exam techniques.', '**TOPIC:** A scaled sample mock (30 marks: Section A 10, Section B 20; practice budget about 45 minutes) under examination discipline. All items are original MOA questions written in BECE style; no actual past question is reproduced.
*Brief recap:* No new topic. Confirm current BECE format/marks/timings/calculator rules before treating any timing here as official.

#### Meaning
The mock rehearses all five strands together; no new topic. The mock below is this week''s practice section.

#### Examination techniques
- **Read instructions first:** how many questions, compulsory sections, calculator rule, where answers are written.
- **Budget time by marks** as practice guidance; leave final minutes for checking units, signs and reasonableness.
- **Objective section:** easy items first, mark and return to hard ones; eliminate impossible options by estimation and sign; never leave blanks if there is no penalty — confirm whether negative marking applies before advising guessing.
- **Theory section:** show working line by line — method marks survive an arithmetic slip, a bare answer does not. State theorem reasons in geometry. Give units. Box or underline final answers.
- **Checking:** substitute solutions back, estimate sizes, confirm bearings have three figures and probabilities lie between 0 and 1.

#### Mock Section A — Objective style
1. 0.00496 to 2 s.f. is: (a) 0.0050 (b) 0.0049 (c) 0.0051 (d) 0.00496
2. √75 simplified is: (a) 3√5 (b) 5√3 (c) 25√3 (d) 5√15
3. If y ∝ x and y = 24 when x = 8, then when x = 5, y =: (a) 12 (b) 15 (c) 18 (d) 40
4. AP 6, 10, 14, … 12th term: (a) 46 (b) 50 (c) 54 (d) 58
5. Angle in a semicircle is: (a) 45° (b) 60° (c) 90° (d) 180°
6. ₦100,000 at 10% compound for 2 years amounts to: (a) ₦120,000 (b) ₦121,000 (c) ₦122,000 (d) ₦110,000
7. Back bearing of 080° is: (a) 100° (b) 180° (c) 260° (d) 280°
8. Similar shapes length ratio 1 : 3, area ratio: (a) 1 : 3 (b) 1 : 6 (c) 1 : 9 (d) 1 : 27
9. P(two heads) with two fair coins: (a) 1/2 (b) 1/3 (c) 1/4 (d) 3/4
10. f(x) = 3x − 7; f(4) =: (a) 5 (b) 12 (c) 19 (d) −19

**Answers A:** 1. (a) 0.0050. 2. (b) √(25 × 3) = 5√3. 3. (b) k = 3, y = 15. 4. (b) 6 + 11 × 4 = 50. 5. (c). 6. (b) 100,000 × 1.21. 7. (c) 80 + 180 = 260°. 8. (c). 9. (c). 10. (a) 12 − 7 = 5.

#### Mock Section B — Theory style
1. Solve (x − 1)/2 + (x + 2)/3 = 4. (4 marks)
2. A rectangle is 15.6 cm by 8.4 cm, each to 1 d.p. Find the maximum possible area. (3 marks)
3. AB is a diameter of a circle centre O. C is on the circumference with angle CAB = 35°. Find angle ABC, giving reasons. (4 marks)
4. A car is bought for ₦3,000,000 and depreciates at 20% per year. Find its value after 2 years. (3 marks)
5. From a point 30 m from a building, the angle of elevation of the top is 45°. Find the height; then find the angle of depression of the point from the top. (3 marks)
6. Marks cumulative frequencies at upper boundaries 9.5, 19.5, 29.5, 39.5 are 5, 14, 30, 40. Estimate the median mark by interpolation. (3 marks)

**Answers B:**
1. Multiply by 6: 3(x − 1) + 2(x + 2) = 24 → 3x − 3 + 2x + 4 = 24 → 5x = 23 → **x = 4.6**. Check: 3.6/2 + 6.6/3 = 1.8 + 2.2 = 4 ✓.
2. Upper bounds 15.65 and 8.45; maximum area = 15.65 × 8.45 = **132.2425 cm²** (≈ 132.2 cm²).
3. Angle ACB = 90° (angle in a semicircle). Angle ABC = 180 − 90 − 35 = **55°** (angles in a triangle sum to 180°).
4. 3,000,000 × 0.8² = 3,000,000 × 0.64 = **₦1,920,000**.
5. Height = 30 × tan 45° = **30 m**. Angle of depression equals angle of elevation (alternate angles), **45°**.
6. Total 40, median position 20th, in class 20–29 (cumulative 14 → 30). Median ≈ 19.5 + ((20 − 14)/16) × 10 = 19.5 + 3.75 = **23.25**, about **23 marks**.

#### Marking guidance for the mock
Objective: one mark each. Theory: method marks for correct set-up (LCM cleared, bounds chosen, theorem quoted, formula substituted), accuracy marks for arithmetic, and a final-answer mark only with correct unit/reason where required. An arithmetic slip early loses accuracy marks but not later method marks if working continues correctly from the wrong value — which is why working is shown.

#### Summary points
- Instructions, time by marks, working shown, reasons quoted, units stated, answers checked.
- Estimation and substitution catch most slips before submission.
- Log mock errors by type and repair the top types before the next rehearsal.

*End of Mathematics JSS3 Second Term source.*')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 3, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS Cultural and Creative Arts, the state scheme and the school timetable; schools differ in how art/music/dance/drama periods are split.\n- **BECE format varies.** Confirm paper structure, objective/theory/practical balance, timing, permitted materials and portfolio/performance requirements with the state examining authority. Week 9–10 teach transferable revision and examination technique; they do not replace the official syllabus.\n- **Textbooks named by family/publisher only.** No textbook text is copied. Verify title, edition, year and approval before purchase or page references are added.\n- **Cultural and religious sensitivity:** dance, costume, masquerade and festival content must be taught respectfully; follow school policy and parental guidance on participation, dress and mixed-gender dance/drama grouping. Alternative roles are given where faith/health prevents participation.\n- **Materials safety:** no solvent-based paints, no unknown dyes/pigments, no sharp carving, needlework or wire work without close supervision and a tool count; check allergies (latex, dust, some clays/paints, fibres, seeds/nuts) and keep a first-aid route known.\n- **Digital safety (Week 4):** no student publishes personal details, photographs of classmates or school location online; photograph people only with permission; any digital portfolio work is offline or on a school-approved account supervised by an adult.\n- **Music ceiling:** harmony, chords and arranging at awareness/simple-practice level only; do not turn CCA into full theory-of-music examination drilling.\n- Week 9 is BECE revision and Week 10 is an original mock — no new topic in either week."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Drawing and painting mastery: composition and tonal modelling', '["1", "Drawing and painting mastery: composition and tonal modelling", "Compose a still-life/figure study with focal point, two-point perspective", "Timed composed drawing/painting from observation", "Drawing paper, pencils (HB–6B), charcoal (optional)"]'::jsonb, '- **Week 1 — Drawing/painting mastery:** Composition, focal point, balance, cropping, tonal modelling, two-point perspective awareness, media control, timed examination.', 'TOPIC: Drawing and painting mastery

Meaning: Composition is the deliberate arrangement of shapes, tones and spaces in a picture so the eye is led to the most important part. Tonal modelling is using light, mid and dark tones to make flat shapes look solid and rounded.

Composition at examination standard:
1. Choose a focal point — the area the eye visits first — and make it stand out by size, contrast, detail or placement; everything else supports it.
2. Balance visual weight across the picture: a large dark shape on one side may be balanced by smaller detailed shapes on the other; avoid crowding everything into one corner or lining objects in a flat row.
3. Use overlapping, size change and placement (near objects lower and larger) to create depth; crop boldly so the subject fills the page instead of floating small in the centre.
4. Thumbnail sketches (small, quick layout trials) before the final work save time and marks: test two or three arrangements, then commit to the strongest.

Tone, form and perspective stepped up:
1. A full tonal range runs from the white of the paper through greys to the darkest pencil/paint tone; work with a light source in mind so each object has a lit side, a shadow side and a cast shadow.
2. Cross-hatching, blending and stippling (dots) are shading techniques; keep marks following the form — curved hatching on a rounded pot, straight hatching on a box.
3. One-point perspective uses one vanishing point for a front view; two-point uses two vanishing points on the horizon line for objects seen at a corner, e.g. a building or box turned at an angle; vertical edges stay vertical and parallel edges meet at a vanishing point.
4. In painting, mix tones before starting, work light to dark in watercolour, keep edges clean, and test colours on scrap paper — muddy colour usually comes from over-mixing complements.

Timed examination drawing:
1. Spend the first minutes planning: thumbnail, light construction lines, main shapes and proportions before detail.
2. Measure proportions by comparing widths/heights with a pencil held at arm''s length; check the whole picture often, not only one object.
3. Reserve the darkest tones and finest detail for the focal point; leave supporting areas simpler.
4. Stop adding detail in the last minutes and check overall contrast, edges and presentation instead.

**Labelled diagram (draw and label):** A composed still life: large pot left of centre labelled FOCAL POINT, smaller fruit and cloth overlapping labelled OVERLAP/DEPTH, light arrow from top right, labels LIT SIDE, SHADOW SIDE and CAST SHADOW.

| Composition device | Effect | Examination use |
|---|---|---|
| Focal point | Eye visits it first | Most contrast/detail there |
| Overlap | Creates depth | Near objects cover far ones |
| Cropping | Fills the page | Subject large, edges deliberate |
| Tonal contrast | Separates shapes | Dark against light at focus |
| Thumbnail sketch | Tests layout quickly | Plan before final work |

Summary: Examination drawing/painting is planned composition — focal point, balance, overlap, cropping — modelled with a full tonal range from one light source, with two-point perspective for corner views.

Practice:
1. Define composition and focal point.
2. How does tonal modelling make a drawn pot look rounded?
3. Distinguish one-point from two-point perspective.
4. State three steps in timed examination drawing.

Answers:
1. Composition is deliberate arrangement of shapes/tones/spaces; the focal point is the area the eye visits first.
2. Lit side, mid tones, shadow side and cast shadow from one light source create the illusion of solid form.
3. One-point uses one vanishing point (front view); two-point uses two (corner view), verticals staying vertical.
4. Any three: thumbnail plan, light construction/proportions first, darkest detail at focus, final overall check.'),
(2, 'Ceramics and pottery production', '["2", "Ceramics and pottery production", "Hand-build, decorate and finish a pot; explain drying, firing, glazing", "Pinch/coil/slab pot with incised or applied decoration", "Non-toxic clay, boards, blunt modelling tools"]'::jsonb, '- **Week 2 — Ceramics:** Clay types, pinch/coil/slab, joining, decoration, drying, biscuit/glaze firing awareness, kiln safety.', 'TOPIC: Ceramics and pottery

Meaning: Ceramics is making objects from clay and hardening them by firing in a kiln. Pottery is the branch concerned with vessels such as pots, bowls and plates.

Hand-building methods:
1. Pinching: squeeze a ball of clay between thumb and fingers, turning it to raise even walls — good for small bowls.
2. Coiling: roll long clay ropes, stack them in rings and join each ring by scoring and slip; smooth inside and outside — good for tall pots.
3. Slab building: roll flat clay sheets of even thickness, cut shapes and join edges at angles with scored, slipped joins — good for boxes and angular vessels.
4. Wheel throwing (awareness): clay is centred and shaped on a spinning potter''s wheel by a trained potter; students observe where a demonstration is available.

Drying, firing and glazing:
1. Greenware is unfired clay work; it must dry slowly and evenly (covered at first) or it cracks and warps; thick bases dry last.
2. Biscuit (bisque) firing hardens the dried pot in a kiln so it can be handled and glazed; firing is adult-only — students never load, light or open a kiln.
3. Glaze is a glassy coating applied to biscuit ware and melted in a second firing; it waterproofs, strengthens the surface and adds colour; only school-safe, lead-free glazes are used, applied under supervision.
4. Nigerian pottery traditions include hand-built cooking pots, water pots and decorative ware from many communities; modern studio potters also produce tableware, tiles and sculpture.

Decoration and safety:
1. Decoration includes incising (cutting lines), impressing (pressing patterns), applied relief (added clay shapes), slip painting and burnishing (rubbing leather-hard clay with a smooth stone for shine before firing).
2. Keep clay workable under a damp cloth, wedge out air pockets (trapped air can crack work in firing), and support tall work while building.
3. Wash hands after clay work, wipe benches with a damp cloth instead of sweeping dry clay dust into the air, and cover cuts.
4. Carry pots on boards with two hands, store them where they cannot fall, and never taste clay, slip or glaze.

**Labelled diagram (draw and label):** Three labelled panels: (1) PINCH pot cross-section showing even WALL and BASE; (2) COIL pot showing stacked COILS joined and smoothed; (3) production flow arrows: WEDGING → HAND-BUILDING → DRYING (greenware) → BISCUIT FIRING → GLAZING → GLAZE FIRING.

| Method/stage | How it works | Product/example |
|---|---|---|
| Pinching | Squeeze ball, turn, raise walls | Small bowl |
| Coiling | Stack and join clay ropes | Tall water pot |
| Slab building | Join flat sheets at angles | Box/angular vessel |
| Biscuit firing | First kiln firing | Hard, porous pot ready to glaze |
| Glazing | Glassy coating, second firing | Waterproof coloured surface |

Summary: Ceramics hand-builds clay by pinching, coiling or slabs with scored-and-slipped joins, dries it slowly, and hardens it by adult-only kiln firing, with glazing for a waterproof coloured finish.

Practice:
1. Distinguish pinching, coiling and slab building.
2. Why must greenware dry slowly and evenly?
3. What is glaze and what does it do?
4. State two ceramics safety rules.

Answers:
1. Pinching squeezes a ball into walls; coiling stacks clay ropes; slab building joins flat sheets.
2. Uneven drying causes cracking and warping.
3. A glassy coating melted in a second firing; it waterproofs, strengthens and colours the surface.
4. Any two: wash hands, damp-wipe dust, kiln adult-only, carry on board with two hands, never taste materials.'),
(3, 'Textile design II: batik, tie-dye and repeat pattern', '["3", "Textile design II: batik, tie-dye and repeat pattern", "Design a repeat pattern and produce resist-dyed fabric safely", "Tie-dye or cold-resist pattern panel", "Cotton fabric, school dyes (adult-checked), string"]'::jsonb, '- **Week 3 — Textile design II:** Batik/tie-dye stepped up, repeat pattern (block, half-drop awareness), colourfastness, dye safety.', 'TOPIC: Textile design — batik, tie-dye and repeat pattern

Meaning: This week steps up JSS 1 resist basics to multi-stage dyeing, repeat design and colourfastness. Batik is a resist-dyeing method in which hot wax is drawn on cloth to block dye from the waxed areas. Tie-dye resists dye by tying, folding or stitching cloth tightly before dyeing. A repeat pattern is a motif repeated regularly across fabric.

Resist methods stepped up:
1. In batik, wax is applied with a canting (spouted tool) or brush, cloth is dyed, wax is removed, and the process may repeat for more colours — lightest colour first, darkest last. Hot wax is adult-handled only; students design and may apply cold school resist where provided.
2. Tie-dye effects depend on the tie: tight string bands give stripes/rings, folding gives geometric repeats, gathering gives sunburst effects; loose tying lets dye creep and blurs the pattern.
3. Cracks in wax (crackle) let dye vein into resisted areas and are a valued batik effect when controlled.
4. Nigerian textile heritage includes adire (Yoruba resist-dyed cloth), aso-oke and Akwete/Akwa-Ocha weaving; neighbouring kente (Ghana) is related but distinct; resist and woven traditions are different techniques and should not be confused.

Repeat pattern design:
1. A motif is the single unit of pattern; a block repeat places it in straight rows and columns, while a half-drop repeat offsets alternate columns by half a motif for a less rigid flow.
2. Design on a grid first: draw the motif, test it tiled 3 × 3, and check edges join without awkward gaps or accidental new shapes.
3. Keep motif size suited to use — small repeats for shirts, larger bold motifs for wrappers, banners and furnishing cloth.
4. Colour planning matters: limit the palette, ensure contrast between motif and ground, and remember dye colours deepen when wet and lighten when dry.

Dyeing, finishing and safety:
1. Pre-wash cotton to remove dressing so dye takes evenly; cloth is dyed in adult-handled dye baths; students tie, observe and rinse with gloves as directed.
2. Colourfastness is resistance to fading/washing out; rinse dyed cloth until water runs nearly clear, dry in shade, and wash new dyed items separately at first.
3. Wear gloves and aprons, use only school dyes as directed, never taste dye or use dye buckets for food/water, and dispose of dye water as the teacher directs — never into wells or streams.
4. Wash hands after dyeing, keep dye away from eyes and cuts, and label dyed work with name and method before drying.

**Labelled diagram (draw and label):** Two panels: (1) a cloth square tied with STRING BANDS beside the dyed result showing white RESIST rings and dyed areas; (2) a 3 × 3 grid of one leaf MOTIF.

| Method | Resist created by | Typical effect |
|---|---|---|
| Batik | Hot wax drawn on cloth (adult-only) | Fine lines, crackle veins |
| Tie-dye | Tight tying/folding/stitching | Rings, stripes, sunbursts |
| Adire | Starch paste or tie/stitch resist (tradition) | Indigo-patterned cloth |
| Block repeat | Motif in rows/columns | Ordered all-over pattern |
| Half-drop repeat | Alternate columns offset | Flowing pattern |

Summary: Batik resists dye with wax, tie-dye with tight binding, and repeat patterns tile a motif in block or half-drop order; safe dyeing needs gloves, adult-handled heat/dye baths, thorough rinsing.

Practice:
1. Distinguish batik from tie-dye.
2. What is a motif, and how does half-drop differ from block repeat?
3. Why is cloth pre-washed before dyeing?
4. State two dye-safety rules.

Answers:
1. Batik blocks dye with wax; tie-dye blocks dye by tight tying/folding.
2. A motif is the single pattern unit; block repeat uses straight rows/columns, half-drop offsets alternate columns by half a motif.
3. To remove dressing so dye takes evenly.
4. Any two: gloves/aprons, adult-only hot wax/dye baths, never taste dye, rinse well, dispose of dye water as directed, wash hands.'),
(4, 'Photography, film and digital visual arts', '["4", "Photography, film and digital visual arts", "Compose photographs/shots, explain film language and digital ethics", "Photo-composition exercise with school device or viewfinder cards", "School camera/device if available (supervised), viewfinder cards"]'::jsonb, '- **Week 4 — Photography/film/digital arts:** Shot types, camera angles, composition rules, film sequence, editing awareness, consent and digital ethics.', 'TOPIC: Photography, film and digital visual arts

Meaning: Photography is making images with a camera by recording light. Film is a sequence of moving images, usually with sound, that tells a story or records an event. Digital visual arts use computers/phones to create, edit and share images.

Photographic composition:
1. Shot types: extreme long shot (setting), long/full shot (whole subject), medium shot (waist up), close-up (face/detail) and extreme close-up (eyes/hands) — each gives different information and feeling.
2. Camera angles: eye-level is neutral, high angle makes a subject look smaller/weaker, low angle makes it look powerful; angle is a choice with meaning, not an accident.
3. Composition rules from drawing apply: focal point, rule-of-thirds placement, leading lines, framing within the frame, plain backgrounds and checking edges for distractions before pressing the shutter.
4. Light shapes the photograph: front light flattens, side light models form and texture, back light creates silhouette; harsh midday sun gives hard shadows, morning/evening light is softer.

Film language and digital creation:
1. A scene is action in one place/time; shots are joined by editing — cuts, fades and dissolves — and sound (dialogue, music, effects) guides feeling as much as pictures.
2. Storyboards plan shots in drawings before filming, saving time and showing camera position, action and dialogue for each shot.
3. Digital tools crop, adjust brightness/colour, combine images and add text; editing should improve clarity and honesty, not deceive viewers about real events.
4. Nigerian film and photography industries (including Nollywood) employ camera operators, editors, designers, animators and photographers; a portfolio of honest, well-composed work is the entry evidence.

Ethics, consent and safety:
1. Photograph or film people only with their permission, and never publish images of classmates, personal details or school location online; school devices/accounts only, supervised by an adult.
2. Do not stage dangerous acts for a photograph, climb for a viewpoint, or use flash where it endangers others (e.g. drivers, performers on stage).
3. Respect copyright: credit creators, do not pass off downloaded images as your own work, and seek permission for commercial use.
4. Handle devices with clean dry hands, use straps where provided, and keep cables/walkways clear during filming.

**Labelled diagram (draw and label):** A storyboard strip of three frames: (1) LONG SHOT of school gate with small figures, (2) MEDIUM SHOT of two students talking, (3) CLOSE-UP of hands holding a book, each labelled by shot/angle.

| Shot/angle | Shows | Typical use |
|---|---|---|
| Long/full shot | Whole subject and setting | Establish place |
| Medium shot | Waist up | Conversation |
| Close-up | Face or detail | Emotion/evidence |
| High angle | Looking down | Subject smaller/weaker |
| Low angle | Looking up | Subject powerful |

Summary: Photography and film compose with shot type, angle, light and editing; digital tools must be used honestly, with consent, copyright respect and supervised school accounts only.

Practice:
1. Distinguish long shot, medium shot and close-up.
2. How do high and low camera angles change meaning?
3. What is a storyboard and why is it used?
4. State two digital-ethics rules.

Answers:
1. Long shot shows whole subject/setting; medium shot waist up; close-up face/detail.
2. High angle makes subject look smaller/weaker; low angle makes it look powerful.
3. Drawn plan of shots before filming; it organises camera position, action and dialogue and saves time.
4. Any two: permission before photographing people, no personal details/location online, credit creators, no deceptive editing, supervised school accounts.'),
(5, 'Art criticism, museums and cultural preservation', '["5", "Art criticism, museums and cultural preservation", "Analyse artworks with evidence and explain preservation, museums and restitution", "Structured artwork analysis; museum/heritage case discussion", "Art pictures/books, analysis frame, map"]'::jsonb, '- **Week 5 — Criticism/preservation:** Describe–analyse–interpret–judge, Nigerian art traditions compared, museums, conservation, looting/restitution awareness, careers stepped up.', 'TOPIC: Art criticism, museums and cultural preservation

Meaning: Art criticism is the reasoned discussion and judgement of artworks using evidence from the work itself. Cultural preservation is protecting artworks, buildings, skills and traditions so they survive for future generations.

Analysing an artwork:
1. Describe: state only what is seen — subject, materials, size, colours, shapes, lines, textures and arrangement.
2. Analyse: explain how elements/principles work together — balance, contrast, rhythm, emphasis, unity and variety — and how technique creates effect.
3. Interpret: suggest meaning, mood, story or cultural message, supporting every claim with visible evidence or known context.
4. Judge: give a reasoned opinion of success, comparing with similar works and stating criteria; ''I like it'' without evidence is not criticism.

Nigerian art traditions compared:
1. Nok terracotta figures (early, modelled clay, expressive heads), Ife naturalistic heads, Benin bronze/ivory court art and carved doors, and Igbo-Ukwu metalwork show different materials, purposes and styles across centuries — they are distinct traditions, not one style.
2. Traditional art often served religious, royal, social or practical purposes and was judged by skill, symbolism and fitness for purpose, not only decoration.
3. Contemporary Nigerian artists work in painting, sculpture, photography, installation and digital media, often addressing identity, city life, history and environment.
4. Comparing traditions fairly means naming place, period, material and purpose before judging — never ranking cultures as ''advanced'' or ''backward'' from one example.

Museums, conservation and restitution awareness:
1. Museums collect, preserve, research and display objects; labels give title, maker/culture, date, material and story so visitors learn context.
2. Conservation protects objects from light, damp, insects, dust and handling damage; students handle museum/school artefacts only as directed, with clean dry hands or gloves where required, supporting objects from below.
3. Many Nigerian artefacts were removed during colonial periods; restitution is the return of such objects to their country/community of origin, and returned Benin bronzes are a current example discussed in Nigeria and abroad.
4. Preservation also lives in skills: apprenticeships, festivals, language, music and craft teaching keep traditions alive, not only objects in cases; careers include curator, conservator, educator, archivist and heritage officer.

**Labelled diagram (draw and label):** An analysis frame around a pictured carved door: four labelled boxes — DESCRIBE (wood, figures, patterns), ANALYSE (symmetry, relief depth, rhythm), INTERPRET (palace story/status), JUDGE (skill and fitness for purpose).

| Step | Question answered | Evidence used |
|---|---|---|
| Describe | What is seen? | Subject, material, elements |
| Analyse | How is it organised? | Principles and technique |
| Interpret | What does it mean? | Symbols, context, mood |
| Judge | How successful is it? | Criteria and comparison |

Summary: Criticism describes, analyses, interprets and judges with evidence; Nigerian traditions differ by place, period, material and purpose, and museums, conservation, restitution and living skills preserve them.

Practice:
1. List the four steps of art criticism in order.
2. Name two Nigerian art traditions and their materials.
3. What is restitution?
4. State two ways objects are protected in museums.

Answers:
1. Describe, analyse, interpret, judge.
2. Any two: Nok terracotta clay; Ife heads (terracotta/bronze); Benin bronze/ivory; Igbo-Ukwu metalwork.
3. Return of removed cultural objects to their country/community of origin.
4. Any two: controlled light, dry/stable storage, insect/dust protection, careful handling/support with gloves.'),
(6, 'Music III: harmony, chords and arranging', '["6", "Music III: harmony, chords and arranging", "Recognise triads/chords, harmonise a simple melody and arrange for ensemble", "Chord singing/playing; group arrangement and performance", "Notation chart, keyboard/tuned percussion if available"]'::jsonb, '- **Week 6 — Music III:** Triads/chords I–IV–V awareness, harmonisation, minor-scale awareness, polyrhythm, arranging, performance appraisal. Activities: Harmonised group arrangement.', 'TOPIC: Music — harmony, chords and arranging

Meaning: Harmony is the sounding of notes together to support a melody. A chord is three or more notes sounded together; a triad is a three-note chord built in thirds on a scale degree. Arranging is adapting music for particular voices/instruments.

Chords and harmonisation:
1. In a major key, the primary triads are I (tonic, home), IV (subdominant) and V (dominant, pulls back home); in C major these are C–E–G, F–A–C and G–B–D.
2. A simple melody can be harmonised by choosing I, IV or V chords whose notes fit the strong melody notes in each bar; the final bar normally ends on I.
3. Singing in parts (soprano/alto or call-and-response harmony) needs listening: hold your own line, blend volume, and tune chords by adjusting to the tonic.
4. The natural minor scale (awareness) has a different pattern of tones/semitones and a sadder colour; many folk and popular songs use minor keys.

Rhythm and arranging stepped up:
1. Polyrhythm layers different rhythmic patterns together, a hallmark of much Nigerian/African drumming — e.g. a steady bell pattern under contrasting drum and clap patterns; each layer must stay independent and in time.
2. Arranging decides who plays/sings what: melody, harmony, bass line, rhythmic accompaniment, introduction, interlude and ending; contrast sections by texture (few/many parts), dynamics and tempo.
3. Nigerian popular styles stepped up: highlife (guitars, horns, dance rhythms), juju (talking drum, guitars, praise singing), afrobeat (layered percussion, horns, call-and-response) and contemporary Afrobeats production — know the sound features, not only names.
4. Performance appraisal uses evidence: accuracy of pitch/rhythm, ensemble togetherness, dynamics/expression, stage presentation and audience communication.

Ensemble discipline and safety:
1. Warm up voices gently, never shout-sing, and rest a sore throat; share instruments hygienically — do not share mouthpieces, and clean hands before/after handling shared instruments.
2. Protect hearing: keep amplified sound moderate, stand away from loud speakers/drums, and stop if ears ring or hurt.
3. Carry instruments with two hands, keep cables taped/clear of walkways, and electrical equipment is adult-handled only.
4. Respect sacred/ceremonial music and instruments: learn context and permission before performing traditional repertoire outside its setting.

**Labelled diagram (draw and label):** A four-bar harmonisation strip in C major: melody notes on a stave with chord labels I (C) — IV (F) — V (G) — I (C) under bars, triad notes listed.

| Chord | Scale degree | In C major | Feeling/use |
|---|---|---|---|
| I tonic | 1 | C–E–G | Home, rest, endings |
| IV subdominant | 4 | F–A–C | Movement away |
| V dominant | 5 | G–B–D | Tension, pulls home |

Summary: Harmony supports melody with chords, chiefly I–IV–V triads; arranging assigns melody, harmony, bass and rhythm layers, including Nigerian polyrhythm, performed with vocal, hearing and instrument care.

Practice:
1. Define harmony, chord and triad.
2. Give the notes of I, IV and V in C major.
3. What is polyrhythm?
4. State two ensemble safety rules.

Answers:
1. Harmony is notes sounding together supporting melody; a chord is 3+ notes together; a triad is a three-note chord.
2. I: C–E–G; IV: F–A–C; V: G–B–D.
3. Different rhythmic patterns layered together in time.
4. Any two: gentle vocal warm-up, no shared mouthpieces, moderate volume/hearing care, clear cables, adult-only electrics.'),
(7, 'Dance III: production, costume design and dance analysis', '["7", "Dance III: production, costume design and dance analysis", "Produce and analyse a themed dance with costume, formation, analysis", "Group dance production and peer analysis", "Music/drums, clear space, simple costume items"]'::jsonb, '- **Week 7 — Dance III:** Themed production, costume/make-up design, musical structure, dance analysis vocabulary, rehearsal/production roles, no lifts.', 'TOPIC: Dance — production, costume and analysis

Meaning: Dance production is the complete presentation of a dance — choreography, music, costume, make-up, space and audience arrangement. Dance analysis is describing and judging a dance with evidence, as in art criticism.

Themed choreography stepped up:
1. A theme (e.g. harvest, unity, water) is developed through motif and variation: a short movement idea is repeated, enlarged, reversed, done in canon/unison or at different levels/speeds.
2. Musical structure shapes dance structure: introduction, verses, chorus/refrain, bridge and ending are matched with formation changes and climax placement.
3. Formations (lines, circles, diagonals, clusters, scattered) and pathways create pictures for the audience; transitions between formations are choreographed, not walked through carelessly.
4. Nigerian cultural dances carry community identity, story and values; new choreography inspired by them must credit sources and avoid mocking sacred movements, costumes or masquerade traditions.

Costume, make-up and stage picture:
1. Costume supports theme, character, culture and movement: it must allow safe movement, suit school policy/modesty requirements, and be checked for tripping hems, loose parts and allergies to fabrics/make-up.
2. Make-up for stage is simple and hygienic: personal applicators only, no sharing eye/lip products, patch-test awareness, and remove make-up after performance.
3. Colour, texture and accessories read at distance; one strong visual idea per group is clearer than many competing details.
4. Props must be light, unbreakable where possible, rehearsed with, and placed/collected without crossing dancers'' pathways.

Analysis, rehearsal and safety:
1. Analyse a dance by describing movements/formations, analysing use of space/time/dynamics, interpreting theme/mood, and judging success with evidence.
2. Rehearsal discipline: warm up, mark spacing, run sections, note corrections, cool down; understudies/cover roles prevent collapse when a dancer is absent.
3. No lifts, throws, acrobatic partnering or dancing on furniture/props; floor must be clean, dry and clear, footwear/bare feet as directed for the surface.
4. Stop for pain, dizziness or injury, drink water, and give alternative production roles (music, costume, narration, stage management) where faith/health prevents dancing.

**Labelled diagram (draw and label):** A stage plan viewed from above: AUDIENCE at bottom, dancers in a diagonal formation with arrows showing PATHWAYS to a circle formation, labels for UPSTAGE/DOWNSTAGE, MUSIC position at side, PROP table.

| Production element | Job | Check before performance |
|---|---|---|
| Choreography | Theme, motif, formations | Spacing and transitions rehearsed |
| Music | Structure, tempo, mood | Cue points agreed |
| Costume/make-up | Character, culture, picture | Movement, modesty, allergy, hygiene |
| Space/props | Safe pathways and picture | Floor clear/dry, props placed |
| Analysis | Evidence-based judgement | Describe–analyse–interpret–judge |

Summary: JSS 3 dance produces a themed work — motif development, musical structure, formations, costume/make-up and stage picture — and analyses it with evidence, under strict no-lift, warm-up and floor-safety.

Practice:
1. What is a motif and how is it varied?
2. State three costume checks before performance.
3. List the four steps of dance analysis.
4. State two dance safety rules.

Answers:
1. A short movement idea; varied by repetition, size, direction, level, speed, canon/unison.
2. Any three: safe movement, policy/modesty, no tripping/loose parts, allergy check, hygienic make-up.
3. Describe, analyse, interpret, judge.
4. Any two: warm up/cool down, no lifts/throws, clear dry floor, stop for pain/dizziness, water/rest.'),
(8, 'Drama III: acting, stage design and theatre production', '["8", "Drama III: acting, stage design and theatre production", "Use voice/body/character techniques and manage a complete small production", "Rehearsed production with design and stage-management roles", "Scripts, simple props/costumes/set pieces, clear performance space"]'::jsonb, '- **Week 8 — Drama III:** Acting techniques, voice projection, characterisation stepped up, set/lighting/sound design, production management, Nigerian theatre awareness.', 'TOPIC: Drama — acting, stage design and production

Meaning: Acting is portraying a character through voice, body and imagination so an audience believes the story. Theatre production is the organised work of cast and crew that brings a script to performance.

Acting techniques stepped up:
1. Voice: projection (being heard without shouting), clear diction, pace, pause and pitch change show emotion and character; breathing from the diaphragm supports long lines.
2. Body: posture, gesture, facial expression, stillness and movement in character; every movement should have purpose, and blocking is the planned positioning/movement of actors set by the director; actors must not mask (hide) each other from the audience.
3. Characterisation uses given circumstances (who, where, when, relationship, objective — what the character wants) and tactics (how they try to get it); objectives drive believable action.
4. Nigerian theatre awareness: travelling theatre, university/community theatre and contemporary stage/screen drama draw on storytelling, music, dance and satire; practitioners and forms are studied respectfully with school-approved examples.

Stage design and technical roles:
1. Set design suggests place with levels, flats, furniture and colour; sightlines must let the whole audience see key action.
2. Costume/make-up, props, sound and lighting design support mood and story; lighting states (bright, dim, coloured, spotlight awareness) focus attention — electrical rigging/operation is adult-only.
3. Production roles include director, stage manager (calls cues, keeps prompt book), props/costume crew, sound/lighting operators (supervised), front-of-house (audience care, seating, programmes).
4. A production schedule runs auditions/casting, rehearsals, technical rehearsal (cues with set/props/sound/lighting), dress rehearsal (full costume) and performance; each stage has a purpose.

Audience, evaluation and safety:
1. Audience care includes clear seating, exits kept free, latecomer policy, photography rules and respectful applause/response.
2. Evaluation after performance uses evidence: acting, directing, design, teamwork and audience communication, with specific improvements for next production.
3. Stage combat, falls and chases are choreographed slowly, rehearsed and supervised — never improvised contact; props are checked, unbreakable where possible, and never real weapons/sharp objects.
4. Keep backstage walkways clear and lit for movement, tape cables, no climbing on set pieces, and stop/report any injury or unsafe set immediately.

**Labelled diagram (draw and label):** A stage cross-section/plan: AUDIENCE, downstage acting area, SET flats and levels upstage, PROPS table in wing, SOUND position, LIGHTING bar above front (adult-only label), STAGE MANAGER prompt corner, and clear EXIT.

| Role/element | Responsibility | Evidence of success |
|---|---|---|
| Actor | Voice, body, objective | Heard, seen, believable |
| Director | Interpretation, blocking, pace | Coherent story/picture |
| Stage manager | Cues, prompt book, timing | Smooth scene changes |
| Designers/crew | Set, costume, props, sound, lighting | Mood/place clear, safe |
| Front-of-house | Audience seating/care | Orderly, welcoming house |

Summary: Acting combines voice, body and character objective; production unites directing, design, stage management and front-of-house through rehearsal stages to performance, with choreographed contact and adult-only electrics.

Practice:
1. Distinguish projection from shouting.
2. What is a character''s objective?
3. List production stages from casting to performance.
4. State two theatre safety rules.

Answers:
1. Projection is supported, clear voice reaching the back row; shouting strains the voice and distorts words.
2. What the character wants in the scene, driving their actions/tactics.
3. Casting, rehearsals, technical rehearsal, dress rehearsal, performance.
4. Any two: choreographed contact only, no real weapons/sharp props, clear exits/walkways, taped cables, no climbing set, adult-only electrics.'),
(9, 'BECE revision: all strands', '["9", "BECE revision: all strands", "Revise JSS 1–3 key terms, diagrams, practical skills and answer technique", "Strand-by-strand revision, diagram drills, timed short answers", "Revision cards, term work, past-question-style practice"]'::jsonb, '- **Week 9 — BECE revision:** JSS 1–3 strands, key-term and diagram drills, practical readiness, timed answers. No new topic.', 'TOPIC: BECE revision — Cultural and Creative Arts

Meaning: Revision is organised re-learning of earlier work so it can be recalled and applied under examination conditions. BECE revision covers visual arts, music, dance, drama and enterprise from JSS 1–3, not only this term.

Strand revision map:
1. Visual arts: elements/principles, drawing/colour, print/textiles, sculpture, graphic design, collage/fibre, ceramics, photography — revise definitions, processes in order, materials/tools and safety for each.
2. Heritage/criticism: Nigerian and African traditions with place/material/purpose, contemporary art, describe–analyse–interpret–judge, museums/preservation/restitution.
3. Music: elements, notation, scales/intervals, time signatures, chords/harmony, Nigerian instruments/styles, composition/arranging vocabulary.
4. Dance/drama/enterprise: cultural dance, choreography, dance-drama, improvisation, scriptwriting/directing, acting/production, costing/pricing, copyright and digital safety.

Diagram and practical readiness:
1. Practise the labelled diagrams examiners reward: poster layout, sculpture types, textile repeat, shot types/storyboard, chord strip, stage plan, production flow — labels neat, lines straight, title given.
2. Process questions need steps in order with tools/materials/safety: e.g. tie-dye, coiling a pot, harmonising a melody, staging a scene.
3. Portfolio/showcase work should be selected, mounted/labelled and explained: title, medium, technique, idea and evaluation.
4. Practical/performance readiness includes warm-ups, tool counts, costume/prop checks, cue sheets and alternative roles where needed — safety marks are real marks.

Answer technique for revision:
1. Definition questions: one precise sentence plus an example; comparison questions: point-by-point differences, not two separate essays.
2. Use subject vocabulary exactly (motif, triad, blocking, resist, focal point) and support opinions with evidence from the work.
3. Timed practice: short answers in minutes, structured longer answers with introduction, points and conclusion; leave time to check.
4. Keep a personal error log: term confused, process step missed, diagram label forgotten — revise the log daily in the final week.

**Labelled diagram (draw and label):** A revision wheel with five labelled segments — VISUAL ARTS, HERITAGE/CRITICISM, MUSIC, DANCE/DRAMA, ENTERPRISE — each segment listing three key terms, centre labelled BECE CCA, outer ring labelled DEFINITIONS · PROCESSES.

| Strand | Must-know terms | Diagram/process to drill |
|---|---|---|
| Visual arts | Focal point, resist, motif, glaze | Poster layout; repeat pattern; pot flow |
| Heritage/criticism | Nok, Benin, restitution, analyse | Criticism frame |
| Music | Scale, interval, triad, polyrhythm | I–IV–V chord strip |
| Dance/drama | Canon, blocking, objective, cue | Stage plan |
| Enterprise | Costing, copyright, branding | Cost/profit calculation |

Summary: BECE revision revisits all JSS 1–3 strands by definitions, ordered processes, labelled diagrams, practical safety and timed answer technique, guided by a personal error log. No new topic is introduced.

Practice:
1. Define resist dyeing and give two methods.
2. Match: triad, canon, blocking, motif to music/dance/drama/textile.
3. List the criticism steps and one evidence point for each.
4. Materials ₦3,500, transport ₦500, time ₦1,000. Total cost? Profit if sold for ₦7,000?

Answers:
1. Dye is blocked from parts of cloth; batik wax and tie-dye binding (or adire paste/stitch).
2. Triad — music; canon — dance; blocking — drama; motif — textile.
3. Describe (subject, materials, elements seen), analyse (balance/contrast), interpret (meaning/context), judge (criteria/comparison).
4. Cost ₦5,000; profit ₦2,000 (teaching example).'),
(10, 'Mock BECE-style examination and exam techniques', '["10", "Mock BECE-style examination and exam techniques", "Sit an original mock under timed conditions and review answers", "Timed mock (objective + theory + practical/performance task)", "Mock paper, answer paper, practical materials"]'::jsonb, '- **Week 10 — Mock examination:** Original past-question-style objective, theory and practical/performance tasks, marking guide, exam techniques. No new topic.', 'TOPIC: Mock examination — Cultural and Creative Arts

Meaning: A mock examination is a timed practice paper in examination style. The paper below is original and past-question-style; it is not a BECE past paper and does not predict BECE questions.

Examination techniques:
1. Read instructions first: number of questions to answer, sections, timing, permitted materials and whether practical/performance tasks are included.
2. Budget time by marks: objective questions quickly without lingering, theory questions planned with points before writing, practical tasks planned with a thumbnail/sketch or cue list first.
3. Answer the question asked: define means precise meaning, distinguish means point-by-point differences, explain means reasons/steps, discuss means balanced points with evidence and conclusion.
4. Present work for marking: neat labelled diagrams, numbered answers matching question numbers, subject vocabulary, and a final check for missed parts.
5. Practical/performance safety under examination conditions is unchanged: tool counts, gloves/aprons, adult-only heat/electrics/kiln, warm-ups, no lifts, clear exits and walkways.

Paper structure for this mock:
1. Section A: 20 objective questions, choose one correct option (A–D) each (suggested 1 mark each, 20 minutes).
2. Section B: theory — answer three questions (suggested 10 marks each, 45 minutes).
3. Section C: practical/performance task — complete one task as directed (suggested 20 marks, 45 minutes), safety and presentation assessed. Suggested timings/marks are for school mock use, not BECE claims.
4. Review after marking: correct the error log, re-draw missed diagrams and re-answer one weak theory question.

**Labelled diagram (draw and label):** An answer-planning frame: central box QUESTION COMMAND WORD, four branches labelled DEFINITION, POINTS/EVIDENCE, DIAGRAM/EXAMPLE, CONCLUSION/CHECK, with a clock symbol and TIME BY MARKS note.

| Section | Task | Technique |
|---|---|---|
| A Objective | 20 questions | Quick, eliminate wrong options, no lingering |
| B Theory | Answer 3 structured questions | Plan points, vocabulary, labelled diagram where useful |
| C Practical/performance | 1 directed task | Plan first, safety throughout, present/label finished work |
| Review | Marking guide and error log | Correct, re-draw, re-answer weak question |

Summary: The mock rehearses objective speed, structured theory, practical/performance safety and presentation under time, followed by marking-guide review. No new topic is introduced.

Practice:
Section A — Objective (choose A, B, C or D):
1. The area of a picture the eye visits first is the A. focal point B. margin C. background D. frame.
2. Two-point perspective is used for A. front view B. top view only C. corner view D. portrait only.
3. Greenware is A. glazed pot B. unfired clay work C. fired pot D. green paint.
4. Glaze is applied to A. wet clay B. paper C. fabric D. biscuit ware.
5. Batik resists dye with A. wax B. string C. starch only D. thread.
6. A motif repeated with alternate columns offset is A. block repeat B. half-drop repeat C. mirror print D. stencil.
7. A close-up shot shows A. whole setting B. waist up C. face/detail D. crowd.
8. A low camera angle makes a subject look A. weaker B. invisible C. smaller D. powerful.
9. The first step in art criticism is A. judge B. describe C. interpret D. compare.
10. Restitution means A. copying art B. selling artefacts C. restoring colour D. returning removed objects.
11. In C major, chord V is A. C–E–G B. G–B–D C. F–A–C D. D–F–A.
12. Layered different rhythms together are A. polyrhythm B. unison C. silence D. echo only.
13. A short dance movement idea developed through a dance is a A. motif B. prop C. cue D. flat.
14. Canon in dance means A. all move together B. no music C. same movement at different times D. solo only.
15. A character''s objective is A. costume B. what the character wants C. stage exit D. audience size.
16. The stage manager keeps the A. prompt book B. ticket money only C. costume shop D. orchestra score.
17. Which is adult-only in school practicals? A. Sketching B. Singing C. Collage D. Kiln firing.
18. Copyright protects A. ideas copied freely B. school buildings C. creators'' original work D. examination halls.
19. Adire is associated with A. resist-dyed cloth B. bronze casting C. drumming D. pottery wheels.
20. Before photographing classmates you must A. publish quickly B. use flash C. hide the camera D. get permission.

Section B — Theory (answer three):
1. (a) Define composition and focal point. (b) Explain three ways depth is created in drawing. (c) Draw and label a poster layout showing hierarchy.
2. (a) Distinguish batik from tie-dye. (b) Describe the steps in producing a tie-dyed cloth safely. (c) Explain block and half-drop repeat with sketches.
3. (a) List and explain the four steps of art criticism. (b) Name two Nigerian art traditions with material and purpose. (c) Explain restitution.
4. (a) Give I, IV and V triads in C major. (b) Explain polyrhythm with a Nigerian music example. (c) State three ensemble safety rules.
5. (a) Define blocking and objective in drama. (b) List four production roles and their duties. (c) State three theatre safety rules.

Section C — Practical/performance (complete one as directed):
1. Visual: produce a composed still-life drawing with full tonal range, or a repeat-pattern design tiled 3 × 3, labelled with title/medium/technique.
2. Performance: present a two-minute themed dance or drama extract with costume/prop plan, cue list and safety checks stated before starting.

Answers:
Section A key: 1 A, 2 C, 3 B, 4 D, 5 A, 6 B, 7 C, 8 D, 9 B, 10 D, 11 B, 12 A, 13 A, 14 C, 15 B, 16 A, 17 D, 18 C, 19 A, 20 D.
Section B marking guide: 1(a) Composition deliberate arrangement; focal point first-visited area. (b) Any three: overlap, size change, placement, tonal contrast, perspective. (c) Heading largest, image, sub-heading, details, margins, reading order. 2(a) Wax resist vs binding resist. (b) Pre-wash, tie tightly, adult-handled dye bath, untie, rinse till nearly clear with gloves/apron, shade dry, wash hands, directed disposal. (c) Block rows/columns; half-drop alternate columns offset half motif, sketches labelled. 3(a) Describe, analyse, interpret, judge with evidence. (b) Any two traditions with correct material/purpose. (c) Return of removed objects to origin country/community. 4(a) C–E–G, F–A–C, G–B–D. (b) Layered rhythms, e.g. bell/drum/clap in Nigerian drumming/afrobeat. (c) Any three ensemble safety rules from Week 6. 5(a) Blocking is planned actor positioning/movement; objective is what character wants. (b) Any four roles with duties. (c) Any three theatre safety rules from Week 8.
Section C marking guide: planning evidence, technique/control, composition or performance communication, safety throughout, presentation/labelling or cue discipline, and evaluation statement.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'yoruba-language', 'Yoruba Language', 'yoruba', 4, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS Yoruba curriculum in this run; re-check against the official document and the school''s approved textbook/BECE syllabus before printing. Do not label this sequence \"NERDC JSS3 Second Term\" until seen.\n> 2. All Yoruba spelling, tone marks (à, á) and underdots (ẹ, ọ, ṣ) must be vetted by a competent Yoruba teacher before printing. Tone marks change meaning; a missing mark is an error, not a style choice.\n> 3. Grammar terminology (àfikún ọ̀rọ̀/ìṣẹ̀dá ọ̀rọ̀ for word formation, ọ̀rọ̀ ìtọ́kasí, gbólóhùn ìtẹnumọ́ for focus construction, ọ̀rọ̀ ìròyìn ìtàkùn for reported speech, àwòrán ọ̀rọ̀ for figurative language) varies between textbooks — confirm the approved textbook''s terms and use them consistently; descriptive English is given beside each term so meaning survives a term change.\n> 4. Word-formation examples with a-, oní-, alá-, ì-, ẹ̀- are common patterns, not rules that can be applied to every verb/noun; vet each derived form locally before teaching it as standard.\n> 5. Traditional poetry forms (ìjálá, ẹ̀sà egúngún, rárà, oríkì) and traditional government/economy are taught descriptively. Practice varies by town, family and faith; participation is a family/faith decision — never require it, and do not present one town''s practice as all Yoruba practice.\n> 6. Dialect examples are illustrative; never mock home dialect. Confirm periods, composition length and BECE pattern/oral component."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Àkàyé ìjìnlẹ̀ àti àwòrán ọ̀rọ̀ (Deep comprehension & figurative language)', '["1", "Àkàyé ìjìnlẹ̀ àti àwòrán ọ̀rọ̀ (Deep comprehension & figurative language)", "Explain figurative meaning in context; judge tone/purpose; summarise under headings", "Evidence hunting; timed summary", "Reader, passage chart"]'::jsonb, '- **Week 1 — Àkàyé/àwòrán ọ̀rọ̀:** Literal vs figurative meaning, ìfiwéra and metaphor-like expressions, tone/purpose judgement, summary under given headings, vocabulary in context. Activities: evidence hunting, timed summary.', 'TOPIC: Àkàyé ìjìnlẹ̀ àti àwòrán ọ̀rọ̀

Meaning: Àkàyé ìjìnlẹ̀ ní JSS3 kì í ṣe ìfọkànsínú pẹ̀lú ẹ̀rí nìkan (JSS2); ó tún béèrè ìtumọ̀ àwòrán ọ̀rọ̀, ìmọ̀lára olùkọ̀wé, àti àkótán lábẹ́ àkọlé tí a fún ọ. Figurative language (àwòrán ọ̀rọ̀) uses words beyond their literal meaning to create a picture or feeling.

Ìtumọ̀ tààrà àti ìtumọ̀ àwòrán (Literal and figurative meaning):
1. Ìtumọ̀ tààrà: "Ó mu omi." (He/she drank water.) Omi is real water. Ìtumọ̀ àwòrán: "Ọ̀rọ̀ rẹ̀ dùn bí oyin." (His/her words are sweet as honey.) Words are not honey; they are pleasant/kind.
2. Ìfiwéra (simile, JSS2) lo bí: "Ó yára bí ẹ̀fúùfù." (Fast as wind.) Ìfiwéra tààrà láìsí bí (metaphor-like): "Ìwé ni ìmọ́lẹ̀." (The book is light — it guides/illuminates.) [Vet terms; some textbooks group both under àwòrán ọ̀rọ̀.]
3. Ọ̀rọ̀ ìṣe àwòrán: "Ìbínú jẹ ẹ́." (Anger consumed him/her — he/she was very angry.) "Òjò ìbùkún rọ̀." (A rain of blessings fell — blessings came abundantly.) Do not translate word by word; state the whole meaning.
4. Ìbéèrè ìdánwò sábà máa ń sọ pé: "Ṣàlàyé ìtumọ̀ ọ̀rọ̀ yìí bí a ṣe lò ó." Answer: meaning in context + brief reason from the passage.

Ìmọ̀lára àti èrò olùkọ̀wé (Tone and purpose — judgement):
1. Ṣé olùkọ̀wé ń yìn, ń báwí, ń ṣe ẹ̀fẹ̀, tàbí ń ṣàlàyé lásán? Is the writer praising, rebuking, mocking, or explaining? Evidence is word choice: praise words (akíkanjú, rere), blame words (ìwà ìbàjẹ́, ìmẹ́lẹ́), mocking exaggeration.
2. Èrò (purpose): kọ́ni (teach), yí èrò padà (persuade), dárayá (entertain), ròyìn (report). One passage can have a main purpose and a smaller one; name the main one first.
3. Ìfọkànsínú gbọ́dọ̀ ní ẹ̀rí (JSS2 rule, enforced): "Bísí jẹ́ akíkanjú, nítorí pé ó máa ń kà ìwé ní gbogbo ọjọ́." Inference without evidence earns no mark.

Àkótán lábẹ́ àkọlé (Summary under headings):
1. Nígbà mìíràn a máa ń fún ọ ní àkọlé méjì: bíi "Ìdí ìṣòro" àti "Ọ̀nà àbáyọ". Tò kókó kọ̀ọ̀kan lábẹ́ àkọlé tó yẹ; má ṣe da wọ́n pọ̀. Sometimes headings are given; sort each point under its correct heading.
2. Kókó nìkan, ọ̀rọ̀ ara ẹni, láìsí àpẹẹrẹ, èrò ara ẹni tàbí ọ̀rọ̀ àwòrán tí a kò ṣàlàyé. Obey the word limit; count before you submit.
3. Àkọlé àyọkà gbọ́dọ̀ bo gbogbo àyọkà, kì í ṣe ìpínrọ̀ kan. A title must cover the whole passage.

Àpẹẹrẹ àyọkà (Example passage):
1. "Nígbà tí ìwé ìròyìn ilé-ìwé wa jáde, Táyọ̀ rẹ́rìn-ín. ''Ọ̀rọ̀ mi dùn bí oyin,'' ó wí. Ṣùgbọ́n olùkọ́ wa sọ pé, ''Ìwé ni ìmọ́lẹ̀; ẹni tó bá kọ ìròyìn dáadáa, yóò rí ọ̀nà.'' Táyọ̀ kọ ìròyìn tuntun, ó sì ṣàyẹ̀wò àmì ohùn rẹ̀ kí ó tó fi ránṣẹ́." (When our school magazine came out, Tayo smiled. "My words are sweet as honey," he said. But our teacher said, "The book is light; whoever writes a report well will see the way." Tayo wrote a new report and checked his tone marks before sending it.)
2. Àwòrán: "ọ̀rọ̀ dùn bí oyin" = ọ̀rọ̀ rere/tó dùn mọ́ ni (pleasant words). "Ìwé ni ìmọ́lẹ̀" = ìwé ń tọ́ ni sọ́nà/ń fún ni ní ìmọ̀ (the book guides/gives knowledge).
3. Èrò olùkọ̀wé: láti kọ́ wa láti kọ dáadáa kí a sì ṣàyẹ̀wò iṣẹ́ wa. To teach careful writing and checking.

| Ìbéèrè | Ìdáhùn tó dára |
|---|---|
| Ìtumọ̀ àwòrán | Ìtumọ̀ nínú àyọkà, kì í ṣe ọ̀rọ̀-kọ̀ọ̀kan |
| Ìmọ̀lára | Yìn / báwí / ẹ̀fẹ̀ / ṣàlàyé + ẹ̀rí ọ̀rọ̀ |
| Àkótán | Kókó lábẹ́ àkọlé, ọ̀rọ̀ ara ẹni, òpin ọ̀rọ̀ |
| Àkọlé | Bo gbogbo àyọkà |

Summary: JSS3 comprehension adds figurative meaning explained in context, tone/purpose judged from word choice, and summary sorted under given headings within a word limit. Inference still needs evidence.

Practice:
1. Explain in context: "Ọ̀rọ̀ rẹ̀ dùn bí oyin."
2. Explain: "Ìwé ni ìmọ́lẹ̀." Why is this not literal?
3. From the Tayo passage, state the writer''s purpose with one piece of evidence.
4. Sort under headings Ìṣòro / Ọ̀nà àbáyọ: (a) tone marks unchecked; (b) checking before sending; (c) unchecked praise of own words; (d) writing a new report carefully.
5. Give a suitable title for the Tayo passage and say why it covers the whole passage.

Answers:
1. His/her words are pleasant/kind; words cannot literally be honey.
2. The book gives knowledge/guidance like light showing the way; a book is not physical light.
3. To teach careful writing/checking — evidence: teacher''s words and Tayo checking tone marks before sending.
4. Ìṣòro: (a), (c). Ọ̀nà àbáyọ: (b), (d).
5. Example: "Kíkọ dáadáa àti ṣíṣàyẹ̀wò" (Writing well and checking) — covers magazine, teacher''s advice and Tayo''s correction. Accept any whole-passage title with reason.'),
(2, 'Ìṣẹ̀dá ọ̀rọ̀ (Word formation)', '["2", "Ìṣẹ̀dá ọ̀rọ̀ (Word formation)", "Form related nouns with a-/oní-/alá-/ì-/ẹ̀- patterns; explain meaning change", "Word building", "Word cards"]'::jsonb, '- **Week 2 — Ìṣẹ̀dá ọ̀rọ̀:** Prefix patterns a-, oní-, alá-, ì-, ẹ̀-, compound words, meaning change, limits of pattern. Activities: word building.', 'TOPIC: Ìṣẹ̀dá ọ̀rọ̀

Meaning: Ìṣẹ̀dá ọ̀rọ̀ ni bí a ṣe ń ṣẹ̀dá ọ̀rọ̀ tuntun láti inú ọ̀rọ̀ mìíràn, pàápàá pẹ̀lú àfikún ní ìbẹ̀rẹ̀ ọ̀rọ̀ (prefix). Word formation shows how new words are built from known words. [Vet term and every derived form.]

Àfikún a- (doer/agent):
1. Kọ̀wé (write) → akọ̀wé (writer/secretary); kàwé (read, as taught) → akàwé (reader, as taught). Use only vetted forms. [Vet akàwé.]
2. Ìtumọ̀ a- sábà máa ń jẹ́ ẹni tó ń ṣe ìṣe náà. A- often marks the doer of the action.

Àfikún oní- àti alá- (owner/possessor):
1. Oní- + orúkọ: onílé (house owner/landlord — oní + ilé); oníṣẹ̀ (worker/craftsman, as taught; also òṣìṣẹ́). [Vet spelling/form.]
2. Alá- + orúkọ: aláàánú (merciful person — alá + àánú). Alá- often means "one who has/is characterised by".
3. Ìyàtọ̀ oní-/alá- kì í ṣe òfin líle ní gbogbo ọ̀rọ̀; kọ́ ọ̀rọ̀ kọ̀ọ̀kan bí a ṣe ń lò ó. Learn each word as used; do not force the pattern.

Àfikún ì- àti ẹ̀- (action/result nouns):
1. Kọ → ìkọ̀wé (writing, as taught; letter = lẹ́tà); kà → ìkàwé (reading, as taught); ṣe → ìṣe (action/deed). Ì- often turns a verb into an action noun.
2. Ẹ̀- forms exist in some words (ẹ̀kọ́ — lesson/education, from kọ́, teach/learn). Tone and spelling must be learnt word by word. [Vet.]
3. Ìyàtọ̀ ìṣe/ìkọ̀wé: ìṣe ni ohun tí a ṣe; ìkọ̀wé ni kíkọ, lẹ́tà ni ìwé tí a fi ránṣẹ́. Meaning shifts with the prefix.

Ọ̀rọ̀ àpapọ̀ (Compound words):
1. Ilé-ìwé (school — ilé + ìwé); ilé-ìkàwé (library, as taught); ilé-ìjọsìn (place of worship, as taught). Vet each compound/hyphen.
2. Nínú àkàyé, pín ọ̀rọ̀ àpapọ̀ sí ẹ̀yà rẹ̀ láti rí ìtumọ̀. Split compounds to guess meaning, then confirm from context.

| Àfikún | Ìtumọ̀ sábà | Àpẹẹrẹ |
|---|---|---|
| a- | Ẹni tó ń ṣe | kọ → akọ̀wé |
| oní- | Olówó/ẹni tó ní | ilé → onílé |
| alá- | Ẹni tó ní ìwà/ohun | àánú → aláàánú |
| ì- | Ìṣe/ìyọrísí | kà → ìkàwé; ṣe → ìṣe |
| ẹ̀- | Orúkọ ìṣe kan | kọ́ → ẹ̀kọ́ |

Summary: Prefixes build related words: a- (doer), oní-/alá- (owner/characterised by), ì-/ẹ̀- (action/result nouns), and compounds join two words (ilé-ìwé). Patterns help guessing but every form must be learnt and vetted as used.

Practice:
1. Form the doer noun from kọ̀wé and use it in a sentence.
2. Explain onílé by splitting it.
3. What does aláàánú mean? Split it.
4. Give action nouns from kà and ṣe.
5. Why must you not apply a- to every verb?

Answers:
1. Akọ̀wé. Example: "Akọ̀wé kọ lẹ́tà náà." Accept sensible sentence.
2. Oní + ilé = owner of a house/landlord.
3. Alá + àánú = a merciful person.
4. Ìkàwé; ìṣe. [As taught/vetted.]
5. Patterns have limits; invented forms may not exist or may mean something else. Learn vetted forms and check context.'),
(3, 'Ọ̀rọ̀ ìtọ́kasí (Reference: possessive, demonstrative, relative)', '["3", "Ọ̀rọ̀ ìtọ́kasí (Reference: possessive, demonstrative, relative)", "Use possessives/demonstratives and tí/ẹni tí clauses accurately", "Sentence joining", "Sentence strips"]'::jsonb, '- **Week 3 — Ọ̀rọ̀ ìtọ́kasí:** Possessive (mi/rẹ/rẹ̀/wa/yín/wọn), demonstrative (yìí/yẹn/náà), relative tí/ẹni tí/ohun tí. Activities: sentence joining.', 'TOPIC: Ọ̀rọ̀ ìtọ́kasí

Meaning: Ọ̀rọ̀ ìtọ́kasí ni ọ̀rọ̀ tó ń tọ́ka sí ẹni/ohun tí a ń sọ̀rọ̀ nípa rẹ̀: tẹni (possessive — whose), èyí/èyẹn (demonstrative — this/that), àti tí (relative — who/which/that). [Vet term.]

Tẹni (Possessive):
1. Ìwé mi (my book), ìwé rẹ (your book, singular/familiar), ìwé rẹ̀ (his/her book), ìwé wa (our book), ìwé yín (your book, plural/respectful), ìwé wọn (their book). Possessive follows the noun, like qualifiers (JSS2).
2. Ìyàtọ̀ rẹ/rẹ̀ ṣe pàtàkì: rẹ = tìrẹ (yours), rẹ̀ = tirẹ̀ (his/hers). Tone distinguishes them — mark it.
3. Tèmi/tìrẹ/tirẹ̀ (mine/yours/his-hers) lè dúró fúnra wọn: "Ìwé yìí jẹ́ tèmi." (This book is mine.) [Vet forms.]

Ìtọ́kasí ibi (Demonstrative):
1. Yìí (this, near speaker): ìwé yìí. Yẹn (that, farther): ìwé yẹn. Náà (the/that already mentioned): ìwé náà. Choose by distance and whether it was mentioned before.
2. "Mo ra ìwé kan. Ìwé náà dára." Náà points back to the book already mentioned. Repeating ìwé yìí there would confuse.

Ọ̀rọ̀ tí (Relative clauses):
1. Tí so gbólóhùn àlàyé mọ́ orúkọ: "Ọmọ tí ó kà ìwé náà gba àmì tó dára." (The child who read the book got a good mark.) Tí-clause tells which child.
2. Ẹni tí (the person who): "Ẹni tí ó bá ṣe iṣẹ́ rẹ̀ dáadáa yóò ṣàṣeyọrí." Ohun tí (the thing which): "Ohun tí mo kọ́ ni pé ìkàwé ṣe pàtàkì." [Vet examples.]
3. Má ṣe lo tí ní gbogbo ìgbà; gbólóhùn gígùn jù máa ń dá ìdàrúdàpọ̀ sílẹ̀. One clear relative clause is better than three tangled ones.

| Ìtọ́kasí | Àmì | Àpẹẹrẹ |
|---|---|---|
| Tẹni | mi/rẹ/rẹ̀/wa/yín/wọn | ìwé mi, ìwé rẹ̀ |
| Èyí/èyẹn | yìí/yẹn/náà | ìwé yìí, ìwé náà |
| Tí | tí/ẹni tí/ohun tí | ọmọ tí ó kà ìwé |

Summary: Possessives follow the noun (ìwé mi/rẹ/rẹ̀/wa/yín/wọn; rẹ ≠ rẹ̀), demonstratives show distance/previous mention (yìí/yẹn/náà), and tí/ẹni tí/ohun tí clauses identify which person/thing is meant.

Practice:
1. Translate: my book, his/her book, our book.
2. Explain the difference between ìwé rẹ and ìwé rẹ̀.
3. Choose yìí/yẹn/náà: "Mo ra ìwé kan lánàá. Ìwé ___ dára."
4. Join with tí: "Ọmọ náà gba àmì. Ó kà ìwé náà."
5. Write a sentence with ẹni tí.

Answers:
1. Ìwé mi; ìwé rẹ̀; ìwé wa.
2. Rẹ = your (singular/familiar); rẹ̀ = his/her. Tone carries the difference.
3. Náà — already mentioned.
4. "Ọmọ tí ó kà ìwé náà gba àmì." Accept clear joining.
5. Example: "Ẹni tí ó bá kà ìwé déédéé yóò mọ̀ púpọ̀." Accept sensible sentence.'),
(4, 'Ìtẹnumọ́, ìbéèrè àti ọ̀rọ̀ ìròyìn (Focus, questions, reported speech)', '["4", "Ìtẹnumọ́, ìbéèrè àti ọ̀rọ̀ ìròyìn (Focus, questions, reported speech)", "Form focus sentences, varied questions and reported speech", "Sentence changing", "Sentence strips"]'::jsonb, '- **Week 4 — Ìtẹnumọ́/ìbéèrè/ìròyìn:** Ni-focus, question words and ṣé questions, direct vs reported speech with pé, pronoun/time changes. Activities: sentence changing.', 'TOPIC: Ìtẹnumọ́, ìbéèrè àti ọ̀rọ̀ ìròyìn

Meaning: Ìtẹnumọ́ (focus) ni gbígbé ẹ̀yà gbólóhùn kan síwájú pẹ̀lú ni láti tẹnu mọ́ ọn. Ìbéèrè (questions) béèrè ìròyìn; ọ̀rọ̀ ìròyìn (reported speech) ń sọ ohun tí ẹlòmíràn sọ láìlo ọ̀rọ̀ rẹ̀ tààrà. [Vet terms.]

Ìtẹnumọ́ pẹ̀lú ni (Focus construction):
1. Gbólóhùn lásán: "Bísí kà ìwé náà." Ìtẹnumọ́: "Bísí ni ó kà ìwé náà." (It was Bisi who read the book.) Ni + ó tẹnu mọ́ Bísí.
2. "Ìwé náà ni Bísí kà." (It was the book that Bisi read.) Focus can fall on subject or object; meaning shifts with what is fronted.
3. Lo ìtẹnumọ́ nígbà tí o bá fẹ́ ṣàtúnṣe èrò tàbí tẹnu mọ́ ẹni tó ṣe é. Do not focus every sentence; overuse weakens it.

Ìbéèrè (Questions):
1. Ṣé…? béèrè bẹ́ẹ̀ ni/bẹ́ẹ̀ kọ́: "Ṣé o ti kà ìwé náà?" (Have you read the book?) Answer: "Bẹ́ẹ̀ ni, mo ti kà á" / "Bẹ́ẹ̀ kọ́, mi ò tíì kà á." [Vet answer forms.]
2. Ọ̀rọ̀ ìbéèrè: ta ni? (who), kí ni? (what), níbo? (where), nígbà wo? (when), báwo? (how), mélòó? (how many/much), èwo? (which). "Ta ni ó kọ lẹ́tà náà?" "Nígbà wo ni a yóò lọ?"
3. Àmì ìbéèrè (?) parí gbólóhùn ìbéèrè; ohùn ìbéèrè yàtọ̀ sí ohùn ìròyìn. Punctuation and voice both matter (JSS1 punctuation, now applied).

Ọ̀rọ̀ ìròyìn (Reported speech):
1. Ọ̀rọ̀ tààrà: Bísí wí pé, "Mo ti parí iṣẹ́ mi." Ọ̀rọ̀ ìròyìn: Bísí wí pé òun ti parí iṣẹ́ rẹ̀. (Bisi said that she had finished her work; iṣẹ́ òun also heard — teach textbook form.) Pé introduces the report; mo → òun.
2. Ìyípadà ẹni: mo → òun (I → he/she reporting another), mi (my) → rẹ̀ (his/her) in school form, as taught. Teach explicit pairs from approved textbook. Ìyípadà àkókò: lónìí → ọjọ́ náà, lọ́la → ọjọ́ kejì, as taught. [Vet table in approved textbook.]
3. Ìbéèrè ìròyìn: "Ó béèrè bóyá mo ti kà ìwé náà." (He/she asked whether I had read the book.) Bóyá reports a yes/no question. [Vet example.]
4. Nínú ìròyìn àti àròkọ, ọ̀rọ̀ ìròyìn ń jẹ́ kí o sọ orísun ọ̀rọ̀ kedere. Reported speech shows your source — important for honest writing (Week 5).

| Ìhun | Àmì | Àpẹẹrẹ |
|---|---|---|
| Ìtẹnumọ́ | …ni ó… | Bísí ni ó kà ìwé náà |
| Ìbéèrè bẹ́ẹ̀/bẹ́ẹ̀ kọ́ | Ṣé…? | Ṣé o ti kà á? |
| Ìbéèrè ìròyìn | ta/kí/níbo/nígbà wo | Ta ni ó kọ ọ́? |
| Ọ̀rọ̀ ìròyìn | wí pé… | Ó wí pé òun ti parí |
| Ìbéèrè ìròyìn | béèrè bóyá… | Ó béèrè bóyá mo ti kà á |

Summary: Ni-focus fronts what matters (Bísí ni ó kà ìwé náà). Ṣé questions take yes/no; ta/kí/níbo/nígbà wo/báwo/mélòó ask for information. Reported speech uses pé (statements) and bóyá (yes/no questions) with pronoun/time changes.

Practice:
1. Focus Bísí: "Bísí kà ìwé náà."
2. Focus ìwé náà in the same sentence.
3. Write a ṣé question and a nígbà wo question.
4. Report: Táyọ̀ wí pé, "Mo ti parí iṣẹ́ mi."
5. Report the question: "Ṣé o ti kà ìwé náà?" (Ó béèrè…)

Answers:
1. "Bísí ni ó kà ìwé náà."
2. "Ìwé náà ni Bísí kà."
3. Example: "Ṣé o ti parí?" "Nígbà wo ni a yóò lọ?" Accept correct forms.
4. "Táyọ̀ wí pé òun ti parí iṣẹ́ rẹ̀." [As taught.]
5. "Ó béèrè bóyá mo ti kà ìwé náà." [As taught.]'),
(5, 'Àròkọ ìròyìn àti àròkọ ẹ̀dá (Report & creative writing)', '["5", "Àròkọ ìròyìn àti àròkọ ẹ̀dá (Report & creative writing)", "Write a factual report and a short creative piece with dialogue", "Planning; drafting", "Report frames"]'::jsonb, '- **Week 5 — Àròkọ ìròyìn/ẹ̀dá:** Report (who/what/when/where, facts first), creative writing (setting, character, dialogue punctuation). Activities: planning, drafting.', 'TOPIC: Àròkọ ìròyìn àti àròkọ ẹ̀dá

Meaning: Àròkọ ìròyìn (report) ń sọ ohun tó ṣẹlẹ̀ ní òtítọ́, ní ìtòlẹ́sẹẹsẹ. Àròkọ ẹ̀dá (creative writing) ń ṣẹ̀dá ìtàn/ewì láti inú èrò. [Vet terms.]

Àròkọ ìròyìn (Report writing):
1. Dáhùn ìbéèrè márùn-ún: ta ni? kí ni? nígbà wo? níbo? báwo? Who, what, when, where, how. The opening paragraph answers most of them.
2. Òtítọ́ nìkan: ohun tí o rí, gbọ́ tàbí ka pẹ̀lú orísun rẹ̀ (ọ̀rọ̀ ìròyìn Week 4: "Olùkọ́ wí pé…"). Facts only, with sources; opinion, if any, comes last and is labelled as opinion.
3. Ìtòlẹ́sẹẹsẹ àkókò: ohun tó ṣẹlẹ̀ ṣáájú, lẹ́yìn náà ohun tó tẹ̀lé. Chronological order; use ní àkọ́kọ́, lẹ́yìn náà, ní ìparí.
4. Àkọlé ìròyìn ṣe kedere: "Ìròyìn Ìdíje Ìkàwé Ilé-Ìwé Wa" (Report of our school reading competition). Date/place under the title as taught.

Àròkọ ẹ̀dá (Creative writing):
1. Ìbẹ̀rẹ̀ tó ń fa àfiyèsí: ìṣe, ìbéèrè tàbí àpèjúwe kúkúrú — kì í ṣe "Ní ọjọ́ kan…" ní gbogbo ìgbà. Opening hook: action, question or vivid description.
2. Ẹ̀dá ìtàn (character) ní orúkọ, ìwà àti ìṣòro; ibi (setting) ṣe kedere ní ọ̀rọ̀ díẹ̀. Character has name, trait, problem; setting is clear in few words.
3. Ọ̀rọ̀ ẹnu (dialogue) pẹ̀lú àmì ọ̀rọ̀: "Mo ti dé," Bísí wí. Ìpínrọ̀ tuntun fún olùsọ̀rọ̀ tuntun. New paragraph for each new speaker; punctuation inside the quotation as taught.
4. Ìparí tó bá ìbẹ̀rẹ̀ mu; ẹ̀kọ́ lè wà, ṣùgbọ́n má ṣe fi ẹ̀kọ́ pa ìtàn. Ending fits the opening; a moral may emerge but must not kill the story.

Ìyàtọ̀ pàtàkì (Key contrast):
1. Ìròyìn: òtítọ́, orísun, ìtòlẹ́sẹẹsẹ. Ẹ̀dá: èrò, ẹ̀dá ìtàn, ọ̀rọ̀ ẹnu. Report proves; creative imagines.
2. Má ṣe fi èrò ara ẹni sí ìròyìn bíi òtítọ́; má ṣe fi ìtàn ẹ̀dá hàn bíi ìròyìn òtítọ́. Never dress opinion as fact or fiction as report.

|  | Àròkọ ìròyìn | Àròkọ ẹ̀dá |
|---|---|---|
| Ohun | Òtítọ́ tó ṣẹlẹ̀ | Ìtàn èrò |
| Ìbẹ̀rẹ̀ | Ta/kí/nígbà/níbo | Ìfa àfiyèsí |
| Orísun | Wí pé… (Week 4) | Ẹ̀dá ìtàn/ọ̀rọ̀ ẹnu |
| Èrò ara ẹni | Ní ìparí, tí a sọ kedere | Nínú ìtàn |

Summary: A report answers who/what/when/where/how with sourced facts in time order. Creative writing hooks the reader, builds character/setting/dialogue, and ends fittingly. Fact and imagination must be signalled, never disguised as each other.

Practice:
1. Name the five report questions in Yoruba.
2. Write a report title + opening sentence for a school reading competition.
3. Write a creative opening hook (not "Ní ọjọ́ kan…").
4. Punctuate as dialogue: Mo ti dé Bísí wí.
5. Why must opinion in a report be labelled?

Answers:
1. Ta ni? Kí ni? Nígbà wo? Níbo? Báwo?
2. Example title as in notes; opening naming event/place/date. Accept factual opening.
3. Example: "Ìlẹ̀kùn ṣí, gbogbo ojú sì yíjú sí Bísí." Accept hook.
4. "Mo ti dé," Bísí wí.
5. Readers must distinguish proven fact from writer''s judgement; unlabelled opinion misleads.'),
(6, 'Lẹ́tà ìjọba, lẹ́tà sí olóòtú àti ìkéde (Official letter, letter to editor, notice)', '["6", "Lẹ́tà ìjọba, lẹ́tà sí olóòtú àti ìkéde (Official letter, letter to editor, notice)", "Write official/complaint letters and a clear public notice", "Layout; drafting", "Letter frames"]'::jsonb, '- **Week 6 — Lẹ́tà ìjọba/ìkéde:** Official letter vs application, complaint with facts/request, letter to editor, notice layout. Activities: drafting.', 'TOPIC: Lẹ́tà ìjọba àti ìkéde

Meaning: Lẹ́tà ìjọba (official letter) ni lẹ́tà ọ̀wọ̀ sí ọ̀gá/ilé-iṣẹ́ fún ìbéèrè, ẹ̀dùn ọkàn tàbí ìròyìn. Lẹ́tà sí olóòtú (letter to the editor) ń sọ èrò lórí ọ̀rọ̀ àwùjọ sí ìwé ìròyìn. Ìkéde (notice) ni ìròyìn kúkúrú fún gbogbo ènìyàn. [Vet layout/terms.]

Lẹ́tà ìjọba (Official letter):
1. Ẹ̀yà: àdírẹ́sì rẹ/ọjọ́ (ọ̀tún), àdírẹ́sì ẹni tí o ń kọ sí (òsì), ìkíni ọ̀wọ̀, kókó lẹ́tà, ara ìpínrọ̀ mẹ́ta, ìparí ọ̀wọ̀, orúkọ/ìfọwọ́sí. Same formal frame as JSS2, now for official business.
2. Ara: (a) ìdí lẹ́tà ní gbólóhùn kan; (b) òtítọ́/ẹ̀rí pẹ̀lú ọjọ́/ibi; (c) ohun tí o ń béèrè kí wọ́n ṣe, pẹ̀lú ìdúpẹ́. Purpose, facts with dates/places, requested action, thanks.
3. Ẹ̀dùn ọkàn (complaint) gbọ́dọ̀ ní ọ̀wọ̀: sọ ìṣòro, ipa rẹ̀, àti àbáyọ tí o ń béèrè — láìsí èébú. Complain with respect: problem, effect, remedy requested, no insults.
4. Èdè ìjọba: "Mo ń kọ lẹ́tà yìí láti fi tó yín létí pé…" (I write to inform you that…); "Mo béèrè lọ́wọ́ yín pé kí ẹ…" (I request that you…); "Mo dúpẹ́ fún àkókò yín." [Vet formulas.]

Lẹ́tà sí olóòtú (Letter to the editor):
1. Kókó kan, èrò kedere, ìdí méjì-mẹ́ta pẹ̀lú àpẹẹrẹ, àbáyọ tí o ń dábàá. One issue, clear view, reasons, suggested solution (argument skills JSS2, public form).
2. Orúkọ/àdírẹ́sì kúkúrú ní ìparí bí a ṣe ń béèrè; má ṣe parọ́ orúkọ. Sign honestly as required.

Ìkéde (Notice):
1. Àkọlé ńlá: "ÌKÉDE" + kókó. Ara kúkúrú: kí ni, nígbà wo, níbo, ta ni yóò wá. Orúkọ ẹni tó kéde àti ọjọ́ ní ìparí. Big heading, brief body (what/when/where/who), issuer and date.
2. Ìkéde kì í ṣe àròkọ; gbólóhùn kúkúrú, ọ̀rọ̀ kedere. Short sentences, no story.

| Ìkọ̀wé | Ẹni tí a kọ sí | Kókó |
|---|---|---|
| Lẹ́tà ìjọba | Ọ̀gá/ilé-iṣẹ́ | Ìbéèrè/ẹ̀dùn pẹ̀lú òtítọ́ |
| Lẹ́tà sí olóòtú | Ìwé ìròyìn/gbogbo ènìyàn | Èrò + àbáyọ |
| Ìkéde | Gbogbo ènìyàn | Kí/nígbà/níbo/ta |

Summary: Official letters use the formal frame for purpose–facts–requested action, complaining respectfully without insults. Letters to the editor argue one public issue with a solution. Notices give what/when/where/who briefly under a clear heading.

Practice:
1. Name the three body parts of an official letter.
2. Write a subject heading for a complaint about a broken school-library door.
3. Write one respectful complaint sentence with a requested remedy.
4. Draft a 4-line notice for a reading-club meeting (what/when/where/who).
5. How does a letter to the editor differ from an official letter?

Answers:
1. Purpose; facts/evidence; requested action + thanks.
2. Example: "Ẹ̀DÙN ỌKÀN NÍPA ÌLẸ̀KÙN ILÉ-ÌKÀWÉ TÓ BÀJẸ́". Accept clear heading.
3. Example: "Ìlẹ̀kùn ilé-ìkàwé ti bàjẹ́, mo béèrè pé kí ẹ tún un ṣe." Accept respectful + remedy.
4. Heading ÌKÉDE + meeting/what, day/time, place, who should come, issuer/date. Accept complete notice.
5. Editor letter argues a public issue to all readers with a solution; official letter asks a specific office/person for action on facts.'),
(7, 'Lítíréṣọ̀: eré oníṣe àti ewì ìbílẹ̀ (Drama & traditional poetry)', '["7", "Lítíréṣọ̀: eré oníṣe àti ewì ìbílẹ̀ (Drama & traditional poetry)", "Analyse drama elements; identify ìjálá/ẹ̀sà/rárà/oríkì descriptively", "Reading scenes; analysis", "Play/poem chart"]'::jsonb, '- **Week 7 — Eré/ewì ìbílẹ̀:** Drama (dialogue, stage direction, conflict), ìjálá, ẹ̀sà egúngún, rárà, oríkì deeper. Activities: scene reading, analysis.', 'TOPIC: Eré oníṣe àti ewì ìbílẹ̀

Meaning: Eré oníṣe (drama) ni ìtàn tí a ń ṣe níwájú ènìyàn pẹ̀lú ọ̀rọ̀ ẹnu àwọn ẹ̀dá ìtàn. Ewì ìbílẹ̀ (traditional poetry) ni ewì ẹnu àtijọ́: ìjálá, ẹ̀sà egúngún, rárà, oríkì. [Vet terms; participation in traditional rites is a family/faith decision.]

Eré oníṣe (Drama):
1. Ẹ̀yà: ẹ̀dá ìtàn (characters), ọ̀rọ̀ ẹnu (dialogue), ìtọ́ni ìṣe (stage directions — ohun tí ẹ̀dá ń ṣe, ní àmì ìdánudúró), ìjà/ìṣòro (conflict), ìyọrísí (resolution). [Vet terms.]
2. Àpẹẹrẹ kúkúrú (original): BÍSÍ: (ó ń ṣàyẹ̀wò àmì ohùn rẹ̀) Mo ti parí. TÁYỌ̀: Ṣé o ti ṣàyẹ̀wò àmì ohùn rẹ? BÍSÍ: Bẹ́ẹ̀ ni, mo ti ṣàyẹ̀wò wọ́n. Character name, stage direction in brackets, dialogue.
3. Ìjà lè jẹ́ láàárín ènìyàn méjì, ènìyàn àti ara rẹ̀, tàbí ènìyàn àti àwùjọ. Conflict drives the play; resolution shows the lesson without preaching.
4. Ìṣàyẹ̀wò eré: ta ni ẹ̀dá pàtàkì? Kí ni ìṣòro? Báwo ni ọ̀rọ̀ ẹnu ṣe fi ìwà hàn? Kí ni ẹ̀kọ́? Analyse character, conflict, dialogue-as-character, moral.

Ewì ìbílẹ̀ (Traditional poetry — descriptive):
1. Ìjálá: ewì àwọn ọdẹ (hunters'' chant/poetry), ń yin ọdẹ/ẹranko/ìtàn ìdílé ọdẹ. Hunters'' poetry praising hunters, animals and lineage, as taught.
2. Ẹ̀sà egúngún: ewì/ọ̀rọ̀ egúngún (masquerade poetry), ń rántí àwọn bàbá ńlá, ń sì kọ́ ìwà. Ancestral masquerade poetry remembering forebears and teaching conduct, descriptively.
3. Rárà: ewì ìyìn ọba/ìjòyè pẹ̀lú ohùn dídùn. Royal/chiefly praise chanting, as taught.
4. Oríkì (JSS1, deeper): oríkì orúkọ/ìdílé/ìlú ń pa ìtàn àti ìwà mọ́ ní ọ̀rọ̀ kúkúrú tó ní ìró. Praise poetry preserves history/character in rhythmic short lines.
5. Àwọn ewì ìbílẹ̀ ń pa ìtàn, èdè àti ìwà àwùjọ mọ́; wọ́n sì ń dárayá. They preserve history, language and values, and entertain. Forms vary by town/family — vet locally.

| Fọ́ọ̀mù | Ta ni/nígbà wo | Iṣẹ́ rẹ̀ |
|---|---|---|
| Eré oníṣe | Ẹ̀dá ìtàn níwájú ènìyàn | Ìtàn pẹ̀lú ìjà/ìyọrísí |
| Ìjálá | Àwọn ọdẹ | Ìyìn ọdẹ/ẹranko/ìdílé |
| Ẹ̀sà egúngún | Egúngún (àpèjúwe) | Ìrántí bàbá ńlá, ẹ̀kọ́ ìwà |
| Rárà | Ayẹyẹ/ìyìn | Ìyìn/ìkíni |
| Oríkì | Orúkọ/ìdílé/ìlú | Ìtàn/ìwà ní ewì |

Summary: Drama tells a story through characters, dialogue, stage directions, conflict and resolution. Traditional poetry — ìjálá (hunters), ẹ̀sà egúngún (ancestral, descriptive), rárà (praise chant), oríkì (praise names) — preserves history, language and values.

Practice:
1. Name five elements of drama.
2. In the example scene, identify the stage direction and say its job.
3. Match: ìjálá, rárà, oríkì to hunters / praise chant / praise names.
4. What two jobs do traditional poetry forms do for the community?
5. Give one drama-analysis question and answer it for the example scene.

Answers:
1. Characters, dialogue, stage directions, conflict, resolution.
2. "(ó ń ṣàyẹ̀wò àmì ohùn rẹ̀)" — shows action/manner, not spoken words.
3. Ìjálá–hunters; rárà–praise chant; oríkì–praise names.
4. Preserve history/language/values; entertain/teach conduct. Accept two.
5. Example: What is Bisi''s trait? Careful — she checked tone marks. Accept question + evidence.'),
(8, 'Ìṣàkóso àti ọrọ̀ ajé ìbílẹ̀; ẹ̀yà èdè (Traditional government/economy; dialects)', '["8", "Ìṣàkóso àti ọrọ̀ ajé ìbílẹ̀; ẹ̀yà èdè (Traditional government/economy; dialects)", "Describe ọba/ìjòyè/baálé/ẹgbẹ́/ọjà and respect dialects", "Comparison; discussion", "Culture chart"]'::jsonb, '- **Week 8 — Àṣà ìbílẹ̀:** Ọba/ìjòyè/baálé, ẹgbẹ́, ọjà/ìṣẹ́ ọwọ́, dialects and standard Yoruba. Activities: comparison, discussion.', 'TOPIC: Ìṣàkóso ìbílẹ̀, ọrọ̀ ajé àti ẹ̀yà èdè

Meaning: Ìṣàkóso ìbílẹ̀ (traditional government) ni bí àwùjọ Yorùbá ṣe ń ṣàkóso ara wọn kí ìjọba òde òní tó dé, àti bí ó ṣe ṣì ń ṣiṣẹ́ pẹ̀lú ìjọba òde òní ní ọ̀pọ̀ ìlú. Ọrọ̀ ajé ìbílẹ̀ (traditional economy) ni iṣẹ́, ọjà àti ìfowópamọ́ ìbílẹ̀. Ẹ̀yà èdè (dialects) ni ọ̀nà sísọ Yorùbá tó yàtọ̀ láti ìlú sí ìlú. [Vet local titles/practice.]

Ìṣàkóso ìbílẹ̀ (Traditional government):
1. Ọba (king) ni olórí ìlú/ìṣàkóso ìbílẹ̀; ìjòyè (chiefs) ń ràn án lọ́wọ́ ní ìgbìmọ̀, ìdájọ́ àti ààbò ìlú. The oba heads the town; chiefs assist in council, justice and security, as taught locally.
2. Baálé ilé (compound/household head, JSS2) ń ṣàkóso ilé/ìdílé ńlá; ẹgbẹ́ ọjọ́-orí ń ṣe iṣẹ́ àwùjọ. Compound and age-grade levels handle family/community matters.
3. Ìdájọ́ ìbílẹ̀ ń wá àlàáfíà àti ìṣọ̀kan, kì í ṣe ìjìyà nìkan: ìbáwí, ìdáríjì, ìsanpadà. Traditional justice aims at peace/reconciliation: rebuke, forgiveness, restitution, as taught.
4. Lónìí, ọba/ìjòyè ń ṣiṣẹ́ pẹ̀lú ìjọba ìbílẹ̀/ìpínlẹ̀ ní ìdàgbàsókè àti àlàáfíà; agbára wọn yàtọ̀ sí ìgbà àtijọ́. Today traditional rulers work alongside local/state government; powers differ from pre-colonial times.

Ọrọ̀ ajé ìbílẹ̀ (Traditional economy):
1. Iṣẹ́: àgbẹ̀ (farming), ìṣẹ́ ọwọ́ (crafts — aṣọ híhun, irin ṣíṣe, ìkòkò mímọ as taught), ìṣòwò (trade). Work was skilled and often family-taught.
2. Ọjà (market) ní ọjọ́ ọjà; obìnrin ṣe pàtàkì gidigidi nínú ìṣòwò ọjà. Periodic markets; women central to market trade.
3. Àjọ ìfowópamọ́ (cooperative/thrift, JSS2 ẹgbẹ́) ń ran ara wọn lọ́wọ́ láti kó owó jọ fún iṣẹ́/ayẹyẹ. Thrift groups pool money for work/ceremonies.
4. Owó ìbílẹ̀ àtijọ́ (bíi owó ẹyọ — cowries, as taught) ti yípadà sí owó òde òní; ìṣòwò pàṣípààrọ̀ (barter) ṣì wà ní ìdílé/ọjà kan. Cowries gave way to modern currency; barter survives informally. [Vet examples.]

Ẹ̀yà èdè àti èdè ìwé (Dialects and standard Yoruba):
1. Yorùbá ní ẹ̀yà èdè púpọ̀: ọ̀rọ̀ kan lè ní ìró/ọ̀rọ̀ mìíràn láti ìlú sí ìlú, ṣùgbọ́n Yorùbá kan náà ni. Dialects differ in sound/word choice; it is one language.
2. Èdè ìwé/ìdánwò (standard written Yoruba) ni a ń lò nínú ìwé àti ìdánwò kí gbogbo ènìyàn lè yé ara wọn. Standard written Yoruba is for books/examinations so all can understand.
3. Má ṣe fi ẹ̀yà èdè ẹlòmíràn ṣe ẹ̀fẹ̀; kọ́ èdè ìwé fún ìdánwò, bọ̀wọ̀ fún èdè ilé rẹ. Never mock a dialect; learn standard for exams, respect home speech.

| Ìpele | Olórí/ẹgbẹ́ | Iṣẹ́ |
|---|---|---|
| Ìlú | Ọba + ìjòyè | Ìgbìmọ̀, ìdájọ́, ààbò |
| Ilé | Baálé | Ìdílé ńlá |
| Àwùjọ | Ẹgbẹ́ ọjọ́-orí/àjọ | Iṣẹ́ papọ̀, ìfowópamọ́ |
| Ọjà | Oníṣòwò (obìnrin pàtàkì) | Ìṣòwò ọjọ́ ọjà |

Summary: Traditional government runs oba/ìjòyè (town), baálé (compound), ẹgbẹ́ (community), aiming at peace and reconciliation, now alongside modern government. Traditional economy centres farming, crafts, periodic markets (women central) and thrift groups. Dialects vary by town; standard written Yoruba serves books/examinations without mocking home speech.

Practice:
1. Name three levels of traditional government with heads.
2. What is the main aim of traditional justice as taught?
3. Give three traditional occupations and one market fact.
4. What is àjọ ìfowópamọ́ for?
5. Distinguish dialect from standard written Yoruba in two sentences.

Answers:
1. Town–ọba/ìjòyè; compound–baálé; community–ẹgbẹ́ ọjọ́-orí. Accept as taught.
2. Peace/reconciliation/unity, not punishment alone.
3. Farming, crafts (weaving/smithing/pottery), trade; periodic market days/women central. Accept three + one.
4. Pooling savings to help members fund work/ceremonies.
5. Dialect: local spoken variety differing in sound/words. Standard: common written form for books/examinations.'),
(9, 'Àtúnyẹ̀wò BECE (BECE revision)', '["9", "Àtúnyẹ̀wò BECE (BECE revision)", "Show JSS1–JSS3 learning across all strands", "Mixed revision", "All term materials"]'::jsonb, '- **Week 9 — Àtúnyẹ̀wò BECE:** No new topic; JSS1–JSS3 strand-by-strand revision.', 'TOPIC: Àtúnyẹ̀wò BECE

Meaning: Àtúnyẹ̀wò BECE ni ṣíṣe gbogbo ẹ̀kọ́ JSS1–JSS3 padà ní ìtòlẹ́sẹẹsẹ ẹ̀ka-ẹ̀kọ́ (strand by strand) kí ìdánwò tó dé. No new topic. BECE builds on all three years; a JSS3-only revision will fail on JSS1 foundations such as tone marks.

Àkàyé àti àkótán (Comprehension/summary):
1. JSS1: ìdáhùn tààrà, ìtumọ̀ ọ̀rọ̀, àkótán kókó. JSS2: ìfọkànsínú+ẹ̀rí, èrò olùkọ̀wé, ìtumọ̀ kan náà/ìdàkejì, òpin ọ̀rọ̀. JSS3: àwòrán ọ̀rọ̀ nínú ìlò, ìmọ̀lára, àkótán lábẹ́ àkọlé, àkọlé tó bo gbogbo àyọkà.
2. Òfin: ka àyọkà lẹ́ẹ̀mejì; dáhùn ohun tí a béèrè; tọ́ka sí ẹ̀rí. Read twice, answer what is asked, cite evidence.

Gírámà (Grammar):
1. JSS1: lẹ́tà/àmì ohùn/àmì ìsàlẹ̀, orúkọ/arọ́pò, ti/ń/yóò, gbólóhùn/àmì ìdánudúró. JSS2: olùṣe–ìṣe–àfikún, ọ̀rọ̀ ìṣe méjì, àpèjúwe+ìfiwéra (ju…lọ/jùlọ), ọ̀rọ̀ ìsopọ̀, máa ń/ṣì ń, ìkọ̀sílẹ̀. JSS3: ìṣẹ̀dá ọ̀rọ̀, tẹni/yìí-yẹn-náà/tí, ìtẹnumọ́ ni, ìbéèrè, ọ̀rọ̀ ìròyìn pé/bóyá.
2. Ṣàyẹ̀wò àmì ohùn àti àmì ìsàlẹ̀ ní gbogbo ìdáhùn; rẹ ≠ rẹ̀, ẹ ≠ e, ọ ≠ o, ṣ ≠ s.

Ìkọ̀wé (Writing):
1. JSS1: ìtàn/àpèjúwe, lẹ́tà sí ọ̀rẹ́/ìbéèrè. JSS2: àríyànjiyàn, lẹ́tà ìbéèrè ààyè. JSS3: ìròyìn (òtítọ́+orísun), ẹ̀dá (ìtàn+ọ̀rọ̀ ẹnu), lẹ́tà ìjọba/ẹ̀dùn, lẹ́tà sí olóòtú, ìkéde.
2. Yan kókó tí o mọ̀ jùlọ; ṣètò ìpínrọ̀ ṣáájú; ìpínrọ̀ kan, èrò kan. Choose the topic you know best; plan paragraphs first.

Lítíréṣọ̀ àti àṣà (Literature/culture):
1. JSS1: òwe/àlọ́/oríkì, ìkíni/aṣọ/oúnjẹ/ayẹyẹ. JSS2: ìtàn àlọ́/ewì, òwe ní ìlò/èèwọ̀/ìbọ̀wọ̀, ìdílé/ẹgbẹ́/ayẹyẹ ìgbé ayé. JSS3: eré oníṣe, ìjálá/ẹ̀sà/rárà/oríkì, ọba/ìjòyè/baálé, ọjà/àjọ, ẹ̀yà èdè.
2. Òwe gbọ́dọ̀ bá àkókò/ẹni tí a ń bá sọ̀rọ̀ mu; àṣà jẹ́ àpèjúwe, kì í ṣe ìfipá. Proverb fit and descriptive culture still apply in examinations.

Ìmúrasílẹ̀ (Readiness):
1. Pín àkókò gẹ́gẹ́ bí àmì; má ṣe lo gbogbo àkókò lórí ìbéèrè kan. Share time by marks.
2. Kọ kedere; àmì ohùn tí a kò lè kà kò ní gba àmì. Legible writing; unreadable tone marks earn nothing.

Summary: BECE revision covers JSS1 foundations, JSS2 deep comprehension/grammar/argument/application/folktale, and JSS3 figurative language, word formation, reference, focus/reported speech, report/creative/official writing, drama/traditional poetry and traditional government/economy/dialects.

Practice (mixed revision):
1. Explain figuratively: "Ìbínú jẹ ẹ́."
2. Form words: doer from kọ̀wé; owner from ilé; action noun from ṣe.
3. Join with tí and focus the subject: "Ọmọ náà kà ìwé náà. Ó gba àmì."
4. Report: Bísí wí pé, "Mo yóò wá lọ́la." [As taught.]
5. Name one JSS1, one JSS2 and one JSS3 writing type with one feature each.

Answers:
1. He/she was very angry (anger consumed him/her).
2. Akọ̀wé; onílé; ìṣe.
3. Example: "Ọmọ tí ó kà ìwé náà ni ó gba àmì." Accept clear joining + focus.
4. Example: "Bísí wí pé òun yóò wá ní ọjọ́ kejì." Accept taught pronoun/time changes.
5. Example: JSS1 narrative (story sequence); JSS2 argument (position+reasons); JSS3 report (facts+sources). Accept any correct set.'),
(10, 'Ìdánwò àpẹẹrẹ (Mock examination)', '["10", "Ìdánwò àpẹẹrẹ (Mock examination)", "Sit original past-question-style mock; apply exam techniques", "Timed mock; marking", "Mock paper"]'::jsonb, '- **Week 10 — Ìdánwò àpẹẹrẹ:** Original mock, answers/marking guide, examination techniques.', 'TOPIC: Ìdánwò àpẹẹrẹ àti ọ̀nà ìdánwò

Meaning: Ìdánwò àpẹẹrẹ yìí jẹ́ ìbéèrè tuntun tí a ṣẹ̀dá ní àṣà ìbéèrè ìdánwò àtijọ́ (original mock in past-question style) — kì í ṣe ìbéèrè BECE gidi. It is not a real BECE paper. Sit it timed, then mark with the answers. Confirm the real BECE pattern in this state/school; adjust timing/sections to match.

Ọ̀nà ìdánwò (Examination techniques):
1. Ka gbogbo ìbéèrè ṣáájú; yan àròkọ/lẹ́tà tí o mọ̀ jùlọ. Read all questions first; choose composition/letter topics you know best.
2. Pín àkókò gẹ́gẹ́ bí àmì; fi ìṣẹ́jú díẹ̀ sílẹ̀ fún ṣíṣàyẹ̀wò àmì ohùn/àmì ìsàlẹ̀. Allocate time by marks; reserve checking time for tones/underdots.
3. Àkàyé: dáhùn pẹ̀lú ẹ̀rí; àkótán: kókó, ọ̀rọ̀ ara ẹni, òpin ọ̀rọ̀. Comprehension needs evidence; summary needs points, own words, word limit.
4. Gírámà: kọ gbólóhùn kíkún níbi tí a bá béèrè ìyípadà. Write full sentences for transformations unless told otherwise.
5. Má ṣe fi ìbéèrè sílẹ̀ láìdáhùn; ìdáhùn díẹ̀ lè gba àmì díẹ̀. Attempt every question; partial answers earn partial marks.
6. Kọ orúkọ/ọjọ́/kókó lẹ́tà kedere; ìpínrọ̀ kan, èrò kan. Clear layout; one paragraph, one idea.

Ìdánwò àpẹẹrẹ (Mock paper — suggested 1 hour 30 minutes):

Ẹ̀ka A: Àkàyé (Comprehension). Ka àyọkà yìí, kí o dáhùn ìbéèrè 1–5.
"Ní ọjọ́ ọjà, ọjà kún fún ènìyàn. Ìyá Bísí ń ta aṣọ, ó sì ń kí àwọn oníbàárà pẹ̀lú ẹ̀rín àti ọ̀rọ̀ ìbọ̀wọ̀. Bísí ran ìyá rẹ̀ lọ́wọ́ lẹ́yìn ilé-ìwé, ó sì kọ ìròyìn ọjọ́ náà sí ìwé rẹ̀. Olùkọ́ rẹ̀ wí pé, ''Ẹni tí ó bá ṣe iṣẹ́ ilé àti ti ilé-ìwé dáadáa, yóò ṣàṣeyọrí.'' Bísí rẹ́rìn-ín, ó sì ṣàyẹ̀wò ìkọ̀wé rẹ̀ kí ó tó sùn."
1. Níbo ni ìtàn yìí ti ṣẹlẹ̀, nígbà wo? (Where/when?)
2. Ṣàlàyé: "ẹ̀rín àti ọ̀rọ̀ ìbọ̀wọ̀" bí a ṣe lò ó fún oníbàárà.
3. Kí ni Bísí ṣe lẹ́yìn ilé-ìwé? Sọ ohun méjì.
4. Kí ni èrò olùkọ́ ní ọ̀rọ̀ rẹ̀? Dáhùn pẹ̀lú ẹ̀rí.
5. Fún àyọkà náà ní àkọlé tó yẹ, kí o sì ṣàlàyé ìdí.

Ẹ̀ka B: Gírámà (Grammar). Dáhùn 6–10.
6. Yan ọ̀rọ̀ ìtẹnumọ́: "Ìwé náà ___ Bísí kà." A. náà B. ni C. tí D. pé
7. Ṣẹ̀dá ọ̀rọ̀ láti inú: (a) kọ̀wé; (b) ilé; (c) ṣe. Ṣàlàyé àfikún kọ̀ọ̀kan ní kúkúrú.
8. Yí padà sí ọ̀rọ̀ ìròyìn: Táyọ̀ wí pé, "Mo ti parí iṣẹ́ mi."
9. So pọ̀ pẹ̀lú tí: "Ọmọ náà gba àmì. Ó kà ìwé náà déédéé."
10. Kọ ìbéèrè ṣé kan àti ìbéèrè nígbà wo kan nípa ọjà.

Ẹ̀ka C: Ìkọ̀wé (Writing). Yan ọ̀kan nínú 11–12. (200–250 words or school standard.)
11. Kọ ìròyìn ìdíje ìkàwé ilé-ìwé rẹ: ta/kí/nígbà/níbo/báwo, pẹ̀lú orísun ọ̀rọ̀ kan.
12. Kọ lẹ́tà ìjọba sí olùkọ́ àgbà: ẹ̀dùn ọkàn nípa ìlẹ̀kùn ilé-ìkàwé tó bàjẹ́, pẹ̀lú àbáyọ tí o ń béèrè, láìsí èébú.

Ẹ̀ka D: Lítíréṣọ̀/Àṣà (Literature/culture). Dáhùn 13–15.
13. Sọ ẹ̀yà eré oníṣe mẹ́rin.
14. Bá ìjálá, rárà, oríkì mu iṣẹ́ wọn.
15. Ṣàlàyé ìpele ìṣàkóso ìbílẹ̀ méjì àti ìdí tí a kò fi gbọ́dọ̀ fi ẹ̀yà èdè ṣe ẹ̀fẹ̀.

Ìdáhùn àti ìtọ́ni àmì (Answers/marking guide):
1. Ní ọjà, ní ọjọ́ ọjà. Market, on market day.
2. Ìkíni pẹ̀lú ayọ̀ àti ọ̀wọ̀ (cheerful respectful greeting to customers).
3. Ó ran ìyá rẹ̀ lọ́wọ́ lẹ́yìn ilé-ìwé; ó kọ ìròyìn ọjọ́ náà sí ìwé rẹ̀ (ó sì ṣàyẹ̀wò ìkọ̀wé rẹ̀). Any two.
4. Ṣíṣe iṣẹ́ ilé àti ti ilé-ìwé dáadáa ń mú àṣeyọrí wá — ẹ̀rí: ọ̀rọ̀ olùkọ́ gan-an. Diligence at home/school brings success, quoted evidence.
5. Example: "Bísí: ìrànlọ́wọ́, ìròyìn àti ṣíṣàyẹ̀wò" — covers market help, report writing and checking. Accept whole-passage title + reason.
6. B — ni ("Ìwé náà ni Bísí kà").
7. (a) a- doer; (b) oní- owner; (c) ì- action noun. One mark each form + meaning.
8. "Táyọ̀ wí pé òun ti parí iṣẹ́ rẹ̀." [Taught forms.]
9. "Ọmọ tí ó kà ìwé náà déédéé gba àmì." Accept clear relative clause.
10. Example: "Ṣé ọjà wà lónìí?" "Nígbà wo ni ọjà yóò bẹ̀rẹ̀?" Accept correct questions.
11. Mark: title/date/place, five questions answered, chronological facts, sourced quote (wí pé), labelled opinion only at end, tones/underdots, length. No invented facts presented as real school record beyond mock exercise.
12. Mark: formal frame, subject heading, purpose–facts–remedy, respectful tone/no insults, closing/name. 
13. Any four: characters, dialogue, stage directions, conflict, resolution.
14. Ìjálá–hunters'' poetry; rárà–praise chant; oríkì–praise names/history.
15. Example town oba/ìjòyè + compound baálé (or ẹgbẹ́); dialects are legitimate home speech, mocking wounds and divides; standard is for books/exams.

Summary: Week 10 mock tests comprehension with figurative language, grammar transformations, report/official writing, and drama/traditional poetry/government — original items in past-question style. Techniques: read first, choose known topics, time by marks, evidence for inference, word-limit summary, check tones/underdots, attempt everything.

Practice: Sit the mock above timed without notes, mark it with the guide, then rewrite one weak answer.
Answers: See marking guide above; rewrite must fix the specific error marked (evidence, tone/underdot, layout, or fact/opinion mix).')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS PHE, the state scheme, facilities/equipment and timetable; game choices should follow what the school can equip and supervise safely.\n- **BECE format varies.** Confirm objective/theory/practical balance, timing and permitted materials with the state examining authority. Weeks 9–10 teach transferable revision/technique; they do not replace the official syllabus or school past-question practice.\n- **Textbooks named by family/publisher only.** No textbook text is copied. Verify title, edition, year and approval before purchase or page references.\n- **Health sensitivity:** adolescent/reproductive health, relationships/consent and HIV/STI content (Week 8) is factual, age-appropriate and non-graphic; follow school policy/parental guidance, separate grouping where required, refer personal questions to a trusted adult/school nurse. No student discloses personal health details.\n- **Medical safety:** fitness testing is for personal improvement, never public ranking/shaming; adapt for disability/medical conditions; stop and seek help for chest pain, severe breathlessness, fainting or injury. Heart-rate numbers are teaching awareness only, not medical targets.\n- **Equipment ceilings:** low training hurdles only; discus/javelin awareness with soft implements unless qualified supervision and proper sector; gymnastics floor/matted only. Basic laws only — federation rules govern competition detail.\n- Weeks 9–10 are BECE revision and an original mock — no new topic. Confirm 112 and state/local emergency numbers before printing, and verify the current official PHE subject title in the live NERDC portal."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Exercise physiology and fitness testing II', '["1", "Exercise physiology and fitness testing II", "Explain energy systems, heart-rate response and evaluate a fitness test battery", "Submaximal fitness tests; personal evaluation", "Cones, stopwatch, mats, water, record cards"]'::jsonb, '- **Week 1 — Physiology/fitness testing:** Aerobic/anaerobic awareness, heart rate, recovery, test battery, validity/reliability awareness, overtraining. Activities: Submaximal tests.', 'TOPIC: Exercise physiology and fitness testing

Meaning: Exercise physiology is the study of how the body responds and adapts to exercise. Fitness testing measures components of fitness so training can be planned and progress evaluated.

Energy systems and body responses:
1. Aerobic exercise uses oxygen for sustained work (distance running, cycling); anaerobic work is short and intense without enough oxygen supply (sprinting, jumping) and cannot be sustained long.
2. During exercise heart rate, breathing rate/depth and blood flow to muscles increase; sweating cools the body and loses water/salts that must be replaced.
3. Recovery heart rate — how quickly pulse falls after exercise — generally improves with aerobic fitness; compare only your own results over time, never rank classmates publicly.
4. Training adaptations include stronger heart/muscles, better oxygen use and faster recovery; they reverse gradually when training stops (reversibility).

Fitness test battery and evaluation:
1. Match test to component: e.g. multistage/shuttle or timed run (cardiovascular endurance), sit-and-reach (flexibility), press-ups/sit-ups in a set time (muscular endurance), standing broad jump (power), sprint (speed), shuttle run (agility).
2. A good test is valid (measures what it claims), reliable (similar result when repeated fairly) and standardised (same warm-up, surface, instructions and rest each time).
3. Record date, conditions, result and how it felt; evaluate against your previous result and goal, then adjust FITT (frequency, intensity, time, type) gradually — about one variable at a time.
4. Maximal/exhaustive testing is not for school practicals: use submaximal, stoppable tests, with medical plans followed and stop rules for chest pain, severe breathlessness, dizziness or pain.

Overtraining, rest and safety:
1. Overtraining signs include persistent tiredness, falling performance, poor sleep/appetite, frequent illness/injury and loss of motivation; rest days and sleep are part of training.
2. Progressive overload must be gradual; sudden jumps in distance, load or intensity cause injury, especially in growing adolescents — no maximal weightlifting at this level.
3. Warm up, cool down, hydrate, eat adequately and use correct footwear/surfaces for every test.
4. Results are private health information: share only with teacher/parent/health worker as needed, never post or mock others'' results.

**Labelled diagram (draw and label):** A line graph of HEART RATE against TIME: resting level, rise at EXERCISE START, plateau during steady work, fall in RECOVERY, with a second dashed line showing faster recovery after training.

| Test | Component | Standardise by |
|---|---|---|
| Multistage shuttle (beep)/timed run | Cardiovascular endurance | Same course, warm-up, pacing instructions |
| Sit-and-reach | Flexibility | Same box, knees straight, no bouncing |
| Press-ups in 1 minute | Muscular endurance | Same technique/counting |
| Standing broad jump | Power | Same surface, measure to heel mark |
| Sprint / 4 × 10 m shuttle run | Speed/agility | Same distance, start and timing |

Summary: Aerobic work is sustained with oxygen, anaerobic work short and intense; fitness tests must be valid, reliable, standardised and submaximal, evaluated privately against personal goals with rest preventing overtraining.

Practice:
1. Distinguish aerobic from anaerobic exercise with examples.
2. Define valid, reliable and standardised tests.
3. Why is recovery heart rate compared only with your own past results?
4. State three overtraining signs.

Answers:
1. Aerobic sustained using oxygen, e.g. distance running; anaerobic short/intense, e.g. sprinting.
2. Valid measures the claimed component; reliable repeats fairly; standardised uses identical conditions/instructions.
3. Fitness, age, health and conditions differ between people; personal trend shows adaptation fairly and privately.
4. Any three: persistent tiredness, falling performance, poor sleep/appetite, frequent illness/injury, lost motivation.'),
(2, 'Athletics IV: race tactics and meet organisation', '["2", "Athletics IV: race tactics and meet organisation", "Apply sprint/middle-distance tactics and organise/officiate a school meet", "Tactical races; officiating/recording practice", "Marked track, stopwatches, result sheets, whistle"]'::jsonb, '- **Week 2 — Athletics IV:** Sprint phases, pacing/tactics, false-start rules, heats/finals, meet officials and records. Activities: Tactical races, officiating.', 'TOPIC: Athletics — race tactics and meet organisation

Meaning: Race tactics are planned decisions about pace, position and finishing effort. Meet organisation is the planning, officiating and recording that makes an athletics competition fair and safe.

Sprint and middle-distance tactics:
1. Sprint phases: reaction/start, acceleration, maximum speed and finish; drive low from blocks/crouch start, rise gradually, stay relaxed at top speed and dip/lean only at the line.
2. Middle-distance runners pace effort: controlled early pace, position to avoid being boxed in, gradual increase and timed finishing kick; going out at sprint speed causes early exhaustion.
3. Relay tactics stepped up: fastest runner often anchors (last), changeovers in the zone with checked marks and called signals, baton never thrown; dropped baton is retrieved only as rules allow without obstructing others.
4. False starts: runners obey starter commands (on your marks, set, gun/whistle); current senior rules may disqualify after one false start — school meets state their rule before racing.

Meet organisation and officiating:
1. Officials include referee, starter, timekeepers, finish judges, field judges, recorder and marshals/call-room steward; each has a defined duty and decision route.
2. Heats qualify fastest runners/field performers for finals by place and/or time as announced; seeding spreads top performers across heats.
3. Records must show event, competitor, school/house, result, wind/conditions where relevant, date and officials'' signatures; results are announced and checked before prizes.
4. Photo-finish and electronic timing are awareness only at school level; hand timing needs trained timekeepers, backup watches and agreed rounding/recording.

Safety and fair play:
1. Track/field checked for holes, stones, glass and wet patches; lanes/sectors marked, warm-up area separate from competition area.
2. Spikes/footwear as directed for surface; no jewellery, tied hair, water/shade available, medical plans known.
3. Athletes report injuries/illness and withdraw without shame; nobody crosses track/landing areas during events.
4. Respect officials'' decisions, opponents and spectators; disputes go through team captain/teacher, never abuse or fighting.

**Labelled diagram (draw and label):** A track straight with lanes, START line, starter position, FINISH line, timekeepers and finish judges beside finish, recorder table, marshal/call area behind start, warm-up area separated, and arrows showing runners'' direction.

| Official | Duty | Record/decision |
|---|---|---|
| Starter | Commands and fair start | False-start decisions |
| Timekeepers | Time each place | Watch times to recorder |
| Finish judges | Decide finishing order | Places to recorder |
| Field judges | Measure/validate jumps/throws | Distances/heights, fouls |
| Recorder | Compile results | Signed result sheets |

Summary: Sprinters manage start, acceleration, top speed and finish; middle-distance runners pace and position; fair meets need defined officials, heats/finals, signed records and strict track safety.

Practice:
1. List sprint phases in order.
2. Why must middle-distance runners avoid sprinting the first lap?
3. Name four meet officials and their duties.
4. State three meet safety rules.

Answers:
1. Reaction/start, acceleration, maximum speed, finish.
2. Early exhaustion leaves no finishing effort and worsens overall time.
3. Any four from table with duties.
4. Any three: checked surface, separate warm-up area, correct footwear/no jewellery, water/shade, no crossing during events, report injury.'),
(3, 'Handball: skills, positions and basic rules', '["3", "Handball: skills, positions and basic rules", "Pass, dribble, shoot and defend; explain positions, scoring and fouls", "Skills circuits; small-sided games", "Handballs/soft balls, goals/targets, cones, bibs"]'::jsonb, '- **Week 3 — Handball:** Passing, dribbling, shooting, goalkeeping, positions, rules/fouls. Activities: Skills circuits, small-sided games. Resources: Balls, goals/targets.', 'TOPIC: Handball

Meaning: Handball is a team invasion game in which players pass, dribble and shoot a ball by hand into the opponents'' goal; the team scoring more goals wins.

Skills and positions:
1. Passing: shoulder pass for distance/accuracy, bounce pass to evade defenders, chest pass for short support; catch with two hands, fingers spread, cushioning the ball.
2. Dribbling bounces the ball while moving; after holding the ball a player may take up to three steps and hold it up to three seconds before passing, dribbling or shooting (basic rule).
3. Shooting includes standing, jump and wing shots aimed at goal corners; goalkeeper guards the goal, only the goalkeeper may stand in the goal area.
4. Positions include goalkeeper, wings, backs, centre/playmaker and pivot/line player; attackers create width and depth, defenders protect goal and intercept.

Basic rules and tactics:
1. A goal counts when the whole ball crosses the goal line between posts/under crossbar; play restarts with throw-off after a goal.
2. Defenders may block/intercept but must not hold, push, trip, hit or endanger opponents; fouls give free throws, serious/repeated fouls bring suspension/disqualification under full rules.
3. Only the goalkeeper may touch the ball with feet/lower legs in the goal area; field players deliberately kicking the ball is a foul.
4. Attack tactics: fast break after turnover, passing to free player, pivot screens awareness; defence: compact shape, communicate, force shots from difficult angles.

Safety and fair play:
1. Use age-appropriate ball size/softness, checked goals secured against toppling, clear court, correct footwear, no jewellery.
2. Jump shots land balanced without crashing into defenders/goalkeeper; no shooting at a goalkeeper''s head at close range in practice.
3. Warm up shoulders/ankles, hydrate, stop for pain/dizziness and follow medical plans.
4. Respect referee decisions; contact is controlled and age-appropriate, never retaliation.

**Labelled diagram (draw and label):** A handball court: two GOALS with GOAL AREAS (6 m line awareness), centre line, positions marked GK, WING, BACK, CENTRE, PIVOT for one team, arrows showing a passing sequence to a wing shot.

| Skill/position | Key points | Purpose |
|---|---|---|
| Shoulder pass | Step, rotate, release at head height | Fast accurate passing |
| Dribble | Fingertips, ball beside body | Advance past defender |
| Jump shot | Take off, shoot over defence, land balanced | Score from distance |
| Pivot | Positions among defenders near goal area | Receive/shoot close, create space |
| Goalkeeper | Only player allowed in goal area | Save shots, start attacks |

Summary: Handball passes, dribbles (three steps/three seconds holding rule) and shoots by hand, with only the goalkeeper in the goal area, controlled contact and secured goals.

Practice:
1. State the three-steps/three-seconds rule.
2. Who may stand in the goal area?
3. Name four handball positions.
4. State three handball safety rules.

Answers:
1. Holding the ball, a player may take up to three steps and hold up to three seconds before passing/dribbling/shooting.
2. Only the goalkeeper.
3. Any four: goalkeeper, wing, back, centre/playmaker, pivot.
4. Any three: correct ball, secured goals, clear court, no jewellery, balanced landing, no close head shots, warm up/hydrate.'),
(4, 'Football II: tactics, formations and officiating', '["4", "Football II: tactics, formations and officiating", "Explain formations, attacking/defending principles and referee signals", "Tactical small-sided games; officiating practice", "Footballs, cones, bibs, whistle, flags"]'::jsonb, '- **Week 4 — Football II:** Formations, width/depth, pressing/covering awareness, set pieces, referee/assistant signals. Activities: Tactical games, officiating. Resources: Balls.', 'TOPIC: Football — tactics, formations and officiating

Meaning: A formation is the arrangement of players by position, e.g. 4-4-2 (four defenders, four midfielders, two forwards, plus goalkeeper). Tactics are team plans for attacking, defending and transitions.

Attacking and defending principles:
1. Attacking principles: width (stretch defence), depth (support ahead/behind ball), penetration (pass/run beyond defenders), mobility and improvisation within team shape.
2. Defending principles: pressure on ball carrier, cover behind the presser, balance across the pitch, compactness and delaying attack until support recovers.
3. Transition is the moment possession changes: attack quickly before defence resets, or recover shape immediately after losing ball.
4. Set pieces (corners, free kicks, throw-ins) are planned restarts: delivery, runs, marking (player/zone awareness) and second-ball positions are agreed before the kick.

Formations and roles:
1. 4-4-2 gives balanced lines and two forwards; 4-3-3 gives wide forwards and midfield triangle; 3-5-2 uses wing-backs for width — numbers describe shape without ball and change in possession.
2. Goalkeeper, defenders, midfielders and forwards have attacking and defending duties; modern full-backs/wing-backs join attacks and recover.
3. Captain communicates, organises and speaks respectfully to referee for the team; substitutes warm up and enter only with referee permission at stoppages.
4. Small-sided games develop decisions: scanning before receiving, first touch away from pressure, pass-and-move support angles.

Officiating and laws stepped up:
1. Referee controls match, time, fouls/misconduct and restarts; assistant referees judge offside, ball in/out and fouls near them, signalling with flags.
2. Offside awareness: a player is in offside position if in opponents'' half and nearer opponents'' goal than ball and second-last opponent when ball is played by teammate, and is penalised only when involved in active play — goal kicks, throw-ins and corners have no offside offence directly.
3. Direct free-kick offences include kicking, tripping, pushing, holding and deliberate handball (goalkeeper in own area excepted); penalty kick if by defender in own penalty area.
4. Advantage lets play continue after a foul if fouled team benefits; yellow card cautions, red card sends off — dissent and violent conduct are misconduct.

Safety and fair play:
1. Checked pitch/goals (secured, no sharp edges), correct footwear/shin protection as directed, no jewellery, water/shade and warm-up/cool-down.
2. Tackling must play ball fairly without endangering opponent; school rule: no tackles from behind or studs-up challenges or heading practice with heavy/wet balls at this level — follow current school/federation heading guidance.
3. Head injury/concussion signs mean immediate removal and medical assessment; never return same day without qualified clearance.
4. Respect referee, opponents and spectators; win/lose without abuse, fighting or pitch invasion.

**Labelled diagram (draw and label):** A pitch with one team in 4-4-2: GK, four DEFENDERS, four MIDFIELDERS, two FORWARDS labelled, arrows showing WIDTH to wings and DEPTH support, opponents'' goal at top, referee and two assistant referees.

| Formation | Strength | Watch out for |
|---|---|---|
| 4-4-2 | Balanced lines, two forwards | Midfield outnumbered centrally |
| 4-3-3 | Wide attack, midfield triangle | Lone forward isolated if support late |
| 3-5-2 | Extra midfielder, two forwards | Space behind wing-backs |

Summary: Football tactics use width, depth, penetration, pressure, cover and compactness within formations such as 4-4-2, officiated by referee/assistants applying offside, foul, advantage and card laws safely.

Practice:
1. Explain 4-4-2.
2. State two attacking and two defending principles.
3. When is offside penalised?
4. State three football safety rules.

Answers:
1. Goalkeeper plus four defenders, four midfielders, two forwards.
2. Attack any two: width, depth, penetration, mobility. Defence any two: pressure, cover, balance, compactness, delay.
3. When player in offside position at teammate''s pass becomes involved in active play (exceptions: goal kick, throw-in, corner directly).
4. Any three: checked/secured goals, shin protection, no jewellery, fair tackling, concussion removal, warm up/hydrate.'),
(5, 'Orienteering and outdoor leadership', '["5", "Orienteering and outdoor leadership", "Read a simple map/compass, plan a safe route and lead a group", "School-grounds orienteering course", "Simple maps, compasses if available, markers"]'::jsonb, '- **Week 5 — Orienteering:** Map symbols, compass points, route choice, group leadership, outdoor safety. Activities: School-grounds course.', 'TOPIC: Orienteering and outdoor leadership

Meaning: Orienteering is navigating to checkpoints in order using a map and compass, choosing the best route. Outdoor leadership is planning and guiding a group activity safely outdoors.

Map and compass skills:
1. A map is a scaled plan view: symbols, colours, scale, north arrow and legend/key explain features; orient the map so map north matches ground north before moving.
2. Compass points: cardinal N, E, S, W and intercardinal NE, SE, SW, NW; a bearing is direction measured in degrees clockwise from north (awareness).
3. Route choice weighs distance, terrain, obstacles, safety and clear attack points (obvious features near checkpoint); shortest line is not always fastest or safest.
4. Pacing/thumbing the map (keeping thumb at current position) and checking features passed prevent drifting off route; relocate from a known feature if lost — never wander.

Leadership and group safety:
1. Leader plans route, timing, equipment, water/food, clothing/footwear, weather check, communication and emergency/exit points before starting.
2. Group rules: stay together/buddy system, headcounts at checkpoints, agreed stop signal, nobody enters water, climbs, crosses roads or leaves boundary without adult direction.
3. Risk assessment identifies hazards (traffic, water, heat, insects, uneven ground), who might be harmed and controls (route choice, supervision, kit, first aid).
4. Leave no trace: carry litter out, respect crops/animals/property, close gates as found, keep noise considerate.

School-grounds course and evaluation:
1. Checkpoints are visited in order, proof recorded by punch/code/answer at each control; accuracy and safety count before speed.
2. Adaptations include shorter courses, paired navigation, large-print maps and seated map tasks so all students can lead a leg.
3. Evaluate route decisions, teamwork, timing and safety incidents/near misses; update risk assessment for next activity.
4. Sun/heat care: hats, sunscreen where available/policy allows, shade rests, water; lightning means stop outdoor activity and move to safe shelter as directed by adults.

**Labelled diagram (draw and label):** A simple school map: NORTH ARROW, START, checkpoints 1–4 in order, buildings, field, trees, path, water tank as ATTACK POINT near checkpoint 3, boundary line, legend box, dashed chosen ROUTE avoiding water/roads/hazards.

| Skill | How it is done | Safety check |
|---|---|---|
| Orient map | Map north to ground north | Recheck at each checkpoint |
| Route choice | Compare distance/terrain/features | Avoid water/roads/hazards |
| Headcount | Count at start/checkpoints/finish | Buddy system, stop signal |
| Relocation | Return to known feature | Never wander or split alone |

Summary: Orienteering navigates checkpoints by oriented map, compass points and safe route choice; leadership plans risk, kit, headcounts, communication and leave-no-trace conduct.

Practice:
1. Define orienteering and attack point.
2. List cardinal and intercardinal compass points.
3. Why is shortest route not always best?
4. State three outdoor group-safety rules.

Answers:
1. Navigating checkpoints in order by map/compass; attack point is obvious feature near checkpoint used to approach it.
2. N, E, S, W; NE, SE, SW, NW.
3. Terrain, obstacles, hazards or unclear features may make it slower/unsafe.
4. Any three: stay together/buddies, headcounts, boundaries, adult direction for water/roads, weather/lightning stop, water/hats, first aid/communication.'),
(6, 'Sports injuries, recovery and inclusive sport', '["6", "Sports injuries, recovery and inclusive sport", "Prevent/recognise common injuries, apply RICE awareness and explain inclusive/Paralympic sport", "Injury-scenario practice; inclusive game adaptation", "First-aid kit, cold packs, posters"]'::jsonb, '- **Week 6 — Injuries/inclusive sport:** Sprains/strains, RICE, concussion awareness, rehabilitation, disability/inclusive sport. Activities: Scenarios, adapted game. Resources: First-aid kit.', 'TOPIC: Sports injuries, recovery and inclusive sport

Meaning: A sports injury is damage to body tissues during activity, such as sprain (ligament), strain (muscle/tendon), bruise, fracture or concussion. Inclusive sport adapts activity so people of different abilities participate meaningfully together.

Prevention and recognition:
1. Prevention: warm up/cool down, progressive training, correct technique/footwear/surfaces, protective equipment, hydration, rest/sleep and reporting pain early.
2. Sprain/strain signs: pain, swelling, bruising, reduced movement/strength; fracture signs include severe pain, deformity, inability to move/bear weight — immobilise and seek urgent medical help, do not straighten.
3. Concussion is a brain injury from blow/jolt: headache, dizziness, confusion, nausea, balance/vision problems or ''not feeling right'' mean immediate removal, adult/medical assessment and no same-day return without qualified clearance.
4. Heat illness: heavy sweating, weakness, nausea, headache or confusion in heat means stop, shade, cool and sip water, seek medical help urgently if vomiting, confusion, fainting or hot/dry skin.

RICE and recovery awareness:
1. RICE for many soft-tissue injuries: Rest the part, Ice/cold pack with barrier for short periods as directed by adult/first aider, Compression bandage if trained and not too tight, Elevation above heart level where possible.
2. Avoid heat, vigorous massage, alcohol-based rubs and returning to play through pain during first 24–48 hours; seek medical care for severe swelling, numbness, deformity, joint instability or no improvement.
3. Rehabilitation restores movement, strength, balance and sport skills gradually under qualified guidance; return-to-play needs pain-free function and medical/coach clearance.
4. Medication, injections and manipulations are for qualified medical professionals only — students never diagnose, prescribe or treat beyond trained first aid and referral.

Inclusive and Paralympic sport:
1. Inclusion adapts space, task, equipment and people (STEP awareness): smaller court, seated version, audible/larger ball, mixed-ability teams and varied roles.
2. Paralympic sport is elite competition for athletes with eligible impairments, with classification grouping athletes fairly by functional impact; examples include wheelchair basketball, para athletics and goalball (for visual impairment).
3. Respectful language follows the person''s own language preference and asks about access needs; never mock disability, imitate impairments for fun or assume inability.
4. School sport should provide accessible facilities/routes, adapted kit and leadership/officiating/coaching roles for all students.

**Labelled diagram (draw and label):** Four RICE panels: REST (athlete seated, injured ankle supported), ICE (cold pack with cloth barrier), COMPRESSION (bandage, toes checked for colour/feeling), ELEVATION (leg raised on cushions above heart level), plus red-flag box.

| Injury | Tissue/cause | First response |
|---|---|---|
| Sprain | Ligament stretched/torn | Stop, RICE, assess/refer |
| Strain | Muscle/tendon overstretched | Stop, RICE, assess/refer |
| Fracture | Broken bone | Immobilise, urgent medical help |
| Concussion | Brain jolt/blow | Remove, medical assessment, no same-day return |
| Heat illness | Overheating/dehydration | Stop, shade, cool, sip water, urgent help if severe |

Summary: Injuries are prevented by preparation and progression, recognised by signs, treated within first-aid limits (RICE, immobilise, remove for concussion) and rehabilitated gradually; inclusive sport adapts activity for all abilities.

Practice:
1. Distinguish sprain from strain.
2. Expand RICE and state one caution for ice/compression.
3. What must happen after suspected concussion?
4. Give two ways to adapt a game inclusively.

Answers:
1. Sprain injures ligament; strain injures muscle/tendon.
2. Rest, Ice, Compression, Elevation; ice with barrier/short periods, compression not too tight/check toes.
3. Immediate removal, adult/medical assessment, no same-day return without qualified clearance.
4. Any two: change space, task, equipment or grouping/roles.'),
(7, 'Community and environmental health', '["7", "Community and environmental health", "Explain sanitation, safe water/food, pollution control and health agencies", "School environment audit; agency chart", "Audit checklist, posters/charts"]'::jsonb, '- **Week 7 — Community/environmental health:** Sanitation, water, food hygiene, waste/pollution, PHC/NCDC/WHO awareness. Activities: Environment audit. Resources: Checklist, charts.', 'TOPIC: Community and environmental health

Meaning: Community health is the health of a whole population and services that protect it. Environmental health controls surroundings — water, sanitation, food, waste, air and housing — to prevent disease.

Water, sanitation and hygiene stepped up:
1. Safe water is protected from faecal contamination, stored in clean covered containers with tap/ladle (no dipping hands/cups), and treated by approved methods where safety is doubtful — boiling/filtration/chlorination only as directed by health guidance.
2. Sanitation separates excreta from people, food and water: use latrines/toilets properly, keep them clean, wash hands with soap after toilet, before food and after waste/animal contact.
3. Waste management: segregate where facilities exist, cover bins, compost suitable organics, dispose of sharps/medical waste through approved routes; never burn plastics or dump waste in drains/streams.
4. Vector control removes mosquito breeding water, uses nets/screens where provided, covers food/water and keeps surroundings drained/clean — insecticide use is adult/health-worker directed only.

Food safety, pollution and housing:
1. Food hygiene: clean hands/surfaces, separate raw/cooked foods, cook thoroughly, keep hot foods hot/cold foods cold, use safe water and reject swollen tins, mouldy or foul-smelling food.
2. Air pollution sources include smoke, dust, vehicle/industrial emissions and indoor cooking smoke; controls include ventilation, cleaner fuels/stoves where available, no indoor smoking and tree planting/green spaces.
3. Noise, overcrowding, poor lighting/ventilation and unsafe housing affect sleep, learning, respiratory health and injury risk; report hazards to school/community authorities.
4. Climate/heat health: shade, water, rest, light clothing and checking on older people/children during heatwaves; floodwater is contaminated — avoid wading/playing in it and wash after contact.

Health agencies and community action:
1. Primary Health Care (PHC) is first-contact, preventive and basic curative care in the community: immunisation, maternal/child health, health education and referral.
2. Nigeria Centre for Disease Control and Prevention (NCDC) coordinates disease surveillance/outbreak response nationally; state/local health authorities and environmental health officers inspect food premises, water and sanitation.
3. World Health Organization (WHO) sets global health guidance, supports countries and coordinates international disease response; UNICEF supports child health, water and sanitation programmes.
4. Community action includes clean-up exercises with gloves/tools and adult supervision, health talks, school health clubs and reporting blocked drains, broken pipes or refuse heaps — students never handle medical waste, chemicals or deep drains.

**Labelled diagram (draw and label):** A healthy school/community scene: protected covered WATER tank with tap, clean TOILETS with handwash station, covered labelled BINS, drained compound without standing water, food stall with covered food and handwash, trees.

| Hazard | Disease/risk | Control |
|---|---|---|
| Contaminated water/hands | Diarrhoea, cholera, typhoid awareness | Safe storage, treatment, handwashing |
| Standing water | Mosquito breeding, malaria | Drain/cover, nets/screens |
| Uncovered food/waste | Flies, food poisoning | Cover food/bins, clean surroundings |
| Smoke/indoor cooking | Respiratory illness | Ventilation, cleaner fuel, no smoking |
| Floodwater | Infection, injury | Avoid contact, wash, report |

Summary: Community/environmental health protects water, sanitation, food, waste, air and housing, delivered through PHC, NCDC/state authorities, WHO/UNICEF support and safe community action.

Practice:
1. State three safe-water storage rules.
2. Why must waste be kept from drains/streams?
3. Distinguish PHC from NCDC roles.
4. State three food-hygiene rules.

Answers:
1. Any three: clean covered container, tap/ladle no dipping, protected source, approved treatment if doubtful, clean hands.
2. It contaminates water, blocks drainage/flooding and spreads disease/vectors.
3. PHC gives first-contact preventive/basic care locally; NCDC coordinates national surveillance/outbreak response.
4. Any three: clean hands/surfaces, separate raw/cooked, cook thoroughly, safe temperatures, safe water, reject spoiled food.'),
(8, 'Adolescent health, substance-use prevention and health services', '["8", "Adolescent health, substance-use prevention and health services", "Explain reproductive-health facts, refusal skills and how to use health services", "Support-route mapping; refusal role-play (per policy)", "Posters, support-route cards"]'::jsonb, '- **Week 8 — Adolescent health/services:** Reproductive-health facts, consent, HIV/STI prevention stepped up, substance refusal, consumer health/services. Activities: Support mapping.', 'TOPIC: Adolescent health and health services

Meaning: Adolescent health covers physical, mental, social and reproductive wellbeing during puberty and teenage years. Health services are organised care — preventive, curative and referral — provided by qualified workers.

Reproductive and sexual health facts:
1. Puberty brings growth, body hair, voice change, breast development, menstruation and sperm production at different rates; variation in timing is normal, and hygiene, nutrition, sleep and exercise support healthy development.
2. Menstrual health needs clean absorbent materials changed regularly, handwashing, safe disposal and pain management advice from trusted adult/health worker; severe pain, very heavy bleeding or missed periods with illness need medical care.
3. Pregnancy occurs through sexual intercourse when sperm fertilises an ovum; abstinence is the only completely certain way to prevent pregnancy and sexually transmitted infections (STIs), and contraception/pregnancy advice belongs with qualified health workers and trusted adults under school policy.
4. HIV is a virus that weakens immunity; it spreads through specific body fluids/sharing sharp instruments and from mother to child without treatment, not by hugging, sharing food, toilets or mosquito bites. Testing/treatment is confidential through health services; people living with HIV deserve respect, not stigma.
5. Consent means freely given, informed agreement that can be withdrawn; pressure, threats, gifts-for-sex, alcohol/drugs or authority imbalance invalidate consent. Any sexual touching/coercion by an adult or older person must be reported to a trusted adult/school authority immediately.

Substance-use prevention stepped up:
1. Substances misused include alcohol, tobacco/vaping products, cannabis, tramadol/codeine misuse and inhalants; effects include addiction, organ/brain damage, accidents, violence, poor learning and legal consequences.
2. Refusal skills: say no clearly, give a reason/exit line, suggest alternative activity, leave with a friend and tell a trusted adult if pressured or offered substances.
3. Never taste unknown drinks/food, accept medicines from peers, or share needles/sharp instruments; prescribed medicine is taken only as directed for the person prescribed.
4. Help routes include parents/guardians, school counsellor/nurse, PHC/hospital and approved addiction services; seeking help early is strength, not shame.

Consumer health and using services:
1. Consumer health means choosing safe products/services: check labels, expiry dates, registration marks where applicable, ingredients/allergens and instructions; reject expired, unlabelled or miracle-cure products.
2. Quackery is fraudulent medical practice: secret cures, guaranteed results, no qualifications, payment before diagnosis and discouraging hospital care are warning signs.
3. Use services in order: PHC/school clinic for first care, referral to hospital/specialist when needed, emergency number 112 (confirm local numbers) for life-threatening emergencies.
4. Health insurance awareness (e.g. national/state schemes) pools contributions so care is paid partly/fully by scheme rules; families confirm enrolment/benefits with scheme offices, never pay strangers for cards.

**Labelled diagram (draw and label):** A support-route flowchart: CONCERN/ILLNESS → TRUSTED ADULT / SCHOOL NURSE → PHC / SCHOOL CLINIC → REFERRAL HOSPITAL if needed, side box EMERGENCY — CALL 112 (confirm local number), plus refusal-skills bubble.

| Need | First route | Warning sign to escalate |
|---|---|---|
| Illness/injury | Trusted adult, school nurse, PHC | Severe pain, bleeding, fainting, breathing difficulty |
| Menstrual/reproductive concern | Trusted adult/health worker | Severe pain/heavy bleeding, coercion/abuse |
| Substance pressure | Refuse, leave, tell trusted adult | Threats, dealing in school, overdose signs |
| Suspect medicine/product | Do not use; ask pharmacist/health worker | Expired/unlabelled/miracle claims |

Summary: Adolescent health combines puberty/menstrual care, factual pregnancy/STI/HIV prevention, consent and reporting, substance refusal, and wise use of PHC/referral/emergency services without quackery.

Practice:
1. State two ways HIV is not spread.
2. Define consent and state what invalidates it.
3. Give three refusal-skill steps.
4. Name three quackery warning signs.

Answers:
1. Any two: hugging, sharing food, toilets, mosquito bites, casual contact.
2. Freely given informed agreement, withdrawable; pressure/threats/gifts-for-sex/intoxication/authority imbalance invalidate it.
3. Clear no, reason/exit line, alternative activity, leave with friend, tell trusted adult (any three).
4. Any three: secret/miracle cure, guaranteed results, no qualifications, pay before diagnosis, discourages hospital care.'),
(9, 'BECE revision: all areas', '["9", "BECE revision: all areas", "Revise JSS 1–3 fitness, athletics, games, health and safety with timed answers", "Revision stations; timed short answers", "Revision cards, equipment, first-aid kit"]'::jsonb, '- **Week 9 — BECE revision:** JSS 1–3 areas, key terms, diagrams, practical readiness, timed answers. No new topic.', 'TOPIC: BECE revision — Physical and Health Education

Meaning: Revision is organised re-learning of earlier work for recall and application under examination conditions. BECE revision covers fitness, athletics, games, gymnastics/movement, health and safety from JSS 1–3.

Area revision map:
1. Fitness/training: components, FITT, training methods, physiology, fitness testing, warm-up/cool-down, overtraining and recovery.
2. Athletics/games: track/field events, officiating, football, volleyball, basketball, racket games, handball, traditional games, gymnastics and orienteering — skills, positions, scoring, rules/fouls and safety for each.
3. Health: personal/environmental/community health, communicable/non-communicable diseases, nutrition, body systems, adolescence/reproductive health, mental health, substance prevention and health services.
4. Safety/first aid: road/fire/water safety, emergency response order, RICE, concussion/heat illness, choking/CPR awareness within training, injury prevention and inclusive sport.

Diagram and practical readiness:
1. Drill labelled diagrams: heart-rate graph, track/officiating plan, handball/football formations, orienteering map, RICE panels, healthy-environment scene and support-route flowchart.
2. Rule questions need exact numbers where taught (players, scoring, steps/seconds, restarts) plus foul and restart consequence.
3. Practical readiness: kit/footwear, warm-up, technique demonstration, officiating signals, first-aid scenario order and adapted/inclusive roles — safety and fair play are assessed.
4. Health answers use factual, non-stigmatising language and name correct help routes; never diagnose or prescribe in answers.

Answer technique for revision:
1. Define precisely with example; distinguish point-by-point; explain with reasons/steps; scenario questions apply rules/first aid in order.
2. Calculation awareness: heart-rate/recovery comparison, race timing/places, fitness-test improvement and score recording must show working/units.
3. Timed practice with error log: rule confused, diagram label missed, first-aid step out of order — revise log daily in final week.
4. Confirm real BECE format/timing/materials with school/state authority; revision technique transfers across formats.

**Labelled diagram (draw and label):** A revision wheel with five segments — FITNESS, ATHLETICS/GAMES, HEALTH, SAFETY/FIRST AID, INCLUSIVE SPORT — each listing three key terms, centre BECE PHE, outer ring DEFINITIONS · RULES · DIAGRAMS · SAFETY.

| Area | Must-know terms | Drill |
|---|---|---|
| Fitness | FITT, aerobic, valid/reliable test | Heart-rate graph |
| Athletics/games | Formation, offside, goal area, heats | Track/court diagrams, scoring |
| Health | PHC, NCDC, consent, vector | Support-route flowchart |
| Safety | RICE, concussion, emergency order | Scenario steps in order |

Summary: BECE revision revisits JSS 1–3 fitness, athletics, games, health and safety through definitions, exact rules, diagrams, practical readiness and timed answers. No new topic is introduced.

Practice:
1. Distinguish aerobic/anaerobic exercise and sprain/strain.
2. State handball holding rule and football offside condition.
3. Expand RICE and state concussion action.
4. A runner''s pulse falls from 150 to 110 beats/min in one minute of recovery. Calculate the fall and state what faster recovery generally indicates.

Answers:
1. Aerobic sustained with oxygen, anaerobic short/intense; sprain ligament, strain muscle/tendon.
2. Up to three steps/three seconds holding ball; offside penalised when player in offside position at teammate''s pass becomes involved in active play.
3. Rest, Ice, Compression, Elevation; remove immediately, medical assessment, no same-day return without qualified clearance.
4. Fall = 40 beats/min; generally improving aerobic fitness/recovery (teaching example).'),
(10, 'Mock BECE-style examination and exam techniques', '["10", "Mock BECE-style examination and exam techniques", "Sit an original mock under timed conditions and review against marking guide", "Timed mock (objective + theory + practical)", "Mock paper, answer paper, directed equipment"]'::jsonb, '- **Week 10 — Mock examination:** Original objective, theory and practical tasks, marking guide, exam techniques. No new topic.', 'TOPIC: Mock examination — Physical and Health Education

Meaning: A mock examination is a timed practice paper in examination style. The paper below is original and past-question-style; it is not a BECE past paper and does not predict BECE questions.

Examination techniques:
1. Read instructions first: sections, questions to answer, timing, practical requirements and permitted materials; confirm real BECE format with school/state authority.
2. Budget time by marks: objective quickly, theory planned with points, practical planned with warm-up/technique/safety sequence.
3. Command words: define (precise meaning + example), distinguish (point-by-point), explain (reasons/steps), describe (ordered account), discuss (balanced points + conclusion).
4. Scenario answers act in order: danger, adult help, emergency call, first aid within training, hand over; rule scenarios name offence, restart and sanction.
5. Practical safety is unchanged under examination: warm-up, kit, checked surfaces/equipment, medical plans, water/shade, stop rules and fair play.

Paper structure for this mock:
1. Section A: 20 objective questions, one correct option (A–D) each (suggested 1 mark each, 20 minutes).
2. Section B: theory — answer three structured questions (suggested 10 marks each, 45 minutes).
3. Section C: practical — complete one directed task (suggested 20 marks, 45 minutes) with safety assessed. Suggested timings/marks are for school mock use, not BECE claims.
4. Review with marking guide and error log; re-answer one weak question and re-draw one missed diagram.

**Labelled diagram (draw and label):** An answer-planning frame: centre COMMAND WORD, branches DEFINITION, POINTS/RULES, DIAGRAM/EXAMPLE, CONCLUSION/CHECK, clock labelled TIME BY MARKS.

| Section | Task | Technique |
|---|---|---|
| A Objective | 20 questions | Eliminate wrong options, keep moving |
| B Theory | Answer 3 | Plan points, exact rules/numbers, diagram where useful |
| C Practical | 1 directed task | Warm up, technique, safety, fair play, cool down |
| Review | Marking guide/error log | Correct and re-answer weak area |

Summary: The mock rehearses objective speed, structured theory, practical safety/technique and presentation under time, followed by marking-guide review. No new topic is introduced.

Practice:
Section A — Objective (choose A, B, C or D):
1. Sustained exercise using oxygen is A. aerobic B. anaerobic C. isometric only D. passive.
2. A valid fitness test A. ranks classmates B. is always maximal C. measures what it claims D. needs no warm-up.
3. Persistent tiredness and falling performance may indicate A. overtraining B. peak fitness C. dehydration only D. flexibility.
4. Sprint phases end with A. start B. acceleration C. maximum speed D. finish.
5. Officials who decide finishing order are A. marshals B. recorders C. starters D. finish judges.
6. In handball, holding the ball allows up to A. three steps/three seconds B. five steps C. ten seconds D. unlimited steps.
7. Only this handball player may stand in goal area A. pivot B. wing C. goalkeeper D. centre.
8. Football formation 4-4-2 has A. four forwards B. no goalkeeper C. four defenders/four midfielders/two forwards D. eleven defenders.
9. Offside is penalised when player A. is merely in position B. becomes involved in active play C. takes goal kick D. receives throw-in directly.
10. Orienteering checkpoints are visited A. in any order B. by vehicle C. without map D. in set order by map/compass.
11. A sprain injures A. muscle B. ligament C. bone only D. skin only.
12. RICE ''E'' means A. elevation B. exercise C. eating D. examination.
13. Suspected concussion requires A. play on B. immediate removal/medical assessment C. cold drink only D. extra training.
14. Goalball is designed for athletes with A. visual impairment B. hearing loss only C. no impairment D. broken bones.
15. Safe water storage uses A. open bucket/hand dipping B. clean covered container with tap/ladle C. fuel container D. uncovered pot.
16. PHC means A. Public Hospital Centre B. Private Health Company C. Primary Health Care D. Physical Health Course.
17. HIV is NOT spread by A. sharing needles B. specific body fluids C. untreated mother-to-child D. hugging/sharing food.
18. Consent is invalidated by A. free agreement B. pressure/threats C. clear communication D. right to withdraw.
19. Quackery warning sign is A. qualified staff B. referral system C. secret miracle cure D. labelled medicine.
20. Before practical activity students must A. wear jewellery B. skip water C. hide medical conditions D. warm up/check surface.

Section B — Theory (answer three):
1. (a) Distinguish aerobic/anaerobic exercise. (b) Explain valid, reliable, standardised fitness testing. (c) State three overtraining signs and prevention.
2. (a) List sprint phases. (b) Explain middle-distance pacing/positioning. (c) Name four meet officials with duties.
3. (a) State handball holding rule and goal-area rule. (b) Explain football 4-3-3 and two defending principles. (c) State three games safety rules.
4. (a) Expand RICE with cautions. (b) Describe concussion action. (c) Give three inclusive adaptations.
5. (a) State three safe-water/sanitation controls. (b) Distinguish PHC/NCDC. (c) Give three substance-refusal steps.

Section C — Practical (complete one as directed):
1. Demonstrate warm-up, one athletics/game skill with correct technique, officiating signal/decision and cool-down, stating safety checks.
2. First-aid scenario: respond to sprained ankle or suspected concussion in correct order within training, stating referral decision.

Answers:
Section A key: 1 A, 2 C, 3 A, 4 D, 5 D, 6 A, 7 C, 8 C, 9 B, 10 D, 11 B, 12 A, 13 B, 14 A, 15 B, 16 C, 17 D, 18 B, 19 C, 20 D.
Section B marking guide: 1(a) Sustained oxygen vs short/intense examples. (b) Measures claim, repeats fairly, identical conditions. (c) Any three signs; gradual progression/rest/sleep/nutrition. 2(a) Reaction/start, acceleration, maximum speed, finish. (b) Controlled pace, avoid boxed in, timed kick. (c) Any four officials/duties. 3(a) Three steps/three seconds; only goalkeeper in goal area. (b) GK + 4 defenders/3 midfielders/3 forwards; any two defending principles. (c) Any three safety rules. 4(a) Rest/Ice/Compression/Elevation with barrier/not-too-tight cautions. (b) Remove, medical assessment, no same-day return without clearance. (c) Space/task/equipment/grouping adaptations. 5(a) Any three: safe storage/treatment, handwashing, latrine use/cleanliness, covered bins, drain standing water, cover food. (b) Local first-contact care vs national surveillance/outbreak coordination. (c) Clear no, exit line/alternative, leave, tell trusted adult.
Section C marking guide: preparation/warm-up, technique or first-aid order, safety/fair play or referral, communication/officiating, cool-down/evaluation.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'business-studies', 'Business Studies', 'business', 6, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC topic list.** Re-check titles, order and ceilings against the live NERDC portal and approved state scheme before printing; do not label this \"the NERDC scheme\" until seen.\n2. **Placement varies by state scheme.** Some schemes place final accounts, bank reconciliation or taxation in Third Term, and some BECE ceilings stop at the trial balance; Weeks 5–6 then serve as senior-secondary preparation. Move whole weeks, not parts, to match a state scheme.\n3. **Regulators/tax bodies named at awareness level only** (e.g. CAC, tax authorities, CBN). Confirm names, functions and rates before printing; no rate here is current law.\n4. **Money figures are teaching figures**, chosen round for JSS3 arithmetic. They are not market prices, bank rates, tax rates or registration fees and must not be quoted as current.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Weeks 9–10 introduce no new topic: Week 9 is BECE revision and integration across JSS1–JSS3, Week 10 is a mock examination in past-question style with original questions, answers and examination techniques."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Business plan and location', '["1", "Business plan and location", "Feasibility, parts of a plan, location factors", "Plan contents; location choice"]'::jsonb, '- **Week 1 — Business plan and location:** Meaning and uses of a business plan; feasibility study; contents of a simple plan; factors affecting location of a business; site choice for retail, manufacturing and services.', 'TOPIC: Business plan and location of a business

Meaning: A business plan is a written document that describes a proposed business — what it will sell, to whom, how it will operate, what it will cost to start and run, and how much profit it expects. JSS1 introduced the entrepreneur and forms of business organisation; the plan is where those ideas are tested on paper before money is spent. A feasibility study comes first: it investigates whether the idea can work at all — is there demand, can supplies be obtained, are the expected costs and prices realistic, and is the location suitable? Only an idea that passes feasibility deserves a full plan.


Contents of a simple business plan:
| Part | What it answers |
|---|---|
| Executive summary | What is the business, in one page? |
| Business description | Name, form of organisation, location, products/services |
| Market analysis | Who are the customers? Who are the competitors? (JSS2 marketing) |
| Marketing plan | Product, price, place, promotion — the 4Ps applied |
| Operations plan | Premises, equipment, suppliers, staff needed |
| Financial plan | Start-up costs, sources of finance, expected income and expenses, break-even (Week 4) |
| Risk and conclusion | What could go wrong, and why the business should still succeed |

Location of a business: Location is where the business is sited. A good location can make an average business succeed; a poor one can kill a good idea. Factors affecting location:
1. **Nearness to raw materials** — heavy/perishable inputs pull factories to supply (cement near limestone).
2. **Nearness to market** — retailers/services and perishable goods (bread) locate near buyers.
3. **Transport and communication** — good roads/ports/network cut distribution cost.
4. **Labour supply** — skilled workers at affordable wages.
5. **Power and water** — reliability, or cost of private provision.
6. **Cost of land and rent** — dearer sites must be justified by extra sales.
7. **Government policy** — industrial estates, incentives, restrictions.
8. **Competition and clustering** — some trades cluster where choice is widest; others spread out.

Worked example — comparing two sites:
A tailor expects monthly sales of ₦600,000 in a busy market shop with rent ₦80,000, or ₦450,000 in a quiet street shop with rent ₦30,000. Other monthly costs are ₦350,000 in both.
1. Market shop profit = ₦600,000 − ₦350,000 − ₦80,000 = **₦170,000**.
2. Street shop profit = ₦450,000 − ₦350,000 − ₦30,000 = **₦70,000**.
The dearer site is better here because extra sales (₦150,000) exceed extra rent (₦50,000). Location decisions compare total profit, not rent alone. (Teaching figures only.)

Summary: A feasibility study tests whether an idea can work; a business plan then describes the business, its market, operations and finances, and serves the owner and any lender. Location balances raw materials, market, transport, labour, power, rent, government policy and competition — judged by expected profit, not by rent alone.

Practice:
1. Define a business plan and a feasibility study, and state which comes first.
2. List six contents of a simple business plan.
3. State five factors affecting the location of a manufacturing business.
4. A shop expects sales of ₦500,000 with rent ₦60,000, or sales of ₦380,000 with rent ₦20,000; other costs ₦300,000 either way. Which site gives more profit, and by how much?
5. Why do some traders cluster in the same market instead of spreading out?

Answers:
1. Business plan: written description of a proposed business, its market, operations and expected finances. Feasibility study: prior investigation of whether the idea can work. Feasibility comes first.
2. Any six: executive summary, business description, market analysis, marketing plan, operations plan, financial plan, risk/conclusion.
3. Any five: nearness to raw materials, market, transport/communication, labour, power/water, land/rent cost, government policy, competition.
4. Busy site: ₦500,000 − ₦300,000 − ₦60,000 = ₦140,000. Quiet site: ₦380,000 − ₦300,000 − ₦20,000 = ₦60,000. Busy site better by ₦80,000.
5. Clustering attracts more customers to one place because choice is widest there; each trader benefits from the crowd the others draw.'),
(2, 'Business finance and working capital', '["2", "Business finance and working capital", "Capital types, sources of finance, working capital", "Internal/external finance; current assets/liabilities"]'::jsonb, '- **Week 2 — Business finance and working capital:** Meaning and types of capital; internal and external sources of finance; short-, medium- and long-term finance; working capital = current assets − current liabilities; cash-flow danger signs.', 'TOPIC: Sources of business finance and working capital

Meaning: Business finance is the money a business needs to start and to keep running. Capital is the wealth invested in the business. Two kinds must be distinguished: **fixed capital** is tied up in long-lasting assets (land, buildings, machinery, vehicles), while **working capital** (circulating capital) finances day-to-day operations — stock, wages, transport, and credit given to customers. A business can own valuable machines yet fail because it has no cash to buy stock or pay wages; that is a working-capital failure, and it is one of the commonest causes of small-business collapse.

Working capital calculation:
Working capital = Current assets − Current liabilities.
Current assets turn into cash within a year: stock, debtors (customers who owe), cash and bank balances. Current liabilities must be paid within a year: creditors (suppliers owed), short-term loans, unpaid bills. Positive working capital means short-term debts can be met; negative working capital is a danger sign.

Worked example — working capital:
A trader has stock ₦420,000, debtors ₦130,000 and cash/bank ₦90,000. She owes creditors ₦210,000 and a short-term loan of ₦140,000.
1. Current assets = ₦420,000 + ₦130,000 + ₦90,000 = ₦640,000.
2. Current liabilities = ₦210,000 + ₦140,000 = ₦350,000.
3. Working capital = ₦640,000 − ₦350,000 = **₦290,000** (positive — healthy at this level).

Sources of finance:
| Source | Type | Notes |
|---|---|---|
| Owner''s savings / retained profit | Internal | No interest, no repayment; limited amount |
| Sale of unused assets | Internal | One-off; cannot be repeated often |
| Family and friends | External, informal | Flexible but can strain relationships |
| Co-operative societies / thrift (ajo/esusu) | External | JSS1 co-operatives; disciplined saving and loans |
| Bank loans and overdrafts | External | JSS2 banking; interest charged; security often required |
| Trade credit | External, short-term | Suppliers allow payment later; free if paid on time |
| Hire purchase / leasing | External, medium-term | Use equipment while paying in instalments |
| Shares and debentures | External, long-term | Companies only (JSS1); shares = ownership, debentures = long-term loans |
| Government grants/agency loans | External | For priority sectors; conditions attached |


Matching finance to purpose: long-term assets need long-term finance; daily stock/wages need short-term finance. Financing a building with a recallable overdraft is dangerous.

Summary: Fixed capital buys lasting assets; working capital (current assets minus current liabilities) keeps the business running daily, and its shortage kills profitable businesses. Finance is internal or external, short-, medium- or long-term, and must be matched to the life of what it buys.

Practice:
1. Distinguish between fixed capital and working capital, with one example each.
2. Current assets are ₦780,000 and current liabilities ₦510,000. Find working capital and comment.
3. List four external sources of finance for a sole proprietor.
4. Why should a business not buy a delivery van with a bank overdraft?
5. Give two cash-flow danger signs in a small business.

Answers:
1. Fixed: long-lasting assets, e.g. machinery. Working: day-to-day funds, e.g. stock and wages money.
2. ₦780,000 − ₦510,000 = ₦270,000 positive — short-term debts can be met.
3. Any four: family/friends, co-operative/thrift, bank loan/overdraft, trade credit, hire purchase/leasing, government agency loans.
4. An overdraft is short-term and repayable on demand; the van earns over years, so recall of the overdraft could force its sale. Match long-term assets with long-term finance.
5. Any two: profitable sales but no cash (uncollected debtors), unsold stock accumulating, creditors pressing while debtors delay, spending tax/customer deposits on daily costs.'),
(3, 'Production and specialisation', '["3", "Production and specialisation", "Types of production, division of labour, scale", "Production classification; specialisation merits/demerits"]'::jsonb, '- **Week 3 — Production and specialisation:** Primary, secondary and tertiary production; direct and indirect production; division of labour and specialisation — merits and demerits; internal and external economies of scale in outline.', 'TOPIC: Types of production, division of labour and specialisation

Meaning: Production is the creation of goods and services that satisfy human wants. JSS1 studied the factors of production (land, labour, capital, entrepreneur); this week classifies production itself and the way work is divided. **Direct production** is producing for one''s own consumption (a family farming mainly to eat). **Indirect production** is producing for exchange — making goods to sell and buy other things; almost all modern business is indirect production.

Types (stages) of production:
| Stage | Activity | Nigerian examples |
|---|---|---|
| Primary | Extracting/growing from nature | Farming, fishing, mining, quarrying, forestry |
| Secondary | Manufacturing and construction — changing raw materials into finished/semi-finished goods | Flour milling, cement making, tailoring, building |
| Tertiary | Services that support production and distribution | Banking, transport, insurance, retailing, teaching |

Division of labour and specialisation: Division of labour means splitting a production process into separate tasks, each done by a different worker or department. Specialisation is the wider idea: a worker, firm or country concentrates on what it does best. A shoe factory divides cutting, stitching, soling and finishing; Nigeria specialises relatively in crude oil and cocoa while importing machinery.

Merits of division of labour/specialisation:
1. Workers become faster and more skilful at one repeated task; output per worker rises.
2. Less time is wasted changing tools and tasks.
3. Machines can be designed for single operations, raising quality and speed.
4. Training is quicker and cheaper for one task than for a whole trade.
5. Unit cost falls, so prices can fall and living standards rise.

Demerits:
1. Work becomes monotonous and boring, reducing job satisfaction and care.
2. A worker skilled in only one task is vulnerable if that task disappears (unemployment risk).
3. Interdependence: if one stage stops (strike, machine breakdown), the whole line stops.
4. Loss of craftsmanship — no worker makes a complete product or feels pride in it.
5. For countries, over-specialisation on one export (e.g. crude oil) leaves the economy exposed when its price falls.


Worked example — specialisation and output:
One tailor working alone completes 2 garments a day. Five tailors dividing tasks (measuring/cutting, sewing, buttonholes, ironing, finishing) complete 16 garments a day.
1. Working alone, five tailors would make 5 × 2 = 10 garments.
2. With division of labour they make 16 — a gain of 6 garments, i.e. output rises by 6 ÷ 10 × 100 = **60%**, with the same five workers.

Summary: Production is primary (extraction), secondary (manufacturing/construction) or tertiary (services), and mostly indirect in a modern economy. Division of labour and specialisation raise output and cut unit cost but bring monotony, interdependence and vulnerability; growth brings economies of scale until diseconomies set in.

Practice:
1. Classify: (a) rice farming, (b) rice milling, (c) rice transport and retailing, (d) house building.
2. Distinguish between direct and indirect production.
3. State four merits and three demerits of division of labour.
4. Four workers alone make 3 chairs each daily; dividing tasks they make 18 chairs daily. Find the percentage increase in output.
5. Distinguish between internal and external economies of scale, with one example each.

Answers:
1. (a) Primary; (b) secondary; (c) tertiary; (d) secondary (construction).
2. Direct: producing for own consumption. Indirect: producing for exchange/sale.
3. Merits any four from notes; demerits any three from notes.
4. Alone: 4 × 3 = 12. Increase = 18 − 12 = 6; 6 ÷ 12 × 100 = 50% increase.
5. Internal: from firm''s own size, e.g. bulk-buying discount. External: from industry growth, e.g. skilled labour pool nearby.'),
(4, 'Costs, revenue and break-even', '["4", "Costs, revenue and break-even", "Fixed/variable costs, contribution, break-even point", "Break-even calculation and interpretation"]'::jsonb, '- **Week 4 — Costs, revenue and break-even:** Fixed, variable and total cost; total revenue; contribution per unit; break-even point in units and value; margin of safety; reading a simple break-even chart.', 'TOPIC: Costs, revenue and break-even analysis

Meaning: Every business in the financial plan (Week 1) must answer one question: how much must we sell before we stop losing money? Break-even analysis answers it. **Fixed costs** do not change with output in the short run — rent, salaries, insurance, loan interest. **Variable costs** change with each unit produced/sold — raw materials, packaging, piece-rate wages, transport per delivery. Total cost = fixed costs + variable costs. Total revenue = selling price × quantity sold. Profit = total revenue − total cost; a negative result is a loss.

Contribution: Contribution per unit = selling price − variable cost per unit. It is called contribution because each unit sold contributes that amount first towards paying fixed costs, and after fixed costs are covered, towards profit.

Break-even point (BEP):
BEP (units) = Fixed costs ÷ Contribution per unit.
At the BEP, total revenue = total cost: no profit, no loss. Sales above it make profit; below it, loss. The **margin of safety** is how far actual sales exceed break-even sales — the cushion before losses begin.

Worked example — break-even:
A pure-water producer has fixed costs of ₦180,000 per month. Each bag sells for ₦250; variable cost per bag is ₦160.
1. Contribution per bag = ₦250 − ₦160 = ₦90.
2. BEP = ₦180,000 ÷ ₦90 = **2,000 bags per month**.
3. Check: revenue at 2,000 bags = 2,000 × ₦250 = ₦500,000. Total cost = ₦180,000 + (2,000 × ₦160) = ₦180,000 + ₦320,000 = ₦500,000. Revenue = cost ✓.
4. If she sells 2,600 bags: profit = (2,600 − 2,000) × ₦90 = 600 × ₦90 = **₦54,000**. Margin of safety = 600 bags.
5. If she sells only 1,500 bags: loss = (2,000 − 1,500) × ₦90 = 500 × ₦90 = **₦45,000 loss**.


Summary: Fixed costs stand still, variable costs move with output, and contribution (price minus variable cost) pays fixed costs first. Break-even units = fixed costs ÷ contribution; beyond it each extra unit adds its contribution to profit, and the margin of safety measures the cushion.

Practice:
1. Classify as fixed or variable: (a) shop rent, (b) flour per loaf, (c) manager''s salary, (d) packaging per item.
2. Fixed costs ₦240,000; price ₦800; variable cost ₦500. Find contribution and break-even units.
3. Using question 2, find profit at 1,100 units and loss at 600 units.
4. Define margin of safety.
5. A buyer offers ₦550 per unit for a bulk order when variable cost is ₦500 and normal price ₦800. Using contribution, explain whether the order can still help the business.

Answers:
1. (a) Fixed; (b) variable; (c) fixed; (d) variable.
2. Contribution = ₦800 − ₦500 = ₦300. BEP = ₦240,000 ÷ ₦300 = 800 units.
3. Profit at 1,100 = (1,100 − 800) × ₦300 = ₦90,000. Loss at 600 = (800 − 600) × ₦300 = ₦60,000.
4. Excess of actual (or budgeted) sales over break-even sales.
5. Contribution = ₦550 − ₦500 = ₦50 per unit, still positive: if fixed costs are already covered by normal sales and spare capacity exists, each bulk unit adds ₦50 to profit, though it must not displace full-price sales.'),
(5, 'Simple final accounts', '["5", "Simple final accounts", "Trading account, profit and loss account, balance sheet", "Gross/net profit; balance-sheet totals"]'::jsonb, '- **Week 5 — Simple final accounts:** Trading account and gross profit; profit and loss account and net profit; balance sheet — assets, liabilities and capital; the accounting equation; simple adjustments in outline (closing stock, drawings).', 'TOPIC: Trading account, profit and loss account and balance sheet

Meaning: JSS1 recorded transactions in journals and the cash book; JSS2 posted them to ledger accounts and proved the books with a trial balance. Final accounts are the year-end statements prepared from that trial balance to show two things: how much profit was made, and what the business owns and owes. There are three parts: the **trading account** (gross profit), the **profit and loss account** (net profit), and the **balance sheet** (financial position).

Trading account: It compares sales with the cost of goods sold.
Cost of goods sold = Opening stock + Purchases (+ carriage inwards) − Closing stock.
Gross profit = Sales − Cost of goods sold.
Closing stock is goods unsold at year-end, counted physically (stock-taking, Week 7) and valued at cost (strictly, the lower of cost and net realisable value); it is subtracted because it was bought but not yet sold, so its cost does not belong to this year''s sales. It becomes next year''s opening stock.

Profit and loss account: Gross profit plus other income (e.g. discount received, commission received) minus expenses (rent, wages, transport, insurance, discount allowed) gives **net profit**. If expenses exceed gross profit and other income, the result is a net loss.

Balance sheet: A statement — not an account — of assets, liabilities and capital at a date. It rests on the accounting equation:
Assets = Capital + Liabilities.
**Fixed assets** last over a year (land, buildings, machinery, vehicles). **Current assets** and **current liabilities** were defined in Week 2. **Capital** is the owner''s stake: opening capital + net profit − drawings (money/goods the owner took out for personal use). Long-term liabilities (loans repayable after more than a year) sit between capital and current liabilities.

Worked example — final accounts of a trader (one year):
Sales ₦2,400,000; opening stock ₦300,000; purchases ₦1,500,000; closing stock ₦400,000; rent ₦240,000; wages ₦360,000; transport ₦120,000; discount received ₦20,000. Opening capital ₦1,000,000; drawings ₦180,000; fixed assets ₦800,000; debtors ₦150,000; cash/bank ₦270,000; creditors ₦200,000; long-term loan ₦300,000.
1. Cost of goods sold = ₦300,000 + ₦1,500,000 − ₦400,000 = ₦1,400,000.
2. Gross profit = ₦2,400,000 − ₦1,400,000 = **₦1,000,000**.
3. Net profit = ₦1,000,000 + ₦20,000 − (₦240,000 + ₦360,000 + ₦120,000) = ₦1,020,000 − ₦720,000 = **₦300,000**.
4. Closing capital = ₦1,000,000 + ₦300,000 − ₦180,000 = **₦1,120,000**.
5. Balance sheet check: Assets = fixed ₦800,000 + closing stock ₦400,000 + debtors ₦150,000 + cash/bank ₦270,000 = ₦1,620,000. Capital + liabilities = ₦1,120,000 + ₦300,000 (loan) + ₦200,000 (creditors) = ₦1,620,000 ✓. Both sides agree; if they did not, an error or missing figure would be signalled, as with a disagreeing trial balance (JSS2).

Summary: The trading account finds gross profit (sales minus cost of goods sold, adjusting for opening and closing stock); the profit and loss account finds net profit after expenses and other income; the balance sheet states assets = capital + liabilities at a date, with capital updated for profit and drawings. Both sides must agree.

Practice:
1. Sales ₦900,000; opening stock ₦120,000; purchases ₦560,000; closing stock ₦180,000. Find cost of goods sold and gross profit.
2. Gross profit ₦400,000; expenses: rent ₦90,000, wages ₦150,000, insurance ₦30,000; discount received ₦10,000. Find net profit.
3. Opening capital ₦600,000; net profit ₦140,000; drawings ₦90,000. Find closing capital.
4. Assets: equipment ₦500,000, stock ₦200,000, debtors ₦80,000, bank ₦70,000. Liabilities: loan ₦250,000, creditors ₦100,000. Find capital using the accounting equation.
5. Why is closing stock subtracted in the trading account but shown as an asset in the balance sheet?

Answers:
1. Cost of goods sold = ₦120,000 + ₦560,000 − ₦180,000 = ₦500,000. Gross profit = ₦900,000 − ₦500,000 = ₦400,000.
2. Net profit = ₦400,000 + ₦10,000 − (₦90,000 + ₦150,000 + ₦30,000) = ₦410,000 − ₦270,000 = ₦140,000.
3. ₦600,000 + ₦140,000 − ₦90,000 = ₦650,000.
4. Total assets = ₦850,000. Capital = ₦850,000 − (₦250,000 + ₦100,000) = ₦500,000.
5. It was bought but not sold, so its cost is removed from this year''s cost of goods sold; the business still owns it, so it is a current asset at year-end (and next year''s opening stock).'),
(6, 'Three-column cash book and bank reconciliation', '["6", "Three-column cash book and bank reconciliation", "Discount columns, contra entries, reconciliation statement", "Adjusted cash book; reconciled balance"]'::jsonb, '- **Week 6 — Three-column cash book and bank reconciliation:** Cash, bank and discount columns; contra entries; discount allowed and discount received; causes of difference between cash book and bank statement; simple reconciliation statement.', 'TOPIC: Three-column cash book and bank reconciliation statement

Meaning: The JSS1 simple cash book had one money column; JSS2 added petty cash. The **three-column cash book** has cash, bank and discount columns on each side, recording all cash and bank transactions plus cash discounts. **Discount allowed** is given to customers who pay promptly (an expense); **discount received** is earned from suppliers by paying promptly (income). Discount columns are totalled only — never balanced — and their totals are posted to discount allowed/received accounts in the ledger.

Contra entries: cash paid into bank or withdrawn for office use affects both cash and bank columns; mark "C", do not post elsewhere.

Bank reconciliation: The bank column balance should match the bank statement, but usually differs because of timing and bank charges. Causes of difference:
1. **Unpresented cheques** — cheques issued and recorded in the cash book but not yet presented to the bank for payment.
2. **Uncredited cheques/lodgements** — cheques paid in and recorded but not yet credited by the bank.
3. **Bank charges and interest** — deducted/added by the bank, unknown until the statement arrives.
4. **Direct debits/standing orders** — payments the bank made on instruction (e.g. insurance premium) not yet recorded in the cash book.
5. **Direct credits** — customers paying straight into the bank account, not yet recorded.
6. **Errors** — by the business or, rarely, the bank.
Items 3–5 must first be entered in the cash book (updating it); items 1–2 then explain the remaining difference in the reconciliation statement.

Worked example — bank reconciliation:
Cash book bank balance (debit) ₦185,000. Bank statement balance ₦210,000. Unpresented cheques ₦40,000. Uncredited lodgements ₦25,000. Bank charges ₦6,000 and a direct credit from a customer ₦16,000 appear on the statement but not in the cash book.
1. Update cash book: ₦185,000 − ₦6,000 (charges) + ₦16,000 (direct credit) = ₦195,000 adjusted cash book balance.
2. Reconcile: adjusted cash book ₦195,000 + unpresented cheques ₦40,000 − uncredited lodgements ₦25,000 = **₦210,000** = bank statement balance ✓.
Logic check: unpresented cheques have reduced the cash book but not yet the statement, so add them back; uncredited lodgements have increased the cash book but not yet the statement, so subtract them.


Summary: The three-column cash book records cash, bank and discounts, with contra entries for cash–bank transfers and discount totals posted to the ledger. Bank reconciliation first updates the cash book for charges, direct debits and direct credits, then explains the remaining difference by unpresented cheques and uncredited lodgements.

Practice:
1. Distinguish between discount allowed and discount received, and state where each total is posted.
2. What is a contra entry? Give two examples.
3. List four causes of difference between cash book and bank statement balances.
4. Adjusted cash book balance ₦96,000; unpresented cheques ₦18,000; uncredited lodgements ₦9,000. Find the bank statement balance.
5. Cash book balance ₦72,000 before updating; bank charges ₦3,500; standing order ₦12,000; direct credit ₦20,000. Find the adjusted cash book balance.

Answers:
1. Allowed: given to customers for prompt payment — expense, debit side total posted to discount allowed account. Received: earned from suppliers — income, credit side total posted to discount received account.
2. Entry affecting both cash and bank columns of the cash book, marked C, not posted elsewhere. Examples: cash paid into bank; cash withdrawn from bank for office use.
3. Any four: unpresented cheques, uncredited lodgements, bank charges/interest, direct debits/standing orders, direct credits, errors.
4. ₦96,000 + ₦18,000 − ₦9,000 = ₦105,000.
5. ₦72,000 − ₦3,500 − ₦12,000 + ₦20,000 = ₦76,500.'),
(7, 'Purchasing and stock control', '["7", "Purchasing and stock control", "Purchasing procedure, stock levels, stock records", "Reorder level; stock valuation in outline"]'::jsonb, '- **Week 7 — Purchasing and stock control:** Purchasing department functions and procedure; documents in purchasing; maximum, minimum and reorder stock levels; stock records and stock-taking; overstocking and understocking.', 'TOPIC: Purchasing procedure and stock (inventory) control

Meaning: Purchasing is obtaining the right goods, in the right quantity and quality, at the right price, from the right supplier, at the right time. In a large business a purchasing department does this; in a small business the owner does. Poor purchasing — wrong goods, inflated prices, late delivery — destroys profit before selling even begins, because gross profit (Week 5) is decided as much by buying price as by selling price.

Purchasing procedure:
1. **Requisition:** the department/store that needs goods raises a purchase requisition.
2. **Enquiry and quotation:** suppliers are asked for prices and terms; quotations are compared (price, quality, delivery time, credit terms).
3. **Purchase order:** the chosen supplier receives an official order stating goods, quantity, price and delivery date.
4. **Delivery and inspection:** goods arrive with a delivery note; quantity and quality are checked against the order before signing.
5. **Invoice and payment:** the supplier''s invoice (JSS1 source documents) is checked against order and delivery note — the three-way match — then paid, earning discount received (Week 6) if paid promptly.
Stock control: Stock (inventory) is goods held for sale or production. Holding too much ties up working capital (Week 2), risks damage, theft and obsolescence; holding too little loses sales and stops production. Three control levels balance the risk:
- **Maximum level:** highest quantity to hold — above it, overstocking.
- **Minimum level:** lowest quantity before danger — a buffer against late delivery.
- **Reorder level:** quantity at which a new order must be placed, so fresh stock arrives before the minimum is breached. Reorder level = maximum daily usage × maximum delivery time (in days).

Worked example — reorder level:
A shop sells up to 40 cartons of noodles daily; suppliers take at most 5 days to deliver. Minimum level is set at 60 cartons; maximum level at 400 cartons.
1. Reorder level = 40 × 5 = **200 cartons**: when stock falls to 200, order immediately; even at maximum usage during the longest delivery, 200 cartons last exactly 5 days.
2. If current stock is 350 cartons, the largest order without exceeding maximum level is 400 − 350 = **50 cartons** (allowing for stock that will be sold meanwhile in real practice).
Bin cards/store ledgers track receipts, issues and balances; stock-taking counts physical stock, agrees it with records and supplies closing stock for final accounts (Week 5). Issue first-in-first-out (FIFO) so old stock does not expire — for medicines/perishables, first-expired-first-out (FEFO) where batch expiry dates differ.

Summary: Purchasing follows requisition, quotation, order, delivery/inspection and invoice/payment, with a three-way document match before paying. Stock control sets maximum, minimum and reorder levels (reorder = maximum usage × maximum delivery time), keeps bin-card records, issues FIFO, and proves stock by stock-taking.

Practice:
1. List the five steps of the purchasing procedure in order.
2. What is the three-way match, and why does it matter?
3. Maximum usage 25 units daily, maximum delivery time 6 days. Find the reorder level.
4. State three dangers of overstocking and two of understocking.
5. Why is FIFO important for a pharmacy or food store?

Answers:
1. Requisition; enquiry/quotation; purchase order; delivery and inspection; invoice and payment.
2. Checking invoice against purchase order and delivery note before payment — ensures the business pays only for goods ordered and actually received, at the agreed price.
3. 25 × 6 = 150 units.
4. Overstocking any three: capital tied up, storage cost, damage/theft, obsolescence/expiry, insurance cost. Understocking any two: lost sales, production stoppage, emergency buying at high prices, loss of customer goodwill.
5. Oldest stock is sold first, so items do not expire unsold on the shelf; waste and the danger of selling expired goods are reduced.'),
(8, 'Taxation, registration and e-business', '["8", "Taxation, registration and e-business", "Types of tax, CAC registration in outline, online trade", "Direct/indirect tax; e-business merits/risks"]'::jsonb, '- **Week 8 — Taxation, registration and e-business:** Meaning and purposes of taxation; direct and indirect taxes; principles of a good tax in outline; business-name/company registration in outline; e-business — forms, merits, risks and safety.', 'TOPIC: Taxation, business registration and electronic business

Taxation: Tax is a compulsory payment to government, without direct return, used to fund public services — roads, schools, hospitals, security. **Direct taxes** are paid directly by the person/business on income or profit: personal income tax (including PAYE — pay as you earn, deducted from salaries), company income tax on company profits. **Indirect taxes** are paid through spending: value added tax (VAT) added to prices of goods/services, customs duty on imports (JSS2 foreign trade), excise duty on certain locally made goods. Indirect taxes are collected by sellers/importers and remitted to government; the final consumer bears them in the price.
Worked example — VAT in outline (teaching rate only):
Using a teaching VAT rate of 10%: a trader sells goods priced ₦50,000 before tax.
1. VAT charged = 10% × ₦50,000 = ₦5,000. Customer pays ₦55,000.
2. The trader had bought the goods for ₦35,000 before tax, paying VAT of ₦3,500 to her supplier.
3. She remits to government only the difference: ₦5,000 − ₦3,500 = **₦1,500**, which is 10% of the value she added (₦50,000 − ₦35,000 = ₦15,000; 10% = ₦1,500 ✓). That is why it is called value *added* tax — each stage pays tax only on the value it adds, and the final consumer bears the whole ₦5,000. (Rate is a teaching figure, not a current rate.)

Registration (outline): trading under a name other than the owner''s requires business-name registration; a company is incorporated as a separate legal person (JSS1). In Nigeria this is with the Corporate Affairs Commission (CAC), increasingly online. Registration gives legal identity, a protected name, business bank accounts and credibility, plus duties: annual returns, tax registration, proper records.

E-business is buying, selling and servicing through internet/mobile networks — online shops, marketplaces, social-media selling, transfer payments. Merits: wider market, lower premises costs, 24-hour selling, automatic records. Risks: fraud, fake sellers, payment scams, delivery failure, data theft. Consumer protection, honest description, stock control, records and tax duties apply online as offline.

Summary: Direct taxes fall on income/profit, indirect taxes on spending, with VAT charged only on value added at each stage. Registration with the CAC gives legal identity and duties. E-business widens markets and cuts some costs but carries fraud and data risks; all earlier principles — records, stock, honesty, tax — still apply.

Practice:
1. Define tax and state three uses of tax revenue.
2. Classify as direct or indirect: (a) PAYE, (b) VAT, (c) customs duty, (d) company income tax.
3. Using a teaching VAT rate of 10%, goods bought for ₦80,000 before tax are sold for ₦110,000 before tax. Find VAT charged to the customer and VAT remitted by the trader.
4. State four benefits of registering a business name or company.
5. Give three merits and three risks of e-business.

Answers:
1. Compulsory payment to government without direct return. Uses any three: roads, schools, hospitals, security, water/power infrastructure.
2. (a) Direct; (b) indirect; (c) indirect; (d) direct.
3. VAT charged = 10% × ₦110,000 = ₦11,000 (customer pays ₦121,000). VAT paid on purchases = 10% × ₦80,000 = ₦8,000. Remitted = ₦11,000 − ₦8,000 = ₦3,000 (10% of ₦30,000 value added ✓).
4. Any four: legal identity, protected name, business bank account, contracts in business name, credibility with customers/suppliers/lenders, separate legal personality for companies.
5. Merits any three and risks any three from notes.'),
(9, 'BECE revision and integration', '["9", "BECE revision and integration", "JSS1–JSS3 strands linked; mixed worked questions", "Whole-course consolidation"]'::jsonb, '- **Week 9 — BECE revision and integration:** No new topic. The JSS1–JSS3 course as one story — production to profit — with linked definitions, tables and calculations across all three years.', 'TOPIC: BECE revision — the JSS1–JSS3 course as one story

The integrated story:
1. **Starting (JSS1, JSS3 Weeks 1–2):** An entrepreneur with an idea tests feasibility, writes a business plan, chooses a form of organisation (sole proprietor, partnership, company, co-operative) and a location, and raises finance — fixed capital for assets, working capital for daily running.
2. **Producing (JSS1 factors; JSS3 Week 3):** Land, labour, capital and enterprise combine in primary, secondary or tertiary production, organised by division of labour and specialisation, with costs watched through break-even analysis (JSS3 Week 4).
3. **Trading (JSS2):** Goods move through wholesale and retail distribution; marketing (4Ps) finds and persuades customers; consumer protection keeps trade honest; aids to trade — banking, insurance, transport, communication, warehousing, advertising — support every step; home trade may grow into foreign trade with imports, exports and balance-of-trade effects.
4. **Recording (JSS1–JSS3):** Source documents feed journals and cash books (simple, petty, three-column); postings build ledger accounts; the trial balance proves arithmetical agreement; bank reconciliation proves the bank balance; final accounts turn records into gross profit, net profit and a balance sheet; purchasing and stock control protect the goods those records describe.
5. **Obligations (JSS1 ethics; JSS3 Week 8):** Honesty and fair play, registration, taxation and — increasingly — e-business rules complete the picture of a lawful, modern business.

Linked calculations to master (one of each type):
1. **Working capital (JSS3):** current assets ₦520,000 − current liabilities ₦340,000 = ₦180,000.
2. **Break-even (JSS3):** fixed costs ₦150,000; price ₦1,000; variable cost ₦700; contribution ₦300; BEP = ₦150,000 ÷ ₦300 = 500 units.
3. **Gross profit (JSS3):** sales ₦1,200,000; opening stock ₦200,000; purchases ₦800,000; closing stock ₦250,000; cost of goods sold = ₦750,000; gross profit = ₦450,000.
4. **Reorder level (JSS3):** maximum usage 30 daily × maximum delivery 4 days = 120 units.

Common BECE traps across the course:
1. Commerce = trade + aids to trade; trade alone is only buying and selling.
2. Balance of trade = exports − imports; insurance indemnity pays actual loss, not automatically the sum insured (life assurance excepted).
3. A trial balance that agrees does not prove no errors (omission, compensating errors hide).
4. Profit is not cash; working capital, not fixed assets, pays wages.
5. Contribution uses variable cost only; break-even divides fixed costs by contribution, never by price.
6. Closing stock: subtract in trading account, add as current asset in balance sheet.
7. Discount allowed is an expense; discount received is income — never reverse them.
8. VAT is remitted only on value added; the consumer bears the full tax.

Summary: One story runs through three years — plan and finance a business, produce with specialisation, trade with the aids to trade, record everything from source document to balance sheet, and meet legal and tax obligations. BECE rewards candidates who can move along that story and calculate accurately at each step.

Practice (integrated):
1. A trader''s current assets are ₦460,000 and current liabilities ₦290,000. Find working capital, and state one decision it affects.
2. Fixed costs ₦90,000; price ₦600; variable cost ₦420. Find break-even units and profit at 700 units.
3. Sales ₦750,000; opening stock ₦90,000; purchases ₦480,000; closing stock ₦120,000; expenses ₦180,000. Find gross profit and net profit (no other income).
4. Explain, in three linked sentences, how banking, insurance and transport each aid a cocoa exporter.
5. State two differences between a sole proprietorship and a company, and one reason a growing business might change from one to the other.

Answers:
1. ₦460,000 − ₦290,000 = ₦170,000. Affects e.g. ability to buy stock/pay creditors on time (any sensible decision).
2. Contribution = ₦180. BEP = ₦90,000 ÷ ₦180 = 500 units. Profit at 700 = 200 × ₦180 = ₦36,000.
3. Cost of goods sold = ₦90,000 + ₦480,000 − ₦120,000 = ₦450,000. Gross profit = ₦300,000. Net profit = ₦300,000 − ₦180,000 = ₦120,000.
4. Banking: receives export payment and provides finance/foreign exchange. Insurance: covers marine/fire risks to the cocoa in transit/store. Transport: moves cocoa from farm/warehouse to port and ship. (Any three correct linked points.)
5. Differences any two: separate legal personality, limited liability, number of owners, capital-raising by shares, continuity. Reason: need for more capital/limited liability as it grows (any sensible reason).'),
(10, 'Mock examination', '["10", "Mock examination", "Original past-question-style paper, answers, techniques", "Timed BECE rehearsal"]'::jsonb, '- **Week 10 — Mock examination:** No new topic. Original past-question-style objective and theory paper under timed conditions, full answers/marking points, and examination techniques.', 'TOPIC: Mock BECE — original past-question-style practice and examination techniques

Examination techniques:
1. **Read instructions first:** questions to answer, time, answer-sheet rules.
2. **Budget time** by marks; leave checking time.
3. **Answer as asked:** "list" = points, "explain" = developed points, "calculate" = working shown.
4. **Show working:** method marks survive a slipped final figure; state units and label profit/loss, surplus/deficit.
5. **Objective:** eliminate wrong options, watch "NOT/EXCEPT", never leave blanks.
6. **Theory:** definition first, one point per line with brief development/example.
7. **Check:** totals agree, figures copied correctly, all required questions attempted.

Mock paper — Section A: Objective (choose the correct option)
1. A feasibility study is carried out to (a) register a business (b) test whether a business idea can work (c) calculate tax (d) appoint managers.
2. Working capital equals (a) fixed assets − liabilities (b) current assets − current liabilities (c) sales − purchases (d) capital + profit.
3. Rice milling is an example of (a) primary production (b) secondary production (c) tertiary production (d) direct production.
4. Fixed costs ₦120,000; contribution per unit ₦400. Break-even output is (a) 200 units (b) 300 units (c) 400 units (d) 480 units.
5. Closing stock appears in the balance sheet as (a) fixed asset (b) current liability (c) current asset (d) capital.
6. Discount received is (a) an expense (b) income (c) a liability (d) drawings.
7. Reorder level is calculated as (a) minimum usage × minimum delivery time (b) maximum usage × maximum delivery time (c) maximum stock − minimum stock (d) average usage × price.
8. Which of these is an indirect tax? (a) PAYE (b) company income tax (c) value added tax (d) personal income tax.
9. Commerce is best defined as (a) buying and selling only (b) trade plus aids to trade (c) production of goods (d) foreign trade only.
10. An unpresented cheque is one that (a) the bank has paid (b) is recorded in the cash book but not yet presented to the bank (c) has bounced (d) was never issued.

Section B: Theory (answer all)
1. (a) List five contents of a business plan. (b) State five factors affecting business location.
2. A producer''s fixed costs are ₦200,000 monthly. Selling price is ₦1,500 per unit; variable cost is ₦1,100 per unit. (a) Find contribution per unit and break-even output. (b) Find profit if 700 units are sold. (c) Define margin of safety.
3. Sales ₦1,800,000; opening stock ₦250,000; purchases ₦1,100,000; closing stock ₦350,000; rent ₦200,000; wages ₦300,000; discount received ₦15,000. (a) Calculate cost of goods sold and gross profit. (b) Calculate net profit.
4. (a) State four causes of difference between cash book and bank statement balances. (b) Adjusted cash book balance is ₦140,000; unpresented cheques ₦22,000; uncredited lodgements ₦12,000. Find the bank statement balance.
5. (a) Distinguish between direct and indirect taxes, with two examples each. (b) State three merits and two risks of e-business.

Answers — Section A:
1. (b). 2. (b). 3. (b). 4. (b) ₦120,000 ÷ ₦400 = 300 units. 5. (c). 6. (b). 7. (b). 8. (c). 9. (b). 10. (b).

Answers — Section B (marking points):
1. (a) Any five: executive summary, business description, market analysis, marketing plan, operations plan, financial plan, risk/conclusion. (b) Any five: raw materials, market, transport/communication, labour, power/water, rent/land cost, government policy, competition/clustering.
2. (a) Contribution = ₦1,500 − ₦1,100 = ₦400. BEP = ₦200,000 ÷ ₦400 = 500 units. (b) Profit = (700 − 500) × ₦400 = ₦80,000. (c) Excess of actual sales over break-even sales.
3. (a) Cost of goods sold = ₦250,000 + ₦1,100,000 − ₦350,000 = ₦1,000,000. Gross profit = ₦1,800,000 − ₦1,000,000 = ₦800,000. (b) Net profit = ₦800,000 + ₦15,000 − (₦200,000 + ₦300,000) = ₦315,000.
4. (a) Any four: unpresented cheques, uncredited lodgements, bank charges/interest, direct debits/standing orders, direct credits, errors. (b) ₦140,000 + ₦22,000 − ₦12,000 = ₦150,000.
5. (a) Direct: paid directly on income/profit — PAYE/personal income tax, company income tax. Indirect: paid through spending — VAT, customs duty (excise duty also acceptable). (b) Merits any three: wider market, lower premises costs, 24-hour selling, price comparison, automatic records. Risks any two: fraud/fake sellers, payment scams, delivery failure, data theft.

Summary: The mock rehearses the real examination: objective accuracy, theory points clearly listed, calculations with working and units, and time discipline. Review every lost mark against Weeks 1–9 and the JSS1–JSS2 sources, then repeat the paper type — not the same questions — until the techniques are automatic.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'business-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'citizenship-social-values', 'Citizenship and Social Values', 'social', 7, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Subject name:** official BEC name at JSS is Social and Citizenship Studies, not Citizenship and Social Values; also verify the senior-secondary title used in the alignment note. Confirm timetable/report-card/state-scheme name and align the cover before printing.\n2. **Pacing is an MOA scaffold, not a verified NERDC topic list.** Official NERDC JSS topic documents were not directly extractable in this run; older Civic/Social Studies schemes place constitutional history, local government, parties and foreign policy across JSS2/JSS3 differently. Re-check titles, order and ceilings against the live NERDC portal and approved state scheme before printing.\n3. **Constitutional/institutional detail is kept at JSS3 level:** structure, functions and landmark dates are taught; current office-holders, party matters and pending amendments are deliberately excluded so the source does not date or take partisan positions. Confirm agency names/functions before printing.\n4. **Sensitive topics** (corruption, elections, conflict, migration, climate) are taught as civic knowledge, prevention and peaceful conduct. No student is asked to disclose personal/family experiences, political preferences or family voting intentions.\n5. **Numbers** (population, budget-style examples) are teaching figures, chosen round; they are not current statistics and must not be quoted as such.\n6. Term assumption: 10 teaching weeks; midterm/examination weeks sit outside these 10. Weeks 9–10 introduce no new topic: Week 9 is BECE revision/integration, Week 10 a mock in past-question style with original questions, answers and examination techniques."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Constitutional development in Nigeria', '["1", "Constitutional development in Nigeria", "Colonial constitutions to 1999; features and turning points", "Sequence, features, significance"]'::jsonb, '- **Week 1 — Constitutional development in Nigeria:** Meaning/purposes of a constitution revisited at depth; Clifford (1922), Richards (1946), Macpherson (1951), Lyttleton (1954), Independence (1960), Republican (1963), 1979, 1989 (unimplemented in full), 1999 constitutions; military interruptions; supremacy and amendment in outline.', 'TOPIC: From colonial constitutions to the 1999 Constitution

Meaning: A constitution is the supreme law of a country: it creates government institutions, shares power among them, protects citizens'' rights, and states how it may be amended (JSS1 constitution/rule of law; JSS2 federalism). Nigeria''s present constitution did not appear at once; it developed through colonial, independence, military and democratic stages. BECE asks for sequence, key features and significance — learn the story, not only dates.

Landmarks:
| Constitution | Key features/significance |
|---|---|
| Clifford, 1922 | First constitution with elected representatives (limited franchise) in Lagos/Calabar; Legislative Council |
| Richards, 1946 | Regional councils (North, West, East); moved Nigeria towards federal structure |
| Macpherson, 1951 | Greater Nigerian participation; central legislature with regional houses; ministerial system began |
| Lyttleton, 1954 | Firmly federal: regions with own governments; Lagos separated as federal capital territory |
| Independence, 1960 | Nigeria independent 1 October 1960; parliamentary system; Queen represented by Governor-General |
| Republican, 1963 | Nigeria a republic; President as head of state replacing Governor-General; parliamentary system retained |
| 1979 | After military rule (1966–1979): presidential system, federal character principle, fundamental rights, local government recognised |
| 1989 | Prepared for Third Republic; largely not fully operated before military annulment/interruption |
| 1999 | Current constitution (as amended): presidential federal republic, three tiers, fundamental rights (Chapter IV), separation of powers |

Military interruptions: Coups in 1966 (January and July), 1975, 1983, 1985 and 1993 suspended parts of constitutions and ruled by decree. Lessons drawn in civic education: constitutional government protects rights and succession by election; military rule concentrates power and weakens accountability (Week 8). Democracy returned in 1999 and has continued through successive elections — the longest unbroken democratic period in Nigeria''s history.

Supremacy and amendment (outline): Section 1 of the 1999 Constitution makes it supreme: any law inconsistent with it is void to the extent of inconsistency. Amendment requires special majorities in the National Assembly and approval by state Houses of Assembly (Section 9 in outline) — deliberately harder than ordinary law-making (JSS2), so the constitution is stable but not unchangeable. Fundamental rights (life, dignity, liberty, fair hearing, expression, association, movement, freedom from discrimination) are enforceable in court (JSS2 human rights; Week 3 judiciary).

Worked example — answering a sequence question: "Arrange: Republican, Clifford, 1999, Lyttleton, Independence." Method: anchor earliest (Clifford 1922) and latest (1999), then order the middle by date: Lyttleton 1954 → Independence 1960 → Republican 1963. Answer: Clifford → Lyttleton → Independence → Republican → 1999. Always give years beside names; examiners award the order, and years prove it.

Summary: Nigeria moved from colonial councils (1922–1954) through independence and republic (1960–1963), military interruptions, implemented presidential constitutions (1979, 1999; 1989 designed but truncated), to today''s supreme, amendable-by-special-majority constitution protecting fundamental rights.

Practice:
1. Define a constitution and state three purposes.
2. Arrange in order with years: 1979, Richards, Independence, Macpherson, 1999.
3. State two features each of the Lyttleton and 1979 constitutions.
4. What does constitutional supremacy mean?
5. Give two civic lessons from periods of military rule.

Answers:
1. Supreme law creating institutions, sharing power, protecting rights (any three purposes: structure government, limit power, protect rights, provide amendment/succession rules, express national values).
2. Richards 1946 → Macpherson 1951 → Independence 1960 → 1979 → 1999.
3. Lyttleton: firmly federal regions; Lagos federal capital territory. 1979: presidential system; federal character; fundamental rights; local government recognised (any two).
4. Constitution overrides every other law; inconsistent laws are void to that extent.
5. Any two: concentrated power weakens rights/accountability; succession by force destabilises; decrees bypass representation; democratic continuity protects rights.'),
(2, 'Local government and traditional institutions', '["2", "Local government and traditional institutions", "Third tier, functions, finance, traditional rulers", "LGA functions; roles and limits"]'::jsonb, '- **Week 2 — Local government and traditional institutions:** Local government as third tier; structure (chairman, councillors, departments); functions and revenue sources; problems of local government; traditional institutions — roles in culture, dispute settlement, mobilisation, and constitutional limits.', 'TOPIC: The third tier of government and traditional rulers

Meaning: JSS2 federalism shared power between federal and state governments. The **local government area (LGA)** is the third tier, closest to the people, bringing government to grassroots communities. The 1999 Constitution lists 774 LGAs and assigns them functions in the Fourth Schedule (awareness level). Traditional institutions — emirs, obas, obis, chiefs and councils — predate colonial rule and still shape community life alongside elected government.

Structure and functions: An LGA is headed by an elected **chairman** with **councillors** representing wards as its legislative arm, and departments (works, health, education, agriculture, finance) staffed by local government employees. Functions include: primary health care centres and primary education (participating with the state), local roads/drainage, markets and motor parks, birth/death registration, refuse collection, cemeteries, licences for shops/kiosks, and community development projects. Revenue comes from federal allocation (shared through state joint accounts — a long-debated arrangement), internally generated revenue (rates, licences, market fees), and state grants.

Problems of local government: inadequate/insufficiently released funds, shortage of skilled staff, corruption and poor accountability, political interference by state governments, weak revenue base, and boundary/community disputes. Reforms debated include financial autonomy for LGAs and clearer constitutional roles — know the debate exists; BECE does not require taking a partisan side.

Traditional institutions: Roles today include custodianship of culture/customs, settling minor disputes through customary processes, mobilising communities for development/health campaigns, advising government, and conferring chieftaincy honours. Limits: traditional rulers are not a tier of government, do not make laws or command security forces, and act within state laws that recognise/regulate chieftaincy. Their influence is moral and cultural; elected officials hold constitutional executive/legislative power. Respect for traditional institutions and respect for democratic authority must coexist — both serve community order (JSS1 leadership/followership).

Worked example — matching problem to tier: "Refuse piles up in our street; the primary health centre has no drugs; a federal highway is broken." Refuse and primary health centre: primarily LGA responsibilities — report to councillor/chairman and LGA departments. Federal highway: federal government responsibility. Knowing the right tier is practical citizenship: complaints sent to the wrong tier waste time.

Summary: LGAs deliver grassroots services with elected chairmen/councillors and departmental staff, funded by allocation and local revenue, but face funding, staffing and accountability problems. Traditional institutions preserve culture, settle minor disputes and mobilise communities within constitutional limits.

Practice:
1. State five functions of local government.
2. List three revenue sources of an LGA.
3. State four problems facing local governments in Nigeria.
4. Give four roles of traditional rulers today.
5. Distinguish the authority of a traditional ruler from that of an LGA chairman.

Answers:
1. Any five from notes.
2. Federal allocation, internally generated revenue (rates/licences/fees), state grants.
3. Any four from notes.
4. Any four: cultural custodianship, minor dispute settlement, mobilisation, advice to government, honours.
5. Ruler: cultural/moral influence within state chieftaincy law, no law-making/executive power. Chairman: elected constitutional executive of the LGA, implements laws/budgets, accountable to voters/audit.'),
(3, 'Judiciary and legal system', '["3", "Judiciary and legal system", "Court hierarchy, legal pluralism, judicial independence", "Courts and jurisdiction in outline"]'::jsonb, '- **Week 3 — Judiciary and legal system:** Functions of the judiciary revisited; hierarchy — Supreme Court, Court of Appeal, Federal/State High Courts, Magistrates''/Customary/Area/Sharia courts in outline; common law, customary law and Sharia as legal sources; judicial independence and fair hearing.', 'TOPIC: Courts, legal pluralism and judicial independence

Meaning: JSS2 introduced the judiciary as the arm that interprets laws and settles disputes. This week maps the court system and Nigeria''s plural legal sources — essential knowledge for rights protection, because a right without a court to enforce it is only a promise.

Court hierarchy (outline, highest first):
| Court | Main role |
|---|---|
| Supreme Court | Final court of appeal; constitutional/federal disputes; its decisions bind all lower courts |
| Court of Appeal | Hears appeals from High Courts and tribunals |
| Federal High Court | Federal matters: revenue, companies, admiralty, federal agencies, fundamental-rights enforcement in federal matters |
| State High Court | General jurisdiction in the state: civil/criminal cases, fundamental-rights enforcement, appeals from lower courts |
| Magistrates'' Courts | Minor criminal/civil cases within stated limits |
| Customary/Area Courts; Sharia Courts (where established) | Customary/Islamic personal and minor matters under state laws, with appeal routes upward |
Election tribunals hear election petitions (JSS2 electoral system) with appeals to higher courts. Appeals move upward; lower courts follow higher courts'' precedents — that discipline makes law predictable.

Legal pluralism: Nigeria operates several legal sources together:
1. **Constitution and statutes:** supreme constitution plus Acts of National Assembly and Laws of State Houses of Assembly.
2. **Common law:** judge-made principles inherited from English law, developed by Nigerian courts.
3. **Customary law:** indigenous customs of communities, valid where not repugnant to natural justice/equity/good conscience and not contrary to statute.
4. **Sharia (Islamic law):** applies mainly to Muslim personal matters (marriage, inheritance) and, in some northern states, wider areas under state laws — always subject to the Constitution.
Pluralism reflects Nigeria''s diversity (JSS2 culture/tolerance); the Constitution remains supreme over every source.

Judicial independence and fair hearing: Judges must decide by law and evidence, free from executive/legislative pressure, bribery or public mob opinion. Protections include security of tenure, appointment processes involving the National Judicial Council (outline), and salaries charged on consolidated revenue. Fair hearing (Section 36 in outline) means notice of the case, opportunity to defend, impartial judge, and public trial within reasonable time. Citizens support independence by obeying court orders even when disappointed, using appeals instead of violence, and never offering bribes — contempt and corruption destroy the very protection citizens need.

Worked example — choosing a court: A student''s fundamental right is violated by a state agency; a trader disputes a small debt; a governorship election result is challenged. Routes: fundamental-rights enforcement at State (or Federal) High Court; small debt at Magistrates''/Customary court within limits; election petition at the election tribunal, appeals upward. Wrong forum wastes time and money; legal advice helps choose correctly.

Summary: Courts form a hierarchy from Magistrates''/Customary/Area/Sharia courts through High Courts and Court of Appeal to the Supreme Court, applying constitution/statutes, common law, customary law and Sharia under constitutional supremacy. Independence and fair hearing make rights real.

Practice:
1. Arrange highest to lowest: Magistrates'' Court, Supreme Court, State High Court, Court of Appeal.
2. State three functions of the judiciary.
3. List four sources of Nigerian law.
4. Explain judicial independence and give two protections for it.
5. State four elements of fair hearing.

Answers:
1. Supreme Court → Court of Appeal → State High Court → Magistrates'' Court.
2. Any three: interpret laws/constitution, settle disputes, protect rights, adjudicate and sentence offenders, review government action, election petitions through tribunals.
3. Constitution/statutes, common law, customary law, Sharia.
4. Judges deciding by law/evidence without external pressure. Protections any two: security of tenure, NJC-involved appointments, salaries on consolidated revenue, removal only by due process.
5. Any four: notice, chance to defend, impartial judge, public trial, reasonable time, legal representation.'),
(4, 'Political parties, pressure groups and media', '["4", "Political parties, pressure groups and media", "Party functions/systems, pressure groups, public opinion", "Parties vs pressure groups; media roles"]'::jsonb, '- **Week 4 — Political parties, pressure groups and media:** Meaning/functions of political parties; one-party, two-party and multi-party systems; pressure/interest groups vs parties; public opinion; mass media roles, freedom and responsibility; social media and misinformation.', 'TOPIC: Parties, pressure groups, public opinion and mass media

Meaning: JSS2 studied elections; this week studies the organisations and voices that compete, campaign and watch between elections.

Political parties: A political party is an organised group seeking to win elections and control government in order to implement its programme. Functions: recruit/nominate candidates, present policies/manifestoes, mobilise voters, form government or opposition, educate citizens politically, and aggregate interests into national programmes. Nigeria operates a **multi-party system** (many parties compete), unlike one-party systems (only one legal party — no real choice) and two-party systems (two dominant parties). Parties must register with the electoral commission and meet constitutional/electoral requirements (open membership, federal-character executive, national spread in outline) so they represent more than one region/religion.

Pressure (interest) groups: Organisations that influence government policy without seeking to govern: trade unions, professional associations, student unions, farmers''/traders'' associations, civil-society/human-rights groups, religious bodies speaking on public issues. Methods: lobbying, petitions, media campaigns, peaceful protest, court action, strikes (unions, within law). Key distinction: parties seek power; pressure groups seek influence. Both are lawful democratic participation (JSS1 rights/duties) when peaceful and honest.

Public opinion and media: Public opinion is the collective view of citizens on public issues, expressed through elections, media, surveys, town halls and peaceful protest. Mass media — radio, television, newspapers, online news/social media — inform citizens, scrutinise government (watchdog), provide platforms for debate, and mobilise for development/health campaigns. Freedom of expression/press is constitutionally protected, balanced by duties: accuracy, fairness, no incitement to violence, respect for privacy/reputation (defamation law). Social media speeds information and citizen reporting but also **misinformation** (false content shared unknowingly) and **disinformation** (deliberate falsehood). Citizen defence: check source, date and other outlets before sharing; do not forward unverified alarms (JSS2 peacebuilding).

Worked example — party or pressure group? "Organisation A fields candidates for governor and publishes a manifesto. Organisation B, a teachers'' union, petitions government over unpaid allowances and threatens lawful strike." A is a political party (seeks government). B is a pressure group (seeks influence on policy). Same citizens may belong to both — roles differ.

Summary: Parties compete to govern under a multi-party system; pressure groups influence policy without governing; public opinion and a free, responsible media watch power between elections. Verifying information before sharing is a modern civic duty.

Practice:
1. Define a political party and state four functions.
2. Distinguish one-party, two-party and multi-party systems.
3. State four differences between parties and pressure groups.
4. Give four roles of mass media in a democracy.
5. Distinguish misinformation from disinformation, with a citizen defence against both.

Answers:
1. Organised group seeking election victory/control of government to implement its programme. Functions any four from notes.
2. One legal party; two dominant parties; many competing parties (Nigeria).
3. Any four: seek power vs influence; field candidates vs not; broad programme vs specific interest; form government/opposition vs lobby/protest/litigate.
4. Any four: inform, watchdog/scrutiny, debate platform, political education, mobilisation.
5. Misinformation: false content shared without intent to deceive. Disinformation: deliberate falsehood. Defence: verify source/date/cross-check before sharing.'),
(5, 'Nigeria in the world', '["5", "Nigeria in the world", "Foreign policy, ECOWAS, AU, UN, Commonwealth", "Organisations: aims, membership, benefits"]'::jsonb, '- **Week 5 — Nigeria in the world:** Meaning/aims of foreign policy; Nigeria''s roles in ECOWAS, African Union, United Nations and Commonwealth; benefits and obligations of membership; peacekeeping and diplomacy in outline.', 'TOPIC: Foreign policy and international organisations

Meaning: No country stands alone. **Foreign policy** is a government''s plan for relations with other countries and international organisations, protecting national interest — security, trade, citizens abroad, prestige — while cooperating on shared problems. Nigeria''s foreign policy has long emphasised Africa as its centrepiece, peaceful settlement of disputes, non-interference balanced with human-rights concern, and active membership of regional/global bodies.

Organisations Nigeria belongs to:
| Organisation | Nature and aims | Nigeria''s stake |
|---|---|---|
| ECOWAS (Economic Community of West African States, 1975) | West African integration: free movement, trade, regional peace/security | Largest member; trade market, border security, peacekeeping leadership |
| African Union (AU, 2002, replacing OAU 1963) | Continental unity, peace, development, human rights | African leadership, conflict resolution, continental trade |
| United Nations (UN, 1945) | Global peace/security, human rights, development, international law | Security Council voice when elected, peacekeeping, development programmes |
| Commonwealth | Association of mainly former British colonies: democracy, development, education links | Trade/education links, election observation, scholarships in outline |
Others at awareness level: African Development Bank, OPEC (oil producers), World Trade Organization. Membership brings benefits — markets, aid/loans, technical support, collective security, prestige — and obligations: dues, treaty compliance, peacekeeping contributions, respecting international law.

Diplomacy and peacekeeping: Ambassadors/high commissioners represent Nigeria abroad; foreign missions protect citizens, promote trade and negotiate. Nigerian soldiers/police have served in peacekeeping missions in West Africa and under the UN — restoring order so civilians can rebuild. Citizens abroad remain bound by host-country laws and should register with missions, keep documents safe, and represent Nigeria honourably; at home, citizens support foreign policy by respecting visitors, learning about other cultures (JSS2 tolerance), and rejecting xenophobia.

Worked example — matching problem to organisation: "Cross-border smuggling in West Africa; a continental African trade agreement; a threat to world peace." ECOWAS for West African border/trade cooperation; AU for continental trade; UN (Security Council) for world peace. Scale decides forum: regional → continental → global.

Summary: Foreign policy protects national interest through diplomacy and membership of ECOWAS, AU, UN and Commonwealth, gaining markets, security and voice while accepting dues, treaties and peacekeeping duties.

Practice:
1. Define foreign policy and state three aims.
2. Expand ECOWAS, AU and UN, with one aim each.
3. State four benefits and three obligations of international membership.
4. Give three functions of Nigerian missions abroad.
5. Why is Africa called the centrepiece of Nigeria''s foreign policy?

Answers:
1. Government plan for external relations. Aims any three: security, trade/economic benefit, protect citizens abroad, prestige/influence, cooperation on shared problems.
2. Economic Community of West African States — West African integration/free movement/trade. African Union — continental unity/peace/development. United Nations — global peace/rights/development.
3. Benefits any four and obligations any three from notes.
4. Any three: represent Nigeria, protect citizens, promote trade, negotiate, issue visas/documents, report developments.
5. Nigeria prioritises African unity, liberation historically, regional peace and development as foundation of its global standing. (Any sensible explanation.)'),
(6, 'Sustainable development and climate citizenship', '["6", "Sustainable development and climate citizenship", "SDGs, environment, climate action, green habits", "Sustainability; citizen environmental duties"]'::jsonb, '- **Week 6 — Sustainable development and climate citizenship:** Meaning of sustainable development; Sustainable Development Goals in outline; environmental problems (erosion, flooding, desertification, pollution, deforestation); climate change causes/effects; citizen and government action.', 'TOPIC: Sustainable development, environment and climate action

Meaning: JSS2 national development asked how a country grows; sustainability asks whether growth can continue without destroying the future. **Sustainable development** meets present needs without compromising future generations'' ability to meet theirs. The United Nations **Sustainable Development Goals (SDGs)** — 17 goals to 2030 including no poverty, zero hunger, good health, quality education, clean water, affordable clean energy, climate action and peace/justice — give the world a shared checklist (awareness level; learn the idea and examples, not all 17 by rote unless your scheme requires it).

Environmental problems in Nigeria:
1. **Deforestation:** tree felling for fuel/timber/farming → erosion, flooding, loss of wildlife, hotter climate.
2. **Erosion and flooding:** heavy rain on bare/blocked-drainage land washes soil/homes, especially where refuse blocks waterways.
3. **Desertification:** advancing dryness in the north from drought, overgrazing and tree loss.
4. **Pollution:** oil spills/gas flaring in the Niger Delta, industrial waste, plastic/refuse burning, vehicle/generator fumes.
5. **Climate change:** human greenhouse-gas emissions (fossil fuels, deforestation) warm the planet → irregular rainfall, heatwaves, sea-level rise threatening coastal cities, shifting farming seasons.

Citizen and government action: Citizens: plant/protect trees, dispose refuse properly (never in drains), save water/energy, use efficient bulbs, walk/cycle/share transport where safe, avoid bush burning, report illegal dumping/logging, support recycling, learn/ teach climate facts. Government: enforce environmental laws, build drainage/waste systems, promote renewable energy (solar), afforestation programmes, climate-smart agriculture, disaster preparedness (JSS2 emergency response), environmental education. Schools model it: tree planting, clean-up days, water/energy saving, school gardens. Development that poisons water and soil is not development; it is borrowing from children without permission.

Worked example — judging a project: "A factory will employ 500 people but discharge untreated waste into the community river." Sustainable judgement: jobs matter, but pollution destroys fishing, farming and health for more people over longer time. Require waste treatment, environmental impact assessment and community consultation before approval — development with safeguards, not development or environment.

Summary: Sustainable development balances present needs with future generations, guided by the SDGs. Deforestation, erosion/flooding, desertification, pollution and climate change threaten Nigeria; citizens and government share duties from tree planting and refuse discipline to renewable energy and law enforcement.

Practice:
1. Define sustainable development.
2. State five environmental problems in Nigeria with one cause each.
3. Explain climate change in three sentences: cause, effect, response.
4. List five citizen actions for environmental protection.
5. Why must a job-creating factory still pass environmental checks?

Answers:
1. Meeting present needs without compromising future generations'' ability to meet theirs.
2. Any five from notes with causes.
3. Cause: greenhouse gases from fossil fuels/deforestation. Effect: warming, irregular rain, flooding/heat/sea-level rise. Response: renewable energy, afforestation, efficiency, adaptation. (Any correct chain.)
4. Any five from notes.
5. Pollution harms health/livelihoods long-term and may outweigh jobs; safeguards make development sustainable and lawful.'),
(7, 'Population, urbanisation and migration', '["7", "Population, urbanisation and migration", "Population factors, urban growth, migration causes/effects", "Push/pull factors; urban problems/solutions"]'::jsonb, '- **Week 7 — Population, urbanisation and migration:** Population size/growth factors (birth, death, migration); census purposes in outline; urbanisation causes, problems and solutions; internal/international migration, push/pull factors, effects on origin/destination.', 'TOPIC: Population growth, urbanisation and migration

Meaning: People are a nation''s greatest resource and its greatest planning challenge. **Population** is the total number of people in an area at a time. It changes through births (increase), deaths (decrease) and migration (movement in/out). A **census** counts everyone periodically to plan schools, hospitals, housing, constituencies and revenue sharing; accurate counting is a civic duty, and census results must be accepted peacefully through lawful channels if disputed.

Urbanisation: The growth of towns/cities and the increasing proportion of people living in them. Causes: rural–urban migration for jobs/education/services, natural increase in cities, industrial/commercial concentration, better infrastructure/amenities. Problems of rapid urbanisation: housing shortage and slums, unemployment, traffic congestion, overstretched water/power/sanitation, crime, pollution, high cost of living. Solutions: planned housing/satellite towns, public transport, water/sanitation investment, job creation, rural development to reduce forced migration, strict building/environmental regulation, security and social services. Cities also bring opportunity, innovation and services — the task is managing growth, not stopping it.

Migration: Movement of people from one place to another to live/work, temporarily or permanently. **Internal** migration stays within Nigeria (village to city, state to state); **international** migration crosses borders (emigration out, immigration in). **Push factors** drive people away: unemployment, poverty, conflict/insecurity, poor services, environmental disaster. **Pull factors** attract: jobs, education, safety, better services, family networks. Effects: origin areas may lose skilled workers ("brain drain" internationally) but gain remittances (money sent home) and reduced pressure; destinations gain labour/skills/culture but face housing/service pressure and possible tension if integration fails. Migrants retain human rights everywhere; citizens owe newcomers lawful welcome, and migrants owe respect for host laws/customs (JSS2 tolerance).

Worked example — push/pull analysis: "A nurse leaves a rural clinic with no equipment for a city hospital, later moving abroad for higher pay, sending money home monthly." Push: poor equipment/pay. Pull: city/abroad jobs, facilities, income. Origin effect: clinic loses skill (brain drain) but family gains remittances. Destination effect: hospital gains trained nurse. Balanced analysis names both sides — BECE rewards that.

Summary: Population changes by births, deaths and migration, counted by census for planning. Urbanisation brings opportunity and strain, managed by planning and rural development. Migration follows push/pull factors with gains and losses for origin and destination; rights and tolerance apply throughout.

Practice:
1. State three factors affecting population size and the purpose of a census.
2. Give four causes and five problems of rapid urbanisation.
3. Distinguish internal from international migration; emigration from immigration.
4. List four push and four pull factors.
5. State two effects of migration each on origin and destination areas.

Answers:
1. Births, deaths, migration. Census: plan services/housing/constituencies/revenue (any sensible purposes).
2. Causes/problems any from notes.
3. Internal within country; international across borders. Emigration leaving; immigration entering.
4. Any four each from notes.
5. Origin: skill loss/brain drain, remittances, reduced pressure (any two). Destination: labour/skills/culture gain, housing/service pressure (any two).'),
(8, 'Integrity and accountability', '["8", "Integrity and accountability", "Anti-corruption bodies, transparency, inclusion", "Institutions and citizen watchdog role"]'::jsonb, '- **Week 8 — Integrity and accountability:** Meaning of integrity/accountability/transparency; anti-corruption and oversight institutions in outline (EFCC, ICPC, Code of Conduct Bureau, Auditor-General, Public Complaints Commission/Ombudsman); inclusion — gender, disability, youth participation; citizen watchdog duties.', 'TOPIC: Integrity, anti-corruption institutions, transparency and inclusion

Meaning: JSS1 social values and JSS2 social problems named corruption as a national wound. This week studies the cure: **integrity** (doing right consistently, even unobserved), **accountability** (answerability for decisions/money entrusted), and **transparency** (openness that lets citizens verify). Without them, budgets leak, elections are bought, courts are distrusted and development fails (Weeks 5–7).

Institutions (awareness level — confirm names/functions before printing):
| Institution | Role |
|---|---|
| EFCC (Economic and Financial Crimes Commission) | Investigates/prosecutes economic/financial crimes, fraud, money laundering |
| ICPC (Independent Corrupt Practices and Other Related Offences Commission) | Fights corruption in public service; prevention/education |
| Code of Conduct Bureau/Tribunal | Asset declaration and conduct rules for public officers |
| Auditor-General | Audits public accounts; reports to legislature/public |
| Public Complaints Commission (Ombudsman) | Receives citizens'' complaints against public administration |
| Judiciary/legislature/media/civil society | Courts punish, assemblies oversee, media/citizens expose (Weeks 3–4) |
Institutions work only with citizen support: refuse bribes (giving is also an offence), demand receipts, report corruption through safe channels, vote for integrity, obey laws, pay tax honestly, protect whistle-blowers, and practise integrity in school — no examination malpractice, no stealing, truthful records. Small honesty is training for public honesty.

Inclusion: A just society includes everyone in decisions affecting them. **Gender inclusion** means girls/women equal access to education, leadership and economic opportunity. **Disability inclusion** means accessible buildings, education and employment for persons with disabilities, judging ability not limitation. **Youth inclusion** means young people consulted and represented, not only mobilised at elections. Exclusion wastes talent and breeds grievance/conflict (JSS2 peacebuilding); inclusion strengthens legitimacy and development. Constitutional freedom from discrimination (Week 1) is the legal foundation.

Worked example — accountability in school: "Class funds collected for a project cannot be accounted for." Accountable response: treasurer presents records/receipts, class reviews spending against approved budget, shortages explained/repaid, future collections receipted and reported weekly. Same principles scale to LGA/state/federal budgets: approve, spend as approved, record, audit, report, sanction breaches.

Summary: Integrity, accountability and transparency — enforced by EFCC, ICPC, Code of Conduct Bureau, Auditor-General, Ombudsman, courts, legislature, media and citizens — protect public resources. Inclusion of women, persons with disabilities and youth makes governance just and effective.

Practice:
1. Define integrity, accountability and transparency.
2. State the roles of EFCC, ICPC and Auditor-General.
3. List five citizen actions against corruption.
4. Explain inclusion with reference to gender, disability and youth.
5. Why does examination malpractice matter for national integrity?

Answers:
1. Integrity: consistent right conduct unobserved. Accountability: answerability for entrusted decisions/resources. Transparency: openness allowing verification.
2. EFCC: economic/financial crimes. ICPC: public-service corruption prevention/prosecution. Auditor-General: audits public accounts/reports.
3. Any five from notes.
4. Equal participation/access/opportunity for women/girls, persons with disabilities (accessibility), and youth (consultation/representation). (Develop each briefly.)
5. It trains dishonesty, devalues certificates, places unqualified people in responsible posts, and normalises corruption from school to public life. (Any sensible points.)'),
(9, 'BECE revision and integration', '["9", "BECE revision and integration", "JSS1–JSS3 strands linked; mixed worked questions", "Whole-course consolidation"]'::jsonb, '- **Week 9 — BECE revision and integration:** No new topic. The JSS1–JSS3 course as one civic story — identity, constitution, government, rights, development, world — with linked questions across all three years.', 'TOPIC: BECE revision — the JSS1–JSS3 course as one civic story

Meaning: BECE examines the whole course, linking identity to institutions and rights to responsibilities. Revision follows one citizen through the system.

The integrated story:
1. **Identity and unity (JSS1; JSS2 culture):** National symbols, unity in diversity, tolerance — who we are together.
2. **Constitution and rights (JSS1–JSS3 Week 1):** Constitutional development to the supreme 1999 Constitution; citizenship, fundamental rights and duties, rule of law.
3. **Government (JSS2 federalism/arms; JSS3 Weeks 2–3):** Federal, state and local tiers; legislature, executive, judiciary; traditional institutions in support; separation of powers with checks and balances.
4. **Democracy in action (JSS1–JSS2 elections; JSS3 Week 4):** Parties compete, pressure groups influence, media watch, citizens vote and verify information.
5. **Protection and peace (JSS2 rights/security/peacebuilding):** Human-rights remedies, conflict resolution, emergency response, integrity institutions (Week 8).
6. **Development and environment (JSS2 development; JSS3 Weeks 6–7):** National development made sustainable; population, urbanisation and migration managed for people.
7. **Nigeria and the world (Week 5):** ECOWAS, AU, UN, Commonwealth — interest protected through cooperation.

Linked worked questions:
1. "A governor orders a judge to convict an opponent." Violates separation of powers and judicial independence/fair hearing; judge must decide by law/evidence; remedy through appeal/judicial processes, public/media scrutiny.
2. "Refuse blocks drains; flooding follows; youths blame only federal government." LGA sanitation duty, citizen refuse discipline, state/federal support — shared responsibility across tiers and citizens (Weeks 2, 6).
3. "A viral post claims election results before official announcement." Verify with electoral commission/reliable media; do not share unverified claims; peaceful acceptance through tribunals if disputed (JSS2 elections; Week 4).

Common BECE traps:
1. Parties seek power; pressure groups seek influence.
2. Traditional rulers influence culturally; elected officials hold constitutional executive/legislative power.
3. Constitution is supreme over customary law, Sharia, statutes and decrees.
4. Rights come with duties; freedom of expression excludes incitement/defamation.
5. Federal/state/local functions differ — match problem to correct tier.
6. ECOWAS is West African, AU continental, UN global — scale decides forum.
7. Push factors drive away, pull factors attract — never reverse them.
8. Development must be sustainable; jobs do not excuse pollution without safeguards.

Summary: Identity, constitution, tiers/arms of government, democratic participation, rights/peace, sustainable development and world membership form one civic story. BECE rewards candidates who connect topics, match problems to institutions/tiers, and argue both sides with evidence.

Practice (integrated):
1. A community needs a primary health centre, a state road repaired, and protection from cross-border smuggling. Match each to the main responsible tier/body.
2. Explain how separation of powers and a free media together check corruption.
3. State three rights and three matching duties of a Nigerian citizen.
4. A city grows rapidly as youths arrive seeking jobs. Give two problems and two solutions, naming push/pull factors.
5. Why must Nigeria belong to both ECOWAS and the United Nations?

Answers:
1. Health centre: LGA (with state support). State road: state government. Cross-border smuggling: federal agencies with ECOWAS cooperation.
2. Legislature oversees, judiciary tries, executive implements under law; media expose and inform citizens who vote/report. (Any linked explanation.)
3. Rights any three (life, expression, association, movement, fair hearing) with duties (obey law, pay tax, vote, protect public property, respect others'' rights).
4. Problems any two (housing, unemployment, congestion, services strain); solutions any two (housing/transport investment, job creation, rural development). Push: rural unemployment/poor services. Pull: city jobs/services.
5. ECOWAS handles West African integration/security/trade; UN handles global peace/rights/development. Different scales, complementary benefits/obligations.'),
(10, 'Mock examination', '["10", "Mock examination", "Original past-question-style paper, answers, techniques", "Timed BECE rehearsal"]'::jsonb, '- **Week 10 — Mock examination:** No new topic. Original past-question-style objective and theory paper under timed conditions, full answers/marking points, and examination techniques.', 'TOPIC: Mock BECE — original past-question-style practice and examination techniques

Examination techniques:
1. **Read instructions first:** questions to answer, time, answer-sheet rules.
2. **Budget time** by marks; leave checking time. Do not write an essay where points are marked.
3. **Answer as asked:** "list/state" = points, "explain/discuss" = developed points, "distinguish" = paired differences, "arrange" = order with years.
4. **Define first,** then points: one point per line/paragraph with brief development/example.
5. **Objective:** eliminate wrong options, watch "NOT/EXCEPT", never leave blanks.
6. **Stay non-partisan and factual:** name institutions/functions, not current politicians/parties; argue both sides where asked.
7. **Check:** dates/names exact, every required question attempted, no personal/family disclosures needed or given.

Mock paper — Section A: Objective (choose the correct option). Questions are original MOA questions in BECE style, not copied from any past paper.
1. Nigeria became a republic in (a) 1960 (b) 1963 (c) 1979 (d) 1999.
2. The Lyttleton Constitution of 1954 made Nigeria firmly (a) unitary (b) federal (c) monarchical (d) one-party.
3. Primary health care and markets are mainly functions of (a) federal government (b) local government (c) traditional rulers alone (d) ECOWAS.
4. The final court of appeal in Nigeria is the (a) Court of Appeal (b) Federal High Court (c) Supreme Court (d) Magistrates'' Court.
5. A pressure group mainly seeks to (a) win elections (b) influence policy (c) command the army (d) appoint judges.
6. Nigeria operates a (a) one-party system (b) two-party system (c) multi-party system (d) no-party system.
7. ECOWAS is an organisation of (a) West African states (b) all world states (c) oil producers only (d) Commonwealth states.
8. Sustainable development means meeting present needs without harming (a) trade (b) future generations (c) elections (d) urbanisation.
9. Unemployment in a village driving youths to a city is a (a) pull factor (b) push factor (c) census factor (d) federal factor.
10. The Auditor-General mainly (a) conducts elections (b) audits public accounts (c) registers parties (d) commands police.

Section B: Theory (answer all)
1. (a) Arrange with years: Independence, Clifford, 1999, Lyttleton. (b) State three features of the 1999 Constitution.
2. (a) State five functions of local government. (b) Give three roles and two limits of traditional institutions.
3. (a) List four sources of Nigerian law. (b) Explain judicial independence and fair hearing.
4. (a) Distinguish political parties from pressure groups (four points). (b) State four roles of mass media in democracy.
5. (a) Expand ECOWAS and AU; give one aim each. (b) State three environmental problems and three citizen actions against them.

Answers — Section A:
1. (b). 2. (b). 3. (b). 4. (c). 5. (b). 6. (c). 7. (a). 8. (b). 9. (b). 10. (b).

Answers — Section B (marking points):
1. (a) Clifford 1922 → Lyttleton 1954 → Independence 1960 → 1999. (b) Any three: presidential federal republic, three tiers, separation of powers, fundamental rights Chapter IV, supremacy, amendment by special majorities.
2. (a) Any five: primary health care, primary education support, local roads/drainage, markets/motor parks, birth/death registration, refuse, licences. (b) Roles any three: culture, minor disputes, mobilisation, advice, honours. Limits any two: not a tier of government, no law-making/security command, within state chieftaincy law.
3. (a) Constitution/statutes, common law, customary law, Sharia. (b) Independence: judges decide by law/evidence without pressure, protected tenure/appointments. Fair hearing: notice, defence, impartial judge, public/timely trial.
4. (a) Any four paired differences: seek power/influence, field candidates/not, broad programme/specific interest, form government/lobby-protest-litigate. (b) Any four: inform, watchdog, debate, political education, mobilisation.
5. (a) Economic Community of West African States — West African integration/trade/free movement/peace. African Union — continental unity/peace/development/rights. (b) Problems any three with causes; actions any three: plant trees, proper refuse disposal, save water/energy, avoid bush burning, report dumping, recycling.

Summary: The mock rehearses objective accuracy, exact dates/institutions, point-by-point theory and balanced argument under time. Review every lost mark against Weeks 1–9 and the JSS1–JSS2 sources, then repeat the paper type — not the same questions — until techniques are automatic.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'citizenship-social-values' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'livestock-farming', 'Livestock Farming', 'agriculture', 8, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS trade subjects, state scheme and timetable; confirm Livestock Farming is the offered trade subject and what practical facilities/partner farms exist.\n- **BECE format varies.** Confirm objective/theory/practical balance, timing and permitted materials with the state examining authority. Weeks 9–10 teach transferable revision/technique, not official predictions.\n- **Textbooks named by family/publisher only.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **Health/breeding/slaughter ceiling:** recognition, hygiene, prevention, planning, calculation and reporting only. No doses, injection technique, chemical mixing, home treatment, breeding handling or slaughter instructions for students; treatment, vaccination, dipping, artificial insemination and slaughter are for veterinary/trained adults.\n- **Zoonosis/hygiene:** rabies, anthrax, brucellosis, avian influenza, salmonella awareness; handwashing, safe milk/meat/egg handling, reporting sick/dead animals and never eating them are non-negotiable.\n- **Cultural/religious sensitivity:** pig/slaughter content is knowledge; practical involvement follows school policy/family faith, with observation/recording alternatives. Bee/pond safety: hives adult-only in protective clothing, allergy plans followed, no student enters ponds.\n- **Welfare/environment/prices:** humane handling, space, water, shade, clean housing; manure/waste water must not pollute wells/streams/neighbours. Prices are teaching examples — check current local prices.\n- Weeks 9–10 are BECE revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Livestock systems and climate-smart farming', '["1", "Livestock systems and climate-smart farming", "Compare production systems and plan climate adaptation/waste recycling", "Farm-system plan for a chosen enterprise", "System charts, farm pictures, graph paper"]'::jsonb, '- **Week 1 — Systems/climate-smart:** Extensive/intensive/semi-intensive stepped up, mixed farming, heat/drought/flood adaptation, manure recycling. Activities: System plan. Resources: Charts.', 'TOPIC: Livestock systems and climate-smart farming

Meaning: A livestock production system is the way animals are housed, fed, bred and managed for products. Climate-smart farming adapts production to changing weather while reducing harm to the environment.

Production systems stepped up:
1. Extensive system uses large land, low inputs and free grazing/scavenging; costs are low but growth, disease control and records are weaker.
2. Intensive system confines animals with controlled feeding/housing; output per animal/land is high but feed, housing, disease and waste risks/costs are high.
3. Semi-intensive combines housing/feeding at night or part-day with grazing/scavenging by day; it balances cost, welfare and control for many smallholders.
4. Mixed farming combines crops and livestock: crop residues feed animals, manure fertilises crops, and income is spread across enterprises/seasons.

Climate adaptation:
1. Heat stress signs include panting, drooling, reduced feeding/egg/milk production and crowding at water/shade; controls are shade, ventilation, cool clean water, feeding in cooler hours and avoiding transport/handling in midday heat (adult-managed).
2. Drought planning stores hay/silage/feed and water, reduces stock numbers early by planned sale, protects pasture from overgrazing and chooses hardy adapted breeds.
3. Flood planning sites housing on raised/drained ground, keeps feed/chemicals above flood level, plans animal evacuation routes and never lets animals drink/eat flood-contaminated feed/water without veterinary advice.
4. Weather records (rainfall, temperature, season dates) help plan breeding, planting pasture, feed purchase and disease prevention.

Waste, environment and welfare:
1. Manure is a resource when composted/applied correctly (adult-directed) and a pollutant when washed into wells/streams; store covered, away from water sources and neighbours, with drainage controlled.
2. Biogas awareness: dung decomposing without air in a sealed digester produces gas for cooking and slurry fertiliser; installation/operation is for trained adults only.
3. Welfare needs are food, water, shelter/shade, space to move/rest, prompt care for sickness/injury and freedom from fear/pain in handling/transport.
4. Stocking rate must match feed/land/housing: overstocking causes overgrazing, erosion, disease spread, fighting and poor growth even if animal numbers look impressive.

**Labelled diagram (draw and label):** A mixed-farm plan: raised animal HOUSE with shade trees and water trough, PASTURE with rotational paddocks, CROP plot receiving composted MANURE arrow, feed store above flood level, drainage channel away from house/well.

| System | Inputs/control | Strength | Risk |
|---|---|---|---|
| Extensive | Low input, free range | Low cost | Disease, predators, slow growth |
| Semi-intensive | Housing + grazing/scavenging | Balanced cost/control | Needs daily management |
| Intensive | Confined, controlled feed | High output | High cost, waste/disease pressure |
| Mixed farming | Crops + livestock linked | Residues/manure recycled | Needs planning across enterprises |

Summary: Systems range from extensive to intensive, with semi-intensive and mixed farming balancing cost/control; climate-smart management plans for heat, drought and flood, recycles manure safely and matches stocking to resources.

Practice:
1. Distinguish extensive, semi-intensive and intensive systems.
2. Give three heat-stress controls.
3. How does mixed farming recycle resources?
4. Why is overstocking harmful?

Answers:
1. Extensive low-input free range; semi-intensive housing plus grazing/scavenging; intensive confined controlled feeding/housing.
2. Any three: shade, ventilation, cool water, cooler-hour feeding, avoid midday handling/transport.
3. Crop residues feed animals; manure fertilises crops; income spread.
4. Overgrazing/erosion, disease, fighting, poor growth and welfare harm.'),
(2, 'Poultry enterprise management and performance records', '["2", "Poultry enterprise management and performance records", "Calculate FCR, laying %, mortality % and cost per egg/bird", "Flock-record calculations and biosecurity audit", "Record books, calculators, egg trays"]'::jsonb, '- **Week 2 — Poultry management:** FCR, laying/mortality %, cost per egg/bird, flock records, biosecurity audit. Activities: Calculations/audit. Resources: Records.', 'TOPIC: Poultry enterprise management

Meaning: Performance records measure how efficiently a flock converts feed, time and money into eggs or meat. Key measures are feed conversion ratio, laying percentage, mortality percentage and unit cost.

Performance calculations:
1. Feed conversion ratio (FCR) = feed eaten ÷ liveweight gain. Teaching example: broiler eats 3.6 kg feed and gains 1.8 kg, FCR = 3.6 ÷ 1.8 = 2.0; lower FCR generally means better feed efficiency.
2. Laying percentage = eggs collected in a day ÷ hens present × 100. Teaching example: 400 eggs from 500 hens = 400 ÷ 500 × 100 = 80% lay.
3. Mortality percentage = birds that died ÷ birds started × 100. Teaching example: 20 deaths from 1,000 chicks = 20 ÷ 1,000 × 100 = 2% mortality.
4. Cost per egg = total cost for period ÷ eggs produced. Teaching example: total cost ₦180,000 and 6,000 eggs gives ₦180,000 ÷ 6,000 = ₦30 per egg, excluding packaging/transport if not in total; always state included costs.

Flock management and records:
1. Daily records: birds present, deaths/culls and reasons, feed/water given, eggs collected/broken, vaccinations/treatments by adults, sales and expenses.
2. Egg collection is frequent, gentle and hygienic: clean hands, clean trays, cracked/dirty eggs separated, eggs stored cool with pointed end down, as directed, never wash eggs unless directed by buyer/health guidance.
3. Broiler management monitors weight samples, feed/water intake, litter dryness, ventilation/temperature and uniformity; sudden intake drop or deaths are reported immediately.
4. Culling means removing unproductive/sick birds from flock by trained adults humanely and legally; students never kill birds or dispose of carcasses.

Biosecurity audit:
1. Audit points: fence/gate, footbath/disinfectant use by adults, visitor control, dedicated boots/clothing, rodent/wild-bird proofing, clean water, feed storage and quarantine for new birds.
2. All-in/all-out (one age group in, house cleaned/disinfected by adults and rested before next group) breaks disease cycles better than mixing ages.
3. Sick birds are isolated only as directed by teacher/veterinary worker, dead birds reported and disposed of by adults through approved routes; never eat/sell sick/dead birds.
4. Handwashing, covering cuts, not touching face during work and changing/washing clothes/footwear after farm practicals protect students and flocks.

**Labelled diagram (draw and label):** A poultry record page with columns DATE, BIRDS PRESENT, DEATHS, FEED (kg), EGGS COLLECTED, EGGS BROKEN, SALES, EXPENSES; below it three formula boxes FCR, LAYING % and MORTALITY % with worked examples.

| Measure | Formula | Teaching example |
|---|---|---|
| FCR | Feed eaten ÷ weight gain | 3.6 ÷ 1.8 = 2.0 |
| Laying % | Eggs/day ÷ hens × 100 | 400 ÷ 500 × 100 = 80% |
| Mortality % | Deaths ÷ started × 100 | 20 ÷ 1,000 × 100 = 2% |
| Cost/egg | Total cost ÷ eggs | ₦180,000 ÷ 6,000 = ₦30 |

Summary: Poultry performance is measured by FCR, laying %, mortality % and unit cost from daily records, supported by hygienic egg handling, all-in/all-out and biosecurity audit.

Practice:
1. Broiler eats 4.5 kg feed, gains 2.25 kg. Calculate FCR.
2. 350 eggs from 500 hens in a day. Calculate laying %.
3. 30 deaths from 1,500 chicks. Calculate mortality %.
4. Total cost ₦240,000, eggs 8,000. Calculate cost per egg.

Answers:
1. FCR = 4.5 ÷ 2.25 = 2.0 (teaching example).
2. 350 ÷ 500 × 100 = 70% (teaching example).
3. 30 ÷ 1,500 × 100 = 2% (teaching example).
4. ₦240,000 ÷ 8,000 = ₦30 per egg (teaching example).'),
(3, 'Ruminant enterprise: feeding budgets and growth records', '["3", "Ruminant enterprise: feeding budgets and growth records", "Estimate dry-matter needs, feed budgets and weight gain", "Feed-budget/growth calculations", "Calculators, weighing-tape pictures, charts"]'::jsonb, '- **Week 3 — Ruminant enterprise:** Dry-matter intake, feed budget, liveweight/gain, fattening/dairy records. Activities: Budget calculations. Resources: Calculators, charts.', 'TOPIC: Ruminant enterprise management

Meaning: Ruminants (cattle, goats, sheep) digest fibrous feeds in a four-compartment stomach. A feed budget plans how much feed dry matter animals need for a period so shortages are foreseen.

Dry matter and feed budgeting:
1. Dry matter (DM) is feed weight without water; fresh grass is mostly water, so rations/budgets compare feeds by DM, not fresh weight alone.
2. Teaching estimate: a ruminant may eat about 3% of liveweight as DM daily, varying with species, age, production and feed quality — exact feeding follows veterinary/nutritionist guidance.
3. Teaching example: 40 kg goat × 3% = 1.2 kg DM/day. For 20 goats for 30 days: 1.2 × 20 × 30 = 720 kg DM needed for the month, before wastage allowance.
4. Add wastage/storage allowance and safety margin in real budgets, record feed in/out, and buy/conserve before dry-season scarcity raises prices.

Growth, fattening and dairy records:
1. Average daily gain = (final weight − initial weight) ÷ days. Teaching example: goat grows 12 kg to 18 kg in 60 days, gain = 6 ÷ 60 = 0.1 kg/day (100 g/day).
2. Weighing uses scales where available or girth tape estimates by trained adults; same time of day/conditions improves comparison, and handling is calm with escape route.
3. Fattening finishes animals for meat with energy-rich feeding, health care and housing over a planned period; profit depends on purchase price, feed cost, gain, mortality and sale price.
4. Dairy records track milk per animal/day, lactation length, feed, breeding/calving dates and health events; sudden milk drop, udder swelling/heat or abnormal milk is reported for veterinary care, milk from treated/sick animals handled only as veterinary guidance directs.

Housing, health and safety stepped up:
1. Ruminant housing needs dry lying area, shade, ventilation, non-slip floors, clean water, feed troughs that reduce waste/contamination and separation for sick/young animals.
2. Parasite/disease programmes (vaccination, deworming, dipping/spraying) are planned with veterinary workers and done by trained adults; students record dates and observe from safe distance.
3. Minerals/salt licks and clean water support health; sudden feed changes cause digestive upset, so new feeds are introduced gradually under adult direction.
4. Never stand directly behind cattle/sheep/goats; approach from the side where the animal can see you, keep gates latched, and never enter pen with aggressive/breeding males.

**Labelled diagram (draw and label):** A feed-budget flow: ANIMAL LIVEWEIGHT 40 kg → DM NEED 3% = 1.2 kg/day → HERD 20 goats → 30 DAYS → TOTAL 720 kg DM, with side boxes WASTAGE ALLOWANCE.

| Calculation | Formula | Teaching example |
|---|---|---|
| Daily DM need | Liveweight × 3% | 40 × 0.03 = 1.2 kg/day |
| Monthly herd DM | Daily × animals × days | 1.2 × 20 × 30 = 720 kg |
| Average daily gain | Weight gain ÷ days | 6 ÷ 60 = 0.1 kg/day |

Summary: Ruminant budgets compare feed by dry matter, estimate needs from liveweight with wastage allowance, and track growth/milk records under calm handling and veterinary-led health programmes.

Practice:
1. Define dry matter and why budgets use it.
2. A 30 kg goat eats about 3% liveweight DM daily. Calculate daily DM.
3. Ten 30 kg goats for 20 days: calculate DM needed before wastage.
4. Sheep grows 20 kg to 26 kg in 50 days. Calculate average daily gain.

Answers:
1. Feed weight without water; fresh feeds vary in water, DM allows fair comparison.
2. 30 × 0.03 = 0.9 kg DM/day (teaching example).
3. 0.9 × 10 × 20 = 180 kg DM (teaching example).
4. Gain 6 kg ÷ 50 = 0.12 kg/day (120 g/day) (teaching example).'),
(4, 'Aquaculture and apiculture management II', '["4", "Aquaculture and apiculture management II", "Calculate stocking, feeding rate and survival; explain honey hygiene", "Pond/hive management calculations", "Pond/hive diagrams, calculators"]'::jsonb, '- **Week 4 — Fish/bee management II:** Stocking density, biomass/feeding rate, survival %, water quality, honey harvest hygiene. Activities: Pond calculations.', 'TOPIC: Fish and bee enterprise management

Meaning: Aquaculture is rearing aquatic organisms such as fish in ponds/tanks/cages. Apiculture is keeping bees for honey, wax and pollination.

Pond management calculations:
1. Stocking density = number of fish ÷ pond area/volume. Teaching example: 1,000 fingerlings in 200 m² pond = 1,000 ÷ 200 = 5 fish/m²; suitable density depends on species, water, aeration and management.
2. Biomass = number of fish × average weight. Teaching example: 1,000 fish averaging 100 g (0.1 kg) gives 1,000 × 0.1 = 100 kg biomass.
3. Feeding rate teaching example: at 3% biomass daily, feed = 100 × 0.03 = 3 kg/day, split into meals as directed; exact ration follows species/size/feed label and water conditions.
4. Survival percentage = fish harvested ÷ fish stocked × 100. Teaching example: 900 harvested from 1,000 stocked = 90% survival.

Water quality and fish health:
1. Fish need dissolved oxygen; signs of low oxygen include gasping at surface at dawn, reduced feeding and deaths — report immediately, adults manage aeration/water exchange.
2. Water quality factors include temperature, pH, ammonia from waste/uneaten feed, turbidity and pollution; test kits are used as directed and records kept.
3. Overfeeding wastes money and pollutes water; feed is given where fish can be observed, uneaten feed/dead fish reported and removed by adults.
4. Pond safety: slippery/drowning hazard — no student enters pond, leans over deep edges, handles hooks/nets unsupervised or works alone near water; life jacket/rescue equipment where school/farm policy requires.

Bee management and honey hygiene:
1. Colony records track hive condition, brood, honey stores, pests/disease signs and harvest dates; inspections/harvest are by trained adults in protective clothing with smoker used safely away from dry vegetation.
2. Honey harvest hygiene: clean hands/equipment, food-grade covered containers, strain/filter as taught, label source/date, store sealed away from chemicals/heat; never add water/sugar and call it pure honey.
3. Students with bee-sting allergy keep safe distance and follow medical plan; never disturb hives, swarms or wild nests, and report swarms to adults/beekeepers.
4. Bees pollinate crops; pesticide spraying near flowering crops/hives harms bees and is adult/agricultural-extension directed only, with beekeepers informed.

**Labelled diagram (draw and label):** A pond cross-section: WATER surface, fish at feeding area, INLET and OUTLET screened, pond bottom with waste layer labelled REMOVE/REPORT, grassed bank, fence and NO ENTRY sign; side formula boxes.

| Calculation | Formula | Teaching example |
|---|---|---|
| Stocking density | Fish ÷ area | 1,000 ÷ 200 = 5 fish/m² |
| Biomass | Fish × average weight | 1,000 × 0.1 kg = 100 kg |
| Daily feed | Biomass × feeding % | 100 × 3% = 3 kg/day |
| Survival % | Harvested ÷ stocked × 100 | 900 ÷ 1,000 × 100 = 90% |

Summary: Fish management calculates stocking, biomass, feeding rate and survival while protecting water quality and pond safety; bee work is adult-handled with hygienic honey handling and allergy care.

Practice:
1. 800 fingerlings in 160 m² pond. Calculate stocking density.
2. 800 fish average 50 g. Calculate biomass in kg.
3. Feeding at 4% biomass: calculate daily feed.
4. 720 fish harvested from 800 stocked. Calculate survival %.

Answers:
1. 800 ÷ 160 = 5 fish/m² (teaching example).
2. 800 × 0.05 kg = 40 kg (teaching example).
3. 40 × 0.04 = 1.6 kg/day (teaching example).
4. 720 ÷ 800 × 100 = 90% (teaching example).'),
(5, 'Feed resources, ration economics and storage', '["5", "Feed resources, ration economics and storage", "Cost a ration, judge alternative feedstuffs and calculate storage losses", "Ration-costing and feed-store checklist", "Calculators, sealed samples/pictures"]'::jsonb, '- **Week 5 — Feed economics:** Least-cost awareness, ration costing, alternative feedstuff safety, storage losses. Activities: Costing/checklist. Resources: Calculators, sealed.', 'TOPIC: Feed resources and ration economics

Meaning: Feed resources are all materials animals eat — pasture, hay, silage, crop residues, grains, protein meals, minerals and formulated feeds. Ration economics compares nutrient value with cost.

Ration costing:
1. Cost per kg of mixed ration = sum of (proportion × price per kg) for each ingredient. Teaching example: 70% maize at ₦500/kg plus 30% soybean meal at ₦900/kg gives (0.70 × 500) + (0.30 × 900) = 350 + 270 = ₦620/kg.
2. Cheapest ration is not always most profitable: poor protein/energy, toxins or low intake reduce growth/eggs/milk and raise cost per unit product.
3. Least-cost formulation (awareness) uses computer/nutritionist balancing of nutrients, ingredient limits and prices; students cost simple mixtures, adults/nutritionists set real rations.
4. Feed cost per unit product links Week 2–4 records: e.g. feed cost divided by eggs, kg gain, litres milk or kg fish shows efficiency better than feed price alone.

Alternative feedstuffs and safety:
1. Crop residues (maize stover, groundnut haulms, cassava peels properly processed by adults) and agro-industrial by-products (palm kernel cake, wheat offal, brewers'' grains where available) can reduce cost when quality/safety are known.
2. Aflatoxin from mouldy maize/groundnut harms animals and can enter milk/eggs/meat; reject mouldy, musty, insect-infested or chemical-contaminated feed — never taste feed to test it.
3. Some feeds contain anti-nutritional/toxic substances needing correct processing (e.g. cassava cyanide, raw soybean inhibitors); processing and inclusion rates are adult/nutritionist directed only.
4. New feedstuffs are introduced gradually, in small proportion, watching intake, droppings, production and health; sudden change causes digestive upset/refusal.

Storage and losses:
1. Store feed dry, cool, ventilated, on pallets away from walls, in labelled sealed containers/bags, separated from chemicals/fuel; first-in-first-out rotation prevents old stock spoiling.
2. Storage loss percentage = quantity lost ÷ quantity stored × 100. Teaching example: 50 kg lost from 1,000 kg stored = 50 ÷ 1,000 × 100 = 5% loss.
3. Rodents, insects, moisture and theft cause losses; controls include proofing, traps by adults, inspection records, locked store and stock cards.
4. Feed-store safety: no climbing stacks, lift with legs/team help, dust masks where directed, wash hands after handling, chemicals never stored above/with feed.

**Labelled diagram (draw and label):** A feed store plan: pallets with labelled MAIZE and SOYBEAN MEAL bags away from walls, FIRST-IN-FIRST-OUT arrows, locked door, stock card on wall, separate locked CHEMICAL cupboard outside feed area, ventilation.

| Item | Calculation/check | Teaching example |
|---|---|---|
| Ration cost/kg | Σ proportion × price | 0.70×₦500 + 0.30×₦900 = ₦620 |
| Storage loss % | Lost ÷ stored × 100 | 50 ÷ 1,000 × 100 = 5% |
| Feed quality | Smell, mould, insects, moisture | Reject mouldy/musty feed |
| Stock rotation | First-in-first-out | Oldest labelled stock used first |

Summary: Ration economics costs mixtures by proportion and price and judges profit by cost per unit product; alternative feeds need toxin/processing care, and dry, labelled, rotated storage cuts losses.

Practice:
1. Ration: 60% maize at ₦500/kg, 40% soybean meal at ₦1,000/kg. Calculate cost/kg.
2. 80 kg lost from 2,000 kg stored. Calculate storage loss %.
3. Why can cheapest ration be unprofitable?
4. State three feed-storage rules.

Answers:
1. (0.60 × 500) + (0.40 × 1,000) = 300 + 400 = ₦700/kg (teaching example).
2. 80 ÷ 2,000 × 100 = 4% (teaching example).
3. Poor nutrients/toxins/low intake reduce production and raise cost per egg/kg gain/litre.
4. Any three: dry/cool/ventilated, pallets off floor, labelled/sealed, FIFO, locked, chemicals separate, inspection/stock cards.'),
(6, 'Animal health management II: surveillance and biosecurity', '["6", "Animal health management II: surveillance and biosecurity", "Plan quarantine, vaccination cold-chain awareness and outbreak response", "Disease-surveillance/biosecurity audit", "Health posters, programme charts"]'::jsonb, '- **Week 6 — Health management II:** Surveillance, quarantine, cold chain, antimicrobial resistance, outbreak investigation. Activities: Biosecurity audit. Resources: Posters, charts.', 'TOPIC: Animal health management — surveillance and biosecurity

Meaning: Disease surveillance is systematic watching, recording and reporting of animal health to detect outbreaks early. Biosecurity is all measures preventing disease entering or spreading within a farm.

Surveillance and early warning:
1. Daily observation checks appetite, water intake, droppings, breathing, movement, egg/milk production and deaths; records reveal change before crisis.
2. Warning signs needing immediate adult/veterinary report: sudden deaths, many animals sick together, abortion storms, blisters/sores, severe diarrhoea, nervous signs, drop in eggs/milk or unusual wild-bird deaths near poultry.
3. Outbreak investigation by veterinary authorities traces source, contacts, movements, feed/water and recent introductions; students provide records, never move animals/products against restriction orders.
4. Notifiable diseases are serious diseases that must be reported to veterinary authorities by law/policy; never hide outbreaks to sell animals quickly — that spreads disease and breaks trust/law.

Quarantine, vaccination and cold chain:
1. Quarantine isolates new/returning/sick animals away from main herd/flock for a veterinary-directed period with separate feeding/equipment and care last in daily routine.
2. Vaccination trains immunity against specific diseases; programme, product, dose, route and timing are veterinary-directed and adult-administered — students learn purpose/records, not technique.
3. Cold chain keeps vaccines at required temperature from manufacturer to animal using refrigerators/cool boxes/ice packs as directed; broken cold chain, expired or frozen-where-not-allowed vaccine may fail — adults check labels/indicators.
4. Records show animal/group, disease, vaccine batch/expiry, date, administrator and next due date; withdrawal periods for meat/milk/eggs after treatment are veterinary/label directed and strictly obeyed.

Antimicrobial resistance and safe medicine use:
1. Antimicrobial resistance occurs when microbes survive medicines that once killed them, making infections harder to treat in animals and humans.
2. Causes include unnecessary use, wrong dose/duration, poor-quality drugs and use without diagnosis; prevention by hygiene, vaccination, nutrition and biosecurity reduces medicine need.
3. Medicines are bought from approved sources, stored locked/labelled away from feed/food, used only on veterinary direction and never shared between species/farms casually.
4. Students never dose, inject, mix chemicals/dips or dispose of medicine containers; empty containers/sharps are adult-handled through approved routes.

**Labelled diagram (draw and label):** A biosecurity farm gate plan: outer VISITOR point, footbath/boot-change area (adult-managed), fence, QUARANTINE pen separated downwind, main houses, feed store, sick-animal isolation pen, dead-animal REPORT point with phone symbol, arrows showing visitor/feed/quarantine routes.

| Measure | Purpose | Student role |
|---|---|---|
| Daily observation/records | Early warning | Observe, record, report |
| Quarantine | Stop new disease entry | Keep distance, separate equipment as directed |
| Vaccination/cold chain | Specific immunity | Learn records; adults administer |
| Movement restriction | Stop outbreak spread | Obey orders, provide records |
| Safe medicine use | Prevent resistance/residues | Never dose/inject/dispose |

Summary: Surveillance detects change early, quarantine/vaccination/cold chain prevent disease, outbreak restrictions stop spread, and veterinary-directed medicine use limits antimicrobial resistance and residues.

Practice:
1. Define surveillance and biosecurity.
2. State four outbreak warning signs.
3. What is cold chain and why does it matter?
4. How does misuse of antimicrobials cause resistance risk?

Answers:
1. Surveillance is systematic watching/recording/reporting health; biosecurity prevents disease entry/spread.
2. Any four: sudden deaths, many sick together, abortions, blisters/sores, severe diarrhoea, nervous signs, production drop.
3. Keeping vaccines at required temperature to use; breaks/expiry can make vaccine fail.
4. Unnecessary/wrong use selects surviving microbes, making infections harder to treat.'),
(7, 'Livestock products: quality, cold chain and traceability', '["7", "Livestock products: quality, cold chain and traceability", "Grade/pack/label products and explain cold chain/HACCP awareness", "Product quality/traceability exercise", "Sealed samples/pictures, labels"]'::jsonb, '- **Week 7 — Product quality:** Grading, packaging/labelling, cold chain, traceability, HACCP awareness. Activities: Quality exercise. Resources: Sealed samples, labels.', 'TOPIC: Livestock product quality and traceability

Meaning: Product quality is fitness, safety and consistency of eggs, milk, meat, fish or honey for consumers. Traceability is ability to follow a product back to farm, batch and date.

Grading, packaging and labelling:
1. Egg grading sorts by size, shell cleanliness/soundness and internal quality awareness; cracked/leaking eggs are separated and never sold as table eggs.
2. Milk quality needs clean udders/hands/utensils, rapid cooling, covered food-grade containers and rejection of abnormal, sour or contaminated milk; pasteurisation (heat treatment by trained operators) kills many germs and extends safe life.
3. Meat/fish quality needs humane slaughter/processing in approved places by trained adults, inspection awareness, clean water/surfaces, rapid chilling and separation of raw products from ready-to-eat foods.
4. Labels show product name, producer, batch/date, net weight/volume, storage instruction and expiry/use-by where applicable; honest weights and no false claims build market trust.

Cold chain and food safety:
1. Cold chain keeps perishable products continuously chilled/frozen from production to consumer; breaks allow bacterial growth even if product is re-chilled later.
2. Temperature danger awareness: perishable foods left warm for long periods become unsafe; keep cold foods cold, hot foods hot, minimise transport time and use insulated boxes/ice where directed.
3. HACCP awareness (Hazard Analysis and Critical Control Points): identify hazards, set critical points (cooking/chilling temperature, cleanliness), monitor, correct and record — full plans are for trained food businesses.
4. Cross-contamination spreads germs from raw meat/fish, dirty hands/utensils or animals to ready foods; controls are handwashing, separate boards/knives, cleaning/disinfection by adults and pest proofing.

Traceability, standards and consumer trust:
1. Batch codes link product to farm, animal group/pond/hive, feed/health records, processing date and buyer, enabling recall if contamination is found.
2. Standards/certification awareness: approved slaughterhouses, dairy/egg handling rules, weights/measures and labelling laws protect consumers and honest producers; confirm current local requirements.
3. Value addition (yoghurt, cheese awareness, smoked/dried fish, packaged eggs/honey) raises income only when hygiene, packaging, costing and market demand are planned.
4. Students handle only sealed/clean samples as directed, wash hands before/after, never taste raw milk/meat/fish/egg products and report spoiled samples without opening them unnecessarily.

**Labelled diagram (draw and label):** A cold-chain flow for milk/eggs: FARM production → rapid COOLING → labelled BATCH container → insulated TRANSPORT → shop REFRIGERATOR → CONSUMER, thermometer symbols at each stage, red break mark labelled BREAK IN COLD CHAIN.

| Product | Quality checks | Safety control |
|---|---|---|
| Eggs | Size, clean sound shell, date | Separate cracked eggs, cool storage |
| Milk | Clean production, normal smell/appearance | Rapid cooling, pasteurisation by trained operators |
| Meat/fish | Approved processing/inspection awareness | Chilling, separate raw/ready foods |
| Honey | Clean extraction, sealed labelled jar | Food-grade containers, no adulteration |

Summary: Quality grading, honest labelling, unbroken cold chain, HACCP awareness and batch traceability protect consumers and earn trust; processing/slaughter/pasteurisation remain trained-adult work.

Practice:
1. Define traceability and cold chain.
2. Why are cracked eggs separated?
3. What does HACCP awareness involve?
4. State three label items for packaged honey/eggs.

Answers:
1. Traceability follows product to farm/batch/date; cold chain keeps perishables continuously chilled/frozen to consumer.
2. Cracks allow germs in and contents leak/contaminate others; unfit as table eggs.
3. Identify hazards, set/monitor critical control points, correct and record.
4. Any three: product name, producer, batch/date, net weight, storage instruction, expiry/use-by.'),
(8, 'Agribusiness, cooperatives and value chains', '["8", "Agribusiness, cooperatives and value chains", "Analyse profit/margin, marketing channels, credit/insurance awareness", "Enterprise analysis and cooperative plan", "Record books, calculators, mock receipts"]'::jsonb, '- **Week 8 — Agribusiness/value chains:** Profit/margin, channels, cooperatives, credit/insurance, ICT records. Activities: Enterprise analysis. Resources: Records, calculators.', 'TOPIC: Agribusiness, cooperatives and value chains

Meaning: Agribusiness is farming as a business linking production, processing, transport, finance and marketing. A value chain is all steps/actors adding value from inputs to consumer. A cooperative is a member-owned group working together for shared benefit.

Enterprise analysis:
1. Profit = total revenue − total cost. Teaching example: revenue ₦850,000, total cost ₦680,000, profit = ₦170,000 for the period, provided all costs (feed, labour, transport, depreciation awareness) are included.
2. Profit margin = profit ÷ revenue × 100. Teaching example: ₦170,000 ÷ ₦850,000 × 100 = 20% margin.
3. Break-even units = fixed costs ÷ (selling price − variable cost per unit). Teaching example: fixed costs ₦120,000, price ₦1,500, variable cost ₦900, contribution ₦600, break-even = 120,000 ÷ 600 = 200 units.
4. Cash flow tracks timing of money in/out; a profitable enterprise can fail if feed must be paid before eggs/animals are sold, so reserves/credit timing matter.

Value chains and marketing channels:
1. Chain actors include input suppliers, farmers, transporters, processors, wholesalers, retailers, consumers and support services (veterinary, finance, extension, ICT).
2. Marketing channels include farm-gate sale, local market, cooperative collection, processor contract, supermarket/institution supply and online orders with delivery — each differs in price, volume, quality demand and payment speed.
3. Market research checks buyer needs, competitor prices, seasonality (festivals, school terms, dry season) and quality standards before expanding production.
4. Contracts/agreements should state quantity, quality, price/formula, delivery, payment timing and dispute route in writing; students learn principles, adults sign/bind enterprises.

Cooperatives, finance and risk:
1. Cooperatives bulk-buy inputs, share equipment/transport, collect/process produce, negotiate prices and access training/finance; members follow bye-laws, keep records and elect leaders democratically.
2. Credit (loans) must match enterprise cash flow and be repaid with interest; compare total repayment, fees, collateral and penalties, never borrow for consumption against livestock income without a repayment plan.
3. Insurance awareness: livestock/crop insurance pays agreed compensation for covered losses (disease, theft, disaster) after premiums/conditions; confirm current products, exclusions and claim rules with approved providers.
4. Risk management spreads enterprises, keeps records/reserves, vaccinates/biosecures, insures where suitable and avoids putting all money into one batch/season.

**Labelled diagram (draw and label):** A value-chain flow: INPUT SUPPLIER → FARMER → COOPERATIVE COLLECTION → PROCESSOR → TRANSPORTER → RETAILER → CONSUMER, with support boxes VETERINARY, FINANCE, ICT/RECORDS below and money arrow back to farmer.

| Calculation | Formula | Teaching example |
|---|---|---|
| Profit | Revenue − total cost | ₦850,000 − ₦680,000 = ₦170,000 |
| Profit margin | Profit ÷ revenue × 100 | ₦170,000 ÷ ₦850,000 × 100 = 20% |
| Break-even units | Fixed ÷ (price − variable/unit) | ₦120,000 ÷ ₦600 = 200 units |

Summary: Agribusiness analysis measures profit, margin, break-even and cash flow; value chains/cooperatives improve market power, while careful credit, insurance awareness and risk spreading protect enterprises.

Practice:
1. Revenue ₦600,000, total cost ₦450,000. Calculate profit and margin.
2. Fixed costs ₦90,000, price ₦1,200, variable cost ₦700/unit. Calculate break-even units.
3. Name four value-chain actors.
4. Give three cooperative benefits.

Answers:
1. Profit ₦150,000; margin 150,000 ÷ 600,000 × 100 = 25% (teaching example).
2. Contribution ₦500; break-even 90,000 ÷ 500 = 180 units (teaching example).
3. Any four: input supplier, farmer, transporter, processor, wholesaler, retailer, consumer, support services.
4. Any three: bulk inputs, shared equipment/transport, collection/processing, price negotiation, training/finance access.'),
(9, 'BECE revision: all enterprises', '["9", "BECE revision: all enterprises", "Revise JSS 1–3 terms, diagrams, calculations and practical safety", "Revision stations; timed calculations", "Revision cards, calculators, charts"]'::jsonb, '- **Week 9 — BECE revision:** JSS 1–3 enterprises, diagrams, calculations, safety. No new topic. Resources: Revision cards, calculators.', 'TOPIC: BECE revision — Livestock Farming

Meaning: Revision is organised re-learning of earlier work for recall, calculation and application under examination conditions. BECE revision covers poultry, ruminants, pigs/small livestock, fish/bees, feeds, health, products and enterprise from JSS 1–3.

Enterprise revision map:
1. Animals/systems: breeds/types, housing/site, breeding/reproduction, production systems, climate-smart management and welfare.
2. Feeds/pasture: roughages/concentrates, pasture/hay/silage, Pearson square/formulation awareness, ration costing, dry-matter budgets and storage.
3. Health/products: parasites/diseases, vaccination/deworming programmes, surveillance/biosecurity, zoonosis, milk/meat/egg/fish/honey hygiene, cold chain/traceability.
4. Enterprise/records: performance measures (FCR, laying/mortality/survival %), profit/margin/break-even/cash flow, marketing/value chains/cooperatives.

Diagram, calculation and practical readiness:
1. Drill labelled diagrams: housing/site plan, mixed-farm plan, poultry record page, feed-budget flow, pond cross-section, feed store, biosecurity gate, cold-chain flow and value chain.
2. Calculation method: write formula, substitute numbers with units, calculate, state answer with unit and ''teaching example'' where prices/figures are assumed; check reasonableness (percentages 0–100, FCR positive).
3. Practical readiness: handwashing, calm animal observation, record completion, egg/product grading with clean/sealed samples, feed-store inspection and reporting sick/dead animals — never treatment/slaughter/chemical work.
4. Gestation/incubation, breed/product matching and disease/vector matching are high-yield recall: revise with flashcards and error log.

Answer technique for revision:
1. Define precisely with example; distinguish point-by-point; explain management steps in order with safety/welfare included.
2. Scenario questions: identify problem, immediate report/isolation/biosecurity action, veterinary route, record and prevention — never prescribe dose/treatment.
3. Timed practice: objective speed, structured theory points, calculation working shown; leave checking time for units/arithmetic.
4. Confirm real BECE format, calculator permission and practical materials with school/state authority.

**Labelled diagram (draw and label):** A revision wheel with five segments — ANIMALS/SYSTEMS, FEEDS/PASTURE, HEALTH, PRODUCTS, ENTERPRISE — each listing three key terms/formulas, centre BECE LIVESTOCK, outer ring DEFINITIONS · DIAGRAMS · CALCULATIONS · SAFETY.

| Area | Formulas/terms | Drill |
|---|---|---|
| Poultry/fish | FCR, laying %, mortality %, survival % | Record calculations |
| Ruminants/feeds | DM budget, daily gain, ration cost | Budget/costing working |
| Health/products | Quarantine, cold chain, traceability | Scenario steps in order |
| Enterprise | Profit, margin, break-even | Cash-flow/profit analysis |

Summary: BECE revision revisits JSS 1–3 enterprises through definitions, diagrams, formula-led calculations, practical safety and timed answers. No new topic is introduced.

Practice:
1. State gestation for goats/pigs and incubation for chicken eggs.
2. Pearson square revision: target 18% protein from maize 10% and soybean meal 46%. Parts of each?
3. 450 eggs from 600 hens; 15 deaths from 1,500 chicks. Calculate laying % and mortality %.
4. Revenue ₦720,000, cost ₦540,000. Calculate profit and margin.

Answers:
1. Goat about 5 months; pig about 114 days; chicken egg about 21 days.
2. Maize parts = 46 − 18 = 28; soybean parts = 18 − 10 = 8; total 36 parts (teaching example).
3. Laying 450 ÷ 600 × 100 = 75%; mortality 15 ÷ 1,500 × 100 = 1% (teaching examples).
4. Profit ₦180,000; margin 180,000 ÷ 720,000 × 100 = 25% (teaching example).'),
(10, 'Mock BECE-style examination and exam techniques', '["10", "Mock BECE-style examination and exam techniques", "Sit original mock under timed conditions and review marking guide", "Timed mock (objective + theory + practical)", "Mock paper, calculators if permitted, materials"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory/practical, marking guide, techniques. No new topic. Resources: Mock paper, directed materials.', 'TOPIC: Mock examination — Livestock Farming

Meaning: A mock examination is a timed practice paper in examination style. The paper below is original and past-question-style; it is not a BECE past paper and does not predict BECE questions.

Examination techniques:
1. Read instructions first: sections, questions to answer, timing, calculator/practical material permission; confirm real BECE format with school/state authority.
2. Budget time by marks: objective quickly, theory planned with points, calculations with formula/substitution/units, practical planned with safety sequence.
3. Command words: define, distinguish, explain, describe, calculate, discuss — answer exactly what is asked, with examples/safety where relevant.
4. Scenario answers act safely: report, isolate/quarantine as directed, biosecurity, veterinary route, records, prevention; never give drug doses/treatment/slaughter instructions.
5. Check arithmetic by reasonableness: percentages between 0–100, units present, money answers labelled teaching examples where figures are assumed.

Paper structure for this mock:
1. Section A: 20 objective questions, one correct option (A–D) each (suggested 1 mark each, 20 minutes).
2. Section B: theory/calculation — answer three structured questions (suggested 10 marks each, 45 minutes).
3. Section C: practical — complete one directed task (suggested 20 marks, 45 minutes) with safety assessed. Suggested timings/marks are for school mock use, not BECE claims.
4. Review with marking guide/error log; redo one calculation and one weak theory answer.

**Labelled diagram (draw and label):** An answer-planning frame: centre COMMAND WORD, branches DEFINITION/FORMULA, POINTS/WORKING, DIAGRAM/EXAMPLE, UNITS/CHECK, clock labelled TIME BY MARKS.

| Section | Task | Technique |
|---|---|---|
| A Objective | 20 questions | Eliminate wrong options, keep moving |
| B Theory/calculation | Answer 3 | Points in order, formula/working/units |
| C Practical | 1 directed task | Safety, records, presentation |
| Review | Marking guide/error log | Redo weak calculation/answer |

Summary: The mock rehearses objective speed, structured theory, checked calculations and practical safety under time, followed by marking-guide review. No new topic is introduced.

Practice:
Section A — Objective (choose A, B, C or D):
1. Semi-intensive system combines A. confinement only B. no feeding C. no housing D. housing with grazing/scavenging.
2. Manure washed into streams causes A. fertilisation B. water pollution C. vaccination D. traceability.
3. FCR is calculated as A. feed ÷ gain B. gain ÷ feed C. eggs ÷ hens D. deaths ÷ started.
4. 300 eggs from 400 hens is A. 25% B. 50% C. 75% D. 90%.
5. Dry matter is feed weight A. with all water B. after cooking C. in bags only D. without water.
6. A 50 kg animal at 3% DM needs A. 0.5 kg B. 1.0 kg C. 1.5 kg D. 5 kg daily.
7. Stocking density is A. fish ÷ area B. area ÷ fish C. feed ÷ biomass D. harvested ÷ stocked.
8. 1,000 fish averaging 0.2 kg have biomass A. 20 kg B. 100 kg C. 200 kg D. 2,000 kg.
9. Mouldy feed may contain A. aflatoxin B. vaccine C. honey D. chlorophyll only.
10. First-in-first-out storage means A. newest first B. oldest stock used first C. chemicals with feed D. no labels.
11. Quarantine is for A. selling sick animals B. isolating new/sick animals C. mixing ages D. hiding outbreaks.
12. Cold chain keeps A. vaccines/products at required temperature B. animals outdoors C. feed wet D. records secret.
13. Antimicrobial resistance is worsened by A. vaccination B. handwashing C. quarantine D. unnecessary/wrong medicine use.
14. Traceability links product to A. advert B. farm/batch/date C. weather only D. buyer age.
15. Cracked eggs should be A. sold as table eggs B. mixed with clean eggs C. washed and hidden D. separated/not sold as table eggs.
16. Profit equals A. revenue − total cost B. revenue + cost C. cost ÷ revenue D. price × units only.
17. A cooperative is A. member-owned group B. single trader C. government farm only D. disease programme.
18. Sick/dead animals must be A. eaten quickly B. sold cheaply C. reported, never eaten/sold D. buried by students.
19. Students must never A. wash hands B. keep records C. inject animals/give doses D. observe animals.
20. Goat gestation is about A. 21 days B. 5 months C. 114 days D. 11 months.

Section B — Theory/calculation (answer three):
1. (a) Distinguish extensive/semi-intensive/intensive systems. (b) Explain three climate adaptations. (c) State three welfare needs.
2. (a) Broiler eats 3.9 kg, gains 1.95 kg: calculate FCR. (b) 420 eggs from 600 hens: calculate laying %. (c) State four biosecurity audit points.
3. (a) 25 goats of 40 kg at 3% DM for 20 days: calculate DM needed. (b) Ration 75% maize at ₦400/kg + 25% soybean at ₦800/kg: calculate cost/kg. (c) State three storage rules.
4. (a) Define surveillance/quarantine/cold chain. (b) State four outbreak warning signs and actions. (c) Explain antimicrobial resistance prevention.
5. (a) Revenue ₦900,000, cost ₦675,000: calculate profit/margin. (b) Fixed ₦150,000, price ₦2,000, variable ₦1,250: calculate break-even. (c) Give three cooperative benefits.

Section C — Practical (complete one as directed):
1. Complete flock/pond record calculations from data supplied by the teacher, present formulas/working/units and one management recommendation.
2. Audit a feed store/biosecurity gate or grade sealed product samples, present checklist, hazards found and safe corrective actions.

Answers:
Section A key: 1 D, 2 B, 3 A, 4 C, 5 D, 6 C, 7 A, 8 C, 9 A, 10 B, 11 B, 12 A, 13 D, 14 B, 15 D, 16 A, 17 A, 18 C, 19 C, 20 B.
Section B marking guide (covers all five options; candidates answer three; suggested 10 marks each): 1(a) Low-input free range; housing+grazing; confined controlled. (b) Any three: shade/ventilation/water, stored feed/water, raised housing, evacuation route. (c) Any three: food, water, shelter/shade, space, prompt care, calm handling. 2(a) FCR 3.9 ÷ 1.95 = 2.0. (b) 420 ÷ 600 × 100 = 70%. (c) Any four: gate/fence, visitor control, dedicated boots, rodent/bird proofing, clean water, feed storage, quarantine. 3(a) Per goat 40 × 3% = 1.2 kg/day; total 1.2 × 25 × 20 = 600 kg DM. (b) (0.75 × 400) + (0.25 × 800) = 300 + 200 = ₦500/kg. (c) Any three: dry/cool/ventilated, pallets, labelled/sealed, FIFO, locked, chemicals separate. 4(a) Surveillance: systematic watching/recording/reporting; quarantine: isolating new/sick animals; cold chain: keeping vaccines/products at required temperature. (b) Any four: sudden deaths, many sick, abortions, blisters, severe diarrhoea, production drop; report, restrict movement, quarantine as directed, veterinary route, records. (c) Hygiene/vaccination/nutrition/biosecurity, veterinary-directed use only. 5(a) Profit ₦225,000; margin 225,000 ÷ 900,000 × 100 = 25%. (b) Contribution ₦750; break-even 150,000 ÷ 750 = 200 units. (c) Any three: bulk inputs, shared transport/equipment, collection/processing, price negotiation, training/finance. All money/figure answers are teaching examples.
Section C marking guide (suggested 20 marks): safety/handwashing 5, accuracy/records or audit/grading 8, hazards/recommendations 4, presentation/evaluation 3.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'livestock-farming' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'digital-literacy', 'Digital Literacy', 'digital-literacy', 9, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Subject name:** official BEC name at JSS is Digital Technologies, not Digital Literacy. Confirm timetable/report-card/state-scheme name and align the cover before printing.\n2. **Pacing is an MOA scaffold, not a verified NERDC topic list.** Published sequences differ and older Computer Studies schemes place binary, logic, web development and AI across JSS2/JSS3 differently. Re-check against the live NERDC portal and approved state scheme before printing; do not label this \"the NERDC scheme\" until seen.\n3. **Equipment assumption:** shared computers/tablets are enough; no personal phone, account or home internet is needed. Every practical idea has an unplugged (paper) equivalent. Online work only supervised, on school/demo accounts; no student publishes personal information or a public website. HTML/CSS is written offline in a plain text editor; no hosting required.\n4. **Software/AI names** are generic with common examples; menus and tools change — concepts transfer. AI tools, if demonstrated at all, are teacher-led on demo accounts, with no student personal data entered.\n5. Term assumption: 10 teaching weeks; midterm/examination weeks sit outside these 10. Weeks 9–10 introduce no new topic: Week 9 is BECE revision/integration, Week 10 a mock in past-question style with original questions, answers and examination techniques."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Data representation', '["1", "Data representation", "Binary, bits/bytes, storage units, text/image encoding", "Binary conversion; file-size calculation"]'::jsonb, '- **Week 1 — Data representation:** Bits and bytes; binary counting and conversion both ways; storage units KB–TB; how text (character codes), images (pixels, colour depth) and sound are encoded; file-size calculations.', 'TOPIC: Binary, storage units and encoding text, images and sound

Meaning: A computer stores everything — text, pictures, music, programs — as numbers in binary: patterns of 0s and 1s. JSS1 introduced the computer system and JSS2 its files; this week explains what is inside those files. A **bit** is one binary digit (0 or 1), the smallest unit of data. Eight bits make one **byte**, enough for one character of text. Storage units grow in steps of about a thousand: kilobyte (KB), megabyte (MB), gigabyte (GB), terabyte (TB). For school calculations use 1 KB = 1,000 bytes, 1 MB = 1,000 KB, 1 GB = 1,000 MB, 1 TB = 1,000 GB (manufacturers'' decimal units; some systems use 1,024). All arithmetic in this source uses decimal units.

Binary counting: Decimal (base 10) uses digits 0–9 with place values 1, 10, 100, 1,000. Binary (base 2) uses digits 0–1 with place values 1, 2, 4, 8, 16, 32, 64, 128. To convert binary to decimal, add the place values where the digit is 1. To convert decimal to binary, repeatedly divide by 2 and read remainders from bottom to top, or subtract the largest place value that fits.

Worked examples:
1. Binary 101101 = 32 + 8 + 4 + 1 = **45** in decimal. (Places: 32,16,8,4,2,1 → digits 1,0,1,1,0,1.)
2. Decimal 29 to binary: 29 = 16 + 8 + 4 + 1 → digits for 16,8,4,2,1 are 1,1,1,0,1 → **11101**. Check: 16+8+4+0+1 = 29 ✓.
3. File size: a photo of 2.5 MB = 2.5 × 1,000 = **2,500 KB**. A 16 GB memory card holds about 16,000 MB, so about 16,000 ÷ 2.5 = **6,400** such photos (ignoring formatting space).

Encoding:
1. **Text:** each character has a code number (ASCII for basic English letters/digits; Unicode for all world languages including Yoruba, Hausa and Igbo characters with tone marks). "A" is code 65, binary 01000001.
2. **Images:** a bitmap image is a grid of pixels; each pixel stores a colour number. Colour depth = bits per pixel: 1 bit = 2 colours, 8 bits = 256 colours, 24 bits = about 16.7 million colours. File size ≈ width × height × colour depth ÷ 8 bytes. Example: 1,000 × 500 pixels at 24 bits = 1,000 × 500 × 3 bytes = 1,500,000 bytes ≈ **1.5 MB** uncompressed. Compression (JPEG/PNG) shrinks this.
3. **Sound:** sound waves are sampled — measured thousands of times per second — and each sample stored as a number. Higher sample rate/bit depth = better quality, larger file. MP3-style compression discards sounds humans barely hear.

Why binary? Electronic circuits have two reliable states — on/off, high/low voltage. Two states are easy to build, copy without error, and combine with logic (Week 2). Everything digital is built from that simplicity.

Summary: Bits and bytes measure data; binary place values double each step, and conversion both ways must be fluent. Text, images and sound are all encoded as numbers, so resolution, colour depth and sample rate decide file size and quality.

Practice:
1. Convert to decimal: (a) 1101, (b) 100101.
2. Convert to binary: (a) 18, (b) 50.
3. How many bytes in 3 MB (decimal units)? How many 500 KB files fit on a 2 GB card?
4. An image is 800 × 600 pixels, 24-bit colour. Estimate uncompressed size in bytes and MB.
5. Explain why computers use binary rather than decimal.

Answers:
1. (a) 8+4+0+1 = 13. (b) 32+0+0+4+0+1 = 37.
2. (a) 16+2 → 10010. (b) 32+16+2 → 110010.
3. 3 MB = 3,000 KB = 3,000,000 bytes. 2 GB = 2,000,000 KB; 2,000,000 ÷ 500 = 4,000 files.
4. 800 × 600 × 3 = 1,440,000 bytes ≈ 1.44 MB.
5. Circuits have two reliable states (on/off); binary matches them, is easy to store/copy accurately, and supports logic operations.'),
(2, 'Computer architecture and logic', '["2", "Computer architecture and logic", "CPU, memory hierarchy, logic gates, truth tables", "Fetch–execute in outline; AND/OR/NOT"]'::jsonb, '- **Week 2 — Computer architecture and logic:** CPU parts (control unit, ALU, registers, cache); RAM/ROM and secondary storage hierarchy; fetch–decode–execute in outline; AND, OR, NOT gates and truth tables.', 'TOPIC: CPU, memory hierarchy and logic gates

Meaning: JSS1 named CPU/memory parts and JSS2 covered hardware care/operating systems — those definitions are recap here. New this week is inside the machine: how the central processing unit (CPU) actually works, where data waits at each speed level, and the logic gates from which all processing is built.

The CPU: The CPU is the brain that executes program instructions. Its parts:
1. **Control unit (CU):** directs operations — fetches instructions, decodes them, coordinates other parts.
2. **Arithmetic and logic unit (ALU):** performs calculations (+, −, ×, ÷) and logical comparisons (AND, OR, NOT, greater/less).
3. **Registers:** tiny, fastest storage inside the CPU holding the current instruction and data.
4. **Cache:** small fast memory near the CPU holding frequently used data, so the CPU rarely waits for RAM.
Clock speed (gigahertz, GHz) is how many cycles per second the CPU runs; more cores means several instructions processed in parallel. Speed also depends on cache size and architecture — GHz alone does not decide performance.

Fetch–decode–execute cycle: Repeated billions of times per second: (1) **Fetch** the next instruction from RAM into a register; (2) **decode** what it means; (3) **execute** it in the ALU or move data; then fetch the next. Programs are simply long lists of such instructions (JSS1–JSS2 coding).

Memory hierarchy (fastest/smallest to slowest/largest):
| Level | Example | Properties |
|---|---|---|
| Registers/cache | Inside/near CPU | Fastest, tiny, volatile |
| RAM | Main memory | Fast, gigabytes, volatile — lost when power off |
| Secondary storage | SSD, hard disk, memory card | Slowest, largest, non-volatile — files live here |
ROM/firmware (often flash memory today) sits outside this speed ladder: non-volatile, holding start-up instructions. Volatile means contents vanish without power. When you open a document (JSS2 files), it is copied from secondary storage into RAM; saving copies it back. That is why unsaved work is lost in a power cut, and why more RAM lets a computer run more programs smoothly.

Logic gates: Gates take binary inputs (0/1) and produce one binary output by a fixed rule. They are the building blocks of the ALU and all circuits.
| Gate | Rule | Truth table (A,B → output) |
|---|---|---|
| AND | Output 1 only if both inputs 1 | 0,0→0; 0,1→0; 1,0→0; 1,1→1 |
| OR | Output 1 if either/both inputs 1 | 0,0→0; 0,1→1; 1,0→1; 1,1→1 |
| NOT | Reverses the single input | 0→1; 1→0 |
Worked example: A = 1, B = 0. A AND B = 0 (not both 1). A OR B = 1 (at least one 1). NOT A = 0. Combined: (A OR B) AND (NOT B) = 1 AND 1 = **1**. Logic appears in programs too: `IF age >= 18 AND hasID = true` is an AND gate in words (JSS1 conditions).

Summary: The CPU (CU, ALU, registers, cache) runs the fetch–decode–execute cycle; data moves through a hierarchy from registers to secondary storage, trading speed against size and permanence. AND, OR and NOT gates, described by truth tables, build all computation and mirror program conditions.

Practice:
1. State the functions of the control unit and the ALU.
2. Arrange fastest to slowest: RAM, cache, SSD, registers.
3. Distinguish volatile from non-volatile memory, with one example each.
4. A = 0, B = 1. Find A AND B, A OR B, NOT B, and (A OR B) AND (NOT A).
5. Why is unsaved work lost when power fails, but saved files survive?

Answers:
1. CU fetches/decodes instructions and coordinates operations; ALU performs arithmetic and logical operations.
2. Registers, cache, RAM, SSD.
3. Volatile loses contents without power (RAM); non-volatile retains them (ROM/SSD).
4. AND = 0; OR = 1; NOT B = 0; (0 OR 1) AND (NOT 0) = 1 AND 1 = 1.
5. Open work sits in volatile RAM; saving copies it to non-volatile secondary storage.'),
(3, 'Algorithms: searching, sorting, testing', '["3", "Algorithms: searching, sorting, testing", "Linear/binary search, bubble sort, pseudocode, debugging", "Trace an algorithm; test data"]'::jsonb, '- **Week 3 — Algorithms: searching, sorting, testing:** Linear and binary search; bubble sort tracing; flowcharts/pseudocode at examination level; decomposition; testing with normal, boundary and erroneous data; debugging.', 'TOPIC: Searching and sorting algorithms, pseudocode and testing

Meaning: JSS1–JSS2 coding built programs from sequence, variables, conditions, loops, functions and lists. An **algorithm** is a precise step-by-step method for solving a problem, independent of any programming language. This week studies two classic algorithm families and how to prove a program works.

Searching: Finding an item in a list.
1. **Linear search:** check each item in order until found or list ends. Works on any list; slow for long lists — up to n checks for n items.
2. **Binary search:** only on a **sorted** list. Check the middle item; if target is smaller, discard the right half, if larger discard the left half; repeat. Each step halves the list, so 1,000 items need at most about 10 checks (2^10 = 1,024).
Convention: take the lower middle of the remaining list. Worked trace — binary search for 42 in [5, 12, 19, 26, 33, 42, 58, 71]:
Middle (4th) = 26; 42 > 26, keep right half [33, 42, 58, 71]. Middle = 42 → found in **2 checks**. Linear search would need 6 checks. Harder trace — search for 71: middle 26 → keep [33, 42, 58, 71]; lower middle 42 → keep [58, 71]; lower middle 58 → keep [71]; middle 71 → found in 4 checks.

Sorting: Arranging a list in order. **Bubble sort** repeatedly passes through the list swapping neighbouring items that are out of order; largest values "bubble" to the end each pass.
Worked trace — bubble sort [5, 2, 8, 1], ascending:
Pass 1: 5,2 swap → [2,5,8,1]; 5,8 ok; 8,1 swap → [2,5,1,8].
Pass 2: 2,5 ok; 5,1 swap → [2,1,5,8]; 5,8 ok.
Pass 3: 2,1 swap → [1,2,5,8]. Sorted. Exam questions ask you to trace passes exactly like this — show the list after each pass, never jump to the answer.

Pseudocode and flowcharts: Pseudocode is structured plain language (`SET total = 0`, `FOR each mark`, `IF mark >= 50 THEN`). Flowcharts draw the same logic: oval = start/end, rectangle = process, diamond = decision, parallelogram = input/output, arrows = flow. Both let you design and check logic before coding (decomposition: split the problem into smaller sub-problems, each solved by a function — JSS2).

Testing and debugging: A program that runs is not necessarily correct. Test with:
1. **Normal data:** typical valid inputs (mark 65).
2. **Boundary data:** values at limits (mark 0, 50, 100 — exactly at pass mark).
3. **Erroneous data:** invalid inputs the program should reject (mark −5, 150, text instead of number).
**Debugging** is finding and fixing errors: syntax errors (language rules broken — program will not run), logic errors (runs but wrong answer — found by testing/tracing), runtime errors (crashes during running, e.g. dividing by zero).

Summary: Linear search checks in order; binary search halves a sorted list and is far faster. Bubble sort swaps neighbours pass by pass. Pseudocode/flowcharts design the logic; normal, boundary and erroneous test data prove it; debugging removes syntax, logic and runtime errors.

Practice:
1. Trace binary search for 19 in [3, 9, 14, 19, 27, 35, 48]. How many checks?
2. Trace one full pass of bubble sort (ascending) on [7, 3, 9, 4].
3. Why must a list be sorted before binary search?
4. Give normal, boundary and erroneous test data for a program accepting ages 5–18 for a school club.
5. Distinguish syntax, logic and runtime errors with one example each.

Answers:
1. Middle = 19 → found in 1 check. (List of 7, middle is 4th item.)
2. 7,3 swap → [3,7,9,4]; 7,9 ok; 9,4 swap → [3,7,4,9].
3. Discarding half the list is only valid if order guarantees the target cannot be in the discarded half.
4. Normal: 12. Boundary: 5 and 18 (and just outside: 4, 19). Erroneous: −3, 200, "ten".
5. Syntax: missing bracket/keyword, will not run. Logic: uses + instead of ×, wrong answer. Runtime: division by zero during running.'),
(4, 'Web development', '["4", "Web development", "HTML structure, CSS styling, accessibility, usability", "Tags, selectors, good web design"]'::jsonb, '- **Week 4 — Web development:** HTML document structure and common tags; links, images, lists, tables; CSS selectors, colour, fonts, layout in outline; accessibility and usability; evaluating a web page.', 'TOPIC: HTML, CSS, accessibility and usability

Meaning: JSS2 introduced networks and web creation (basic tags are recap). New this week is building pages properly: HTML for structure and content, CSS for presentation. Separating the two means one stylesheet can restyle a whole site, and content stays readable on any device.

HTML essentials: HTML (HyperText Markup Language) marks up content with tags, most in opening/closing pairs. A page skeleton:
`<!DOCTYPE html>` declares the document; `<html>` wraps everything; `<head>` holds title/metadata; `<body>` holds visible content. Common tags: `<h1>`–`<h6>` headings (one h1 per page), `<p>` paragraph, `<a href="...">` link, `<img src="..." alt="...">` image with alternative text, `<ul>/<ol>` with `<li>` lists, `<table>` with `<tr>` rows and `<td>` cells, `<strong>`/`<em>` emphasis. Attributes (href, src, alt) give extra information inside the opening tag. Tags must nest correctly and close in reverse order; browsers forgive some errors, examinations do not.

CSS essentials: CSS (Cascading Style Sheets) styles elements through selectors and declarations: `p { color: blue; font-size: 16px; }` makes all paragraphs blue. Selectors target element names (`p`), classes (`.warning` — reusable), or IDs (`#header` — one element). Properties control colour, font, size, spacing (margin/padding), borders and layout. "Cascading" means later/more specific rules override earlier ones. Inline styles inside a tag work but are poor practice for a whole site; a separate stylesheet is professional.

Accessibility and usability: A good page works for everyone:
1. **Alt text** describes images for screen readers and slow connections.
2. **Heading order** (h1 then h2…) lets assistive technology navigate; never skip levels for looks — use CSS for size.
3. **Colour contrast:** text must stand out from background; never convey meaning by colour alone.
4. **Readable layout:** clear navigation, consistent menus, links that describe their destination ("Download timetable", not "click here"), pages that adapt to phone screens (responsive design).
5. **Performance and honesty:** compressed images, no misleading pop-ups, accurate information, contact details, last-updated date.

Worked example — spotting faults: A page has three `<h1>` headings, images without alt text, pale yellow text on white, and links labelled "click here". Faults: heading structure broken (one h1, then h2/h3); images inaccessible; contrast too low to read; link text meaningless out of context. Fixes use semantic headings, alt attributes, dark text on light background, descriptive links.

Summary: HTML structures content with correctly nested tags and attributes; CSS styles it through selectors and declarations from a separate stylesheet. Accessibility (alt text, heading order, contrast) and usability (navigation, descriptive links, responsive layout) decide whether a page truly works.

Practice:
1. Write the HTML for a heading "Our School", a paragraph, and a link to "timetable.html" labelled "View timetable".
2. What does `h2 { color: green; }` do, and what are its selector and declaration?
3. Distinguish class and ID selectors.
4. State four accessibility features of a good web page.
5. Why keep CSS in a separate stylesheet rather than styling each tag?

Answers:
1. `<h1>Our School</h1>` `<p>...</p>` (any sensible paragraph text) `<a href="timetable.html">View timetable</a>`.
2. Makes all h2 headings green. Selector: h2. Declaration: color: green.
3. Class (.name) styles many elements; ID (#name) styles one unique element.
4. Any four: alt text, correct heading order, strong contrast, meaning not by colour alone, descriptive links, responsive layout, keyboard/screen-reader navigation.
5. One change restyles the whole site consistently; content and presentation stay separate and maintainable.'),
(5, 'Data analysis and visualisation', '["5", "Data analysis and visualisation", "Data cleaning, functions, pivot-style summaries, chart choice", "Interpret data; choose correct chart"]'::jsonb, '- **Week 5 — Data analysis and visualisation:** Collecting and cleaning data; spreadsheet functions for analysis (AVERAGE, MAX/MIN, COUNTIF/SUMIF in outline); sorting/filtering; choosing bar, line, pie and scatter charts; drawing conclusions and spotting misleading charts.', 'TOPIC: Cleaning data, analysing with spreadsheets and choosing charts

Meaning: JSS1–JSS2 spreadsheets calculated and charted; JSS2 databases stored records. Analysis is the step beyond: turning raw data into a trustworthy conclusion. It follows a pipeline — collect, clean, analyse, visualise, conclude — and errors early in the pipeline poison everything after.

Cleaning data: Real data arrives messy. Cleaning means removing duplicate records, fixing inconsistent formats (dates as 3/4/26 vs 03-04-2026), correcting obvious typos in categories ("Lagos", "lagos", "Lagoss" are one place), handling missing values honestly (exclude or flag, never invent), and checking ranges (a mark of 150 or age of 300 is an error, Week 3 erroneous data). Always keep the raw data unchanged and clean a copy, so mistakes can be traced.

Analysing: Spreadsheet tools now answer questions: AVERAGE, MAX, MIN (JSS1–JSS2 recap) for summary; new are COUNTIF/SUMIF/AVERAGEIF to summarise by category (e.g. count of students scoring at least 50); sorting to rank; filtering to isolate a group; pivot-style summary tables to cross-tabulate (class × grade). Databases (JSS2) answer the same questions with queries over many records. State the question first, then choose the tool — never compute everything and hope a conclusion appears.

Choosing charts:
| Chart | Best for | Avoid when |
|---|---|---|
| Bar/column | Comparing categories | Showing change over long time |
| Line | Change/trend over time | Comparing unrelated categories |
| Pie | Parts of a whole (few slices) | Many slices or similar values |
| Scatter | Relationship between two number variables | Categories or time series |
Every chart needs a title, labelled axes with units, and a sensible scale. Misleading charts truncate the vertical axis to exaggerate differences, use 3-D effects that distort sizes, or cherry-pick dates. Examination questions show a chart and ask what conclusion is — and is not — justified.

Worked example: Class test marks (out of 20): 12, 15, 9, 18, 15, 7, 15, 20, 11, 8.
1. Mean = (12+15+9+18+15+7+15+20+11+8) ÷ 10 = 130 ÷ 10 = **13**.
2. Mode = **15** (three times). Range = 20 − 7 = **13**. Median: sorted 7,8,9,11,12,15,15,15,18,20 → middle pair 12 and 15 → **13.5**.
3. COUNTIF at least 10: marks ≥10 are 12,15,18,15,15,20,11 = **7 of 10 students (70%)**.
Conclusion with evidence: "Most students (70%) scored at least half marks; mean 13/20; but range 13 shows wide spread, so weaker students need support." Numbers plus interpretation — that is analysis.

Summary: Clean a copy of raw data first, then analyse with functions, filters and summaries driven by a stated question. Bar compares categories, line shows trends, pie shows parts of a whole, scatter shows relationships; titles, labels and honest scales make charts trustworthy.

Practice:
1. List four data-cleaning tasks.
2. Marks: 6, 10, 10, 14, 20. Find mean, mode, median and range.
3. Choose a chart: (a) rainfall each month for a year, (b) votes for four class captains, (c) share of school budget by department, (d) height against arm span for 30 students.
4. Two values, 100 and 93, are drawn on a bar chart whose vertical axis starts at 90, so the bars appear in ratio 10:3 — one looks over three times the other. Explain the deception.
5. Write a one-sentence conclusion, with evidence, from question 2''s marks.

Answers:
1. Any four: remove duplicates, standardise formats/categories, fix typos, handle missing values, check ranges/outliers.
2. Mean = 60 ÷ 5 = 12. Mode = 10. Median = 10. Range = 20 − 6 = 14.
3. (a) Line; (b) bar; (c) pie; (d) scatter.
4. Truncating the axis exaggerates small differences visually: drawn lengths 10 vs 3 suggest a 3.3× difference when values differ by only 7. Bar lengths must match values, so axes start at zero.
5. Example: "Average performance is 12/20 with most marks clustered at 10, but a range of 14 shows very uneven attainment." (Any evidence-based sentence.)'),
(6, 'AI, cloud and IoT', '["6", "AI, cloud and IoT", "How AI learns, cloud services, sensors/IoT, limits", "Emerging-tech uses, benefits, risks"]'::jsonb, '- **Week 6 — AI, cloud and IoT:** What AI is/is not; training data and bias; cloud storage/computing models in outline; Internet of Things sensors and smart devices; benefits, risks and human responsibility.', 'TOPIC: Artificial intelligence, cloud computing and the Internet of Things

Meaning: Three technologies reshaping work and school life. Understanding what they actually do — and their limits — is now basic digital literacy, examined at awareness level.

Artificial intelligence: AI systems perform tasks that seem to need human intelligence: recognising speech/faces, translating languages, recommending videos, generating text/images, diagnosing from scans. Most modern AI is **machine learning**: instead of following only hand-written rules, the system learns patterns from huge amounts of **training data**, then applies those patterns to new cases. Consequences:
1. AI is only as good as its data: biased or wrong training data produces biased or wrong outputs (**bias**).
2. AI can produce confident but false answers ("hallucinations"); outputs must be checked against reliable sources.
3. AI does not understand or care; responsibility for decisions stays with humans.
4. Personal data fed into AI tools may be stored/reused — never enter private information (JSS2 cybersecurity).
Good uses: translation, accessibility (speech-to-text), tutoring practice, detecting fraud patterns, weather forecasting. Poor uses: submitting AI work as your own (plagiarism, Week 8), trusting medical/legal answers unchecked, fake images/videos (**deepfakes**) deceiving voters or classmates.

Cloud computing: Using computing services — storage, software, processing — over the internet from a provider''s servers instead of only your own device. JSS2 file management now extends to cloud drives: files sync across devices, sharing is by link with permissions, and providers back up data. Models in outline: software as a service (online documents/email), platform/infrastructure services for developers. Benefits: access anywhere, no large upfront hardware cost, automatic updates/backup, easy collaboration. Risks: needs internet, subscription costs, provider outages, privacy/security depends on provider and your password discipline (strong unique passwords, two-factor authentication — JSS2).

Internet of Things (IoT): Everyday objects with sensors and internet connection that collect and exchange data: smart meters, wearable health trackers, farm soil-moisture sensors, traffic cameras, smart locks. A sensor measures (temperature, motion, location), sends data for processing, and may trigger action (switch on irrigation, alert the owner). Benefits: automation, early warnings, saving water/energy. Risks: many devices collect personal data, weak default passwords invite hacking, dependence on networks/power.

Worked example — judging a claim: "Our AI app predicts exactly which students will fail." Critique: prediction from patterns is probability, not certainty; training data may reflect past bias; labelling students can harm them; a human teacher must review and support, not punish. Technology assists judgement; it does not replace it.

Summary: AI learns patterns from training data, inheriting its bias and sometimes inventing falsehoods, so humans verify and remain responsible. Cloud services trade local control for access, backup and collaboration. IoT sensors automate and warn but collect data and need securing.

Practice:
1. Define machine learning and training data.
2. Give two reasons AI output must be checked by humans.
3. State three benefits and two risks of cloud storage for a school.
4. Explain IoT with one Nigerian farming or home example, naming sensor, data and action.
5. What is a deepfake, and why is it a civic danger?

Answers:
1. Machine learning: systems improving at tasks by learning patterns from data. Training data: examples used to teach those patterns.
2. Any two: biased/wrong training data, hallucinated false answers, no understanding/responsibility, outdated knowledge.
3. Benefits any three: access anywhere, backup, collaboration/sharing, automatic updates, low upfront cost. Risks any two: internet dependence, subscription cost, outages, privacy/security.
4. Example: soil-moisture sensor measures dryness, sends readings by mobile network, triggers irrigation pump or alerts farmer. (Any valid sensor–data–action chain.)
5. AI-generated fake audio/video of a real person; can deceive voters, damage reputations and spread false news.'),
(7, 'Design thinking and digital projects', '["7", "Design thinking and digital projects", "Empathise–define–ideate–prototype–test; project planning", "Project stages; prototype evaluation"]'::jsonb, '- **Week 7 — Design thinking and digital projects:** Five design-thinking stages; defining a problem for a real school user; planning tasks/time/resources; building a prototype (document, spreadsheet, web page or program); testing, feedback and iteration; presenting the project.', 'TOPIC: Design thinking, prototyping and managing a digital project

Meaning: Every earlier strand — documents, spreadsheets, databases, media, web pages, programs — now combines in one project for a real user. Design thinking is the method professionals use to build the right thing, not just build a thing right.

Five stages:
1. **Empathise:** understand the user — interview/observe them. Who exactly has the problem? (School librarian tracking borrowed books; class teacher recording attendance.)
2. **Define:** state the problem precisely: "The librarian needs to know, within one minute, which books are overdue." A vague problem produces a vague product.
3. **Ideate:** generate several possible solutions before choosing — spreadsheet, database, web page, program — judging cost, skills and time.
4. **Prototype:** build a quick, rough version to test the idea: sample screens, dummy data, paper mock-up. A prototype is for learning, not for keeping.
5. **Test and iterate:** user tries the prototype; collect feedback; improve and repeat. Iteration — cycles of test-and-improve — is normal, not failure.

Project planning: Break the project into tasks (decomposition, Week 3), order them, estimate time, assign roles in a team, and set milestones. Keep a project log: decisions, problems, fixes, test results (Week 3 test data). Manage risks: save/backup versions (JSS2 files, Week 6 cloud), keep scope small enough to finish, agree what "done" means before starting. Evaluate the final product against the defined problem and user feedback — not against how impressive it looks.

Worked example — mini project: Problem: class captain spends 15 minutes daily marking attendance on paper and totalling weekly. Prototype: spreadsheet with student names, daily present/absent marks, COUNTIF totals per student and per day (Week 5), conditional formatting flagging three absences. Test: captain uses it for a week with dummy then real data; feedback — names hard to find → sort alphabetically and freeze top row; totals correct against paper check. Iterate, then present: problem, prototype, test evidence, improvements, remaining limits (needs a charged device; paper backup retained).

Summary: Empathise, define, ideate, prototype, test-and-iterate turns a user''s real problem into a working digital product. Planning tasks, logging decisions, backing up and evaluating against the original problem make the project manageable and examinable.

Practice:
1. List the five design-thinking stages in order.
2. Rewrite vaguely — "make a good app for school" — as a precise problem definition for a named user.
3. Why build a rough prototype instead of the final product immediately?
4. State four items a project log should record.
5. A team''s product looks beautiful but the user cannot complete the main task. Evaluate it.

Answers:
1. Empathise, define, ideate, prototype, test (and iterate).
2. Example: "The school nurse needs to find a student''s emergency contact within one minute during break time." (Named user, task, measurable need.)
3. To test the idea cheaply and learn from user feedback before investing time in a full build; early changes cost little.
4. Any four: tasks/milestones, decisions and reasons, problems and fixes, test data/results, user feedback, version/backup record.
5. It fails its purpose: evaluation is against the defined problem and user success, not appearance; iterate on usability first.'),
(8, 'Digital rights, data protection and careers', '["8", "Digital rights, data protection and careers", "Privacy law in outline, IP, professional ethics, careers", "Rights/responsibilities; digital careers"]'::jsonb, '- **Week 8 — Digital rights, data protection and careers:** Personal data and consent; Nigeria''s data-protection framework in outline; copyright, plagiarism and licensing revisited at examination depth; professional ethics; digital careers and pathways to senior-secondary Digital Technologies.', 'TOPIC: Digital rights, data protection, intellectual property and digital careers

Meaning: JSS2 cybersecurity protected accounts and devices; this week covers rights and duties in law and work — the rules that make digital life fair, and the careers it opens.

Personal data and protection: Personal data is any information identifying a person: name, photo, phone number, location, health/financial records, biometric data (fingerprint/face). Nigeria''s data-protection framework (Nigeria Data Protection Act 2023, overseen by the Nigeria Data Protection Commission, NDPC) rests on principles every student should know: collect only what is needed, with **consent** where required; use it only for the stated purpose; keep it accurate and secure; do not keep it longer than needed; respect people''s rights to see, correct and in many cases delete their data. A school holding student records, or an app holding contacts, is a data controller with legal duties — and a qualifying breach must be notified to the NDPC within 72 hours, not hidden.

Intellectual property (IP): Creations of the mind — writing, music, images, software, designs — belong to their creators. **Copyright** protects original works automatically; copying music, films, textbook pages or code without permission/licence is infringement, even if no money changes hands. **Plagiarism** is presenting others'' work (including AI output, Week 6) as your own. Legal routes: permission, licences (JSS2 software licensing; Creative Commons for shared works), public domain, brief quotation with credit for study. Trademarks protect brand names/logos; patents protect inventions (awareness level).

Professional ethics: Digital professionals hold power over data and systems. Ethics means: honesty with clients/users, confidentiality, no unauthorised access even "to test", disclosing errors/breaches, building accessible products (Week 4), and refusing work designed to deceive or harm. Codes of conduct from professional bodies formalise this; reputation is a career asset.

Digital careers and pathways: Software developer, data analyst, cybersecurity specialist, network engineer, UI/UX designer, digital marketer, IT support technician, AI/machine-learning engineer, cloud architect, digital content creator — most combine technical skill with communication, mathematics and domain knowledge (health, finance, agriculture, education). Pathways run through senior-secondary Digital Technologies and science/commercial subjects, then university/polytechnic, professional certifications, apprenticeships and portfolios of real projects (Week 7). Beware scams: genuine employers do not demand payment for jobs or training slots from applicants.

Summary: Personal data must be collected minimally, with consent, used as stated, secured and deletable on rightful demand. Copyright and plagiarism rules protect creators, including against uncredited AI use. Ethical conduct and a project portfolio open real digital careers — never pay for a job.

Practice:
1. Define personal data and give four examples.
2. State four data-protection principles.
3. Distinguish copyright infringement from plagiarism.
4. Give three rules for using images/music/code legally in a school project.
5. Name four digital careers and one school subject, besides Digital Literacy, that supports each.

Answers:
1. Information identifying a person. Examples any four: name, photo, phone, location, health/financial record, fingerprint.
2. Any four: minimal collection, consent, stated purpose only, accuracy, security, limited retention, rights to access/correct/delete.
3. Infringement: using protected work without permission/licence. Plagiarism: presenting another''s (or AI''s) work as your own, even if copyright is not breached.
4. Any three: use own/licensed/public-domain material, seek permission, follow licence terms, credit sources, quote briefly for study.
5. Any four careers with sensible supporting subjects, e.g. developer–Mathematics, data analyst–Mathematics/Statistics, cybersecurity–Mathematics/Physics, UX designer–Art/English, digital marketer–English/Commerce.'),
(9, 'BECE revision and integration', '["9", "BECE revision and integration", "JSS1–JSS3 strands linked; mixed worked questions", "Whole-course consolidation"]'::jsonb, '- **Week 9 — BECE revision and integration:** No new topic. The JSS1–JSS3 course as one system — hardware, software, data, networks, coding, safety — with linked questions across all three years.', 'TOPIC: BECE revision — the JSS1–JSS3 course as one system

Meaning: BECE examines the whole course, and its best questions link strands: a web page that displays database records, a spreadsheet analysing sensor data, a program that must also be secure and legal.

The integrated system:
1. **Hardware and data (JSS1 system; JSS2 care; JSS3 Weeks 1–2):** Input/process/output/storage; binary representation; CPU cycle and memory hierarchy; troubleshooting and backup.
2. **Software and productivity (JSS1–JSS2):** Operating systems, files and licensing; word processing, presentations, spreadsheets, databases, digital media — chosen by task, not habit.
3. **Networks and web (JSS1 internet; JSS2 networks; JSS3 Week 4):** Communication, web structure/presentation, accessibility; cloud services and IoT extend the network to data and devices (Week 6).
4. **Coding and algorithms (JSS1–JSS3 Week 3):** Sequence, variables, conditions, loops, functions, lists, events; searching/sorting; testing and debugging.
5. **Data and decisions (JSS3 Week 5):** Clean, analyse, visualise, conclude — with honest charts.
6. **Safety, rights and ethics (JSS1 safety; JSS2 cybersecurity; JSS3 Week 8):** Passwords, privacy, data protection, copyright, professional conduct.
7. **Projects (Week 7):** Design thinking binds all strands into a tested product for a real user.

Linked worked questions:
1. A 3 MB image is emailed over a connection transferring 500 KB per second. Time = 3,000 KB ÷ 500 = **6 seconds** (decimal units, ignoring overhead).
2. Binary 110010 = 32+16+0+0+2+0 = **50**. Logic: A=1,B=1 → A AND B = 1, NOT A = 0.
3. Spreadsheet: `=AVERAGE(B2:B11)` averages ten marks; `=COUNTIF(B2:B11,">=50")` counts passes. A line chart then shows class average by term — trend, so line is correct.
4. Program trace: `SET total=0; FOR n IN [4,7,9]: total=total+n` → total = 20. Boundary test: empty list should give 0, not crash.

Common BECE traps:
1. RAM is volatile, ROM/SSD non-volatile — never reverse them.
2. Binary search needs a sorted list; bubble-sort traces show every pass.
3. HTML = structure, CSS = presentation; alt text is accessibility, not decoration.
4. Pie charts show parts of a whole; trends need line charts; truncated axes deceive.
5. AI output is checked, credited and never submitted as your own work.
6. Strong unique passwords + two-factor authentication; never share personal data to "win" prizes.
7. File-size units: state decimal (1,000) or binary (1,024) convention used.

Summary: One system runs through three years — hardware representing data in binary, software and networks moving it, code and analysis making it useful, safety and law keeping it fair, projects proving it for a user. BECE rewards candidates who connect the strands and calculate/trace accurately.

Practice (integrated):
1. Convert 101011 to decimal, and 37 to binary.
2. A database stores library books; a web page displays overdue books. Name one database feature and one HTML/CSS feature used, and one data-protection duty.
3. Trace bubble sort pass 1 (ascending) on [9, 4, 6, 2].
4. Marks average rises each term for two years. Choose and justify a chart; name one way it could mislead.
5. State three checks before trusting an AI-generated answer for homework.

Answers:
1. 32+0+8+0+2+1 = 43. 37 = 32+4+1 → 100101.
2. Database: query/filter on due date (or table/field/record). Web: table/list markup, CSS styling, alt text. Duty: protect borrower personal data, consent/purpose/security (any one).
3. 9,4 swap → [4,9,6,2]; 9,6 swap → [4,6,9,2]; 9,2 swap → [4,6,2,9].
4. Line chart — shows trend over time. Mislead: truncated axis, cherry-picked terms, unlabelled units (any one).
5. Any three: verify against textbook/reliable source, check calculations/dates, look for bias/invented references, rewrite in own words with credit.'),
(10, 'Mock examination', '["10", "Mock examination", "Original past-question-style paper, answers, techniques", "Timed BECE rehearsal"]'::jsonb, '- **Week 10 — Mock examination:** No new topic. Original past-question-style objective and theory paper under timed conditions, full answers/marking points, and examination techniques.', 'TOPIC: Mock BECE — original past-question-style practice and examination techniques

Examination techniques:
1. **Read instructions first:** questions to answer, time, answer-sheet rules.
2. **Budget time** by marks; leave checking time. Do not stall on one tracing question.
3. **Answer as asked:** "list" = points, "explain" = developed points, "trace" = show every step/pass, "calculate" = working with units.
4. **Show working:** binary place values, sort passes, search halves, formula results — method marks survive a slipped final answer.
5. **Objective:** eliminate wrong options, watch "NOT/EXCEPT", never leave blanks.
6. **Theory:** definition first, one point per line, example where it helps. Code/pseudocode must be exact — brackets and keywords count.
7. **Check:** conversions reverse-checked, truth tables complete, all required questions attempted.

Mock paper — Section A: Objective (choose the correct option). Questions are original MOA questions in BECE style, not copied from any past paper.
1. Binary 1010 in decimal is (a) 8 (b) 10 (c) 12 (d) 1010.
2. Which memory is volatile? (a) ROM (b) SSD (c) RAM (d) memory card.
3. The ALU performs (a) printing (b) arithmetic and logic operations (c) storage (d) networking.
4. Binary search requires the list to be (a) long (b) sorted (c) numeric (d) duplicated.
5. In HTML, `<a href="page.html">` creates (a) an image (b) a heading (c) a link (d) a table.
6. CSS is used for (a) structure (b) presentation/styling (c) database queries (d) binary conversion.
7. Best chart for parts of a whole is (a) line (b) scatter (c) pie (d) bar only.
8. Machine learning systems learn from (a) training data (b) passwords (c) logic gates only (d) cloud storage.
9. A = 1, B = 0: A AND B equals (a) 1 (b) 0 (c) 10 (d) 2.
10. Presenting AI output as your own work is (a) licensing (b) plagiarism (c) prototyping (d) debugging.

Section B: Theory (answer all)
1. (a) Convert 110101 to decimal and 45 to binary. (b) A photo is 4 MB; how many fit on a 2 GB card (decimal units, ignoring formatting)?
2. (a) State functions of control unit, ALU, cache and RAM. (b) Complete truth values: A=0,B=1 → A AND B, A OR B, NOT A.
3. (a) Trace binary search for 27 in [6, 11, 18, 27, 34, 45, 52], stating checks. (b) Trace bubble sort pass 1 (ascending) on [8, 3, 7, 5]. (c) Give normal, boundary and erroneous test data for marks 0–100.
4. (a) Write HTML for an h1 "Science Club" and an image "lab.jpg" with alt text "Students in the laboratory". (b) Write CSS making h1 blue. (c) State three accessibility features.
5. (a) Define personal data; state three data-protection principles. (b) Give two benefits and two risks of cloud storage. (c) Name two digital careers.

Answers — Section A:
1. (b) 8+2 = 10. 2. (c). 3. (b). 4. (b). 5. (c). 6. (b). 7. (c). 8. (a). 9. (b). 10. (b).

Answers — Section B (marking points):
1. (a) 32+16+0+4+0+1 = 53. 45 = 32+8+4+1 → 101101. (b) 2 GB = 2,000 MB; 2,000 ÷ 4 = 500 photos.
2. (a) CU fetches/decodes/coordinates; ALU arithmetic/logic; cache fast store for frequent data near CPU; RAM volatile main memory holding running programs/data. (b) AND = 0; OR = 1; NOT A = 1.
3. (a) Middle = 27 → found in 1 check. (b) 8,3 swap → [3,8,7,5]; 8,7 swap → [3,7,8,5]; 8,5 swap → [3,7,5,8]. (c) Normal e.g. 65; boundary 0 and 100 (just outside −1, 101); erroneous e.g. 150, −5, text.
4. (a) `<h1>Science Club</h1>` and `<img src="lab.jpg" alt="Students in the laboratory">`. (b) `h1 { color: blue; }`. (c) Any three: alt text, heading order, contrast, descriptive links, responsive layout.
5. (a) Information identifying a person; principles any three: minimal collection, consent, stated purpose, accuracy, security, limited retention, access/correction/deletion rights. (b) Benefits any two: access anywhere, backup, collaboration, updates. Risks any two: internet dependence, cost, outages, privacy/security. (c) Any two digital careers.

Summary: The mock rehearses objective accuracy, exact tracing/conversion working, precise code, and point-by-point theory under time. Review every lost mark against Weeks 1–9 and the JSS1–JSS2 sources, then repeat the paper type — not the same questions — until techniques are automatic.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'digital-literacy' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'history', 'History', 'history', 10, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS History curriculum in this run; re-check against the official document and the school''s approved textbook/BECE syllabus before printing.\n> 2. Early traditions (Moremi, Queen Amina and similar) combine oral tradition and later records; teach as tradition/evidence as the approved textbook gives them, not as proven fact in every detail.\n> 3. Sensitive history (civil war, coups, June 12 1993, insurgency, ethnic/religious conflict) must be taught factually without ethnic/religious bias. Name actors, dates and policies accurately; avoid praising/blaming whole peoples; no graphic detail.\n> 4. Fourth Republic/current-affairs outline must be updated only from approved text/reliable official sources before printing; do not turn notes into party campaigning. Confirm current office-holders/dates at print time.\n> 5. Confirm BECE syllabus emphasis in this state (some states examine History within Social Studies/Civic combinations) and adjust Weeks 9–10 accordingly.\n> 6. Maps are described in words only here; use the school atlas/wall map for locations. Oral-history interviews require permission, respectful questions and safeguarding — learners interview only known adults with school/family approval."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Enquiry II: oral history, heritage, digital sources', '["1", "Enquiry II: oral history, heritage, digital sources", "Plan ethical interview; verify online claims; explain heritage care", "Source verification", "Source chart"]'::jsonb, '- **Week 1 — Enquiry II:** Oral-history method/ethics, museums/archives/heritage preservation, digital/fake-news verification, corroboration applied. Activities: verification exercise.', 'TOPIC: Oral history, heritage preservation and digital verification

Meaning: JSS2 taught bias, corroboration and provenance. JSS3 applies enquiry: collecting oral history ethically, preserving heritage, and verifying digital claims. A historian today must handle a grandmother''s memory, a museum object and a viral phone video with the same questions: who made this, when, why, and how can it be checked?

Oral history method and ethics:
1. Prepare: choose topic/questions, get permission from interviewee and school/family, explain purpose, agree recording/notes. Interview only known adults; never go alone to strangers.
2. Ask open questions (What happened? How did people live then?), listen without interrupting, record exact words/dates/names, note where memory is uncertain.
3. Check: corroborate with other elders, documents, photographs, archaeology (JSS2). Memory can compress dates or mix events; respect the narrator while testing claims.
4. Thank, share findings back, store notes safely. Do not publish private family matters without consent.

Heritage preservation:
1. Heritage is what a community inherits and values: sites (walls, palaces, shrines/churches/mosques as heritage), objects, language, festivals, crafts, oral traditions.
2. Museums/archives preserve objects/documents with labels of provenance; looting/illegal export destroys context and evidence. Nigeria campaigns for return of looted artefacts, e.g. Benin Bronzes outline as taught.
3. Threats: neglect, development without survey, theft, conflict, climate. Protection: documentation, community care, law/enforcement, education.
4. Heritage belongs to identity and evidence; preserving it is not worshipping the past, it is keeping proof for the future.

Digital sources and fake news:
1. Viral does not mean true. Check: source account, date, original context, other independent reports, image reverse/context clues, emotional manipulation.
2. Old photos/videos recirculated as new events are common; a caption is a claim, not evidence.
3. AI/deepfake outline: audio/video can be fabricated; verify through trusted/official and multiple independent sources before sharing, especially in crises/elections.
4. Historian''s rule online: pause, provenance, corroborate, then share — or do not share.

| Source | Strength | Danger | Check |
|---|---|---|---|
| Oral interview | Lived experience, local detail | Memory/date mixing | Corroborate, note uncertainty |
| Museum object | Material evidence | Looted/lost context | Provenance label |
| Viral video | Speed, eyewitness claim | Old/fake/edited | Date, source, independent reports |

Summary: Ethical oral history needs permission, open questions, exact recording and corroboration. Heritage preservation protects sites/objects/language as identity and evidence. Digital claims need pause–provenance–corroboration before sharing.

Practice:
1. List four steps in ethical oral-history interviewing.
2. Why corroborate an elder''s account respectfully?
3. Give two heritage threats and two protections.
4. A viral video claims a crisis today. Give three verification checks.
5. Why does looting destroy historical evidence beyond stealing an object?

Answers:
1. Permission/purpose, open questions, exact recording, corroborate/thank/store. Accept four.
2. Memory may mix dates/events; checking strengthens, not insults, the account.
3. Neglect/theft/development/conflict; documentation, law, community care, education. Any two each.
4. Source/date/original context, independent reports, image/video context. Any three.
5. Context/provenance lost; object separated from site/people/date cannot tell full story.'),
(2, 'Pre-colonial intergroup relations', '["2", "Pre-colonial intergroup relations", "Explain trade/marriage/diplomacy/conflict resolution between peoples", "Cause-effect chart", "Map"]'::jsonb, '- **Week 2 — Intergroup relations:** Niger-Benue confluence, trade routes, intermarriage, diplomacy/tribute, wars and peace-making, shared festivals/crafts. Activities: chart.', 'TOPIC: Relations between Nigerian peoples before colonial rule

Meaning: JSS1/JSS2 studied kingdoms and political systems separately. JSS3 studies relations between them: Nigerian peoples traded, married, negotiated, fought and made peace long before amalgamation. Nigeria''s unity has pre-colonial roots as well as colonial borders.

Trade and movement:
1. Niger-Benue confluence (Lokoja area) linked north/south/east routes; Hausa, Nupe, Igala, Yoruba, Igbo, Efik/Ibibio and others exchanged salt, kola, cloth, metalwork, foodstuffs, slaves in later centuries (JSS1 slave trade) and ideas. [Outline; map work.]
2. Periodic markets and long-distance traders (including women traders) created trust, credit, language borrowing and town growth.
3. Crafts/technology spread through migration/apprenticeship: smithing, weaving, pottery, carving styles travelled and mixed.

Marriage, diplomacy and shared culture:
1. Intermarriage between ruling/trading families sealed alliances and created kinship across groups.
2. Diplomacy: envoys, tribute, gifts, treaties and oath-making settled disputes; marriages/festivals renewed ties.
3. Shared practices: age grades, masquerade/festival forms, proverbs, foods and loanwords show contact, while each people kept distinct identity/language.
4. Religion travelled peacefully and through state power: Islam across north/middle belt/Yorubaland, indigenous religions interacting locally (JSS1 contacts deeper).

Conflict and peace-making:
1. Wars occurred over trade routes, succession, tribute and territory (e.g. Oyo expansion, jihad-era conflicts outline). Do not romanticise: pre-colonial relations included violence and slavery.
2. Peace mechanisms: elders'' mediation, compensation/restitution, intermarriage, shared markets/shrines, treaty oaths.
3. Lesson: diversity with contact is old; conflict is not inevitable, and peace-making institutions matter.

| Relation | Example outline | Effect |
|---|---|---|
| Trade | Confluence/markets, kola-salt-cloth | Trust, towns, loanwords |
| Marriage/diplomacy | Alliance marriages, envoys/tribute | Kinship, dispute settlement |
| Culture/religion | Festivals, crafts, Islam spread | Shared forms, distinct identity |
| Conflict/peace | Route/succession wars; mediation | Harm, then restitution/treaty |

Summary: Pre-colonial Nigerian peoples were connected by trade, marriage, diplomacy, culture and religion, as well as conflict settled by mediation/compensation. Unity in diversity predates colonial borders.

Practice:
1. Why was Niger-Benue confluence important?
2. Give three goods/ideas exchanged between peoples.
3. How did intermarriage/diplomacy reduce conflict?
4. Give one conflict cause and two peace mechanisms.
5. Correct this claim: "Nigerian peoples never met before the British." Use evidence.

Answers:
1. River junction linking north/south/east trade and movement.
2. Salt, kola, cloth, metalwork, food, crafts, language/religion. Any three.
3. Created kinship/trust, envoys/treaty/tribute settled disputes.
4. Trade/succession/tribute/territory; mediation, compensation, intermarriage, treaty. 
5. False: markets, confluence trade, intermarriage, diplomacy, shared culture predate colonial rule.'),
(3, 'Colonial economy', '["3", "Colonial economy", "Explain cash crops, mining, tax, labour, transport, urbanisation", "Chart work", "Map, pictures"]'::jsonb, '- **Week 3 — Colonial economy:** Export crops, tin/coal, taxation, forced/migrant labour outline, rail/ports/roads, urbanisation, effects on food/crafts. Activities: chart.', 'TOPIC: Colonial economy and its effects

Meaning: JSS1 taught conquest/indirect rule; JSS2 pre-colonial economy. JSS3 explains how colonial rule reorganised production for export: cash crops, mining, taxation, labour migration, transport and urbanisation — with gains in infrastructure and heavy costs to farmers, crafts and food security.

Export production:
1. Cash crops for European industry: cocoa (west), palm produce (south-east/south), groundnuts/cotton (north), rubber/timber areas. Marketing boards/foreign firms controlled prices/exports outline as taught.
2. Mining: tin on Jos Plateau, coal at Enugu, later oil exploration; minerals exported with limited local processing.
3. Food crops received less support; farmers shifted land/labour to export crops, risking food shortage when prices fell (1930s Depression outline).

Tax, labour and transport:
1. Direct taxation (introduced/expanded under colonial rule, JSS2 Aba women context) forced need for cash, pushing people into wage labour/cash crops. Tax resistance occurred where imposed unfairly/without representation.
2. Labour: migrant, contract and in places forced labour for mines, plantations, rail/road building outline; harsh conditions, family separation, disease risks. Teach factually, no graphic detail.
3. Transport: railways (Lagos–Kano, Port Harcourt–Enugu/Kaduna outline), ports, roads built mainly to evacuate exports/import goods, also aiding internal movement/urban growth.

Towns and effects:
1. Urbanisation: Lagos, Kano, Ibadan, Enugu, Jos, Port Harcourt grew as trade/admin/mining centres; new jobs (clerks, teachers, drivers), newspapers, unions, nationalism (JSS1).
2. Local crafts faced imported-goods competition; some adapted, some declined. Money economy/currency replaced cowries/manillas over time (JSS2 currency).
3. Balanced judgement: infrastructure/education/urban jobs expanded, but economy served colonial export needs, profits left, farmers/miners bore tax/labour/price risks.

| Feature | Colonial aim | Nigerian effect |
|---|---|---|
| Cash crops/mines | Raw materials for Europe | Income + price/food risks |
| Tax/labour | Revenue, workforce | Cash need, migration, resistance |
| Rail/ports/roads | Evacuate exports | Movement, towns, nationalism |
| Imports | Market for European goods | Craft competition |

Summary: Colonial economy promoted export crops/mining, tax and migrant labour, and export transport, growing towns/nationalism while exposing farmers/miners to price, food and labour costs and draining profits.

Practice:
1. Match cocoa, palm produce, groundnuts, tin, coal to regions outline.
2. How did taxation push people into cash economy?
3. Why were railways/ports built, and what unintended Nigerian benefit followed?
4. Give two negative and two positive effects with evidence.
5. Why is balanced judgement better than "all good/all bad"?

Answers:
1. Cocoa west, palm south/south-east, groundnuts north, tin Jos Plateau, coal Enugu.
2. Tax payable in cash forced cash-crop/wage work.
3. Evacuate exports/import goods; aided internal movement, towns, unions/nationalism.
4. Negative price/food/labour/profit drain; positive infrastructure/jobs/education/urban growth. Evidence required.
5. Evidence shows both gains and costs to different groups; judgement must weigh them.'),
(4, 'African decolonisation compared', '["4", "African decolonisation compared", "Compare Ghana/Kenya/South Africa paths; Pan-Africanism", "Timeline comparison", "Map"]'::jsonb, '- **Week 4 — Decolonisation:** Pan-Africanism, Ghana 1957, Kenya Mau Mau/independence 1963, South Africa apartheid/end 1994, Nigeria support. Activities: comparison.', 'TOPIC: Decolonisation and Pan-Africanism

Meaning: JSS1/JSS2 traced Nigerian nationalism/independence. JSS3 compares Africa: Ghana''s negotiated path, Kenya''s armed struggle, South Africa''s long anti-apartheid struggle, united by Pan-Africanism — the idea that African peoples share interests and should cooperate.

Pan-Africanism:
1. Pan-Africanism grew from diaspora/African thinkers and congresses (Manchester 1945 outline), demanding freedom, equality and African unity. Kwame Nkrumah, Nnamdi Azikiwe and others linked national freedom to continental cooperation.
2. After independence it fed OAU 1963/AU 2002 and ECOWAS 1975 (JSS2 Nigeria in Africa).

Ghana and Kenya compared:
1. Ghana (Gold Coast): Nkrumah''s CPP mass politics, Positive Action, elections; independence 6 March 1957, first British colony in sub-Saharan Africa to gain independence, as commonly taught. Negotiated transfer after political pressure.
2. Kenya: settler land alienation, Mau Mau armed uprising (1952–60 outline), emergency/repression, Kenyatta leadership; independence 12 December 1963. Land grievance central.
3. Contrast: Ghana mainly mass party/election pressure; Kenya included major armed revolt over settler land. Both used organisation, press, unions and international pressure.

South Africa and Nigeria''s role:
1. Apartheid (1948–1994) legalised racial segregation/oppression; ANC resistance, Sharpeville 1960, Soweto 1976, sanctions, Mandela imprisonment/release 1990, first democratic election 1994, Mandela president. Outline, factual.
2. Nigeria supported liberation/sanctions and the anti-apartheid campaign as a supporter of the Frontline States (JSS2), showing independence used for African freedom.
3. Lessons: freedom paths differ by colonial system/settler presence; unity, organisation and international solidarity matter; independence begins, not ends, nation-building.

| Country | Colonial problem | Path | Independence/freedom |
|---|---|---|---|
| Ghana | British colony, cocoa economy | Mass party/elections | 6 Mar 1957 |
| Kenya | Settler land alienation | Mau Mau + politics | 12 Dec 1963 |
| South Africa | Apartheid state | Resistance/sanctions/negotiation | Democratic election 1994 |
| Nigeria | British regions/federalism | Nationalism/constitutions | 1 Oct 1960 |

Summary: Pan-Africanism linked African freedom struggles. Ghana won independence 1957 by mass politics, Kenya 1963 after Mau Mau/land struggle, South Africa ended apartheid in 1994 after resistance/sanctions. Nigeria supported liberation.

Practice:
1. Define Pan-Africanism and name two leaders linked to it.
2. Compare Ghana/Kenya paths in three points.
3. Order: Nigeria independence, Ghana independence, Kenya independence, South Africa democratic election.
4. What was apartheid and how did it end outline?
5. How did Nigeria support African liberation?

Answers:
1. African unity/shared interests/cooperation; Nkrumah, Azikiwe. Accept others taught.
2. Ghana mass party/elections/1957; Kenya settler land/Mau Mau/1963; both organisation/pressure.
3. Ghana 1957 → Nigeria 1960 → Kenya 1963 → South Africa 1994.
4. Legal racial segregation/oppression 1948–94; resistance, sanctions, Mandela release, 1994 election.
5. Sanctions/diplomatic support, frontline supporter, OAU/ECOWAS roles. Accept outline.'),
(5, 'Fourth Republic outline (1999– )', '["5", "Fourth Republic outline (1999– )", "Trace presidents/elections/reforms/challenges factually", "Timeline", "Chart"]'::jsonb, '- **Week 5 — Fourth Republic:** 1999 Obasanjo, Yar''Adua/Jonathan, Buhari, Tinubu outline; elections, reforms, security/economic challenges factual. Activities: timeline.', 'TOPIC: Nigeria''s Fourth Republic outline

Meaning: JSS2 ended with Fourth Republic beginning 29 May 1999. JSS3 outlines it since: elected presidents, democratic continuity, reforms and challenges. Outline only, factual, no party campaigning. Update office-holders/dates from approved/official sources before printing.

Presidents outline:
1. Olusegun Obasanjo (1999–2007): transition from military rule, debt relief Paris Club outline, telecoms/GSM expansion, anti-corruption agencies EFCC/ICPC created outline.
2. Umaru Musa Yar''Adua (2007–2010): rule-of-law/amnesty for Niger Delta militants outline; died in office 2010. Goodluck Jonathan (2010–2015): succeeded, elected 2011, lost 2015 election and conceded — peaceful transfer to opposition.
3. Muhammadu Buhari (2015–2023): elected 2015/2019, anti-corruption/security/economy agenda, recession/COVID period outline. Bola Ahmed Tinubu (2023– ): elected 2023, fuel-subsidy removal/exchange-rate reforms outline. [Verify current status at print.]
4. Democratic continuity since 1999 is Nigeria''s longest civilian stretch; elections every four years, courts decide disputes, military remains under civilian authority outline.

Reforms and challenges:
1. Gains outline: telecoms/internet growth, banking/fintech, creative industries, infrastructure projects, electoral technology (card readers/BVAS outline), local governance debates.
2. Challenges factual outline: insecurity (insurgency in north-east from 2009, banditry/kidnapping, farmer-herder conflicts), corruption, unemployment, inflation, power supply, ethnic/religious tensions. Name policies/actors, never blame whole peoples.
3. Citizens'' role: voting, tax, obeying law, holding leaders accountable peacefully, verifying news (Week 1).

| Period | President | Outline |
|---|---|---|
| 1999–2007 | Obasanjo | Transition, debt relief, GSM, EFCC/ICPC |
| 2007–2010 | Yar''Adua | Rule of law, Niger Delta amnesty |
| 2010–2015 | Jonathan | Succession, 2015 concession |
| 2015–2023 | Buhari | Security/anti-corruption agenda, COVID |
| 2023– | Tinubu | Subsidy/exchange reforms outline |

Summary: Fourth Republic since 1999 has maintained elected civilian rule through Obasanjo, Yar''Adua, Jonathan, Buhari and Tinubu outline, with telecoms/electoral gains and security/economic/corruption challenges.

Practice:
1. List Fourth Republic presidents in order with years outline.
2. Why was 2015 transfer significant?
3. Give two gains and two challenges with factual examples.
4. Why is democratic continuity since 1999 historically important?
5. State two citizen duties in a democracy.

Answers:
1. Obasanjo, Yar''Adua, Jonathan, Buhari, Tinubu with years as table.
2. Incumbent lost and conceded; peaceful transfer to opposition party.
3. Example GSM/fintech/BVAS; insecurity/inflation/power/unemployment. Evidence required.
4. Longest civilian stretch, regular elections, civilian control outline.
5. Vote, obey law/pay tax, peaceful accountability, verify news. Any two.'),
(6, '1999 Constitution & citizenship', '["6", "1999 Constitution & citizenship", "Explain rights, arms/tiers of government, elections", "Matching; scenarios", "Constitution chart"]'::jsonb, '- **Week 6 — Constitution/citizenship:** Supremacy, fundamental rights, executive/legislature/judiciary, federal/state/local, INEC/elections, civic duties. Activities: matching.', 'TOPIC: Constitution, rights, government and elections

Meaning: JSS2 traced constitutions to 1960. JSS3 studies the living constitution: 1999 Constitution (as amended), fundamental rights, arms/tiers of government, elections and citizenship duties. Outline only; legal detail in approved Civic/History text.

Constitution and rights:
1. Constitution is supreme law; any law/action inconsistent with it is void outline. It defines citizenship, government powers, rights and amendment process.
2. Fundamental human rights outline: life, dignity, personal liberty, fair hearing, privacy, thought/conscience/religion, expression, assembly/association, movement, freedom from discrimination, property. Rights have lawful limits (public safety/order) and courts enforce them.
3. Citizenship by birth, registration, naturalisation outline; dual citizenship rules for birth citizens outline as taught. Duties: obey law, pay tax, respect rights of others, defend/support nation lawfully, vote responsibly.

Arms and tiers:
1. Arms: Executive (President/governors, implement law), Legislature (National Assembly/State Houses of Assembly, make law/oversight), Judiciary (courts, interpret law/protect rights). Separation/checks prevent one arm dominating.
2. Tiers: Federal (defence, foreign affairs, currency), State (36 states + FCT outline), Local Government (774 LGAs outline, grassroots services). Federalism shares power (JSS2) with revenue/derivation debates outline.
3. Federal Character principle outline: public appointments reflect diversity to promote unity; merit/competence debate as taught.

Elections:
1. INEC (Independent National Electoral Commission) conducts federal/state elections outline; voters register, parties campaign, voting secret ballot, results collated, courts hear petitions.
2. Electoral integrity: no vote buying, violence, ballot snatching or fake news; accept lawful outcomes, challenge through courts peacefully.
3. Local/state elections and electoral bodies outline as taught; confirm current law (Electoral Act) before printing.

| Item | Outline |
|---|---|
| Supreme law | 1999 Constitution as amended |
| Rights | Life, liberty, fair hearing, expression, religion, movement… |
| Arms | Executive, Legislature, Judiciary |
| Tiers | Federal, 36 states+FCT, 774 LGAs outline |
| Elections | INEC, secret ballot, court petitions |

Summary: 1999 Constitution is supreme, protects fundamental rights, separates executive/legislature/judiciary, shares power federal/state/local, and provides INEC elections with court petitions. Citizenship joins rights to duties.

Practice:
1. What does constitutional supremacy mean?
2. List five fundamental rights and one lawful limit idea.
3. Match arms to functions.
4. Distinguish tiers with one function each.
5. Give three electoral-integrity rules.

Answers:
1. Constitution above all laws/actions; inconsistent ones void outline.
2. Any five from notes; limits for public safety/order/rights of others.
3. Executive implement, legislature make/oversight, judiciary interpret/protect.
4. Federal defence/currency, state-level services, local grassroots. Accept examples.
5. No vote buying/violence/fake news; secret ballot; court challenge peacefully. Any three.'),
(7, 'Economy since independence', '["7", "Economy since independence", "Trace oil, agriculture, SAP, diversification, development efforts", "Cause-effect chart", "Chart"]'::jsonb, '- **Week 7 — Economy since 1960:** Agriculture to oil, 1970s boom, SAP 1986, debt, diversification, technology/creative economy outline. Activities: chart.', 'TOPIC: Nigerian economy since 1960 outline

Meaning: JSS2/JSS3 Week 3 covered pre-colonial/colonial economy. This week traces independent Nigeria: agriculture-led 1960s, oil boom/dependence, structural adjustment, debt, and diversification into services/technology. Thematic outline; figures only from approved text.

Agriculture to oil:
1. 1960s: agriculture (cocoa, palm, groundnuts, cotton, rubber) earned exports/employment; regional marketing/development outline, food largely local.
2. Oil discovered Oloibiri 1956, exports grew 1970s; 1973/79 price booms funded infrastructure, universities, states, festivals outline — and encouraged neglect of agriculture/manufacturing, import dependence, corruption risks.
3. Oil dependence: government revenue/foreign exchange tied to one volatile price; price falls (1980s, 2014–16, 2020 outline) caused recession/debt pressure.

Adjustment and diversification:
1. Structural Adjustment Programme (SAP) 1986 under Babangida (JSS2): devaluation, subsidy/trade reforms, privatisation outline; intended efficiency, brought hardship/inflation debate.
2. Debt: Paris Club relief 2005 outline; later borrowing for infrastructure with sustainability debate. Figures/update from approved sources only.
3. Diversification efforts: agriculture revival, solid minerals, manufacturing, Nollywood/music, fintech/telecoms, tourism/heritage. Youth technology/creative work shows new economy, needing power/skills/finance.
4. Lessons: save in boom, diversify exports, add value locally instead of raw export only (colonial pattern Week 3), fight corruption, invest in education/power.

| Era | Main earner/policy | Effect outline |
|---|---|---|
| 1960s | Agriculture exports | Employment, regional development |
| 1970s | Oil boom | Infrastructure + dependence/neglect |
| 1986 | SAP | Reform + hardship debate |
| 2005 | Debt relief | Fiscal space outline |
| 2000s– | Telecoms/fintech/creative + oil | Diversification partial |

Summary: Nigeria moved from agriculture exports to oil dependence with boom benefits and price-shock costs, SAP/debt episodes, and partial diversification into telecoms/fintech/creative/agriculture revival. Value addition and saving in boom are key lessons.

Practice:
1. Contrast 1960s and 1970s economy in three points.
2. Why is oil dependence risky?
3. What was SAP, when, one aim and one hardship?
4. Give three diversification sectors with examples.
5. Link colonial raw-export pattern to today''s diversification lesson.

Answers:
1. Agriculture employment/exports vs oil revenue/infrastructure/neglect imports. Accept contrast.
2. One volatile price controls revenue/forex; falls cause recession/debt.
3. 1986 adjustment reforms; efficiency/exports aim; inflation/hardship debate.
4. Telecoms/fintech, Nollywood/music, agriculture/minerals/manufacturing. Any three.
5. Raw export leaves value/jobs abroad; local processing/diversification keeps value.'),
(8, 'Women & youth in national development', '["8", "Women & youth in national development", "Give historical/modern examples with evidence care", "Biography cards", "Chart"]'::jsonb, '- **Week 8 — Women/youth:** Amina/Moremi tradition care, Funmilayo Ransome-Kuti, Margaret Ekpo, Gambo Sawaba, youth movements/NYSC, modern participation. Activities: biography.', 'TOPIC: Women and youth in history

Meaning: History is not only kings/presidents. Women and youth traded, farmed, resisted, organised, voted, taught and built Nigeria. JSS3 gives evidence-based examples, marking tradition as tradition and documented lives as documented.

Women in earlier history:
1. Queen Amina of Zazzau (tradition/later written sources; 16th century as taught, dates debated): warrior queen credited with expansion/walls (ganuwar Amina) as taught. Mark detail as tradition/record mix.
2. Moremi of Ile-Ife (oral tradition): credited with saving Ife through courage/sacrifice in tradition; honoured in Edi festival outline. Teach as tradition, lesson courage/community.
3. Women traders/farmers/craftswomen sustained markets/food (Weeks 2–3); queen mothers/Iyalode-type offices held influence in some towns/polities outline as taught locally.

Women in nationalism and public life:
1. Funmilayo Ransome-Kuti: teacher, Abeokuta Women''s Union, anti-tax/colonial protest (Egba women 1947–49 outline), suffrage/education advocate.
2. Margaret Ekpo: Calabar women''s organiser, Eastern House of Assembly politics outline, Aba women legacy link (1929 JSS2).
3. Hajiya Gambo Sawaba: northern women''s education/political mobilisation, NEPU outline, faced imprisonment/harassment. Later literary figures Flora Nwapa and Buchi Emecheta are taught in literature outline.
4. Modern outline: women in judiciary, medicine, business, politics, sports, technology; representation still debated with evidence, no party campaigning.

Youth in development:
1. Youth movements in nationalism: students, Zikist movement outline, unions/press; independence generation was young.
2. NYSC (National Youth Service Corps, 1973 under Gowon outline): graduates serve outside home state, promoting unity/skills; debates on reform/safety as taught.
3. Youth today: technology, creative industries, sports, civic volunteering, voting; challenges unemployment/insecurity. Historical lesson: organise peacefully, verify news, build skills.

| Person/group | Contribution outline | Evidence care |
|---|---|---|
| Amina/Moremi | Leadership/courage traditions | Tradition/record mix |
| Ransome-Kuti/Ekpo/Sawaba | Women''s union, politics, education | Documented outline |
| Market women | Trade/food economy | Economic evidence |
| Youth/NYSC | Nationalism, unity service 1973 | Documented outline |

Summary: Women sustained trade/food, led in tradition and documented nationalism (Ransome-Kuti, Ekpo, Sawaba), and serve across modern professions. Youth drove nationalism, NYSC unity service and today''s technology/creative economy.

Practice:
1. Give two women examples, marking tradition vs documented.
2. What did Abeokuta women protest under Ransome-Kuti outline?
3. How did market women contribute economically?
4. When/why was NYSC created outline?
5. Give two peaceful youth contributions today linked to history lessons.

Answers:
1. Example Amina/Moremi tradition; Ransome-Kuti/Ekpo/Sawaba documented. Accept marked pair.
2. Colonial taxation/women''s representation in Egba/Abeokuta outline.
3. Trade, food supply, credit, market organisation/towns.
4. 1973, graduate national service for unity/skills after civil war outline.
5. Technology/creative work, voting/volunteering, verify news, skills. Any two peaceful.'),
(9, 'BECE revision', '["9", "BECE revision", "Show JSS1–JSS3 knowledge/chronology/source skills", "Mixed revision", "All term materials"]'::jsonb, '- **Week 9 — BECE revision:** No new topic; JSS1–JSS3 revision.', 'TOPIC: BECE revision and skills

Meaning: BECE revision covers JSS1–JSS3 knowledge, chronology, source evaluation and short explanation. No new topic. Dates, causes/effects and balanced judgement are examinable.

Revision topics:
1. JSS1: sources/chronology, Nok, Ife/Oyo/Benin, Hausa/Kanem-Borno/Sokoto, contacts, slave trade/abolition, conquest/amalgamation 1914, indirect rule, nationalism/1960.
2. JSS2: bias/corroboration, Ghana/Mali/Songhai, Igbo/Efik/Tiv/Nupe/Jukun/Igala, pre-colonial economy, resistance, constitutions/federalism, First Republic, military/civil war, 1979–99, OAU/ECOWAS/AU/UN.
3. JSS3: oral history/heritage/digital verification, intergroup relations, colonial economy, decolonisation compared, Fourth Republic, 1999 Constitution, economy since 1960, women/youth.
4. Key dates drill: 1591 Songhai fall, 1804 jihad outline, 1914 amalgamation, 1929 Aba women, 1954 Lyttelton, 1957 Ghana, 1960 Nigeria, 1963 republic/Kenya, 1967–70 civil war, 1975 ECOWAS, 1993 June 12, 1994 South Africa election, 1999 Fourth Republic. [Verify date list in approved text.]

Answering skills:
1. Objective: eliminate wrong options; watch dates/names exactly.
2. Source: provenance, extract, infer, bias, corroborate (JSS2/JSS3 Week 1).
3. Essay: point + evidence/example + link; balanced judgement, no ethnic/religious blame.
4. Timeline: order first, cause before effect.

Summary: JSS1 Nigeria to independence, JSS2 enquiry/empires/systems/resistance/federalism/republics/war/democracy, JSS3 heritage/intergroup/colonial economy/decolonisation/Fourth Republic/constitution/economy/women-youth.

Practice (mixed revision):
1. Arrange: Ghana independence, amalgamation, civil war begins, Fourth Republic, Aba women protest.
2. Give two colonial-economy effects, one positive one negative, with evidence.
3. Source skill: viral video with old footage claims crisis today. Three checks?
4. Compare Ghana/Kenya decolonisation in two points.
5. Name two women contributors, one tradition one documented.

Answers:
1. Amalgamation 1914 → Aba 1929 → Ghana 1957 → civil war 1967 → Fourth Republic 1999.
2. Example rail/towns/jobs positive; tax/labour/food/price risk negative. Evidence required.
3. Source/date/context, independent reports, image/video provenance.
4. Ghana mass party/elections 1957; Kenya settler land/Mau Mau 1963.
5. Example Moremi/Amina tradition; Ransome-Kuti/Ekpo/Sawaba documented.'),
(10, 'Mock examination', '["10", "Mock examination", "Sit original past-question-style mock; apply exam techniques", "Timed mock; marking", "Mock paper"]'::jsonb, '- **Week 10 — Mock:** Original mock, answers/marking guide, examination techniques.', 'TOPIC: Mock examination and examination techniques

Meaning: This mock is original, written in past-question style; it is not a real BECE paper. Sit it timed, then mark with the guide. Confirm real BECE pattern in this state/school and adjust timing/sections.

Examination techniques:
1. Read all questions; note list/explain/compare/assess command words.
2. Share time by marks; objective first if it steadies you, essay plan before writing.
3. Source questions: provenance–extract–infer–bias–corroborate structure.
4. Dates/names exact; cause before effect; balanced judgement, no group blame.
5. Attempt everything; partial points earn partial marks. Leave checking time.

Mock paper (suggested 1 hour 30 minutes):
Section A: Objective (1–10).
1. Niger-Benue confluence mattered mainly for: A. oil B. trade/movement C. apartheid D. SAP
2. Cocoa was colonial export mainly from: A. west B. Jos Plateau C. Enugu mines D. Sahara
3. Tin mining centre: A. Lagos B. Jos Plateau C. Calabar D. Sokoto
4. Ghana independence: A. 1954 B. 1957 C. 1960 D. 1963
5. Kenya independence after Mau Mau era: A. 1957 B. 1960 C. 1963 D. 1994
6. Apartheid ended with democratic election in: A. 1960 B. 1976 C. 1990 D. 1994
7. Fourth Republic began: A. 1979 B. 1993 C. 1999 D. 2015
8. INEC conducts: A. census B. elections C. courts D. NYSC service
9. SAP was introduced in: A. 1960 B. 1973 C. 1986 D. 2005
10. NYSC created in: A. 1960 B. 1973 C. 1999 D. 2023

Section B: Source/short answers (11–15).
11. Source: A trader''s granddaughter says, "Our market linked Hausa, Nupe and Yoruba traders before colonial rule." Give two enquiry checks and one corroborating evidence type.
12. Give two intergroup relations besides trade, with effects.
13. Explain two ways colonial tax/labour changed Nigerian life.
14. List Fourth Republic presidents in order outline.
15. State three fundamental rights and three citizen duties.

Section C: Essay. Answer one (16–17).
16. Assess colonial economy: infrastructure gains versus farmer/miner costs.
17. "Women and youth built Nigeria as much as rulers." Discuss with tradition/documented evidence care.

Answers/marking guide:
1. B. 2. A. 3. B. 4. B. 5. C. 6. D. 7. C. 8. B. 9. C. 10. B.
11. Provenance/date/memory checks, corroborate elders/documents/market records/archaeology. Any two checks + one evidence.
12. Intermarriage/diplomacy, shared culture/religion, mediation/peace. Effects kinship/trust/settlement.
13. Cash tax forced wage/cash crops; migrant/forced labour separation/harsh conditions, towns/unions. Any two explained.
14. Obasanjo, Yar''Adua, Jonathan, Buhari, Tinubu outline.
15. Rights any three from Week 6; duties obey law/tax/vote/respect rights/verify news.
16. Mark: thesis, crops/mines/tax/labour/transport evidence, gains, costs, balanced conclusion, no group blame.
17. Mark: market women, Amina/Moremi as tradition, Ransome-Kuti/Ekpo/Sawaba documented, youth nationalism/NYSC/modern, conclusion.

Summary: Mock tests intergroup/colonial economy, decolonisation dates, Fourth Republic/constitution, SAP/NYSC, source enquiry and balanced essays in original past-question style. Techniques: command words, time by marks, source structure, exact dates, attempt everything.

Practice: Sit mock timed without notes, mark with guide, rewrite one weak answer.
Answers: See guide; rewrite must fix marked error (date, evidence, balance, or source structure).')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'intermediate-science', 'Intermediate Science', 'science', 11, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** JSS3 Second Term progression is assumed after JSS1 coverage (measurement and laboratory safety, states of matter, mixtures and separation, classification and cells, nutrition and food chains, body systems and health, energy forms and heat/light/sound, circuits and magnets, soil/water cycle/weather/pollution), JSS2 coverage (atoms/elements/compounds and periodic table, chemical reactions/acids/bases, reproduction, transport in living things, ecology II, forces/pressure/work/machines, waves II, electricity II, microorganisms/disease/immunity) and JSS3 First Term foundations. JSS1–JSS2 topics are not repeated as new topics here except in brief recap lines and Weeks 9–10 revision.\n- **BECE exam-year flag:** JSS3 is the Basic Education Certificate Examination year. Weeks 1–8 teach new, stepped-up material at BECE demand; Week 9 is integrated BECE revision across JSS1–JSS3; Week 10 is an original mock in past-question style with answers and examination techniques. Paper structure, marks, timings and practical arrangements vary by examining body and year — confirm the current BECE format for the school''s state/body before printing any timing or mark allocation as fact.\n- Subject naming follows current BEC usage “Intermediate Science” for JSS; some school documents may still say Basic Science/Technology — management to confirm the label used on report cards.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC BEC document and approved textbook before printing.\n- **Safety flag:** Practical work described is content knowledge. Any live practical must follow school laboratory safety rules and supervision. Week 2 reactivity/rate work and Week 3 fuels require supervised handling, eye protection and no naked flames near flammable materials; no experiment here requires hazardous chemicals beyond dilute school-laboratory reagents. Radioactivity (Week 7) is awareness only — no radioactive sources are to be handled by students.\n- **Sensitivity flag:** Genetics and sex determination (Week 4) and coordination/puberty links (Week 5) are treated factually and age-appropriately as BECE content; confirm management/parents'' guidance and diagram policy before use.\n- Week 10 is mock practice and examination technique only; no new topic.\n- Content-only subject notes in plain language. g is taken as 10 m/s² in calculations unless stated; specific heat capacity of water is taken as 4,200 J/kg°C."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Atomic structure II, electron configuration and chemical bonding', '["1", "Atomic structure II, electron configuration and chemical bonding", "Matter"]'::jsonb, '### Week 1 — Atomic structure II and chemical bonding
- Subtopics: electron configuration (2,8,8,2 filling order, potassium–calcium awareness); valency; ionic bonding and properties of ionic compounds; covalent bonding and simple molecules; giant structures awareness (diamond, graphite, silica); relative atomic/molecular mass and the mole awareness.', '**TOPIC:** Why atoms join, and how the joining decides a substance''s properties.
*Brief recap:* JSS2 Second Term Week 1 gave protons, neutrons, electrons, symbols, formulae and the periodic table. This week arranges electrons in shells and explains bonding from that arrangement.

#### Meaning
Electrons occupy **shells** (energy levels) around the nucleus. For the first twenty elements the filling pattern is 2, then 8, then 8, then 2: sodium (11 electrons) is 2,8,1; chlorine (17) is 2,8,7; calcium (20) is 2,8,8,2. The electrons in the outer shell determine chemical behaviour. Atoms react to achieve a full outer shell — usually eight electrons (the **octet**), two for hydrogen/helium. **Valency** is the combining power: sodium valency 1, oxygen 2, chlorine 1.

#### Ionic and covalent bonding
**Ionic bonding** transfers electrons from metal to non-metal, forming charged **ions** held by strong electrostatic attraction in a giant lattice. Sodium (2,8,1) loses one electron → Na⁺ (2,8); chlorine (2,8,7) gains one → Cl⁻ (2,8,8); the compound is sodium chloride, NaCl. Magnesium (2,8,2) forms Mg²⁺; oxide is O²⁻; magnesium oxide is MgO. Aluminium Al³⁺ with oxide O²⁻ needs Al₂O₃ to balance charge (2 × +3 = +6; 3 × −2 = −6). Ionic compounds typically have high melting points, are often soluble in water, and conduct electricity when molten or in solution (ions free to move) but not as solids (ions locked in lattice).

**Covalent bonding** shares electron pairs between non-metals, forming molecules: H₂ (one shared pair), O₂ (double bond, two pairs), H₂O, CO₂, CH₄. Simple covalent substances have low melting/boiling points, usually do not conduct electricity, and are often insoluble in water but soluble in organic solvents. **Giant covalent structures** awareness: diamond (each carbon bonded to four others — very hard, high melting point, does not conduct), graphite (layers that slide — soft, conducts electricity along layers, used in pencils and electrodes), silica/sand. Same element, different structure, different properties — structure explains properties, the sentence BECE rewards.

#### Relative masses and the mole (awareness)
**Relative atomic mass** compares atoms with carbon-12: H = 1, C = 12, O = 16, Na = 23, Ca = 40, S = 32 (school values). **Relative molecular mass** adds them: CO₂ = 12 + 32 = **44**; CaCO₃ = 40 + 12 + 48 = **100**; H₂SO₄ = 2 + 32 + 64 = **98**. One **mole** of a substance has mass in grams numerically equal to its relative mass: 44 g of CO₂ is 1 mol; 22 g is **0.5 mol**. This awareness level supports later stoichiometry; full mole calculations belong to senior school.

#### Summary points
- Shell pattern 2,8,8,2; outer electrons decide reactivity and valency.
- Ionic: electron transfer, lattice, conducts molten/in solution, high melting point.
- Covalent: shared pairs, molecules, low melting point, does not conduct (graphite excepted).
- Formulae balance total charge; relative molecular mass is the sum of atomic masses.

#### Practice exercises
1. Electron configuration of magnesium (12) and oxygen (8).
2. Formula of calcium chloride (Ca²⁺, Cl⁻) and aluminium oxide (Al³⁺, O²⁻).
3. Why does solid sodium chloride not conduct electricity, but its solution does?
4. Relative molecular mass of CH₄ (C = 12, H = 1) and mass of 2 mol of it.
5. Diamond and graphite: one property difference explained by structure.

**Answers:** 1. Mg 2,8,2; O 2,6. 2. CaCl₂; Al₂O₃. 3. Ions are locked in the solid lattice; in solution they are free to move and carry charge. 4. 12 + 4 = **16**; 2 mol = **32 g**. 5. E.g. graphite conducts (mobile electrons along layers) while diamond does not; or graphite is soft (layers slide) while diamond is hard (rigid 3-D bonding).'),
(2, 'Chemical reactions II: reactivity series, oxidation/reduction and rates of reaction', '["2", "Chemical reactions II: reactivity series, oxidation/reduction and rates of reaction", "Matter"]'::jsonb, '### Week 2 — Chemical reactions II
- Subtopics: reactivity series of metals; displacement reactions; extraction awareness (carbon reduction, electrolysis for very reactive metals); oxidation and reduction, rusting and its prevention; combustion; exothermic/endothermic changes; rates of reaction — concentration, temperature, surface area, catalyst.', '**TOPIC:** Which metals displace which, what rusting and burning really are, and how fast reactions go.
*Brief recap:* JSS2 Second Term Week 2 balanced equations and treated acids/bases. This week orders metals by reactivity and adds energy changes and rates.

#### Meaning
The **reactivity series** (most reactive first, school order): potassium, sodium, calcium, magnesium, aluminium, **carbon**, zinc, iron, lead, hydrogen, copper, silver, gold (carbon/hydrogen are non-metal reference points). A more reactive metal **displaces** a less reactive metal from its compound: zinc + copper(II) sulfate → zinc sulfate + copper (blue solution fades, brown copper forms). Copper in zinc sulfate: no reaction. Metals above hydrogen react with dilute acids giving hydrogen (JSS2); copper, silver and gold do not. Extraction follows reactivity: very reactive metals (potassium to aluminium) need **electrolysis**; zinc/iron/lead can be extracted by **carbon reduction** (carbon is more reactive than them at furnace temperature); copper/silver/gold occur nearly native or need only heating/roasting awareness.

#### Oxidation, reduction, rusting, combustion
**Oxidation** is gain of oxygen (school definition; loss of electrons is the senior extension); **reduction** is loss of oxygen. In iron oxide + carbon → iron + carbon dioxide, iron oxide is reduced and carbon is oxidised — both happen together (**redox**). **Rusting** is iron + oxygen + water → hydrated iron(III) oxide; both air and water are necessary (test: iron in dry air, in boiled water under oil, and in ordinary water — only the third rusts). Prevention: painting, oiling/greasing, galvanising (zinc coating, which also protects sacrificially because zinc is more reactive), alloying to stainless steel awareness. **Combustion** needs fuel, oxygen and ignition temperature (fire triangle); removing any one extinguishes fire — water cools and excludes air for wood/paper fires but must never be used on electrical or oil fires.

#### Energy changes and rates
**Exothermic** reactions give out heat (combustion, neutralisation, respiration); **endothermic** reactions take in heat (photosynthesis, thermal decomposition of calcium carbonate awareness). **Rate of reaction** increases with: higher **concentration** (more particles per volume), higher **temperature** (particles move faster, more successful collisions), greater **surface area** (powder reacts faster than lumps), and a **catalyst** (speeds reaction, unchanged at the end; enzymes are biological catalysts). Fair-test discipline: change one factor, keep others constant, measure the same outcome (gas volume in a fixed time, or time for a cross to disappear). If 60 cm³ of gas forms in 30 s, average rate = 60 ÷ 30 = **2 cm³/s**.

#### Summary points
- More reactive displaces less reactive; position relative to hydrogen and carbon predicts acid reaction and extraction method.
- Oxidation gains oxygen, reduction loses it; rusting needs air and water together.
- Exothermic gives out heat, endothermic takes it in.
- Rate rises with concentration, temperature, surface area and catalyst — one factor changed at a time in tests.

#### Practice exercises
1. Predict and write the word equation: iron filings in copper(II) sulfate solution.
2. Why is aluminium extracted by electrolysis but iron by carbon reduction?
3. Name two conditions necessary for rusting and one prevention method with its principle.
4. Marble chips react faster as powder than as lumps with the same acid. Explain.
5. 90 cm³ of gas in 45 s: average rate?

**Answers:** 1. Reaction occurs: iron + copper(II) sulfate → iron(II) sulfate + copper (iron more reactive). 2. Aluminium is above carbon in reactivity, so carbon cannot reduce its oxide; iron is below carbon, so carbon can. 3. Oxygen (air) and water; e.g. galvanising — zinc coating bars air/water and protects sacrificially. 4. Powder has greater surface area exposed to acid, so more collisions per second. 5. 90 ÷ 45 = **2 cm³/s**.'),
(3, 'Carbon chemistry: hydrocarbons, crude oil and fuels', '["3", "Carbon chemistry: hydrocarbons, crude oil and fuels", "Matter / Environment"]'::jsonb, '### Week 3 — Carbon chemistry
- Subtopics: hydrocarbons, alkanes and alkenes awareness; complete/incomplete combustion; crude oil fractional distillation and uses of fractions; cracking awareness; fossil fuels, pollution and climate links; polymers/plastics awareness and recycling.', '**TOPIC:** The chemistry of fuels Nigeria depends on — what burns, what distils, and what it costs the environment.
*Brief recap:* JSS1 treated pollution generally; Week 2 of this term introduced combustion/fire triangle in outline. This week treats complete versus incomplete combustion of hydrocarbons, from crude oil to exhaust.

#### Meaning
**Hydrocarbons** contain carbon and hydrogen only. **Alkanes** (methane CH₄, ethane C₂H₆, propane C₃H₈) have single bonds and burn with relatively clean flames; **alkenes** (ethene C₂H₄) contain a double bond and are more reactive — awareness level: alkenes decolourise bromine water, alkanes do not. **Complete combustion** in plentiful oxygen: methane + oxygen → carbon dioxide + water. **Incomplete combustion** in limited oxygen produces carbon monoxide (poisonous, colourless, odourless — the silent killer from generators in enclosed spaces; never run a generator indoors) and/or soot (carbon particles).

#### Fractional distillation
Crude oil is a mixture of hydrocarbons with different boiling points, separated by **fractional distillation**: heated crude vapour rises up a fractionating column, cooling as it rises; fractions condense at different heights. From top (lowest boiling point, shortest molecules) to bottom: refinery gas, petrol (gasoline), naphtha, kerosene, diesel, lubricating oil, bitumen (highest boiling point, longest molecules, thickest). Shorter molecules are generally more flammable, less viscous and more in demand as fuels; **cracking** awareness breaks long molecules into shorter, more useful ones (including alkenes for plastics). Uses must be matched to fraction: petrol for car engines, kerosene for lamps/jets awareness, diesel for lorries/generators, bitumen for road surfacing, lubricating oil for engines.

#### Fuels, pollution and plastics
Fossil fuels (coal, crude oil, natural gas) are non-renewable on human timescales. Burning them releases carbon dioxide (greenhouse gas, climate change link from JSS2 ecology), sulfur dioxide (acid rain awareness), nitrogen oxides and particulates; oil spills damage aquatic ecosystems. **Polymers/plastics** awareness: long molecules built from small units (monomers); useful because light, strong and rot-resistant — the same properties make them persistent litter. Responses: reduce, reuse, recycle; use fuels efficiently; maintain engines/generators for complete combustion; ventilate combustion appliances; develop renewable alternatives (Week 7).

#### Summary points
- Hydrocarbons: carbon + hydrogen; alkanes single bonds, alkenes double bond (bromine test awareness).
- Complete combustion gives CO₂ + water; incomplete gives poisonous CO and soot.
- Fractional distillation separates by boiling point; short molecules condense at the top.
- Fossil fuels are finite and polluting; plastics persist — reduce, reuse, recycle.

#### Practice exercises
1. Word equation for complete combustion of methane.
2. Why is carbon monoxide from generators especially dangerous?
3. Order by boiling point (lowest first): bitumen, petrol, kerosene, refinery gas.
4. A fraction is thick, dark and used for roads. Name it and say where it condenses in the column.
5. One advantage and one disadvantage of plastics, linked to the same property.

**Answers:** 1. Methane + oxygen → carbon dioxide + water. 2. It is poisonous and colourless/odourless, so victims get no warning. 3. Refinery gas, petrol, kerosene, bitumen. 4. Bitumen; at/near the bottom (highest boiling point). 5. E.g. rot-resistance makes plastics durable in use but persistent as litter.'),
(4, 'Genetics and heredity: variation, inheritance and Punnett squares', '["4", "Genetics and heredity: variation, inheritance and Punnett squares", "Living things"]'::jsonb, '### Week 4 — Genetics and heredity
- Subtopics: variation — continuous/discontinuous, inherited/acquired; chromosomes, genes, DNA in outline; dominant/recessive alleles; monohybrid crosses and Punnett squares; sex determination (XX/XY); mutation and evolution awareness; selective breeding awareness.', '**TOPIC:** Why offspring resemble parents yet differ, and how to predict inheritance patterns.
*Brief recap:* JSS2 Second Term Week 3 treated reproduction; JSS1 treated classification. This week explains what is passed on in reproduction.

#### Meaning
**Variation** is difference within a species. **Continuous variation** ranges smoothly (height, mass, skin shade) and is influenced by many genes plus environment. **Discontinuous variation** falls into distinct groups (blood group, ability to roll the tongue, sex). **Inherited** characteristics are passed through genes; **acquired** characteristics (scars, learned skills, muscle from training) are not inherited. **Chromosomes** in the nucleus carry **genes**; a gene is a section of **DNA** coding for a characteristic. Humans have 46 chromosomes (23 pairs) in body cells; gametes carry 23. Different forms of a gene are **alleles**: **dominant** alleles show even with one copy; **recessive** alleles show only with two copies. Genotype is the allele combination (TT, Tt, tt); phenotype is the observable characteristic.

#### Monohybrid crosses
Cross Tt × Tt (T = tall dominant, t = short recessive). Punnett square gametes T/t from each parent give TT, Tt, Tt, tt: phenotype ratio **3 tall : 1 short**; genotype ratio 1 TT : 2 Tt : 1 tt. Cross Tt × tt gives 1 : 1 tall to short. **Sex determination:** females XX, males XY; the father''s sperm (X or Y) determines sex, giving roughly 1 : 1 boys to girls over large numbers — each birth is an independent 50% event, past children do not change the odds. **Mutation** awareness: a change in DNA, sometimes harmful, sometimes neutral, rarely advantageous; mutations plus selection over generations underlie **evolution** awareness. **Selective breeding** awareness: choosing parents with desired traits (high milk yield, disease resistance) over generations — faster than natural selection, but reduces genetic variation.

Worked example: Both parents are carriers (Tt) for a recessive condition. Probability a child is affected (tt) = **1 in 4 (25%)**; carrier like parents = 2 in 4; neither affected nor carrier = 1 in 4. Ratios predict probabilities over many offspring, not exact counts in one family.

#### Summary points
- Continuous versus discontinuous; inherited versus acquired variation.
- Genes on chromosomes; dominant shows with one copy, recessive needs two.
- Tt × Tt gives 3 : 1 phenotype ratio; father determines sex (XX/XY).
- Ratios are probabilities, not guarantees for individual families.

#### Practice exercises
1. Continuous or discontinuous: (a) blood group (b) height.
2. Cross Bb × bb (B dominant). Phenotype ratio?
3. Why can two brown-eyed parents have a blue-eyed child (brown dominant)? Use alleles.
4. A couple has three daughters. Probability the next child is a son? Explain.
5. Acquired or inherited: a weightlifter''s developed muscles; blood group.

**Answers:** 1. (a) Discontinuous. (b) Continuous. 2. 1 dominant phenotype : 1 recessive (Bb : bb = 1 : 1). 3. Both parents are heterozygous (Bb); the child inherits b from each (bb). 4. 50% (1 in 2) — each birth independent; father''s X/Y sperm equally likely. 5. Acquired; inherited.'),
(5, 'Coordination and homeostasis: nervous system, sense organs and hormones', '["5", "Coordination and homeostasis: nervous system, sense organs and hormones", "Living things"]'::jsonb, '### Week 5 — Coordination and homeostasis
- Subtopics: neurones and nerve impulses; brain and spinal cord in outline; reflex arc; sense organs — eye and ear in outline, defects awareness; hormones and glands in outline; homeostasis — temperature, water and blood sugar control; comparison of nervous and hormonal coordination.', '**TOPIC:** How the body detects change, responds fast or slowly, and keeps internal conditions steady.
*Brief recap:* JSS1 outlined body systems; JSS2 detailed transport and reproduction. This week is control: nervous and hormonal coordination and homeostasis.

#### Meaning
**Coordination** links receptors (detect stimuli) to effectors (muscles/glands that respond) through the nervous system (fast, electrical, short-lived) and endocrine system (slower, chemical hormones in blood, longer-lasting). **Homeostasis** keeps internal conditions — temperature, water, blood sugar — within narrow limits despite external change, by negative feedback: a rise triggers responses that bring it down, and vice versa.

#### Nervous system and reflexes
A **neurone** is a nerve cell specialised to carry impulses: sensory neurones (receptor → central nervous system), relay neurones (within brain/spinal cord), motor neurones (CNS → effector). The **brain** coordinates conscious thought, memory and voluntary action; the **spinal cord** carries impulses and controls many reflexes. A **reflex arc**: stimulus → receptor → sensory neurone → relay neurone (spinal cord) → motor neurone → effector → response. Example: touching a hot pot — heat receptors in skin, impulse to spinal cord, motor impulse to arm muscles, hand withdraws before conscious pain is fully processed. Reflexes are fast, automatic and protective; blinking, coughing and the knee jerk are further examples. Labelled diagram description: skin receptor at left, sensory neurone entering the spinal cord cross-section, relay neurone across, motor neurone leaving to an arm muscle, arrows showing impulse direction.

#### Sense organs in outline
**Eye:** cornea and lens focus light on the retina; iris controls pupil size and light entry; optic nerve carries impulses to brain. Defects awareness: short sight (image focused before retina, corrected by concave/diverging lens), long sight (image behind retina, convex/converging lens). **Ear:** pinna collects sound; eardrum vibrates; ossicles amplify; cochlea converts vibration to impulses; semicircular canals aid balance. Excessive loud sound damages hearing — volume and duration both matter. Taste, smell, touch, temperature and pain receptors complete the set; all convert stimuli into nerve impulses.

#### Hormones and homeostasis
**Hormones** are chemical messengers made by glands, carried in blood to target organs: insulin (pancreas, lowers blood sugar), adrenaline (adrenal glands, prepares body for emergency — faster heartbeat, more glucose released), thyroxine (thyroid, controls metabolic rate), and sex hormones whose increased production at puberty drives adolescent changes — outline level. **Temperature control:** too hot — sweating (evaporation cools), vasodilation (more blood to skin surface), hairs lie flat; too cold — shivering (muscle contraction generates heat), vasoconstriction, hairs erect trapping air. **Water control:** kidneys adjust urine concentration; more water drunk → dilute urine; dehydration → concentrated urine. **Blood sugar:** insulin lowers it after meals; failure of insulin control is diabetes awareness. Nervous versus hormonal: nerves are fast, targeted and brief; hormones slower, widespread and sustained.

#### Summary points
- Receptor → coordination → effector; nerves fast/electrical, hormones slower/chemical.
- Reflex arc bypasses conscious brain control for speed and protection.
- Eye focuses on retina; ear converts vibration in cochlea; lens corrections match defect.
- Homeostasis is negative feedback: temperature, water and blood sugar held in range.

#### Practice exercises
1. Put in order: motor neurone, receptor, effector, sensory neurone, relay neurone.
2. Why does the hand withdraw from a hot object before pain is felt consciously?
3. Short sight: where is the image focused, and which lens corrects it?
4. Two responses when body temperature rises.
5. Adrenaline is released into the blood and raises heart rate: nervous or hormonal coordination? Justify.

**Answers:** 1. Receptor → sensory neurone → relay neurone → motor neurone → effector. 2. The reflex arc completes through the spinal cord; the impulse to the brain for conscious pain takes longer. 3. In front of the retina; concave (diverging) lens. 4. Sweating; vasodilation (also hairs lie flat). 5. Hormonal — gland secretion carried in blood, longer-lasting although rapid.'),
(6, 'Motion and mechanics II: velocity, acceleration, Newton''s laws and momentum', '["6", "Motion and mechanics II: velocity, acceleration, Newton''s laws and momentum", "Energy"]'::jsonb, '### Week 6 — Motion and mechanics II
- Subtopics: distance/displacement, speed/velocity; acceleration; distance–time and velocity–time graphs; Newton''s three laws in application; mass, weight and gravity; momentum awareness; friction in motion contexts.', '**TOPIC:** Describing movement precisely and explaining it by forces.
*Brief recap:* JSS2 Second Term Week 6 treated forces, pressure, work, power and machines. This week quantifies motion itself and states Newton''s laws in application.

#### Meaning
**Distance** is total path length; **displacement** is straight-line change of position with direction. **Speed** = distance ÷ time; **velocity** is speed in a stated direction. A car covering 120 m in 4 s averages **30 m/s**. **Acceleration** = change in velocity ÷ time taken: from 5 m/s to 20 m/s in 3 s gives (20 − 5) ÷ 3 = **5 m/s²**. Deceleration is negative acceleration. Units discipline: m, s, m/s, m/s²; convert km/h to m/s by dividing by 3.6.

#### Motion graphs
**Distance–time graph:** gradient = speed; horizontal line = stationary; steeper = faster; curve steepening = accelerating. **Velocity–time graph:** gradient = acceleration; area under graph = distance travelled. Example: velocity rises uniformly from 0 to 20 m/s in 10 s. Acceleration = 20 ÷ 10 = **2 m/s²**; distance = area of triangle = ½ × 10 × 20 = **100 m**. Labelled diagram description: axes velocity (m/s) vertical, time (s) horizontal, straight line from origin to (10, 20), shaded triangle beneath labelled “area = distance”. Average speed for the whole motion is total distance ÷ total time, never the average of two speeds unless times are equal.

#### Newton''s laws, weight and momentum
**First law:** an object stays at rest or moves at constant velocity unless a resultant force acts — seatbelts exist because passengers continue forward when a car stops suddenly. **Second law:** force = mass × acceleration, F = ma. A 2 kg object accelerating at 3 m/s² needs resultant force **6 N**. **Third law:** every action has an equal and opposite reaction — rocket pushes gas down, gas pushes rocket up; walking pushes ground backward, ground pushes walker forward. **Mass** (kg, amount of matter, same everywhere) versus **weight** (N, gravitational force, W = mg): a 50 kg student weighs 50 × 10 = **500 N** on Earth (g = 10 m/s² in this file). **Momentum** awareness: p = mv; a 2 kg ball at 6 m/s has momentum **12 kg m/s**. Friction opposes motion, converts kinetic energy to heat, and is both nuisance (wear, energy loss) and necessity (walking, braking, gripping).

#### Summary points
- Speed = distance/time; acceleration = change in velocity/time; velocity includes direction.
- Distance–time gradient is speed; velocity–time gradient is acceleration, area is distance.
- F = ma; weight = mg; action–reaction pairs act on different objects.
- Mass in kg, weight in newtons — never interchangeable in answers.

#### Practice exercises
1. A cyclist covers 300 m in 20 s. Average speed?
2. Velocity falls from 24 m/s to 6 m/s in 6 s. Acceleration?
3. Resultant force to accelerate 5 kg at 4 m/s².
4. Weight of a 70 kg person (g = 10 m/s²); mass on the Moon compared with Earth?
5. On a velocity–time graph, what do gradient and area represent?

**Answers:** 1. 300 ÷ 20 = **15 m/s**. 2. (6 − 24) ÷ 6 = **−3 m/s²** (deceleration 3 m/s²). 3. 5 × 4 = **20 N**. 4. **700 N**; mass unchanged, weight smaller (weaker gravity). 5. Gradient = acceleration; area under graph = distance travelled.'),
(7, 'Energy II: heat calculations, energy resources and the electromagnetic spectrum', '["7", "Energy II: heat calculations, energy resources and the electromagnetic spectrum", "Energy / Environment"]'::jsonb, '### Week 7 — Energy II
- Subtopics: specific heat capacity calculations; latent heat awareness; energy resources — renewable/non-renewable, Nigerian context; electromagnetic spectrum order and uses; radiation awareness and safety; energy efficiency and conservation in the home/school.', '**TOPIC:** Measuring heat energy, choosing energy sources honestly, and the family of radiations beyond visible light.
*Brief recap:* JSS1 met energy forms and heat transfer; JSS2 met work, power and waves. This week calculates heat, audits resources and orders the spectrum.

#### Meaning
Heat energy is measured by temperature change, state change and efficiency; energy sources and radiations are judged by benefit, reliability and risk together.

#### Specific heat capacity
**Specific heat capacity** c is the energy needed to raise 1 kg of a substance by 1°C. Heat energy Q = mcΔT. For water c = 4,200 J/kg°C: heating 2 kg of water by 10°C needs Q = 2 × 4,200 × 10 = **84,000 J (84 kJ)**. Heating 0.5 kg by 20°C needs 0.5 × 4,200 × 20 = **42,000 J**. A 1,400 W heater supplying 84,000 J takes 84,000 ÷ 1,400 = **60 s** in ideal conditions (real heaters lose energy to surroundings — efficiency below 100%: useful output 400 J from 500 J input is 400 ÷ 500 × 100 = **80%** efficient). Water''s high specific heat capacity explains its use in cooling systems and why coastal climates are moderated. **Latent heat awareness:** energy absorbed/released during change of state without temperature change (melting ice stays at 0°C while melting).

#### Energy resources
**Non-renewable:** coal, oil, natural gas, nuclear fuels — finite, and fossil fuels emit carbon dioxide and pollutants (Week 3). **Renewable:** solar, wind, hydroelectric, geothermal, biomass, tidal/wave awareness — replenished naturally, generally lower emissions, but variable (sun/wind), site-dependent (hydro/geothermal) or land-hungry (biomass/solar farms). Nigerian context in outline: hydroelectric dams, gas-fired stations, solar potential in the north, widespread generator use with cost and pollution consequences. Honest comparison states availability, cost, reliability and environmental effect together; no source is impact-free. Conservation: insulation, efficient appliances and lighting, switching off, maintaining engines — the cheapest energy is the energy not wasted.

#### Electromagnetic spectrum and radiation awareness
In order of increasing frequency (decreasing wavelength): radio waves, microwaves, infrared, visible light, ultraviolet, X-rays, gamma rays. All travel at the speed of light in vacuum and need no medium. Uses: radio/TV communication; microwaves in cooking and communications; infrared in heating and remote controls; visible light in vision/photosynthesis; ultraviolet in sterilisation (excess harms skin/eyes); X-rays in medical imaging (controlled doses); gamma rays in cancer treatment and sterilisation. **Radioactivity awareness:** some nuclei are unstable and emit alpha/beta/gamma radiation; ionising radiation damages cells, so sources are shielded, handled with distance/time limits by trained staff, and never handled by students. Benefits (medicine, power, dating awareness) and risks are weighed together.

#### Summary points
- Q = mcΔT; water c = 4,200 J/kg°C; real efficiency is below 100%.
- Latent heat changes state without changing temperature.
- Renewable versus non-renewable judged on availability, reliability, cost and environment together.
- Spectrum order radio → gamma; higher frequency means more energetic and more hazardous radiation.

#### Practice exercises
1. Heat to raise 1 kg of water by 30°C (c = 4,200 J/kg°C).
2. A kettle transfers 126,000 J in 90 s. Power?
3. Order: X-rays, radio waves, visible light, microwaves (increasing frequency).
4. One renewable source, one advantage, one limitation.
5. Why does melting ice stay at 0°C while absorbing heat?

**Answers:** 1. 1 × 4,200 × 30 = **126,000 J**. 2. 126,000 ÷ 90 = **1,400 W**. 3. Radio waves, microwaves, visible light, X-rays. 4. E.g. solar — abundant/clean in use, but unavailable at night without storage. 5. Absorbed energy overcomes forces of attraction between particles instead of increasing their kinetic energy, so temperature stays constant (latent heat).'),
(8, 'Electromagnetism: electromagnets, motors, generators and transformers', '["8", "Electromagnetism: electromagnets, motors, generators and transformers", "Energy"]'::jsonb, '### Week 8 — Electromagnetism
- Subtopics: magnetic fields and field patterns; electromagnet strength factors and uses; motor effect and d.c. motor in outline; electromagnetic induction and generator in outline; transformers and power transmission; a.c./d.c. and electrical safety revisited in application.', '**TOPIC:** Electricity making magnetism, magnetism making electricity — and the machines built on both.
*Brief recap:* JSS1 met circuits and magnets; JSS2 met resistance, electrical power and safety. This week unites electricity and magnetism.

#### Meaning
A current-carrying wire produces a **magnetic field** around it; coiling the wire into a solenoid concentrates the field, and an iron core makes a strong **electromagnet** that can be switched on and off. Strength increases with: more turns, larger current, iron (soft magnetic) core. Uses: scrapyard cranes, electric bells, relays, loudspeakers awareness, magnetic locks. Unlike a permanent magnet, an electromagnet''s strength is controllable and it loses magnetism when current stops (soft iron core) — exactly what a crane needs to drop its load.

#### Motor effect and induction
A current-carrying conductor in a magnetic field experiences a **force** (motor effect); reversing current or field reverses force. The **d.c. motor** in outline: coil in a magnetic field, split-ring commutator reversing current each half-turn so rotation continues one way. Uses: fans, blenders, electric vehicles awareness. **Electromagnetic induction** is the reverse: moving a magnet into a coil (or coil through a field) induces a voltage; faster movement, more turns and stronger magnet increase induced voltage. The **generator** in outline rotates a coil in a magnetic field to produce alternating current (a.c.); a dynamo/commutator arrangement gives direct current (d.c.) awareness. Motors turn electrical energy into kinetic; generators turn kinetic into electrical — same components, opposite energy flow.

#### Transformers and transmission
Alternating current (a.c.) reverses direction periodically; direct current (d.c.) flows one way. A **transformer** changes a.c. voltage using two coils on an iron core: Vs/Vp = Ns/Np (secondary/primary voltage = turns ratio). Primary 240 V, Np = 1,000 turns, Ns = 100 turns: Vs = 240 × 100/1,000 = **24 V** (step-down). With Np = 500 and Ns = 2,000: Vs = 240 × 2,000/500 = **960 V** (step-up). Check turns before substituting. Transformers work only with a.c. (changing field induces voltage; steady d.c. gives no continuous induction). Power transmission steps voltage up and current down to reduce heating losses in cables (P = VI; for fixed power, higher V means lower I, and cable heating depends on current), then steps down for safe home use. Safety revisited: insulation, earthing, fuses/circuit breakers, never overloading sockets, water kept from electrical appliances (JSS2 Second Term Week 8 applied).

#### Summary points
- Electromagnet strength: turns, current, iron core; switchable unlike permanent magnets.
- Motor effect: current + field → force; induction: movement + field → voltage.
- Transformer ratio Vs/Vp = Ns/Np; a.c. only.
- Transmission steps up voltage to cut current and heating losses.

#### Practice exercises
1. Three ways to strengthen an electromagnet.
2. Motor or generator: (a) fan (b) power station alternator. Energy conversion in each?
3. Transformer: Vp = 240 V, Np = 800, Ns = 40. Find Vs.
4. Why will a transformer not work on steady d.c.?
5. Why is electricity transmitted at high voltage?

**Answers:** 1. More turns; larger current; iron core. 2. (a) Motor, electrical → kinetic. (b) Generator, kinetic → electrical. 3. Vs = 240 × 40/800 = **12 V**. 4. Induction needs a changing magnetic field; steady d.c. gives a steady field and no continuous induced voltage. 5. For the same power, higher voltage means lower current, reducing heating energy losses in transmission cables.'),
(9, 'BECE revision integration: definitions, diagrams, calculations and practical reasoning', '["9", "BECE revision integration: definitions, diagrams, calculations and practical reasoning", "All strands"]'::jsonb, '### Week 9 — BECE revision integration
- Subtopics: JSS1–JSS3 strand map; integrated items linking chemistry, biology and physics; diagram labelling discipline; calculation layout with units; practical-safety and fair-test reasoning; personal error log.', '**TOPIC:** Chemistry, biology and physics answering together, the way structured questions demand.
*Brief recap:* Revision by design. New learning ended at Week 8; Weeks 9–10 convert coverage into examination performance.

#### Meaning
BECE science questions mix recall (definitions), explanation (why/how), diagram labelling, calculation with units, and practical reasoning (fair tests, safety, interpreting results). Marks leak through vague definitions (“energy is power”), unlabelled or mislabelled diagrams, calculations without formulae or units, and conclusions that go beyond the data. Revision therefore practises the **answer shapes**: definition = term + distinguishing feature; explanation = cause → mechanism → effect; calculation = formula → substitution → answer with unit; practical conclusion = pattern in results + evidence figures + limitation.

#### JSS1–JSS3 strand map
| Strand | JSS1 foundation | JSS2 step-up | JSS3 examination level |
|---|---|---|---|
| Matter | States, mixtures, separation | Atoms, periodic table, acids/bases | Bonding, reactivity, rates, carbon chemistry |
| Living things | Classification, cells, nutrition, body systems | Reproduction, transport, ecology, microorganisms | Genetics, coordination, homeostasis |
| Energy | Forms, heat/light/sound, circuits, magnets | Forces/pressure/work, waves, electricity II | Motion/Newton, heat calculations, electromagnetism |
| Earth/environment | Soil, water cycle, weather, pollution | Nutrient cycles, conservation | Fuels/pollution, energy resources, radiation awareness |

#### Integrated practice
1. **Chemistry in biology:** Respiration is exothermic; photosynthesis is endothermic. State the energy direction in each and name the energy store changed.
2. **Physics in biology:** A student of mass 60 kg climbs stairs of vertical height 5 m in 10 s (g = 10 m/s²). Work done against gravity and average power?
3. **Diagram discipline:** Label a reflex arc and a fractionating column from memory; check every label line touches the correct part.
4. **Practical reasoning:** Testing whether temperature affects reaction rate, a student changes temperature and concentration together and concludes temperature is responsible. Fault and correction?
5. **Calculation layout:** A 2,400 W heater on 240 V supply: current drawn? Show formula, substitution, unit.

**Answers:** 1. Respiration: chemical store in glucose → energy transferred to surroundings (exothermic). Photosynthesis: light → chemical store in glucose (endothermic). 2. Work = mgh = 60 × 10 × 5 = **3,000 J**; power = 3,000 ÷ 10 = **300 W**. 3. Reflex arc: receptor, sensory neurone, relay neurone, motor neurone, effector. Column top to bottom: refinery gas, petrol, naphtha, kerosene, diesel, lubricating oil, bitumen. 4. Two variables changed, so cause cannot be assigned; repeat changing temperature only, concentration/volume/mass of solid held constant. 5. P = VI, so I = P/V = 2,400 ÷ 240 = **10 A**.

#### Error log and final-weeks order
Log errors by type: definition vagueness, diagram labels, unit missing, formula misrecalled, conclusion beyond data, safety point omitted. Repair top types first with short drills; then timed structured questions; then full mock conditions (Week 10). Practical-safety answers always name the hazard and the precaution together (“eye protection against acid splashes”, not merely “be careful”).

#### Summary points
- Answer shapes: definition, explanation chain, calculation layout, evidence-based conclusion.
- Strand map locates gaps by cell across JSS1–JSS3.
- Fair tests change one variable; safety answers pair hazard with precaution.
- Error log directs final revision to personal weaknesses.

#### Practice exercises
1. Define *catalyst* in examination shape (term + distinguishing features).
2. A conclusion says “the plant grew best in sunlight” from heights 12 cm (sun) and 9 cm (shade) with one plant each. Limitation?
3. Which strand-map cell holds transformers, and what JSS2 topic does it build on?
4. Hazard + precaution for heating a flammable liquid in a school laboratory.

**Answers:** 1. A substance that speeds up a chemical reaction and is unchanged at the end. 2. Only one plant per condition — individual variation could explain the difference; repeat with several plants and compare averages. 3. Energy, JSS3 electromagnetism; builds on JSS2 Second Term electricity II (power/safety) and JSS1 magnets; a.c./d.c. is pre-taught in Week 8 here. 4. Hazard: vapour igniting; precaution: heat with a water bath/electric heater, no naked flame, supervised, small quantities, eye protection.'),
(10, 'Mock practice in past-question style (original), with answers and examination techniques', '["10", "Mock practice in past-question style (original), with answers and examination techniques", "All strands"]'::jsonb, '### Week 10 — Mock practice in past-question style (original)
- Subtopics: objective-style section; theory-style structured questions with calculations; full answers and marking guidance; examination techniques. No new topic.', '**TOPIC:** A full rehearsal under examination discipline. All items are original MOA questions written in BECE style; no actual past question is reproduced.
*Brief recap:* No new topic. Confirm current BECE format/marks/timings before treating any timing here as official.

#### Meaning
A rehearsal of exam answering under discipline; the mock sections below replace the usual practice-and-answers block. No new topic.

#### Examination techniques
- **Read instructions first:** compulsory questions, choices, where answers are written.
- **Budget time by marks** as practice guidance; structured questions earn part-marks — attempt every part, even when unsure of an earlier part.
- **Definitions** need the distinguishing feature; **explanations** need the mechanism, not a restated question.
- **Diagrams:** label lines to the exact part, title where asked, pencil for drawing, pen for labels if instructed.
- **Calculations:** formula, substitution, answer, unit — four separate chances to earn marks.
- **Practical items:** name hazard + precaution; fair test = one variable changed, others controlled, outcome measured.
- **Checking:** units present, ratios/percentages sane, conclusions tied to figures in the question.

#### Mock Section A — Objective style
1. Electron configuration of chlorine (17) is: (a) 2,8,7 (b) 2,7,8 (c) 8,8,1 (d) 2,8,8
2. Which metal displaces copper from copper(II) sulfate? (a) silver (b) gold (c) zinc (d) platinum
3. Incomplete combustion of methane may produce: (a) oxygen (b) carbon monoxide (c) nitrogen (d) hydrogen
4. Cross Tt × Tt phenotype ratio (T dominant) is: (a) 1:1 (b) 3:1 (c) 1:2:1 phenotypes (d) all dominant
5. The reflex arc order is: (a) effector → sensory → relay → motor → receptor (b) receptor → sensory → relay → motor → effector (c) receptor → motor → relay → sensory → effector (d) sensory → receptor → effector → relay → motor
6. Acceleration from rest to 15 m/s in 5 s is: (a) 3 m/s² (b) 10 m/s² (c) 20 m/s² (d) 75 m/s²
7. Heat to raise 2 kg water by 5°C (c = 4,200) is: (a) 4,200 J (b) 21,000 J (c) 42,000 J (d) 84,000 J
8. Transformer step-up has: (a) Ns < Np (b) Ns > Np (c) Ns = Np (d) no iron core
9. Which is renewable? (a) coal (b) natural gas (c) solar (d) diesel
10. Ionic compounds conduct electricity when: (a) solid (b) molten or in solution (c) powdered (d) frozen

**Answers A:** 1. (a). 2. (c) zinc. 3. (b). 4. (b) 3:1. 5. (b). 6. (a) 15 ÷ 5 = 3 m/s². 7. (c) 2 × 4,200 × 5 = 42,000 J. 8. (b). 9. (c). 10. (b).

#### Mock Section B — Theory style (structured)
1. (a) Write the electron configuration of sodium (11) and state the ion it forms. (b) Explain why sodium chloride has a high melting point. (4 marks)
2. (a) State two conditions necessary for rusting. (b) Explain how galvanising prevents rusting. (c) A reaction produces 120 cm³ gas in 40 s; average rate? (5 marks)
3. (a) Both parents are Tt for a recessive condition. Draw/describe the Punnett square and give the probability of an affected child. (b) State who determines a baby''s sex and why. (5 marks)
4. (a) A 4 kg trolley accelerates at 2.5 m/s². Resultant force? (b) A second trolley moves with a velocity–time graph that is a straight line from rest to 10 m/s in 4 s. Distance travelled? (4 marks)
5. (a) Transformer: Vp = 240 V, Np = 1,200, Ns = 60. Find Vs. (b) Why is power transmitted at high voltage? (4 marks)

**Answers B:**
1. (a) 2,8,1; loses the outer electron to form **Na⁺** (2,8). (b) Strong electrostatic attractions between oppositely charged ions throughout the giant lattice require much heat energy to break.
2. (a) Oxygen (air) and water. (b) Zinc coating bars air/water from iron and, being more reactive, corrodes sacrificially in preference to iron. (c) 120 ÷ 40 = **3 cm³/s**.
3. (a) Gametes T/t × T/t → TT, Tt, Tt, tt; affected (tt) probability **1 in 4 (25%)**. (b) The father: sperm carry X or Y; egg always X; XX female, XY male.
4. (a) F = ma = 4 × 2.5 = **10 N**. (b) Area = ½ × 4 × 10 = **20 m**.
5. (a) Vs = 240 × 60/1,200 = **12 V**. (b) Higher voltage means lower current for the same power, reducing heating losses in cables.

#### Marking guidance for the mock
Objective: one mark each. Structured: recall marks for correct facts, explanation marks only where mechanism is stated, calculation marks split across formula/substitution/answer/unit. Diagram labels must touch the correct structure. Conclusions without supporting figures earn no conclusion mark.

#### Summary points
- Attempt every part; part-marks reward partial knowledge.
- Definition, mechanism, diagram accuracy, calculation layout and evidence-based conclusions are the five mark-earning shapes.
- Log mock errors by type and repair the top types before the next rehearsal.

*End of Intermediate Science JSS3 Second Term source.*')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'intermediate-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss3', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 12, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS Islamic Studies curriculum in this run; re-check against the official document and the school''s approved textbook/BECE syllabus before printing.\n> 2. Qur''an quotations are given by reference, transliteration aid and short meaning (paraphrase), not as a substitute for the mushaf. Verify every Arabic word, transliteration and surah/verse reference with a qualified Islamic Studies/Arabic teacher before printing. Memorisation must be checked from the mushaf.\n> 3. Hadith are summarised by theme with source named; verify exact wording, narrator and grading in the approved textbook — do not present a paraphrase as the Prophet''s ﷺ exact words.\n> 4. Fiqh details (Jumu''ah/Eid/janazah, qasr/jam'' in travel, riba/debt/inheritance outline) follow widely taught basics; where schools of fiqh differ in detail, teach the school community''s practice and note that valid differences exist. Do not declare other valid practice wrong. Inheritance is outline/principles only — no share calculations unless the approved textbook requires them.\n> 5. Seerah/caliphate dates and succession accounts follow the commonly taught Sunni school outline; teach factually without sectarian polemic, and verify in the approved textbook. Sensitive events (fitnah under Ali (RA)) are outline/lessons only — no graphic detail, no blaming whole groups.\n> 6. Arabic transliteration is a reading aid only; correct pronunciation (makhraj) and tajwid must be taught orally by the teacher.\n> 7. Confirm which surahs the school requires for memorisation this term, whether Arabic script writing is examined, and the BECE paper pattern in this state/school."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Al-Qur''an: Surah Al-Ma''un (107) & Al-Kawthar (108)', '["1", "Al-Qur''an: Surah Al-Ma''un (107) & Al-Kawthar (108)", "Recite/explain both; link worship to social duty/gratitude", "Recitation; meaning discussion", "Mushaf, surah chart"]'::jsonb, '- **Week 1 — Qur''an:** Surah Al-Ma''un (107, denying judgement, neglecting orphan/poor, heedless prayer, withholding small help); Surah Al-Kawthar (108, abundant good, prayer and sacrifice, gratitude). Activities: recitation, discussion.', 'TOPIC: Surah Al-Ma''un (107) and Surah Al-Kawthar (108)

Meaning: JSS1 learnt Al-Ikhlas/Al-Falaq and JSS2 An-Nas/Al-Asr. Surah Al-Ma''un (الماعون, 107) warns that denying the Day of Judgement shows in neglecting orphans and the poor, heedless prayer done for show, and withholding even small help. Surah Al-Kawthar (الكوثر, 108) answers with gratitude: Allah gave abundant good, so pray and sacrifice for Him alone. Meanings below are paraphrase — recite and memorise from the mushaf.

Surah Al-Ma''un (107) — small kindnesses:
1. Meaning in brief: Have you seen the one who denies the Judgement? That is the one who repels the orphan and does not urge feeding the poor. Woe to those who pray but are heedless of their prayer, who show off, and who withhold al-ma''un (commonly explained as small help/household items lent to neighbours; tafsir varies — verify). (Paraphrase of 107:1–7.)
2. Transliteration aid: Ara''ayta lladhī yukadhdhibu bi d-dīn. Fa dhālika lladhī yadu''''u l-yatīm. Wa lā yaḥuḍḍu ''alā ṭa''āmi l-miskīn. Fa waylun li l-muṣallīn. Alladhīna hum ''an ṣalātihim sāhūn. Alladhīna hum yurā''ūn. Wa yamna''ūna l-mā''ūn. [Recitation aid only — verify with teacher/mushaf.]
3. Lessons: True faith joins prayer to social duty: care for orphans, feeding the poor, praying attentively for Allah not for show (riya), and lending small help willingly. Worship without kindness is condemned.
4. Al-ma''un examples today: lending a bucket/pen, sharing water, helping a neighbour carry a load — small acts, big weight.

Surah Al-Kawthar (108) — abundant good:
1. Meaning in brief: Indeed We have given you al-Kawthar (abundant good; also a river in Paradise as taught). So pray to your Lord and sacrifice. Indeed your enemy is the one cut off. (Paraphrase of 108:1–3.)
2. Transliteration aid: Innā a''ṭaynāka l-kawthar. Fa ṣalli li rabbika wa nḥar. Inna shāni''aka huwa l-abtar. [Recitation aid only — verify.]
3. Lessons: Count Allah''s gifts with gratitude expressed in prayer and sacrifice/giving; do not let mockers define your worth. Shortest surah in the Qur''an (three verses), as commonly taught.
4. Link between the surahs: Al-Ma''un condemns withholding; Al-Kawthar commands giving. The believer prays attentively and shares.

| Surah | Key warning/gift | Learner action |
|---|---|---|
| Al-Ma''un 107 | Neglect orphan/poor, showy heedless prayer, withhold help | Care, feed, pray with presence, lend |
| Al-Kawthar 108 | Abundant good given | Thank Allah in prayer and giving |

Summary: Al-Ma''un joins faith to orphan/poor care, attentive sincere prayer and small kindnesses. Al-Kawthar teaches gratitude for abundant good through prayer and sacrifice/giving.

Practice:
1. State two behaviours Al-Ma''un condemns besides heedless prayer.
2. What is al-ma''un commonly explained as? Give a school/home example.
3. What does Al-Kawthar command after mentioning abundant good?
4. How do the two surahs link on giving?
5. Why is prayer for show (riya) condemned?

Answers:
1. Repelling the orphan; not urging feeding the poor; withholding small help. Any two.
2. Commonly: small help/items lent to neighbours; e.g. lending a pen/bucket, sharing water.
3. Pray to your Lord and sacrifice (for Allah alone).
4. Al-Ma''un condemns withholding; Al-Kawthar commands grateful giving.
5. Prayer must be for Allah with presence; show empties it of sincerity.'),
(2, 'Hadith: seeking knowledge; removing harm', '["2", "Hadith: seeking knowledge; removing harm", "Explain two hadith themes and apply them at school/home", "Discussion; scenarios", "Hadith chart"]'::jsonb, '- **Week 2 — Hadith:** Seeking knowledge as a path; removing harmful things from the road as charity/faith. Activities: discussion, application scenarios.', 'TOPIC: Hadith on knowledge and removing harm

Meaning: JSS1 hadith covered intention and cleanliness; JSS2 brotherhood and good speech. JSS3 adds seeking knowledge (''ilm) and removing harm from people''s way — learning as worship, and public kindness as faith. Hadith below are theme summaries; verify exact wording/narrator/source in the approved textbook.

Seeking knowledge:
1. Theme summary: Whoever follows a path seeking knowledge, Allah makes easy for him a path to Paradise; the angels lower their wings for the seeker of knowledge, pleased with what he does. (Reported in Muslim, as commonly cited — verify wording/source.)
2. Meaning: Learning Qur''an, Islamic knowledge and beneficial school knowledge with sincere intention is rewarded; respect teachers, ask questions politely, revise, and act on what you learn — knowledge without action is incomplete.
3. Manners of the learner: intention for Allah, listening, note-taking, not mocking questions, teaching others what you know, avoiding cheating (amanah, JSS2).
4. Knowledge and humility: the more you learn, the more you know your limits (link Week 7 tawadu'').

Removing harm from the road:
1. Theme summary: Faith has many branches; the highest is La ilaha illallah, the lowest is removing something harmful from the road; modesty (haya) is a branch of faith. Also taught: removing harm is charity (sadaqah). (Reported in Bukhari and Muslim, as commonly cited — verify.)
2. Meaning: Clearing stones, glass, thorns or blockage from a path, filling a dangerous hole or warning others, is faith in action and charity without money.
3. Modern examples: moving broken glass from a school corridor, reporting a leaking wire/open drain to authority instead of touching danger yourself, keeping exits clear, not littering paths/water.
4. Safety limit: do not handle dangerous objects (live wire, chemicals); inform an adult/authority. Removing harm must not create greater harm.

| Hadith theme | Core action | School example |
|---|---|---|
| Seeking knowledge | Learn sincerely, act on it | Revise, ask, teach a friend |
| Removing harm | Clear/warn/report danger | Move glass safely; report open drain |
| Modesty (haya) | Shame before Allah from sin | Lower gaze/speech, honest conduct |

Summary: Seeking beneficial knowledge sincerely eases the path to Paradise and demands action and humility. Removing harm from people''s way is the lowest branch of faith and a form of charity, done safely.

Practice:
1. State the knowledge hadith theme in your own words with its source as taught.
2. Give three manners of a learner.
3. Why is removing harm called charity?
4. Give two modern removing-harm examples, one involving reporting not touching.
5. How does haya connect to both hadith?

Answers:
1. Seeking knowledge sincerely is rewarded and eases the path to Paradise (Muslim, as taught/verified).
2. Example: sincere intention, listening/note-taking, respecting teacher, acting on knowledge, no cheating. Any three.
3. It benefits people and earns reward like giving, without money.
4. Example: safely move glass from corridor; report live wire/open drain to authority. Accept sensible pair.
5. Modesty before Allah restrains sin, makes learning sincere and public conduct careful. Accept reasoned link.'),
(3, 'Seerah V: Passing of the Prophet ﷺ; Abu Bakr (RA)', '["3", "Seerah V: Passing of the Prophet ﷺ; Abu Bakr (RA)", "Retell Farewell-to-Abu Bakr outline; Qur''an compilation", "Timeline work", "Timeline chart"]'::jsonb, '- **Week 3 — Seerah V:** Farewell Sermon recap in one line only, illness/death of Prophet ﷺ (11 AH/632 CE), Abu Bakr (RA) caliphate, ridda outline, Qur''an compilation under Abu Bakr/Zayd ibn Thabit (RA). Activities: timeline.', 'TOPIC: Seerah: passing of the Prophet ﷺ; Abu Bakr (RA) caliphate outline

Meaning: JSS2 ended at the Farewell Sermon. JSS3 continues respectfully: the Prophet''s ﷺ final illness and passing, the community''s grief and steadiness, and Abu Bakr as-Siddiq (RA) as first caliph preserving unity and the Qur''an. Outline only; verify dates/details in the approved textbook.

Final days and passing:
1. After the Farewell Pilgrimage/Sermon (10 AH), the Prophet ﷺ returned to Madinah; in 11 AH (632 CE) he fell ill and passed away in Madinah, where he was buried. [Verify month/day as taught; do not add detail beyond textbook.]
2. Abu Bakr (RA) steadied the grieving community: he recited Aal-e-Imran 3:144 (Muhammad ﷺ is a Messenger; messengers passed before him, paraphrase — verify) and reminded them Allah is the Ever-Living who does not die (cf. 3:2/2:255; Bukhari report, as taught).
3. Lesson: Love for the Prophet ﷺ means following his guidance after him, patience in grief, and holding to Qur''an and Sunnah.

Abu Bakr (RA), first caliph (11–13 AH / 632–634 CE outline):
1. Chosen after consultation among Companions in Madinah (Saqifah outline) as taught; known as as-Siddiq (the truthful), closest companion, who accompanied the Hijrah (JSS2).
2. Ridda outline: some tribes withheld zakah/revolted after the Prophet''s ﷺ passing; Abu Bakr (RA) acted to preserve unity and zakah obligation. Teach outline/lessons only, no graphic detail.
3. Compilation of the Qur''an: after many memorizers were martyred (Yamamah, as taught), Umar (RA) urged collection; Abu Bakr (RA) commissioned Zayd ibn Thabit (RA) to collect the written Qur''an as suhuf (sheets) kept with Abu Bakr, then Umar, then Hafsah (RA), as taught.
4. Character lessons: truthfulness, firmness with gentleness, consultation, spending wealth for Islam, humility in leadership.

| Event | Date outline | Lesson |
|---|---|---|
| Farewell Sermon | 10 AH | Equality, rights, hold to guidance |
| Passing of Prophet ﷺ | 11 AH / 632 CE | Patience; worship Allah alone |
| Abu Bakr (RA) caliph | 11–13 AH | Unity, shura, firmness |
| Qur''an collected | Under Abu Bakr (RA) | Preserve revelation carefully |

Summary: The Prophet ﷺ passed away in Madinah in 11 AH; Abu Bakr (RA) steadied the community, preserved unity/zakah in the ridda outline, and commissioned Zayd ibn Thabit (RA) to collect the Qur''an as suhuf.

Practice:
1. When/where did the Prophet ﷺ pass away (outline)?
2. How did Abu Bakr (RA) steady the community?
3. Who collected the Qur''an under Abu Bakr (RA), and why was it urgent?
4. What was the ridda outline about?
5. Give two character lessons from Abu Bakr (RA).

Answers:
1. 11 AH / 632 CE, Madinah.
2. Recited 3:144 (Messenger who passed) and reminded them Allah is Ever-Living who does not die.
3. Zayd ibn Thabit (RA); many memorizers martyred, written revelation needed gathering/preservation.
4. Tribes withholding zakah/revolting after the Prophet''s ﷺ passing; unity/obligation preserved. Outline only.
5. Example: truthfulness, consultation, firmness with gentleness, humility. Any two.'),
(4, 'Khulafa ar-Rashidun: Umar, Uthman, Ali (RA)', '["4", "Khulafa ar-Rashidun: Umar, Uthman, Ali (RA)", "Outline administration, mushaf standardisation, lessons", "Timeline; lesson matching", "Timeline chart"]'::jsonb, '- **Week 4 — Caliphs:** Umar (RA) administration/diwan/calendar; Uthman (RA) standard mushaf/expansion; Ali (RA) knowledge/justice, fitnah outline/lessons. Activities: timeline, lessons.', 'TOPIC: Rightly Guided Caliphs outline

Meaning: Khulafa ar-Rashidun (Rightly Guided Caliphs) are Abu Bakr, Umar, Uthman and Ali (RA), who led the community after the Prophet ﷺ in the commonly taught Sunni outline. Week 3 covered Abu Bakr (RA); Week 4 outlines the other three factually, without sectarian polemic. Verify dates/details in the approved textbook.

Umar ibn al-Khattab (RA), second caliph (13–23 AH / 634–644 CE outline):
1. Known for justice (''adl, JSS2) and strong administration: diwan (register/stipends), provinces/governors, judges, and the Hijri calendar dating from Hijrah, as taught.
2. Expansion outline: Muslim rule extended into Persia, Syria and Egypt; Jerusalem received peacefully under terms as taught. Outline only.
3. Lessons: justice even against the powerful, accountability of governors, simplicity of the ruler, consultation.

Uthman ibn Affan (RA), third caliph (23–35 AH / 644–656 CE outline):
1. Known for generosity (financing needs of the community) and modesty (haya).
2. Standard mushaf: as Islam spread and recitation differences appeared, Uthman (RA) commissioned a committee (including Zayd ibn Thabit (RA)) to produce standard copies from the collected Qur''an and sent them to provinces, as taught. This preserved one text.
3. Expansion/naval outline and public works (wells, mosque expansion) as taught. Later unrest ended in his martyrdom (35 AH) — outline only, no graphic detail, no group blame.

Ali ibn Abi Talib (RA), fourth caliph (35–40 AH / 656–661 CE outline):
1. Cousin/son-in-law of the Prophet ﷺ, known for knowledge, bravery and justice; capital moved to Kufah in his time as taught.
2. Fitnah outline: serious disagreement/conflict among Muslims over justice for Uthman''s (RA) killing and leadership; battles (Jamal, Siffin) occurred. Teach factually in outline, respect all Companions, draw lessons: unity, verifying news, avoiding hasty violence, seeking reconciliation. No sectarian polemic.
3. Ali (RA) was martyred in 40 AH; Hasan (RA) later made peace, as taught in outline.

| Caliph (RA) | Dates outline | Remembered for |
|---|---|---|
| Abu Bakr | 11–13 AH | Unity, Qur''an collection |
| Umar | 13–23 AH | Justice, administration, calendar |
| Uthman | 23–35 AH | Generosity, standard mushaf |
| Ali | 35–40 AH | Knowledge, justice, fitnah lessons |

Summary: Umar (RA) organised justice/administration and the Hijri calendar; Uthman (RA) standardised the mushaf and gave generously; Ali (RA) modelled knowledge/justice amid fitnah whose lesson is unity, verification and reconciliation.

Practice:
1. Name the four Rightly Guided Caliphs in order with date outlines.
2. Give two administrative works of Umar (RA).
3. Why did Uthman (RA) commission standard mushaf copies?
4. State the fitnah outline in two factual sentences with one lesson.
5. Why must this topic be taught without group blame?

Answers:
1. Abu Bakr 11–13, Umar 13–23, Uthman 23–35, Ali 35–40 AH (RA).
2. Example: diwan, provinces/judges, Hijri calendar, governor accountability. Any two.
3. Spread of Islam/recitation differences; preserve one standard text in provinces.
4. Disagreement/conflict after Uthman''s (RA) martyrdom, including Jamal/Siffin; lesson unity/verification/reconciliation. Accept outline.
5. It prevents hatred/injustice, respects Companions, and keeps history factual.'),
(5, 'Fiqh: Jumu''ah, Eid, janazah, travel prayer outline', '["5", "Fiqh: Jumu''ah, Eid, janazah, travel prayer outline", "Distinguish congregational prayers; state outlines", "Chart work; scenarios", "Prayer chart"]'::jsonb, '- **Week 5 — Prayer outlines:** Jumu''ah khutbah/congregation, Eid al-Fitr/al-Adha prayer outline, janazah outline, qasr/jam'' travel outline with differences flagged. Activities: chart, scenarios.', 'TOPIC: Fiqh: congregational and special prayers outline

Meaning: JSS1 taught daily salah basics; JSS3 outlines special congregational prayers: Jumu''ah (Friday), Eid prayers, janazah (funeral prayer), and travel concessions qasr/jam''. Outlines only; details differ by madhhab — teach the school community''s practice and note valid differences.

Jumu''ah (Friday prayer):
1. Jumu''ah replaces Dhuhr on Friday for those obliged/able to attend congregation, with khutbah (sermon) before two rak''ahs in congregation, as taught. Surah Al-Jumu''ah (62) commands hastening to remembrance when called (62:9 reference, paraphrase — verify).
2. Manners: ghusl/clean dress/perfume as taught, arrive early, listen silently to khutbah, no talking/distraction, greet and reconcile with others.
3. Who is not obliged (women, travellers, sick, etc.) and validity conditions differ in detail — approved textbook/madhhab only. Learners attend as family/school directs.

Eid prayers:
1. Eid al-Fitr (1 Shawwal, after Ramadan) and Eid al-Adha (10 Dhul-Hijjah, hajj season, JSS2) have congregational Eid prayer in the morning with extra takbirs, followed by khutbah, as taught. Number/order of takbirs differs by madhhab — teach local practice.
2. Sunnah manners outline: ghusl, best clothes, takbir, greeting, charity (zakat al-fitr before Eid al-Fitr prayer, JSS2), sharing food/meat (Eid al-Adha), visiting/reconciling.
3. Obligation level of Eid prayer differs by madhhab (wajib/sunnah mu''akkadah/fard kifayah views) — flag, do not declare other practice wrong.

Janazah (funeral prayer) outline:
1. When a Muslim dies: washing (ghusl), shrouding (kafan), janazah prayer, burial — communal obligation (fard kifayah) outline as taught; details by madhhab/family.
2. Janazah prayer is standing, with takbirs (four in majority practice; detail by madhhab) and du''a for the deceased, no ruku''/sujud, as taught. Learners participate only as family/school directs; conduct is quiet, respectful, comforting to bereaved.
3. Lessons: remember death, pray for others, settle debts/rights of people, reconcile while alive.

Travel prayer: qasr and jam'' outline:
1. Qasr: shortening four-rak''ah prayers to two while travelling, as taught from Qur''an An-Nisa 4:101 reference (paraphrase — verify). Jam'': combining Dhuhr+Asr or Maghrib+Isha at one time in travel/need, as taught.
2. Distance/duration thresholds and which prayers combine differ by madhhab — approved textbook only; do not apply to ordinary school days without valid travel/need as taught.
3. Concession is Allah''s mercy; using it correctly is obedience, abusing it is not.

| Prayer | When | Outline |
|---|---|---|
| Jumu''ah | Friday midday | Khutbah + 2 rak''ahs congregation |
| Eid al-Fitr/Adha | 1 Shawwal / 10 Dhul-Hijjah morning | Congregation, extra takbirs, khutbah |
| Janazah | At death | Standing takbirs + du''a, no ruku''/sujud |
| Qasr/jam'' | Valid travel | Shorten 4→2; combine pairs as taught |

Summary: Jumu''ah is khutbah plus two congregational rak''ahs on Friday; Eid prayers mark Fitr/Adha mornings with extra takbirs; janazah is standing du''a for the deceased; qasr/jam'' are travel concessions. Details follow local madhhab.

Practice:
1. Outline Jumu''ah in order and give two khutbah manners.
2. Distinguish Eid al-Fitr and Eid al-Adha by date and one practice each.
3. What is different about janazah prayer movements?
4. Define qasr and jam'' with one caution.
5. Why flag madhhab differences instead of declaring one practice wrong?

Answers:
1. Khutbah then two rak''ahs congregation; arrive early, listen silently, clean dress. Accept outline + two.
2. Fitr 1 Shawwal after Ramadan, zakat al-fitr before prayer; Adha 10 Dhul-Hijjah, sacrifice/meat sharing. 
3. Standing only, takbirs/du''a, no ruku''/sujud.
4. Qasr shorten 4 to 2; jam'' combine pairs in travel/need; thresholds differ — follow taught madhhab, no abuse.
5. Valid scholarly differences exist; respect preserves unity and accuracy.'),
(6, 'Fiqh: Halal livelihood & financial ethics', '["6", "Fiqh: Halal livelihood & financial ethics", "Explain halal earning, riba/debt, inheritance principles outline", "Scenarios; matching", "Fiqh chart"]'::jsonb, '- **Week 6 — Livelihood:** Halal earning, honest trade, riba prohibition, debt repayment, workers''/employers'' rights, inheritance principles outline. Activities: scenarios.', 'TOPIC: Fiqh: halal earning, riba, debt and inheritance principles

Meaning: Islam joins worship to honest daily life (Al-Ma''un, Week 1). Halal livelihood (kasb halal) is earning by lawful, honest means; riba (interest/usury) is prohibited; debts must be repaid; inheritance (mirath) distributes a deceased person''s estate by Allah''s rules. Principles outline only; calculations/contracts detail in approved textbook.

Halal earning and honest trade:
1. Work, trade, farming, crafts and services are honourable when lawful and honest; begging without need is discouraged, as taught. Intention to support family and give charity makes work worship.
2. Honest trade: true measure/weight, disclose defects, no cheating, hoarding to exploit, or selling haram goods. Qur''an Al-Mutaffifin (83) condemns short measure (reference — verify).
3. Workers''/employers'' rights: agreed wage paid promptly and fully; worker does agreed work honestly, cares for tools/property (amanah, JSS2). Written agreements and witnesses for large deals, as taught (Al-Baqarah 2:282 reference outline — verify).

Riba and debt:
1. Riba is prohibited increase on loans/exchanges as defined in fiqh; Qur''an Al-Baqarah 2:275 permits trade and prohibits riba (paraphrase — verify). Modern banking/contract details are for qualified scholars/textbook; learners must not label every bank service without knowledge.
2. Debt (dayn): borrow only for need, intend repayment, record it, repay on time; delaying while able is injustice, as taught. Lender should give respite to one in hardship; forgiving as charity is rewarded (2:280 reference outline — verify).
3. Avoid gambling (maysir) and uncertain exploitative deals (gharar outline) as taught; earning must not harm others.

Inheritance principles outline:
1. Before distribution: funeral expenses, debts, and valid bequest (wasiyyah, generally up to one-third; bequest to an heir needs other heirs'' consent as taught) are settled, then heirs receive fixed shares in Qur''an An-Nisa 4:11–12, 176 references. [Outline only — verify; no calculations here.]
2. Principles: Allah fixes shares to protect women, children, parents and orphans; no heir may be denied by custom; estate must not be consumed unjustly.
3. Learners'' duty: respect family property, do not demand inheritance from living parents, learn shares later from qualified teachers/textbook.

| Matter | Rule outline | Learner action |
|---|---|---|
| Earning/trade | Halal, honest measure, disclose defects | No cheating in school/home trade |
| Riba | Prohibited; trade permitted | Avoid interest loans; ask scholars on contracts |
| Debt | Record, intend and repay; respite hardship | Repay small debts promptly |
| Inheritance | Debts/bequest first, fixed shares | Respect estate; no denial of heirs |

Summary: Earn halal by honest work/trade with full measure and prompt wages. Riba and gambling are prohibited, debts recorded and repaid with respite for hardship, and inheritance follows fixed Qur''anic shares after debts/bequest — principles only at JSS3.

Practice:
1. Give three marks of honest trade.
2. Distinguish trade from riba in one sentence with reference as taught.
3. State three debt manners.
4. Order: heirs'' shares, funeral expenses, debts, bequest.
5. Why does fixed inheritance protect the weak?

Answers:
1. True measure, disclose defects, no cheating/hoarding/haram goods. Any three.
2. Trade is lawful exchange of goods/services; riba is prohibited increase on loans (2:275 reference).
3. Borrow for need, record, intend/repay on time; lender gives respite. Any three.
4. Funeral expenses → debts → bequest (within limit) → heirs'' shares, as taught.
5. Shares fixed by Allah cannot be removed by custom/power; women/children/parents/orphans guaranteed rights.'),
(7, 'Akhlaq: humility, forgiveness, stewardship, digital conduct', '["7", "Akhlaq: humility, forgiveness, stewardship, digital conduct", "Give examples; control pride/envy; use phones ethically", "Scenarios", "Scenario cards"]'::jsonb, '- **Week 7 — Akhlaq:** Tawadu'' (humility), ''afw (forgiveness), hasad/kibr dangers, khalifah stewardship of environment, digital akhlaq. Activities: scenarios.', 'TOPIC: Akhlaq: tawadu'', ''afw, stewardship, digital akhlaq

Meaning: JSS1 akhlaq was honesty/kindness/parents; JSS2 amanah/justice/patience/gratitude. JSS3 adds tawadu'' (humility), ''afw (forgiveness), guarding against kibr (pride) and hasad (envy), stewardship (khalifah) of creation, and digital akhlaq for phones/social media.

Humility, pride and envy:
1. Tawadu'': knowing blessings come from Allah, accepting truth from anyone, not boasting about marks/wealth/family, serving others quietly. The Prophet ﷺ modelled humility in dress, food and sitting with people, as taught.
2. Kibr (pride/arrogance): rejecting truth and looking down on people; it blocked Iblis and destroys brotherhood (JSS2). Cure: remember origin/end, thank Allah, praise others.
3. Hasad (envy): wishing another''s blessing removed; a commonly cited hadith warns it eats good deeds (source/grading caution — verify, not in Bukhari/Muslim). Cure: du''a for the person, gratitude for your portion, lawful effort. Ghibtah (wishing similar good without removal) differs — verify term as taught.

Forgiveness and reconciliation:
1. ''Afw: pardoning when able, especially family/friends, seeking Allah''s pardon in return (An-Nur 24:22 reference outline — verify). Forgiveness is strength, not weakness; justice/rights of others still matter.
2. Reconcile quickly: apologise sincerely, repay/restore rights, do not keep grudges or spread quarrels online. Sulh (reconciliation) is beloved to Allah as taught.

Stewardship and digital akhlaq:
1. Khalifah: humans are stewards of earth; do not waste water/food, plant/care for trees, keep environment clean (cleanliness JSS1, removing harm Week 2), treat animals kindly.
2. Digital akhlaq: verify news before forwarding (Al-Hujurat 49:6 reference outline — verify), no insults/mockery/backbiting in chats, guard privacy/photos of others, no cheating with devices, limit screen time for prayer/study/sleep, report harmful content to adult.
3. Respect teachers/elders online and offline: greet, listen, disagree with manners, never record/share people without permission.

| Trait | Opposite danger | Practice |
|---|---|---|
| Tawadu'' humility | Kibr pride | Accept truth, serve quietly |
| Contentment | Hasad envy | Du''a for others, gratitude |
| ''Afw forgiveness | Grudge/revenge | Apologise, restore rights, sulh |
| Khalifah stewardship | Waste/destruction | Save water, plant, clean |
| Digital akhlaq | Rumour/mockery | Verify, guard privacy, report harm |

Summary: Humility defeats pride, contentment defeats envy, forgiveness/reconciliation heals quarrels, stewardship protects creation, and digital akhlaq requires verification, privacy and kind speech online.

Practice:
1. Define tawadu'', kibr and hasad.
2. Give one cure each for pride and envy.
3. When is forgiveness strength, and what must still be restored?
4. Give two stewardship actions at school.
5. A shocking rumour arrives in a class chat. State three Islamic steps.

Answers:
1. Humility before Allah/people; pride rejecting truth/looking down; envy wishing blessing removed.
2. Remember blessings from Allah/praise others; du''a for person/gratitude/lawful effort. Accept sensible cures.
3. Pardoning when able for Allah; others'' rights/property must be repaid/restored.
4. Example: save water, plant/care tree, clean compound, kind to animals. Any two.
5. Verify source, do not forward unverified, no mockery, inform teacher/adult if harmful. Any three.'),
(8, 'Arabic: pronouns, demonstratives, simple sentences', '["8", "Arabic: pronouns, demonstratives, simple sentences", "Read/build nominal & verbal sentences; ask questions", "Reading/writing practice", "Arabic chart"]'::jsonb, '- **Week 8 — Arabic:** Detached pronouns, demonstratives, nominal/verbal sentences, question words, Qur''anic vocabulary reading. Activities: reading/writing.', 'TOPIC: Arabic pronouns and sentences

Meaning: JSS1 Arabic was letters/joined forms/key words; JSS2 madd, tanwin and al- shamsi/qamari. JSS3 builds sentences: detached pronouns (dama''ir), demonstratives (asma'' al-isharah), nominal sentences (jumlah ismiyyah) and verbal sentences (jumlah fi''liyyah), plus question words. Transliteration is a reading aid; pronunciation taught orally. [Verify every Arabic form/vowel with Arabic teacher.]

Detached pronouns (dama''ir munfasilah):
1. أَنَا ana (I), أَنْتَ anta (you, masc. singular), أَنْتِ anti (you, fem. singular), هُوَ huwa (he), هِيَ hiya (she), نَحْنُ nahnu (we), أَنْتُمْ antum (you, masc. plural), هُمْ hum (they, masc.). [Vet vowels/forms.]
2. Pronouns match gender/number of the person; Arabic distinguishes masculine/feminine where English often does not.

Demonstratives (asma'' al-isharah):
1. هٰذَا hadha (this, masc.), هٰذِهِ hadhihi (this, fem.), ذٰلِكَ dhalika (that, masc.), تِلْكَ tilka (that, fem.). Example: هٰذَا كِتَابٌ hadha kitabun (This is a book); هٰذِهِ مَدْرَسَةٌ hadhihi madrasatun (This is a school). [Vet.]
2. Demonstrative agrees with noun gender: kitab (masc.) with hadha, madrasah (fem., ة ending) with hadhihi, as taught.

Simple sentences:
1. Nominal sentence begins with noun/pronoun: اَلطَّالِبُ مُجْتَهِدٌ at-talibu mujtahidun (The student is hardworking). Subject (mubtada'') + predicate (khabar), both nominative in this outline.
2. Verbal sentence begins with verb: كَتَبَ الطَّالِبُ الدَّرْسَ kataba t-talibu d-darsa (The student wrote the lesson). Verb + subject (fa''il) + object (maf''ul bihi) outline.
3. Question words: مَنْ man (who), مَا ma (what), أَيْنَ ayna (where), كَيْفَ kayfa (how), هَلْ hal (yes/no question). Example: أَيْنَ الْمَدْرَسَةُ؟ ayna l-madrasatu? (Where is the school?) [Vet.]

Qur''anic vocabulary reading:
1. Read familiar words in context: اللَّه Allah, رَبّ Rabb (Lord), كِتَاب kitab (book), نُور nur (light), صَبْر sabr (patience, JSS2), حَقّ haqq (truth). Meaning from context/teacher, not guessing.
2. Joining rules, madd and al- assimilation (JSS1–JSS2) still apply in every reading.

| Structure | Arabic example | Meaning |
|---|---|---|
| Pronoun | أَنَا طَالِبٌ | I am a student (masc. speaker) |
| Demonstrative | هٰذَا كِتَابٌ | This is a book |
| Nominal | اَلطَّالِبُ مُجْتَهِدٌ | The student is hardworking |
| Verbal | كَتَبَ الطَّالِبُ الدَّرْسَ | The student wrote the lesson |
| Question | أَيْنَ الْمَدْرَسَةُ؟ | Where is the school? |

Summary: Arabic pronouns/demonstratives agree in gender/number. Nominal sentences are subject+predicate; verbal sentences are verb+subject+object. Question words man/ma/ayna/kayfa/hal build enquiries. All forms vetted orally.

Practice:
1. Give Arabic for I, he, she, we.
2. Choose hadha/hadhihi: ___ kitabun; ___ madrasatun. Write Arabic script if examined.
3. Identify nominal or verbal: at-talibu mujtahidun; kataba t-talibu d-darsa.
4. Translate: ayna l-madrasatu? Write a hal question as taught.
5. Why must demonstratives agree with noun gender?

Answers:
1. Ana, huwa, hiya, nahnu (أَنَا، هُوَ، هِيَ، نَحْنُ).
2. Hadha kitabun; hadhihi madrasatun.
3. Nominal; verbal.
4. Where is the school? Example hal question accepted as taught/vetted.
5. Arabic grammar agreement; wrong gender form is incorrect/confusing.'),
(9, 'BECE revision', '["9", "BECE revision", "Show JSS1–JSS3 learning across strands", "Mixed revision", "All term materials"]'::jsonb, '- **Week 9 — BECE revision:** No new topic; JSS1–JSS3 strand-by-strand revision.', 'TOPIC: BECE revision

Meaning: BECE revision revisits JSS1–JSS3 strand by strand. No new topic. Memorisation, fiqh outlines, seerah order and Arabic reading must all be checked, because BECE builds on three years.

Qur''an and Hadith:
1. JSS1: revelation, Al-Ikhlas (112), Al-Falaq (113); intention/cleanliness hadith. JSS2: An-Nas (114), Al-Asr (103); brotherhood/good speech. JSS3: Al-Ma''un (107), Al-Kawthar (108); knowledge/removing harm.
2. For each surah: recitation from mushaf, brief meaning, two lessons. For each hadith: theme, source as taught, application. Never present paraphrase as exact wording.

Seerah and caliphs:
1. JSS1: birth/early life, first revelation, Makkah period. JSS2: Hijrah, Madinah founding/Charter/brotherhood, Badr–Farewell Sermon outline. JSS3: passing 11 AH, Abu Bakr/Umar/Uthman/Ali (RA) order, Qur''an collection/standard mushaf, fitnah lessons.
2. Timeline order is examinable: birth → revelation → Hijrah → Madinah events → Farewell → passing → four caliphs.

Fiqh and Akhlaq:
1. JSS1: taharah/wudu, salah basics, honesty/kindness/parents, pillars. JSS2: sawm, zakah/sadaqah, hajj/umrah, amanah/justice/patience/gratitude. JSS3: Jumu''ah/Eid/janazah/qasr-jam'' outlines, halal livelihood/riba/debt/inheritance principles, humility/forgiveness/stewardship/digital akhlaq.
2. Fiqh answers: outline + note valid madhhab differences where taught; never declare other valid practice wrong.

Arabic and examination readiness:
1. JSS1 letters/joined forms/vowels; JSS2 madd/tanwin/shamsi-qamari; JSS3 pronouns/demonstratives/nominal-verbal sentences/questions.
2. Read questions twice; list/explain/example as asked; share time by marks; attempt everything.

Summary: JSS1 foundations, JSS2 refuge/time surahs, Madinah seerah, sawm/zakah/hajj, and JSS3 social-duty/gratitude surahs, caliphs, special prayers, financial ethics, humility/stewardship and Arabic sentences.

Practice (mixed revision):
1. Order: Hijrah, first revelation, passing of Prophet ﷺ, Farewell Sermon, Uthman (RA) mushaf.
2. State lessons of Al-Ma''un and Al-Kawthar in one sentence each.
3. Distinguish zakah, sadaqah and removing harm as charity.
4. Outline Jumu''ah and janazah in two points each.
5. Read/translate: hadha kitabun; ayna l-madrasatu?

Answers:
1. First revelation → Hijrah → Farewell Sermon → passing (11 AH) → Uthman (RA) standard mushaf.
2. Al-Ma''un: faith requires orphan/poor care, sincere prayer, small help. Al-Kawthar: gratitude for abundant good in prayer/giving.
3. Zakah obligatory on qualifying wealth to categories; sadaqah voluntary giving; removing harm non-money charity/faith branch.
4. Jumu''ah khutbah + 2 rak''ahs; janazah standing takbirs/du''a no ruku''/sujud.
5. This is a book; Where is the school?'),
(10, 'Mock examination', '["10", "Mock examination", "Sit original past-question-style mock; apply exam techniques", "Timed mock; marking", "Mock paper"]'::jsonb, '- **Week 10 — Mock:** Original mock, answers/marking guide, examination techniques.', 'TOPIC: Mock examination and examination techniques

Meaning: This mock is original, written in past-question style; it is not a real BECE paper. Sit it timed, then mark with the guide. Confirm the real BECE pattern in this state/school and adjust timing/sections to match.

Examination techniques:
1. Read all questions first; note list/explain/example/distinguish command words.
2. Share time by marks; memorisation exactly from mushaf, hadith theme/source unless exact verified wording is required.
3. Fiqh: give outline and flag valid differences; seerah/caliphs: dates/order, no group blame.
4. Arabic: write script carefully if examined; check gender agreement and vowels as taught.
5. Attempt every question; partial answers earn partial marks. Leave checking time.

Mock paper (suggested 1 hour 30 minutes):
Section A: Objective. Choose the correct answer (1–10).
1. Surah Al-Ma''un condemns: A. feeding poor B. repelling orphan C. sincere prayer D. lending help
2. Al-Kawthar means: A. small help B. abundant good C. time D. whisperer
3. Removing harm from road is: A. zakah nisab B. branch of faith/charity C. hajj rite D. riba
4. Prophet ﷺ passed away in: A. 10 AH Makkah B. 11 AH Madinah C. 13 AH Kufah D. 40 AH Madinah
5. Qur''an first collected as suhuf under: A. Umar (RA) B. Uthman (RA) C. Abu Bakr (RA) D. Ali (RA)
6. Standard mushaf copies sent to provinces under: A. Abu Bakr (RA) B. Umar (RA) C. Uthman (RA) D. Zayd alone (RA)
7. Jumu''ah outline is: A. khutbah + 2 rak''ahs B. 4 rak''ahs silent C. standing du''a only D. tawaf + sa''i
8. Qasr means: A. combining prayers B. shortening 4 to 2 in travel C. extra takbirs D. funeral prayer
9. Riba is: A. honest trade B. prohibited interest increase C. voluntary charity D. inheritance share
10. Hadha kitabun means: A. Where is school? B. This is a book C. I am student D. Student wrote lesson

Section B: Short answers. Answer all (11–15).
11. Give two lessons of Al-Ma''un and one of Al-Kawthar.
12. State knowledge-hadith theme/source as taught and two learner manners.
13. Name four caliphs in order with one achievement each.
14. Distinguish Eid al-Fitr, Eid al-Adha and janazah by occasion/outline.
15. State three debt manners and inheritance order outline.

Section C: Essay. Answer one (16–17).
16. "Worship without social duty is incomplete." Discuss with Al-Ma''un, zakah/sadaqah and removing harm.
17. Discuss humility, forgiveness and digital akhlaq as protection for a JSS3 learner.

Answers/marking guide:
1. B. 2. B. 3. B. 4. B. 5. C. 6. C. 7. A. 8. B. 9. B. 10. B.
11. Orphan/poor care, sincere attentive prayer, lend small help (any two); gratitude in prayer/giving.
12. Seeking knowledge eases path to Paradise (Muslim as taught/verified); intention, listening/notes, respect teacher, act on knowledge, no cheating (any two).
13. Abu Bakr unity/Qur''an collection; Umar justice/administration/calendar; Uthman standard mushaf/generosity; Ali knowledge/justice (RA).
14. Fitr 1 Shawwal after Ramadan; Adha 10 Dhul-Hijjah sacrifice season; janazah at death, standing du''a. Eid extra takbirs/khutbah outline.
15. Borrow need/record/repay, respite hardship; funeral→debts→bequest→shares.
16. Mark: thesis, Al-Ma''un evidence, zakah/sadaqah duty, removing harm charity, sincere prayer, conclusion. No paraphrase presented as exact Qur''an/hadith wording.
17. Mark: definitions, pride/envy dangers, forgiveness/reconciliation, verify/privacy/kind speech online, school examples, conclusion.

Summary: Mock tests surahs/hadith, seerah/caliph order, special prayers, financial ethics, akhlaq and Arabic reading in original past-question style. Techniques: command words, time by marks, mushaf-exact memorisation, fiqh difference flags, attempt everything.

Practice: Sit the mock timed without notes, mark with the guide, rewrite one weak answer.
Answers: See marking guide; rewrite must fix the marked error (order, reference, outline, or application).')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss3' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;

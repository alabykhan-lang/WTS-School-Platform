-- Teaching Compass JSS2 seed: 12 subjects, 120 weeks.
insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name) values ('jss2', 'JSS2', 'JSS2 Curriculum', 12, '2nd Term') on conflict (class_key) do update set display_name = excluded.display_name, curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'english-studies', 'English Studies', 'english', 1, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** JSS2 Second Term progression is assumed after JSS1 coverage (parts of speech I, present/past/future forms and concord, summary of main points, narrative/descriptive writing and letters, literary genres and devices I, sounds/stress/intonation I) and JSS2 First Term foundations. JSS1 topics are not repeated here except in brief recap lines where a new topic builds on them.\n- Topic titles, order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC BEC document and approved textbook before printing; do not label this file “official NERDC” until seen.\n- Week 10 is revision only; no new topic.\n- BECE progression: longer passages, grammatical transformation (active/passive, direct/indirect speech), clause analysis, argumentative writing, unseen literary response and finer oral contrasts — the step from JSS1 identification toward BECE application.\n- Content-only: these are subject notes for coverage and study, in plain language."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Comprehension II: inference, purpose, tone, fact and opinion; word formation', '["1", "Comprehension II: inference, purpose, tone, fact and opinion; word formation", "Reading / Vocabulary"]'::jsonb, '### Week 1 — Comprehension II: inference, purpose, tone, fact and opinion; word formation
- Subtopics: implied meaning; writer''s purpose and attitude/tone; fact versus opinion; bias and loaded language; prefixes, suffixes and root words; phrasal vocabulary and idioms in context; pronoun and connective reference across paragraphs.', '**TOPIC:** Reading beyond the lines and building vocabulary from word parts.
*Brief recap:* JSS1 covered literal/inferential questions and meaning from context; this week extends inference to purpose, tone and reliability.

#### Meaning
Advanced comprehension asks not only *what* a writer says but *why* it is said, *how* it is said, and *whether* it can be trusted. **Inference** draws a conclusion the text supports but does not state. **Purpose** may be to inform, persuade, entertain, instruct or warn. **Tone** is the writer''s attitude — formal, humorous, angry, sympathetic, sarcastic. A **fact** can be checked and proved; an **opinion** expresses a judgement or feeling.

#### Worked example passage (original)
> The new borehole at the edge of the market has changed mornings in the quarter. Women who once walked forty minutes to the stream now fill their buckets in ten. The chairman calls the project “a gift no sensible person could refuse”, yet the pump has broken twice in three months, and each repair waited weeks for a spare part. A gift, perhaps — but one that still needs looking after.

- Inference: the borehole helps, but maintenance is a problem — supported by the two breakdowns and slow repairs.
- Purpose: mainly to inform and to warn against neglect; not simply to praise.
- Tone: measured and mildly critical; “A gift, perhaps” questions the chairman''s claim.
- Fact: *Women once walked forty minutes to the stream; the pump broke twice in three months.* Opinion/loaded language: *“a gift no sensible person could refuse”* — *sensible* pressures the reader to agree.
- Reference: *one* in the last sentence refers to *a gift* (the borehole project).

#### Fact, opinion and bias
| Signal | Usually fact | Usually opinion |
|---|---|---|
| Wording | Numbers, dates, named sources | *best, worst, surely, obviously, foolish* |
| Test | Can it be verified? | Does it depend on judgement? |
| Example | *The pump broke twice.* | *The chairman is careless.* |

Bias appears when a writer selects only favourable evidence or uses loaded words (*regime, stubborn, generous*). A balanced answer names the evidence on both sides.

#### Word formation
Words are built from a **root** plus **prefixes** (before) and **suffixes** (after):
| Prefix | Meaning | Example |
|---|---|---|
| un-, in-, dis- | not, opposite | unhappy, incorrect, disagree |
| re- | again | rebuild, reread |
| pre- | before | preview, pre-war |
| over- / under- | too much / too little | overcook, underestimate |
| mis- | wrongly | misunderstand |

Suffixes often change word class: *teach → teacher* (noun), *happy → happiness* (noun), *care → careful/careless* (adjective), *quick → quickly* (adverb), *nation → national → nationalise* (adjective, verb). Knowing the parts helps guess an unfamiliar word, then context confirms it.
**Idioms** must be read whole: *to spill the beans* (reveal a secret), *once in a blue moon* (rarely), *to cost an arm and a leg* (be very expensive). Never translate an idiom word by word.

#### Summary points
- Inference = conclusion + textual evidence; never guess beyond the passage.
- Purpose and tone are shown by word choice and selection of detail.
- Facts can be checked; opinions carry judgement words.
- Prefix + root + suffix unlocks much new vocabulary.

#### Practice exercises
1. In the borehole passage, give one fact and one opinion.
2. What is the writer''s tone toward the chairman''s claim? Quote the words that show it.
3. Build new words: *agree* with a negative prefix; *hope* with *-less*; *write* with *re-*.
4. Explain *once in a blue moon* and use it in a sentence.

**Answers:** 1. Fact: pump broke twice in three months (or forty-minute walk). Opinion: “a gift no sensible person could refuse”. 2. Mildly critical/doubting — “A gift, perhaps — but one that still needs looking after.” 3. *disagree; hopeless; rewrite*. 4. Very rarely; e.g. *He visits us once in a blue moon.*'),
(2, 'Parts of speech II: adverbs, prepositions, conjunctions, determiners', '["2", "Parts of speech II: adverbs, prepositions, conjunctions, determiners", "Grammar"]'::jsonb, '### Week 2 — Parts of speech II: adverbs, prepositions, conjunctions, determiners
- Subtopics: adverb types and position; comparison of adverbs; prepositions of time, place, movement and common verb/adjective + preposition pairs; coordinating, subordinating and correlative conjunctions; articles *a/an/the/zero* and other determiners (*some/any, much/many, few/a few, little/a little*).', '**TOPIC:** Words that modify, link and limit.
*Brief recap:* nouns, pronouns and adjectives were JSS1 Week 2; this week completes the word classes.

#### Adverbs
An **adverb** modifies a verb, adjective or another adverb. Types: manner (*slowly*), time (*yesterday, soon*), place (*here, outside*), frequency (*always, rarely, never*), degree (*very, quite, too, almost*).
Position: manner usually after the verb/object (*She sang **beautifully***); frequency before the main verb but after *be* (*He **often** arrives late; He is **often** late*); time at the beginning or end (*Yesterday we travelled*).
Comparison: *fast–faster–fastest; carefully–more carefully–most carefully; well–better–best; badly–worse–worst*. Do not confuse adjective and adverb: *a **careful** driver* (adjective) / *drives **carefully*** (adverb); *good* is an adjective, *well* the adverb.

#### Prepositions
A **preposition** shows relationship between a noun/pronoun and another word.
| Kind | Examples |
|---|---|
| Time | *at* 7 o''clock, *on* Monday, *in* June / in the morning, *by* Friday, *since* 2020, *for* two hours |
| Place | *at* the gate, *on* the table, *in* the box, *between* two houses, *among* the crowd |
| Movement | *to, into, across, through, towards, past* |

Fixed pairs must be learnt whole: *afraid **of**, interested **in**, good **at**, depend **on**, listen **to**, wait **for**, arrive **at/in**, married **to**, different **from**, insist **on***. *Between* is normally for two (or distinct items); *among* for a group.

#### Conjunctions
| Kind | Examples | Joining |
|---|---|---|
| Coordinating | and, but, or, so, yet, for, nor | Equal parts |
| Subordinating | because, although, if, when, while, since, unless, so that | Main + subordinate clause |
| Correlative | either…or, neither…nor, both…and, not only…but also | Paired joining |

*Although it rained, the match continued* (contrast). *He stayed home because he was ill* (reason). *Unless you hurry, you will miss the bus* (= if you do not hurry).

#### Determiners and articles
**Determiners** come before nouns and limit them. Articles: *a/an* (one, not specific — *a* before consonant sounds, *an* before vowel sounds: *a university, an hour*); *the* (specific/known, unique things, superlatives); zero article with general plurals and uncountables (*Books are useful; Water is essential*).
Quantity determiners: *much* (uncountable) / *many* (countable); *a few* (some, positive) versus *few* (hardly any, negative); *a little* versus *little* the same way; *some* in positive statements and offers, *any* in questions and negatives.

#### Summary points
- Adverb position follows type; frequency adverbs sit before the main verb.
- Preposition pairs are fixed; learn them as units.
- Subordinating conjunctions create dependent clauses.
- *A few/a little* = some; *few/little* = almost none.

#### Practice exercises
1. Place the adverb: *She is late. (often)*
2. Fill in: *He is afraid ___ dogs; she is good ___ Mathematics.*
3. Join with *although*: *He was tired. He finished the work.*
4. Choose: *There are (few / a few) chairs, so some pupils must stand.*

**Answers:** 1. *She is often late.* 2. *of; at*. 3. *Although he was tired, he finished the work.* 4. *few* (hardly any — the result clause shows shortage).'),
(3, 'Modal auxiliaries, phrasal verbs and conditional sentences', '["3", "Modal auxiliaries, phrasal verbs and conditional sentences", "Grammar"]'::jsonb, '### Week 3 — Modal auxiliaries, phrasal verbs and conditional sentences
- Subtopics: *can/could, may/might, must/have to, should/ought to, will/would*; obligation, permission, possibility, advice, deduction; separable and inseparable phrasal verbs; zero, first and second conditionals, third conditional awareness.', '**TOPIC:** Expressing obligation, possibility and imagined situations.

#### Meaning
**Modal auxiliaries** (*can, could, may, might, must, shall, should, will, would, ought to*) add meaning to a main verb. True modals do not take *-s* and are followed by the base verb: *She **can sing*** (not *cans to sing*). *Have to* and *used to* are semi-modals: they carry similar meanings but inflect like ordinary verbs (*she **has to** go; he **used to** live there*).

| Modal | Main uses | Example |
|---|---|---|
| can / could | Ability; permission; possibility | *I can swim. Could I leave early?* |
| may / might | Permission (formal); possibility | *May I come in? It might rain.* |
| must / have to | Strong obligation; deduction | *You must stop. He must be tired.* |
| must not / need not | Prohibition / no necessity | *You must not cheat. You need not wait.* |
| should / ought to | Advice, duty | *You should rest.* |
| will / would | Future, willingness; polite request | *Would you help me?* |
| used to | Past habit, now finished | *We used to live in Kano.* |

Careful: *must not* (forbidden) is not *need not / do not have to* (not necessary). Deduction about the past: *She **must have left** early; he **can''t have known**.*

#### Phrasal verbs
A **phrasal verb** = verb + particle (*up, off, out, on, down*) with a meaning of its own: *put off* (postpone), *look after* (care for), *give up* (stop trying), *bring up* (raise a child/topic), *run out of* (have none left), *take off* (leave the ground; remove clothing).
Some are separable: *Turn **off** the light / Turn the light **off** / Turn **it off*** (pronoun must come in the middle). Some are inseparable: *look after the children* (not *look the children after*).

#### Conditional sentences
A conditional has an *if*-clause (condition) and a main clause (result).
| Type | Pattern | Meaning | Example |
|---|---|---|---|
| Zero | if + present, present | General truth | *If water reaches 100°C, it boils.* |
| First | if + present, will + base | Real future possibility | *If it rains, we will stay indoors.* |
| Second | if + past, would + base | Imagined/unlikely present | *If I were rich, I would build a library.* |
| Third (awareness) | if + past perfect, would have + participle | Imagined past | *If she had studied, she would have passed.* |

Notes: *were* is used for all persons in second-conditional *if I were you* (advice). *Unless* = *if…not*: *Unless you pay, you cannot enter.* Do not put *will* in the *if*-clause of a first conditional: *If he **comes*** (not *will come*), *tell me.*

#### Summary points
- Modals: no *-s*, base verb after, meaning depends on context.
- *Must not* ≠ *need not*; phrasal-verb pronouns split separable verbs.
- Conditional type is chosen by reality: true, possible, imagined, past-imagined.

#### Practice exercises
1. Advice: *You ___ see a doctor about that cough. (should / must not)*
2. Rewrite with a phrasal verb: *Do not postpone the meeting.*
3. Complete (first conditional): *If she ___ (arrive) early, we ___ (start).*
4. Complete (second conditional): *If I ___ (be) the principal, I ___ (build) a laboratory.*

**Answers:** 1. *should*. 2. *Do not put off the meeting.* 3. *arrives; will start*. 4. *were; would build*.'),
(4, 'Active and passive voice; direct and indirect (reported) speech', '["4", "Active and passive voice; direct and indirect (reported) speech", "Grammar"]'::jsonb, '### Week 4 — Active and passive voice; direct and indirect (reported) speech
- Subtopics: forming the passive across tenses; when the passive is used; *by*-agent; reporting statements, questions and commands; backshift of tense, pronoun and time/place changes; reporting verbs.', '**TOPIC:** Transforming sentences without changing their core meaning.

#### Active and passive voice
In the **active voice** the subject does the action: *The prefect **rang** the bell.* In the **passive voice** the subject receives it: *The bell **was rung** (by the prefect).* Formation: object becomes subject + correct form of *be* + past participle; the doer, if kept, follows *by*.
| Tense | Active | Passive |
|---|---|---|
| Present simple | She writes letters. | Letters **are written** by her. |
| Past simple | She wrote a letter. | A letter **was written** by her. |
| Present continuous | She is writing a letter. | A letter **is being written** by her. |
| Present perfect | She has written a letter. | A letter **has been written** by her. |
| Future | She will write a letter. | A letter **will be written** by her. |
| Modal | She must write it. | It **must be written** by her. |

The passive is used when the doer is unknown, unimportant or obvious (*The road was repaired last year; English is spoken here*), and in formal/scientific writing. Only transitive verbs (with an object) can be made passive.

#### Direct and indirect speech
**Direct speech** gives the speaker''s exact words in quotation marks. **Indirect (reported) speech** reports the meaning, usually with *said (that)* or *told + person (that)*: *He said, “I am busy.” → He said (that) he was busy.*
Changes when the reporting verb is past:
| Direct | Indirect |
|---|---|
| present simple / continuous | past simple / continuous |
| past simple | past perfect |
| present perfect | past perfect |
| will / can / may | would / could / might |
| today, yesterday, tomorrow | that day, the day before, the next day |
| here, this, these | there, that, those |
| I, we, my (speaker''s) | he/she, they, his/her (as sense requires) |

Questions: *“Where do you live?” she asked. → She asked where I lived.* (Question word kept; statement word order; no question mark.) Yes/no questions use *if/whether*: *“Are you ready?” → He asked if I was ready.*
Commands/requests: *“Sit down,” the teacher said. → The teacher told us to sit down.* Negative: *told us **not to** stand.* Reporting verbs add meaning: *admit, deny, promise, warn, advise, beg, remind*.

#### Worked examples
1. *They built the hall in 2019.* → *The hall was built in 2019.*
2. *“I will return tomorrow,” Musa said.* → *Musa said he would return the next day.*
3. *“Do not touch the wires,” she warned.* → *She warned us not to touch the wires.*

#### Summary points
- Passive = *be* (in the tense) + past participle; keep the tense of the active.
- Reported speech: backshift tense, adjust pronouns and time/place words.
- Reported questions take statement order; commands take *to*-infinitive.

#### Practice exercises
1. Make passive: *The pupils cleaned the classroom.*
2. Make active: *The letter was posted by Aisha.*
3. Report: *“I have finished my work,” he said.*
4. Report: *“Where is the library?” the visitor asked.*

**Answers:** 1. *The classroom was cleaned by the pupils.* 2. *Aisha posted the letter.* 3. *He said he had finished his work.* 4. *The visitor asked where the library was.*'),
(5, 'Phrases, clauses and sentence types; punctuation in complex sentences', '["5", "Phrases, clauses and sentence types; punctuation in complex sentences", "Grammar"]'::jsonb, '### Week 5 — Phrases, clauses and sentence types; punctuation
- Subtopics: phrase versus clause; main and subordinate clauses; noun, adjective (relative) and adverbial clauses; simple, compound, complex and compound-complex sentences; commas, semicolons, colons, apostrophes and quotation marks in longer sentences.', '**TOPIC:** Building and analysing longer, accurate sentences.

#### Meaning
A **phrase** is a group of words without a finite verb: *in the morning, a tall boy, running quickly*. A **clause** contains a subject and a finite verb. A **main clause** makes complete sense alone; a **subordinate clause** depends on a main clause.

#### Kinds of subordinate clause
| Kind | Introduced by | Function | Example |
|---|---|---|---|
| Noun clause | that, what, whether, who | Acts as noun (subject/object) | *I know **that he is honest**.* |
| Adjective (relative) clause | who, whom, whose, which, that, where | Describes a noun | *The book **that I borrowed** is torn.* |
| Adverbial clause | because, when, if, although, so that, as…as | Shows time, reason, condition, concession, purpose, comparison | *We left **because it was late**.* |

Relative pronouns: *who* (people, subject), *whom* (people, object, formal), *whose* (possession), *which* (things), *that* (people or things in defining clauses). A defining clause identifies which one and takes no commas; a non-defining clause adds extra information and is set off by commas: *My brother, **who lives in Abuja**, is visiting.*

#### Sentence types
| Type | Structure | Example |
|---|---|---|
| Simple | One main clause | *The rain stopped.* |
| Compound | Two+ main clauses joined by *and/but/or/so* | *The rain stopped, and we went out.* |
| Complex | Main + subordinate clause(s) | *When the rain stopped, we went out.* |
| Compound-complex | Two+ main + subordinate | *When the rain stopped, we went out, and the match began.* |

#### Punctuation in longer sentences
- Comma: after an opening subordinate clause (*If you hurry, …*), around non-defining clauses, in lists.
- Semicolon (;) joins closely related main clauses without a conjunction: *The hall was full; latecomers stood outside.*
- Colon (:) introduces a list or explanation: *Bring three things: a pen, a ruler and an eraser.*
- Apostrophe: possession (*the girl''s book, the girls'' books*) and omission (*don''t*). *Its* = belonging to it; *it''s* = it is.
- Quotation marks enclose direct speech; full stop/comma usually inside: *“Wait,” she said.*

#### Summary points
- Clause = subject + finite verb; phrase has no finite verb.
- Name a subordinate clause by its job: noun, adjective or adverbial.
- Commas mark clause boundaries; semicolons join equals, colons introduce.

#### Practice exercises
1. Phrase or clause: *after the long meeting*; *after the meeting ended*.
2. Identify the subordinate clause and its kind: *She smiled when she saw us.*
3. Combine into a complex sentence: *The man is my uncle. He is wearing a cap.* (use *who*)
4. Punctuate: *the girls books were on the teachers table*

**Answers:** 1. Phrase; clause (adverbial, of time). 2. *when she saw us* — adverbial clause of time. 3. *The man who is wearing a cap is my uncle.* 4. *The girls'' books were on the teacher''s table.* (The unpunctuated prompt does not show number, so *girl''s/girls''* and *teacher''s/teachers''* are all acceptable if used consistently.)'),
(6, 'Summary II and note-making: prose summary within a word limit', '["6", "Summary II and note-making: prose summary within a word limit", "Reading / Writing"]'::jsonb, '### Week 6 — Summary II and note-making
- Subtopics: summary in continuous prose; word limits and counting; suitable titles; generalisation (replacing lists with a general word); note-making from a passage with headings and abbreviations; avoiding lifted phrases.', '**TOPIC:** Producing a prose summary to a set length and making usable notes.
*Brief recap:* JSS1 Week 5 selected main points sentence by sentence; this week joins them into flowing prose within limits.

#### Prose summary
A prose summary is one connected piece, in your own words, covering the required points in a logical order. Method in content terms:
1. Identify the points required by the question (e.g. “the causes of…” — causes only, not effects).
2. Underline one main point per idea; discard examples, repetition and illustration.
3. Generalise lists: *yam, rice, maize and millet* → *staple crops*; *Monday, Wednesday and Friday* → *three days a week*.
4. Paraphrase structure as well as words; do not lift phrases of three or more words from the passage.
5. Link points with connectives (*firstly, in addition, however, therefore, finally*).
6. Count words against the limit and trim adjectives and repeated ideas first.
7. Give a suitable title if asked: short, covering the whole passage, no full stop — e.g. *Keeping the School Borehole Working*.

#### Worked example
Passage (original): *Regular reading builds vocabulary because readers meet new words in meaningful contexts. It also improves spelling, since the eye becomes familiar with correct letter patterns. Readers who follow stories and arguments develop concentration and learn how paragraphs are organised. For these reasons, pupils who read daily usually write more clearly than those who read only their textbooks.*
Summary (35 words): *Daily reading enlarges vocabulary through meeting words in context and improves spelling through familiar letter patterns, strengthens concentration, and teaches paragraph organisation; consequently, regular readers generally write more clearly than pupils who read textbooks only.*
Points kept: vocabulary, spelling, concentration, organisation, clearer writing. Detail and repetition removed; list generalised; meaning unchanged.

#### Note-making
Notes capture a passage or talk for later use: a heading, main points as short phrases, sub-points indented, abbreviations (*e.g., govt, esp., →* for leads to), and numbers or bullets for order. Notes are not sentences and not a summary: they keep key terms, names and figures exactly, while a summary paraphrases. Labelled diagram description (note page): title underlined at top; numbered main points down the left; indented dashes for supporting detail; a boxed key term with its definition at the side.

#### Summary points
- Answer the exact demand of the question; count points and words.
- Generalise lists; paraphrase; link into one flowing piece.
- Notes keep exact key terms in phrases; summaries paraphrase in sentences.

#### Practice exercises
Passage: *Tree planting protects farms in several ways. Roots hold the soil, so heavy rain washes away less topsoil. Leaves break the force of raindrops and, when they fall, add humus. Trees also slow the wind, reducing drying of crops, and their shade shelters young plants and livestock.*
1. Summarise in one sentence of not more than 30 words.
2. Suggest a title.
3. Make three note points from the passage.

**Answers:** 1. Example (22 words): *Trees protect farms by holding soil against erosion, adding humus from fallen leaves, slowing drying winds, and shading young plants and livestock.* 2. *How Trees Protect Farms.* 3. Example: *Roots — hold soil, less erosion; fallen leaves — humus; windbreak + shade — less drying, shelter for crops/livestock.*'),
(7, 'Composition III: argumentative, expository and speech writing', '["7", "Composition III: argumentative, expository and speech writing", "Composition"]'::jsonb, '### Week 7 — Composition III: argumentative, expository and speech writing
- Subtopics: taking a stand; points for and against; counter-argument and rebuttal; expository explanation with examples and statistics used honestly; speech openings, direct address, rhetorical questions, closing appeal; paragraph linking for argument.', '**TOPIC:** Persuading, explaining and addressing an audience.
*Brief recap:* JSS1 covered narrative, descriptive and letter writing; these three forms now carry the BECE composition load.

#### Argumentative writing
An argument takes a clear stand on a debatable topic (*Should school uniforms be abolished?*). Structure:
| Part | Content |
|---|---|
| Introduction | State the issue and your stand plainly |
| Body paragraphs | One point per paragraph: claim, evidence/example, explanation |
| Counter-argument | Admit the strongest opposing point fairly, then rebut it (*Admittedly…; however…*) |
| Conclusion | Restate the stand; end with a recommendation or appeal |

Linking words: *firstly, moreover, on the other hand, nevertheless, consequently, in conclusion*. Evidence must be honest: inventing statistics or quotations weakens an argument. Attack ideas, never persons. Keep one stand throughout; a conclusion that switches sides destroys the essay.

#### Expository writing
Exposition explains how or why something happens or is done: *How a school library should be used; The causes of flooding in our town.* It is organised by logic — definition, causes, process steps, effects, solutions — with topic sentences and examples. Tone is neutral and factual, unlike argument, which persuades.

#### Speech writing
A speech is written to be heard. Features: greeting/protocol (*The Principal, members of staff, fellow students*), direct address (*you, we*), rhetorical questions (*Can we afford to waste water?*), repetition for emphasis, short sentences at key moments, and a closing appeal or call to action. A debate speech adds rebuttal of the previous speaker. Length at JSS2: about 250–300 words for composition tasks, in line with the BECE composition ceiling, in four to six paragraphs.

#### Worked outline — “Mobile Phones Should Be Allowed in School” (against)
1. Introduction: phones are useful, but school is for learning — stand: not allowed during lessons.
2. Distraction: messages and games break concentration.
3. Misuse: examination malpractice, bullying by photograph.
4. Counter: emergencies and research — rebut: office phone and library/computer room cover both.
5. Conclusion: keep phones off and away; learning first.

#### Summary points
- Argument: stand, points with evidence, counter-argument rebutted, firm conclusion.
- Exposition explains neutrally; speech addresses listeners directly.
- One point per paragraph; honest evidence; consistent stand.

#### Practice exercises
1. Argumentative or expository: *The causes of road accidents*? *Girls should study science subjects*?
2. Write a counter-argument sentence beginning *Admittedly…* for the phones topic (for the other side).
3. Turn into a rhetorical question: *We cannot ignore dirty surroundings.*

**Answers:** 1. Expository; argumentative. 2. Example: *Admittedly, phones help pupils reach parents in an emergency; however, the school office phone serves that purpose.* 3. *Can we afford to ignore our dirty surroundings?*'),
(8, 'Literature II: conflict, viewpoint, characterisation and devices II; unseen poem', '["8", "Literature II: conflict, viewpoint, characterisation and devices II; unseen poem", "Literature"]'::jsonb, '### Week 8 — Literature II
- Subtopics: conflict (person–person, person–self, person–society, person–nature); narrator and point of view; rounded/flat and dynamic/static characters; symbol, allegory, paradox, oxymoron, euphemism, rhetorical question, refrain, repetition; responding to an unseen poem with evidence.', '**TOPIC:** Analysing how writers build meaning, including an unseen poem.
*Brief recap:* JSS1 named the genres and devices I (simile, metaphor, personification, hyperbole, alliteration, onomatopoeia, irony); this week analyses rather than merely identifies.

#### Conflict and viewpoint
**Conflict** is the struggle driving a story: person against person, person against self (a hard choice), person against society (unjust custom or law), person against nature (flood, drought, disease). Naming the conflict explains the plot''s turning points.
**Point of view:** first person (*I* narrator — close and personal, but limited to what that narrator knows); third person limited (follows one character''s thoughts); third person omniscient (knows all characters'' thoughts). An unreliable narrator''s account must be questioned against events.

#### Characterisation
Characters may be **rounded** (many-sided, lifelike) or **flat** (one main trait); **dynamic** (changed by events) or **static** (unchanged). Writers reveal character through action, speech, appearance, thoughts and other characters'' reactions. A strong answer links trait to evidence: *“Bello is generous: he shares his only umbrella and walks home wet.”*

#### Devices II
| Device | Meaning | Example |
|---|---|---|
| Symbol | An object standing for a larger idea | A broken chain symbolising freedom |
| Allegory | A story whose characters/events stand for abstract ideas throughout | A journey standing for a life of learning |
| Paradox | A statement that seems contradictory but holds truth | *Less is more.* |
| Oxymoron | Two opposite words together | *deafening silence, bitter-sweet* |
| Euphemism | Mild words for a harsh idea | *passed away* for died |
| Rhetorical question | Asked for effect, no answer expected | *Who does not love freedom?* |
| Refrain | A line repeated at intervals in a poem/song | A chorus line after each stanza |
| Repetition | Words/phrases repeated for emphasis | *We shall work, work, work.* |

#### Unseen poem response (original poem)
> The well behind our compound dried in March,
> its rope hanging slack above cracked clay.
> Grandmother lowered the bucket anyway,
> listening for a splash that never came.
> “Water remembers,” she said, “where it was loved.”
> By June the rains returned, and so did we,
> drawing sweetness up, bucket by bucket.

Response points: theme — patience, hope and care for shared resources; imagery — *cracked clay*, *slack rope* show dryness, *sweetness* makes water precious; personification — water *remembers* and can be *loved*; mood shifts from quiet disappointment to relief; the grandmother is patient and wise, shown by action and speech. Every point is tied to a quoted phrase and its effect.

#### Summary points
- Conflict type + turning point explains plot movement.
- Viewpoint controls what the reader can know.
- Trait + evidence + effect is the shape of a literature answer.

#### Practice exercises
1. Conflict type: a farmer battles a long drought to save his crops.
2. Device: *a living death*; *he kicked the bucket* (for died).
3. In the poem, what does the slack rope suggest?
4. Flat or rounded: a character who is only ever “the wicked stepmother”?

**Answers:** 1. Person against nature. 2. Oxymoron; euphemism. 3. The well is empty/dry — the bucket meets no water. 4. Flat (and static if she never changes).'),
(9, 'Oral English II: diphthongs, consonant clusters, weak forms and emphatic stress', '["9", "Oral English II: diphthongs, consonant clusters, weak forms and emphatic stress", "Oral English"]'::jsonb, '### Week 9 — Oral English II
- Subtopics: the eight diphthongs; consonant clusters and final consonants; weak and strong forms of function words; emphatic/contrastive stress; rhythm in longer sentences; listening for implication and attitude.', '**TOPIC:** Finer contrasts of spoken English and listening for implication.
*Brief recap:* JSS1 introduced the 44 sounds, minimal pairs, word/sentence stress and intonation; this week refines production and listening.

#### Diphthongs
A **diphthong** glides from one vowel sound to another within one syllable. English has eight: /eɪ/ *day*, /aɪ/ *my*, /ɔɪ/ *boy*, /aʊ/ *now*, /əʊ/ *go*, /ɪə/ *here*, /eə/ *hair*, /ʊə/ *tour*. Contrasts to practise: *late–let, ride–red, coin–corn, town–turn* (where accent allows), *near–nurse* is not a minimal pair but trains ear separation. Labelled diagram description (vowel glide): an arrow on a mouth-space chart starting at the first vowel position and curving toward the second, showing one continuous movement, not two separate vowels.

#### Consonant clusters and final consonants
A **cluster** is two or more consonants together: *str-* in *street*, *-sts* in *tests*, *-ld* in *old*. Final consonants carry grammar: *walked* /t/, *played* /d/, *wanted* /ɪd/ show past tense; dropping them changes meaning. Practise slowly, then at natural speed: *asked, helped, desks, worlds*.

#### Weak and strong forms
Function words (*a, the, of, to, and, was, can*) usually have **weak forms** with the schwa /ə/ in sentences: *a cup **of** tea* /əv/, *fish **and** chips* /ən/. Strong forms appear when the word is stressed, final or contrasted: *I said **to** him, not **from** him.* Using strong forms everywhere sounds stiff; dropping words entirely loses meaning.

#### Emphatic (contrastive) stress and rhythm
Moving sentence stress changes the message:
- ***I*** did not take your book. (Someone else did.)
- I did not take ***your*** book. (I took another''s.)
- I did not take your ***book***. (I took something else.)
English rhythm stresses content words at fairly regular beats and squeezes weak syllables between them. Listening at this level includes implication: *“The food is… interesting”* (hesitation) may politely imply dislike; tone and stress, not words alone, carry the attitude.

#### Summary points
- Diphthongs glide within one syllable; eight in number.
- Final consonants and clusters must be sounded — they carry meaning.
- Weak forms are normal; emphatic stress changes the implied contrast.

#### Practice exercises
1. Diphthong in *boy* and *day*: name the sounds or give another word with each.
2. Past-tense ending sound in *helped, played, wanted*.
3. In *a loaf of bread*, which words are normally weak?
4. What does stress on ***she*** imply in ***She*** broke the window?

**Answers:** 1. /ɔɪ/ (*coin, join*); /eɪ/ (*way, late*). 2. /t/; /d/; /ɪd/. 3. *a* and *of* (schwa forms). 4. She, not someone else, broke it.'),
(10, 'Revision: BECE-style mixed practice', '["10", "Revision: BECE-style mixed practice", "All strands"]'::jsonb, '### Week 10 — Revision: BECE-style mixed practice
- Subtopics: mixed comprehension, transformation grammar, summary planning, argument planning, literature terms and oral items from Weeks 1–9. No new topic.', '**TOPIC:** Mixed revision of Weeks 1–9. No new topic.

#### Revision map
| Strand | Weeks | Core check |
|---|---|---|
| Comprehension/vocabulary | 1 | Inference, tone, fact/opinion, word parts |
| Grammar | 2–5 | Word classes II, modals/conditionals, voice, reported speech, clauses |
| Summary/notes | 6 | Prose summary, word limit, generalisation |
| Composition | 7 | Argument, exposition, speech structure |
| Literature | 8 | Conflict, viewpoint, devices II, evidence + effect |
| Oral English | 9 | Diphthongs, clusters, weak forms, emphatic stress |

#### Mixed practice (with answers)
1. Fact or opinion: *The library opens at eight.* **Fact** (checkable).
2. *She is interested ___ music.* **in**.
3. *You ___ not park here* (prohibition). **must**.
4. First conditional: *If it ___ (rain), we ___ (cancel) the match.* **rains; will cancel**.
5. Passive: *Someone stole my pen.* **My pen was stolen.**
6. Report: *“I am ready,” she said.* **She said she was ready.**
7. Clause kind: in *I know that he is honest*, the clause *that he is honest* is a **noun clause**.
8. Summary skill: replacing *pens, pencils, rulers and erasers* with *stationery* is **generalisation**.
9. Argument structure: admitting the other side then answering it is **counter-argument and rebuttal**.
10. Device: *deafening silence* is an **oxymoron**.
11. Diphthong word: *coin* contains /ɔɪ/.
12. Plan in five lines an argument, “School Farms Should Be Compulsory”: stand, two points with evidence, counter-argument + rebuttal, conclusion — any consistent plan following Week 7 structure is correct.

#### Summary points
- Comprehension: evidence for every inference; separate fact from opinion.
- Transformation grammar: keep meaning, change form exactly.
- Summary and composition: answer the set demand, within limits, one stand.
- Literature and oral: name, quote, explain effect; stress carries meaning.

*End of English Studies JSS2 Second Term source.*')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'mathematics', 'Mathematics', 'mathematics', 2, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** JSS2 Second Term progression is assumed after JSS1 coverage (fraction operations, decimals/percentages/profit and simple interest, ratio and scale, algebraic expressions, simple equations, angle facts, perimeter/area/volume, averages and pie charts, directed numbers and coordinates) and JSS2 First Term foundations. JSS1 topics are not repeated here except in brief recap lines where a new topic builds on them.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC BEC document and approved textbook before printing.\n- π is taken as 22/7 where radius is a multiple of 7, otherwise 3.142. Money examples use naira (₦). Trigonometric values are taken from tables/calculator to 3–4 significant figures as stated.\n- Week 10 is revision only; no new topic.\n- BECE progression: multi-step problems, proof-like angle and algebra steps with reasons, and interpretation — the step from JSS1 single-method questions toward BECE combined questions.\n- Content-only subject notes in plain language."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Indices and standard form', '["1", "Indices and standard form", "Number"]'::jsonb, '### Week 1 — Indices and standard form
- Subtopics: index notation; laws of indices for multiplication, division and powers; zero and negative indices; fractional index as square root (awareness); standard form A × 10ⁿ, 1 ≤ A < 10; calculations in standard form.', '**TOPIC:** Powers of numbers and writing very large or very small numbers compactly.
*Brief recap:* JSS1 met squares and square roots; indices generalise powers.

#### Meaning
In 2⁵, **2** is the base and **5** is the index (power): 2⁵ = 2 × 2 × 2 × 2 × 2 = 32. The index counts repeated multiplication.

#### Laws of indices
| Law | Rule | Example |
|---|---|---|
| Multiplication | aᵐ × aⁿ = aᵐ⁺ⁿ | 2³ × 2⁴ = 2⁷ = 128 |
| Division | aᵐ ÷ aⁿ = aᵐ⁻ⁿ | 10⁵ ÷ 10² = 10³ = 1,000 |
| Power of a power | (aᵐ)ⁿ = aᵐⁿ | (3²)³ = 3⁶ = 729 |
| Zero index | a⁰ = 1 (a ≠ 0) | 7⁰ = 1 |
| Negative index | a⁻ⁿ = 1/aⁿ | 3⁻² = 1/3² = 1/9 |
| Fractional (awareness) | a¹ᐟ² = √a | 25¹ᐟ² = 5 |

Laws apply only to the **same base**: 2³ × 3² cannot be merged into one power; evaluate: 8 × 9 = 72. Watch signs: (−2)² = 4 but −2² = −4.

**Worked example 1:** Simplify x⁴ × x³ ÷ x² = x⁴⁺³⁻² = **x⁵**.
**Worked example 2:** (2a²)³ = 2³ × a⁶ = **8a⁶** (every factor inside is cubed).

#### Standard form
Standard form writes a number as A × 10ⁿ where 1 ≤ A < 10 and n is an integer.
- 4,560,000 = **4.56 × 10⁶** (point moves 6 places left).
- 0.000072 = **7.2 × 10⁻⁵** (point moves 5 places right).
- Back again: 3.2 × 10⁴ = 32,000; 5 × 10⁻³ = 0.005.
**Worked example 3:** (4 × 10⁵) × (2 × 10³) = 8 × 10⁸. If the first part reaches 10 or more, adjust: (6 × 10⁴) × (3 × 10²) = 18 × 10⁶ = **1.8 × 10⁷**.

#### Summary points
- Add indices to multiply, subtract to divide, multiply for power-of-power — same base only.
- a⁰ = 1; negative index means reciprocal.
- Standard form: 1 ≤ A < 10; sign of n shows large (+) or small (−).

#### Practice exercises
1. 5² × 5³  2. 10⁷ ÷ 10⁴  3. (x³)²  4. 2⁻³ as a fraction  5. Write 63,000 and 0.00041 in standard form.

**Answers:** 1. 5⁵ = 3,125. 2. 10³ = 1,000. 3. x⁶. 4. 1/8. 5. 6.3 × 10⁴; 4.1 × 10⁻⁴.'),
(2, 'Expansion and factorisation II: double brackets and quadratics', '["2", "Expansion and factorisation II: double brackets and quadratics", "Algebra"]'::jsonb, '### Week 2 — Expansion and factorisation II
- Subtopics: expanding double brackets; perfect squares and difference of two squares; factorising by grouping; factorising quadratic trinomials x² + bx + c; solving simple quadratic equations by factorising.', '**TOPIC:** Multiplying brackets and reversing the process to solve equations.
*Brief recap:* JSS1 expanded single brackets and factorised by a common factor.

#### Expanding double brackets
Multiply every term in the first bracket by every term in the second (FOIL: First, Outer, Inner, Last).
**Example 1:** (x + 3)(x + 5) = x² + 5x + 3x + 15 = **x² + 8x + 15**.
**Example 2:** (2x − 3)(x + 4) = 2x² + 8x − 3x − 12 = **2x² + 5x − 12**.
Special products:
- Perfect square: (a + b)² = a² + 2ab + b²; (a − b)² = a² − 2ab + b². So (x + 4)² = x² + 8x + 16 (not x² + 16).
- Difference of two squares: (a + b)(a − b) = a² − b². So (x + 6)(x − 6) = **x² − 36**; numerically 103 × 97 = (100 + 3)(100 − 3) = 10,000 − 9 = **9,991**.

#### Factorising quadratics
For x² + bx + c, find two numbers that multiply to c and add to b.
**Example 3:** x² + 7x + 12: numbers 3 and 4 (3 × 4 = 12, 3 + 4 = 7) → **(x + 3)(x + 4)**. Check by expanding.
**Example 4:** x² − 5x + 6 = **(x − 2)(x − 3)** (−2 × −3 = 6; −2 + −3 = −5).
**Example 5:** x² − 9 = **(x + 3)(x − 3)** (difference of two squares).
Grouping: xy + 2x + 3y + 6 = x(y + 2) + 3(y + 2) = **(x + 3)(y + 2)**.

#### Solving quadratic equations by factorising
If a product is zero, one factor is zero.
**Example 6:** x² + 7x + 12 = 0 → (x + 3)(x + 4) = 0 → x + 3 = 0 or x + 4 = 0 → **x = −3 or x = −4**. Check x = −3: 9 − 21 + 12 = 0 ✓.
Always move everything to one side first: x² = 5x − 6 → x² − 5x + 6 = 0 → (x − 2)(x − 3) = 0 → x = 2 or 3.

#### Summary points
- Expand term by term; middle terms usually combine, sometimes cancel.
- Factorise x² + bx + c by the multiply-and-add pair; always check by expanding.
- Quadratic = 0 form first, then each factor = 0.

#### Practice exercises
1. Expand (x + 2)(x + 9). 2. Expand (3x − 1)(x − 4). 3. Factorise x² + 9x + 20. 4. Factorise x² − 25. 5. Solve x² − 7x + 10 = 0.

**Answers:** 1. x² + 11x + 18. 2. 3x² − 13x + 4. 3. (x + 4)(x + 5). 4. (x + 5)(x − 5). 5. (x − 2)(x − 5) = 0 → x = 2 or 5.'),
(3, 'Simultaneous linear equations', '["3", "Simultaneous linear equations", "Algebra"]'::jsonb, '### Week 3 — Simultaneous linear equations
- Subtopics: elimination method; substitution method; checking solutions; word problems with two unknowns; graphical meaning awareness (intersection point).', '**TOPIC:** Finding two unknowns that satisfy two equations at once.

#### Meaning
A pair of equations such as 3x + 2y = 16 and x − y = 2 has one solution pair (x, y) that makes **both** true. Graphically, the two straight lines cross at that point.

#### Elimination method
Make the coefficients of one unknown equal, then add or subtract to eliminate it.
**Example 1:** 3x + 2y = 16 …(1); x − y = 2 …(2).
Multiply (2) by 2: 2x − 2y = 4 …(3). Add (1) and (3): 5x = 20 → x = 4. Substitute in (2): 4 − y = 2 → y = 2. **Solution x = 4, y = 2.** Check in (1): 12 + 4 = 16 ✓.
Rule: same signs — subtract; different signs — add (after equalising coefficients).

#### Substitution method
Make one unknown the subject, substitute into the other equation. Best when a coefficient is 1.
**Example 2:** y = 2x − 1 …(1); x + y = 11 …(2). Substitute: x + 2x − 1 = 11 → 3x = 12 → x = 4; y = 2(4) − 1 = 7. **x = 4, y = 7.** Check: 4 + 7 = 11 ✓.

#### Word problems
**Example 3:** Two pens and three rulers cost ₦700; one pen and one ruler cost ₦300. Let pen = ₦x, ruler = ₦y: 2x + 3y = 700; x + y = 300. Double the second: 2x + 2y = 600. Subtract from the first: y = 100; then x = 200. **Pen ₦200, ruler ₦100.** Check: 400 + 300 = 700 ✓.

#### Summary points
- Two unknowns need two equations; the solution must satisfy both.
- Elimination: equalise, add/subtract, substitute back, check.
- Word problems: define x and y, form two equations, answer with units.

#### Practice exercises
1. x + y = 10; x − y = 4. 2. 2x + y = 13; x + y = 8. 3. y = x + 3; x + y = 15. 4. Three books and two pens cost ₦1,900; one book and one pen cost ₦800. Find each price.

**Answers:** 1. Adding: 2x = 14 → x = 7, y = 3. 2. Subtracting: x = 5, y = 3. 3. x + x + 3 = 15 → x = 6, y = 9. 4. 3b + 2p = 1,900; b + p = 800 → doubling second and subtracting: b = 300; p = 500. Book ₦300, pen ₦500.'),
(4, 'Linear inequalities and equations with fractions', '["4", "Linear inequalities and equations with fractions", "Algebra"]'::jsonb, '### Week 4 — Linear inequalities and equations with fractions
- Subtopics: inequality symbols and number-line representation; solving linear inequalities including sign reversal; compound inequalities awareness; equations with fractional coefficients cleared by LCM.', '**TOPIC:** Ranges of values, and clearing fractions from equations.
*Brief recap:* JSS1 solved equations by the balance method; inequalities extend the same moves with one extra rule.

#### Meaning and number line
An **inequality** compares values: < less than, > greater than, ≤ less than or equal to, ≥ greater than or equal to.
**Labelled diagram description (number line):** Horizontal line with integers marked. For x > 2: open circle at 2 (2 not included), shading/arrow to the right. For x ≤ −1: filled circle at −1 (included), arrow to the left.

#### Solving
Solve like an equation, **except**: multiplying or dividing by a negative number reverses the inequality sign.
**Example 1:** 3x + 5 < 20 → 3x < 15 → **x < 5**.
**Example 2:** 7 − 2x ≥ 1 → −2x ≥ −6 → divide by −2 and flip: **x ≤ 3**. Check x = 3: 7 − 6 = 1 ✓; x = 4 gives −1 ≥ 1 false ✓.
**Example 3 (compound awareness):** −2 < x + 1 ≤ 6 → subtract 1 throughout: **−3 < x ≤ 5**.
Integer solutions: x < 5 with x a positive integer gives x = 1, 2, 3, 4. Read the question''s domain carefully.

#### Equations with fractions
Multiply every term by the LCM of the denominators to clear fractions.
**Example 4:** x/2 + x/3 = 10. LCM 6: 3x + 2x = 60 → 5x = 60 → **x = 12**. Check: 6 + 4 = 10 ✓.
**Example 5:** (2x − 1)/3 = 5 → 2x − 1 = 15 → 2x = 16 → **x = 8**.

#### Summary points
- Open circle = not included; filled circle = included.
- Flip the sign when multiplying/dividing by a negative.
- Clear fractions with the LCM before solving; check by substitution.

#### Practice exercises
1. Solve 4x − 3 > 9. 2. Solve 10 − 3x ≤ 1. 3. Solve x/4 + x/2 = 9. 4. List integer x with −1 < x ≤ 3.

**Answers:** 1. 4x > 12 → x > 3. 2. −3x ≤ −9 → x ≥ 3 (sign flipped). 3. LCM 4: x + 2x = 36 → x = 12. 4. 0, 1, 2, 3.'),
(5, 'Pythagoras'' theorem and trigonometric ratios', '["5", "Pythagoras'' theorem and trigonometric ratios", "Geometry"]'::jsonb, '### Week 5 — Pythagoras'' theorem and trigonometric ratios
- Subtopics: hypotenuse identification; finding missing sides; Pythagorean triples; sine, cosine, tangent in right-angled triangles; angles of elevation and depression (introduction).', '**TOPIC:** Side and angle relationships in right-angled triangles.

#### Pythagoras'' theorem
In a right-angled triangle, the square on the hypotenuse (side opposite the right angle, the longest side) equals the sum of the squares on the other two sides: **c² = a² + b²**.
**Labelled diagram description:** Right angle marked with a small square at the bottom-left corner; vertical side a, horizontal side b, sloping hypotenuse c opposite the right angle.
**Example 1:** Sides 9 cm and 12 cm: c² = 81 + 144 = 225 → c = **15 cm**.
**Example 2 (shorter side):** Hypotenuse 13 cm, one side 5 cm: a² = 169 − 25 = 144 → a = **12 cm**. Subtract when finding a shorter side.
Common triples: 3-4-5, 5-12-13, 8-15-17 and multiples (6-8-10, 9-12-15).

#### Trigonometric ratios
For an acute angle θ in a right-angled triangle: **sin θ = opposite/hypotenuse; cos θ = adjacent/hypotenuse; tan θ = opposite/adjacent** (SOH-CAH-TOA). “Opposite” and “adjacent” are named from the chosen angle.
| Angle | sin | cos | tan |
|---|---|---|---|
| 30° | 0.500 | 0.866 | 0.577 |
| 45° | 0.707 | 0.707 | 1.000 |
| 60° | 0.866 | 0.500 | 1.732 |

**Example 3:** A ladder 10 m leans at 60° to the ground. Height reached = 10 × sin 60° = 10 × 0.866 = **8.66 m**.
**Example 4:** Opposite side 3, adjacent 4 (hypotenuse 5): tan θ = 3/4 = 0.75 → θ ≈ **36.9°** (inverse tan).
**Example 5:** Adjacent 10 m, angle 30°, find opposite: tan 30° = opp/10 → opp = 10 × 0.577 = **5.77 m**.
Angles of **elevation** (looking up) and **depression** (looking down) are measured from the horizontal; elevation from below equals depression from above (alternate angles).

#### Summary points
- Hypotenuse first: add squares for it, subtract for a shorter side.
- Label opposite/adjacent from the given angle before choosing sin, cos or tan.
- Rearrange the ratio; use inverse functions to find an angle.

#### Practice exercises
1. Right triangle sides 6 cm, 8 cm: hypotenuse? 2. Hypotenuse 17 cm, side 8 cm: other side? 3. Hypotenuse 20 m, angle 30°: opposite side? 4. Opposite 6, adjacent 6: angle?

**Answers:** 1. √(36 + 64) = 10 cm. 2. √(289 − 64) = √225 = 15 cm. 3. 20 × sin 30° = 20 × 0.5 = 10 m. 4. tan θ = 1 → θ = 45°.'),
(6, 'Bearings and scale drawing', '["6", "Bearings and scale drawing", "Geometry"]'::jsonb, '### Week 6 — Bearings and scale drawing
- Subtopics: three-figure bearings measured clockwise from north; back bearings; scale drawing and actual distances; journeys combining bearings with Pythagoras/trigonometry.', '**TOPIC:** Directions measured from north, and accurate scale diagrams.
*Brief recap:* JSS1 Week 3 met map scale as ratio; this week applies scale to drawn journeys.

#### Meaning
A **bearing** is a direction measured **clockwise from north**, written with three figures: north 000°, east 090°, south 180°, west 270°, north-east 045°. The **back bearing** (return direction) differs by 180°: bearing 070° → back bearing 250°; bearing 300° → back bearing 120° (subtract 180° when over 180°).
**Labelled diagram description:** Point O with a vertical arrow up labelled N; a ray from O slanting up-right; the angle swept clockwise from the north arrow to the ray marked as the bearing.

#### Worked examples
**Example 1:** A ship sails 40 km east, then 30 km north. Distance from start = √(40² + 30²) = √2,500 = **50 km**. Bearing: tan θ = 40/30 = 1.333 → θ ≈ 53.1° east of north, so bearing ≈ **053°**.
**Example 2:** B is on bearing 120° from A. Bearing of A from B = 120° + 180° = **300°**.
**Example 3 (scale drawing):** Scale 1 cm represents 10 km. A journey of 35 km north then 20 km east is drawn 3.5 cm up, then 2 cm right. Measured return distance on paper 4.0 cm → 40 km actual (check by Pythagoras: √(35² + 20²) = √1,625 ≈ 40.3 km — drawing measurement is approximate).

#### Method in content terms
Draw a north line at every turning point; measure each bearing clockwise from that north line; keep the scale consistent; measure final distances/angles from the drawing and convert with the scale; state answers as three-figure bearings and real distances with units.

#### Summary points
- Bearings: clockwise from north, always three figures.
- Back bearing = bearing ± 180°.
- Scale drawing answers are approximate; Pythagoras/trigonometry checks them.

#### Practice exercises
1. Bearing of south-east; of north-west. 2. Back bearing of 045°; of 210°. 3. Walk 6 km north, 8 km east: distance from start. 4. Scale 1 cm : 5 km; a drawn line of 7 cm represents what distance?

**Answers:** 1. 135°; 315°. 2. 225°; 030°. 3. √(36 + 64) = 10 km. 4. 35 km.'),
(7, 'Mensuration II: surface area, volume of solids, arcs and sectors', '["7", "Mensuration II: surface area, volume of solids, arcs and sectors", "Mensuration"]'::jsonb, '### Week 7 — Mensuration II
- Subtopics: surface area of cuboid, cylinder, cone and sphere; volume of prism, pyramid, cone and sphere; arc length and sector area; composite solids awareness.', '**TOPIC:** Covering and filling solids; parts of a circle.
*Brief recap:* JSS1 covered perimeter, plane areas, cuboid and cylinder volume.

#### Formula table
| Solid | Surface area | Volume |
|---|---|---|
| Cuboid l × w × h | 2(lw + lh + wh) | lwh |
| Cylinder radius r, height h | 2πr² + 2πrh | πr²h |
| Cone radius r, slant height l, vertical height h | πr² + πrl | ⅓πr²h |
| Sphere radius r | 4πr² | 4⁄3πr³ |
| Pyramid (any base) | Base + triangular faces | ⅓ × base area × vertical height |
| Prism | 2 × cross-section + side faces | Cross-section area × length |

Slant height of a cone: l² = r² + h² (Pythagoras).
**Example 1:** Cuboid 5 × 4 × 3 cm: surface area = 2(20 + 15 + 12) = 2 × 47 = **94 cm²**; volume = **60 cm³**.
**Example 2:** Cylinder r = 7 cm, h = 10 cm (π = 22/7): surface area = 2 × 22/7 × 49 + 2 × 22/7 × 7 × 10 = 308 + 440 = **748 cm²**.
**Example 3:** Cone r = 7 cm, h = 24 cm: slant l = √(49 + 576) = √625 = 25 cm. Volume = ⅓ × 22/7 × 49 × 24 = **1,232 cm³**. Curved surface area = πrl = 22/7 × 7 × 25 = **550 cm²**.
**Example 4:** Sphere r = 7 cm: surface area = 4 × 22/7 × 49 = **616 cm²**; volume = 4⁄3 × 22/7 × 343 = **1,437⅓ cm³ ≈ 1,437 cm³**.
**Example 5:** Triangular prism, triangular cross-section base 6 cm, height 4 cm, length 10 cm: volume = (½ × 6 × 4) × 10 = **120 cm³**.
**Example 6:** Square pyramid base 6 × 6 cm, vertical height 4 cm: volume = ⅓ × 36 × 4 = **48 cm³**.

#### Arc length and sector area
A sector is a slice of a circle with angle θ at the centre.
Arc length = θ/360 × 2πr. Sector area = θ/360 × πr².
**Example 7:** r = 7 cm, θ = 90°: arc = 90/360 × 44 = **11 cm**; sector area = 90/360 × 154 = **38.5 cm²**. (Circumference 44 cm and circle area 154 cm² from JSS1 values.)
Labelled diagram description: circle centre O, two radii OA and OB with angle AOB marked θ, the curved edge AB shaded as the arc, the slice OAB shaded as the sector.

#### Summary points
- Surface area in square units, volume in cubic units — never mix them.
- Cone: slant height for surface area, vertical height for volume.
- Arc and sector are the fraction θ/360 of circumference and circle area.

#### Practice exercises
1. Cuboid 10 × 6 × 5 cm: surface area and volume. 2. Cone r = 7 cm, h = 24 cm: total surface area (base + curved). 3. Sector r = 14 cm, θ = 90° (π = 22/7): arc length and area. 4. Sphere r = 21 cm: surface area (π = 22/7).

**Answers:** 1. 2(60 + 50 + 30) = 280 cm²; 300 cm³. 2. Base 154 + curved 550 = 704 cm². 3. Circumference 88 cm, arc = 22 cm; circle area 616 cm², sector = 154 cm². 4. 4 × 22/7 × 441 = 5,544 cm².'),
(8, 'Statistics II and probability', '["8", "Statistics II and probability", "Statistics"]'::jsonb, '### Week 8 — Statistics II and probability
- Subtopics: frequency tables and mean from a table; grouped data and estimated mean; histograms; cumulative frequency awareness; probability as fraction, decimal, percentage; complementary events; two-way and sample-space awareness.', '**TOPIC:** Summarising larger data sets and measuring chance.
*Brief recap:* JSS1 found mean, median, mode and range from short lists and drew bar and pie charts.

#### Mean from a frequency table
Mean = Σ(f × x) ÷ Σf, where f is frequency and x the value.
| Score x | 10 | 20 | 30 | 40 |
|---|---|---|---|---|
| Frequency f | 3 | 5 | 7 | 5 |
| f × x | 30 | 100 | 210 | 200 |

Σf = 20; Σfx = 540; mean = 540 ÷ 20 = **27**. Mode = 30 (highest frequency 7). Cumulative frequencies: 3, 8, 15, 20 — the median lies at the 10th/11th values, both in the 30 group, so median = 30.

#### Grouped data
When data are grouped in class intervals, use the **midpoint** of each class as x; the mean found is an estimate.
| Class | 0–10 | 10–20 | 20–30 | 30–40 |
|---|---|---|---|---|
| Frequency | 2 | 5 | 8 | 5 |
| Midpoint | 5 | 15 | 25 | 35 |
| f × midpoint | 10 | 75 | 200 | 175 |

Σf = 20; Σf×midpoint = 460; estimated mean = 460 ÷ 20 = **23**. The modal class is 20–30.
A **histogram** displays grouped data with bars touching; bar height represents frequency when class widths are equal. Labelled diagram description: horizontal axis of class intervals, vertical frequency axis, four touching bars of heights 2, 5, 8, 5 over the classes above. With unequal widths, frequency density (frequency ÷ class width) is used — awareness only at this level.

#### Probability
Probability of an event = number of favourable outcomes ÷ total number of equally likely outcomes. It lies between 0 (impossible) and 1 (certain), written as fraction, decimal or percentage.
**Example 1:** A bag holds 3 red and 7 blue balls. P(red) = 3/10 = **0.3 = 30%**. P(not red) = 1 − 3/10 = **7/10** (complementary events sum to 1).
**Example 2:** A fair die: P(even) = 3/6 = **1/2**; P(number greater than 4) = 2/6 = **1/3**.
**Example 3 (sample space):** Two coins give HH, HT, TH, TT. P(two heads) = **1/4**; P(at least one head) = **3/4**. Listing outcomes prevents missing cases.
Experimental probability (relative frequency) approaches theoretical probability as trials increase; a fair coin tossed 10 times need not give exactly 5 heads.

#### Summary points
- Mean from a table: Σfx ÷ Σf; grouped mean uses midpoints and is an estimate.
- Histogram bars touch; modal class is the highest-frequency class.
- Probability between 0 and 1; P(not A) = 1 − P(A).

#### Practice exercises
1. Values 5, 10, 15 with frequencies 4, 6, 10: mean? 2. Modal class of the grouped table above. 3. A spinner has 8 equal sections, 2 green: P(green)? P(not green)? 4. P(rolling a 6 on a fair die)?

**Answers:** 1. Σfx = 20 + 60 + 150 = 230; Σf = 20; mean = 11.5. 2. 20–30. 3. 2/8 = 1/4; 3/4. 4. 1/6.'),
(9, 'Coordinate geometry: gradient, midpoint, distance and straight-line graphs', '["9", "Coordinate geometry: gradient, midpoint, distance and straight-line graphs", "Geometry / Algebra"]'::jsonb, '### Week 9 — Coordinate geometry
- Subtopics: gradient; midpoint; distance between points; equation of a straight line y = mx + c; plotting and interpreting linear graphs; parallel lines awareness.', '**TOPIC:** Using coordinates to measure lines.
*Brief recap:* JSS1 plotted points (x, y) in four quadrants.

#### Gradient, midpoint, distance
For points A(x₁, y₁) and B(x₂, y₂):
- **Gradient** m = (y₂ − y₁)/(x₂ − x₁) — vertical change ÷ horizontal change.
- **Midpoint** = ((x₁ + x₂)/2, (y₁ + y₂)/2).
- **Distance** AB = √((x₂ − x₁)² + (y₂ − y₁)²) — Pythagoras on the coordinate grid.
**Example 1:** A(2, 3), B(6, 11). Gradient = (11 − 3)/(6 − 2) = 8/4 = **2**. Midpoint = ((2 + 6)/2, (3 + 11)/2) = **(4, 7)**. Distance = √(4² + 8²) = √80 ≈ **8.94 units**.
Labelled diagram description: A at (2, 3) and B at (6, 11) joined by a sloping line; a dashed right triangle under the line with horizontal side 4 and vertical side 8; midpoint marked halfway along the line.
Positive gradient slopes up to the right; negative slopes down; zero is horizontal; vertical lines have undefined gradient. Parallel lines have equal gradients.

#### Equation of a straight line
**y = mx + c**, where m is the gradient and c the y-intercept (where the line crosses the y-axis).
**Example 2:** Line through A(2, 3) with gradient 2: y = 2x + c; substitute A: 3 = 4 + c → c = −1. Equation: **y = 2x − 1**. Check B(6, 11): 12 − 1 = 11 ✓.
**Example 3 (plotting):** y = 2x − 1 table: x = 0 → y = −1; x = 1 → y = 1; x = 3 → y = 5. Plot three points, draw a straight line through them, label it. A third point checks the other two.
Rearranging: 2y = 6x + 4 → y = 3x + 2, so gradient 3, intercept 2. Points on a line satisfy its equation; points off it do not.

#### Summary points
- Gradient = rise ÷ run, in the same order top and bottom.
- Midpoint averages coordinates; distance is Pythagoras.
- In y = mx + c, read m and c only after y is the subject.

#### Practice exercises
1. Gradient of line through (1, 2) and (5, 10). 2. Midpoint of (3, 5) and (7, 9). 3. Distance between (0, 0) and (6, 8). 4. Gradient and intercept of y = −3x + 7; is (2, 1) on the line?

**Answers:** 1. 8/4 = 2. 2. (5, 7). 3. √(36 + 64) = 10 units. 4. Gradient −3, intercept 7; −6 + 7 = 1, so yes, (2, 1) is on the line.'),
(10, 'Revision: BECE-style mixed practice', '["10", "Revision: BECE-style mixed practice", "All strands"]'::jsonb, '### Week 10 — Revision: BECE-style mixed practice
- Subtopics: mixed number, algebra, geometry, mensuration, statistics and probability problems from Weeks 1–9. No new topic.', '**TOPIC:** Mixed revision of Weeks 1–9. No new topic.

#### Revision map
| Area | Weeks | Core check |
|---|---|---|
| Indices/standard form | 1 | Same-base laws; 1 ≤ A < 10 |
| Algebra | 2–4 | Expand/factorise; simultaneous; inequalities sign flip |
| Geometry | 5–6, 9 | Pythagoras/trig labelling; bearings; gradient |
| Mensuration | 7 | Surface vs volume; θ/360 of circle |
| Statistics/probability | 8 | Σfx ÷ Σf; probability 0–1, complements |

#### Mixed practice (with answers)
1. 2³ × 2² = **2⁵ = 32**.
2. 0.00056 in standard form = **5.6 × 10⁻⁴**.
3. Expand (x − 4)(x + 7) = **x² + 3x − 28**.
4. Solve x² − 8x + 15 = 0 → (x − 3)(x − 5) = 0 → **x = 3 or 5**.
5. x + y = 14; x − y = 6 → **x = 10, y = 4**.
6. Solve 5 − 2x > 1 → −2x > −4 → **x < 2** (sign flipped).
7. Hypotenuse of sides 5 cm, 12 cm = **13 cm**.
8. Opposite side, hypotenuse 10 m, angle 30°: 10 × 0.5 = **5 m**.
9. Back bearing of 160° = **340°**.
10. Cone r = 7 cm, h = 12 cm volume (π = 22/7): ⅓ × 154 × 12 = **616 cm³**.
11. Sector r = 7 cm, θ = 180° area: ½ × 154 = **77 cm²**.
12. Mean of values 4, 8 with frequencies 3, 2: (12 + 16) ÷ 5 = **5.6**.
13. P(not rolling 6) = **5/6**.
14. Gradient through (0, 1), (4, 9): 8/4 = **2**; equation **y = 2x + 1**.

#### Summary points
- Show working; state units; check by substitution, expansion or estimation.
- Common error points: index laws on different bases, inequality sign flip, cone slant versus vertical height, bearing figures, probability complements.

*End of Mathematics JSS2 Second Term source.*')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 3, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS Cultural and Creative Arts, the state scheme and the school timetable; schools differ in how art/music/dance/drama periods are split and whether specialist teachers take each strand.\n- **Textbooks named by family/publisher only.** No textbook text is copied. Verify title, edition, year and approval before purchase or page references are added.\n- **Cultural and religious sensitivity:** dance, costume, masquerade and festival content must be taught respectfully; follow school policy and parental guidance on participation, dress and mixed-gender dance/drama grouping. A student who cannot take part in a performance for faith or health reasons should be given an alternative role (design, music, narration, props, script, stage management).\n- **Materials safety:** no solvent-based paints, no unknown dyes/pigments, no sharp carving, needlework or wire work without close supervision and a tool count; check allergies (latex, dust, some clays/paints, fibres, seeds/nuts) and keep a first-aid route known. Kiln firing and electrical stage equipment are adult-only.\n- **Digital safety (Week 9):** no student publishes personal details, photographs of classmates or school location online; any digital portfolio work is offline or on a school-approved account supervised by an adult.\n- **Music ceiling:** simple scales, intervals, time signatures and short composition only; do not turn CCA into full theory-of-music examination drilling.\n- Week 10 is revision/showcase only — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Sculpture and modelling: clay, papier-mâché and assemblage', '["1", "Sculpture and modelling: clay, papier-mâché and assemblage", "Model a 3-D form using additive/subtractive methods and finish it safely", "Clay/papier-mâché modelling of a figure, animal or vessel", "Non-toxic clay/plasticine, newspaper, flour/wallpaper paste (adult-checked), boards, aprons"]'::jsonb, '- **Week 1 — Sculpture and modelling:** Sculpture meaning, relief vs sculpture in the round, additive/subtractive/assemblage, clay modelling, papier-mâché, armature awareness, surface finishing, tool safety. Activities: Modelling a figure/animal/vessel. Resources: Non-toxic clay, newspaper/paste, boards, aprons.', 'TOPIC: Sculpture and modelling

Meaning: Sculpture is three-dimensional art — work with height, width and depth that can be viewed from more than one side. Modelling is shaping a soft material such as clay by adding, squeezing and smoothing it.

Types and methods of sculpture:
1. Sculpture in the round stands free and can be walked around, e.g. a modelled animal or figure; relief sculpture is raised from a flat background, like the images on a carved door or coin.
2. Additive method builds up material (clay modelling, papier-mâché over a form, assemblage of found objects); subtractive method cuts material away (carving wood or stone — adult-supervised awareness only at this level).
3. An armature is a supporting framework inside a sculpture, e.g. rolled newspaper or a bottle form under papier-mâché, so tall or thin parts do not collapse.
4. Nigerian sculpture heritage includes Nok terracotta figures, Ife and Benin heads and carved doors; modern sculptors also work in metal, cement, resin and recycled materials.

Modelling in clay and papier-mâché:
1. Wedge/knead clay to remove air pockets, keep it covered with a damp cloth so it does not dry and crack, and build thick parts hollow or supported.
2. Join clay parts by scoring (scratching) both surfaces, adding slip (clay mixed with water) and pressing firmly — smooth joins alone fall apart when dry.
3. Papier-mâché: tear newspaper into strips, dip in paste, layer over a form in different directions, allow each layer to dry; many thin layers are stronger than one thick wet layer.
4. Finish by smoothing, adding texture (incised pattern, impressed objects), and painting only when fully dry with non-toxic paint; kiln firing is adult-only and never attempted in class.

Assemblage and safety:
1. Assemblage joins found objects (card, fabric, bottle tops, wood offcuts) into a new form with a clear idea, not random sticking.
2. Wash hands after clay/paste work, keep clay dust down (wipe, do not blow or sweep dry dust into the air), and cover cuts.
3. Modelling tools are blunt school tools used at the table, counted out and in; no craft knives for JSS 2 sculpture without direct adult supervision.
4. Support heavy or tall work on a board, carry it with two hands, and store it where it cannot fall on feet.

**Labelled diagram (draw and label):** Three labelled panels: (1) SCULPTURE IN THE ROUND — modelled animal on a base, arrows showing viewing from all sides; (2) RELIEF — raised figure on a flat panel; (3) cross-section of papier-mâché over an ARMATURE (bottle form) with labelled LAYERS of newspaper strips and painted surface.

| Method | How it works | School example |
|---|---|---|
| Additive modelling | Add soft material | Clay figure |
| Papier-mâché | Layer paper strips over form | Mask or vessel |
| Assemblage | Join found objects | Bottle-top relief panel |
| Subtractive carving | Cut material away | Awareness only; adult-supervised |

Summary: Sculpture is 3-D art in the round or in relief; JSS 2 modelling is additive — clay joins scored with slip, papier-mâché in dried layers over an armature, assemblage with a clear idea — all with handwashing and tool discipline.

Practice:
1. Distinguish sculpture in the round from relief sculpture.
2. Why are clay joins scored and slipped before pressing together?
3. What is an armature and why is it used?
4. State two sculpture safety rules.

Answers:
1. In the round stands free and is viewed from all sides; relief is raised from a flat background.
2. Scoring and slip create a strong bond; smooth surfaces separate as clay dries.
3. A supporting framework inside the work; it stops tall/thin parts collapsing.
4. Any two: wash hands, blunt tools at table counted in/out, no dry dust blowing, carry with two hands, kiln adult-only.'),
(2, 'Graphic design and lettering: poster and signage', '["2", "Graphic design and lettering: poster and signage", "Design a readable poster using lettering, layout, hierarchy and colour contrast", "Hand-drawn poster for a school event", "Cartridge paper, rulers, markers, colour pencils, sample posters"]'::jsonb, '- **Week 2 — Graphic design and lettering:** Graphic design purpose, typography basics, lettering styles, layout, hierarchy, alignment, margins, poster/signage design, legibility at distance. Activities: Hand-drawn event poster. Resources: Paper, rulers, markers, sample posters.', 'TOPIC: Graphic design and lettering

Meaning: Graphic design is visual communication — arranging words and images so a message is understood quickly and remembered. Lettering is drawing letters by hand as part of a design; typography is the style and arrangement of printed letters (type).

Lettering and typography basics:
1. Letter forms have height, width and spacing; capital letters suit headings and short signs, while long messages are easier to read in mixed case.
2. Serif letters have small feet (e.g. Times); sans-serif letters have clean ends (e.g. Arial) and are often clearer on posters and signs at a distance.
3. Keep one or two lettering styles in a design; too many styles look untidy and confuse the reader.
4. Rule light guide lines for letter height and baseline, space letters evenly, and leave clear margins — cramped letters cannot be read.

Layout and hierarchy:
1. Hierarchy is the order the eye reads: biggest/boldest heading first, then sub-heading, then details (date, venue, price).
2. Alignment lines elements up on invisible edges; balance spreads visual weight; white (empty) space is part of the design, not wasted space.
3. Contrast — dark letters on light ground or light on dark — makes words stand out; red on green or pale yellow on white is hard to read.
4. A poster must answer who, what, where and when at a glance; a sign (e.g. EXIT, LIBRARY) must be understood in seconds, with a simple symbol where helpful.

Designing a poster:
1. Plan thumbnail sketches first: two or three small layouts, choose the clearest, then draw it large.
2. Limit colours, repeat one colour or shape for unity, and make any picture support the message instead of hiding the words.
3. Test legibility: hold the poster at arm''s length and across the room; if the heading cannot be read, enlarge and simplify it.
4. Graphic designers work on posters, packaging, book covers, logos, websites and social-media graphics; neat lettering and layout are the foundation.

**Labelled diagram (draw and label):** A labelled poster layout: large HEADING at top, supporting IMAGE in the middle, SUB-HEADING, DETAILS box (date/venue) at the bottom, MARGINS on all sides, arrows showing reading order 1→2→3. Beside it, two letter samples labelled SERIF and SANS-SERIF with guide lines.

| Element | Job in design | Example |
|---|---|---|
| Heading | Read first, main message | SCHOOL CULTURAL DAY |
| Hierarchy | Reading order | Big → medium → small |
| Contrast | Letters stand out | Black on yellow |
| Margin | Breathing space | Empty border round poster |
| Symbol | Instant meaning | Arrow, book icon for library |

Summary: Graphic design communicates fast: clear lettering, hierarchy, alignment, contrast and margins make posters and signs readable at a glance and at a distance.

Practice:
1. What is hierarchy in a poster?
2. Why are sans-serif letters often used on signs?
3. Give one example of poor colour contrast for lettering.
4. What four questions should an event poster answer?

Answers:
1. The order the eye reads, from biggest/most important to smallest detail.
2. Clean letter ends stay clear and readable at a distance.
3. E.g. pale yellow on white, or red on green.
4. Who, what, where and when.'),
(3, 'Collage, mosaic and mixed media', '["3", "Collage, mosaic and mixed media", "Compose a picture from combined materials with unity and texture contrast", "Collage/mosaic panel from paper, fabric and found materials", "Magazines (checked), fabric scraps, glue, scissors (supervised), backing board"]'::jsonb, '- **Week 3 — Collage, mosaic and mixed media:** Collage, mosaic, mixed media, texture, unity in combined materials, found-object art, safe cutting/gluing. Activities: Collage/mosaic panel. Resources: Checked magazines, fabric, glue, backing board.', 'TOPIC: Collage, mosaic and mixed media

Meaning: Collage is a picture made by sticking pieces of paper, fabric or other flat materials onto a surface. Mosaic is a picture or pattern made from many small pieces (tesserae) set side by side. Mixed media combines two or more materials or techniques in one work.

Collage and mosaic:
1. In collage, torn edges give soft texture and cut edges give sharp shapes; overlapping pieces create depth, with nearer objects overlapping those behind.
2. In mosaic, small pieces of coloured paper, fabric, seeds or tiles follow a drawn outline; the gaps between pieces are part of the design.
3. Plan the composition first — focal point, background, foreground — then place pieces before gluing, so mistakes can be moved.
4. A limited colour scheme (e.g. warm colours with one cool accent) unifies many different scraps into one picture.

Mixed media and found objects:
1. Mixed media might combine painting, collage and drawing: e.g. a painted sky, fabric hills and drawn figures.
2. Found-object art reuses clean, safe discarded materials (card, fabric, bottle tops) — never sharp metal, broken glass, batteries or dirty waste.
3. Texture contrast (rough fabric against smooth paper) and repeated shapes/patterns hold mixed materials together visually.
4. Sign and title finished work; a short idea statement explains why those materials were chosen.

Safety and care:
1. Scissors are used seated, blades closed when passed handle-first, counted out and in; no walking with scissors.
2. Use non-toxic glue, keep glue off skin/clothing as much as possible, wash hands afterwards, and never taste materials.
3. Check magazines/pictures are suitable for school before cutting; respect images of people and cultural/religious symbols. Use dry non-food seeds (e.g. maize, beans, melon seeds) as tesserae and check for seed and nut allergies before the lesson.
4. Store flat work between clean sheets so glued pieces do not stick to other work.

**Labelled diagram (draw and label):** A labelled landscape collage: PAINTED SKY (background), FABRIC HILLS (middle ground), TORN-PAPER TREE (foreground, overlapping), MOSAIC SUN of small paper squares, with arrows showing OVERLAP creating depth and labels for TEXTURE CONTRAST.

| Technique | Materials | Effect |
|---|---|---|
| Collage | Stuck paper/fabric pieces | Layered shapes and texture |
| Mosaic | Many small pieces (tesserae) | Patterned, jewel-like surface |
| Mixed media | Two or more techniques | Rich combined effect |
| Found-object art | Clean reused objects | New meaning from old materials |

Summary: Collage sticks, mosaic tessellates and mixed media combines; planning, overlap, limited colour and texture contrast unify scraps into a composed picture, with strict scissor and glue safety.

Practice:
1. Distinguish collage from mosaic.
2. How does overlapping create depth?
3. Name two materials never to use in found-object art and say why.
4. Why limit the colour scheme in collage?

Answers:
1. Collage sticks larger flat pieces; mosaic builds from many small pieces side by side.
2. Nearer objects cover part of those behind, so the eye reads front-to-back space.
3. E.g. broken glass/sharp metal (cuts), batteries (chemicals), dirty waste (germs).
4. It unifies different scraps so the picture looks like one work, not random pieces.'),
(4, 'Fibre crafts: weaving, beadwork and simple sewing', '["4", "Fibre crafts: weaving, beadwork and simple sewing", "Weave a small panel and make a beaded/sewn item with safe tool discipline", "Card-loom weaving; bead stringing or running-stitch item", "Card looms, yarn, beads, blunt needles, fabric, thread"]'::jsonb, '- **Week 4 — Fibre crafts:** Warp/weft weaving, card loom, beadwork patterns, running/back stitch, hemming awareness, needle/pin safety and counting. Activities: Woven panel; beaded/sewn item. Resources: Card looms, yarn, beads, blunt needles, fabric.', 'TOPIC: Fibre crafts

Meaning: Fibre crafts make useful and decorative items from fibres and threads — weaving cloth, stringing beads, sewing and embroidery. Nigeria has strong fibre traditions, from aso-oke and akwete weaving to beadwork worn for ceremony and identity.

Weaving:
1. Weaving interlaces warp threads (lengthwise, held taut) with weft threads (crosswise, passed over-under-over).
2. On a card loom, warp yarn is wound round notched card; weft is woven with fingers or a blunt needle, pushing each row down evenly.
3. Plain weave alternates over-under each row; changing weft colour creates stripes; keeping edges straight needs even tension — not too tight, not loose.
4. Loom weaving in Nigeria includes narrow-strip aso-oke (Yoruba) and akwete cloth (Igbo), where strips are sewn together into larger cloth.

Beadwork and sewing:
1. Beadwork patterns repeat colour sequences (e.g. red-red-white) counted carefully; beads are strung on thread/cord and finished with a secure knot or clasp.
2. Running stitch passes the needle in and out in even steps for seams and gathering; back stitch makes a stronger line for outlines and repairs.
3. Hemming folds a raw fabric edge twice and stitches it down so it does not fray; measuring and pinning before sewing keeps work straight.
4. Finished fibre items must be neat: even stitches, hidden knots, trimmed threads and clean fabric raise quality and value.

Safety:
1. Needles and pins are counted out and in, kept in a pincushion or needle case — never in the mouth, clothing, lap or chair.
2. Use blunt tapestry needles for weaving/beading where possible; sharp sewing needles only seated and supervised.
3. Cut thread with supervised scissors, not teeth; keep yarn/beads off the floor so nobody slips or chokes on small beads — beads never go in mouths/ears/noses.
4. Wash hands before handling light fabric and after craft work; report any needle prick at once.

**Labelled diagram (draw and label):** A labelled card loom: notched CARD, vertical WARP threads, horizontal WEFT passing OVER-UNDER, woven stripes below, blunt needle at the edge. Beside it, stitch samples labelled RUNNING STITCH and BACK STITCH, and a bead pattern strip showing a repeated colour sequence.

| Craft | Main action | Nigerian example |
|---|---|---|
| Weaving | Warp + weft interlaced | Aso-oke, akwete cloth |
| Beadwork | Beads strung in pattern | Ceremonial bead necklaces |
| Sewing | Needle and thread stitches | Hemmed garments, repairs |
| Embroidery | Decorative surface stitches | Patterned caps/garments (awareness) |

Summary: Weaving crosses weft over warp, beadwork repeats counted colour patterns, and running/back stitch join and decorate fabric — all with needles counted, seated work and clean finishing.

Practice:
1. Distinguish warp from weft.
2. How does plain weave pass the weft?
3. Which stitch is stronger for a seam line, running or back stitch?
4. State three needle-safety rules.

Answers:
1. Warp runs lengthwise and is held taut; weft crosses it widthwise.
2. Over one warp thread, under the next, alternating each row.
3. Back stitch.
4. Any three: count out/in, pincushion only, never in mouth/clothing/lap, seated supervised use, report pricks.'),
(5, 'African art beyond Nigeria and contemporary Nigerian art', '["5", "African art beyond Nigeria and contemporary Nigerian art", "Compare art traditions across Africa and discuss contemporary Nigerian artists and media", "Picture study, map work and short critical writing", "Art pictures/books, map of Africa, sketchbooks"]'::jsonb, '- **Week 5 — African and contemporary art:** Ghanaian kente/adinkra, East African tingatinga awareness, Southern African beadwork/rock art awareness, contemporary Nigerian artists/media, photography/film awareness, art criticism. Activities: Picture study and critical writing. Resources: Art pictures, map of Africa.', 'TOPIC: African art beyond Nigeria and contemporary Nigerian art

Meaning: African art is the visual art of the peoples of Africa, ancient and modern. Contemporary art is art being made now, using both traditional and new materials and media.

Art traditions across Africa (awareness):
1. Ghana: kente cloth, bright woven strips whose colours and patterns carry meaning; adinkra symbols stamped on cloth, each symbol standing for a proverb or idea.
2. East Africa: tingatinga painting (Tanzania) uses bright enamel colours and bold animals/scenes; Maasai beadwork uses strong colour patterns in jewellery and dress.
3. Southern Africa: ancient San rock paintings show animals and hunting scenes on cave/rock walls; Ndebele wall painting uses bold geometric patterns in bright colours.
4. North Africa: Islamic geometric tilework and calligraphy decorate mosques and buildings, using pattern and writing rather than figures of people.
5. Common threads: art often carries meaning (proverbs, identity, ceremony), uses pattern strongly, and joins beauty with usefulness.

Contemporary Nigerian art and media:
1. Contemporary Nigerian artists work in painting, sculpture, photography, film, installation and digital media, addressing identity, city life, history and the environment.
2. Photography is art with a camera: composition, light and moment matter as in painting; film/video combines image, sound, movement and story.
3. Galleries, museums, art fairs and online platforms (adult-supervised) show contemporary work; artists build portfolios and reputations over years.
4. Respect copyright: photographing or copying a living artist''s work to sell as your own is stealing; study and be inspired, then create your own.

Appreciating art critically:
1. Describe what you see, analyse how elements/principles are used, interpret meaning/context, then judge with reasons — the JSS 1 steps now applied to unfamiliar work.
2. Ask: who made it, where, from what materials, for what purpose, and what does it tell about its people''s life?
3. Compare two traditions fairly: note similarities (pattern, meaning) and differences (materials, purpose) without calling one ''better'' than another.
4. Use precise vocabulary: motif, symbol, composition, medium, tradition, contemporary.

**Labelled diagram (draw and label):** A labelled outline map of Africa with four callout boxes: GHANA — kente/adinkra (west), TANZANIA/KENYA — tingatinga/beadwork (east), SOUTHERN AFRICA — rock painting/Ndebele walls (south), NORTH AFRICA — geometric tilework/calligraphy (north), and NIGERIA highlighted for contemporary art.

| Region | Tradition | Material/medium |
|---|---|---|
| Ghana (west) | Kente, adinkra symbols | Woven/stamped cloth |
| East Africa | Tingatinga, Maasai beadwork | Enamel paint, beads |
| Southern Africa | San rock painting, Ndebele walls | Rock pigment, wall paint |
| North Africa | Geometric tilework, calligraphy | Tile, ink |
| Nigeria (now) | Contemporary painting, photo, film | Mixed and digital media |

Summary: African art traditions use pattern, symbol and meaning in cloth, beadwork, walls, rock and tile; contemporary Nigerian artists extend these roots into photography, film and digital media, appreciated through describe–analyse–interpret–judge.

Practice:
1. What do adinkra symbols stand for?
2. Name one East African and one Southern African art tradition.
3. How is photography an art form?
4. State the four appreciation steps.

Answers:
1. Proverbs or ideas.
2. E.g. tingatinga painting/Maasai beadwork; San rock painting/Ndebele wall painting.
3. It uses composition, light and chosen moment to create meaning, like painting.
4. Describe, analyse, interpret, judge (with reasons).'),
(6, 'Music II: scales, intervals, time signatures and composition', '["6", "Music II: scales, intervals, time signatures and composition", "Sing/play major-scale patterns, recognise intervals and compose a short rhythmic/melodic piece", "Scale and interval practice; group composition and performance", "Notation chart, tuned/untuned percussion, song sheets"]'::jsonb, '- **Week 6 — Music II:** Major scale degrees, intervals, simple/compound time awareness, rhythmic patterns, call-and-response composition, Nigerian popular music history awareness (highlife, juju, afrobeat), ensemble arranging. Activities: Composition and performance. Resources: Notation chart, percussion.', 'TOPIC: Music II — scales, intervals, time signatures and composition

Meaning: A scale is a ladder of notes in order, rising and falling. An interval is the distance between two notes. A time signature shows how many beats are in each bar of music. Composition is creating original music.

Scales and intervals:
1. The major scale in sol-fa is do–re–mi–fa–so–la–ti–do; it sounds bright and is the basis of many songs.
2. The seven scale degrees are numbered 1–7 (do to ti); the next do is the octave (8), a repeat of the home note at a higher pitch. Melodies often end on do (the home note, tonic) to sound finished.
3. Intervals are named by counting letter/sol-fa steps: do–mi is a third, do–so is a fifth, do–do (next octave) is an octave.
4. Singing intervals accurately needs listening: hear the first note in your head, then place the second; warm up voices gently and never shout-sing.

Time signatures and rhythm:
1. In 4/4 (four-four) there are four crotchet beats in a bar — common in marches and popular songs; in 3/4 there are three, giving a waltz feel.
2. 6/8 has six quaver beats felt as two groups of three, giving a swinging compound feel (awareness level).
3. Rhythmic patterns combine long/short notes and rests over the beat; clapping the beat while chanting the pattern separates pulse from rhythm.
4. Nigerian rhythms often layer patterns (polyrhythm): drums, shekere and bells each repeat a different pattern that fits together.

Composition and Nigerian popular music:
1. Compose by choosing a scale, a time signature and a short motif (musical idea), then repeating and varying it — call-and-response is a strong Nigerian structure.
2. Arrange for ensemble: melody, harmony (notes that fit together), bass line and percussion each have a part; listen and leave space for others.
3. Nigerian popular music history (awareness): highlife, which began in Ghana and spread across West Africa, blended local rhythms with brass and guitars; juju used talking drums and guitars; afrobeat, pioneered by Fela Anikulapo-Kuti, fused jazz, funk and African rhythms with social commentary.
4. Perform compositions with a clear start/end, steady tempo and respect for instruments; record ideas in notation or sol-fa so they are not forgotten.

**Labelled diagram (draw and label):** A labelled staff/sol-fa ladder: DO(1)–RE(2)–MI(3)–FA(4)–SO(5)–LA(6)–TI(7)–DO(8, octave — repeats do) as ascending steps, brackets showing DO–MI = THIRD, DO–SO = FIFTH, DO–DO = OCTAVE. Beside it, bars labelled 4/4 (four beats) and 3/4 (three beats) with beat numbers.

| Term | Meaning | Example |
|---|---|---|
| Scale | Ladder of notes in order | Do–re–mi–fa–so–la–ti–do |
| Interval | Distance between two notes | Do–so = fifth |
| Time signature | Beats per bar | 4/4, 3/4 |
| Motif | Short musical idea | Four-note repeated pattern |
| Polyrhythm | Layered repeating patterns | Drum + shekere + bell |

Summary: The major scale and its intervals give melody its ladder, time signatures organise beats, and composition repeats/varies motifs in structures like call-and-response within Nigerian rhythmic traditions.

Practice:
1. Sing/write the major scale in sol-fa.
2. What interval is do–so?
3. How many crotchet beats are in a 3/4 bar?
4. Name two Nigerian popular music styles and one feature of each.

Answers:
1. Do–re–mi–fa–so–la–ti–do.
2. A fifth.
3. Three.
4. E.g. highlife (brass/guitars with local rhythm), juju (talking drums/guitars), afrobeat (jazz/funk/African rhythm fusion).'),
(7, 'Dance II: choreography structure and dance-drama', '["7", "Dance II: choreography structure and dance-drama", "Structure a dance-drama with beginning, development, climax and ending, using costume and formation", "Group dance-drama creation and rehearsal", "Music/drums, clear space, simple costume items as policy allows"]'::jsonb, '- **Week 7 — Dance II:** Choreography structure, motif development, canon/unison, dance-drama, costume/make-up awareness, stage space, rehearsal discipline, no lifts. Activities: Group dance-drama. Resources: Music/drums, clear space, costumes.', 'TOPIC: Dance II — choreography structure and dance-drama

Meaning: Choreography is creating and arranging dance movements. Dance-drama tells a story through dance, mime, music and sometimes narration, without relying mainly on spoken dialogue.

Structuring a choreography:
1. A strong piece has a beginning (introduce dancers/theme), development (build patterns and story), climax (most exciting point) and ending (clear final pose/picture).
2. A motif is a short movement idea; develop it by changing level (high/middle/low), direction, speed, body part or number of dancers.
3. Unison means dancers move together; canon means the same movement starts at different times like a round in music; contrast (still vs moving, fast vs slow) creates interest.
4. Formations — lines, circles, diagonals, clusters — and pathways across the floor must be planned so dancers do not collide.

Dance-drama:
1. Choose a clear story (e.g. harvest celebration, a moral tale) with characters shown by costume, posture and gesture; mime makes actions readable without words.
2. Music drives mood: drum patterns, songs and silence mark scenes; entrances/exits are rehearsed so the story flows.
3. Costume and make-up support character and culture and must be worn respectfully; follow school policy on dress and grouping, with alternative roles for any student who cannot perform.
4. Nigerian dance-drama and cultural troupes combine dance, drumming, costume and story to preserve heritage and teach values.

Safety and rehearsal discipline:
1. Warm up and cool down, dance on a clean, dry, non-slippery floor, remove jewellery, tie hair back and wear suitable footwear or bare feet as directed.
2. No lifts, throws, flips or supporting another dancer''s weight at JSS level; jumps land softly with bent knees, spaced away from others.
3. Rehearse counts slowly first, mark spacing with floor spots, and stop immediately on the teacher''s signal or if anyone is hurt/dizzy.
4. Respect fellow dancers'' bodies and space; feedback is kind and specific, never mocking.

**Labelled diagram (draw and label):** A labelled stage plan for dance-drama: AUDIENCE at the bottom, stage divided into UPSTAGE/DOWNSTAGE and stage LEFT/RIGHT, formation shapes (circle, diagonal line, cluster) marked, arrows showing ENTRANCE/EXIT pathways that do not cross.

| Device | Meaning | Effect |
|---|---|---|
| Motif | Short movement idea | Theme of the dance |
| Unison | All move together | Power and unity |
| Canon | Same move, staggered starts | Wave/ripple effect |
| Climax | Most exciting point | Story peak |
| Formation | Dancer arrangement | Clear stage picture |

Summary: Choreography structures beginning–development–climax–ending from developed motifs, unison/canon and formations; dance-drama tells a story through movement, music and costume, rehearsed safely with no lifts.

Practice:
1. State the four parts of a choreographed piece.
2. Distinguish unison from canon.
3. How does mime help dance-drama?
4. State two dance safety rules for JSS 2.

Answers:
1. Beginning, development, climax, ending.
2. Unison: together at once; canon: same movement started at different times.
3. It shows actions/feelings clearly without spoken words.
4. Any two: warm up, clear dry floor, no lifts/throws, soft landings with spacing, stop if hurt/dizzy.'),
(8, 'Drama II: scriptwriting, directing and production roles', '["8", "Drama II: scriptwriting, directing and production roles", "Write a short script and stage it with directing, set, props, sound and stage management", "Scriptwriting workshop; rehearsed production", "Script paper, simple props/costumes, clear performance space"]'::jsonb, '- **Week 8 — Drama II:** Script format, dialogue, stage directions, characterisation, directing, blocking, set/props/costume, sound/lighting awareness, stage management, audience care. Activities: Scriptwriting and production. Resources: Script paper, props, performance space.', 'TOPIC: Drama II — scriptwriting, directing and production roles

Meaning: A script is the written text of a play, containing dialogue and stage directions. Directing is guiding actors and production elements so the story is clear and moving for the audience.

Writing a short script:
1. Structure: beginning (introduce characters/problem), middle (conflict grows), end (problem resolved with a message); every scene must move the story forward.
2. Dialogue is what characters say; good dialogue sounds like real speech, reveals character and avoids long speeches nobody would say.
3. Stage directions, written in brackets/italics, tell actors movements, feelings and entrances, e.g. [enters slowly, carrying a basket].
4. Write character names in capitals or bold at the left, keep scenes short, and read the script aloud — lines that are hard to say need rewriting.

Directing and blocking:
1. Blocking is planning where actors stand and move (stage areas: upstage/downstage, stage left/right) so faces are visible and nobody is hidden.
2. Characterisation builds a believable person through voice (pitch, pace, volume), posture, gesture, costume and motive — why the character acts.
3. A director rehearses in stages: read-through, blocking, polishing expression/timing, dress rehearsal with props/costumes.
4. Actors learn lines, listen and react to partners, project voices to the back row without shouting, and stay in character until the scene ends.

Production roles:
1. Stage manager organises rehearsals, props and cues; set/props team builds and places scenery and hand props safely.
2. Costume/make-up team dresses characters appropriately; sound team handles music/effects; lighting (adult-operated) focuses attention and mood.
3. Publicity/front-of-house welcomes the audience, seats them and keeps exits clear; programmes credit every contributor.
4. Safety: no real flames, weapons or dangerous props; fight scenes are slow, rehearsed mime at a distance, never contact; cables/props never block exits or walkways.

**Labelled diagram (draw and label):** A labelled script page extract: CHARACTER NAME in capitals, DIALOGUE lines, [STAGE DIRECTION] in brackets, SCENE heading; beside it a stage plan labelled UPSTAGE, DOWNSTAGE, STAGE LEFT/RIGHT with actor positions (blocking) and audience.

| Role | Responsibility |
|---|---|
| Playwright | Writes script, dialogue, directions |
| Director | Blocking, characterisation, rehearsals |
| Stage manager | Cues, props, organisation |
| Set/props team | Scenery and hand props, safety |
| Sound/lighting | Music/effects; light focus (adult-operated) |
| Front of house | Audience welcome, exits clear |

Summary: Scripts structure conflict through dialogue and stage directions; directing blocks movement and builds character; production roles from stage management to front of house stage the play safely.

Practice:
1. What do stage directions tell actors?
2. Define blocking.
3. Name three production roles besides acting.
4. State two drama production safety rules.

Answers:
1. Movements, feelings, entrances/exits and actions.
2. Planning where actors stand and move so the story is visible and clear.
3. Any three: director, stage manager, set/props, costume, sound, lighting, front of house.
4. Any two: no real flames/weapons, mimed fights at distance, exits/walkways clear, adult-operated lighting.'),
(9, 'Creative enterprise, copyright and digital arts awareness', '["9", "Creative enterprise, copyright and digital arts awareness", "Cost and brand a creative product, respect copyright and use digital tools safely", "Mock product branding and pricing; copyright case discussion", "Term artworks, price cards (mock), school device if available (supervised)"]'::jsonb, '- **Week 9 — Creative enterprise and digital arts:** Product idea, branding, logo awareness, costing/pricing stepped up, copyright/plagiarism, digital art tools awareness, online safety, careers stepped up. Activities: Mock branding/pricing. Resources: Term work, mock price cards.', 'TOPIC: Creative enterprise, copyright and digital arts awareness

Meaning: Creative enterprise is earning income from creative products and services — art, design, music, performance and crafts. Copyright is the legal right of a creator to control copying and use of their original work.

Building a creative product:
1. Start from a customer need: who will buy this poster, bead item, woven panel or performance, and what problem or joy does it serve?
2. Branding is the identity of a product — name, logo (simple symbol/lettering), colours and packaging — repeated consistently so buyers recognise it.
3. Quality control: check every item for neat finishing, correct size and honest description; one poor item damages the brand.
4. Sell through school exhibitions, local shops, markets and (adult-supervised) online platforms; keep records of stock, sales and customer feedback.

Costing and pricing (stepped up):
1. Total cost = materials + transport share + packaging + time value (add a tool/equipment share where school tools are hired or worn out); price = total cost + profit.
2. Example: materials ₦2,500 + transport ₦400 + packaging ₦300 + time ₦1,000 = cost ₦4,200; selling at ₦5,500 gives ₦1,300 profit. [Teaching example only — check current local prices.]
3. Bulk buying materials and making items in batches lowers cost per item; waste and unsold stock raise it.
4. A simple record book (date, item, cost, price, profit) and separating business money from personal money prove whether the enterprise truly profits.

Copyright and digital arts safety:
1. Copyright protects original artwork, songs, scripts and designs; copying to sell, or passing off another''s work as yours, is plagiarism/theft.
2. Permission or a licence is needed to use another creator''s work commercially; crediting the creator is polite but does not replace permission.
3. Digital art tools (drawing apps, photo/video editors, music software) extend traditional skills; the design principles remain the same.
4. Online safety: never publish full name, school, address, photographs of classmates or location; use only school-approved accounts with adult supervision, and report uncomfortable contact to a trusted adult.

**Labelled diagram (draw and label):** A labelled mock product card: LOGO, product NAME, PACKAGING with colours, PRICE card, and a costing strip below: MATERIALS + TRANSPORT + PACKAGING + TIME = COST; PRICE − COST = PROFIT. A copyright symbol © with creator name and year is marked on the artwork corner.

| Term | Meaning | Example |
|---|---|---|
| Brand | Recognisable product identity | Name + logo + colours |
| Logo | Simple symbol/lettering | Leaf in a circle |
| Copyright | Creator''s right over original work | © Artist name, year |
| Plagiarism | Passing off another''s work as yours | Selling a copied painting |
| Profit | Price minus total cost | ₦5,500 − ₦4,200 = ₦1,300 |

Summary: Creative enterprise matches product to customer, brands it consistently, costs every input before pricing, respects copyright, and uses digital tools only with adult-supervised online safety.

Practice:
1. Materials ₦3,000, transport ₦500, packaging ₦500, time ₦1,000. Total cost? Profit at ₦6,500?
2. What is branding?
3. Why does crediting a creator not replace permission?
4. State two online-safety rules for young artists.

Answers:
1. Cost ₦5,000; profit ₦1,500 (teaching example).
2. The recognisable identity of a product — name, logo, colours, packaging used consistently.
3. Copyright gives the creator control over use; credit does not grant the right to copy/sell.
4. Any two: no personal/school/location details, no classmates'' photos, school-approved supervised accounts only, report uncomfortable contact.'),
(10, 'Revision: showcase and performance', '["10", "Revision: showcase and performance", "Revise and demonstrate the term''s sculpture, design, music, dance and drama learning", "Class showcase; performances; written revision", "All term work, instruments, scripts, labels"]'::jsonb, '- **Week 10 — Revision: showcase and performance:** Revision of Weeks 1–9. No new topic. Activities: Showcase, performances, written revision. Resources: All term work and equipment.', 'TOPIC: Revision: showcase and performance

Meaning: Revision is revisiting learnt work to fix it firmly in memory and improve performance before assessment. In CCA, revision is practical: show the work, perform the pieces and explain the ideas.

Visual arts revision:
1. Sculpture: in the round vs relief, additive methods, scored clay joins, papier-mâché layers over an armature, assemblage.
2. Graphic design: lettering, serif/sans-serif, hierarchy, alignment, contrast, margins, poster questions (who/what/where/when).
3. Collage/mosaic/mixed media and fibre crafts: overlap and depth, tesserae, texture contrast, warp/weft, bead patterns, running/back stitch.
4. African/contemporary art: kente/adinkra, tingatinga, rock painting, tilework, contemporary media, describe–analyse–interpret–judge.

Performing arts and enterprise revision:
1. Music: major scale, intervals (third/fifth/octave), 4/4 and 3/4, motif, call-and-response, polyrhythm, highlife/juju/afrobeat awareness.
2. Dance-drama: beginning–development–climax–ending, motif development, unison/canon, formations, mime, no lifts.
3. Drama: script structure, dialogue, stage directions, blocking, characterisation, production roles and safety.
4. Enterprise: branding, costing/pricing with teaching-example prices checked locally, copyright vs plagiarism, digital safety.

Assessment readiness:
1. Practical marks reward skill, creativity, neatness, effort and explanation — unfinished, unlabelled or unsafe work loses marks it could have earned.
2. Written revision: practise definitions, labelled diagrams (sculpture types, poster layout, loom, scale ladder, stage plan) and matching traditions to regions/materials.
3. Bring required materials, arrive ready, follow tool/needle/stage safety without reminder, and support classmates'' performances with attention and applause.
4. After assessment, note one strength and one target for next term in the portfolio.

**Labelled diagram (draw and label):** A labelled revision wall chart with nine boxes, one per week (Sculpture, Graphic Design, Mixed Media, Fibre Crafts, African/Contemporary Art, Music, Dance-Drama, Drama Production, Enterprise), each with its key diagram thumbnail and three keywords; a tick column for ''revised'' and ''shown/performed''.

| Strand | Weeks | Show it by |
|---|---|---|
| Visual arts | 1–5 | Sculpture, poster, collage, fibre item, critical writing |
| Music | 6 | Scale/intervals, composed piece |
| Dance | 7 | Dance-drama in formation |
| Drama | 8 | Scripted production |
| Enterprise | 9 | Branded, costed product card |

Summary: Week 10 revises Weeks 1–9 through showcase, performance and written practice. No new topic is introduced.

Practice:
1. Distinguish relief sculpture from sculpture in the round, and warp from weft.
2. Draw and label a poster layout showing hierarchy and margins.
3. Match: adinkra, tingatinga, canon, blocking to symbol/painting/dance/drama.
4. Materials ₦2,000, transport ₦300, time ₦700. Cost? Profit at ₦4,000?

Answers:
1. Relief is raised from a flat background, in-the-round stands free; warp is lengthwise/taut, weft crosses it.
2. Heading largest first, image, sub-heading, details, margins all round, clear reading order.
3. Adinkra — symbol; tingatinga — painting; canon — dance; blocking — drama.
4. Cost ₦3,000; profit ₦1,000 (teaching example).')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'yoruba-language', 'Yoruba Language', 'yoruba', 4, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS Yoruba curriculum in this run; re-check against the official document and the school''s approved textbook before printing. Do not label this sequence \"NERDC JSS2 Second Term\" until seen.\n> 2. All Yoruba spelling, tone marks (à, á) and underdots (ẹ, ọ, ṣ) must be vetted by a competent Yoruba teacher before printing. Tone marks change meaning; a missing mark is an error, not a style choice.\n> 3. Grammar terminology (olùṣe, àfikún, ọ̀rọ̀ àpèjúwe, ọ̀rọ̀ ìsopọ̀, ọ̀rọ̀ ìdàkejì/alátàkò, ìfiwéra, ìfọkànsínú for inference, ìkọ̀sílẹ̀ for negation) varies between textbooks — confirm the approved textbook''s terms and use them consistently; descriptive English is given beside each term so meaning survives a term change.\n> 4. Negation forms (mi ò / n kò; kò ní) and habitual máa ń spelling vary by textbook/house style — teach the approved textbook''s forms only.\n> 5. Proverbs, folktale and èèwọ̀ (taboo) examples are common oral forms in short form; vet local wording/variants — oral forms vary by town and family.\n> 6. Life-cycle ceremonies (naming, marriage, burial) are taught descriptively; practice varies by family, town and faith. Participation is a family/faith decision — never require it.\n> 7. Confirm periods per week, composition length and whether Yoruba is examined internally/BECE-track in this school."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Àkàyé ìjìnlẹ̀ (Deep comprehension)', '["1", "Àkàyé ìjìnlẹ̀ (Deep comprehension)", "Infer with evidence; state writer''s purpose; synonyms/antonyms in context", "Evidence hunting; summary with limit", "Reader, passage chart"]'::jsonb, '- **Week 1 — Àkàyé ìjìnlẹ̀:** Main idea vs detail, inference + evidence, writer''s purpose/feeling, synonym/antonym in context, summary to a word limit. Activities: evidence hunting, timed summary.', 'TOPIC: Àkàyé ìjìnlẹ̀

Meaning: Àkàyé ìjìnlẹ̀ ni kíkà pẹ̀lú òye jíjinlẹ̀: kì í ṣe ìdáhùn tààrà nìkan, bí kò ṣe ìfọkànsínú pẹ̀lú ẹ̀rí, èrò olùkọ̀wé, àti ìtumọ̀ ọ̀rọ̀ bí a ṣe lò ó. Deep comprehension goes beyond direct answers: inference supported by evidence, the writer''s purpose, and word meaning in context. (JSS1 taught literal/inference/vocabulary basics; JSS2 requires evidence and judgement.)

Èrò kókó àti àlàyé (Main idea and detail):
1. Èrò kókó ni ohun tí àyọkà ń sọ nípa rẹ̀ ní àpapọ̀; àlàyé ni àpẹẹrẹ tàbí ẹ̀rí tó ṣe àtìlẹ́yìn fún un. Main idea is what the passage is about as a whole; details support it.
2. Gbogbo ìpínrọ̀ ní èrò kókó tirẹ̀; gbólóhùn àkọ́kọ́ sábà máa ń fi hàn. Each paragraph has its own main idea, often in its first sentence.
3. Àkọlé tó dára gbọ́dọ̀ bo gbogbo àyọkà, kì í ṣe ìpínrọ̀ kan ṣoṣo. A good title covers the whole passage, not one paragraph.

Ìfọkànsínú pẹ̀lú ẹ̀rí (Inference with evidence):
1. Sọ ìfọkànsínú rẹ, kí o sì tọ́ka sí ọ̀rọ̀ tàbí ìṣe tó fi hàn. State your inference, then point to the words/actions that show it. Inference without evidence is guesswork.
2. Ìmọ̀lára olùkọ̀wé: ṣé ó ń yìn, ń báwí, tàbí ń ṣàlàyé lásán? Writer''s feeling/purpose: praising, criticising, or simply explaining? Look at word choice.
3. Èrò olùkọ̀wé (purpose): láti kọ́ni, láti yí èrò padà, tàbí láti dárayá. To teach, to persuade, or to entertain.

Ọ̀rọ̀ ìtumọ̀ kan náà àti ọ̀rọ̀ ìdàkejì (Synonyms and antonyms) [vet terms]:
1. Ọ̀rọ̀ ìtumọ̀ kan náà (synonym): sọ / wí (say); ńlá / tóbi (big). Near-synonyms are not always interchangeable — context decides.
2. Ọ̀rọ̀ ìdàkejì (antonym): gígùn / kúkúrú (long/short); ńlá / kékeré (big/small); ìmọ́lẹ̀ / òkùnkùn (light/darkness); òtítọ́ / irọ́ (truth/lie).
3. Nínú ìdánwò, ìtumọ̀ ọ̀rọ̀ ni bí a ṣe lò ó nínú àyọkà náà. In examinations, give the meaning as used in that passage.

Àpẹẹrẹ àyọkà (Example passage):
1. "Nígbà tí ilé ìkàwé ilé-ìwé wa ṣí, àwọn akẹ́kọ̀ọ́ kàn ń ṣeré lásán. Ṣùgbọ́n Bísí máa ń wá ní gbogbo ọjọ́, ó máa ń kà ìwé, ó sì máa ń kọ ohun tí ó kọ́ sílẹ̀. Ní ìparí ìdá, ó gba àmì tó ga jùlọ nínú èdè Yorùbá." (When our school library opened, some students only played. But Bisi came daily, read, and wrote down what she learnt. At term''s end she got the highest mark in Yoruba.)
2. Inference + evidence: Bísí jẹ́ akẹ́kọ̀ọ́ tó jẹ́ akíkanjú — ẹ̀rí: ó máa ń wá ní gbogbo ọjọ́, ó sì máa ń kọ ohun tí ó kọ́ sílẹ̀. (She is diligent — evidence: daily attendance and note-taking.)
3. Purpose: láti kọ́ wa pé ìkàwé déédéé ń mú àṣeyọrí wá. To teach that regular reading brings success.

Òfin àkótán ìjìnlẹ̀ (Summary to a limit):
1. Àkótán JSS2 ní òpin ọ̀rọ̀ (bíi ọ̀rọ̀ 50); ka ọ̀rọ̀ rẹ, má ṣe kọjá òpin. Count your words; do not exceed the limit.
2. Kókó nìkan, ní ọ̀rọ̀ ara ẹni, láìsí àpẹẹrẹ tàbí èrò ara ẹni. Main points only, own words, no examples/opinions (JSS1 rule, now enforced by word limit).

| Ìbéèrè | Ohun tí a ń wá |
|---|---|
| Èrò kókó | Àyọkà ní àpapọ̀ |
| Ìfọkànsínú | Ìrònú + ẹ̀rí láti inú àyọkà |
| Èrò olùkọ̀wé | Kọ́ni / yí èrò padà / dárayá |
| Ọ̀rọ̀ ìdàkejì | Ọ̀rọ̀ tó lòdì sí i |

Summary: Deep comprehension = main idea, inference with quoted evidence, writer''s purpose, and synonyms/antonyms in context. Summaries obey a word limit.

Practice:
1. From the Bisi passage: give the main idea in one sentence.
2. Is Bisi diligent? Answer with evidence from the passage.
3. What is the writer''s purpose in the passage?
4. Give an antonym for each: gígùn, ìmọ́lẹ̀, òtítọ́.
5. Summarise the Bisi passage in not more than 25 words.

Answers:
1. Example: Regular reading in the library brought Bisi the highest Yoruba mark. (Accept any sentence covering reading + success.)
2. Yes — she came every day, read, and wrote down what she learnt.
3. To teach/persuade: regular reading brings success.
4. Kúkúrú; òkùnkùn; irọ́.
5. Example (under 25 words): "Bisi read daily in the school library and noted what she learnt, so she earned the highest Yoruba mark at term''s end." Count and accept within limit.'),
(2, 'Ìhun gbólóhùn (Sentence structure)', '["2", "Ìhun gbólóhùn (Sentence structure)", "Identify olùṣe–ìṣe–àfikún; use serial verbs", "Sentence analysis", "Sentence strips"]'::jsonb, '- **Week 2 — Ìhun gbólóhùn:** Olùṣe (subject), ọ̀rọ̀ ìṣe (verb), àfikún (object/complement), adverbials of time/place, serial verbs (mú…wá, sáré lọ). Activities: sentence analysis.', 'TOPIC: Ìhun gbólóhùn

Meaning: Ìhun gbólóhùn ni bí ọ̀rọ̀ ṣe tò sí gbólóhùn tó ní ìtumọ̀. Sentence structure is how words are arranged to make meaning. Core parts: olùṣe (subject — who/what does it), ọ̀rọ̀ ìṣe (verb — the action), àfikún (object/complement — who/what receives it). [Vet terms.]

Ẹ̀yà gbólóhùn (Parts of the sentence):
1. Olùṣe: "Àwọn akẹ́kọ̀ọ́ kà ìwé náà." Olùṣe = àwọn akẹ́kọ̀ọ́; ìṣe = kà; àfikún = ìwé náà. (The students read the book.)
2. Olùkọ́ kọ ọ̀rọ̀ sí ara pátákó. (The teacher wrote words on the board.) Olùṣe = olùkọ́; ìṣe = kọ; àfikún = ọ̀rọ̀.
3. Gbólóhùn kan lè má ní àfikún: "Ọmọ náà sùn." (The child slept.) Sùn needs no object.
4. Àfikún ibi/àkókò (adverbials): "Mo lọ sí ọjà lánàá." Sí ọjà = ibi (place); lánàá = àkókò (time). Adverbials add where/when/how.

Ọ̀rọ̀ ìṣe méjì tàbí jù bẹ́ẹ̀ lọ (Serial verbs):
1. Yorùbá máa ń lo ọ̀rọ̀ ìṣe méjì nínú gbólóhùn kan láìsí "àti": "Ó mú ìwé wá." (He/she brought the book — mú + wá.) "Ó sáré lọ sí ọjà." (He/she ran to the market — sáré + lọ.)
2. "Ó fi ọ̀bẹ gé ẹran." (He/she cut meat with a knife — fi shows instrument.) [Vet example spelling.]
3. Ìṣe àkọ́kọ́ sábà máa ń ṣàlàyé bí ìṣe kejì ṣe ṣẹlẹ̀. The first verb often explains how the second happens.

Ìbéèrè ìṣàyẹ̀wò (Analysing a sentence):
1. Béèrè: ta ni ó ṣe é? (olùṣe) Kí ni ó ṣe? (ìṣe) Kí/tani ìṣe náà kàn? (àfikún) Níbo/nígbà wo? (àfikún ibi/àkókò)
2. Ìtòlẹ́sẹẹsẹ ọ̀rọ̀ ṣe pàtàkì: "Ajá bù ọmọ jẹ" yàtọ̀ sí "Ọmọ bù ajá jẹ." Word order changes who does what to whom. [Vet example.]

| Ẹ̀yà | Ìbéèrè | Àpẹẹrẹ |
|---|---|---|
| Olùṣe | Ta ni? | Àwọn akẹ́kọ̀ọ́ |
| Ọ̀rọ̀ ìṣe | Kí ni ó ṣe? | kà |
| Àfikún | Kí ni ìṣe náà kàn? | ìwé náà |
| Ibi/àkókò | Níbo/nígbà wo? | sí ọjà / lánàá |

Summary: A Yoruba sentence is built olùṣe + ọ̀rọ̀ ìṣe + àfikún, with place/time adverbials added. Serial verbs (mú…wá, sáré lọ, fi…gé) pack two actions into one sentence without "àti".

Practice:
1. Analyse: "Olùkọ́ kọ ọ̀rọ̀ sí ara pátákó." Name olùṣe, ìṣe, àfikún.
2. Which sentence has no object? A. Mo ra ìwé. B. Ọmọ náà sùn. C. Ó kà ìwé.
3. Underline the serial verbs: "Ó mú ìwé wá sí ilé."
4. Add a place and a time adverbial to: "A ṣeré."
5. Why does word order matter? Give the lesson from the notes in your own words.

Answers:
1. Olùṣe = olùkọ́; ìṣe = kọ; àfikún = ọ̀rọ̀ (sí ara pátákó = place).
2. B — sùn takes no object.
3. Mú … wá.
4. Example: "A ṣeré ní pápá lánàá." Accept any place + time.
5. Order shows who acts and who/what is acted on; swapping subject/object reverses the meaning.'),
(3, 'Ọ̀rọ̀ àpèjúwe àti ìfiwéra (Qualifiers & comparison)', '["3", "Ọ̀rọ̀ àpèjúwe àti ìfiwéra (Qualifiers & comparison)", "Place qualifiers correctly; compare with ju…lọ / jùlọ", "Describing; comparing", "Picture cards"]'::jsonb, '- **Week 3 — Àpèjúwe àti ìfiwéra:** Qualifier after noun, colour/size/quality words, ju…lọ comparison, jùlọ superlative, manner words. Activities: describing, comparing.', 'TOPIC: Ọ̀rọ̀ àpèjúwe àti ìfiwéra

Meaning: Ọ̀rọ̀ àpèjúwe ni ọ̀rọ̀ tó ń ṣàpèjúwe orúkọ — bíi ńlá, kékeré, rere, pupa, tuntun. A qualifier (describing word) describes a noun. Ìfiwéra (comparison) fi ohun méjì wéra. [Vet terms.]

Ìpò ọ̀rọ̀ àpèjúwe (Position):
1. Nínú èdè Yorùbá, ọ̀rọ̀ àpèjúwe sábà máa ń tẹ̀lé orúkọ: ilé ńlá (big house), ọmọ rere (good child), aṣọ pupa (red cloth), ìwé tuntun (new book). Qualifier follows the noun — opposite order to English.
2. Oríṣiríṣi: ìwọ̀n (ńlá/kékeré), gígùn (gígùn/kúkúrú), àwọ̀ (pupa/funfun/dúdú), ìwà (rere/burúkú), ọjọ́-orí (tuntun/àgbà). Size, length, colour, character, age.
3. Àpèjúwe méjì lè wà papọ̀: "ilé ńlá tuntun" (big new house). Do not pile up too many.

Ìfiwéra (Comparison):
1. Ju…lọ: "Ó ga ju mi lọ." (He/she is taller than me.) "Ìwé yìí wúwo ju ìyẹn lọ." (This book is heavier than that one.)
2. Jùlọ (most/superlative): "Ìwé yìí dára jùlọ." (This book is the best.) "Òun ni ó ga jùlọ nínú kíláàsì." (He/she is the tallest in the class.)
3. Dọ́gba (equal): "Ó ga tó mi." / "A dọ́gba ní gíga." (As tall as / equal in height.) [Vet forms.]

Ọ̀rọ̀ bí ìṣe ṣe ṣẹlẹ̀ (Manner words):
1. Kíákíá (quickly), pẹ̀lẹ́pẹ̀lẹ́ (gently/carefully), pẹ̀lú ìṣọ́ra (carefully), gidigidi (very much). "Ó sáré kíákíá." (He/she ran quickly.)
2. "Púpọ̀" ń fi bí ohun ṣe pọ̀ tó hàn: "Ó dára púpọ̀." (It is very good.)

| Ìfiwéra | Àmì | Àpẹẹrẹ |
|---|---|---|
| Ju…lọ | than | Ó ga ju mi lọ |
| Jùlọ | most/-est | Ó ga jùlọ |
| Dọ́gba/tó | as…as | Ó ga tó mi |

Summary: Qualifiers follow the noun (ilé ńlá, aṣọ pupa). Compare with ju…lọ, superlative with jùlọ, equality with dọ́gba/tó. Manner words (kíákíá, pẹ̀lẹ́pẹ̀lẹ́) describe how an action is done.

Practice:
1. Correct the order: "ńlá ilé" and "pupa aṣọ".
2. Translate: "a good child", "a new book".
3. Compare: Bísí is taller than Táyọ̀. Write it in Yoruba.
4. Write the superlative: "This cloth is the best."
5. Add a manner word: "Ó rìn ___." (gently)

Answers:
1. Ilé ńlá; aṣọ pupa.
2. Ọmọ rere; ìwé tuntun.
3. "Bísí ga ju Táyọ̀ lọ."
4. "Aṣọ yìí dára jùlọ."
5. "Ó rìn pẹ̀lẹ́pẹ̀lẹ́." (Accept pẹ̀lú ìṣọ́ra.)'),
(4, 'Ọ̀rọ̀ ìsopọ̀ (Conjunctions, complex sentences)', '["4", "Ọ̀rọ̀ ìsopọ̀ (Conjunctions, complex sentences)", "Join clauses with àti/ṣùgbọ́n/nítorí/bí/nígbà tí", "Clause joining", "Sentence strips"]'::jsonb, '- **Week 4 — Ọ̀rọ̀ ìsopọ̀:** Àti, ṣùgbọ́n, tàbí, nítorí pé, bí ó tilẹ̀ jẹ́ pé, nígbà tí, kí; simple vs joined sentences. Activities: clause joining.', 'TOPIC: Ọ̀rọ̀ ìsopọ̀

Meaning: Ọ̀rọ̀ ìsopọ̀ ni ọ̀rọ̀ tó ń so ọ̀rọ̀, gbólóhùn tàbí èrò méjì pọ̀. A conjunction joins words, clauses or ideas. It turns short choppy sentences into clear joined sentences. [Vet term.]

Ọ̀rọ̀ ìsopọ̀ pàtàkì (Main conjunctions):
1. Àti (and): "Mo ra ìwé àti ìkọ̀wé." (I bought a book and a pen.)
2. Ṣùgbọ́n (but): "Ó fẹ́ lọ, ṣùgbọ́n òjò ń rọ̀." (He/she wants to go, but rain is falling.)
3. Tàbí (or): "Ṣé o fẹ́ ìwé tàbí ìkọ̀wé?" (Do you want a book or a pen?)
4. Nítorí pé (because): "Mo dúró ní ilé nítorí pé ara mi kò yá." (I stayed home because I was unwell.)
5. Nígbà tí (when): "Nígbà tí òjò dákẹ́, a jáde." (When the rain stopped, we went out.)
6. Bí ó tilẹ̀ jẹ́ pé (although): "Bí ó tilẹ̀ jẹ́ pé ó rẹ̀ ẹ́, ó parí iṣẹ́ náà." (Although he/she was tired, he/she finished the work.)
7. Kí (so that/in order to): "Ó kàwé kí ó lè yé e." (He/she read so that he/she could understand.) [Vet example.]

Gbólóhùn àpapọ̀ (Joined/complex sentences):
1. Gbólóhùn kékeré méjì di ọ̀kan pẹ̀lú ọ̀rọ̀ ìsopọ̀ tó yẹ; ìtumọ̀ gbọ́dọ̀ ṣe kedere. Choose the conjunction that matches the relationship: addition (àti), contrast (ṣùgbọ́n), choice (tàbí), reason (nítorí pé), time (nígbà tí).
2. Àmì ìdádúró díẹ̀ (comma) sábà máa ń ṣáájú ṣùgbọ́n. A comma often comes before ṣùgbọ́n.
3. Má ṣe lo "àti" ní gbogbo ìgbà; yí ọ̀rọ̀ ìsopọ̀ padà kí ìkọ̀wé rẹ lè dára. Do not join everything with "and".

| Ọ̀rọ̀ ìsopọ̀ | Ìtumọ̀ | Ìbáṣepọ̀ |
|---|---|---|
| Àti | and | Àfikún |
| Ṣùgbọ́n | but | Ìdàkejì |
| Tàbí | or | Àṣàyàn |
| Nítorí pé | because | Ìdí |
| Nígbà tí | when | Àkókò |
| Bí ó tilẹ̀ jẹ́ pé | although | Ìdàkejì |

Summary: Àti adds, ṣùgbọ́n contrasts, tàbí offers choice, nítorí pé gives reason, nígbà tí gives time, bí ó tilẹ̀ jẹ́ pé concedes. The right conjunction makes the relationship clear.

Practice:
1. Join with ṣùgbọ́n: "Ó fẹ́ ṣeré. Òjò ń rọ̀."
2. Join with nítorí pé: "Mo yọ̀. Mo gba àmì tó dára."
3. Which conjunction shows choice? Write a sentence with it.
4. Join with nígbà tí: "Olùkọ́ wọlé. Àwọn akẹ́kọ̀ọ́ dákẹ́."
5. Why is joining every sentence with àti weak writing?

Answers:
1. "Ó fẹ́ ṣeré, ṣùgbọ́n òjò ń rọ̀."
2. "Mo yọ̀ nítorí pé mo gba àmì tó dára."
3. Tàbí. Example: "Ṣé o fẹ́ omi tàbí oúnjẹ?"
4. "Nígbà tí olùkọ́ wọlé, àwọn akẹ́kọ̀ọ́ dákẹ́."
5. It hides relationships (reason/contrast/time) and makes writing monotonous/unclear.'),
(5, 'Àkókò ìṣe àti ìkọ̀sílẹ̀ (Aspect & negation)', '["5", "Àkókò ìṣe àti ìkọ̀sílẹ̀ (Aspect & negation)", "Use máa ń / ṣì ń; negate by person correctly", "Sentence changing", "Sentence strips"]'::jsonb, '- **Week 5 — Àkókò àti ìkọ̀sílẹ̀:** Máa ń habitual, ṣì ń still, ti parí completed; negation mi ò/n kò, kò ní future, má imperative. Activities: sentence changing.', 'TOPIC: Àkókò ìṣe àti ìkọ̀sílẹ̀

Meaning: JSS1 taught ti (completed), ń (ongoing), yóò (future). JSS2 adds máa ń (habitual — regularly does), ṣì ń (still doing), and ìkọ̀sílẹ̀ (negation — saying "not") for each person. [Vet all negation spellings against approved textbook.]

Àkókò àfikún (More aspect):
1. Máa ń (habitual): "Mo máa ń lọ sí ọjà ní ọjọ́ Àbámẹ́ta." (I usually go to market on Saturdays.) "Bísí máa ń kà ìwé ní gbogbo ọjọ́." (Bisi reads every day.)
2. Ṣì ń (still): "Ó ṣì ń sùn." (He/she is still sleeping.) "Àwọn akẹ́kọ̀ọ́ ṣì ń kọ iṣẹ́ ilé." (The students are still doing homework.)
3. Ti parí (already finished): "Mo ti parí iṣẹ́ náà." (I have finished the work.) Ti + verb shows completion (JSS1), parí stresses finishing.

Ìkọ̀sílẹ̀ (Negation) [teach approved forms only]:
1. Ìkọjá/ìsinsìnyí: "Mi ò lọ" / "N kò lọ" (I did/do not go); "O ò lọ" (you); "Òun kò lọ" (he/she); "A ò lọ" (we); "Ẹ ò lọ" (you, plural/respectful); "Wọ́n kò lọ" (they). Pattern varies by person — learn the textbook table.
2. Ọjọ́ iwájú: "Mi ò ní lọ lọ́la" / "N kò ní lọ lọ́la." (I will not go tomorrow.) Kò ní + verb negates the future.
3. Àṣẹ ìkọ̀sílẹ̀ (negative command): "Má lọ!" (Do not go! — singular/familiar); "Ẹ má lọ!" (respectful/plural).
4. "Kì í ṣe" (is not, JSS1): "Òun kì í ṣe olùkọ́." Keep it for identity, not for actions.

| Ẹni | Ìkọ̀sílẹ̀ (lọ) | Ìtumọ̀ |
|---|---|---|
| Èmi | Mi ò lọ / N kò lọ | I do/did not go |
| Ìwọ | O ò lọ | You do/did not go |
| Òun | Òun kò lọ | He/she does/did not go |
| Àwa | A ò lọ | We do/did not go |
| Ẹ̀yin | Ẹ ò lọ | You (pl./resp.) do/did not go |
| Àwọn | Wọ́n kò lọ | They do/did not go |

Summary: Máa ń = regularly, ṣì ń = still, ti parí = already finished. Negation changes by person (mi ò/n kò, o ò, kò, a ò, ẹ ò, wọ́n kò), future uses kò ní, negative command uses má.

Practice:
1. Translate: "I usually read every day."
2. Translate: "He/she is still sleeping."
3. Negate: "Wọ́n lọ sí ọjà."
4. Negate the future: "Mo yóò lọ lọ́la."
5. Write "Do not go!" respectfully to an elder.

Answers:
1. "Mo máa ń kà ìwé ní gbogbo ọjọ́."
2. "Ó ṣì ń sùn."
3. "Wọ́n kò lọ sí ọjà."
4. "Mi ò ní lọ lọ́la" / "N kò ní lọ lọ́la" (approved textbook form).
5. "Ẹ má lọ!"'),
(6, 'Àròkọ àríyànjiyàn (Argumentative composition)', '["6", "Àròkọ àríyànjiyàn (Argumentative composition)", "Argue a position with points, counterpoint, conclusion", "Debate points; guided writing", "Point cards"]'::jsonb, '- **Week 6 — Àròkọ àríyànjiyàn:** Position, ordered points with examples, answering the other side, conclusion; 200–250 words. Activities: point building, drafting.', 'TOPIC: Àròkọ àríyànjiyàn

Meaning: Àròkọ àríyànjiyàn ni ìkọ̀wé tí o fi ń gbèjà èrò kan pẹ̀lú ìdí àti àpẹẹrẹ, kí o sì dáhùn èrò òdìkejì. Argumentative composition defends a position with reasons and examples, and answers the other side. (JSS1: narrative/descriptive. JSS2: argue.)

Ètò (Structure):
1. Ìbẹ̀rẹ̀: sọ kókó àti ìpinnu rẹ kedere. Opening: state the topic and your position clearly. Example topic: "Ìkàwé dára ju eré orí ẹ̀rọ lọ fún akẹ́kọ̀ọ́." (Reading is better than phone games for a student.)
2. Ara: ìpínrọ̀ kan, ìdí kan, pẹ̀lú àpẹẹrẹ. Body: one paragraph per reason, with an example/evidence for each.
3. Èrò òdìkejì: sọ ohun tí ẹlòmíràn lè sọ, kí o sì dáhùn rẹ̀ pẹ̀lú ọ̀wọ̀. Counterpoint: state the other side fairly, then answer it respectfully — never insult.
4. Ìparí: tún ìpinnu rẹ sọ ní ọ̀nà mìíràn, kí o sì parí pẹ̀lú ìmọ̀ràn. Conclusion: restate position in new words; end with advice/hope.

Èdè àríyànjiyàn (Argument language):
1. Ní èrò mi… (In my opinion…); Lákọ̀ọ́kọ́… (Firstly…); Jù bẹ́ẹ̀ lọ… (Moreover…); Ṣùgbọ́n… (But…); Nítorí náà… (Therefore…); Ní ìparí… (Finally/In conclusion…).
2. Lo ọ̀rọ̀ ìsopọ̀ Week 4 (nítorí pé, bí ó tilẹ̀ jẹ́ pé) láti so ìdí pọ̀. Use Week 4 conjunctions to link reasons.
3. Ìdí láìsí àpẹẹrẹ kò lágbára. A reason without an example is weak.

Ètò ìkọ̀wé (Writing plan):
1. Ṣètò ìdí mẹ́ta sí mẹ́rin ṣáájú; tò wọ́n láti èyí tó lágbára jùlọ. Plan 3–4 reasons, strongest last or first as taught.
2. Kọ, lẹ́yìn náà ṣàyẹ̀wò: àmì ohùn, àmì ìsàlẹ̀, ọ̀rọ̀ ìsopọ̀, ìpínrọ̀. Draft, then check tones/underdots/conjunctions/paragraphs.
3. Gígùn tó yẹ ní JSS2: ìpínrọ̀ mẹ́rin sí márùn-ún, ọ̀rọ̀ 200–250. [Confirm school standard.]

| Ẹ̀yà | Iṣẹ́ rẹ̀ |
|---|---|
| Ìbẹ̀rẹ̀ | Kókó + ìpinnu |
| Ara | Ìdí + àpẹẹrẹ (ìpínrọ̀ kọ̀ọ̀kan) |
| Èrò òdìkejì | Ẹ̀gbẹ́ kejì + ìdáhùn ọ̀wọ̀ |
| Ìparí | Ìpinnu padà + ìmọ̀ràn |

Summary: Argument = clear position, reasons with examples in separate paragraphs, fair counterpoint answered respectfully, conclusion restating the position. Link with nítorí pé / ṣùgbọ́n / nítorí náà.

Practice:
1. Name the four parts of an argumentative composition.
2. Give two argument linkers in Yoruba with meanings.
3. Write an opening sentence taking a position on: "Eré ìdárayá ṣe pàtàkì ní ilé-ìwé." (Sports are important in school.)
4. Why answer the other side instead of ignoring it?
5. Give one reason + example for reading being better than phone games.

Answers:
1. Ìbẹ̀rẹ̀, ara (ìdí+àpẹẹrẹ), èrò òdìkejì+ìdáhùn, ìparí.
2. Example: nítorí náà (therefore); jù bẹ́ẹ̀ lọ (moreover). Accept any two from notes.
3. Example: "Ní èrò mi, eré ìdárayá ṣe pàtàkì gidigidi ní ilé-ìwé nítorí pé ó ń mú ara le." Accept clear position.
4. It shows fairness and strengthens your case; ignoring it leaves a weakness unanswered.
5. Example: Reading builds vocabulary — Bisi read daily and topped Yoruba (Week 1). Accept reason+example.'),
(7, 'Lẹ́tà ìbéèrè ààyè (Application letter)', '["7", "Lẹ́tà ìbéèrè ààyè (Application letter)", "Write a formal application with evidence of fitness", "Layout; drafting", "Letter frames"]'::jsonb, '- **Week 7 — Lẹ́tà ìbéèrè ààyè:** Two addresses, subject heading, fitness evidence, respectful closing; application vs JSS1 request letter. Activities: drafting.', 'TOPIC: Lẹ́tà ìbéèrè ààyè

Meaning: Lẹ́tà ìbéèrè ààyè ni lẹ́tà ọ̀wọ̀ tí a fi ń béèrè fún ààyè, ipò tàbí ìrànlọ́wọ́ ní ọ̀nà ìjọba/ilé-ìwé. An application letter formally applies for a place, post or help. It steps up from JSS1 request letter: you must prove you are fit, not only ask politely. [Vet terminology/layout against approved textbook.]

Ẹ̀yà lẹ́tà (Parts — as JSS1 formal, now with fitness evidence):
1. Àdírẹ́sì rẹ àti ọjọ́ lókè ọ̀tún; àdírẹ́sì ẹni tí o ń kọ sí lósì. Your address/date top right; receiver''s address left.
2. Ìkíni ọ̀wọ̀: "Olùkọ́ Àgbà," / "Ẹ̀yin Ọ̀gá,". Respectful greeting.
3. Kókó lẹ́tà (subject heading), bíi: "ÌBÉÈRÈ FÚN ÀÀYÈ NÍNÚ ẸGBẸ́ ÌKÀWÉ" (Application for a place in the Reading Club). Short, clear, underlined/capitalised as taught.
4. Ara ìpínrọ̀ mẹ́ta: (a) ohun tí o ń béèrè; (b) ìdí tí o fi yẹ — ìmọ̀, ìwà, àṣeyọrí rẹ pẹ̀lú àpẹẹrẹ; (c) ìdúpẹ́ àti ìpinnu láti ṣiṣẹ́ dáadáa. Body: what you apply for; why you are fit (evidence); thanks and promise.
5. Ìparí ọ̀wọ̀: "Èmi ni ti yín ní ìtẹríba," + orúkọ àti ìfọwọ́sí. Respectful closing, name, signature. [Vet closing formula.]

Èdè ìbéèrè ààyè (Application language):
1. "Mo ń kọ lẹ́tà yìí láti béèrè fún…" (I write to apply for…)
2. "Mo yẹ fún ààyè yìí nítorí pé…" (I am fit for this place because…) + evidence, not boasting without proof.
3. "Mo dúpẹ́ lọ́wọ́ yín fún àkókò yín." (Thank you for your time.)
4. Má ṣe parọ́ nípa àmì tàbí ìwà rẹ; òtítọ́ ni ìpìlẹ̀ ìbéèrè ààyè. Never lie about marks/character in an application.

| Lẹ́tà ìbéèrè (JSS1) | Lẹ́tà ìbéèrè ààyè (JSS2) |
|---|---|
| Béèrè ohun kan (ìwé, ìyọ̀ọ̀da) | Béèrè fún ààyè/ipò |
| Ìdí ìbéèrè | Ẹ̀rí ìyẹ (fitness evidence) |
| Ọ̀wọ̀ | Ọ̀wọ̀ + òtítọ́ nípa ara ẹni |

Summary: An application letter = formal layout + subject heading + what you want + evidence you are fit + thanks/promise. Truthfulness about yourself is compulsory.

Practice:
1. How is an application letter different from a JSS1 request letter?
2. Write a subject heading for applying to join the school football team/club.
3. Write the opening sentence of an application in Yoruba.
4. Give two kinds of fitness evidence you could state.
5. Why must you not exaggerate your marks?

Answers:
1. It applies for a place/post and must prove fitness with evidence, not only ask politely.
2. Example: "ÌBÉÈRÈ FÚN ÀÀYÈ NÍNÚ ẸGBẸ́ BỌ́Ọ̀LÙ ILÉ-ÌWÉ". Accept clear heading.
3. Example: "Mo ń kọ lẹ́tà yìí láti béèrè fún ààyè nínú ẹgbẹ́ ìkàwé ilé-ìwé wa."
4. Example: relevant marks/skills; good character/attendance record. Accept sensible evidence.
5. It is dishonest; discovery destroys trust and the application.'),
(8, 'Lítíréṣọ̀: ìtàn àlọ́ àti ewì (Folktale & poetry)', '["8", "Lítíréṣọ̀: ìtàn àlọ́ àti ewì (Folktale & poetry)", "Analyse plot/character/moral; identify imagery in ewì", "Retelling; analysis", "Story/poem chart"]'::jsonb, '- **Week 8 — Ìtàn àlọ́ àti ewì:** Folktale opening/characters/problem/moral, ìjàpá trickster, ewì lines, ìfiwéra (bí…), imagery. Activities: retelling, analysis.', 'TOPIC: Ìtàn àlọ́ àti ewì

Meaning: Lítíréṣọ̀ ni ìkọ̀wé/ọ̀rọ̀ ẹnu tó ní ẹwà àti ẹ̀kọ́: ìtàn, ewì, eré. Literature is spoken/written art with beauty and lessons: story, poem, drama. JSS1 met òwe/àlọ́ (riddle)/oríkì; JSS2 analyses ìtàn àlọ́ (folktale) and ewì (poem). Note: àlọ́ can mean riddle and, in ìtàn àlọ́, folktale — context decides. [Vet terminology.]

Ìtàn àlọ́ (Folktale):
1. Ìbẹ̀rẹ̀ ìbílẹ̀: "Àlọ́ o! Àlọ̀!" tàbí "Ní ìgbà láéláé…" Traditional opening: call-and-response or "long ago…".
2. Àwọn ẹ̀dá ìtàn: ènìyàn àti ẹranko tó ń sọ̀rọ̀ bí ènìyàn; ìjàpá (tortoise) sábà jẹ́ ẹlẹ́tàn (trickster) — ọgbọ́n rẹ̀ lè ṣe rere tàbí burúkú. Characters: people and talking animals; Tortoise is often the trickster whose cleverness helps or harms.
3. Ìhun: ìṣòro → ìgbìyànjú/ẹ̀tàn → ìyọrísí sí rere tàbí ìjìyà → ẹ̀kọ́ (moral). Structure: problem → attempts/trick → reward or punishment → lesson.
4. Ẹ̀kọ́ ìtàn sábà máa ń jẹ́ òwe kan. The moral is often summed up in a proverb (link Week 9).
5. Ìtàn àlọ́ ń pa ìtàn àti ìwà àwùjọ mọ́, ó sì ń dárayá. Folktales preserve community values and entertain.

Ewì (Poem):
1. Ewì ní ìlà kúkúrú, ọ̀rọ̀ tó ní ìró àti àwòrán. A poem has short lines and musical, pictorial language. Yoruba ewì does not depend on English-style rhyme; rhythm, repetition and imagery carry it. [Vet.]
2. Ìfiwéra (simile): fiwéra pẹ̀lú "bí": "Ó mọ́ bí omi." (Clear as water.) [Vet term/example.]
3. Àtúnwí / ìtúnpè ọ̀rọ̀ (repetition) ń tẹnu mọ́ èrò: "Ìwà lẹ̀wà, ìwà lẹ̀wà." Repetition emphasises.
4. Àpẹẹrẹ ewì kúkúrú (original, for analysis): "Ìwé ni ìmọ́lẹ̀, / Ìwé ni ọ̀nà, / Ẹni tó kà ìwé, / Kò ní ṣìnà." (The book is light, / the book is the way, / whoever reads, / will not lose the road.) [Vet tone/spelling before printing.]

Ìṣàyẹ̀wò (Analysis questions):
1. Ta ni ẹ̀dá pàtàkì? Kí ni ìṣòro rẹ̀? Báwo ni ó ṣe parí? Kí ni ẹ̀kọ́? Who is the main character, problem, ending, moral?
2. Nínú ewì: kí ni kókó? Èwo ni ìfiwéra/àtúnṣe? Ìmọ̀lára wo ni ó ń jí? Poem: theme, simile/repetition, feeling aroused?

|  | Ìtàn àlọ́ | Ewì |
|---|---|---|
| Ìhun | Ìṣòro→ẹ̀tàn→ìparí→ẹ̀kọ́ | Ìlà kúkúrú, ìró, àwòrán |
| Ẹ̀dá | Ènìyàn/ẹranko (ìjàpá) | Ohùn akéwì |
| Èrò | Ẹ̀kọ́ ìwà + ìdárayá | Ìmọ̀lára + ẹwà ọ̀rọ̀ |

Summary: Folktale = traditional opening, talking-animal/people characters (often Ìjàpá the trickster), problem–trick–outcome–moral. Ewì = short lines, rhythm, repetition and imagery such as ìfiwéra with bí.

Practice:
1. Give the four-part structure of a folktale.
2. Who is Ìjàpá in folktales, and what is his usual role?
3. Find the repetition in the example ewì and state its effect.
4. Write one ìfiwéra (simile) with bí.
5. How does a folktale moral often connect to òwe?

Answers:
1. Ìṣòro → ìgbìyànjú/ẹ̀tàn → ìyọrísí/ìjìyà → ẹ̀kọ́.
2. Tortoise, the trickster whose cleverness may help or harm.
3. "Ìwé ni…" repeated; emphasises the book''s importance. (Accept ìwé repetition.)
4. Example: "Ó yára bí ẹ̀fúùfù." (Fast as wind.) Accept sensible simile. [Vet in class.]
5. The moral is often summed up as a proverb.'),
(9, 'Òwe ní ìlò, èèwọ̀, ọ̀rọ̀ ìbọ̀wọ̀ àti ìgbé ayé àwùjọ (Proverbs in use, taboo, respectful speech, social life)', '["9", "Òwe ní ìlò, èèwọ̀, ọ̀rọ̀ ìbọ̀wọ̀ àti ìgbé ayé àwùjọ (Proverbs in use, taboo, respectful speech, social life)", "Use proverbs on the right occasion; speak respectfully; describe family/ẹgbẹ́/life-cycle ceremonies", "Matching occasion–proverb", "Proverb cards"]'::jsonb, '- **Week 9 — Òwe ní ìlò/èèwọ̀/ìbọ̀wọ̀/àwùjọ:** Proverb–occasion fit, taboo and respectful substitutes, honorific speech to elders, family/ẹgbẹ́/life-cycle ceremonies descriptively. Activities: matching, role play.', 'TOPIC: Òwe ní ìlò, èèwọ̀ àti ọ̀rọ̀ ìbọ̀wọ̀

Meaning: JSS1 learnt proverb meanings and greetings/dress/food/festivals. JSS2 learns use: choosing a proverb that fits the occasion, èèwọ̀ (taboo — what must not be said/done), ọ̀rọ̀ ìbọ̀wọ̀ (respectful substitute speech), and social institutions/life-cycle ceremonies descriptively.

Òwe ní ìlò (Proverbs in use) [vet local wording]:
1. "Ọwọ́ kan kò gbé ẹrù dé orí." One hand cannot lift a load to the head — cooperation. Occasion: urging teamwork, not mocking a weak person.
2. "Ẹni tí ó bá fẹ́ jẹ oyin inú àpáta, kò gbọ́dọ̀ wo ojú àáké." Whoever wants honey from the rock must not mind the axe''s edge — worthwhile goals need courage/effort. [Vet.]
3. Òwe tí kò bá àkókò mu lè pa ènìyàn lára. A proverb that does not fit the moment can wound. Check: occasion, listener (elder/child), and your intention before speaking.
4. Nínú àròkọ, òwe kan tó bá kókó mu tó; ṣàlàyé rẹ̀ ní kúkúrú. In composition, one fitting proverb is enough; explain it briefly.

Èèwọ̀ àti ọ̀rọ̀ ìbọ̀wọ̀ (Taboo and respectful speech):
1. Èèwọ̀ ni ohun tí àṣà/ẹ̀sìn kà sí èèwọ̀ láti sọ tàbí ṣe ní gbangba. Taboo is what custom/faith forbids saying/doing openly; it protects respect, safety and sacred things. [Teach descriptively; examples vary locally — vet.]
2. Ọ̀rọ̀ ìbọ̀wọ̀ ni ọ̀rọ̀ rírọ̀ tí a fi dípò ọ̀rọ̀ líle: a kì í pe àgbà ní orúkọ lásán; a ń lo "Ẹ" àti orúkọ ìbọ̀wọ̀ bíi bàbá/màámi fún àgbà. Respectful substitutes: do not call elders by bare name; use Ẹ and respectful titles.
3. Nípa ikú/àìsàn, ọ̀rọ̀ rírọ̀ ń fi ìbọ̀wọ̀ hàn; má ṣe fi ìṣòro ẹlòmíràn ṣe ẹ̀fẹ̀. Soft words around death/illness show respect; never mock another''s trouble.
4. Ìkíni ọ̀wọ̀ (JSS1) + ọ̀rọ̀ ìbọ̀wọ̀ = ìbáṣepọ̀ rere pẹ̀lú àgbà. Respectful greeting plus respectful speech builds good relations with elders.

Ìgbé ayé àwùjọ (Social life — descriptive):
1. Ìdílé: ìdílé kékeré (bàbá, ìyá, ọmọ) àti ìdílé ńlá (àwọn ìbátan); baálé ni olórí ilé ní àṣà ìbílẹ̀. Nuclear and extended family; baálé heads the compound traditionally. [Varies; vet.]
2. Ẹgbẹ́: ẹgbẹ́ ọjọ́-orí (age grade), ẹgbẹ́ iṣẹ́/àjọ ìfowópamọ́ (cooperative) ń ṣe iṣẹ́ àwùjọ papọ̀. Age grades and cooperatives do community work together.
3. Ayẹyẹ ìgbé ayé: ìsọmọlórúkọ (naming — orúkọ ní ìtumọ̀), ìgbéyàwó (marriage — ìbáṣepọ̀ ìdílé méjì), ìsìnkú (burial — ọ̀wọ̀ fún òkú àti ìtùnú fún ìdílé). Life-cycle ceremonies carry meaning, family union, and respect/comfort. Practice varies by family/faith — descriptive only.
4. Orúkọ Yorùbá ní ìtumọ̀: orúkọ ìbí (birth name), orúkọ oríkì (praise name). Yoruba names are meaningful sentences/history in brief. [Vet examples in class; do not guess a child''s name meaning.]

| Ọ̀rọ̀ | Ìtumọ̀ | Àpẹẹrẹ ìlò |
|---|---|---|
| Òwe | Ọ̀rọ̀ ọgbọ́n | Nígbà ìṣẹ́ papọ̀: ọwọ́ kan… |
| Èèwọ̀ | Ohun tí a kò gbọ́dọ̀ sọ/ṣe | Bọ̀wọ̀ fún àṣà/ẹ̀sìn |
| Ọ̀rọ̀ ìbọ̀wọ̀ | Ọ̀rọ̀ rírọ̀ dípò líle | "Ẹ", bàbá/màámi fún àgbà |
| Ẹgbẹ́ | Àjọ àwùjọ | Ẹgbẹ́ ọjọ́-orí, àjọ ìfowópamọ́ |

Summary: A proverb must fit occasion, listener and intention. Èèwọ̀ protects respect/safety; ọ̀rọ̀ ìbọ̀wọ̀ replaces harsh/bare speech to elders. Family, ẹgbẹ́ and life-cycle ceremonies organise Yoruba social life — taught descriptively.

Practice:
1. Which occasion fits "Ọwọ́ kan kò gbé ẹrù dé orí"? Explain.
2. Define èèwọ̀ and ọ̀rọ̀ ìbọ̀wọ̀.
3. Give two respectful-speech rules for elders.
4. Name the three life-cycle ceremonies in the notes with one purpose each.
5. Why can a correct proverb still be wrong to say?

Answers:
1. Urging cooperation/teamwork — one person alone cannot do the heavy task.
2. Èèwọ̀: what custom/faith forbids saying/doing openly. Ọ̀rọ̀ ìbọ̀wọ̀: soft/respectful substitute speech.
3. Example: use Ẹ; do not call elders by bare name, use bàbá/màámi-type titles. Accept two from notes.
4. Ìsọmọlórúkọ (meaningful naming), ìgbéyàwó (union of families), ìsìnkú (respect for the dead, comfort for family).
5. Wrong occasion/listener/intention can wound or confuse, even if wording is correct.'),
(10, 'Àtúnyẹ̀wò (Revision)', '["10", "Àtúnyẹ̀wò (Revision)", "Show JSS1+JSS2 learning across strands", "Mixed practice; mock items", "All term materials"]'::jsonb, '- **Week 10 — Àtúnyẹ̀wò:** No new topic; JSS1+JSS2 mixed revision and BECE-style practice.', 'TOPIC: Àtúnyẹ̀wò

Meaning: Àtúnyẹ̀wò ni ṣíṣe àwọn ẹ̀kọ́ tí a ti kọ́ padà láti múra sílẹ̀ fún ìdánwò. Revision prepares for examination. No new topic. JSS2 revision includes JSS1 foundations because BECE builds on both.

Àwọn kókó àtúnyẹ̀wò (Revision topics):
1. JSS1 ìpìlẹ̀: lẹ́tà/àmì ohùn/àmì ìsàlẹ̀, orúkọ/arọ́pò, ti/ń/yóò, gbólóhùn/àmì ìdánudúró, ìtàn/àpèjúwe, lẹ́tà sí ọ̀rẹ́/ìbéèrè, òwe/àlọ́/oríkì, ìkíni/aṣọ/oúnjẹ/ayẹyẹ.
2. JSS2 àkàyé ìjìnlẹ̀: èrò kókó, ìfọkànsínú+ẹ̀rí, èrò olùkọ̀wé, ìtumọ̀ kan náà/ìdàkejì, àkótán pẹ̀lú òpin ọ̀rọ̀.
3. JSS2 girámà: olùṣe–ìṣe–àfikún, ọ̀rọ̀ ìṣe méjì, àpèjúwe+ìfiwéra, ọ̀rọ̀ ìsopọ̀, máa ń/ṣì ń, ìkọ̀sílẹ̀.
4. JSS2 ìkọ̀wé/lítíréṣọ̀/àṣà: àríyànjiyàn, lẹ́tà ìbéèrè ààyè, ìtàn àlọ́/ewì, òwe ní ìlò/èèwọ̀/ìbọ̀wọ̀, ìdílé/ẹgbẹ́/ayẹyẹ ìgbé ayé.

Ìmúrasílẹ̀ ìdánwò (Examination readiness):
1. Ka ìbéèrè dáadáa; dáhùn ohun tí a béèrè, pẹ̀lú ẹ̀rí níbi tí a bá béèrè ìfọkànsínú. Answer what is asked, with evidence for inference.
2. Ṣàyẹ̀wò àmì ohùn, àmì ìsàlẹ̀, ọ̀rọ̀ ìsopọ̀ àti òpin ọ̀rọ̀ àkótán ṣáájú ìfiṣẹ́. Check tones, underdots, conjunctions, summary word limit.
3. Pín àkókò; ìpínrọ̀ kan, èrò kan nínú àròkọ. Share time; one paragraph, one idea.

Summary: JSS1 foundations plus JSS2 deep comprehension, sentence structure, qualifiers/comparison, conjunctions, aspect/negation, argument, application letter, folktale/poetry, and proverb use/respectful speech/social life.

Practice (mixed):
1. Analyse: "Àwọn akẹ́kọ̀ọ́ kà ìwé tuntun." Name olùṣe, ìṣe, àfikún and qualifier.
2. Compare: "This house is bigger than that one" in Yoruba.
3. Join with bí ó tilẹ̀ jẹ́ pé: "Ó rẹ̀ ẹ́. Ó parí iṣẹ́ náà."
4. Negate: "A lọ sí ọjà" and "Mo yóò lọ lọ́la."
5. Give one proverb, its lesson, and a fitting occasion.

Answers:
1. Olùṣe = àwọn akẹ́kọ̀ọ́; ìṣe = kà; àfikún = ìwé tuntun; àpèjúwe = tuntun.
2. "Ilé yìí tóbi ju ìyẹn lọ." (Accept ńlá form as taught.)
3. "Bí ó tilẹ̀ jẹ́ pé ó rẹ̀ ẹ́, ó parí iṣẹ́ náà."
4. "A ò lọ sí ọjà." Future: "Mi ò ní lọ lọ́la" / "N kò ní lọ lọ́la" (approved form).
5. Any vetted proverb with matching lesson and occasion, e.g. ọwọ́ kan… for teamwork.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS PHE, the state scheme, available facilities/equipment and the school timetable; game choices (e.g. basketball vs handball, table tennis vs badminton) should follow what the school can actually equip and supervise safely.\n- **Textbooks named by family/publisher only.** No textbook text is copied. Verify title, edition, year and approval before purchase or page references are added.\n- **Health sensitivity:** adolescent health, relationships/consent and HIV/STI content (Week 8) is factual, age-appropriate and non-graphic; follow school policy and parental guidance, separate grouping where the school requires it, and refer personal questions to a trusted adult/school nurse. No student is asked to disclose personal health details in class. Mental-health content teaches support-seeking, never diagnosis.\n- **Medical safety:** fitness testing/planning is for personal improvement, never public ranking/shaming; adapt activities for disability and medical conditions; stop exercise and seek help for chest pain, severe breathlessness, fainting or injury. Heart-rate numbers are teaching awareness only, not medical targets.\n- **Equipment safety ceilings:** hurdles are low training hurdles only; discus/javelin are awareness with soft implements only at this level unless the school has qualified supervision and a proper sector; gymnastics is floor/matted work only — no airborne flips/somersaults or apparatus without qualified supervision.\n- **Rules ceilings:** basic laws/rules only — exact dimensions, heights and officiating detail follow current federation rules if the school competes; this compass does not replace a rule book.\n- Week 10 is revision/practical challenge only — no new topic.\n- Confirm 112 and the state/local emergency numbers with the school before printing, and verify the current official subject title for PHE in the live NERDC portal (recent curriculum revisions have used related naming)."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Training methods and personal fitness planning', '["1", "Training methods and personal fitness planning", "Compare training methods and write a safe, progressive personal fitness plan", "Circuit/interval tasters; personal plan writing", "Open space, cones, stopwatch, mats, water, plan cards"]'::jsonb, '- **Week 1 — Training methods and fitness planning:** Continuous, interval, circuit, fartlek awareness, SMART goals, training diary, overtraining signs, recovery/nutrition/sleep. Activities: Method tasters; plan writing. Resources: Space, cones, stopwatch, mats, water.', 'TOPIC: Training methods and personal fitness planning

Meaning: A training method is a planned way of exercising to improve a fitness component. A personal fitness plan sets a goal, chooses methods and schedules sessions with progression and rest.

Training methods:
1. Continuous training: steady exercise without rest (e.g. jogging, cycling, skipping) mainly improves cardiovascular endurance.
2. Interval training: hard efforts alternated with rest/easy recovery (e.g. 30 seconds fast, 60 seconds walk, repeated) improves speed and endurance; hard means breathing fast but controlled, never to collapse.
3. Circuit training: a series of stations (e.g. press-ups, shuttle run, sit-and-reach, skipping) with short rests improves muscular endurance, agility and general fitness; technique at each station matters more than rushing.
4. Fartlek (''speed play'') varies pace over natural terrain by feel; weight/resistance training uses body weight (press-ups, squats, lunges) at JSS level — heavy weights and maximal lifting are not for growing bodies without qualified supervision.

Planning with SMART goals:
1. SMART goals are Specific, Measurable, Achievable, Relevant and Time-bound: e.g. ''Improve my 1-minute curl-ups from 18 to 24 in six weeks by training three times weekly.''
2. Apply FITT from JSS 1 (Frequency, Intensity, Time, Type), changing one element at a time and progressing gradually.
3. A training diary records date, activity, time/effort, pulse awareness and how the body felt; reviewing it shows progress and warns of overload.
4. Plan rest days, sleep (about 8–10 hours for adolescents), balanced meals and water as part of training, not extras.

Overtraining and safety:
1. Warning signs: constant tiredness, falling performance, frequent illness/injury, poor sleep, loss of enjoyment — the cure is rest and reduced load, and telling a teacher/parent.
2. Soreness a day after new exercise can be normal; sharp, joint or chest pain, dizziness or wheezing means stop and seek help.
3. Train on safe surfaces, in correct kit, with warm-up/cool-down; never train alone in isolated places or in extreme heat without water/shade.
4. Compare progress with your own diary, never mock another student''s body, weight or result.

**Labelled diagram (draw and label):** A labelled training-methods chart with five panels: CONTINUOUS (steady line), INTERVAL (high-low blocks), CIRCUIT (stations in a circle with arrows), FARTLEK (wavy pace line over hills), BODY-WEIGHT RESISTANCE (press-ups, squats, lunges). Beside it, a SMART goal card with five labelled lines.

| Method | Pattern | Mainly improves |
|---|---|---|
| Continuous | Steady, no rest | Cardiovascular endurance |
| Interval | Hard effort + recovery | Speed, endurance |
| Circuit | Stations in rotation | Muscular endurance, agility |
| Fartlek | Varied pace by feel | Endurance, speed play |
| Body-weight resistance | Press-ups, squats, lunges | Strength, muscular endurance |

Summary: Continuous, interval, circuit, fartlek and body-weight methods train different components; SMART goals, FITT progression, diaries, rest, sleep and food make a safe personal plan, and overtraining signs demand rest.

Practice:
1. Distinguish continuous from interval training.
2. Write a SMART fitness goal.
3. Name three overtraining warning signs.
4. Why are heavy maximal weights avoided at JSS level?

Answers:
1. Continuous is steady without rest; interval alternates hard efforts with recovery.
2. E.g. specific measurable achievable relevant time-bound goal as in notes.
3. Any three: constant tiredness, falling performance, frequent illness/injury, poor sleep, loss of enjoyment.
4. Growing bones/joints are easily injured; body-weight training with technique is safer.'),
(2, 'Athletics III: hurdles, longer races and officiating', '["2", "Athletics III: hurdles, longer races and officiating", "Clear low hurdles safely, pace longer races and officiate/record results fairly", "Low-hurdle technique; paced run; timing/recording practice", "Low training hurdles, marked track, stopwatches, result sheets"]'::jsonb, '- **Week 2 — Athletics III:** Hurdle technique (lead/trail leg), longer races pacing/tactics, race walking awareness, starts/finishes, timing, measuring, recording, fair officiating. Activities: Low hurdles; paced run; officiating. Resources: Low hurdles, stopwatches, result sheets.', 'TOPIC: Athletics III — hurdles, longer races and officiating

Meaning: Hurdling is sprinting while clearing barriers in rhythm. Officiating is applying rules fairly — starting, timing, measuring and recording — so results are trusted.

Hurdling technique (low training hurdles):
1. Approach fast and tall, take off well before the hurdle, lead leg extends over, trail leg folds round the side, arms oppose the legs for balance.
2. Land on the forefoot and sprint away immediately; hurdling is running over, not jumping up — height wasted in the air is speed lost.
3. Rhythm between hurdles is even strides; beginners use low, soft training hurdles and short distances, spaced for their stride.
4. Safety: hurdles fall forward when clipped — never use fixed heavy barriers, never hurdle towards a wall/crowd, and stop if the surface is wet or crowded.

Longer races and pacing:
1. Longer races (e.g. 1500 m and above at school level) demand aerobic endurance, even pacing and a planned finishing effort.
2. Run relaxed and tall, breathe rhythmically, stay in contact without surging repeatedly, and increase effort gradually over the final lap.
3. Race walking awareness: one foot must appear to have contact with the ground at all times, and the knee of the supporting leg must not bend once the leg is straight — a technical endurance event judged by officials.
4. Heat, asthma and medical plans govern participation; walking intervals are a valid adaptation, and nobody is forced to finish in distress.

Officiating and recording:
1. Officials include starter, timekeepers, judges (finish order, field measurements) and recorders; each watches one job and signals clearly.
2. Timing: start the watch on the signal (smoke/clap/flash), stop when the torso crosses the finish line; record to the precision the watch allows without inventing digits.
3. Fair play: same rules for all, no favour for friends, admit mistakes, and let the referee/teacher decide disputes.
4. Result sheets record event, name, class/house, performance and position neatly — records allow personal-best tracking across terms.

**Labelled diagram (draw and label):** A labelled hurdle clearance sequence: TAKE-OFF before hurdle, LEAD LEG extended over, TRAIL LEG folded round side, opposite ARM forward, LANDING on forefoot sprinting away. Beside it, a finish-line diagram labelled TORSO crosses line, TIMEKEEPER with stopwatch.

| Role | Job |
|---|---|
| Starter | Commands and fair start |
| Timekeeper | Start/stop watch, record time |
| Judge | Finish order, valid jumps/throws |
| Recorder | Neat result sheets, positions |
| Referee/teacher | Final decisions on disputes |

Summary: Hurdling is sprinting over low barriers with lead/trail leg rhythm; longer races reward pacing; fair officiating and honest recording make results trustworthy.

Practice:
1. Distinguish lead leg from trail leg in hurdling.
2. Why is hurdling described as running over, not jumping?
3. When does a timekeeper stop the watch?
4. State two fair-officiating rules.

Answers:
1. Lead leg extends first over the hurdle; trail leg folds round the side after.
2. Excess height wastes time in the air; speed is kept by low, quick clearance and immediate sprinting.
3. When the runner''s torso crosses the finish line.
4. Any two: same rules for all, no favouritism, admit mistakes, teacher/referee decides disputes.'),
(3, 'Field events II: triple jump, high jump and throwing safety', '["3", "Field events II: triple jump, high jump and throwing safety", "Perform hop-step-jump and scissors high jump; explain discus/javelin safety", "Triple-jump and high-jump practice; soft-implement throws", "Sand pit/mats, high-jump bar/elastic, soft discs/balls, tape, cones"]'::jsonb, '- **Week 3 — Field events II:** Triple jump phases, high jump scissors technique, discus/javelin awareness and sector safety, measuring/recording. Activities: Jump practice; soft throws. Resources: Pit/mats, elastic bar, soft implements, tape.', 'TOPIC: Field events II — triple jump, high jump and throwing safety

Meaning: The triple jump is a hop, a step and a jump for distance into a sand pit. The high jump clears a horizontal bar for height. Throwing events project an implement for distance from a marked area.

Triple jump:
1. Phases: fast controlled approach, hop (take off and land on the same foot), step (land on the other foot), jump (take off and land on both feet in the pit).
2. Keep rhythm and balance through hop and step; collapsing at each landing loses distance and strains knees/ankles.
3. Land in a prepared, level sand pit or on mats, falling forward/sideways, never backwards onto hands behind the body.
4. Measure from the take-off board/line to the nearest mark in the pit; stepping beyond the board is a foul (no jump).

High jump (scissors technique):
1. Approach in a gentle curve/angle, take off from the foot farther from the bar, drive the free knee up and scissor the legs over an elastic/low bar.
2. Land on the feet (or seat/back) on thick mats as taught, never head-first or on the shoulders/neck; the Fosbury flop is awareness only without proper landing beds and qualified coaching.
3. Raise the bar gradually; three failures at a height end a competitor''s event in formal rules (school adaptations may vary).
4. Safety: mats must cover the landing area fully with no gaps, bar supports stable, nobody stands in the landing area, and jumpers go one at a time.

Throwing safety (discus/javelin awareness):
1. Discus is thrown spinning from a circle; javelin is thrown overarm after a run-up — both are dangerous implements requiring a marked sector, qualified supervision and strict discipline.
2. At JSS 2 without those conditions, practise with soft discs/balls and standing throws only; never throw metal implements in general play areas.
3. Throw only on the teacher''s signal, in one direction, with everyone behind the throwing line; retrieve only when told, walking, never running into the sector.
4. Warm up shoulders/arms, use correct grip taught by the teacher, and stop for shoulder/elbow pain.

**Labelled diagram (draw and label):** Two labelled diagrams: (1) triple jump footprints: APPROACH → HOP (same foot) → STEP (other foot) → JUMP (both feet) into SAND PIT, with take-off board marked; (2) high jump: angled APPROACH, TAKE-OFF foot, SCISSOR legs over ELASTIC BAR, landing MATS.

| Event | Phases/technique | Measured |
|---|---|---|
| Triple jump | Hop–step–jump | Board to nearest pit mark |
| High jump | Approach, take-off, scissors, landing | Highest bar cleared |
| Discus (awareness) | Spin and release from circle | Sector landing mark |
| Javelin (awareness) | Run-up, overarm throw | Sector landing mark |

Summary: Triple jump links hop-step-jump rhythm into the pit, scissors high jump clears a low/elastic bar onto full mats, and discus/javelin demand sector discipline — soft implements only without qualified supervision.

Practice:
1. State the triple-jump phases and landing feet.
2. Why is the flop awareness-only at this level?
3. When may implements be retrieved?
4. What makes a triple jump a foul?

Answers:
1. Hop (land same foot), step (land other foot), jump (land both feet).
2. It needs proper deep landing beds and qualified coaching to protect head/neck/back.
3. Only when the teacher signals, walking, with all throws finished.
4. Stepping beyond the take-off board/line.'),
(4, 'Basketball: skills, positions and basic rules', '["4", "Basketball: skills, positions and basic rules", "Dribble, pass, shoot and defend; explain positions, scoring and fouls", "Skills circuits; small-sided games", "Basketballs, hoops/ring targets, cones, bibs, whistle"]'::jsonb, '- **Week 4 — Basketball:** Dribbling, passing (chest/bounce), shooting (set/lay-up), footwork/pivot, defence, positions, scoring, fouls, travelling/double dribble. Activities: Circuits; small-sided games. Resources: Balls, hoops, bibs, cones.', 'TOPIC: Basketball

Meaning: Basketball is an invasion game in which two teams of five score by shooting a ball through a raised hoop, moving the ball by dribbling and passing.

Skills:
1. Dribbling: push the ball with finger pads, waist-high, head up to see the court; protect the ball with the body and change pace/direction to beat a defender.
2. Passing: chest pass (two hands from chest, thumbs down on release), bounce pass (bounce once to receiver, useful past defenders), overhead pass for distance.
3. Shooting: set shot with feet balanced, elbow under ball, flick wrist and follow through; lay-up approaches the hoop in two steps off the backboard.
4. Footwork: pivot on one foot while holding the ball; defensive stance is low, side-on, sliding without crossing feet or reaching in to foul.

Positions and play:
1. Guards bring the ball up and organise attack; forwards score and rebound near the basket; the centre, often tallest, plays closest to the hoop.
2. Attack creates space by passing and moving — after passing, cut or screen (stand legally to block a defender''s path) rather than standing still.
3. Defence stays between opponent and basket, contests shots without contact, and rebounds (secures the ball after a missed shot).
4. Small-sided games (3v3) give every student more touches and are ideal for school learning.

Basic rules:
1. Scoring: field goal inside the arc 2 points, beyond the three-point arc 3 points, free throw 1 point.
2. Travelling is moving illegally with the ball without dribbling; double dribble is dribbling, stopping, then dribbling again — both give the ball to opponents.
3. Personal fouls are illegal contact (pushing, holding, hitting the arm); a fouled shooter may earn free throws.
4. The ball must be advanced and a shot attempted within time limits in formal play (school adaptations simplify this); fair play and respect for officials apply always.

**Labelled diagram (draw and label):** A labelled half-court: HOOP/BACKBOARD, KEY/PAINT area, FREE-THROW line, THREE-POINT arc, CENTRE line, with guard/forward/centre positions marked. Beside it, a set-shot figure labelled BALANCED FEET, ELBOW UNDER BALL, WRIST FLICK, FOLLOW-THROUGH.

| Skill/rule | Key point |
|---|---|
| Chest pass | Two hands, step into pass |
| Bounce pass | One bounce to receiver |
| Lay-up | Two steps, off backboard |
| Travelling | Illegal steps with ball |
| Double dribble | Dribble–stop–dribble again |
| Scoring | 2 inside arc, 3 beyond, 1 free throw |

Summary: Basketball moves by dribble and pass to shoot through the hoop; guards/forwards/centre share attacking, defensive and rebounding roles under travelling, double-dribble and foul rules.

Practice:
1. Distinguish travelling from double dribble.
2. How many points for a shot beyond the arc and for a free throw?
3. State two set-shot technique points.
4. What does a centre mainly do?

Answers:
1. Travelling: illegal movement holding the ball; double dribble: dribbling again after stopping.
2. Three points; one point.
3. Any two: balanced feet, elbow under ball, wrist flick, follow-through.
4. Plays closest to the hoop, scoring and rebounding.'),
(5, 'Racket games: table tennis and badminton', '["5", "Racket games: table tennis and badminton", "Serve, rally and score in table tennis and badminton with correct grip/footwork", "Rally practice; short matches", "Tables/bats/balls, rackets/shuttlecocks, nets/ropes"]'::jsonb, '- **Week 5 — Racket games:** Table tennis grip/serve/forehand/backhand, badminton grip/serve/clear/drop awareness, scoring, footwork, etiquette, equipment care. Activities: Rallies; short matches. Resources: Tables/bats, rackets/shuttles, nets.', 'TOPIC: Racket games — table tennis and badminton

Meaning: Racket games hit a ball or shuttlecock over a net with a racket/bat so opponents cannot return it legally. Table tennis is played on a table; badminton uses a feathered/nylon shuttlecock on a court.

Table tennis:
1. Grip: shakehand grip holds the bat as if shaking hands, thumb and index finger on the blade faces; ready position is balanced, bat in front, watching the ball.
2. Serve: toss the ball up from an open palm and strike it so it bounces once on your side, then over the net onto the opponent''s side.
3. Forehand drive brushes forward over the ball; backhand pushes/drives from the other side; footwork moves the body to the ball instead of reaching and falling.
4. Scoring: games are commonly to 11 points, winning by two; serve changes every two points (school adaptations may shorten games).

Badminton:
1. Grip: forehand grip like shaking hands with the racket; backhand grip turns the thumb up the flat handle for backhand shots.
2. Serve is underarm, striking the shuttlecock below waist height diagonally into the service box; overhead clear sends the shuttle high and deep to the back court.
3. Drop shot falls softly just over the net; smash is a fast downward attacking shot (awareness, controlled in school play).
4. Scoring: rally scoring to 21 points, winning by two (school games shortened); the shuttle must not be caught/carried on the racket.

Common skills, etiquette and safety:
1. Watch the ball/shuttle onto the racket, recover to a base position after each shot, and use small quick steps.
2. Call scores clearly, accept line decisions honestly, shake hands/thank opponents, and care for rackets/bats — never throw them or hit tables/floors.
3. Space players so rackets cannot strike others; retrieve balls/shuttles only between rallies, never run under a net or across another court during play.
4. Warm up shoulders/wrists, stop for pain, and wear non-marking suitable footwear on courts.

**Labelled diagram (draw and label):** Two labelled panels: (1) table tennis table with NET, CENTRE LINE, service bounce path (own side → over net → opponent side), bat showing SHAKEHAND GRIP; (2) badminton court with NET, SERVICE BOXES, shuttle flight paths labelled CLEAR (high/deep) and DROP (soft/over net).

| Feature | Table tennis | Badminton |
|---|---|---|
| Object | Light ball | Shuttlecock |
| Serve | Bounce own side, then over | Underarm, diagonal, below waist |
| Common game score | 11 points, win by 2 | 21 points, win by 2 |
| Key shots | Forehand/backhand drive | Clear, drop, smash awareness |

Summary: Table tennis and badminton share grip, footwork, rally and scoring principles, differing in object, serve and shots; spacing, honest line calls and equipment care keep racket games safe.

Practice:
1. Describe a legal table-tennis serve.
2. How must a badminton serve be struck?
3. Distinguish a clear from a drop shot.
4. State two racket-game safety/etiquette rules.

Answers:
1. Toss from open palm, bounce once on own side, then over net to opponent''s side.
2. Underarm, below waist height, diagonally into the service box.
3. Clear goes high and deep; drop falls softly just over the net.
4. Any two: spacing, retrieve between rallies, honest calls, no throwing rackets, warm up.'),
(6, 'Gymnastics and movement: floor skills and balances', '["6", "Gymnastics and movement: floor skills and balances", "Perform rolls, balances and sequences safely on mats", "Floor sequence creation and performance", "Mats, open clear space, music (optional)"]'::jsonb, '- **Week 6 — Gymnastics:** Floor skills, forward/backward roll safety, balances, jumps/turns, sequence composition, spotting awareness, mat safety, no flips. Activities: Sequence creation. Resources: Mats, clear space.', 'TOPIC: Gymnastics and movement

Meaning: Gymnastics develops strength, flexibility, balance and coordination through controlled body movements. Floor gymnastics links rolls, balances, jumps and turns into a sequence on mats.

Floor skills:
1. Forward roll: crouch, hands flat shoulder-width, chin tucked to chest, roll over the upper back (never the top of the head/neck), then push with the hands so the feet come under the body and stand controlled.
2. Backward roll (supervised, on mats): sit, roll back, hands beside ears push as hips pass over, land on feet; students with neck/back problems do not roll.
3. Balances include one-leg stand (arabesque awareness), knee balance and front support (press-up position); hold still with tight body and fixed eyes for at least three seconds.
4. Jumps (straight, star, tuck awareness) take off and land on both feet with bent knees, quiet landing, arms controlled; turns pivot on the ball of the foot without twisting knees.

Composing a sequence:
1. Link 4–6 movements with travelling steps (walk, skip, gallop) so the sequence flows without long pauses.
2. Vary level (floor, kneeling, standing), direction and speed; begin and end with a clear held shape.
3. Practise each skill separately before linking; quality and control earn more than risky difficulty.
4. Perform to counts or music, facing the audience, finishing still before walking off.

Safety (non-negotiable):
1. Mats must be thick, joined without gaps, on a clean dry floor; one student performs in a space at a time, others wait behind a line.
2. No airborne flips/saltos (no somersaults off the floor), handsprings, headstands/handstands without qualified supervision, diving rolls, or supporting another student''s weight (partner lifts/stunts).
3. Remove jewellery, tie hair, empty pockets, bare feet or grip socks as directed; warm up wrists, shoulders, back and legs.
4. Stop for dizziness, neck/back pain or a mat moving; report injuries at once and never dare classmates into risky moves.

**Labelled diagram (draw and label):** A labelled floor-sequence strip: START SHAPE → TRAVELLING STEP → FORWARD ROLL (chin tucked, over upper back) → ONE-LEG BALANCE (3 seconds) → STAR JUMP (soft landing) → FINISH SHAPE, all on joined MATS with a waiting line marked.

| Skill | Key technique | Safety point |
|---|---|---|
| Forward roll | Chin tucked, roll over upper back | Never on head/neck |
| Backward roll | Hands beside ears, push over | Mats, supervision, no neck problems |
| Balance | Tight body, fixed eyes, hold 3s | Space from others |
| Jump landing | Both feet, bent knees, quiet | Mats, one at a time |

Summary: Floor gymnastics links rolls, balances, jumps and travelling steps into controlled sequences on joined mats — no flips, stunts or head/neck loading at JSS level.

Practice:
1. State three forward-roll technique points.
2. How long should a balance be held?
3. Name three banned gymnastics moves at this level.
4. Why must mats have no gaps?

Answers:
1. Any three: crouch, hands shoulder-width, chin tucked, roll over upper back, stand controlled.
2. At least three seconds.
3. Any three: airborne somersaults/flips, handsprings, unsupervised head/handstands, diving rolls, partner lifts/stunts.
4. Gaps expose hard floor and trap feet/hands, causing injury.'),
(7, 'Health I: body systems, posture and exercise', '["7", "Health I: body systems, posture and exercise", "Explain skeletal/muscular/circulatory/respiratory systems and good posture", "Posture checks; pulse/breathing observation after exercise", "Body-system charts, mats, stopwatch"]'::jsonb, '- **Week 7 — Body systems:** Bones/joints, muscles, heart/circulation, lungs/breathing, effects of exercise, posture/back care, warm-up science. Activities: Posture/pulse observation. Resources: Charts, mats, stopwatch.', 'TOPIC: Body systems, posture and exercise

Meaning: A body system is a group of organs working together for one main job. Exercise affects every system, and understanding them explains warm-up, training and recovery.

Skeletal and muscular systems:
1. Bones support the body, protect organs (skull/brain, ribs/heart-lungs), allow movement at joints and store minerals; cartilage cushions joints.
2. Muscles contract (shorten) to pull bones at joints; they work in pairs — e.g. biceps bend the elbow, triceps straighten it.
3. Weight-bearing exercise, calcium-rich foods (milk, fish with bones, leafy greens) and vitamin D from sensible sunlight keep bones strong.
4. Growth plates at bone ends are vulnerable in adolescents — another reason heavy maximal lifting and reckless impacts are avoided.

Circulatory and respiratory systems:
1. The heart pumps blood through arteries (away from heart), capillaries (exchange) and veins (back to heart); blood carries oxygen, nutrients and waste.
2. Lungs exchange gases: oxygen enters blood, carbon dioxide leaves; breathing rate and depth rise during exercise to meet muscle demand.
3. Regular aerobic exercise strengthens the heart, lowers resting pulse over time and improves endurance; warm-up gradually raises pulse/breathing, cool-down lowers them.
4. Smoking/vaping and polluted air damage lungs and blood vessels; clean air and tobacco-free choices protect performance and health.

Posture and back care:
1. Good posture aligns ears, shoulders and hips; standing tall, sitting with back supported and feet flat, and carrying bags on both shoulders reduce strain.
2. Lift by bending knees and keeping the load close, never twisting while lifting; ask for help with heavy loads.
3. Screen/study breaks, movement every 30–45 minutes and core-strengthening exercise (front support, bridges) protect the back.
4. Persistent back/neck pain, numbness or injury is reported to parents/teacher and checked medically, not trained through.

**Labelled diagram (draw and label):** A labelled body outline with four system callouts: SKELETAL (skull, ribs, femur, joints), MUSCULAR (biceps/triceps pair at elbow), CIRCULATORY (heart, arteries/veins), RESPIRATORY (lungs, windpipe). Beside it, posture figures labelled GOOD (ears-shoulders-hips aligned) and POOR (slumped, bag on one shoulder).

| System | Main organs | Exercise effect |
|---|---|---|
| Skeletal | Bones, joints, cartilage | Stronger bones |
| Muscular | Muscles in pairs | Strength/endurance rise |
| Circulatory | Heart, blood vessels | Stronger heart, lower resting pulse |
| Respiratory | Lungs, airways | Better gas exchange/endurance |

Summary: Bones/muscles move and support, heart/blood and lungs supply oxygen; exercise strengthens all four systems, while posture, lifting technique and movement breaks protect the growing back.

Practice:
1. Name two functions of bones.
2. How do biceps and triceps work as a pair?
3. Why do breathing and pulse rise during exercise?
4. State three posture/back-care rules.

Answers:
1. Any two: support, protection, movement at joints, mineral storage.
2. Biceps contract to bend the elbow; triceps contract to straighten it.
3. Muscles need more oxygen and produce more carbon dioxide; heart/lungs work faster to supply/remove gases.
4. Any three: sit supported feet flat, bag on both shoulders, lift with knees load close, movement breaks, core exercise.'),
(8, 'Health II: non-communicable diseases, mental health and adolescent wellbeing', '["8", "Health II: non-communicable diseases, mental health and adolescent wellbeing", "Prevent NCD risks, manage stress/sleep/screens and seek support; explain consent and HIV/STI prevention facts", "Lifestyle audit; support-route mapping (per school policy)", "Posters/charts, support-route cards"]'::jsonb, '- **Week 8 — NCDs, mental/adolescent health:** Hypertension/diabetes/asthma awareness, risk factors, stress, sleep, screens, friendships/consent/boundaries, HIV/STI prevention facts, help routes. Activities: Lifestyle audit; support mapping. Resources: Posters, cards.', 'TOPIC: Non-communicable diseases, mental health and adolescent wellbeing

Meaning: Non-communicable diseases (NCDs) are not passed person-to-person; they develop over time from genetics, lifestyle and environment. Mental health is emotional and social wellbeing — how we think, feel, cope and relate.

NCDs and risk factors:
1. Examples: hypertension (high blood pressure), type 2 diabetes, heart disease and some cancers — many begin silently, so health checks matter. Asthma is also a chronic non-communicable condition, but it is managed with prescribed inhalers and trigger avoidance (point 4 below), not prevented by lifestyle alone.
2. Risk factors include tobacco/vaping, alcohol, excess salt/sugar/fat, physical inactivity, obesity and air pollution; family history raises risk but lifestyle still matters.
3. Prevention: daily activity, balanced diet with fruit/vegetables, less salt/sugary drinks, no tobacco/alcohol, healthy weight and regular checks as advised.
4. Asthma is managed with prescribed inhalers and trigger avoidance; students follow their medical plan and never share inhalers/medicines.

Mental health, stress, sleep and screens:
1. Stress signs include worry, irritability, poor sleep/appetite and difficulty concentrating; exercise, talking, prayer/reflection, hobbies and rest help coping.
2. Adolescents need about 8–10 hours of sleep; regular bedtime, dark/quiet room and screens off before bed improve sleep, mood and learning.
3. Screen balance: limit recreational screen time, take movement/eye breaks, never share personal details/images, and tell a trusted adult about bullying or uncomfortable contact online.
4. Persistent sadness, anxiety, self-harm thoughts or big behaviour changes need adult/professional help immediately — telling a trusted adult is strength, not weakness; never keep such secrets for a friend.

Relationships, consent and HIV/STI prevention facts:
1. Healthy relationships respect boundaries: consent means clear, freely given agreement; nobody may touch, photograph or pressure another person against their will, and ''no'' or silence means no.
2. HIV is a virus that weakens immunity; it spreads through specific body fluids (blood, sexual fluids, breast milk) and unsafe injections/sharps — not through hugging, sharing food, toilets or mosquito bites.
3. Sexually transmitted infections (STIs) spread mainly through sexual contact; abstinence prevents sexual transmission, and any sexual activity decisions belong with maturity, law, faith/family values and health-worker guidance — follow school policy for this content.
4. Never share razors/needles, ensure sterile equipment for any piercing/injection by professionals, and seek confidential health-worker advice for personal questions; people living with HIV deserve respect, treatment and inclusion, never stigma.

**Labelled diagram (draw and label):** A labelled wellbeing wheel: centre ADOLESCENT WELLBEING, segments ACTIVITY, BALANCED FOOD, SLEEP 8–10H, NO TOBACCO/ALCOHOL, SCREEN BALANCE, TALK/SUPPORT, RESPECT/CONSENT, HEALTH CHECKS. Beside it, a support-route arrow: STUDENT → TRUSTED ADULT → SCHOOL NURSE/COUNSELLOR → HEALTH WORKER.

| Risk | Prevention |
|---|---|
| Hypertension/diabetes | Activity, balanced diet, less salt/sugar, checks |
| Tobacco/vaping, alcohol | Refuse, seek support if using |
| Poor sleep/screens | Routine, screens off before bed, breaks |
| HIV/STI transmission | Abstinence, no shared sharps, health-worker advice |
| Mental distress | Talk early, trusted adult/professional help |

Summary: NCDs grow from lifestyle risks and are prevented by activity, diet, no tobacco/alcohol and checks; sleep, screen balance, consent-respecting relationships, HIV/STI facts and early support-seeking protect adolescent wellbeing.

Practice:
1. Distinguish communicable from non-communicable diseases with examples.
2. Name four NCD risk factors.
3. How much sleep do adolescents need, and name two sleep habits.
4. State two ways HIV does NOT spread and two prevention facts.

Answers:
1. Communicable pass between people (e.g. measles); NCDs do not (e.g. hypertension, type 2 diabetes).
2. Any four: tobacco/vaping, alcohol, excess salt/sugar/fat, inactivity, obesity, pollution.
3. About 8–10 hours; regular bedtime, screens off before bed (or dark/quiet room).
4. Not by hugging/sharing food/toilets/mosquitoes (any two); abstinence prevents sexual transmission, never share sharps/razors.'),
(9, 'Safety II: road, fire, water and emergency response', '["9", "Safety II: road, fire, water and emergency response", "Act safely on roads, in fire/water emergencies and give stepped-up first aid incl. choking/CPR awareness", "Emergency scenario practice without real danger", "First-aid kit, posters, training manikin if available"]'::jsonb, '- **Week 9 — Safety II:** Road safety, fire escape, water safety/drowning prevention, choking, CPR/AED awareness (trained adults), emergency calls, scene safety. Activities: Scenario practice. Resources: First-aid kit, posters, manikin if available.', 'TOPIC: Safety II — road, fire, water and emergency response

Meaning: Emergency response is acting quickly and safely when someone is in danger or suddenly ill, while calling professional help. Scene safety — protecting yourself first — comes before rescue.

Road and fire safety:
1. Road: use pavements/crossings, stop at the kerb and look left, then right, then left again (traffic keeps right in Nigeria, so the nearest lane comes from the left), make eye contact with drivers, never run between parked vehicles, wear bright/reflective clothing at night, and never use phones/headphones while crossing.
2. Cycling/motorcycle awareness: helmets save heads; passengers hold on, keep feet clear of wheels/exhaust, and never distract the rider; follow traffic law and adult guidance.
3. Fire: raise the alarm, leave by the nearest safe exit, stay low under smoke, feel doors with the back of the hand (hot door = do not open), never use lifts, never re-enter for belongings.
4. At the assembly point, report to the teacher for roll call; call emergency services (Nigeria: 112 — confirm local numbers) with location, what happened and number of people hurt.

Water safety:
1. Never swim alone, in flooded rivers/drains, quarries or unknown water; obey lifeguards/signs and swim only in supervised, designated areas.
2. Flood water hides holes, currents and contamination — never wade/play in it; electricity and water together are lethal.
3. If someone is in trouble in water: shout for adult/lifeguard help, throw a floating object/rope from the bank — do not jump in unless trained, as panicking swimmers pull rescuers under.
4. Learn swimming and water safety from qualified instructors where possible; life jackets are worn on boats, correctly fastened, by everyone.

Choking, CPR and AED awareness:
1. Choking signs: cannot speak/breathe/cough effectively, clutching throat; encourage coughing if able, shout for adult help, and trained responders give back blows/abdominal thrusts as taught in certified first aid.
2. CPR (cardiopulmonary resuscitation) — chest compressions, with rescue breaths by trained responders — keeps blood moving when a person is unresponsive and not breathing normally; students learn awareness and call for trained adults immediately.
3. An AED (automated external defibrillator) analyses heart rhythm and may deliver a shock; switch it on and follow its voice prompts — it will not shock unless needed.
4. In every emergency: check danger, shout for adult help, call 112 (confirm local number), give first aid within training, and hand over clearly to professionals. Practising on manikins/models only — never compress a real classmate''s chest or practise thrusts on a person.

**Labelled diagram (draw and label):** A labelled emergency flow: CHECK DANGER → SHOUT FOR ADULT → CALL 112 (location, what happened, casualties) → FIRST AID WITHIN TRAINING (cough/back blows awareness, CPR/AED by trained responders) → HAND OVER. Side panels: ROAD CROSSING (look, listen, eye contact) and FIRE EXIT (stay low, assembly point).

| Emergency | Safe action | Never |
|---|---|---|
| Road crossing | Crossing, look/listen, eye contact | Phone/headphones, run between vehicles |
| Fire | Alarm, exit low, assembly roll call | Lifts, re-enter for belongings |
| Water trouble | Shout, throw float/rope from bank | Jump in untrained, swim in floods |
| Choking | Encourage cough, adult/trained help | Fingers blindly in mouth |
| Unresponsive, not breathing | Call help, CPR/AED by trained responders | Practise compressions on classmates |

Summary: Road, fire and water safety prevent emergencies; when they happen, scene safety, adult help, a clear 112 call and first aid within training — including choking response and CPR/AED awareness — save lives.

Practice:
1. State four road-crossing safety rules.
2. What do you do on discovering fire in school?
3. Why must untrained students not jump in to rescue a drowning person?
4. State the emergency response order.

Answers:
1. Any four: use crossing/pavement, look both ways, eye contact, no phone/headphones, bright clothing at night.
2. Raise alarm, exit low by safe route, no lifts/re-entry, assembly point roll call, call 112.
3. A panicking swimmer can pull the rescuer under; shout and throw flotation from the bank instead.
4. Check danger → shout for adult → call 112 → first aid within training → hand over to professionals.'),
(10, 'Revision and practical challenge', '["10", "Revision and practical challenge", "Revise and demonstrate the term''s training, athletics, games, gymnastics and health learning", "Practical challenge circuit; written revision", "All term equipment, first-aid kit, water"]'::jsonb, '- **Week 10 — Revision and practical challenge:** Revision of Weeks 1–9. No new topic. Activities: Challenge circuit; written revision. Resources: All term equipment, water.', 'TOPIC: Revision and practical challenge

Meaning: Revision is practising learnt skills and knowledge until they are firm and can be shown under assessment conditions. In PHE, revision is both practical performance and health knowledge.

Practical revision:
1. Training: methods compared, SMART plan, diary, overtraining signs; athletics: low-hurdle rhythm, pacing, officiating/recording, triple jump, scissors high jump, throwing sector safety.
2. Games: basketball dribble/pass/shoot/positions/rules; table tennis and badminton grip/serve/rally/scoring; gymnastics rolls/balances/sequence on mats.
3. Show skills at controlled speed with correct technique before full speed; technique marks are earned by form, not only by winning.
4. Kit, water, warm-up and injury reporting are part of assessment readiness every practical day.

Health knowledge revision:
1. Body systems: bones/muscles, heart/blood, lungs, exercise effects, posture/back care.
2. NCDs and mental/adolescent health: risk factors, sleep/screens, consent, HIV/STI facts, support routes.
3. Safety II: road/fire/water rules, choking, CPR/AED awareness, emergency order and 112.
4. Practise labelled diagrams: training methods, hurdle sequence, triple-jump footprints, basketball court, racket courts, gymnastics sequence, body systems, wellbeing wheel, emergency flow.

Assessment readiness:
1. Practical marks reward technique, effort, teamwork, rules knowledge and safety discipline — dangerous or mocking behaviour loses marks.
2. Written revision: definitions, matching methods to components, scoring/rules, systems to functions, first-aid/emergency steps in order.
3. Rest, eat breakfast, bring kit and water, inform the teacher of illness/injury before practicals, and support classmates.
4. After assessment, set one fitness target and one health habit for next term.

**Labelled diagram (draw and label):** A labelled revision circuit map with stations: TRAINING PLAN, LOW HURDLES, TRIPLE/HIGH JUMP, BASKETBALL, RACKET RALLY, GYMNASTICS SEQUENCE, plus a theory table labelled BODY SYSTEMS, NCD/WELLBEING, EMERGENCY SAFETY; arrows show rotation and a water/shade rest point.

| Area | Weeks | Show it by |
|---|---|---|
| Training | 1 | SMART plan and diary |
| Athletics | 2–3 | Hurdles, jumps, officiating |
| Games/gymnastics | 4–6 | Basketball, racket rally, floor sequence |
| Health | 7–8 | Systems/NCD/wellbeing explanations |
| Safety | 9 | Emergency steps in order |

Summary: Week 10 revises Weeks 1–9 through a practical challenge and written practice. No new topic is introduced.

Practice:
1. Compare interval and circuit training.
2. Describe triple-jump phases and basketball scoring.
3. Match hypertension/asthma/HIV to NCD/managed condition/virus facts.
4. State the emergency response order and two fire rules.

Answers:
1. Interval alternates hard effort/recovery; circuit rotates through stations.
2. Hop–step–jump; 2 inside arc, 3 beyond, 1 free throw.
3. Hypertension — NCD; asthma — managed with prescribed inhaler/plan; HIV — virus spread via specific fluids/sharps, not casual contact.
4. Danger → adult → call 112 → first aid within training → hand over; e.g. exit low, no lifts/re-entry.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'business-studies', 'Business Studies', 'business', 6, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC topic list.** The official NERDC JSS topic documents were not directly extractable in this run. Re-check topic titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing. Do not label this sequence \"the NERDC scheme\" until seen.\n2. **Placement varies by state scheme.** Some schemes place trade/aids to trade in JSS2 First Term, marketing/consumer topics in Second Term, and ledger/trial-balance work in Third Term or JSS3. This source deliberately completes the aids-to-trade family (banking, insurance, transport, communication, warehousing/advertising in Week 3) and advances records one step (balancing, trial balance, petty cash) so no BECE strand is left thin. If the school must follow a state scheme week-for-week, move whole weeks, not parts of weeks.\n3. **Regulators and agencies are named at awareness level only** (e.g. Central Bank of Nigeria, Nigeria Deposit Insurance Corporation, consumer-protection bodies). Confirm current names, functions and any school-approved wording before printing; institutional details change.\n4. **Money figures are teaching figures**, chosen round for JSS2 arithmetic. They are not market prices, bank rates or insurance premiums and must not be quoted as current.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 is revision only — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Trade and commerce', '["1", "Trade and commerce", "Home/foreign trade, imports/exports, balance of trade", "Trade classification; surplus/deficit"]'::jsonb, '- **Week 1 — Trade and commerce:** Meaning of trade/commerce; home and foreign trade; visible/invisible trade in outline; imports, exports, balance of trade and balance of payments in outline.', 'TOPIC: Trade and commerce

Meaning: Trade is the buying and selling of goods and services. Commerce is wider: it is trade plus all the aids that make trade possible — banking, insurance, transport, communication, warehousing and advertising. Production (JSS1) creates goods; commerce moves them to the people who need them.

Home and foreign trade:
1. **Home (internal/domestic) trade** is buying and selling within one country — a farmer in Kaduna selling tomatoes to a trader who sells them in Lagos.
2. **Foreign (external/international) trade** is buying and selling between countries. **Exports** are goods/services sold to other countries; **imports** are bought from other countries.
3. **Visible trade** is trade in physical goods that can be seen and counted (crude oil, cocoa, machinery). **Invisible trade** is trade in services (shipping, insurance, tourism, banking services).
4. Foreign trade is needed because no country produces everything it wants, climates and resources differ, and specialisation lets each country produce what it does best and exchange the surplus.

Balance of trade:
1. Balance of trade = value of visible exports − value of visible imports, over a period (usually a year).
2. If exports exceed imports there is a **surplus**; if imports exceed exports there is a **deficit**.
3. The **balance of payments** is wider: it records all money flows between a country and the rest of the world — visible trade, invisible trade, and capital movements. At JSS2, know the difference in outline; detailed accounts come later.

Worked example — balance of trade:
In one year a country exports visible goods worth ₦850 billion and imports visible goods worth ₦620 billion.
Balance of trade = ₦850 billion − ₦620 billion = **₦230 billion surplus**.
If instead imports were ₦850 billion and exports ₦620 billion, the balance would be ₦620 billion − ₦850 billion = **−₦230 billion**, a deficit of ₦230 billion. (Teaching figures only.)

Documents and barriers in foreign trade (awareness):
1. Foreign trade uses documents such as the bill of lading (receipt for goods shipped, evidence of the contract of carriage, and document of title), certificate of origin and customs declarations; customs duty is a tax on imports (and sometimes exports).
2. Governments may restrict imports with tariffs (taxes), quotas (quantity limits) or bans, to protect local industries or raise revenue; restrictions also raise prices for consumers, so they are debated.

Summary: Trade is buying and selling; commerce adds the aids that make trade work. Home trade stays inside the country; foreign trade crosses borders as exports and imports. Exports minus imports gives the balance of trade — surplus when positive, deficit when negative.

Practice:
1. Define trade and commerce, and name four aids to trade.
2. Distinguish between home trade and foreign trade, with one example each.
3. Classify as visible or invisible trade: (a) export of cocoa, (b) foreign tourists spending in Nigeria, (c) import of machinery, (d) a Nigerian shipping company carrying foreign goods.
4. Exports are ₦480 billion and imports ₦560 billion. Find the balance of trade and state whether it is a surplus or deficit.
5. Give three reasons why countries trade with one another.

Answers:
1. Trade: buying and selling goods/services. Commerce: trade plus its aids. Aids (any four): banking, insurance, transport, communication, warehousing, advertising.
2. Home: within one country (Kaduna tomatoes sold in Lagos). Foreign: between countries (Nigerian cocoa sold abroad).
3. (a) Visible; (b) invisible; (c) visible; (d) invisible.
4. ₦480bn − ₦560bn = −₦80bn: a deficit of ₦80 billion.
5. Any three: no country has everything; different climate/resources; specialisation and surplus exchange; wider choice; earning foreign exchange.'),
(2, 'Wholesale and retail trade', '["2", "Wholesale and retail trade", "Chain of distribution, functions, types of retailer", "Wholesaler/retailer functions"]'::jsonb, '- **Week 2 — Wholesale and retail trade:** Chain of distribution; wholesaler and retailer functions; types of retail outlet; eliminating the middleman — gains and losses.', 'TOPIC: Wholesale and retail trade

Meaning: Wholesale trade is buying goods in large quantities from producers/importers and selling in smaller quantities to retailers. Retail trade is selling goods in small quantities directly to the final consumer. The wholesaler and retailer are middlemen in the chain of distribution.

Chain of distribution:
Producer → Wholesaler → Retailer → Consumer. Shorter chains exist: producer → retailer → consumer (large shops buying direct), and producer → consumer (farm-gate sales, factory shops, online direct sales).

Functions of the wholesaler:
1. Buys in bulk and breaks bulk into quantities retailers can handle.
2. Stores goods (warehousing) until retailers need them, bearing storage risk.
3. Finances trade by giving retailers credit and paying producers promptly.
4. Transports goods to retailers; informs producers about consumer demand.
5. Bears risk of price falls, damage and unsold stock.

Functions of the retailer:
1. Sells in small quantities convenient to consumers, near their homes.
2. Offers variety — goods from many producers in one shop.
3. Advises customers, demonstrates goods and may give credit to trusted customers.
4. Informs wholesalers/producers what consumers want and what is not selling.

Types of retail outlet:
| Type | Feature |
|---|---|
| Market stall / hawker | Small, mobile or open-air; very small quantities |
| Small shop / kiosk | Neighbourhood shop, limited range |
| Supermarket | Large self-service store, wide range, fixed prices |
| Department store | Large store divided into departments under one roof |
| Chain/multiple shops | Many branches under one owner and name |
| Online retailer | Sells through a website/app, delivers to the buyer |

Worked example — margins in the chain:
A manufacturer sells a carton of soap to a wholesaler for ₦24,000. The wholesaler sells it to a retailer for ₦27,000. The retailer breaks the carton (24 bars) and sells each bar for ₦1,500.
1. Wholesaler''s gross margin per carton = ₦27,000 − ₦24,000 = **₦3,000**.
2. Retailer''s sales = 24 × ₦1,500 = ₦36,000. Retailer''s gross margin = ₦36,000 − ₦27,000 = **₦9,000** (before shop expenses).
Margins pay for storage, transport, credit, risk and profit at each stage — that is why the consumer price is higher than the factory price.

Eliminating the middleman:
1. Gains: possibly lower prices; producer controls quality and presentation.
2. Losses: producer must store, transport, finance and sell — jobs the middleman was doing; consumers may lose nearby variety and credit. Removing a middleman removes the person, not the functions.

Summary: Wholesalers buy bulk, break bulk, store, finance and bear risk; retailers sell small quantities conveniently to consumers. Each stage earns a margin for the functions it performs.

Practice:
1. Define wholesale trade and retail trade.
2. Draw (in words) the full chain of distribution and one shorter chain.
3. State four functions of a wholesaler and three functions of a retailer.
4. A wholesaler buys 120 bags of rice at ₦2,500 per bag in a teaching example and sells each bag to retailers at ₦2,900. Find total cost, total sales and gross margin.
5. Give two gains and two losses of eliminating the middleman.

Answers:
1. Wholesale: buying large quantities and selling smaller quantities to retailers. Retail: selling small quantities to final consumers.
2. Producer → wholesaler → retailer → consumer; e.g. producer → consumer.
3. Wholesaler (any four): bulk buying/breaking bulk, storage, credit/finance, transport, market information, risk-bearing. Retailer (any three): small quantities, convenience, variety, advice, credit, feedback.
4. Cost = 120 × ₦2,500 = ₦300,000. Sales = 120 × ₦2,900 = ₦348,000. Gross margin = ₦348,000 − ₦300,000 = ₦48,000.
5. Gains: lower price possible, producer control. Losses: producer must do storage/transport/finance/selling; consumers lose convenience/variety/credit.'),
(3, 'Marketing and the market', '["3", "Marketing and the market", "Marketing mix, market research, warehousing, advertising", "4Ps; advertising/warehousing functions"]'::jsonb, '- **Week 3 — Marketing and the market:** Meaning of marketing; product, price, place, promotion; market research; warehousing and advertising as aids to trade.', 'TOPIC: Marketing and the market

Meaning: A market (JSS1) is any arrangement where buyers and sellers meet to exchange. Marketing is wider than selling: it is finding out what consumers want, then planning the product, price, place and promotion so the want is satisfied at a profit. Selling pushes what is already made; marketing starts from the consumer.

The marketing mix — the 4Ps:
1. **Product:** what is offered — quality, design, size, packaging, brand name, after-sales service.
2. **Price:** what the consumer pays — set with cost, competitors'' prices and what consumers can afford in mind; discounts and credit terms belong here.
3. **Place:** where and how the product reaches consumers — wholesalers, retailers, markets, online delivery (Week 2 chain).
4. **Promotion:** how consumers learn about it — advertising, sales promotion (samples, price cuts), personal selling and public relations.

Market research:
1. Meaning: collecting and analysing information about consumers, competitors and demand before and during selling.
2. Methods: questionnaires, interviews, observation, test marketing (trying a product in one area first), and studying sales records.
3. Uses: choosing the right product and price, avoiding wasteful production, spotting changes in taste early.

Warehousing and advertising (aids to trade):
1. **Warehousing** is storing goods safely until they are needed. It steadies supply (harvest goods sold all year), protects goods, and allows bulk buying. Bonded warehouses store imported goods until customs duty is paid.
2. **Advertising** is paid, non-personal promotion through media — radio, television, newspapers, billboards, social media. It informs, persuades and reminds. Truthful advertising helps consumers choose; false advertising is dishonest and punishable (Week 4).
3. Advertising costs money and is added to price; it is worthwhile only if extra sales cover the cost.

Worked example — market share and advertising check:
A drinks company sells 450,000 bottles in a town where total sales of all brands are 1,800,000 bottles.
Market share = 450,000 ÷ 1,800,000 × 100 = **25%**.
The company spends ₦600,000 on advertising and sales rise by 20,000 bottles, each contributing ₦50 gross margin. Extra gross margin = 20,000 × ₦50 = ₦1,000,000, which exceeds the ₦600,000 cost by **₦400,000** — the advertising paid, on these teaching figures.

Summary: Marketing plans product, price, place and promotion around consumer wants, guided by market research. Warehousing steadies supply; truthful advertising informs and persuades, and must earn back its cost in extra sales.

Practice:
1. Define marketing and distinguish it from selling.
2. Name the 4Ps and give one decision under each for a school bag.
3. State three methods and two uses of market research.
4. A soap brand sells 90,000 bars out of total market sales of 600,000 bars. Find its market share.
5. State three functions of warehousing and two functions of advertising.

Answers:
1. Marketing: finding consumer wants and planning product/price/place/promotion to satisfy them at a profit. Selling only pushes goods already made.
2. Product (size, strong zips); price (₦ amount, discount); place (school shops, market, online); promotion (radio/social media advert, sample).
3. Methods: questionnaires, interviews, observation, test marketing, sales records (any three). Uses: right product/price, avoid waste, spot taste changes (any two).
4. 90,000 ÷ 600,000 × 100 = 15%.
5. Warehousing: steady supply, protection, bulk buying, price stability (any three). Advertising: inform, persuade, remind (any two).'),
(4, 'Consumer protection', '["4", "Consumer protection", "Consumer rights, agencies, redress, labelling", "Rights and protection measures"]'::jsonb, '- **Week 4 — Consumer protection:** Meaning; consumer rights and responsibilities; ways consumers are exploited; protection by law, agencies, associations and self-help; labels and redress.', 'TOPIC: Consumer protection

Meaning: Consumer protection is the set of laws, agencies, associations and habits that safeguard consumers from exploitation, unsafe goods and false information. JSS1 introduced the consumer and fair play; this week gives the full treatment.

Consumer rights (know the list):
1. Right to **safety** — goods must not endanger health when used properly.
2. Right to **information** — true labels: contents, weight, expiry date, price.
3. Right to **choose** — a variety of goods at competitive prices.
4. Right to be **heard** — complaints must be received and considered.
5. Right to **redress** — refund, replacement or repair for faulty goods.
6. Right to consumer **education** and to a **healthy environment**.

Consumer responsibilities:
1. Read labels and expiry dates; compare prices and quality before buying.
2. Keep receipts and warranties; use goods as instructed.
3. Report fake, expired or dangerous goods; do not buy obviously stolen or smuggled goods.
4. Complain politely and promptly, through the right channel.

Ways consumers are exploited:
1. Fake, substandard or expired goods; short measure (underweight/underfilled packs).
2. False advertising and misleading labels; hidden charges.
3. Hoarding and artificial scarcity to force prices up; refusal of redress.

Protection in practice:
1. **Government/law:** product standards and food/drug regulation, weights-and-measures inspection, price and labelling rules, courts for redress. (Confirm current agency names before printing — see flag 3.)
2. **Consumer associations:** groups that test goods, publish findings and press for action.
3. **Self-help:** checking labels/expiry, demanding receipts, patronising honest sellers, reporting abuse.
4. **Redress steps:** return to the seller with receipt → complain to management/association → report to the regulator → court as last resort.

Worked example — short measure:
A bag labelled 50 kg of rice is found to weigh 46 kg. Shortfall = 50 − 46 = **4 kg**, which is 4 ÷ 50 × 100 = **8%** of what was paid for. At a teaching price of ₦1,600 per kg, the buyer has lost 4 × ₦1,600 = **₦6,400** worth of rice. The receipt and the labelled bag are the evidence for redress.

Summary: Consumers have rights to safety, information, choice, hearing, redress, education and a healthy environment — and responsibilities to check, keep evidence and report abuse. Law, agencies, associations and self-help together make protection real.

Practice:
1. Define consumer protection.
2. List five consumer rights and three consumer responsibilities.
3. State four ways consumers are exploited.
4. A bottle labelled 75 cl contains 66 cl. Find the shortfall in cl and as a percentage of the label.
5. Outline the steps a consumer should take to get redress for a faulty phone bought with a receipt.

Answers:
1. Laws, agencies, associations and habits safeguarding consumers from exploitation, unsafe goods and false information.
2. Rights: safety, information, choice, hearing, redress, education, healthy environment (any five). Responsibilities: read labels, compare, keep receipts, use as instructed, report abuse (any three).
3. Any four: fake/expired goods, short measure, false advertising, hidden charges, hoarding, refusal of redress.
4. Shortfall = 75 − 66 = 9 cl; 9 ÷ 75 × 100 = 12%.
5. Return to seller with receipt → management/association complaint → regulator report → court as last resort.'),
(5, 'Banking and financial services', '["5", "Banking and financial services", "Account types, e-banking, interest", "Banking services; simple/compound interest"]'::jsonb, '- **Week 5 — Banking and financial services:** Functions of banks; current, savings and fixed-deposit accounts; cheques, transfers and e-banking safety; simple and compound interest.', 'TOPIC: Banking and financial services

Meaning: A bank is a financial institution licensed to accept deposits, keep money safely, make payments and lend money. Banking is an aid to trade because traders need safe keeping, payment without carrying cash, credit and foreign-exchange services. The Central Bank of Nigeria is the apex bank that licenses and supervises other banks and issues the naira; deposit insurance through the Nigeria Deposit Insurance Corporation (NDIC) protects depositors up to the insured limit if a bank fails (awareness level — flag 3).

Functions/services of commercial banks:
1. Accept deposits and keep money safe; pay interest on savings/fixed deposits.
2. Make payments: cheques (JSS1), transfers, cards, mobile/USSD and internet banking.
3. Lend money: loans and overdrafts to traders, farmers, manufacturers and individuals.
4. Other services: foreign exchange, safe custody of valuables/documents, standing orders, advice and references.

Types of account:
| Account | Main feature | Interest / access |
|---|---|---|
| Current account | For frequent payments by cheque/transfer; businesses use it most | Usually no interest; charges may apply; withdraw anytime |
| Savings account | For keeping money aside and building savings | Earns interest; withdrawals limited by rules |
| Fixed-deposit account | Money locked for an agreed period | Higher interest; penalty for early withdrawal |

Interest — the price of using money:
1. **Simple interest** = Principal × Rate × Time ÷ 100 (P×R×T/100), interest on the original sum only.
2. **Compound interest** adds each period''s interest to the principal, so later interest is earned on interest too; savings left untouched grow faster.

Worked examples:
1. Simple interest: ₦200,000 saved at 5% per year for 2 years. Interest = 200,000 × 5 × 2 ÷ 100 = **₦20,000**. Amount at the end = ₦200,000 + ₦20,000 = **₦220,000**.
2. Compound interest: ₦100,000 at 10% per year for 2 years. Year 1 interest = ₦10,000, balance ₦110,000. Year 2 interest = 10% of ₦110,000 = ₦11,000, balance = **₦121,000**. Compound interest earned = ₦21,000, which is ₦1,000 more than simple interest at the same rate (₦20,000).
3. Loan cost: borrowing ₦50,000 at 20% simple interest for 6 months (½ year): interest = 50,000 × 20 × 0.5 ÷ 100 = **₦5,000**; total repayment ₦55,000. Always ask the total repayment, not only the rate.

E-banking safety:
1. Never share PIN, password or one-time codes — a real bank does not ask for them by phone/message.
2. Check the account name before confirming a transfer; keep transaction alerts on.
3. Report a lost card/phone immediately so the account can be protected.

Summary: Banks keep deposits, make payments, lend and provide other services under central-bank supervision. Current accounts serve daily payments; savings and fixed deposits earn interest. Simple interest is P×R×T/100; compound interest earns interest on interest.

Practice:
1. Define a bank and state four services of commercial banks.
2. Distinguish between current, savings and fixed-deposit accounts.
3. Find simple interest on ₦80,000 at 6% per year for 3 years, and the final amount.
4. ₦50,000 is saved at 10% compound interest for 2 years. Find the balance and interest earned.
5. State three e-banking safety rules.

Answers:
1. Licensed institution accepting deposits, keeping money, making payments and lending. Services (any four): deposits, payments, loans/overdrafts, foreign exchange, safe custody, standing orders.
2. Current: frequent payments, usually no interest. Savings: earns interest, rule-limited withdrawals. Fixed deposit: locked period, higher interest.
3. Interest = 80,000 × 6 × 3 ÷ 100 = ₦14,400; amount = ₦94,400.
4. Year 1: ₦55,000. Year 2 interest ₦5,500; balance ₦60,500; interest earned ₦10,500.
5. Any three: never share PIN/codes, verify name before transfer, keep alerts on, report loss immediately.'),
(6, 'Insurance', '["6", "Insurance", "Principles, types of policy, premium and claim", "Insurance principles and types"]'::jsonb, '- **Week 6 — Insurance:** Meaning and principles (utmost good faith, insurable interest, indemnity, contribution, subrogation, proximate cause in outline); life and general insurance; premium, policy, claim.', 'TOPIC: Insurance

Meaning: Insurance is a contract in which an insurer promises to compensate the insured for specified losses, in return for regular payments called premiums. It spreads risk: many people pay small premiums into a pool, and the few who suffer the insured loss are paid from the pool. Insurance is an aid to trade because traders can take business risks knowing fire, theft or accident will not ruin them.

Key words:
1. **Insurer:** the insurance company. **Insured:** the person/business protected.
2. **Premium:** the payment for cover. **Policy:** the written contract. **Claim:** a demand for payment after an insured loss. **Sum insured:** the maximum amount covered.

Principles of insurance:
1. **Utmost good faith:** both sides must disclose all material facts honestly; hiding facts can void the policy.
2. **Insurable interest:** the insured must stand to lose financially if the event happens — you can insure your own shop, not a stranger''s.
3. **Indemnity:** for property/general insurance, compensation restores the insured to the position before the loss — no profit from a claim. (Life insurance pays an agreed sum; it is not indemnity.)
4. **Contribution:** if the same risk is insured with several insurers, they share the claim rateably (in proportion to sums insured; equal only where sums insured are equal); the insured cannot collect the full loss from each. Contribution belongs to indemnity insurance, not life assurance.
5. **Subrogation:** after paying a claim, the insurer takes over the insured''s right to recover from whoever caused the loss.
6. **Proximate cause:** the loss must be caused by the insured risk, not an unrelated cause.

Types of insurance:
| Class | Examples | What it covers |
|---|---|---|
| Life assurance | Whole life, endowment, term assurance | Whole life pays on death; endowment pays on death or at end of agreed term (savings element); term assurance pays only if death occurs within the agreed term (pure protection) |
| General insurance | Fire, burglary/theft, motor, marine, aviation, health, crop/livestock | Loss/damage to property, vehicles, goods in transit, health costs, farm risks |
| Social insurance | Pension/contributory schemes, health insurance schemes | Retirement income, medical care (awareness level) |

Worked example — premium and claim:
A shop insured against fire for ₦2,000,000 pays a premium rate of 1.5% per year.
Premium = 1.5 ÷ 100 × ₦2,000,000 = **₦30,000 per year**.
A fire later destroys stock worth ₦450,000. Under indemnity the insurer pays **₦450,000** (the actual loss, within the sum insured) — not ₦2,000,000, because insurance restores, it does not enrich. If the same shop were insured for the same risk with two insurers, contribution would split the ₦450,000 between them.

Summary: Insurance spreads risk through premiums pooled by the insurer. Utmost good faith, insurable interest and indemnity are its core principles; life assurance pays an agreed sum, general insurance restores actual loss.

Practice:
1. Define insurance, premium, policy and claim.
2. Explain utmost good faith, insurable interest and indemnity.
3. Name three types of general insurance and the risk each covers.
4. Goods worth ₦800,000 are insured at a premium rate of 2.5% per year. Find the annual premium.
5. Why can a trader not make a profit from an insurance claim? Name the principle.

Answers:
1. Insurance: contract to compensate specified losses for premiums. Premium: payment for cover. Policy: written contract. Claim: demand for payment after insured loss.
2. Utmost good faith: full honest disclosure. Insurable interest: insured must lose financially if event occurs. Indemnity: compensation restores pre-loss position, no profit.
3. Any three: fire, burglary, motor, marine, health, crop/livestock, with matching risk.
4. 2.5 ÷ 100 × ₦800,000 = ₦20,000 per year.
5. Compensation is limited to actual loss — the indemnity principle.'),
(7, 'Transport and communication', '["7", "Transport and communication", "Modes, choice of transport, business communication", "Aids to trade in use"]'::jsonb, '- **Week 7 — Transport and communication:** Modes of transport and choice factors; communication channels in business; postal, telephone and digital communication; choosing the right channel.', 'TOPIC: Transport and communication

Meaning: Transport is the movement of goods and people from one place to another. Communication is the exchange of information between people/businesses. Both are aids to trade: goods must reach markets, and buyers and sellers must reach each other with orders, prices and payment instructions.

Modes of transport:
| Mode | Strengths | Weaknesses / best for |
|---|---|---|
| Road | Flexible, door-to-door, reaches villages | Slow over long distance; traffic/road condition; bulk limits |
| Rail | Cheap for heavy bulk over long distance | Fixed routes/stations; timetable-bound |
| Water (sea/river) | Cheapest for very heavy/bulky goods; foreign trade | Slow; only where ports/waterways exist |
| Air | Fastest; valuable/perishable goods, urgent documents | Most expensive; weight/size limits |
| Pipeline | Continuous flow of oil/gas | Only for fluids; costly to build |

Choosing transport — factors: cost, speed/urgency, nature of goods (perishable, fragile, bulky, valuable), distance, availability of route/terminal, and safety. Example: fresh fish to a distant city needs speed and cold storage (air or fast refrigerated road); cement in bulk needs cheap capacity (rail, water or heavy road haulage); crude oil moves by pipeline and ship.

Worked example — cost against speed:
A trader must move 500 kg of goods. Road charges ₦120 per kg and takes 3 days; air charges ₦450 per kg and takes 1 day.
Road cost = 500 × ₦120 = **₦60,000**. Air cost = 500 × ₦450 = **₦225,000**. Difference = ₦225,000 − ₦60,000 = **₦165,000** extra for saving 2 days.
Air is worth it only if the goods would spoil, or extra sales/profit from arriving early exceed ₦165,000. (Teaching figures.)

Business communication:
1. **Written:** business letters, invoices/documents (JSS1), email, reports, notices. Written records can be filed as evidence. **Postal/courier:** letters, parcels, registered mail and post-office boxes; slower than phone/email but leaves a record.
2. **Oral:** face-to-face, telephone/voice calls, meetings — fast and personal, but follow up important agreements in writing.
3. **Digital:** email, messaging apps, websites, social media, video calls — fast and cheap, but verify identity and keep records; never send passwords/codes (Week 5).
4. Choosing a channel: urgency, cost, need for a record, distance, confidentiality and whether the receiver can access it.

Summary: Road is flexible, rail and water carry bulk cheaply, air is fast and dear, pipelines move fluids. Choose by cost, speed, goods and distance. Communication — written, oral and digital — carries orders and information; important agreements need a written record.

Practice:
1. Define transport and communication as aids to trade.
2. State one strength and one weakness of road, rail, water and air transport.
3. List five factors affecting choice of transport.
4. Moving 200 kg costs ₦90 per kg by road and ₦300 per kg by air. Find each cost and the difference.
5. A supplier agrees a price cut by phone. What should the buyer do next, and why?

Answers:
1. Transport: movement of goods/people. Communication: exchange of information. Both make trade possible across distance.
2. Road: flexible / slow, bulk limits. Rail: cheap bulk / fixed routes. Water: cheapest bulk / slow, ports only. Air: fastest / most expensive.
3. Any five: cost, speed, nature of goods, distance, route availability, safety.
4. Road = 200 × ₦90 = ₦18,000. Air = 200 × ₦300 = ₦60,000. Difference = ₦42,000.
5. Confirm in writing (letter/email) so there is filed evidence of the agreement.'),
(8, 'Ledger accounts and trial balance', '["8", "Ledger accounts and trial balance", "Posting, balancing, trial balance, errors", "Balanced accounts; trial-balance totals"]'::jsonb, '- **Week 8 — Ledger accounts and trial balance:** Posting from journals/cash book; balancing an account; meaning, purpose and preparation of a trial balance; errors it does and does not reveal.', 'TOPIC: Ledger accounts and trial balance

Meaning: The ledger (JSS1) contains all accounts of the business. Posting is transferring entries from journals and the cash book into ledger accounts. Balancing an account means finding the difference between its debit and credit totals. A trial balance is a list of all ledger balances at a date, in debit and credit columns, prepared to check arithmetical accuracy.

Balancing an account:
1. Total each side. The difference is the balance.
2. If debits exceed credits, it is a **debit balance**; if credits exceed debits, a **credit balance**.
3. Write the balance on the smaller side as "balance carried down (c/d)" to make totals equal, then bring it down on the opposite side as "balance brought down (b/d)" to start the next period.

Worked example 1 — balancing a customer''s account (A. Musa):
Debits (goods sold to Musa on credit): ₦12,500 and ₦8,000 → total ₦20,500.
Credits (Musa paid): ₦15,000 → total ₦15,000.
Balance = ₦20,500 − ₦15,000 = **₦5,500 debit balance** — Musa still owes the business ₦5,500. It is carried down on the credit side to equalise (₦15,000 + ₦5,500 = ₦20,500) and brought down as a debit balance b/d of ₦5,500 next period.

Trial balance:
1. List every account balance: assets, expenses and drawings normally debit; capital, liabilities and income normally credit.
2. Total debits must equal total credits if double entry has been recorded correctly.
3. Purpose: check arithmetical accuracy and provide figures for final accounts (trading/profit-and-loss account and balance sheet — later work).

Worked example 2 — trial balance at 31 March (teaching figures):
| Account | Debit (₦) | Credit (₦) |
|---|---|---|
| Cash in hand | 26,500 | |
| Bank | 73,500 | |
| Purchases | 60,000 | |
| Rent | 20,000 | |
| Wages | 15,000 | |
| Furniture | 45,000 | |
| Debtors (Musa and others) | 5,500 | |
| Capital | | 150,000 |
| Sales | | 85,500 |
| Creditors (Kano Stores) | | 10,000 |
| **Totals** | **245,500** | **245,500** |

Check debits: 26,500 + 73,500 + 60,000 + 20,000 + 15,000 + 45,000 + 5,500 = ₦245,500. Credits: 150,000 + 85,500 + 10,000 = ₦245,500. Totals agree. ✓

Errors and the trial balance:
1. It reveals: one-sided entries, wrong-side postings of one entry, addition errors, different debit/credit amounts.
2. It does **not** reveal: complete omission of a transaction, entry in the wrong account of the same class, compensating errors that cancel out, or an original wrong figure copied to both sides. Agreement is good evidence, not proof that everything is correct.

Summary: Posting fills ledger accounts; balancing finds what each account owes or is owed. The trial balance lists all balances — equal debit and credit totals check arithmetic, but some errors still hide.

Practice:
1. Define posting, balancing and trial balance.
2. A supplier''s account has credits of ₦40,000 and ₦10,000 and debits (payments) of ₦35,000. Find the balance and state debit or credit.
3. State which side (debit/credit) each normally appears on in a trial balance: (a) capital, (b) rent, (c) sales, (d) furniture, (e) creditors.
4. Trial-balance debits total ₦180,000 and credits ₦172,500. What is the difference, and what does it tell you?
5. Name two errors a trial balance reveals and two it does not reveal.

Answers:
1. Posting: transferring journal/cash-book entries to ledger accounts. Balancing: finding the difference between debit and credit totals. Trial balance: list of all ledger balances in debit/credit columns to check accuracy.
2. Credits ₦50,000 − debits ₦35,000 = ₦15,000 credit balance (business owes the supplier).
3. (a) Credit; (b) debit; (c) credit; (d) debit; (e) credit.
4. Difference = ₦7,500; an arithmetical/posting error exists and must be found before final accounts.
5. Reveals: one-sided entry, addition error (any two). Does not reveal: complete omission, compensating errors, wrong account same class, original wrong figure both sides (any two).'),
(9, 'Petty cash and office practice', '["9", "Petty cash and office practice", "Imprest system, filing, office documents in use", "Petty-cash book; filing systems"]'::jsonb, '- **Week 9 — Petty cash and office practice:** Imprest system and petty-cash book; filing systems; incoming/outgoing mail and office routines in outline.', 'TOPIC: Petty cash and office practice

Meaning: Petty cash is a small fund for minor daily expenses — transport, postage, stationery, refreshments — too small for cheque/transfer each time. A petty-cash book records these payments, usually with analysis columns. Office practice is the organised routine of handling documents, mail, filing and records so work can be found and checked.

The imprest system:
1. The petty cashier is given a fixed **float (imprest)** at the start, e.g. ₦20,000.
2. Every payment needs a voucher/receipt and is entered in the petty-cash book.
3. At the end of the period, the cashier is reimbursed exactly the amount spent, restoring the float to ₦20,000. Cash in box + vouchers must always equal the float — that equality is the control (assuming every payment is vouchered and there are no IOUs/advances).

Worked example — one week of petty cash (float ₦20,000):
| Payment | ₦ |
|---|---|
| Transport | 4,500 |
| Stationery | 3,250 |
| Postage/courier | 2,000 |
| Refreshments for visitors | 2,500 |
| Cleaning materials | 1,500 |
| **Total spent** | **13,750** |

Check: 4,500 + 3,250 + 2,000 + 2,500 + 1,500 = ₦13,750. Cash left = ₦20,000 − ₦13,750 = **₦6,250**. Reimbursement = **₦13,750**, restoring the float: ₦6,250 + ₦13,750 = ₦20,000. ✓ Control check: cash ₦6,250 + vouchers ₦13,750 = ₦20,000 float.

Filing systems:
1. **Alphabetical:** by name (customers, suppliers) — easy to find by name.
2. **Numerical:** by number (invoice numbers) — precise, needs an index.
3. **Chronological:** by date — for diaries, daily records.
4. **Subject/geographical:** by topic or place — for project/branch files.
Good filing is accurate, quick to retrieve, safe from loss/fire/water, and confidential files are locked/access-controlled, whether paper or digital folders with the same logic and backups.

Office routines (outline):
1. Incoming mail: open, date-stamp, record, distribute, file. Outgoing mail: check, sign, copy filed, record before dispatch.
2. Every document from JSS1 (invoice, receipt, credit/debit note, cheque record) is filed by number/date so journals and ledger postings (Week 8) can be traced back to evidence.

Summary: Petty cash under imprest keeps small spending controlled: cash plus vouchers always equals the float, and reimbursement equals spending. Filing — alphabetical, numerical, chronological or subject — makes documents findable, safe and traceable.

Practice:
1. Define petty cash and the imprest system.
2. Float is ₦15,000. Payments: ₦3,000, ₦2,500, ₦1,750 and ₦2,750. Find total spent, cash left and reimbursement.
3. Name four filing systems and one use of each.
4. State three qualities of a good filing system.
5. Why must every petty-cash payment have a voucher?

Answers:
1. Petty cash: small fund for minor expenses. Imprest: fixed float restored by reimbursing exactly the amount spent; cash + vouchers = float.
2. Spent = ₦10,000. Cash left = ₦5,000. Reimbursement = ₦10,000 (restores ₦15,000).
3. Alphabetical (customer names), numerical (invoice numbers), chronological (dated records), subject/geographical (projects/branches).
4. Any three: accurate, quick retrieval, safe, confidential/access-controlled, backed up.
5. Vouchers prove payments, support the reimbursement claim and make the cash-plus-vouchers control check possible.'),
(10, 'Revision', '["10", "Revision", "Weeks 1–9 consolidated; mixed practice", "Whole-term BECE-style practice"]'::jsonb, '- **Week 10 — Revision:** No new topic. Definitions, tables, interest/premium/balance-of-trade calculations, trial balance and petty-cash practice across Weeks 1–9.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision is the organised re-study of the term''s work to fix definitions, tables and calculations before examination. No new topic is introduced this week.

Revision map:
1. **Trade and distribution (Weeks 1–2):** home/foreign, visible/invisible, balance of trade; chain of distribution; wholesaler/retailer functions and margins.
2. **Marketing and consumers (Weeks 3–4):** 4Ps, market research, warehousing/advertising; consumer rights, exploitation, protection and redress.
3. **Aids to trade in finance and movement (Weeks 5–7):** bank accounts and interest; insurance principles/types/premium; transport choice and communication channels.
4. **Records advanced (Weeks 8–9):** posting and balancing; trial balance and its limits; petty-cash imprest and filing.

Common examination traps:
1. Calling commerce the same as trade: commerce = trade + aids to trade.
2. Reversing balance of trade: exports − imports; positive is surplus.
3. Saying the middleman''s margin is pure profit: it pays for storage, transport, credit and risk before profit.
4. Simple vs compound interest: compound earns interest on interest — state which is asked.
5. Claiming insurance pays the sum insured for every loss: indemnity pays actual loss up to the sum insured (life assurance excepted).
6. Saying equal trial-balance totals prove no errors: omission and compensating errors still hide.
7. Reimbursing petty cash by the float instead of by the amount spent.

Summary: The term moves goods from producer to consumer — through trade, distribution, marketing and consumer protection — supported by banking, insurance, transport and communication, and proved by balanced ledger accounts, a trial balance and controlled petty cash. JSS3 BECE work builds directly on these definitions and calculations.

Practice (mixed, BECE style):
1. Commerce is best defined as (a) buying and selling only (b) trade plus aids to trade (c) production of goods (d) foreign trade only.
2. Exports ₦720 billion, imports ₦640 billion: balance of trade is (a) ₦80bn deficit (b) ₦80bn surplus (c) ₦1,360bn surplus (d) zero.
3. Which is NOT a function of a wholesaler? (a) breaking bulk (b) warehousing (c) selling single items to consumers (d) giving retailers credit.
4. Simple interest on ₦120,000 at 5% for 2 years is (a) ₦6,000 (b) ₦12,000 (c) ₦24,000 (d) ₦132,000.
5. A trial balance agrees. State two errors that may still exist.
6. Petty-cash float ₦25,000, spent ₦17,400: find cash left and reimbursement.

Answers:
1. (b).
2. (b) ₦720bn − ₦640bn = ₦80bn surplus.
3. (c).
4. (b) 120,000 × 5 × 2 ÷ 100 = ₦12,000.
5. Any two: complete omission, compensating errors, wrong account same class, original wrong figure on both sides.
6. Cash left = ₦25,000 − ₦17,400 = ₦7,600. Reimbursement = ₦17,400.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'business-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'intermediate-science', 'Intermediate Science', 'science', 7, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** JSS2 Second Term progression is assumed after JSS1 coverage (measurement and laboratory safety, states of matter, mixtures and separation, classification and cells, nutrition and food chains, body systems and health, energy forms and heat/light/sound, circuits and magnets, soil/water cycle/weather/pollution) and JSS2 First Term foundations. JSS1 topics are not repeated here except in brief recap lines where a new topic builds on them.\n- Subject naming follows the current BEC usage “Intermediate Science” for JSS; some school documents may still say Basic Science/Technology — management to confirm the label used on report cards.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC BEC document and approved textbook before printing.\n- **Reproduction flag (Week 3):** puberty and human reproduction are treated factually and age-appropriately as BECE content; management/parents'' guidance for the school should be confirmed before use, and any diagrams used in class should follow school policy.\n- Practical work described here is content knowledge; any live practical must follow the school laboratory safety rules and supervision arrangements. Acid/alkali and heating work in Week 2 requires supervised handling and eye protection; no experiment in this file requires hazardous chemicals beyond dilute school-laboratory reagents.\n- Earth/rocks/solar-system topics are assumed to fall in another term; confirm placement against the approved scheme.\n- Week 10 is revision only; no new topic.\n- BECE progression: symbol equations, quantitative relationships (pressure, work, power, electrical energy, wave speed) and multi-step explanations — the step from JSS1 definitions toward BECE application.\n- Content-only subject notes in plain language."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Atoms, elements, compounds and the periodic table', '["1", "Atoms, elements, compounds and the periodic table", "Matter"]'::jsonb, '### Week 1 — Atoms, elements, compounds and the periodic table
- Subtopics: atom structure (protons, neutrons, electrons); atomic and mass numbers; elements and symbols; molecules; compounds versus mixtures; formulae; periodic table groups/periods and metal/non-metal pattern.', '**TOPIC:** The particles that make up all substances.
*Brief recap:* JSS1 described matter as particles in solids, liquids and gases; this week looks inside the particles.

#### Meaning
An **atom** is the smallest particle of an element that keeps the element''s identity in chemical reactions. An **element** contains only one kind of atom (oxygen, iron, carbon). A **compound** contains two or more elements chemically joined in fixed proportions (water H₂O, carbon dioxide CO₂) and has properties different from its elements. A **molecule** is two or more atoms joined together (O₂, H₂O).

#### Structure of the atom
| Particle | Charge | Relative mass | Position |
|---|---|---|---|
| Proton | +1 | 1 | Nucleus |
| Neutron | 0 | 1 | Nucleus |
| Electron | −1 | Almost 0 (about 1/1840) | Shells around nucleus |

**Atomic number** = number of protons (defines the element). **Mass number** = protons + neutrons. In a neutral atom, electrons = protons. Example: carbon-12 has 6 protons, 6 neutrons, 6 electrons; atomic number 6, mass number 12. Labelled diagram description: small central circle labelled nucleus (protons + neutrons), with concentric circles around it labelled electron shells, small dots on the shells labelled electrons.

#### Symbols and formulae
Each element has a symbol: H hydrogen, O oxygen, C carbon, N nitrogen, Na sodium, Ca calcium, Fe iron, Cu copper, Zn zinc, Cl chlorine, S sulphur, P phosphorus, K potassium, Mg magnesium, Al aluminium, Ag silver, Au gold. One capital letter, sometimes with a small second letter.
Formulae show atoms in a compound: H₂O (2 hydrogen, 1 oxygen), CO₂, NaCl (sodium chloride), CaCO₃ (calcium carbonate: 1 calcium, 1 carbon, 3 oxygen), H₂SO₄ (sulphuric acid: 2 H, 1 S, 4 O). The small number counts atoms of the element before it.

#### Compounds versus mixtures
| Feature | Compound | Mixture |
|---|---|---|
| Joining | Chemical bonds, fixed ratio | Physically mixed, any ratio |
| Properties | Different from elements | Elements keep their properties |
| Separation | Chemical methods only | Physical methods (JSS1 Week 3) |
| Example | Water from hydrogen + oxygen | Salt water, air |

#### Periodic table
Elements are arranged in order of atomic number in **periods** (rows) and **groups** (columns) of similar properties. Metals are mainly on the left (shiny, conduct heat/electricity, malleable); non-metals on the right (dull, poor conductors, brittle solids or gases). Group 1 metals (sodium, potassium) are very reactive; Group 18 noble gases (helium, neon, argon) are unreactive. Hydrogen is a non-metal gas; mercury is a liquid metal.

#### Summary points
- Protons define the element; neutral atoms have equal protons and electrons.
- Formula subscripts count atoms; symbols have one capital letter.
- Compounds: fixed ratio, new properties; mixtures: any ratio, old properties.

#### Practice exercises
1. An atom has 8 protons, 8 neutrons: atomic number, mass number, electrons if neutral? 2. Atoms in Ca(OH)₂ of each element. 3. Compound or mixture: air; carbon dioxide. 4. Symbol for iron and for sodium.

**Answers:** 1. Atomic number 8 (oxygen), mass number 16, 8 electrons. 2. Ca 1, O 2, H 2 (bracket multiplied by 2). 3. Mixture; compound. 4. Fe; Na.'),
(2, 'Chemical reactions, acids, bases and indicators', '["2", "Chemical reactions, acids, bases and indicators", "Matter"]'::jsonb, '### Week 2 — Chemical reactions, acids, bases and indicators
- Subtopics: word and symbol equations; balancing simple equations; conservation of mass; acids and alkalis, pH scale, indicators; neutralisation and salts; reactions of acids with metals/carbonates awareness.', '**TOPIC:** Writing reactions and measuring acidity.

#### Equations
A **chemical equation** summarises a reaction. Reactants (starting substances) → products (new substances). Word equation: *magnesium + oxygen → magnesium oxide*. Symbol equation must **balance**: the same number of each atom on both sides, because atoms are rearranged, not created or destroyed (**conservation of mass**).
**Worked example:** Hydrogen + oxygen → water. Unbalanced: H₂ + O₂ → H₂O (2 oxygen atoms left, 1 right). Balanced: **2H₂ + O₂ → 2H₂O** (4 H and 2 O each side). Change only the large numbers in front (coefficients), never the subscripts.
Other examples: C + O₂ → CO₂; Zn + 2HCl → ZnCl₂ + H₂ (acid + metal → salt + hydrogen; bubbles of gas, a JSS1 chemical-change sign). State symbols awareness: (s) solid, (l) liquid, (g) gas, (aq) dissolved in water.

#### Acids, bases and pH
**Acids** taste sour in foods (citric acid in lemon, ethanoic acid in vinegar) and turn blue litmus red; laboratory acids (hydrochloric, sulphuric, nitric) are corrosive and never tasted. **Bases** neutralise acids; soluble bases are **alkalis** (sodium hydroxide, potassium hydroxide, ammonia solution) and turn red litmus blue; they feel soapy and are also corrosive when concentrated.
The **pH scale** runs 0–14: below 7 acidic, 7 neutral, above 7 alkaline. Lower pH = more acidic solution. **Indicators** change colour with pH: litmus (red in acid, blue in alkali), methyl orange, phenolphthalein (colourless in acid, pink in alkali), and **universal indicator**, which gives a range of colours matched to a pH chart. Natural indicators include hibiscus (zobo) extract and turmeric.

| Substance | Approx. pH | Nature |
|---|---|---|
| Lemon juice | 2 | Acidic |
| Vinegar | 3 | Acidic |
| Pure water | 7 | Neutral |
| Soap solution | 9–10 | Alkaline |
| Sodium hydroxide solution | 13–14 | Strongly alkaline |

#### Neutralisation and salts
Acid + alkali → salt + water. Example: HCl + NaOH → NaCl + H₂O. Acid + carbonate → salt + water + carbon dioxide (fizzing). Neutralisation is used in treating acidic soil with lime, antacid tablets for excess stomach acid, and treating factory waste before discharge. A **salt** is the compound formed when the hydrogen of an acid is replaced by a metal: chlorides from hydrochloric acid, sulphates from sulphuric acid, nitrates from nitric acid.

#### Summary points
- Balance equations by coefficients; atoms and mass are conserved.
- pH < 7 acid, 7 neutral, > 7 alkaline; indicators show pH by colour.
- Acid + alkali → salt + water (neutralisation).

#### Practice exercises
1. Balance: CH₄ + O₂ → CO₂ + H₂O. 2. pH 4 and pH 11: which is acidic, which alkaline? 3. Product names: sulphuric acid + sodium hydroxide → ? + water. 4. Indicator colour: phenolphthalein in alkali.

**Answers:** 1. CH₄ + 2O₂ → CO₂ + 2H₂O. 2. pH 4 acidic; pH 11 alkaline. 3. Sodium sulphate. 4. Pink.'),
(3, 'Reproduction in plants and animals; human reproduction and puberty', '["3", "Reproduction in plants and animals; human reproduction and puberty", "Living things"]'::jsonb, '### Week 3 — Reproduction in plants and animals; human reproduction and puberty
- Subtopics: flower structure; pollination and fertilisation; seed and fruit formation, dispersal; asexual reproduction awareness; puberty changes; male/female reproductive systems in outline; fertilisation, gestation and birth in outline; menstrual cycle awareness.', '**TOPIC:** How new organisms are produced. (See reproduction flag at the head of this file.)

#### Flowering plants
The flower is the reproductive organ. Male part (**stamen**: anther making pollen, filament stalk); female part (**carpel/pistil**: stigma receiving pollen, style, ovary containing ovules). Petals attract insects; sepals protect the bud. Labelled diagram description: central carpel with stigma at top, style below, swollen ovary at base; stamens around it with anthers on filaments; petals outside, sepals beneath.
**Pollination** is transfer of pollen from anther to stigma: by insects (bright, scented, sticky pollen) or wind (small dull flowers, light powdery pollen, feathery stigma). Self-pollination is within one flower/plant; cross-pollination between plants gives more variety.
**Fertilisation** follows: a pollen tube grows to an ovule and the male nucleus joins the female nucleus (egg cell), forming a zygote. The ovule becomes the **seed**; the ovary wall becomes the **fruit**. Seed dispersal — wind (wings, parachutes), animals (hooks, edible fruit), water (floating, waterproof coat), explosion (pods splitting) — spreads offspring away from the parent to reduce competition.
Asexual reproduction (awareness) produces identical offspring from one parent: runners (strawberry), tubers (yam, Irish potato), bulbils, and stem cuttings (cassava, sugar cane) used by farmers.

#### Animals and humans
In animals, reproduction is usually sexual: a male gamete (sperm) fertilises a female gamete (egg/ovum). **Puberty** is the stage when the body matures for reproduction, driven by hormones: growth spurt, body hair, voice deepening and sperm production in boys; breast development, widening hips and start of menstruation in girls; increased sweating and skin oil in both. Changes happen at different ages and are normal.
In outline: testes produce sperm; ovaries release ova, usually one per month in the **menstrual cycle** (about 28 days, varying between individuals). **Fertilisation** normally occurs in the oviduct (fallopian tube); the zygote divides and implants in the uterus lining. During **gestation** (pregnancy, about 9 months in humans) the embryo/fetus receives oxygen and food from the mother through the placenta and umbilical cord. Birth follows, then breastfeeding provides nutrition and antibodies. Personal hygiene, respect for privacy and consent, and accurate information from trusted adults/health workers are part of healthy development.

#### Summary points
- Pollination moves pollen; fertilisation joins nuclei; ovule → seed, ovary → fruit.
- Dispersal reduces competition between parent and offspring.
- Puberty is hormone-driven maturation; fertilisation + implantation + gestation produce a baby.

#### Practice exercises
1. Male and female parts of a flower, with their jobs. 2. Pollination by wind: two flower features. 3. What do ovule and ovary become after fertilisation? 4. Where does human fertilisation normally occur, and where does the embryo develop?

**Answers:** 1. Stamen (anther makes pollen); carpel (stigma receives pollen, ovary holds ovules). 2. Any two: small dull petals/no scent, light powdery pollen, feathery stigma, anthers hanging outside. 3. Seed; fruit. 4. Oviduct (fallopian tube); uterus.'),
(4, 'Transport in living things', '["4", "Transport in living things", "Living things"]'::jsonb, '### Week 4 — Transport in living things
- Subtopics: xylem and phloem; transpiration and its factors; root hair absorption; blood components; heart structure and double circulation; blood vessels revisited in function; pulse and exercise link.', '**TOPIC:** Moving water, food and gases around plants and the human body.
*Brief recap:* JSS1 met the circulatory system and leaf structure; this week details the transport tissues and the heart.

#### Transport in plants
| Tissue | Carries | Direction | Living/dead |
|---|---|---|---|
| Xylem | Water and mineral salts | Roots → stem → leaves (up) | Dead, hollow tubes strengthened with lignin |
| Phloem | Dissolved food (sugars) | Leaves → growing/storage parts | Living cells |

Root hair cells absorb water by **osmosis** (water moving from dilute soil solution into the more concentrated root cell) and mineral salts by active uptake. **Transpiration** is loss of water vapour from leaves, mainly through stomata; it pulls water up the xylem (transpiration stream), cools the leaf and delivers minerals. Rate increases with higher temperature, brighter light, moving air and low humidity; it decreases when stomata close in drought. Wilting occurs when water loss exceeds absorption. Labelled diagram description: root hairs at bottom, xylem vessels drawn as continuous tubes up stem into leaf veins, arrows up; phloem beside xylem with arrows from leaf down to fruit/root; water-vapour arrows leaving the leaf surface.

#### Blood and the heart
Blood components: **red blood cells** (haemoglobin carries oxygen; no nucleus, biconcave disc), **white blood cells** (fight disease — engulf microbes, make antibodies), **platelets** (clotting), **plasma** (liquid carrying dissolved food, carbon dioxide, hormones, waste and heat).
The heart has four chambers: right atrium and ventricle pump deoxygenated blood to the lungs; left atrium and ventricle (thickest wall) pump oxygenated blood to the body. Valves prevent backflow. This **double circulation** (heart → lungs → heart → body) keeps oxygenated and deoxygenated blood separate and pressure high. Labelled diagram description: heart outline, two upper atria, two lower ventricles, thick left-ventricle wall on the viewer''s right, valves between chambers, aorta arching from the top, vena cava entering the right atrium, pulmonary artery and vein at the top.
**Pulse** is the surge in arteries with each heartbeat; resting pulse is about 60–100 beats per minute, generally higher in children and young teenagers than in adults, rising with exercise as muscles demand more oxygen and glucose and produce more carbon dioxide.

#### Summary points
- Xylem up (water/minerals, dead); phloem from leaves (food, living).
- Transpiration pulls the water stream; osmosis absorbs at root hairs.
- Double circulation separates oxygenated and deoxygenated blood.

#### Practice exercises
1. Which tissue carries sugars from leaves to roots? 2. Two factors that increase transpiration. 3. Blood component carrying oxygen; component for clotting. 4. Why is the left ventricle wall thickest?

**Answers:** 1. Phloem. 2. Any two: heat, light, wind, dry air. 3. Red blood cells (haemoglobin); platelets. 4. It pumps blood around the whole body against high pressure.'),
(5, 'Ecology II: adaptations, interdependence and nutrient cycles', '["5", "Ecology II: adaptations, interdependence and nutrient cycles", "Living things / Environment"]'::jsonb, '### Week 5 — Ecology II: adaptations, interdependence and nutrient cycles
- Subtopics: structural/behavioural adaptations; competition, predation, symbiosis; population and community; carbon cycle; nitrogen cycle in outline; human effects — deforestation, climate change awareness, conservation measures.', '**TOPIC:** How organisms fit their environment and recycle materials.
*Brief recap:* JSS1 covered food chains, webs and ecosystems; this week adds adaptation and cycles.

#### Adaptations and relationships
An **adaptation** is a feature helping survival and reproduction: structural (cactus thick stem storing water, reduced leaves; fish gills and streamlined body; camel wide feet and fat-storing hump), behavioural (nocturnal hunting, migration, hibernation), physiological (desert animals producing concentrated urine). Adaptations match habitat pressures: water shortage, temperature, predators, food type.
Relationships: **competition** (same resource — light, food, mates; within or between species), **predation** (predator eats prey; numbers of each affect the other), **symbiosis** — mutualism both benefit (bees and flowers; nitrogen-fixing bacteria in legume roots), commensalism one benefits, other unaffected, parasitism one benefits, host harmed (ticks, tapeworm). A **population** is one species in an area; a **community** is all populations together.

#### Nutrient cycles
**Carbon cycle:** photosynthesis removes CO₂ into plant compounds; feeding passes carbon to animals; respiration returns CO₂; decomposition and burning of fuels (combustion) release CO₂; dead remains may form fossil fuels over millions of years. Labelled diagram description: sun over tree with CO₂ arrow in (photosynthesis), animal eating plant, respiration arrows out from plant and animal, dead matter to decomposers in soil, factory chimney releasing CO₂.
**Nitrogen cycle (outline):** plants absorb nitrates from soil to make proteins; animals obtain protein by eating plants/animals; waste and dead matter are broken down by decomposers; nitrogen-fixing bacteria (in legume root nodules and soil) convert nitrogen gas from air into compounds plants can use; fertilisers and manure add nitrates, but excess washes into water causing algal growth (eutrophication awareness).
Human effects: deforestation removes photosynthesis and habitats and increases erosion and flooding; burning fossil fuels raises CO₂, strengthening the greenhouse effect and climate change (hotter, less predictable rainfall); conservation responses include afforestation, protecting habitats, renewable energy, recycling and sustainable farming.

#### Summary points
- Adaptation = feature matched to survival pressure; name feature + benefit.
- Competition, predation and symbiosis link populations in a community.
- Carbon and nitrogen cycle between air, organisms and soil; humans can unbalance them.

#### Practice exercises
1. Two cactus adaptations and their benefits. 2. Relationship: bacteria in bean root nodules fixing nitrogen for the plant, receiving sugars. 3. Two processes returning CO₂ to air. 4. Why does deforestation increase flooding?

**Answers:** 1. Thick stem stores water; spines/reduced leaves cut water loss (also deter animals). 2. Mutualism (symbiosis). 3. Respiration; combustion/decomposition. 4. Fewer roots/leaves to intercept and absorb rain; soil erodes and water runs off faster.'),
(6, 'Forces, pressure, work, power and simple machines', '["6", "Forces, pressure, work, power and simple machines", "Energy"]'::jsonb, '### Week 6 — Forces, pressure, work, power and simple machines
- Subtopics: force types and measurement; friction revisited in application; pressure = force/area; work = force × distance; power; levers, pulleys, inclined plane; mechanical advantage, velocity ratio, efficiency.', '**TOPIC:** Pushes, pulls and making work easier.

#### Forces and pressure
A **force** is a push or pull, measured in newtons (N) with a spring balance/newton meter. Types: gravitational (weight), friction, tension, compression, magnetic, electrostatic, upthrust. Balanced forces: no change in motion; unbalanced force: acceleration or change of direction. **Friction** opposes motion between surfaces — useful for walking and brakes, wasteful as heat in engines; reduced by lubrication, smooth surfaces, wheels/bearings, streamlining.
**Pressure = force ÷ area**, in pascals (Pa = N/m²). **Worked example 1:** A force of 200 N on area 0.5 m²: pressure = 200 ÷ 0.5 = **400 Pa**. Sharp knives and drawing pins concentrate force on small area (high pressure); wide tyres, snowshoes and building foundations spread load (low pressure). Pressure in liquids increases with depth; air pressure is shown by a barometer (JSS1 weather).

#### Work and power
**Work done = force × distance moved in the direction of the force**, in joules (J). **Example 2:** Pushing with 50 N over 6 m: work = 50 × 6 = **300 J**. No movement, no work done on the object, however tiring.
**Power = work ÷ time**, in watts (W). **Example 3:** 300 J in 10 s: power = **30 W**. (Awareness only: one horsepower ≈ 746 W.)

#### Simple machines
Machines multiply force or change its direction; they do not create energy.
- **Lever:** effort, load and fulcrum (pivot). By the principle of moments (lever law), load × load distance = effort × effort distance when the lever balances. **Example 4:** Load 20 N at 0.3 m from fulcrum; effort at 0.6 m: effort = 20 × 0.3 ÷ 0.6 = **10 N**.
- **Pulley system:** more supporting ropes, less effort, more rope pulled.
- **Inclined plane (ramp):** longer, gentler slope needs less effort over greater distance.
**Mechanical advantage MA = load ÷ effort.** **Velocity ratio VR = distance moved by effort ÷ distance moved by load.** **Efficiency = MA ÷ VR × 100%** (always below 100% because of friction).
**Example 5:** Load 400 N, effort 100 N: MA = 4. If VR = 5, efficiency = 4/5 × 100 = **80%**.
Labelled diagram description (lever): horizontal bar on a triangular fulcrum; load box hanging on the short side, downward effort arrow on the long side, distances marked from fulcrum.

#### Summary points
- Pressure = F/A; work = F × d; power = work/time; state units Pa, J, W.
- Machines trade distance for force; efficiency is always below 100%.
- MA = load/effort; VR = effort distance/load distance.

#### Practice exercises
1. Pressure: 600 N on 2 m². 2. Work: 80 N over 5 m; power if done in 8 s. 3. MA: load 900 N, effort 300 N. 4. Efficiency if MA = 3, VR = 4.

**Answers:** 1. 300 Pa. 2. 400 J; 50 W. 3. 3. 4. 75%.'),
(7, 'Waves II: refraction, lenses, sound calculations', '["7", "Waves II: refraction, lenses, sound calculations", "Energy"]'::jsonb, '### Week 7 — Waves II: refraction, lenses, sound calculations
- Subtopics: wave terms (wavelength, frequency, amplitude, period); wave speed v = fλ; reflection of sound and echo distance; refraction of light; convex/concave lenses and uses; dispersion awareness.', '**TOPIC:** Wave measurements and bending of light.
*Brief recap:* JSS1 covered reflection, shadows, pitch and loudness.

#### Wave terms and speed
A **wave** transfers energy without transferring matter. **Wavelength λ** is distance between matching points (crest to crest); **frequency f** is waves per second in hertz (Hz); **amplitude** is maximum displacement (loudness/brightness link); **period T** = 1/f. **Wave speed v = f × λ.**
**Worked example 1:** f = 50 Hz, λ = 0.4 m: v = 50 × 0.4 = **20 m/s**.
Labelled diagram description: smooth up-down curve with crest and trough labelled, double arrow between two crests labelled wavelength, vertical arrow from centre line to crest labelled amplitude.
Sound travels about 340 m/s in air. **Echo distance:** sound goes and returns, so distance = speed × time ÷ 2. **Example 2:** Echo heard after 2 s: distance = 340 × 2 ÷ 2 = **340 m**. Echoes are used in sonar and ultrasound scanning.

#### Refraction and lenses
**Refraction** is bending of light when it passes between materials of different optical density (air to glass/water): it bends toward the normal entering the denser material, away leaving it. Effects: a pool looks shallower than it is; a straight stick looks bent in water; a coin in a cup becomes visible when water is poured in.
A **convex (converging) lens** is thick in the middle, brings parallel rays to a focus, and is used in magnifying glasses, cameras, projectors and correcting long sight. A **concave (diverging) lens** is thin in the middle, spreads rays, and corrects short sight. Labelled diagram description: vertical convex lens, three horizontal parallel rays from the left bending through the lens to meet at a point labelled principal focus F on the right; concave lens beside it with rays spreading as if from a focus on the left.
**Dispersion (awareness):** a prism splits white light into the spectrum red, orange, yellow, green, blue, indigo, violet; rainbows form by dispersion in raindrops. Primary colours of light: red, green, blue.

#### Summary points
- v = fλ; echo distance halves the go-and-return path.
- Refraction bends light at a boundary; pools look shallower.
- Convex converges (long sight), concave diverges (short sight).

#### Practice exercises
1. Wave speed: f = 200 Hz, λ = 1.7 m. 2. Echo time 0.5 s, speed 340 m/s: distance to cliff. 3. Lens for short sight. 4. Why does a swimming pool look shallower?

**Answers:** 1. 340 m/s. 2. 340 × 0.5 ÷ 2 = 85 m. 3. Concave (diverging). 4. Light from the pool floor refracts away from the normal leaving water, so the floor appears raised.'),
(8, 'Electricity II: resistance, electrical power and energy', '["8", "Electricity II: resistance, electrical power and energy", "Energy"]'::jsonb, '### Week 8 — Electricity II: resistance, electrical power and energy
- Subtopics: resistance factors; resistors in series and parallel; electrical power P = VI; energy in kilowatt-hours and cost; fuses and earthing; static electricity awareness.', '**TOPIC:** Controlling current and paying for electrical energy.
*Brief recap:* JSS1 met series/parallel circuits, V = IR, conductors/insulators and electromagnets.

#### Resistance
**Resistance** opposes current, in ohms (Ω). For a wire, resistance increases with **length**, decreases with **thickness** (cross-sectional area), depends on **material** (copper low, nichrome high — used in heating elements) and rises with temperature for most metals. Variable resistors (rheostats) control current in radios and dimmers.
Resistors in **series**: R = R₁ + R₂. Example: 4 Ω + 6 Ω = **10 Ω**.
Resistors in **parallel** give more paths for current, so total resistance falls below the smallest resistor. For two resistors, R = (R₁ × R₂) ÷ (R₁ + R₂). **Worked example 1:** 6 Ω and 3 Ω in parallel: R = (6 × 3) ÷ (6 + 3) = 18 ÷ 9 = **2 Ω** — less than either resistor, because there are more paths.

#### Power and energy
**Electrical power P = V × I**, in watts. **Example 2:** A 240 V appliance taking 5 A: P = 240 × 5 = **1,200 W = 1.2 kW**.
**Energy = power × time.** Electricity is billed in **kilowatt-hours (kWh)**, often called units: 1 kWh = 1 kW used for 1 hour.
**Example 3:** The 1.2 kW appliance runs 5 hours: energy = 1.2 × 5 = **6 kWh**. At ₦80 per kWh, cost = 6 × 80 = **₦480**. (Tariff used for calculation practice; actual tariffs vary.)
Energy-saving: LED bulbs, switching off unused appliances, efficient fridges, and solar options reduce bills and demand.

#### Safety: fuses, earthing, static
A **fuse** is a thin wire that melts and breaks the circuit if current is too large, protecting wiring from overheating and fire; fuse rating is chosen just above the normal working current (a 5 A appliance takes a 5 A fuse; a standard 13 A plug fuse is for larger appliances up to 13 A). **Earthing** connects metal casing to earth so fault current flows safely away and blows the fuse instead of passing through a person. Double-insulated appliances need no earth wire. Circuit breakers do the fuse''s job and can be reset.
**Static electricity (awareness):** rubbing transfers electrons; like charges repel, unlike attract — seen in crackling clothes, lightning (a huge discharge, dangerous: avoid open fields, tall trees and water during storms) and photocopiers.

#### Summary points
- Series resistance adds; parallel resistance is less than the smallest.
- P = VI; energy in kWh = kW × hours; cost = units × tariff.
- Fuse melts on excess current; earth wire protects the user.

#### Practice exercises
1. Series: 5 Ω + 7 Ω. 2. Power: 12 V, 3 A. 3. Energy: 2 kW heater for 3 hours; cost at ₦70/kWh. 4. Job of an earth wire.

**Answers:** 1. 12 Ω. 2. 36 W. 3. 6 kWh; ₦420. 4. Carries fault current safely to earth, blowing the fuse and protecting the user from shock.'),
(9, 'Microorganisms, disease, immunity and food hygiene', '["9", "Microorganisms, disease, immunity and food hygiene", "Living things / Health"]'::jsonb, '### Week 9 — Microorganisms, disease, immunity and food hygiene
- Subtopics: bacteria, viruses, fungi, protozoa; useful and harmful microorganisms; disease transmission and vectors; immunity, vaccination, antibodies; food spoilage and preservation; personal and environmental hygiene in depth.', '**TOPIC:** Microscopic life, infection and defence.

#### Meaning and groups
**Microorganisms** are living things too small to see without a microscope: **bacteria** (single cells; some cause cholera, typhoid, tuberculosis), **viruses** (smaller, need living cells to reproduce; influenza, measles, HIV), **fungi** (yeast, moulds; ringworm, athlete''s foot), **protozoa** (single-celled animals; *Plasmodium* causing malaria, carried by mosquitoes). Growth needs food, moisture, warmth and suitable pH; extreme heat kills most microbes, cold slows them.
Useful roles: yeast in bread and brewing (fermentation produces CO₂/alcohol), bacteria making yoghurt and cheese, decomposers recycling nutrients (Week 5), nitrogen-fixing bacteria, and production of antibiotics and insulin. Harmful roles: disease, food spoilage, material decay.

#### Transmission and prevention
Pathogens spread by contaminated water/food (cholera, typhoid), air droplets (tuberculosis, influenza), vectors (mosquito–malaria, tsetse fly–sleeping sickness), contact and body fluids, and contaminated objects. Prevention breaks the chain: safe water and sanitation, handwashing with soap, covering coughs, mosquito nets and draining stagnant water, safe food handling, and vaccination.
**Immunity** is resistance to a disease. White blood cells engulf pathogens and produce **antibodies** that attack specific microbes. **Vaccination** introduces a harmless form/part of a pathogen so the body makes antibodies and memory cells in advance; later infection is met quickly. Natural immunity follows recovery from some diseases; maternal antibodies pass to babies, including through breast milk.

#### Food hygiene and preservation
Spoilage is caused by microbes and enzymes: souring, mould, slime, bad smells. Preservation slows or stops microbial growth: cooking/boiling, refrigeration/freezing, drying (stockfish, dried pepper), salting, smoking, canning, pickling in vinegar, and clean covered storage. Rules: wash hands and utensils, separate raw and cooked foods, cook thoroughly, refrigerate leftovers promptly, reheat once until steaming, discard swollen cans and mouldy food. Labelled diagram description (fridge storage): raw meat on the bottom shelf in a sealed container, cooked food above it, vegetables in a crisper drawer — preventing drips from raw onto ready-to-eat food.

#### Summary points
- Bacteria, viruses, fungi, protozoa: useful and harmful members in each story.
- Prevention breaks transmission; vaccination builds immunity in advance.
- Preservation removes warmth, moisture or air that microbes need.

#### Practice exercises
1. Microbe group causing malaria; its vector. 2. Two useful uses of microorganisms. 3. How does vaccination protect? 4. Two food-preservation methods and how each works.

**Answers:** 1. Protozoan (*Plasmodium*); female *Anopheles* mosquito. 2. Any two: yeast in bread, yoghurt bacteria, decomposition, nitrogen fixation, antibiotics. 3. Harmless pathogen material triggers antibody and memory-cell production, so real infection is defeated quickly. 4. E.g. drying removes water microbes need; refrigeration slows growth; salting draws out water; cooking kills microbes.'),
(10, 'Revision: BECE-style mixed practice', '["10", "Revision: BECE-style mixed practice", "All strands"]'::jsonb, '### Week 10 — Revision: BECE-style mixed practice
- Subtopics: mixed definitions, diagram labels, calculations and practical-safety items from Weeks 1–9. No new topic.', '**TOPIC:** Mixed revision of Weeks 1–9. No new topic.

#### Revision map
| Area | Weeks | Core check |
|---|---|---|
| Matter | 1–2 | Atom numbers, formulae, balanced equations, pH |
| Living things | 3–5, 9 | Reproduction, transport, ecology, microbes |
| Energy | 6–8 | Pressure/work/power/machines, waves, electrical energy |
| Safety/health | 2, 8–9 | Acids, fuses/earthing, hygiene, vaccination |

#### Mixed practice (with answers)
1. Atomic number of an atom with 11 protons: **11** (sodium); neutral electrons: **11**.
2. Atoms in H₂SO₄: **2 H, 1 S, 4 O**.
3. Balance: Zn + HCl → ZnCl₂ + H₂ → **Zn + 2HCl → ZnCl₂ + H₂**.
4. pH 9 is **alkaline**; neutralisation product of acid + alkali: **salt + water**.
5. Pollen to stigma is **pollination**; ovule becomes **seed**.
6. Tissue carrying water up a plant: **xylem**; food: **phloem**.
7. Relationship benefiting both species: **mutualism**.
8. Pressure 500 N on 0.25 m²: 500 ÷ 0.25 = **2,000 Pa**.
9. Power: 600 J in 20 s = **30 W**.
10. MA with load 600 N, effort 150 N: **4**.
11. Wave speed f = 10 Hz, λ = 3 m: **30 m/s**.
12. Parallel 4 Ω and 4 Ω: R = (4 × 4) ÷ (4 + 4) = 16 ÷ 8 = **2 Ω**.
13. Energy: 0.5 kW for 4 hours = **2 kWh**.
14. Vaccination produces **antibodies and memory cells** before infection.

#### Summary points
- Definitions exact, units stated, equations balanced, diagrams labelled.
- Quantitative answers need formula, substitution, result and unit.
- Safety and hygiene are examinable content, not extras.

*End of Intermediate Science JSS2 Second Term source.*')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'intermediate-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'citizenship-social-values', 'Citizenship and Social Values', 'social', 8, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Subject name:** official BEC name at JSS is Social and Citizenship Studies, not Citizenship and Social Values. Confirm which name the school timetable, report card and state scheme use, and align the cover before printing.\n2. **Pacing is an MOA scaffold, not a verified NERDC topic list.** The official NERDC JSS topic documents were not directly extractable in this run; published sequences and older Civic/Social Studies schemes place federalism, arms of government, electoral process, human rights, social problems and national development across JSS2/JSS3 in different orders. This source advances every JSS1 strand one step so no BECE foundation strand is missing whichever sequence the school adopts. Re-check topic titles, order and ceilings against the live NERDC portal and the approved state scheme before printing.\n3. **Constitutional/institutional detail is kept at JSS2 level:** structure and functions are taught; detailed amendment procedure, court hierarchy detail and current office-holders/party matters are deliberately excluded so the source does not date or take partisan positions. Confirm agency names/functions before printing.\n4. **Sensitive topics** (corruption, drug abuse, cultism, trafficking, conflict, elections) are taught as civic knowledge, prevention and peaceful conduct. No student is asked to disclose personal or family experiences, political preferences or voting intentions of family members.\n5. **Numbers** (tax, budget, population-style examples) are teaching figures, chosen round; they are not current statistics and must not be quoted as such.\n6. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 is revision only — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Federalism and separation of powers', '["1", "Federalism and separation of powers", "Federal/unitary, tiers, powers shared, checks and balances", "Federal features; separation of powers"]'::jsonb, '- **Week 1 — Federalism and separation of powers:** Meaning of federalism; federal vs unitary systems; three tiers in Nigeria; division of powers in outline; separation of powers and checks and balances.', 'TOPIC: Federalism and separation of powers

Meaning: Federalism is a system of government in which power is constitutionally shared between a central (federal) government and regional governments (states), each with its own sphere of authority. Nigeria is a federation. JSS1 named the three tiers and three arms; this week explains how power is divided — vertically between tiers, and horizontally between arms.

Federal and unitary systems:
| Feature | Federal system | Unitary system |
|---|---|---|
| Power sharing | Constitution shares power between centre and states | All power held by central government; regions act by delegation |
| Constitution | Written and rigid (hard to amend) | May be flexible; centre can change regional powers |
| Examples in outline | Nigeria, United States, India | United Kingdom, France (awareness level) |
| Advantage | Unity in diversity; government closer to people | Uniform policy; simpler structure |
| Risk | Disputes over powers; cost of many governments | Centre may ignore local needs |

Tiers and division of powers in Nigeria:
1. **Federal government:** defence, foreign affairs, currency, immigration, federal roads/railways, and other matters on the Exclusive Legislative List.
2. **State governments:** matters on the Concurrent List shared with the federation (e.g. education and health in outline; agriculture is mainly state/residual, with federal research/financing roles) and residual matters not listed.
3. **Local governments:** grassroots services — markets, motor parks, primary health care support, local roads, birth/death registration in outline.
4. A written constitution (JSS1) is the referee: when tiers disagree, courts interpret the constitution.

Separation of powers and checks and balances:
1. **Separation of powers:** legislature makes laws, executive implements laws, judiciary interprets laws (Week 2). No arm should do another arm''s core job.
2. **Checks and balances:** each arm can limit the others — legislature approves budgets/appointments and can impeach in defined cases; executive assents to bills and appoints judges through due process; judiciary can declare actions/laws unconstitutional.
3. Purpose: prevent concentration of power and protect citizens'' rights (JSS1 rule of law in action).

Worked example — which tier, which arm?
1. Building a federal highway between states: federal tier, executive arm implements after legislature appropriates funds.
2. A state house of assembly debates an education bill: state tier, legislative arm.
3. A court declares a local by-law invalid for conflicting with the constitution: judicial arm checking another tier — supremacy of the constitution.

Summary: Nigeria shares power vertically among federal, state and local governments under a written constitution, and horizontally among legislature, executive and judiciary, each checking the others so power is never concentrated in one hand.

Practice:
1. Define federalism and distinguish it from a unitary system.
2. State two advantages and two problems of federalism.
3. Assign each to a tier: (a) national defence, (b) local market management, (c) state secondary schools, (d) currency.
4. Define separation of powers and checks and balances, with one check example.
5. Why does a federation need a written, rigid constitution?

Answers:
1. Federalism: constitutional power-sharing between centre and states. Unitary: all power at centre, regions by delegation.
2. Advantages: unity in diversity, government closer to people, local experimentation (any two). Problems: power disputes, duplication/cost, uneven development (any two).
3. (a) Federal; (b) local; (c) state (concurrent/residual in outline); (d) federal.
4. Separation: each arm does its core job (make/implement/interpret laws). Checks: arms limit one another, e.g. judiciary declares unconstitutional action invalid.
5. To define each tier''s powers clearly and prevent one tier from unilaterally seizing the other''s sphere; courts enforce it.'),
(2, 'Arms of government and law-making', '["2", "Arms of government and law-making", "Legislature, executive, judiciary; bill to law", "Functions of each arm; law-making steps"]'::jsonb, '- **Week 2 — Arms of government and law-making:** Legislature, executive and judiciary — composition in outline and functions; how a bill becomes law; independence of the judiciary.', 'TOPIC: Arms of government and law-making

Meaning: The arms of government are the three institutions through which state power is exercised: legislature, executive and judiciary. This week gives each arm''s work and the journey of a bill into law.

The three arms:
| Arm | Main institutions (outline) | Core functions |
|---|---|---|
| Legislature | National Assembly (Senate + House of Representatives) federally; Houses of Assembly in states | Make/amend/repeal laws; approve budgets; oversight of executive; represent the people |
| Executive | President/Governor and ministers/commissioners; civil service | Implement laws and policies; administer ministries/agencies; defence/foreign affairs (federal); assent to bills |
| Judiciary | Supreme Court, Court of Appeal, High Courts and lower courts (outline) | Interpret laws/constitution; settle disputes; protect rights; punish offenders through due process |

How a bill becomes law (federal outline):
1. **Introduction:** a bill (proposed law) is presented to a chamber of the National Assembly.
2. **Debate and committee:** members debate principles; a committee examines details and may hold public hearings.
3. **Passage:** both chambers must pass the same text (differences are harmonised).
4. **Assent:** the bill goes to the President, who assents (signs) or withholds assent with reasons; the legislature may override in defined constitutional circumstances.
5. **Publication/commencement:** the Act is published (gazetted) and takes effect as stated. Citizens obey laws, and courts interpret disputes about them.

Judicial independence:
1. Judges decide by law and evidence, not by instruction from politicians or wealthy parties.
2. Security of tenure and due-process appointment/removal protect independence.
3. Citizens protect it by respecting court orders and criticising judgments lawfully (appeal), never by mob action.

Worked example — tracing a school-safety law:
Concern about unsafe school transport → a legislator introduces a bill → committee hears transport unions, parents and safety experts → both chambers pass an amended text → presidential assent → gazetted Act → executive agencies enforce standards → a fined operator who disagrees goes to court, which interprets the Act. Each arm did its own job; no arm did all three.

Summary: Legislature makes laws and oversees spending, executive implements, judiciary interprets and protects rights. A bill becomes law through introduction, debate/committee, passage by both chambers, assent and publication.

Practice:
1. Name the three arms and state two functions of each.
2. List, in order, the stages by which a federal bill becomes law.
3. What is the difference between a bill and an Act?
4. Define judicial independence and state two ways it is protected.
5. A governor dislikes a court judgment. State two lawful responses and one unlawful response.

Answers:
1. Legislature: make laws, approve budgets/oversight/representation (any two). Executive: implement laws/policies, administer, assent (any two). Judiciary: interpret laws, settle disputes, protect rights (any two).
2. Introduction → debate/committee → passage by both chambers (harmonised) → presidential assent → publication/commencement.
3. Bill: proposed law not yet passed/assented. Act: bill passed and assented, now law.
4. Judges deciding by law/evidence without external instruction. Protected by security of tenure, due-process appointment/removal, respect for court orders (any two).
5. Lawful: appeal, seek lawful amendment of the law. Unlawful: refusing to obey the order, threatening judges/mob action.'),
(3, 'Electoral system in depth', '["3", "Electoral system in depth", "INEC, registration, parties, offences, results", "Electoral process and conduct"]'::jsonb, '- **Week 3 — Electoral system in depth:** Meaning and types of election; INEC functions; voter registration and accreditation; political parties; electoral offences; declaring/accepting results peacefully.', 'TOPIC: Electoral system in depth

Meaning: An election is the formal process by which citizens choose representatives/leaders by voting. JSS1 covered democracy, voting age (18) and secret ballot in outline; this week follows the full electoral process and the conduct that makes results legitimate.

Key institutions and actors:
1. **INEC (Independent National Electoral Commission)** organises federal and state elections: voter registration, polling, counting, collation and declaration of results. Local government council elections are run by State Independent Electoral Commissions (SIECs), except FCT Area Councils (outline).
2. **Political parties** present candidates and programmes (manifestos); citizens may join, support or oppose parties peacefully and lawfully.
3. **Voters, observers, media and security agencies** each have roles: vote, watch/report, inform, and protect the process without partisanship.

Stages of an election:
1. Registration: eligible citizens register and obtain voter cards; the register is displayed for claims/objections.
2. Campaign: parties/candidates present programmes; campaigning must be peaceful and within the law/timetable.
3. Polling day: accreditation (confirming the voter), secret voting, counting at the polling unit in public view.
4. Collation and declaration: results are collated level by level and winners declared by the authorised officer.
5. Disputes: aggrieved parties go to election tribunals/courts with evidence — not to violence.

Electoral offences and good conduct:
1. Offences include vote-buying/selling, ballot snatching/stuffing, impersonation, under-age voting, intimidation and falsifying results.
2. Good conduct: register honestly, vote secretly and peacefully, respect queues/officials, accept lawful results, challenge only through courts.
3. Why it matters: leaders chosen freely owe accountability to voters; rigged processes produce leaders who fear no recall by ballot and citizens who lose faith in democracy.

Worked example — reading a result:
Polling-unit result (teaching figures): Candidate A 1,250 votes, Candidate B 980 votes, Candidate C 170 votes, invalid ballots 40.
Total valid votes = 1,250 + 980 + 170 = **2,400**. Winner: A, by 1,250 − 980 = **270 votes** over B. Invalid ballots (40) are recorded but do not count for any candidate. Counting in public and recording invalid ballots separately protect trust in the result.

Summary: INEC runs registration, polling, counting, collation and declaration; parties compete with programmes; citizens vote secretly and peacefully. Offences like vote-buying destroy legitimacy; disputes belong in tribunals, never in violence.

Practice:
1. Define election and state three functions of INEC.
2. List the stages of an election in order.
3. State four electoral offences.
4. Results: A 2,400, B 2,150, C 300, invalid 55. Find total valid votes, the winner and the winning margin.
5. A candidate loses and supporters want to burn the collation centre. State the lawful alternative and why it protects democracy.

Answers:
1. Formal choice of leaders by voting. INEC (any three): registration, polling, counting, collation, declaration, voter education.
2. Registration → campaign → polling (accreditation, voting, counting) → collation/declaration → tribunal disputes if any.
3. Any four: vote-buying/selling, ballot snatching/stuffing, impersonation, under-age voting, intimidation, falsifying results.
4. Valid = 2,400+2,150+300 = 4,850. Winner A. Margin = 2,400−2,150 = 250 votes.
5. Petition the election tribunal with evidence; courts decide by law, preserving peace and faith in the process.'),
(4, 'Human-rights protection', '["4", "Human-rights protection", "Violations, courts, commissions, legal aid, children''s rights", "Rights protection/remedies"]'::jsonb, '- **Week 4 — Human-rights protection:** From rights (JSS1) to protection: violations, remedies, courts, human-rights commission, legal aid, non-governmental organisations; children''s rights.', 'TOPIC: Human-rights protection

Meaning: Human rights are the fundamental entitlements every person has by being human. The 1999 Constitution protects the main civil and political fundamental rights in Chapter IV (JSS1), while education, health and other socio-economic objectives appear in Chapter II and children''s rights in the Child Rights Act. Protection means the institutions and remedies that make rights real when they are threatened or violated. A right without a remedy is only a promise.

Violations — recognising them:
1. Unlawful arrest/detention, torture or degrading treatment, denial of fair hearing.
2. Discrimination by tribe, religion, gender or disability in access to services/opportunities.
3. Denial of freedom of expression, movement, association or religion within lawful limits.
4. Child labour, child marriage, trafficking and abuse (Week 8) as violations of children''s rights.

Remedies and protectors:
1. **Courts:** a victim (or representative) can sue for enforcement; courts can order release, compensation, apology or stop an unlawful act. Fundamental-rights enforcement is a special fast-track procedure in outline.
2. **National Human Rights Commission:** receives complaints, investigates, mediates and recommends action (awareness level — flag 3).
3. **Legal aid:** free/assisted legal services for those who cannot afford lawyers, so poverty does not cancel justice.
4. **Non-governmental organisations (NGOs), media and community/religious leaders:** document abuses, support victims, educate the public and press authorities to act.
5. **Citizens:** report abuse to trusted adults/authorities, preserve evidence safely, support victims, never join mob "justice" — jungle justice is itself a rights violation and a crime.

Children''s rights (outline):
Every child has rights to life, name/identity, education, health care, protection from abuse/exploitation/harmful work, and to be heard in matters affecting them, balanced with parental guidance and the child''s duties at home/school.

Worked example — from violation to remedy:
A trader is detained for days without charge or court appearance. Rights engaged: personal liberty and fair hearing. Remedy path: family informs a lawyer/legal aid → application to court for enforcement/release → court hears both sides → if detention is unlawful, court orders release and may award compensation. The same constitution that empowers police also limits them — that balance is the rule of law.

Summary: Rights are protected by courts, the human-rights commission, legal aid, NGOs/media and citizens who report lawfully. Children''s rights add education, health and protection from exploitation. Mob justice violates the very rights it claims to defend.

Practice:
1. Define human rights and human-rights protection.
2. State four examples of rights violations.
3. Name four protectors/remedies and what each does.
4. State four children''s rights.
5. Why is jungle justice wrong even when a suspect is caught stealing? State the lawful alternative.

Answers:
1. Rights: fundamental entitlements of every human, constitutionally protected. Protection: institutions/remedies making them real when threatened/violated.
2. Any four from the list above.
3. Courts (enforce/compensate/release), human-rights commission (complaints/investigation), legal aid (assisted lawyers), NGOs/media (document/support/educate), citizens (report/evidence).
4. Any four: life, identity, education, health, protection from abuse/exploitation, to be heard.
5. It denies fair hearing, risks killing the innocent and is a crime; hand suspect/evidence to police and let courts decide.'),
(5, 'Civic responsibilities in practice', '["5", "Civic responsibilities in practice", "Taxation, public property, environment, community service", "Duties in practice"]'::jsonb, '- **Week 5 — Civic responsibilities in practice:** Taxation (meaning, types in outline, uses); care of public property; environmental stewardship; community service and volunteering.', 'TOPIC: Civic responsibilities in practice

Meaning: Civic responsibilities are the duties citizens owe the community and state (JSS1, section 24). This week practises three: taxation, care of public property/environment, and community service.

Taxation:
1. **Tax** is a compulsory payment by individuals/businesses to government to fund public services. It is not a voluntary donation and not payment for one specific service to the payer.
2. Types in outline: **direct taxes** paid by the person who bears them (personal income tax, company tax); **indirect taxes** collected through goods/services (value added tax, customs duty — Business Studies Week 1 link).
3. Uses: roads, schools, hospitals, security, water, courts and administration. Without tax, government must borrow or services collapse.
4. Tax evasion (illegal non-payment or under-reporting of income/liability) is an offence; tax avoidance within the law (using lawful allowances) is different. Citizens also have a right to demand accountable use of tax money.

Worked example — tax funding a service (teaching figures):
A local government collects ₦48 million in a year and budgets: primary health care ₦18m, local roads ₦15m, markets/water ₦9m, administration ₦6m.
Check: 18 + 15 + 9 + 6 = **₦48 million** — the budget balances. Health share = 18 ÷ 48 × 100 = **37.5%** of collections. Citizens reading such a budget can ask: was the health money spent on health?

Public property and environment:
1. Public property (school buildings, roads, street lights, water pipes, hospital equipment) belongs to everyone; vandalism steals from the community, including the vandal.
2. Environmental stewardship: dispose waste properly, avoid blocking drains, plant/protect trees, conserve water, report pollution/leaks. Flooding and disease often follow blocked drains and dumping.
3. Respect for public officers and lawful instructions (traffic, sanitation) is part of responsible citizenship.

Community service:
Volunteering time/skills without pay — cleaning surroundings, helping at clinics/schools, mentoring younger pupils, disaster relief (Week 9). It builds skills, trust and the habit that development is not government''s job alone (Week 6).

Summary: Taxes compulsorily fund public services and must be accounted for; public property and the environment are everyone''s inheritance to protect; community service turns duty into visible help.

Practice:
1. Define tax and distinguish direct from indirect tax, with one example each.
2. State four uses of tax revenue.
3. Collections are ₦60 million; education receives ₦24 million. What percentage is that? If roads receive 25%, how much is that in naira?
4. State three ways citizens protect public property and the environment.
5. Distinguish tax evasion from lawful tax avoidance.

Answers:
1. Compulsory payment to government for public services. Direct: borne/paid by same person (income tax). Indirect: collected through goods/services (VAT, customs duty).
2. Any four: roads, schools, hospitals, security, water, courts, administration.
3. Education = 24 ÷ 60 × 100 = 40%. Roads = 25% of ₦60m = ₦15 million.
4. Any three: no vandalism, proper waste disposal, clear drains, plant/protect trees, conserve water, report pollution/leaks.
5. Evasion: illegally hiding income — offence. Avoidance: using lawful allowances/reliefs.'),
(6, 'National development', '["6", "National development", "Meaning, indicators, obstacles, citizen/government roles", "Development concepts"]'::jsonb, '- **Week 6 — National development:** Meaning and indicators (education, health, income, infrastructure); obstacles (poverty, unemployment, population pressure, corruption link); roles of government and citizens; sustainable development in outline.', 'TOPIC: National development

Meaning: National development is sustained improvement in the quality of life of a nation''s people — not only more money, but better education, health, security, infrastructure and opportunity, fairly shared. Economic growth (rising output/income) helps development but does not guarantee it if benefits reach only a few.

Indicators of development:
1. Education: literacy, school enrolment/completion, skills for work.
2. Health: life expectancy, infant survival, access to care/clean water/sanitation.
3. Income and work: employment, poverty level, cost of living.
4. Infrastructure and services: roads, power, water, communication, housing.
5. Governance and security: rule of law, low corruption, safety of life/property.

Obstacles to development:
1. Poverty and unemployment, especially among youth.
2. Corruption diverting public funds (Week 8) and weak institutions.
3. Poor infrastructure (power, roads, water) raising business costs.
4. Rapid population growth outpacing schools/hospitals/jobs; low skills/technology.
5. Insecurity and conflict destroying lives, farms, schools and investment.

Roles in development:
1. **Government:** sound policies, infrastructure, education/health investment, security, honest administration, enabling business.
2. **Citizens:** education/skills, honest work and enterprise, paying tax (Week 5), protecting public property, voting wisely (Week 3), community service.
3. **Private sector/NGOs/communities:** jobs, innovation, social services and local projects.

Sustainable development (outline):
Meeting today''s needs without destroying tomorrow''s — using resources (forests, water, oil, soil) wisely, controlling pollution, and planning for future generations. Development that poisons its own environment is borrowing from children.

Worked example — growth without development:
A town''s total income rises because one factory prospers, but school enrolment falls, the clinic has no drugs, and most youth remain unemployed. Income grew; development did not, because education, health and opportunity — the indicators above — went backwards for most people. Judging development needs all indicators, not one money figure.

Summary: Development is improving life — education, health, work, infrastructure, security and fairness — sustainably. Poverty, unemployment, corruption, poor infrastructure and insecurity obstruct it; government, citizens and private/community actors each carry part of the work.

Practice:
1. Define national development and distinguish it from economic growth.
2. State five indicators of development.
3. State four obstacles to development in Nigeria.
4. State two roles each for government and citizens in development.
5. Define sustainable development with one example.

Answers:
1. Sustained improvement in quality of life, fairly shared. Growth is rising output/income only, which may not reach most people.
2. Any five: literacy/enrolment, health/life expectancy, employment/poverty, infrastructure, governance/security.
3. Any four: poverty/unemployment, corruption, poor infrastructure, population pressure, low skills, insecurity.
4. Government: policies/infrastructure/education-health/security (any two). Citizens: skills/honest work, tax, protect property, vote wisely, service (any two).
5. Meeting today''s needs without harming future generations; e.g. replanting trees cut for timber, controlling pollution.'),
(7, 'Culture, diversity and tolerance', '["7", "Culture, diversity and tolerance", "Cultural heritage, diversity, prejudice, intergroup relations", "Tolerance and national integration"]'::jsonb, '- **Week 7 — Culture, diversity and tolerance:** Meaning of culture/heritage; Nigeria''s diversity as strength; prejudice, discrimination and stereotypes; tolerance and intergroup relations; cultural preservation.', 'TOPIC: Culture, diversity and tolerance

Meaning: Culture is the total way of life of a people — language, dress, food, music, art, beliefs, customs and values. Cultural heritage is what a people inherits and passes on. Nigeria''s diversity — many ethnic groups, languages and religions — is a fact; tolerance turns that fact into strength (JSS1 unity, stepped up).

Diversity as strength:
1. Different cultures contribute languages, foods, crafts, music, festivals and knowledge to national life.
2. Trade, intermarriage, schooling, national service and sport mix people and build shared identity above ethnic identity.
3. National symbols and constitution (JSS1) belong to all groups equally.

Prejudice, stereotypes and discrimination:
1. A **stereotype** is a fixed, oversimple belief about a whole group ("all X are…"). **Prejudice** is judging a person by group membership before knowing them. **Discrimination** is unfair treatment flowing from prejudice — in jobs, admission, housing or services.
2. Effects: injustice, wasted talent, resentment and conflict; discrimination also violates rights (Week 4).
3. Antidotes: know individuals, check facts, mixed friendships/teams, fair rules applied equally, speaking up against hate speech.

Tolerance and intergroup relations:
1. **Tolerance** is respecting others'' beliefs/customs while holding your own — disagreeing without hatred or violence.
2. Practical tolerance: learn greetings/customs of others, respect worship times/places, avoid mocking accents/dress/food, resolve disputes by dialogue/law.
3. Cultural preservation: document languages/stories, support crafts/festivals, teach children heritage — preservation and national unity support each other; neither requires despising another culture.

Worked example — stereotype to fair judgment:
Claim: "Students from Town Y are lazy." Evidence check: Town Y students in the class include the top scorer, the football captain and two average students — like every town, individuals differ. Fair judgment assesses each person by work and character. The stereotype fails its first fact test and must be dropped.

Summary: Culture is a people''s way of life; Nigeria''s diversity enriches national life when met with tolerance. Stereotypes and prejudice produce discrimination and conflict; facts, friendship and fair rules dissolve them.

Practice:
1. Define culture, cultural heritage and tolerance.
2. State three ways diversity strengthens Nigeria.
3. Distinguish between stereotype, prejudice and discrimination.
4. State four practical acts of tolerance in school.
5. Why do cultural preservation and national unity support each other?

Answers:
1. Culture: total way of life of a people. Heritage: inherited culture passed on. Tolerance: respecting others'' beliefs/customs while holding your own, without hatred/violence.
2. Any three: languages/foods/crafts/music/festivals, knowledge, trade/mixing, shared national identity.
3. Stereotype: fixed oversimple group belief. Prejudice: judging by group before knowing person. Discrimination: unfair treatment from prejudice.
4. Any four: learn greetings/customs, respect worship, no mocking accent/dress/food, dialogue over disputes, mixed teams/friendships.
5. Secure cultures contribute confidently to the nation; unity protects every culture''s right to exist.'),
(8, 'Social problems', '["8", "Social problems", "Corruption, drug abuse, cultism, trafficking: causes/effects/prevention", "Social problems and solutions"]'::jsonb, '- **Week 8 — Social problems:** Corruption, drug abuse, cultism and human trafficking — meanings, causes, effects, prevention and where to seek help; personal refusal and reporting skills.', 'TOPIC: Social problems

Meaning: A social problem is a harmful condition affecting many people that society must address together. This week studies four — corruption, drug abuse, cultism and human trafficking — by meaning, causes, effects and prevention. The aim is recognition, refusal and reporting; details of harmful methods are deliberately not taught.

Corruption:
1. Meaning: abuse of entrusted power/position for private gain — bribery, embezzlement, favouritism/nepotism, examination malpractice as academic corruption.
2. Causes: greed, weak accountability, low/irregular pay pressures, "everyone does it" culture, fear of reporting.
3. Effects: stolen development funds (Week 6), poor services, injustice, loss of trust, honest people disadvantaged.
4. Prevention: transparent procedures, accountability/audit, merit in appointments, sanctions through due process, citizens refusing bribes and reporting safely.

Drug abuse:
1. Meaning: use of harmful/illegal substances, or misuse of medicines, in ways that damage health and behaviour. Alcohol/tobacco misuse by minors belongs in prevention teaching.
2. Causes: peer pressure, curiosity, stress, availability, false beliefs about performance/courage.
3. Effects: addiction, organ/brain damage, school failure, accidents, crime, family breakdown.
4. Prevention/help: refusal skills ("No, I am leaving"), choosing friends/activities wisely, sports/clubs/faith/community support, telling a trusted adult/counsellor, medical help for dependence — addiction is a health problem needing treatment, not only punishment.

Cultism:
1. Meaning: secret groups, especially in schools, bound by oaths/rituals and often violence, intimidation and crime.
2. Recruitment tricks: promises of protection, power, money, belonging; threats against those who refuse.
3. Effects: violence/death, expulsion, criminal record, fear destroying learning.
4. Prevention: refuse and report recruitment to school authorities/trusted adults, join open legitimate clubs/teams, schools enforcing rules fairly, support for students seeking to leave.

Human trafficking:
1. Meaning: recruiting, transporting, transferring, harbouring or receiving people by deception, force or abuse of vulnerability for exploitation — forced labour, sexual exploitation, domestic servitude.
2. Warning signs: too-good job/scholarship/travel offers, confiscated documents, isolation, debt that never clears, controlling companions.
3. Prevention/help: verify offers through family/school/authorities, never surrender documents to strangers, tell trusted adults, report suspected trafficking to police/anti-trafficking authorities (awareness level).

Worked example — refusal and reporting:
An older student offers a junior "protection" if he joins a secret group and brings money weekly. Analysis: recruitment by promise + extortion = cultism pattern. Safe response: decline without argument, leave, tell a teacher/parent the same day, avoid being alone with recruiters, and support friends targeted the same way. Silence protects recruiters; reporting protects students.

Summary: Corruption steals development, drug abuse destroys health/futures, cultism trades belonging for violence, trafficking exploits the deceived. Prevention is refusal skills, open legitimate belonging, verification of offers, and prompt reporting to trusted adults/authorities.

Practice:
1. Define corruption and state three forms and three effects.
2. State three causes and three effects of drug abuse. Why is addiction also a health problem?
3. How do cult groups recruit, and what should a targeted student do?
4. Define human trafficking and state three warning signs.
5. A stranger offers free travel and a job abroad, asking for your passport "for processing" and secrecy from parents. Analyse the danger and state safe actions.

Answers:
1. Abuse of entrusted power for private gain. Forms: bribery, embezzlement, nepotism, exam malpractice (any three). Effects: stolen funds, poor services, injustice, lost trust (any three).
2. Causes: peer pressure, curiosity, stress, availability, false beliefs (any three). Effects: addiction, health damage, school failure, accidents/crime, family breakdown (any three). Dependence changes body/brain and needs treatment.
3. Promises of protection/power/money/belonging, plus threats. Decline, leave, report same day to teacher/parent, avoid isolation, support targeted friends.
4. Recruiting/transporting/harbouring by deception/force/vulnerability for exploitation. Signs: too-good offers, document confiscation, isolation, endless debt, controlling companions (any three).
5. Classic trafficking pattern: secrecy, document surrender, unverified offer. Refuse, keep documents, tell parents/trusted adults, report to authorities; verify any real offer through family/school.'),
(9, 'Peacebuilding and emergency response', '["9", "Peacebuilding and emergency response", "Peacebuilding, security institutions, disasters, first response", "Peace/security in practice"]'::jsonb, '- **Week 9 — Peacebuilding and emergency response:** Peacebuilding and reconciliation; security institutions in outline; natural/human-made emergencies; preparedness, evacuation and first-response conduct; community policing in outline.', 'TOPIC: Peacebuilding and emergency response

Meaning: Peace is more than absence of fighting; peacebuilding is the long work of resolving root causes, rebuilding trust and preventing conflict returning. An emergency is a sudden dangerous event — fire, flood, accident, epidemic, collapse — needing immediate organised response. JSS1 introduced security/conflict; this week builds response conduct.

Peacebuilding in practice:
1. Dialogue and mediation: neutral third parties help disputants talk, listen and agree terms.
2. Reconciliation: truth-telling, apology, compensation/restitution where appropriate, forgiveness without denying wrong.
3. Justice and inclusion: fair courts (Week 4), equal opportunities, youth engagement, early warning — reporting rumours/incitement before violence.
4. Hate speech and rumour are conflict fuel; verify before sharing (Digital Literacy link), refuse incitement.

Security institutions (outline):
Police maintain law/order and investigate crime; armed forces defend against external aggression and support civil authority in grave emergencies; civil defence, fire service, road-safety and emergency-management agencies handle disasters, fires, road crashes and relief. Citizens cooperate by reporting, obeying lawful instructions and never obstructing responders. (Confirm current agency names — flag 3.)

Emergency preparedness and response:
1. **Before:** know exits/assembly points, keep emergency numbers, store water/torch/first-aid basics, listen to weather/flood warnings, never build/block drains in flood paths (Week 5).
2. **During:** stay calm, raise alarm/call for help, evacuate by safe routes, do not re-enter burning/flooded buildings for property, keep away from live wires/fuel, follow responders'' instructions.
3. **After:** account for people at assembly point, give first aid only within training, report missing/injured, cooperate with relief, learn lessons and repair causes.
4. First-response rule: protect life first, property second; a rescuer who becomes a victim helps no one.

Community policing (outline):
Police and community cooperate — residents share information, join lawful neighbourhood-watch arrangements, and solve local problems (lighting, youth activities, dispute mediation) before they become crimes. Vigilante violence/mob justice is not community policing (Week 4).

Worked example — school fire drill logic:
Alarm sounds → classes leave by nearest safe exit in order, teacher last with register → assembly point headcount → missing name reported to drill leader → nobody re-enters until all-clear. The drill rehearses calm order so a real emergency does not become panic; headcount, not assumption, proves everyone is out.

Summary: Peacebuilding resolves causes through dialogue, reconciliation, justice and early warning. Emergencies demand preparation, calm evacuation, headcount and cooperation with responders — life before property, always.

Practice:
1. Define peacebuilding and state three peacebuilding activities.
2. State the roles of police, armed forces and fire/emergency services in outline.
3. List four things to do before, and four during, an emergency.
4. Why is headcount at the assembly point essential?
5. Distinguish community policing from mob justice.

Answers:
1. Long work resolving root causes/rebuilding trust/preventing return of conflict. Activities: dialogue/mediation, reconciliation, justice/inclusion, early warning (any three).
2. Police: law/order, investigate crime. Armed forces: external defence, grave-emergency support. Fire/emergency: fires, disasters, crashes, relief.
3. Before (any four): exits/assembly points, emergency numbers, water/torch/first aid, heed warnings, clear drains. During (any four): calm/alarm, evacuate safely, no re-entry for property, avoid wires/fuel, obey responders.
4. It proves who is safe and who may need rescue; assumption risks leaving someone inside.
5. Community policing: lawful cooperation/information/problem-solving with police. Mob justice: unlawful violence denying fair hearing.'),
(10, 'Revision', '["10", "Revision", "Weeks 1–9 consolidated; mixed practice", "Whole-term BECE-style practice"]'::jsonb, '- **Week 10 — Revision:** No new topic. Definitions, tables, process ordering (bill to law, election steps) and scenario practice across Weeks 1–9.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision is the organised re-study of the term''s work to fix definitions, tables, processes and scenarios before examination. No new topic is introduced this week.

Revision map:
1. **Government structure (Weeks 1–2):** federalism/tiers, separation of powers/checks; arms/functions; bill-to-law stages; judicial independence.
2. **Democracy and rights (Weeks 3–4):** INEC, election stages/offences; rights violations, courts/commission/legal aid, children''s rights.
3. **Duties and development (Weeks 5–6):** taxation/public property/environment/service; development indicators/obstacles/roles/sustainability.
4. **Society and safety (Weeks 7–9):** culture/diversity/tolerance; corruption/drugs/cultism/trafficking prevention; peacebuilding/emergency response.

Common examination traps:
1. Confusing tiers (federal/state/local — vertical) with arms (legislature/executive/judiciary — horizontal).
2. Calling a bill a law before passage and assent.
3. Treating election disputes as street contests instead of tribunal matters.
4. Listing rights without remedies: protection institutions complete the answer.
5. Calling tax a donation, or development the same as income growth.
6. Defining tolerance as abandoning your own beliefs: it is respect without hatred.
7. Describing social problems without prevention/reporting: causes, effects and solutions travel together.

Summary: The term moves from how power is divided and laws are made, through elections and rights protection, to duties, development, diversity, social problems and peace — the working machinery of citizenship that JSS3 BECE questions examine.

Practice (mixed, BECE style):
1. Power shared constitutionally between centre and states is (a) unitary government (b) federalism (c) monarchy (d) military rule.
2. Which arm interprets laws? (a) legislature (b) executive (c) judiciary (d) civil service.
3. Put in order: assent, introduction, committee/debate, passage by both chambers, gazetting.
4. Which is an electoral offence? (a) secret voting (b) vote-buying (c) observing counting (d) campaigning peacefully.
5. Collections ₦80 million, health ₦20 million: health percentage is (a) 20% (b) 25% (c) 40% (d) 80%.
6. State two differences between prejudice and discrimination, and two emergency actions during a fire.

Answers:
1. (b) federalism.
2. (c) judiciary.
3. Introduction → committee/debate → passage by both chambers → assent → gazetting.
4. (b) vote-buying.
5. (b) 20 ÷ 80 × 100 = 25%.
6. Prejudice: judging by group before knowing the person (attitude). Discrimination: unfair treatment flowing from it (action). Fire actions (any two): raise alarm, evacuate by safe exit, no re-entry for property, assembly-point headcount, obey responders.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'citizenship-social-values' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'livestock-farming', 'Livestock Farming', 'agriculture', 9, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC BEC JSS trade subjects, the state scheme and the school timetable; confirm Livestock Farming is the offered trade subject and what practical facilities/partner farms exist.\n- **Textbooks named by family/publisher only.** No textbook text is copied. Verify title, edition, year and approval before purchase or page references are added.\n- **Animal health/breeding/slaughter ceiling:** recognition, hygiene, prevention, planning and reporting only. No drug doses, injection technique, chemical mixing, home treatment, breeding handling or slaughter instructions for students are given; treatment, vaccination, dipping, artificial insemination and slaughter are for veterinary/trained adults in approved places. Feed formulation examples are teaching arithmetic only — exact rations follow current veterinary/nutritionist guidance and feed labels.\n- **Zoonosis and hygiene:** diseases can pass between animals and humans (e.g. rabies, anthrax, brucellosis, avian influenza, salmonella). Handwashing, safe milk/meat/egg handling, reporting sick/dead animals and never eating dead/sick animals are non-negotiable rules.\n- **Cultural/religious sensitivity:** pig production and slaughter content is taught as knowledge; practical involvement follows school policy and family faith. No student is compelled to handle any animal against faith/health grounds — observation/recording roles are provided.\n- **Bee/fish safety:** beehives are opened only by trained adults in protective clothing; students with bee-sting allergy keep a safe distance and follow their medical plan. Pond edges are slippery/drowning hazards — no student enters ponds or handles nets/hooks unsupervised.\n- **Welfare and environment:** humane handling, space, water, shade and clean housing are required; manure and waste water must not pollute wells, streams or neighbours'' premises. Prices in examples are teaching examples — check current local prices.\n- Week 10 is revision/practical demonstration only — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Site selection and housing design for livestock', '["1", "Site selection and housing design for livestock", "Choose a farm site and design housing for ventilation, drainage, space and biosecurity", "Site/housing plan drawing for a chosen enterprise", "Housing diagrams, measuring tape, graph paper"]'::jsonb, '- **Week 1 — Site selection and housing design:** Site factors, orientation, ventilation, drainage, stocking space awareness, housing materials, biosecurity layout, waste management. Activities: Plan drawing. Resources: Diagrams, tape, graph paper.', 'TOPIC: Site selection and housing design

Meaning: Site selection is choosing where to keep livestock. Housing design is planning buildings/pens that keep animals healthy, safe and productive while protecting neighbours and water sources.

Choosing a site:
1. Good sites have reliable clean water, road access for feed/products, electricity or alternative power where needed, and room to expand without crowding.
2. Land should be well drained (not flood-prone), away from wells/streams so manure cannot pollute drinking water, and far enough from homes/schools to limit smell, flies and noise disputes.
3. Consider security against theft/predators, availability of feed/labour/veterinary services, and land ownership/permission in writing before building.
4. Prevailing wind should carry odours away from neighbours where possible; shade trees help, but overhanging branches dropping into pens must be managed.

Designing housing:
1. Orientation and ventilation: houses are commonly aligned to reduce direct hot sun and allow fresh air flow without draughts on young animals; ventilation removes heat, moisture and ammonia.
2. Space: every species/class needs minimum floor space, feeder/drinker space and resting area — overcrowding causes stress, fighting, disease and poor growth/laying; exact allowances follow current veterinary/extension guidance for the system.
3. Floors and drainage: dry, non-slippery floors sloping gently to drains that lead to a soakaway/manure pit away from wells/streams; roofs must not leak, walls/fences must exclude predators.
4. Layout for biosecurity: entrance with handwashing/footbath awareness (adult-prepared), quarantine pen separated for new/sick animals, feed store dry and rodent-proof, manure area downwind and downhill from water.

Materials, welfare and environment:
1. Local materials (timber, bamboo, blocks, thatch, wire mesh) lower cost if durable, smooth and safe — no sharp edges, protruding nails or toxic treated wood where animals chew.
2. Welfare needs: shade, clean water always, dry resting place, space to move/lie/stand naturally, and protection from rain, heat and predators.
3. Plan manure/waste-water handling before animals arrive; composting and biogas awareness turn waste into value instead of pollution.
4. Draw plans to scale on graph paper with measurements, doors, windows/vents, feeders, drinkers and drainage arrows before building.

**Labelled diagram (draw and label):** A labelled farm layout plan: ENTRANCE with handwash point, FEED STORE, MAIN HOUSE/PENS with ventilation openings, QUARANTINE PEN separated, MANURE/COMPOST area downwind, DRAINAGE arrows to soakaway, WELL/STREAM marked at a safe distance, shade trees and road access.

| Site/design factor | Why it matters |
|---|---|
| Water and road access | Daily feeding, marketing |
| Drainage, distance from wells | Health, no water pollution |
| Ventilation without draughts | Removes heat/ammonia, prevents disease |
| Space allowance | Prevents stress/fighting/disease |
| Quarantine pen | Stops new/sick animals spreading disease |
| Manure area downwind | Less smell/flies for neighbours |

Summary: Good sites combine water, access, drainage, security and neighbourliness; good housing gives ventilation, space, dry floors, predator-proofing and a biosecurity layout planned on paper first.

Practice:
1. Name four good site factors.
2. Why must manure areas be away from wells/streams?
3. What does ventilation remove from a poultry house?
4. Why is a quarantine pen separated?

Answers:
1. Any four: clean water, road access, drainage, security, feed/vet access, room to expand, distance from homes.
2. Manure germs/nutrients pollute drinking water and spread disease.
3. Heat, moisture and ammonia (stale air).
4. New/sick animals are isolated so disease does not spread to the whole flock/herd.'),
(2, 'Breeding and reproduction: selection and mating systems', '["2", "Breeding and reproduction: selection and mating systems", "Explain selection, mating systems, gestation/incubation and avoiding inbreeding", "Breeding-record practice; gestation/incubation chart work", "Breeding charts, record books"]'::jsonb, '- **Week 2 — Breeding and reproduction:** Selection traits, mating systems, heat awareness, gestation/incubation periods, inbreeding/outbreeding, crossbreeding, AI awareness (vet only), breeding records. Activities: Record practice. Resources: Charts, record books.', 'TOPIC: Breeding and reproduction

Meaning: Breeding is producing the next generation of animals. Selection is choosing parents with desirable traits. Reproduction is the biological process by which animals produce young (or eggs that hatch).

Selection of breeding stock:
1. Select for health, growth rate, egg/milk yield, mothering ability, fertility, temperament and adaptation to local heat/disease — records, not appearance alone, prove performance.
2. Cull (remove from breeding) animals that are chronically sick, infertile, dangerous or very poor producers; culling decisions are humane and recorded.
3. Breeding females should be mature and in good body condition — too young/thin/fat animals breed poorly and suffer complications.
4. Keep identification (ear tags/notches, leg bands, records) so parentage is known and close relatives are not mated unknowingly.

Mating systems and reproduction facts:
1. Inbreeding mates close relatives — it can fix good traits but often reduces fertility, growth and survival; avoid mating parent-offspring or siblings.
2. Outbreeding mates unrelated animals of the same breed; crossbreeding mates different breeds (sire written first, e.g. improved cock × local hen) to combine hardiness with production — a step up from JSS 1 breed listing — crossbred vigour is called heterosis.
3. Artificial insemination (AI) places semen by trained veterinary/technician hands only; students learn awareness, never technique.
4. Signs of heat (oestrus) in females — restlessness, calling, standing for mating — are observed and recorded so mating/AI timing and expected birth dates can be planned by adults.

Gestation and incubation (awareness values):
1. Gestation is pregnancy length: goat/sheep about 5 months, pig about 3 months 3 weeks 3 days (about 114 days), cattle about 9 months, rabbit about 1 month (about 31 days).
2. Incubation is egg hatching time under a hen/incubator: chicken about 21 days, duck about 28 days (Muscovy duck about 35 days); eggs need warmth, turning and humidity managed by adults/equipment.
3. Newborn care: warmth, colostrum (first milk rich in antibodies) for mammals within hours, clean dry bedding, and mother-young bonding watched by adults.
4. Breeding records enter mating dates, sire/dam IDs, expected/actual birth or hatch dates, litter/clutch size and survival — records drive next selection.

**Labelled diagram (draw and label):** A labelled breeding-record card: DAM ID, SIRE ID, MATING DATE, EXPECTED BIRTH/HATCH DATE, ACTUAL DATE, NUMBER BORN/HATCHED, NUMBER SURVIVING. Beside it, a timeline bar for goat gestation (about 5 months) and chicken incubation (21 days).

| Animal | Gestation/incubation (about) |
|---|---|
| Rabbit | 31 days gestation |
| Pig | 114 days gestation |
| Goat/sheep | 5 months gestation |
| Cattle | 9 months gestation |
| Chicken egg | 21 days incubation |
| Duck egg | 28 days (Muscovy about 35 days) incubation |

Summary: Selection uses records to choose healthy, productive, adapted parents; outbreeding/crossbreeding avoid inbreeding depression; gestation/incubation periods and breeding records let adults plan births, hatching and newborn care.

Practice:
1. Why select breeding stock from records, not appearance alone?
2. Distinguish inbreeding from crossbreeding.
3. State gestation/incubation for pig, goat and chicken egg.
4. What is colostrum and why does it matter?

Answers:
1. Records prove fertility, yield, growth and survival; appearance can deceive.
2. Inbreeding mates close relatives; crossbreeding mates different breeds for combined traits/heterosis.
3. Pig about 114 days; goat about 5 months; chicken egg about 21 days.
4. First milk rich in antibodies; it protects newborns against disease.'),
(3, 'Poultry production II: layer and broiler cycles', '["3", "Poultry production II: layer and broiler cycles", "Manage layer/broiler cycles, lighting, egg quality and humane culling awareness", "Production-cycle chart; egg quality grading with clean eggs", "Cycle charts, clean eggs, trays, record books"]'::jsonb, '- **Week 3 — Poultry production II:** Layer cycle, broiler cycle, lighting, feed/water management, egg quality/grading, mortality records, humane culling awareness, spent hens. Activities: Cycle chart; egg grading. Resources: Charts, clean eggs, trays.', 'TOPIC: Poultry production II — layer and broiler cycles

Meaning: A production cycle is the planned sequence from chick arrival to sale or end of lay. Layers are managed for eggs over many months; broilers are managed for fast meat growth over weeks.

The layer cycle:
1. Chicks are brooded with warmth, then grown as pullets; laying commonly begins about 18–20 weeks, rises to peak, then slowly declines — spent hens are sold/culled humanely at cycle end by adults.
2. Layers need calcium-rich layer feed, clean water always, nest boxes, perches where suitable and a lighting programme managed by adults (light influences laying; sudden changes stress birds).
3. Egg quality (step up from JSS 1 handling): grade by size and cleanliness, store cool with pointed end down in clean trays, sell oldest first; cracked/dirty eggs are separated.
4. Daily records of eggs collected, feed used, deaths and sales show laying percentage and profit; sudden drops warn of disease, feed/water problems or stress.

The broiler cycle:
1. Broiler chicks grow rapidly to market weight in about 6–8 weeks under good feeding, warmth, ventilation and hygiene; starter then finisher feeds match growth stages.
2. Stocking density, litter dryness, drinker/feeder space and temperature control decide growth and leg health — overcrowding and wet litter cause disease and condemnation.
3. Feed conversion ratio (FCR) = feed eaten ÷ weight gained; lower FCR means more efficient growth (e.g. 3 kg feed for 1.5 kg gain = FCR 2.0).
4. Catching, transport and slaughter are adult, humane and legal processes; students observe records/hygiene only and never handle slaughter.

Health, welfare and culling awareness:
1. Vaccination, deworming and medication follow veterinary programmes by trained adults; sick birds are isolated and reported, dead birds removed promptly by adults with hygiene.
2. Humane culling removes suffering, chronically sick or non-laying birds by approved adult methods — never cruelty, starvation or dumping live birds.
3. Biosecurity: limit visitors, clean footwear/clothing, rodent/wild-bird control, clean water lines and rest houses between batches.
4. Welfare checks daily: birds active, eating/drinking, litter dry, air fresh, water clean — abnormal signs reported at once.

**Labelled diagram (draw and label):** Two labelled cycle timelines: LAYER — chick → brooding → pullet → lay from about 18–20 weeks → peak → decline → spent hen; BROILER — chick → starter → finisher → market about 6–8 weeks. Below, an egg tray labelled POINTED END DOWN, OLDEST FIRST.

| Feature | Layers | Broilers |
|---|---|---|
| Main product | Eggs | Meat |
| Cycle length | Many months of lay | About 6–8 weeks to market |
| Key feed need | Calcium for shells | Protein/energy for growth |
| Key record | Eggs/day, laying % | Weight gain, FCR |

Summary: Layers are managed through pullet growth into a long laying cycle with calcium, light and egg grading; broilers through a short growth cycle judged by FCR — both under strict hygiene, welfare and records.

Practice:
1. At what age do layers commonly begin laying?
2. Calculate FCR: 4 kg feed eaten, 2 kg weight gained.
3. Why store eggs pointed end down and sell oldest first?
4. Name three daily welfare checks.

Answers:
1. About 18–20 weeks when well fed.
2. FCR = 4 ÷ 2 = 2.0.
3. Keeps yolk centred/quality longer; oldest-first prevents spoilage losses.
4. Any three: activity, eating/drinking, dry litter, fresh air, clean water.'),
(4, 'Dairy and meat production: milk/meat hygiene and value addition', '["4", "Dairy and meat production: milk/meat hygiene and value addition", "Explain clean milk production, meat inspection awareness and value-added products", "Milk-hygiene demonstration discussion; product chart", "Product pictures/charts, sealed samples if available"]'::jsonb, '- **Week 4 — Dairy and meat:** Clean milk steps, mastitis awareness, milk cooling/storage, yoghurt/cheese awareness, meat inspection, humane/legal slaughter awareness, cold chain, value addition. Activities: Hygiene/product chart. Resources: Pictures/charts.', 'TOPIC: Dairy and meat production

Meaning: Dairy production produces milk and milk products. Meat production raises animals for slaughter and processing under inspection. Value addition processes raw products into higher-value goods, e.g. milk into yoghurt.

Clean milk production:
1. Milk only healthy animals; wash hands, clean udders/teats, use clean covered containers, and milk in a clean place away from dung/dust.
2. Mastitis is udder infection/inflammation — hot, swollen udder or clots/watery milk; such milk is discarded, the animal reported for veterinary care, never sold.
3. Cool milk quickly and keep it cold; bacteria multiply fast in warm milk, spoiling it and spreading disease (e.g. brucellosis, tuberculosis) — boil/pasteurise milk before drinking.
4. Record litres per animal daily; sudden drops signal illness, feed shortage or heat stress.

Meat hygiene and inspection awareness:
1. Slaughter is legal, humane and adult-only in approved places/abattoirs with veterinary meat inspection before and after slaughter; students never slaughter or handle carcasses unsupervised.
2. Inspection condemns diseased meat so it never reaches buyers; meat from sick/dead animals, or uninspected bush/roadside slaughter, is dangerous and often illegal.
3. Clean water, sharp adult-handled tools, protective clothing, waste disposal and cold storage (refrigeration) keep meat safe; the cold chain must not break between abattoir and buyer.
4. Cook meat thoroughly, separate raw meat from ready-to-eat foods, wash hands/boards/knives after raw meat, and refrigerate leftovers promptly.

Value addition and marketing:
1. Milk products include yoghurt, cheese, butter and ice cream awareness; meat products include smoked/dried meat and sausages made under hygiene rules.
2. Value addition earns more per litre/kilogram, extends shelf life and creates jobs, but demands strict hygiene, packaging, labelling (product, weight, date, producer) and honest weights.
3. Hides/skins, bones, blood meal and manure are by-products that add income when handled safely and legally.
4. Consumers pay for safety and trust: clean premises, inspected meat, boiled/pasteurised milk and neat packaging build repeat buyers.

**Labelled diagram (draw and label):** A labelled clean-milk chain: HEALTHY ANIMAL → WASH HANDS/UDDER → CLEAN COVERED CONTAINER → COOL QUICKLY → BOIL/PASTEURISE → CLEAN STORAGE. Beside it, a meat chain: APPROVED ABATTOIR → VETERINARY INSPECTION → COLD CHAIN → THOROUGH COOKING.

| Product | Value-added forms | Safety key |
|---|---|---|
| Milk | Yoghurt, cheese, butter | Boil/pasteurise, keep cold |
| Meat | Smoked/dried meat, sausages | Inspection, cold chain, cook well |
| Hides/skins | Leather goods | Safe curing/handling by adults |
| Manure | Compost, biogas awareness | Away from wells/homes |

Summary: Clean milk needs healthy animals, hygiene, rapid cooling and boiling/pasteurisation; safe meat needs approved humane slaughter, veterinary inspection and an unbroken cold chain; value addition raises income only with hygiene and honest labelling.

Practice:
1. State four clean-milk steps.
2. What is mastitis and what happens to its milk?
3. Why must meat be inspected?
4. Name two value-added milk products and two meat products.

Answers:
1. Any four steps: milk only healthy animals; wash hands and udder; use a clean covered container; cool the milk quickly; boil/pasteurise before drinking.
2. Udder infection/inflammation; milk is discarded and the animal reported for veterinary care.
3. To condemn diseased meat and protect consumers from disease.
4. E.g. yoghurt/cheese/butter; smoked/dried meat/sausages.'),
(5, 'Fish farming and beekeeping as livestock enterprises', '["5", "Fish farming and beekeeping as livestock enterprises", "Explain pond fish culture and beekeeping basics with strict safety", "Pond/hive diagram study; enterprise comparison", "Pond/hive diagrams, pictures"]'::jsonb, '- **Week 5 — Fish and bees:** Pond types/site, stocking/feeding awareness, water quality, harvesting awareness; hive types, bee castes, honey/wax, pollination, sting safety. Activities: Diagram study. Resources: Pond/hive diagrams.', 'TOPIC: Fish farming and beekeeping

Meaning: Fish farming (aquaculture) rears fish in ponds/tanks for food and income. Beekeeping (apiculture) keeps honeybees in hives for honey, wax and pollination.

Fish farming basics:
1. Common Nigerian farmed fish include catfish (hardy, fast-growing) and tilapia; fingerlings (young fish) are stocked in earthen ponds, concrete tanks or tarpaulin ponds with reliable clean water.
2. Pond site needs water supply/drainage, protection from floods/predators/theft, and distance from pollution; pond water must stay oxygenated and not overcrowded or overfed.
3. Feeding uses quality fish feed by size/stage, given little and often; uneaten feed fouls water, so feeding response is watched and records kept.
4. Harvesting, sorting and marketing are adult-supervised; fish are kept fresh on ice, handled hygienically, and pond waste water must not pollute streams/wells.

Beekeeping basics:
1. A bee colony has one queen (lays eggs), many workers (female, collect nectar/pollen, make honey) and drones (male, mate with queen); bees pollinate crops as they forage.
2. Hive types include traditional hives and modern hives — the Langstroth (movable-frame) hive and the Kenyan top-bar hive (top bars only, no full frames) — awareness only placed in quiet, shaded, flowering areas away from paths/homes.
3. Products are honey, beeswax, propolis awareness and pollination services; honey is harvested and processed hygienically by trained adults in protective clothing.
4. Bees defend the hive by stinging; students never open hives, throw stones, or approach closely — observation is from a safe distance with the teacher, and sting-allergy medical plans are followed.

Enterprise comparison and safety:
1. Fish need daily feeding/water care and feed capital; bees need less daily labour but skill, protective equipment and flowering forage.
2. Both suit small land areas and add protein/income, but both fail without knowledge, records and market planning.
3. Pond edges are slippery: no running, no entering ponds, no unsupervised nets/hooks; report falls/cuts at once.
4. Report bee stings, fish kills or polluted water immediately; never eat dead fish found floating or honey from unknown sprayed areas.

**Labelled diagram (draw and label):** Two labelled panels: (1) fish pond cross-section — WATER, FISH, FEED at surface, INLET/OUTLET, bank with grass, adult feeding from bank; (2) beehive on a stand under shade — HIVE BOXES/FRAMES, ENTRANCE with bees, FLOWERS nearby, safe observation distance marked.

| Feature | Fish farming | Beekeeping |
|---|---|---|
| Products | Fish meat | Honey, wax, pollination |
| Daily care | Feeding, water checks | Low; periodic adult inspection |
| Main hazard | Drowning, slippery banks, water pollution | Stings, allergy |
| Key input | Fingerlings, quality feed, water | Hives, forage flowers, protective gear |

Summary: Fish farming stocks fingerlings in managed ponds/tanks with quality feed and clean water; beekeeping keeps queen/worker/drone colonies for honey/wax/pollination — both profitable only with knowledge, records and strict water/sting safety.

Practice:
1. Name two commonly farmed fish in Nigeria.
2. State the three bee castes and one job each.
3. Why must uneaten fish feed be avoided?
4. State two safety rules each for ponds and hives.

Answers:
1. Catfish and tilapia.
2. Queen lays eggs; workers collect nectar/pollen/make honey; drones mate with queen.
3. It fouls pond water, reduces oxygen and spreads disease.
4. Ponds: no entering/running, adult-supervised nets. Hives: never open/approach closely, observe from safe distance, allergy plan.'),
(6, 'Pasture and forage production: hay, silage and dry-season feeding', '["6", "Pasture and forage production: hay, silage and dry-season feeding", "Establish/manage pasture and conserve forage as hay/silage safely", "Forage plant identification; hay/silage steps chart", "Pasture pictures/samples, charts"]'::jsonb, '- **Week 6 — Pasture and forage:** Pasture establishment, grasses/legumes, rotational grazing, hay making, silage making, fodder trees, dry-season strategies, overgrazing. Activities: Plant ID; steps chart. Resources: Pictures/samples.', 'TOPIC: Pasture and forage production

Meaning: Pasture is land grown with grasses/legumes for grazing. Forage is plant material animals eat, grazed or cut and carried. Conserving forage as hay/silage feeds animals in the dry season.

Establishing and managing pasture:
1. Good pasture mixes grasses (energy/bulk, e.g. Guinea grass, elephant/Napier grass awareness) with legumes (protein, e.g. Centrosema, Stylosanthes, cowpea haulms awareness).
2. Establish by clearing, ploughing/ridging where appropriate, sowing seed/cuttings at rains, weeding young pasture and protecting it until established.
3. Rotational grazing moves animals between paddocks so grazed areas rest and regrow; continuous overgrazing bares soil, invites weeds/erosion and starves animals later.
4. Cut-and-carry systems cut forage and feed housed animals (zero grazing), reducing trampling and disease spread but needing labour.

Hay and silage:
1. Hay is forage cut at good leafy stage, dried quickly in sun (turned for even drying), and stored dry under cover off the ground; mouldy hay is dangerous and must not be fed.
2. Silage is chopped green forage packed tightly without air in a pit/silo/bag and fermented; it stays moist and nutritious for dry-season feeding when made and sealed correctly by adults.
3. Fodder trees/shrubs (e.g. Gliricidia, Leucaena awareness) and crop residues (maize stover, groundnut haulms) supplement dry-season diets; some plants are toxic — identify before feeding.
4. Plan dry-season feed before rains end: estimate animal numbers × days × daily forage, conserve surplus, and buy/store supplements early when cheaper.

Soil, environment and safety:
1. Legumes fix nitrogen and improve soil; manure returned to pasture/fields completes the crop-livestock cycle.
2. Protect water points from trampling/mud, plant grass strips against erosion, and never burn pasture carelessly — fire destroys soil life, fences and neighbours'' property.
3. Cutting tools are used only by adults; tools are counted and stored safely. Students identify plants, record, and handle only safe already-cut forage, washing hands after.
4. Report poisonous plants, mouldy forage or animals refusing feed/bloating at once; bloated ruminants need urgent adult/veterinary help.

**Labelled diagram (draw and label):** A labelled rotational-grazing plan: four PADDOCKS, animals in Paddock 1, others RESTING/REGROWING, water point and shade marked, arrows showing rotation. Beside it, hay steps: CUT → DRY/TURN → STORE DRY; silage steps: CHOP → PACK WITHOUT AIR → SEAL → FERMENT.

| Feed conservation | Method | Storage |
|---|---|---|
| Hay | Cut, sun-dry, turn | Dry, under cover, off ground |
| Silage | Chop, pack airtight, ferment | Sealed pit/silo/bag |
| Crop residues | Collect haulms/stover | Dry stacks, mould-free |
| Fodder trees | Cut leaves/branches | Fresh, identified safe species |

Summary: Grass-legume pasture under rotational grazing, conserved as hay/silage with residues and fodder trees, carries ruminants through the dry season — planned before rains end and guarded against overgrazing, mould and toxic plants.

Practice:
1. Why mix legumes with grasses in pasture?
2. Distinguish hay from silage.
3. What is rotational grazing and why is it used?
4. Why must mouldy hay never be fed?

Answers:
1. Legumes add protein and fix nitrogen for soil/pasture growth.
2. Hay is dried forage stored dry; silage is moist chopped forage fermented airtight.
3. Moving animals between paddocks so grazed areas rest/regrow; prevents overgrazing/erosion.
4. Mould toxins poison animals and cause illness/abortion/death.'),
(7, 'Feed formulation and feed quality', '["7", "Feed formulation and feed quality", "Balance a simple ration by Pearson square and judge/store feed safely", "Pearson-square calculations; feed-store inspection checklist", "Calculators, sealed feed samples/pictures"]'::jsonb, '- **Week 7 — Feed formulation:** Nutrient needs by class, Pearson square, ration examples, feed ingredients quality, mycotoxins, storage pests, feed labels, least-cost awareness. Activities: Calculations; store checklist. Resources: Calculators, sealed samples.', 'TOPIC: Feed formulation and feed quality

Meaning: Feed formulation is mixing ingredients in correct proportions to meet an animal''s nutrient needs. A ration is the total feed given in 24 hours.

Nutrient needs and ingredients:
1. Needs differ by species, age and purpose: growing/laying/lactating animals need more protein/energy than dry adult animals at maintenance.
2. Energy feeds include maize, sorghum, cassava products (properly processed) and rice bran awareness; protein feeds include soybean meal, groundnut cake, fish meal awareness.
3. Minerals (calcium, phosphorus, salt), vitamins and clean water complete the ration; premixes/mineral licks follow label/veterinary guidance only.
4. Toxic/unsafe feeds include mouldy grain (mycotoxins), raw cassava with cyanide, cottonseed excess, and unknown industrial waste — never feed what you cannot identify.

Pearson square (teaching arithmetic):
1. The Pearson square balances two ingredients to a target protein level: place target in the centre, ingredient protein % at left corners, subtract diagonally (ignore signs) for parts of each.
2. Example: target 16% protein from maize (10%) and soybean meal (44%): maize parts = 44 − 16 = 28; soybean parts = 16 − 10 = 6; total 34 parts. Maize = 28/34 × 100 ≈ 82.4 kg and soybean meal = 6/34 × 100 ≈ 17.6 kg in 100 kg mix. [Teaching example only — real rations need nutritionist/veterinary guidance.]
3. Check the mix: (82.4 × 10% + 17.6 × 44%) ÷ 100 ≈ 16.0% protein — arithmetic checks prevent costly errors.
4. Least-cost formulation chooses cheapest ingredients that still meet needs; cheapest feed that animals refuse or that lacks nutrients is false economy.

Feed quality and storage:
1. Judge feed by smell (fresh, not musty/rancid), colour, dryness, absence of mould/insects/stones, and label (ingredients, protein %, expiry, manufacturer).
2. Store feed dry, cool, off the floor on pallets, away from chemicals/pesticides, in labelled bins; use oldest stock first (first in, first out).
3. Rodents/insects spoil and contaminate feed; rodent-proof stores, traps by adults and cleanliness protect feed without students handling poisons.
4. Change rations gradually over several days; sudden changes upset digestion, especially in ruminants and poultry.

**Labelled diagram (draw and label):** A labelled Pearson square: centre TARGET 16%, top-left MAIZE 10%, bottom-left SOYBEAN MEAL 44%, diagonal subtraction arrows to parts 28 (maize) and 6 (soybean), total 34 parts, converted to kg per 100 kg. Beside it, a feed-store sketch: pallets, labelled bins, dry roof, oldest-first arrow.

| Item | Example | Note |
|---|---|---|
| Energy feed | Maize, sorghum | Bulk of ration |
| Protein feed | Soybean meal, groundnut cake | Growth, eggs, milk |
| Mineral source | Limestone/oyster shell awareness, salt | Bones, shells; label guidance |
| Unsafe feed | Mouldy grain, raw cassava | Mycotoxins/cyanide danger |

Summary: Formulation matches ingredients to nutrient needs, balanced simply by Pearson square as teaching arithmetic, and protected by quality judgement, dry labelled storage and gradual ration changes.

Practice:
1. Use Pearson square: target 18% from maize 10% and groundnut cake 42%. Parts of each?
2. Convert your answer to kg in 100 kg (approx.).
3. Name three signs of poor feed quality.
4. Why change rations gradually?

Answers:
1. Maize parts = 42 − 18 = 24; groundnut cake parts = 18 − 10 = 8; total 32 parts.
2. Maize 24/32 × 100 = 75 kg; groundnut cake 8/32 × 100 = 25 kg (teaching example).
3. Any three: musty/rancid smell, mould, insects, dampness, stones, expired/unlabelled.
4. Digestive microbes/animals adapt slowly; sudden change causes upset, refusal and production drop.'),
(8, 'Parasites and disease-control programmes', '["8", "Parasites and disease-control programmes", "Explain internal/external parasites, vaccination/deworming programmes and outbreak response", "Parasite/disease chart work; programme calendar practice", "Health posters, programme charts, record books"]'::jsonb, '- **Week 8 — Parasites and control programmes:** Endo/ectoparasites, tick/worm life cycles awareness, deworming/vaccination calendars, quarantine, outbreak reporting, carcass disposal direction, resistance awareness. Activities: Chart/calendar practice. Resources: Posters, record books.', 'TOPIC: Parasites and disease-control programmes

Meaning: A parasite lives on or in an animal and harms it. A disease-control programme is a planned calendar of prevention — vaccination, deworming, hygiene and quarantine — instead of waiting for outbreaks.

Parasites:
1. Internal parasites (endoparasites) include roundworms, tapeworms and liver flukes; signs include weight loss, diarrhoea, anaemia (pale eyelids/gums), poor growth/laying and pot-belly in young stock.
2. External parasites (ectoparasites) include ticks, lice, mites and fleas; they irritate skin, suck blood, reduce production and ticks transmit diseases.
3. Parasite life cycles pass through dung, pasture, water/snails or other animals; rotational grazing, clean water, dung removal and avoiding wet snail habitats break cycles.
4. Deworming and dipping/spraying are veterinary-directed adult tasks with correct products/doses; wrong use wastes money, poisons animals and breeds resistant parasites.

Disease-control programmes:
1. Vaccination calendars protect against diseases such as Newcastle disease (poultry), PPR (goats/sheep) and foot-and-mouth awareness (cattle) — timing/products follow veterinary/extension schedules, never guesswork.
2. Quarantine new animals separately for an observation period set by veterinary guidance, inspect/treat before mixing, and isolate sick animals immediately.
3. Biosecurity routines, stepped up from JSS 1: a visitor log and gate control, all-in/all-out batch filling so each house rests empty between batches, adult-managed footbaths at every pen door, and weekly checks of water lines, feed store and rodent control.
4. Records enter vaccine/deworming dates, product names (adult-entered), animal groups treated and reactions; records prove programme compliance to buyers/officials.

Outbreak response and carcass safety:
1. Sudden deaths, many sick animals, abortions, or signs of diseases like anthrax/rabies/avian influenza are reported immediately to teacher/veterinary officer — students never touch, open or eat such animals.
2. Stop animal/product movement on/off the farm during suspected outbreaks until veterinary direction; disinfectants/chemicals are adult-handled.
3. Dead animals are disposed of only as directed (deep burial/burning by adults away from wells/streams); never dump carcasses in water, bushes or refuse where dogs/people spread disease.
4. Zoonosis protection always: handwashing, covering cuts, boiling milk, cooking eggs/meat, never sharing needles/razors, and seeking medical care after bites/scratches.

**Labelled diagram (draw and label):** A labelled parasite cycle: ANIMAL → DUNG with worm eggs → PASTURE/WATER → GRAZING ANIMAL, with break points marked ROTATION, CLEAN WATER, DUNG REMOVAL, DEWORMING (vet-directed). Beside it, a programme calendar strip: VACCINATION, DEWORMING, QUARANTINE, RECORDS.

| Parasite type | Examples | Control awareness |
|---|---|---|
| Internal | Roundworms, tapeworms, flukes | Rotation, clean water, vet deworming |
| External | Ticks, lice, mites, fleas | Adult dipping/spraying, housing hygiene |
| Disease vectors | Ticks, biting flies, mosquitoes | Habitat control, housing screens awareness |

Summary: Internal/external parasites drain production through life cycles broken by rotation, hygiene and veterinary-directed treatment; vaccination calendars, quarantine, biosecurity, records and immediate outbreak reporting form the control programme.

Practice:
1. Distinguish internal from external parasites with examples.
2. Name three ways to break worm life cycles.
3. What must students do on sudden animal deaths?
4. Why are vaccination dates recorded?

Answers:
1. Internal live inside (worms/flukes); external live on skin (ticks/lice/mites).
2. Any three: rotational grazing, clean water, dung removal, avoid wet snail habitats, vet-directed deworming.
3. Never touch/eat them; report immediately to teacher/veterinary officer and keep away.
4. To prove protection, plan boosters and show compliance to buyers/officials.'),
(9, 'Enterprise planning, finance and value addition', '["9", "Enterprise planning, finance and value addition", "Write a simple business plan with break-even, marketing and ICT records", "Business-plan and break-even exercise", "Record books, calculators, mock receipts"]'::jsonb, '- **Week 9 — Enterprise planning:** Business plan sections, start-up/running costs, break-even, pricing, loans caution, cooperatives, branding/packaging, ICT records, risk. Activities: Plan/break-even exercise. Resources: Record books, calculators.', 'TOPIC: Enterprise planning, finance and value addition

Meaning: An enterprise is a business activity. A business plan is a written guide describing the product, market, production, costs, income and risks before money is spent.

Writing a simple business plan:
1. Sections: enterprise idea/product, customers/market, production plan (animals, housing, feed, health), start-up costs, running costs, expected income, risks and records.
2. Start-up costs are one-time (housing, equipment, breeding stock); running costs repeat (feed, health, labour, transport, water/power).
3. Market research asks who buys, how much, at what price, in which season, and who competitors are — producing before finding buyers invites losses.
4. Risks include disease, feed-price rises, theft, drought and price falls; plans reduce risk by starting small, biosecurity, insurance awareness and emergency savings.

Break-even and pricing:
1. Break-even point is where total income equals total cost — no profit, no loss; sales above it profit, below it lose.
2. Example: monthly costs ₦180,000; eggs sell at ₦150 each (teaching example). Break-even eggs = 180,000 ÷ 150 = 1,200 eggs monthly; selling 1,500 eggs gives income ₦225,000 and profit ₦45,000 before tax/other charges. [Check current local prices. Teaching simplification: the ₦180,000 monthly total is treated as the cost to cover; where each extra egg carries its own cost (feed, transport), break-even is fixed cost ÷ (price − cost per egg).]
3. Price from cost plus profit, checked against market price and quality; underpricing to ''sell fast'' can bankrupt the enterprise.
4. Loans caution: borrow only with a plan, clear interest/repayment terms in writing and income to repay; never borrow for consumption disguised as business.

Value addition, cooperatives and ICT records:
1. Grading, packaging, branding and processing (yoghurt, smoked fish/meat, packaged eggs/honey) raise value and trust when hygiene/labelling rules are kept.
2. Cooperatives let small farmers buy feed/inputs cheaper, share equipment/transport, access training/credit and sell stronger together.
3. ICT records use phone spreadsheets/apps (adult-supervised) for stock, feed, eggs/milk, sales and reminders, backed up on paper; never share passwords/financial details carelessly.
4. Honest weights, receipts, customer care and consistent quality build a brand buyers return to.

**Labelled diagram (draw and label):** A labelled break-even chart: horizontal axis EGGS SOLD, vertical axis NAIRA, TOTAL COST line, INCOME line crossing it at BREAK-EVEN (1,200 eggs in example), profit zone shaded above crossing, loss zone below. Beside it, business-plan sections as stacked blocks.

| Plan section | Key question |
|---|---|
| Product/market | Who buys, how much, what price? |
| Production | Animals, housing, feed, health how? |
| Start-up costs | One-time spending? |
| Running costs | Monthly repeating spending? |
| Income/break-even | Sales needed to cover costs? |
| Risks/records | What can go wrong; how tracked? |

Summary: A business plan tests product, market, production, costs, income and risks before spending; break-even arithmetic sets sales targets; value addition, cooperatives and ICT/paper records grow profit honestly.

Practice:
1. Distinguish start-up from running costs with examples.
2. Monthly costs ₦120,000; product sells ₦200 each. Break-even quantity? Profit at 800 sold?
3. Name three enterprise risks and one reducer each.
4. How do cooperatives help small livestock farmers?

Answers:
1. Start-up one-time (housing, breeding stock); running repeats (feed, health, transport).
2. Break-even 120,000 ÷ 200 = 600 units; income at 800 = ₦160,000, profit ₦40,000 (teaching example).
3. E.g. disease–biosecurity, feed prices–bulk/cooperative buying, theft–security, drought–conserved forage.
4. Cheaper inputs, shared equipment/transport, training/credit access, stronger selling.'),
(10, 'Revision and practical demonstration', '["10", "Revision and practical demonstration", "Revise and demonstrate the term''s housing, breeding, production, feed, health and enterprise learning", "Practical demonstration stations; written revision", "Charts, record books, sealed samples, soap/water"]'::jsonb, '- **Week 10 — Revision and practical demonstration:** Revision of Weeks 1–9. No new topic. Activities: Demonstration stations; written revision. Resources: Charts, records, soap/water.', 'TOPIC: Revision and practical demonstration

Meaning: Revision is revisiting learnt work to fix it firmly in memory and show skills correctly under assessment conditions. In livestock farming, revision proves knowledge, hygiene discipline and honest records.

Knowledge revision:
1. Site/housing design; breeding selection, mating systems, gestation/incubation; layer/broiler cycles, egg quality and FCR.
2. Dairy/meat hygiene and inspection; fish/beekeeping enterprises; pasture, hay/silage and dry-season feeding.
3. Feed formulation by Pearson square, feed quality/storage; parasites, vaccination/deworming programmes, quarantine and outbreak response.
4. Enterprise planning, break-even, value addition, cooperatives and ICT/paper records with teaching-example prices checked locally.

Practical demonstration:
1. Demonstrate handwashing, calm animal observation from safe positions, egg grading with clean eggs, feed identification from sealed samples/pictures and record-book entries.
2. Draw and label diagrams from memory: farm layout, breeding-record card, poultry cycles, milk/meat chains, pond/hive, rotational grazing, Pearson square, parasite cycle, break-even chart.
3. Explain what students must never do: touch sick/dead animals, give injections/medicines/chemicals, handle breeding/slaughter/hives, enter ponds, handle sharp tools/disinfectants, or eat raw milk/meat/eggs.
4. Show calculations neatly with units (%, kg, ₦, eggs, litres) and state assumptions.

Assessment readiness:
1. Marks reward correct knowledge, labelled diagrams, hygiene/safety discipline, neat records and honest calculations.
2. Written revision: definitions, matching systems/diseases/products, gestation/incubation values, Pearson-square and break-even calculations.
3. Bring record book, writing materials and closed shoes for practical areas; report illness, cuts or allergies before farm work.
4. After assessment, set one livestock skill target for next term, e.g. perfect breeding records or forage-plant identification.

**Labelled diagram (draw and label):** A labelled revision station map: HOUSING, BREEDING, POULTRY CYCLES, DAIRY/MEAT, FISH/BEES, PASTURE, FEED FORMULATION, HEALTH PROGRAMMES, ENTERPRISE, with a central HANDWASHING station and safety sign NEVER TOUCH SICK/DEAD ANIMALS — REPORT.

| Area | Weeks | Show it by |
|---|---|---|
| Housing/breeding | 1–2 | Layout plan, breeding records |
| Production | 3–5 | Cycles, hygiene chains, pond/hive |
| Feeds/pasture | 6–7 | Hay/silage steps, Pearson square |
| Health/enterprise | 8–9 | Programme calendar, break-even |

Summary: Week 10 revises Weeks 1–9 through demonstration stations and written practice. No new topic is introduced.

Practice:
1. State gestation/incubation for goat, pig and chicken egg.
2. Pearson square: target 20% from maize 10% and soybean meal 44%. Parts of each?
3. Monthly costs ₦90,000; price ₦150 each. Break-even? Profit at 800 sold?
4. State four outbreak/biosecurity rules.

Answers:
1. Goat about 5 months; pig about 114 days; chicken egg about 21 days.
2. Maize parts = 44 − 20 = 24; soybean parts = 20 − 10 = 10; total 34 parts (teaching example).
3. Break-even 600 units; income ₦120,000, profit ₦30,000 (teaching example).
4. Any four: report sudden deaths, never touch/eat sick/dead, stop movements, quarantine new/sick, handwashing, adult-only chemicals/disposal.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'livestock-farming' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'digital-literacy', 'Digital Literacy', 'digital-literacy', 10, true, '["Week", "Topic", "Key content", "BECE foundation"]', '["**Flags — read before printing:**\n1. **Subject name:** official BEC name at JSS is Digital Technologies, not Digital Literacy. Confirm which name the school timetable, report card and state scheme use, and align the cover before printing.\n2. **Pacing is an MOA scaffold, not a verified NERDC topic list.** Published sequences for the new subject differ — some lead with digital media/game development, others with networks, databases or web design, and older Computer Studies schemes place these topics across JSS2/JSS3 differently. This source advances every JSS1 strand one step so no BECE foundation strand is missing whichever sequence the school adopts. Re-check against the live NERDC portal and the approved state scheme before printing; do not label this sequence \"the NERDC scheme\" until seen.\n3. **Equipment assumption:** shared computers/tablets are enough; no student needs a personal phone, personal account or home internet. Every practical idea has an unplugged (paper) equivalent in the notes. Online work only under supervision, on school/demo accounts; no student publishes personal information or a public website.\n4. **Software names** are given generically with common examples; menu names differ between versions — the concepts transfer. HTML in Week 7 is read-and-recognise level, written in a plain text editor offline; no hosting is required.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 is revision only — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Hardware care and troubleshooting', '["1", "Hardware care and troubleshooting", "Peripherals, maintenance, fault-finding steps, backup", "Care rules; simple fault diagnosis"]'::jsonb, '- **Week 1 — Hardware care and troubleshooting:** Input/output/storage peripherals revisited at choice level; preventive maintenance; safe cleaning/power care; systematic fault-finding; backup rule.', 'TOPIC: Hardware care and troubleshooting

Meaning: Hardware is the physical parts of a computer system (JSS1). A peripheral is a device connected to the system unit — input, output or storage. Maintenance is the care that keeps hardware working; troubleshooting is finding and fixing faults in an orderly way.

Choosing peripherals for a task:
| Task | Suitable devices | Why |
|---|---|---|
| Enter a long essay | Keyboard (input), monitor (output) | Fast text entry; see work as it grows |
| Record a school song | Microphone (input), speakers/headphones (output) | Capture and play back sound |
| Copy a printed photo into a project | Scanner/camera (input), printer (output) | Digitise, then print the result |
| Carry files between school and home | USB flash drive / approved cloud storage | Portable storage; keep a backup copy |

Preventive maintenance:
1. Keep food/drink away; clean screens/keyboards with a soft dry cloth; never spray liquid directly on equipment.
2. Use surge protection where available; shut down properly instead of switching off power mid-work.
3. Keep vents unblocked so the system unit can cool; report damaged cables and never force connectors.
4. Keep software updated under teacher/technician direction; run approved antivirus scans (Week 8).

Troubleshooting — a safe order:
1. **Check the obvious:** power on? cable seated? correct input/source selected? paper/ink in printer?
2. **Read the message:** error messages and lights are information, not decoration; write the exact words down.
3. **Change one thing at a time** and test, so the fix that worked is known.
4. **Restart** the application, then the device if needed, after saving work.
5. **Escalate:** if there is smoke, sparking, swelling battery, liquid spill or repeated failure — stop, switch off safely if trained to do so, and report to the teacher/technician. Students never open a system unit or power supply.

Backup — the 3-2-1 idea in school form:
Keep three copies of important work, on two different media (e.g. school computer + approved flash drive), with one copy offsite/cloud; at minimum keep two copies in two places, so one failure does not destroy the only copy. A backup that has never been opened/tested is a hope, not a backup.

Worked example — diagnosing "printer will not print":
1. Power light on? Yes. 2. Cable/wireless connected? Yes. 3. Paper loaded? No — load paper. 4. Test print: works. Fault found by checking in order, without changing settings at random. If paper had been loaded, the next checks would be ink/toner, selected printer, and the print queue.

Summary: Peripherals are chosen by task. Clean, cool, correctly powered hardware lasts longer; faults are found by checking power, connections, messages and one change at a time — and dangerous faults are reported, never opened by students.

Practice:
1. Define peripheral, maintenance and troubleshooting.
2. Choose devices for: (a) recording a voice note, (b) printing a poster, (c) entering examination scores.
3. State four preventive-maintenance rules for a computer laboratory.
4. A monitor shows nothing. List your first four checks in order.
5. Why keep work in two places? What makes a backup trustworthy?

Answers:
1. Peripheral: device connected to the system unit. Maintenance: care keeping hardware working. Troubleshooting: orderly fault-finding and fixing.
2. (a) Microphone + speakers/headphones; (b) monitor + printer (scanner/camera if image is printed); (c) keyboard/mouse + monitor, storage to save.
3. Any four: no food/drink, dry-cloth cleaning, surge protection/proper shutdown, vents clear, report damaged cables, updates/antivirus under direction.
4. Power on; cable seated; correct input/source; brightness/sleep — then read messages, restart, escalate.
5. One failure must not destroy the only copy; a tested/openable second copy is trustworthy.'),
(2, 'Operating systems, files and licensing', '["2", "Operating systems, files and licensing", "OS functions, folders/paths, file types, licences", "File management; legal software use"]'::jsonb, '- **Week 2 — Operating systems, files and licensing:** OS functions and types; files, folders, paths and extensions; searching/sorting files; proprietary, freeware and open-source licensing; piracy.', 'TOPIC: Operating systems, files and licensing

Meaning: An operating system (OS) is system software that manages hardware, files, users and applications, and provides the interface (windows, icons, menus or touch) people use. A file is a named collection of data stored as one unit; a folder (directory) organises files and other folders.

Functions of an operating system:
1. Starts the computer and manages CPU, memory and devices.
2. Provides the user interface and runs applications.
3. Manages files/folders, users/permissions and security settings.
4. Handles input/output — printing, storage, network connections.

Files, folders and paths:
1. A **path** shows where a file lives, e.g. `Documents/JSS2/Business-Notes.docx` — folder, subfolder, file.
2. The **extension** after the dot hints at type: `.docx` word-processing document, `.xlsx` spreadsheet, `.pptx` presentation, `.pdf` portable document, `.jpg`/`.png` images, `.mp3` audio, `.mp4` video. Extensions can be renamed, so they are clues, not proof.
3. Good organisation: one folder per subject/project, clear file names with date/version (`Essay-Draft2-2026-01-15`), no spaces-or-symbols confusion, and regular clearing of duplicates. Search and sort (by name, date, size, type) find files quickly.

Software licensing:
| Type | Meaning | Example behaviour |
|---|---|---|
| Proprietary/commercial | Owned by a company; use under paid licence terms | Install only as licensed; copying for friends is piracy |
| Freeware | Free to use at no charge; source code may or may not be available — check the licence; ownership remains with the maker | Use free; do not claim or resell as your own |
| Open source | Source code available; licence permits study/change/share under its terms | Use and adapt while obeying the licence |
| Shareware/trial | Try first, pay to continue/full features | Respect trial limits and expiry |

Piracy is unauthorised copying/use of software (or media). It breaks the law and licence, risks malware in cracked copies, and denies makers payment for their work.

Worked example — organising a messy folder:
Files: `final.docx`, `final2.docx`, `IMG_009.jpg`, `scores.xlsx`, `notes.txt` all on the desktop.
Organised: `JSS2/English/Essay-Final.docx`, `JSS2/Media/School-Photo.jpg`, `JSS2/Business/Scores.xlsx`, `JSS2/Notes/Revision-Notes.txt`, with the older draft moved to `JSS2/English/Old-Drafts/`. Every file can now be found by subject, and "final" appears once.

Summary: The OS manages hardware, interface, applications and files. Paths and extensions locate and identify files; subject folders and dated names keep work findable. Software must be used under its licence — proprietary, freeware, open source or trial.

Practice:
1. Define operating system, file and folder. State three OS functions.
2. In `Documents/JSS2/Scores.xlsx`, identify folder, subfolder, file name and extension.
3. Match extension to type: .pdf, .mp3, .pptx, .png.
4. Distinguish between freeware and open-source software.
5. Why is software piracy wrong? Give three reasons.

Answers:
1. OS: system software managing hardware/files/users/applications and interface. File: named stored data unit. Folder: container organising files/folders. Functions (any three): start/manage resources, interface/run apps, files/users/security, input/output.
2. Folder Documents; subfolder JSS2; file Scores; extension .xlsx (spreadsheet).
3. .pdf portable document; .mp3 audio; .pptx presentation; .png image.
4. Freeware: free to use, ownership/source retained. Open source: source available to study/change/share under licence terms.
5. Any three: breaks law/licence, malware risk, denies makers payment, no support/updates.'),
(3, 'Advanced word processing', '["3", "Advanced word processing", "Styles, headers/footers, contents, mail merge", "Professional document features"]'::jsonb, '- **Week 3 — Advanced word processing:** Styles and consistent formatting; headers, footers and page numbers; automatic table of contents in outline; tables revisited at design level; mail merge concept and steps.', 'TOPIC: Advanced word processing

Meaning: Word processing (JSS1) creates and formats documents. Advanced word processing uses styles and automatic features so long documents stay consistent and easy to update — essays, project reports, letters and school publications.

Styles:
1. A **style** is a named set of formatting (font, size, spacing, alignment) applied in one click — e.g. Heading 1, Heading 2, Normal.
2. Change the style once and every paragraph using it updates together. Manual formatting paragraph-by-paragraph drifts and wastes time.
3. Headings styled properly let the software build an automatic **table of contents** and navigation outline.

Headers, footers and page numbers:
1. A **header** repeats at the top of pages (document title, school name); a **footer** repeats at the bottom (page number, date, file name).
2. Page numbers are inserted as a field, not typed, so they renumber automatically when pages are added.

Tables, images and references (design level):
1. Tables present structured information; header rows repeat on new pages and columns align by content type.
2. Images need captions and alt text (Week 6) so the document still makes sense when printed in black-and-white or read aloud.
3. Footnotes/endnotes and a reference list credit sources (JSS1 citing, Week 8 copyright).

Mail merge:
1. Meaning: combining one template letter with a data list (names, classes, scores) to produce many personalised copies.
2. Steps: write template with placeholders/fields → connect data list (spreadsheet/table) → insert fields (e.g. «Name», «Class») → preview → merge to new document/print.
3. Uses: report letters, certificates, invitation letters. Check merged output before printing — one wrong field repeats in every copy, and personal data must be handled confidentially.

Worked example — mail-merge preview:
Template: "Dear «Name» of «Class», your Business Studies score is «Score»."
Data row: Name = Adaeze, Class = JSS2B, Score = 78.
Merged letter: "Dear Adaeze of JSS2B, your Business Studies score is 78."
A second row (Bello, JSS2A, 64) produces the same letter with Bello''s details — one template, many correct copies, after previewing both.

Summary: Styles keep long documents consistent and power automatic contents; headers/footers/page-number fields repeat and renumber themselves; mail merge personalises one template from a data list — always preview before printing.

Practice:
1. Define style and state two advantages over manual formatting.
2. Distinguish between header and footer, with one example content for each.
3. Why insert page numbers as a field instead of typing them?
4. Outline the steps of mail merge.
5. Template: "«Name» scored «Score» in «Subject»." Data: Musa, 71, Digital Literacy. Write the merged sentence.

Answers:
1. Named formatting set applied at once. Advantages: consistency, one-change updates everywhere, automatic contents/navigation (any two).
2. Header repeats at top (title/school); footer repeats at bottom (page number/date).
3. Fields renumber automatically when pages change; typed numbers go wrong.
4. Template with fields → connect data list → insert fields → preview → merge/print.
5. "Musa scored 71 in Digital Literacy."'),
(4, 'Advanced spreadsheets', '["4", "Advanced spreadsheets", "IF/COUNTIF, absolute references, filter, validation", "Formula logic; data handling"]'::jsonb, '- **Week 4 — Advanced spreadsheets:** Comparison/logic formulas (IF), COUNTIF/SUMIF in outline; relative vs absolute references; sorting/filtering; data validation; conditional formatting in outline.', 'TOPIC: Advanced spreadsheets

Meaning: A spreadsheet (JSS1) stores data in cells and calculates with formulas/functions such as SUM and AVERAGE. Advanced spreadsheets make decisions with logic, copy formulas safely, and control/filter data so large tables stay trustworthy.

Logic formulas:
1. **IF** tests a condition and returns one value if true, another if false: `=IF(B2>=50,"Pass","Fail")` — score in B2 of 50 or more shows Pass, otherwise Fail.
2. **COUNTIF** counts cells meeting a condition: `=COUNTIF(B2:B31,">=50")` counts passes in B2:B31.
3. **SUMIF** in outline adds only cells meeting a condition, e.g. total sales for one class.

Relative and absolute references:
1. A **relative reference** (B2) adjusts when a formula is copied — copying `=B2*C2` down one row gives `=B3*C3`. This is usually wanted.
2. An **absolute reference** ($B$2) stays fixed when copied — used for a single value every row needs, such as a tax rate, exchange rate or pass mark stored in one cell: `=B2*$D$1`.
3. Mixing them up is a classic error: totals drift because the fixed value moved.

Sorting, filtering and validation:
1. **Sorting** orders rows (A–Z, smallest–largest, by date). Sort the whole table, not one column alone, or rows scramble.
2. **Filtering** shows only rows meeting chosen criteria (e.g. Class = JSS2B and Score >= 50) without deleting others.
3. **Data validation** restricts entry (whole number 0–100 for scores, list of classes) and warns on impossible values.
4. **Conditional formatting** in outline colours cells by rule (scores below 50 shaded) — formatting follows the data automatically.

Worked example — class scores:
Scores in B2:B6: 78, 45, 64, 50, 92. Pass mark in D1: 50.
1. In C2: `=IF(B2>=$D$1,"Pass","Fail")`, copied down: Pass, Fail, Pass, Pass, Pass.
2. Passes: `=COUNTIF(B2:B6,">=50")` = **4**. Fails: `=COUNTIF(B2:B6,"<50")` = **1**. Check: 4 + 1 = 5 students. ✓
3. Average (JSS1): `=AVERAGE(B2:B6)` = (78+45+64+50+92) ÷ 5 = 329 ÷ 5 = **65.8**.

Summary: IF decides, COUNTIF counts by condition, absolute references pin fixed values while formulas copy, and sorting/filtering/validation keep big tables ordered and honest.

Practice:
1. Write an IF formula that shows "Distinction" if the score in B2 is 75 or more, otherwise "Pass/Fail check".
2. Scores in B2:B7 are 40, 55, 60, 35, 80, 50. What does `=COUNTIF(B2:B7,">=50")` return? Show your counting.
3. Explain relative vs absolute reference, with one use of an absolute reference.
4. Why must a whole table be sorted together, not one column?
5. Give two data-validation rules for a scores sheet.

Answers:
1. `=IF(B2>=75,"Distinction","Pass/Fail check")`.
2. Values ≥50: 55, 60, 80, 50 = **4**.
3. Relative adjusts when copied (B2→B3); absolute stays fixed ($D$1) for a shared value such as pass mark/tax rate.
4. Sorting one column alone separates values from their rows — names and scores no longer match.
5. Any two: score whole number 0–100; class chosen from a list; date within term; no blank name.'),
(5, 'Databases', '["5", "Databases", "Tables, fields, records, keys, queries, forms/reports", "Database vocabulary and queries"]'::jsonb, '- **Week 5 — Databases:** Meaning and advantages over flat lists; table/field/record; data types; primary key; queries with criteria; forms and reports.', 'TOPIC: Databases

Meaning: A database is an organised collection of data stored electronically so it can be searched, sorted, updated and reported quickly. A spreadsheet list can hold data, but a database is built for many records, shared use, validation and questions (queries) across the data.

Structure:
1. A **table** holds one kind of thing (Students, Books, Scores).
2. A **field** is one category/column (Name, Class, Date of Birth). A **record** is one complete row (one student).
3. **Data types** control what a field accepts: text, number, date, yes/no.
4. A **primary key** is a field that uniquely identifies each record (Admission Number) — no two records share it, so similar names never confuse the system.

Queries, forms and reports:
1. A **query** asks a question with criteria: Class = "JSS2B" AND Score >= 50. AND narrows (both true); OR widens (either true).
2. A **form** is a friendly screen for entering/viewing one record at a time, with validation.
3. A **report** presents query/table results formatted for printing (class list, library overdue list).

Worked example — library books table:
| BookID (key) | Title | Author | Copies | Available |
|---|---|---|---|---|
| B001 | Business Basics | A. Musa | 4 | Yes |
| B002 | Digital Skills | B. Eze | 2 | No |
| B003 | Citizenship Today | C. Adeyemi | 3 | Yes |
| B004 | Maths Practice | D. Okafor | 5 | Yes |

Query: Available = Yes AND Copies >= 3 returns B001, B003, B004 — **3 records**. Query: Available = No returns B002 only. BookID, not Title, is the key because two books could share a similar title but never the same ID.

Advantages and care:
1. Fast search/sort, less duplication, validation, shared access with permissions, reports on demand.
2. Personal data in databases (names, scores, health) must be accurate, access-controlled and backed up (Weeks 1, 8); wrong data produces wrong decisions confidently.

Summary: Databases organise records in tables of fields, identified by a primary key, questioned by queries, entered through forms and printed as reports — faster and safer than scattered lists when data grows.

Practice:
1. Define database, table, field, record and primary key.
2. In the worked example, how many fields and records does the Books table have?
3. Write criteria (in words) to find available books with fewer than 3 copies. Which record(s) return?
4. Explain AND vs OR in a query, with an example.
5. State three advantages of a database over a paper register.

Answers:
1. Database: organised electronic data collection for search/update/report. Table: one kind of thing. Field: category/column. Record: one complete row. Primary key: unique identifier per record.
2. Fields: 5 (BookID, Title, Author, Copies, Available). Records: 4.
3. Available = Yes AND Copies < 3. None return (available copies are 4, 3, 5).
4. AND: both conditions true (narrows). OR: either true (widens). E.g. Class=JSS2B OR Class=JSS2C finds both classes.
5. Any three: fast search/sort, less duplication, validation, shared/permissions, instant reports, backup.'),
(6, 'Digital media', '["6", "Digital media", "Image/audio/video, formats, compression, editing", "Media types and file choices"]'::jsonb, '- **Week 6 — Digital media:** Pixels/resolution; image, audio and video formats; compression and file size; basic editing operations; accessibility (alt text, captions).', 'TOPIC: Digital media

Meaning: Digital media is content created/stored electronically — images, audio, video, animation and text. JSS1 created documents/slides; this week understands media files themselves: quality, format, size and responsible editing.

Images:
1. A digital image is made of **pixels** (tiny coloured dots). **Resolution** is pixel count (e.g. 1920 × 1080); more pixels usually means sharper detail and larger file size.
2. Common formats: **JPG** (photos, small size, some quality lost in compression), **PNG** (sharp graphics/text, transparency, larger), **GIF** (simple animation, limited colours).

Audio and video:
1. **MP3** compresses audio to small size; **WAV** keeps full quality at large size.
2. **MP4** is a common video container for school/web use. Video size grows with resolution, frame rate, length and quality settings.
3. **Compression** reduces file size: lossless compression restores the exact original; lossy compression discards some detail permanently for much smaller files.

Worked example — file-size sense:
An uncompressed photo is 6 MB. Saved as JPG it becomes 600 KB.
Using 1 MB = 1,024 KB (JSS1): 6 MB = 6 × 1,024 = 6,144 KB. Saving = 6,144 − 600 = **5,544 KB**, roughly a tenfold reduction — easier to store/send, with slight quality loss that must be acceptable for the purpose. A poster for print needs quality; a slide thumbnail does not.

Editing and accessibility:
1. Basic operations: crop, resize, rotate, adjust brightness/contrast, trim audio/video, add titles/captions, combine clips.
2. Keep the original file; edit a copy. Name versions clearly (Week 2).
3. **Alt text** describes an image for screen readers; **captions/subtitles** make video accessible and understandable without sound. Media without them excludes some users.
4. Only use media you made, have permission for, or that is licensed for reuse (Week 8); credit creators.

Summary: Pixels and resolution set image quality; JPG/PNG, MP3/WAV and MP4 balance quality against size through compression. Edit copies, keep originals, add alt text/captions, and respect ownership.

Practice:
1. Define pixel, resolution and compression.
2. Choose a format and justify: (a) photo for a website, (b) school logo with transparent background, (c) voice recording to send cheaply.
3. A 4 MB image is compressed to 512 KB. Using 1 MB = 1,024 KB, find the saving in KB.
4. Distinguish between lossless and lossy compression.
5. Why add alt text and captions? Why edit a copy, not the original?

Answers:
1. Pixel: tiny coloured dot making an image. Resolution: pixel dimensions/count. Compression: reducing file size.
2. (a) JPG — small photo file. (b) PNG — transparency/sharp edges. (c) MP3 — small audio file.
3. 4 MB = 4,096 KB. Saving = 4,096 − 512 = 3,584 KB.
4. Lossless restores exact original; lossy permanently discards detail for smaller size.
5. Accessibility for screen-reader/deaf/no-sound users; original stays safe if editing goes wrong.'),
(7, 'Networks and web creation', '["7", "Networks and web creation", "LAN/WAN, topologies, internet addressing, HTML basics", "Network types; web-page structure"]'::jsonb, '- **Week 7 — Networks and web creation:** LAN/WAN and network devices; star/bus/ring topologies; IP address, domain name and DNS in outline; HTML tags for heading/paragraph/link/image/list; browsers rendering pages.', 'TOPIC: Networks and web creation

Meaning: A computer network connects devices so they can share data, printers, storage and internet access. JSS1 met networks/internet in outline; this week classifies networks, maps their shapes, and reads how web pages are built.

Network types and devices:
1. **LAN (Local Area Network):** small area — classroom, school, office. **WAN (Wide Area Network):** large area — between cities/countries; the internet is the largest WAN, a network of networks.
2. Devices: **switch** connects devices within a LAN; **router** connects networks (e.g. school LAN to internet); **modem/ONT** connects to the service provider line; **server** provides shared files/services; **client** requests them.
3. Wired (cable) connections are usually faster/more stable; wireless (Wi-Fi) is flexible. Both need passwords/permissions (Week 8).

Topologies — the shape of connections:
| Topology | Shape | Strength | Weakness |
|---|---|---|---|
| Star | All devices connect to a central switch | One cable failure affects one device; easy to add devices | Central switch failure stops the network |
| Bus | All share one main cable | Simple/cheap for tiny networks | Main cable failure/bottleneck affects all |
| Ring | Devices in a circle, data passes around | Orderly data flow | One break can disrupt the ring (modern versions vary) |

Addressing in outline:
Devices on a network have **IP addresses** (numbers); home/school devices usually have private addresses inside the LAN, sharing one public address to the internet through the router (NAT, outline). People use **domain names** (words); **DNS** (Domain Name System) translates domain names to IP addresses, like a contacts list translating names to phone numbers. A **URL** is the full address of a resource (protocol + domain + path).

Web creation — HTML basics:
HTML (HyperText Markup Language) structures a web page with tags. A browser reads the tags and renders the page.
```html
<!DOCTYPE html>
<html>
  <head><title>JSS2 Business Club</title></head>
  <body>
    <h1>Welcome to Business Club</h1>
    <p>We meet every Thursday.</p>
    <ul>
      <li>Marketing</li>
      <li>Bookkeeping</li>
    </ul>
    <a href="https://example.org">Visit our partner</a>
    <img src="club.jpg" alt="Business Club members at work">
  </body>
</html>
```
Tag meanings: `h1` main heading, `p` paragraph, `ul`/`li` bulleted list, `a href` link, `img src` image with `alt` text (Week 6). Pages are written offline in a text editor and opened in a browser to preview; publishing/hosting and personal information are outside this term (flag 3).

Summary: LANs serve a building, WANs span distance, switches/routers connect them, and star topology dominates modern LANs. DNS turns names into IP addresses; HTML tags structure pages that browsers render.

Practice:
1. Define network, LAN and WAN.
2. Distinguish between switch, router and server.
3. Draw (in words) a star topology and state one strength and one weakness.
4. What does DNS do? Why do people use domain names instead of IP addresses?
5. In the HTML example, identify the heading, one list item, the link address and the image alt text.

Answers:
1. Network: connected devices sharing data/resources. LAN: small area. WAN: large area; internet is largest WAN.
2. Switch: connects devices within LAN. Router: connects networks. Server: provides shared files/services to clients.
3. Devices each cable to central switch. Strength: one cable failure affects one device. Weakness: central switch failure stops network.
4. DNS translates domain names to IP addresses; words are easier to remember than numbers.
5. Heading: "Welcome to Business Club". List item: Marketing (or Bookkeeping). Link: https://example.org. Alt: "Business Club members at work".'),
(8, 'Cybersecurity and digital citizenship', '["8", "Cybersecurity and digital citizenship", "Malware, phishing, authentication, copyright, misinformation", "Threats and protective behaviour"]'::jsonb, '- **Week 8 — Cybersecurity and digital citizenship:** Malware types; phishing/social engineering; strong authentication and two-factor authentication; copyright/plagiarism; checking misinformation and AI-generated content.', 'TOPIC: Cybersecurity and digital citizenship

Meaning: Cybersecurity is protecting devices, accounts and data from unauthorised access, damage and theft. Digital citizenship is behaving safely, legally and respectfully online. JSS1 covered passwords/privacy/cyberbullying basics; this week names the threats and stronger defences.

Threats:
1. **Malware** (malicious software): viruses attach to files, worms spread themselves, trojans disguise as useful programs, ransomware locks files and demands payment, spyware secretly watches/steals.
2. **Phishing:** fake messages/pages imitating a bank/school/company to steal passwords/codes. **Social engineering** manipulates people rather than machines — urgency, fear, authority and greed are its tools.
3. Other risks: weak/reused passwords, unsecured Wi-Fi, oversharing personal information, downloading pirated/cracked software (Week 2).

Defences:
1. Long, unique passwords/passphrases per account; a password manager where approved. Never share passwords, PINs or one-time codes.
2. **Two-factor authentication (2FA):** password plus a second proof (code/app/device), so a stolen password alone is not enough.
3. Keep software updated, use approved antivirus, back up important files (Week 1 — ransomware cannot lock the only copy if a clean backup exists).
4. Check sender/address and links before clicking; go to the official app/site directly instead of message links; report suspicious messages to a teacher/adult.

Copyright, plagiarism and AI:
1. **Copyright** protects original work (text, music, images, code); reuse needs permission/licence or a legal exception, with credit where required.
2. **Plagiarism** is presenting another''s work/words as your own — including copying without quotation/credit.
3. AI tools can draft, summarise and generate media, but output can be wrong, biased or copied in style/fact. Verify facts against trusted sources, disclose AI help where school rules require, and never submit AI work as unaided own work.

Checking misinformation:
1. Stop before sharing. Check source, author, date and evidence; look for the same story on independent trusted outlets.
2. Be suspicious of emotional headlines, edited images/video and "forward to everyone" pressure.
3. Correct yourself openly if you shared something false.

Worked example — spotting phishing:
Message: "URGENT! Your bank account is locked. Click bank-verify-now.example and enter PIN + code in 10 minutes."
Red flags: urgency/threat, unfamiliar link, request for PIN/code (real banks do not ask), pressure to act before thinking. Safe action: do not click or reply; open the official banking app or visit the bank; report the message. (Example address is fictional.)

Summary: Malware and phishing attack machines and people; unique passwords, 2FA, updates, antivirus, backups and link-checking defend them. Copyright/plagiarism rules and source-checking keep digital citizens honest, including with AI help.

Practice:
1. Define malware and phishing. Name three malware types.
2. What is two-factor authentication, and why is it stronger than a password alone?
3. List four red flags in a phishing message.
4. Distinguish between copyright and plagiarism.
5. A viral post claims school closes tomorrow, with no source. Outline how you verify before sharing.

Answers:
1. Malware: malicious software. Phishing: fake messages/pages stealing credentials. Types: virus, worm, trojan, ransomware, spyware (any three).
2. Password plus second proof (code/app/device); stolen password alone cannot enter.
3. Any four: urgency/threat, unfamiliar sender/link, request for PIN/code/password, spelling/design errors, too-good offer, pressure not to verify.
4. Copyright: legal protection of original work. Plagiarism: presenting another''s work as your own.
5. Check official school channel/notice, source/author/date, independent trusted reports; do not share until confirmed.'),
(9, 'Coding III: functions, lists and events', '["9", "Coding III: functions, lists and events", "Functions, lists, events, testing/debugging", "Program structure beyond sequence"]'::jsonb, '- **Week 9 — Coding III:** Functions (define/call, parameters in outline); lists/arrays and indexing; events; planning, testing and debugging a small program/game.', 'TOPIC: Coding III — functions, lists and events

Meaning: JSS1 coding used sequence, variables, conditions and loops. Larger programs stay manageable with functions (named reusable steps), lists (many values under one name) and events (responding when something happens). Block coding and text coding share these ideas; pseudocode shows them without tying to one app.

Functions:
1. A **function** is a named block of instructions defined once and called whenever needed. It may take **parameters** (inputs) and **return** a result.
2. Benefits: less repetition, easier testing/fixing, programs read like a plan.

```
FUNCTION greet(name)
    RETURN "Hello, " + name
END FUNCTION

PRINT greet("Adaeze")   → Hello, Adaeze
PRINT greet("Bello")     → Hello, Bello
```
One definition, many calls with different parameters.

Lists:
1. A **list (array)** stores ordered values under one name: `scores = [78, 45, 64, 50, 92]`.
2. Each item has an **index** (position). In many languages indexing starts at 0: scores[0] = 78, scores[4] = 92. (Some block tools start at 1 — always check the tool.)
3. Loops walk through lists: total every score, count passes, find the highest.

Worked example — tracing list code:
```
scores = [78, 45, 64, 50, 92]
total = 0
passes = 0
FOR EACH score IN scores
    total = total + score
    IF score >= 50 THEN passes = passes + 1
END FOR
PRINT total        → 329
PRINT passes       → 4
PRINT total / 5    → 65.8
```
Trace check: total = 78+45+64+50+92 = 329; scores ≥50 are 78, 64, 50, 92 = 4 passes; average 65.8 — matching the Week 4 spreadsheet result by a different route.

Events and testing:
1. **Plan first:** inputs, outputs, steps and test cases (normal, boundary, invalid) — then code, test and debug.
2. An **event** triggers code: button clicked, key pressed, sprite touched, timer ends. Event-driven programs wait and respond, like games and apps.
3. **Testing:** try normal values, boundary values (score exactly 50), and invalid values (score 150) before calling a program finished.
4. **Debugging** (JSS1) at this level: reproduce the fault, read the error, check one section at a time, fix, retest everything the fix could affect.

Summary: Functions package reusable steps with parameters; lists hold ordered values for loops to process; events make programs respond. Tracing code by hand and testing boundaries prove a program before it is trusted.

Practice:
1. Define function, parameter and list.
2. `FUNCTION double(n) RETURN n * 2`. What are double(7) and double(15)?
3. For `names = ["Adaeze", "Bello", "Chidi"]` with indexing from 0, what are names[0] and names[2]? How many items are in the list?
4. Trace: total starts 0; FOR EACH x IN [10, 20, 30] total = total + x. What is printed?
5. Give one event in a game and the code response it triggers. Why test a boundary value?

Answers:
1. Function: named reusable instruction block. Parameter: input to a function. List: ordered values under one name.
2. double(7) = 14; double(15) = 30.
3. names[0] = Adaeze; names[2] = Chidi; 3 items.
4. total = 10+20+30 = 60.
5. E.g. sprite touches coin → score increases, coin disappears. Boundary values (exactly 50) are where pass/fail logic most often breaks.'),
(10, 'Revision', '["10", "Revision", "Weeks 1–9 consolidated; mixed practice", "Whole-term BECE-style practice"]'::jsonb, '- **Week 10 — Revision:** No new topic. Labelling, formulas, database queries, network diagrams, safety scenarios and code tracing across Weeks 1–9.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision is the organised re-study of the term''s work to fix definitions, tables, formulas and code tracing before examination. No new topic is introduced this week.

Revision map:
1. **Systems and files (Weeks 1–2):** peripherals, maintenance, troubleshooting order, backup; OS functions, paths/extensions, licensing.
2. **Productivity advanced (Weeks 3–5):** styles/headers/mail merge; IF/COUNTIF, absolute references, filter/validation; database tables/keys/queries.
3. **Media, networks, web (Weeks 6–7):** formats/compression/accessibility; LAN/WAN, topologies, DNS, HTML tags.
4. **Safety and coding (Weeks 8–9):** malware/phishing/2FA, copyright/misinformation; functions, lists/indexing, events, testing.

Common examination traps:
1. Opening equipment or ignoring smoke/liquid faults instead of reporting them.
2. Treating an extension as proof of file type, or freeware as open source.
3. Typing page numbers instead of inserting a page-number field.
4. Copying formulas with relative references where an absolute reference must pin a value; sorting one column and scrambling rows.
5. Choosing a name/title as primary key when duplicates are possible.
6. Sharing PINs/codes, or clicking urgency links instead of using official apps.
7. Index confusion: check whether the tool counts list positions from 0 or 1.

Summary: The term moves from caring for hardware and organising files, through advanced documents, spreadsheets and databases, to media, networks and web pages — protected by cybersecurity and powered by functions, lists and events. JSS3 BECE work builds directly on these skills.

Practice (mixed, BECE style):
1. Which is an output peripheral? (a) scanner (b) microphone (c) printer (d) keyboard.
2. `=IF(B2>=50,"Pass","Fail")` with B2 = 50 returns (a) Fail (b) Pass (c) error (d) 50.
3. A field that uniquely identifies each record is the (a) form (b) query (c) primary key (d) report.
4. Which topology connects every device to a central switch? (a) bus (b) ring (c) star (d) mesh only.
5. Scores [60, 40, 80]: trace total and count of scores ≥50.
6. State three defences against phishing.

Answers:
1. (c) printer.
2. (b) Pass — 50 meets ">=50".
3. (c) primary key.
4. (c) star.
5. Total = 180; scores ≥50 are 60 and 80 = 2.
6. Any three: check sender/link, never share PIN/code, use official app/site, 2FA, updates/antivirus, report suspicious messages.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'digital-literacy' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 12, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS Islamic Studies curriculum in this run; re-check against the official document and the school''s approved textbook before printing.\n> 2. Qur''an quotations are given by reference, transliteration aid and short meaning (paraphrase), not as a substitute for the mushaf. Verify every Arabic word, transliteration and surah/verse reference with a qualified Islamic Studies/Arabic teacher before printing. Memorisation must be checked from the mushaf.\n> 3. Hadith are summarised by theme with source named (e.g. Bukhari/Muslim); verify exact wording/grading in the approved textbook — do not present a paraphrase as the Prophet''s exact words.\n> 4. Fiqh details (sawm, zakah, hajj) follow widely taught basics; where schools of fiqh differ in detail (exemptions, fidyah/qada details, zakah thresholds/rates, hajj rites order), teach the school community''s practice and note that valid differences exist. Do not declare other valid practice wrong. Zakah calculation is outline only unless the approved textbook requires worked examples.\n> 5. Arabic transliteration is a reading aid only; correct pronunciation (makhraj) and tajwid must be taught orally by the teacher.\n> 6. Seerah dates (AH/CE) follow the commonly taught outline; verify in the approved textbook. Battle accounts are outline/lessons only at JSS2 — no graphic detail.\n> 7. Confirm which surahs the school requires for memorisation this term and whether Arabic script writing is examined."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Al-Qur''an: Surah An-Nas (114) & Al-Asr (103)', '["1", "Al-Qur''an: Surah An-Nas (114) & Al-Asr (103)", "Recite/explain both surahs; state lessons", "Recitation; meaning discussion", "Mushaf, surah chart"]'::jsonb, '- **Week 1 — Qur''an:** Surah An-Nas (114, refuge from whisperer) completing Al-Falaq pair; Surah Al-Asr (103, time, faith, righteous deeds, truth, patience). Activities: recitation, discussion.', 'TOPIC: Surah An-Nās (114) and Surah Al-''Aṣr (103) [anglicised An-Nas/Al-Asr elsewhere]

Meaning: JSS1 learnt Surah Al-Ikhlas (112, Allah''s oneness) and Al-Falaq (113, seeking refuge). Surah An-Nas (الناس, 114) completes the refuge pair; Surah Al-Asr (العصر, 103) sums up how a believer escapes loss: faith, righteous deeds, and mutual counsel to truth and patience. Meanings below are paraphrase — recite and memorise from the mushaf.

Surah An-Nas (114) — mankind; seeking refuge from the whisperer:
1. Meaning in brief: Say: I seek refuge with the Lord of mankind, the King of mankind, the God of mankind, from the evil of the retreating whisperer (al-waswās al-khannās) who whispers into people''s chests — from among jinn and mankind. (Paraphrase of 114:1–6.)
2. Transliteration aid: Qul a''ūdhu bi rabbi n-nās. Maliki n-nās. Ilāhi n-nās. Min sharri l-waswāsi l-khannās. Alladhī yuwaswisu fī ṣudūri n-nās. Mina l-jinnati wa n-nās. [Recitation aid only — verify assimilation/pronunciation with teacher/mushaf.]
3. Lesson: Evil suggestions (waswasah) come to the heart; the believer seeks Allah''s refuge, remembers Allah (dhikr), and does not follow whispers into sin or suspicion of others.
4. Al-Falaq + An-Nas are often recited together for protection, as taught; exact occasions/number of repetitions as in approved textbook.

Surah Al-Asr (103) — time:
1. Meaning in brief: By time, mankind is in loss — except those who believe, do righteous deeds, and counsel one another to truth (al-haqq) and to patience (as-sabr). (Paraphrase of 103:1–3.)
2. Transliteration aid: Wal-''aṣr. Inna l-insāna lafī khusr. Illā lladhīna āmanū wa ''amilū ṣ-ṣāliḥāti wa tawāṣaw bi l-ḥaqqi wa tawāṣaw bi ṣ-ṣabr. [Aid only; verify.]
3. Four saving qualities: iman (faith), ''amal salih (righteous deeds), tawasaw bil-haqq (mutual counsel to truth), tawasaw bis-sabr (mutual counsel to patience). Faith alone without deeds/counsel is incomplete in this surah''s teaching.
4. Lesson: Time is a trust; wasting it is loss. Plan study/worship/rest, and remind friends to truth/patience kindly.

| Surah | Number | Main lesson |
|---|---|---|
| Al-Ikhlas (JSS1) | 112 | Allah is One — tawhid |
| Al-Falaq (JSS1) | 113 | Refuge from outward harms/envy |
| An-Nas | 114 | Refuge from whispering into hearts |
| Al-Asr | 103 | Time; faith+deeds+truth+patience save from loss |

Summary: An-Nas teaches seeking Allah''s refuge from the whisperer in hearts; Al-Asr teaches that time is loss except for faith, righteous deeds, and mutual counsel to truth and patience.

Practice:
1. What does Surah An-Nas teach us to seek refuge from?
2. List the four saving qualities in Surah Al-Asr.
3. How do Al-Falaq and An-Nas differ in focus?
4. Give one school example of tawasaw bis-sabr.
5. Why is time called a trust in this lesson?

Answers:
1. The retreating whisperer (waswas) who whispers into chests, from jinn and mankind.
2. Faith, righteous deeds, mutual counsel to truth, mutual counsel to patience.
3. Al-Falaq: outward harms (darkness, sorcery, envy). An-Nas: inward whispering/suggestions in the heart. Accept this contrast.
4. Example: encouraging a friend to stay patient and keep studying after a poor mark, without mockery.
5. It passes and cannot be recovered; Al-Asr links wasted time to loss, so it must be used in faith/deeds.'),
(2, 'Hadith: brotherhood and good speech', '["2", "Hadith: brotherhood and good speech", "Explain two hadith themes and apply them", "Discussion; scenarios", "Hadith chart"]'::jsonb, '- **Week 2 — Hadith:** Love for your brother; speak good or remain silent. Activities: discussion, application scenarios.', 'TOPIC: Hadith: brotherhood; speak good or remain silent

Meaning: JSS1 hadith taught intention and cleanliness. JSS2 hadith govern relations with people: loving good for others, and guarding the tongue. Themes below are paraphrase/summary — verify exact wording/source in the approved textbook; never present a paraphrase as exact words.

Hadith 1 — Brotherhood:
1. Theme: "None of you truly believes until he loves for his brother what he loves for himself." (Well-known hadith reported in Bukhari and Muslim — verify wording in approved textbook.)
2. "Brother" here includes fellow Muslims broadly; the lesson extends to wishing good, not envying (hasad), and helping others succeed.
3. Examples: rejoice at a classmate''s good mark; share notes; do not hide help to stay ahead; make du''a for others.
4. Opposite: envy, rejoicing at another''s failure, and selfishness weaken faith and brotherhood.

Hadith 2 — Good speech:
1. Theme: Whoever believes in Allah and the Last Day should speak good or remain silent (and honour guest/neighbour in the fuller hadith). (Reported in Bukhari and Muslim — verify wording/context.)
2. Good speech: truth, kindness, advice given privately and gently, greeting with salam, reconciling people.
3. Harmful speech to avoid: lying, backbiting (ghibah, JSS1), mockery, insults, spreading rumours, arguing to show off.
4. Silence is better than harmful speech; silence is not required when truth/justice must be spoken kindly.

Applying both hadith:
1. Before speaking ask: Is it true? Is it kind? Is it needed? If not, remain silent.
2. Before acting ask: Would I love this done to me? If yes, do it for my brother/sister.

Summary: Faith shows in loving good for others as for yourself, and in speaking good or remaining silent. Envy and harmful speech destroy brotherhood.

Practice:
1. State the theme of the brotherhood hadith.
2. Give two school examples of loving good for your brother/sister.
3. What three questions should you ask before speaking?
4. When is silence better, and when must you still speak?
5. Why must hadith paraphrase not be quoted as exact words?

Answers:
1. True belief includes loving for your brother what you love for yourself.
2. Example: share notes; congratulate sincerely; help a struggling classmate. Accept two.
3. Is it true? Is it kind? Is it needed?
4. Silence better than lying/mockery/rumour; speak when truth/justice/protection requires it, kindly.
5. Exact wording must be verified; paraphrase may change meaning.'),
(3, 'Seerah III: Hijrah and founding of Madinah', '["3", "Seerah III: Hijrah and founding of Madinah", "Retell Hijrah; explain Charter/brotherhood/mosque", "Timeline/map work", "Timeline chart"]'::jsonb, '- **Week 3 — Seerah III:** Pledges of Aqabah, Hijrah with Abu Bakr (RA), Cave Thawr, Quba, Prophet''s Mosque, mu''akhah (brotherhood), Charter of Madinah outline. Activities: timeline.', 'TOPIC: Seerah III: Hijrah and Madinah community

Meaning: JSS1 ended with Makkah persecution. In 622 CE Prophet Muhammad ﷺ migrated (Hijrah) to Yathrib, renamed Madinah. There he founded a community: mosque, brotherhood between migrants and helpers, and a written charter. The Hijri calendar counts from the Hijrah year (formally instituted later under Umar RA).

Road to Hijrah:
1. Pledges of Aqabah: men from Yathrib pledged allegiance to the Prophet ﷺ at Aqabah near Makkah (first pledge, then second pledge with protection), opening the way to migration. [Outline; verify detail.]
2. Muslims migrated in groups; the Prophet ﷺ migrated with Abu Bakr (RA), hiding in Cave Thawr while pursuers searched, trusting Allah. Ali ibn Abi Talib (RA) remained in Makkah to return trusts (amanah) to their owners — honesty even to opponents.
3. They stopped at Quba on Madinah''s outskirts (first mosque there), then entered Madinah to joyful welcome.

Founding the community:
1. Prophet''s Mosque (Masjid an-Nabawi) built as centre of worship, learning and community affairs; adhan instituted in Madinah period as taught.
2. Mu''akhah (brotherhood): Muhajirun (migrants from Makkah) paired with Ansar (helpers of Madinah) who shared homes/wealth. Lesson: brotherhood in action (Week 2 hadith).
3. Charter of Madinah (Sahifah): written agreement organising Madinah''s tribes, including Jewish tribes, as one community (ummah) with mutual defence, justice and each group''s religion (the Jews their religion, the Muslims theirs) as taught in approved textbook. [Outline only; verify terms.]
4. Lessons: planning + trust in Allah (tawakkul), returning trusts, building institutions, unity across tribes.

| Term | Meaning |
|---|---|
| Hijrah | Migration Makkah → Madinah, 622 CE |
| Muhajirun | Migrants from Makkah |
| Ansar | Helpers of Madinah |
| Mu''akhah | Formal brotherhood pairing |
| Sahifah | Charter of Madinah |

Summary: After Aqabah pledges, the Prophet ﷺ migrated with Abu Bakr (RA) in 622 CE. In Madinah he built the mosque, paired Muhajirun with Ansar in brotherhood, and agreed a charter for one just community.

Practice:
1. What were the Pledges of Aqabah?
2. Who migrated with the Prophet ﷺ, and where did they hide?
3. Why did Ali (RA) stay behind in Makkah?
4. Define Muhajirun, Ansar and mu''akhah.
5. Name two things the Charter of Madinah organised.

Answers:
1. Allegiance pledges by Yathrib men at Aqabah, opening migration/protection.
2. Abu Bakr (RA); Cave Thawr.
3. To return trusts (amanah) to their owners.
4. Migrants; helpers; formal brotherhood pairing between them.
5. Example: mutual defence; justice; one community/each group''s religion as taught. Accept two from approved outline.'),
(4, 'Seerah IV: Madinah years to Farewell Sermon', '["4", "Seerah IV: Madinah years to Farewell Sermon", "Outline major events and lessons in order", "Timeline; lesson matching", "Timeline chart"]'::jsonb, '- **Week 4 — Seerah IV:** Badr/Uhud/Khandaq outline, Hudaybiyyah, conquest of Makkah/forgiveness, Farewell Sermon themes. Activities: timeline, lessons.', 'TOPIC: Seerah IV: Madinah years, Hudaybiyyah, Makkah, Farewell Sermon

Meaning: The Madinah years (1–11 AH / 622–632 CE) combined worship, community building, defence against attack, treaties, and finally peaceful entry into Makkah and the Farewell Sermon. Outline and lessons only at JSS2. [Verify dates/detail in approved textbook.]

Defence and patience (outline):
1. Badr (2 AH / 624 CE): first major battle; the outnumbered Muslims defeated the Quraysh at Badr. Lesson: trust in Allah with preparation.
2. Uhud (3 AH / 625 CE): Muslims suffered loss after archers left their post. Lesson: obey instructions/discipline; patience after setback.
3. Khandaq/Trench (5 AH / 627 CE): Salman al-Farisi (RA) suggested digging a trench around Madinah; confederate attackers withdrew. Lesson: consultation (shura) and using expertise.
4. Teach battles factually without graphic detail or hatred of peoples; the Prophet ﷺ forbade harming non-combatants as taught.

Treaty, Makkah and farewell:
1. Hudaybiyyah (6 AH / 628 CE): treaty with Quraysh that seemed hard but brought peace, allowing da''wah to spread. Lesson: patience and long-term wisdom over immediate gain.
2. Conquest/entry into Makkah (8 AH / 630 CE): entered with humility, declared general amnesty/forgiveness to former persecutors, removed idols from Ka''bah. Lesson: forgiveness in victory.
3. Farewell Sermon (10 AH / 632 CE) at Arafah: sanctity of life/property, rights of women, equality of mankind (no superiority by race), holding to Qur''an and Sunnah (Muwatta; note Sahih Muslim''s Farewell Sermon version also mentions his Ahl al-Bayt — verify approved textbook wording). [Themes as taught; verify wording — do not quote paraphrase as exact.]
4. Prophet Muhammad ﷺ died in Madinah in 11 AH / 632 CE; Abu Bakr (RA) became first caliph. His example (Sunnah) remains guidance.

| Event | Date (commonly taught) | Lesson |
|---|---|---|
| Badr | 2 AH / 624 CE | Preparation + trust |
| Uhud | 3 AH / 625 CE | Discipline/obedience |
| Khandaq | 5 AH / 627 CE | Shura/expertise |
| Hudaybiyyah | 6 AH / 628 CE | Patience/long-term wisdom |
| Makkah entry | 8 AH / 630 CE | Forgiveness in victory |
| Farewell Sermon | 10 AH / 632 CE | Rights, equality, Qur''an/Sunnah |

Summary: Madinah years teach defence with discipline, shura, treaty patience, forgiveness at Makkah, and Farewell Sermon rights/equality. The Prophet ﷺ died in 632 CE leaving Qur''an and Sunnah.

Practice:
1. Put in order: Hudaybiyyah, Badr, Farewell Sermon, Uhud, Makkah entry.
2. What lesson does Uhud teach?
3. Who suggested the trench, and what lesson follows?
4. How did the Prophet ﷺ treat Makkans on entry?
5. Name three Farewell Sermon themes.

Answers:
1. Badr → Uhud → Hudaybiyyah → Makkah entry → Farewell Sermon.
2. Obey instructions/discipline; patience after setback.
3. Salman al-Farisi (RA); consultation and using expertise (shura).
4. Humility and general amnesty/forgiveness.
5. Any three: sanctity of life/property, women''s rights, human equality, hold to Qur''an/Sunnah.'),
(5, 'Fiqh: Sawm (fasting Ramadan)', '["5", "Fiqh: Sawm (fasting Ramadan)", "State conditions, invalidators, exemptions outline", "Chart work; scenarios", "Sawm chart"]'::jsonb, '- **Week 5 — Sawm:** Ramadan fasting, suhoor/iftar, taraweeh, Laylat al-Qadr, invalidators, exemptions/qada/fidyah outline, Eid al-Fitr, zakat al-fitr mention. Activities: chart, scenarios.', 'TOPIC: Fiqh: sawm

Meaning: Sawm is fasting: abstaining from food, drink and marital relations from dawn (Fajr) to sunset (Maghrib) with intention (niyyah made before Fajr for Ramadan according to the majority; Hanafi allows before midday — flag), in Ramadan, the ninth Hijri month. It is the fourth pillar of Islam (JSS1 list); JSS2 learns its rules in outline. [Fiqh detail differences exist — teach approved textbook.]

Basics:
1. Who fasts: adult, sane, able Muslims. Children practise gradually as family/school teach; fasting becomes obligatory at puberty as taught.
2. Suhoor: pre-dawn meal (blessed/recommended). Iftar: breaking fast at sunset, often with dates/water, without delay or extravagance.
3. Taraweeh: night prayers in Ramadan congregation. Laylat al-Qadr (Night of Decree) in last ten nights, better than a thousand months (Al-Qadr 97:3 paraphrase); seek it with worship/du''a.
4. Fasting trains taqwa (God-consciousness), patience, gratitude and sympathy for the hungry; guard tongue/eyes/hands from sin — fasting is not only stomach.

Invalidators and exemptions (outline):
1. Intentionally eating/drinking or marital relations in fasting hours breaks the fast; forgetful eating does not, as taught — continue fasting. [Verify detail.]
2. Exemptions: illness, travel, menstruation/post-natal bleeding, pregnancy/breastfeeding where harm feared, old age/inability — details, qada (making up days) and fidyah (feeding poor) as taught in approved textbook/madhhab. Never force a medically unfit learner to fast; health/safety first, seek qualified guidance.
3. Eid al-Fitr (1 Shawwal) celebrates completing Ramadan; zakat al-fitr given before Eid prayer so poor can celebrate (Week 6).

| Term | Meaning |
|---|---|
| Sawm | Fasting dawn→sunset with intention |
| Suhoor / Iftar | Pre-dawn meal / breaking fast |
| Taraweeh | Ramadan night prayers |
| Laylat al-Qadr | Night of Decree, last ten nights |
| Qada / Fidyah | Making up days / feeding poor (outline) |
| Eid al-Fitr | Festival after Ramadan, 1 Shawwal |

Summary: Sawm in Ramadan, dawn to sunset with intention, trains taqwa/patience/sympathy. Know suhoor/iftar, taraweeh, Laylat al-Qadr, invalidators and exemptions outline; Eid al-Fitr follows.

Practice:
1. Define sawm with its times and intention.
2. Define suhoor, iftar and taraweeh.
3. Name three purposes/lessons of fasting beyond hunger.
4. Name three exemption categories in outline. What must a teacher never do?
5. When is Eid al-Fitr, and what charity precedes its prayer?

Answers:
1. Abstaining from food/drink/marital relations dawn→sunset with intention in Ramadan.
2. Pre-dawn meal; breaking fast at sunset; Ramadan night prayers.
3. Example: taqwa, patience, gratitude, sympathy for hungry, guarding tongue. Accept three.
4. Illness, travel, menstruation, pregnancy/breastfeeding harm, old age/inability. Never force medically unfit learner; seek guidance.
5. 1 Shawwal; zakat al-fitr.'),
(6, 'Fiqh: Zakah and Sadaqah', '["6", "Fiqh: Zakah and Sadaqah", "Distinguish zakah/sadaqah; name recipient categories", "Matching; examples", "Zakah chart"]'::jsonb, '- **Week 6 — Zakah/Sadaqah:** Nisab/hawl concept, 2.5% outline for qualifying money, recipient categories (At-Tawbah 9:60), sadaqah voluntary, zakat al-fitr. Activities: matching.', 'TOPIC: Fiqh: zakah and sadaqah

Meaning: Zakah is obligatory charity, third pillar of Islam, paid from qualifying wealth to eligible recipients. Sadaqah is voluntary charity in money, help, kindness or even a smile. JSS1 named zakah; JSS2 learns how it works in outline. [Thresholds/rates/detail: approved textbook/madhhab.]

Zakah basics (outline):
1. Nisab: minimum amount of qualifying wealth (e.g. money/gold/trade goods; livestock/crops have own rules) held for a lunar year (hawl) before zakah is due on money-type wealth. [Detail as taught.]
2. Rate outline: 2.5% (one-fortieth) of qualifying money wealth above nisab is the commonly taught rate. Worked calculation only if approved textbook requires it; real payment needs qualified calculation.
3. Recipients: categories named in At-Tawbah 9:60 — including the poor (fuqara), needy (masakin), zakah administrators, those whose hearts are reconciled, freeing those in bondage (riqab — slaves/captives as textbook renders), debtors, in Allah''s cause, and stranded traveller. [Teach categories as in approved textbook; modern application by qualified scholars.]
4. Zakah purifies wealth, reduces poverty, and reminds the rich that wealth is a trust. It is not a tax for government projects generally, nor given to one''s own dependants one must maintain, as taught.
5. Zakat al-fitr: fixed food/money amount per person before Eid al-Fitr prayer (Week 5), so poor celebrate Eid. Amount/method as taught locally.

Sadaqah:
1. Voluntary, any amount/time, to anyone in need; secrecy is praised, but open giving to encourage others is also good with sincere intention (JSS1 niyyah).
2. Non-money sadaqah: helping, teaching, removing harm from path, kind word/smile (hadith theme — verify wording).
3. Never give haram wealth expecting reward, and never humiliate the receiver.

|  | Zakah | Sadaqah |
|---|---|---|
| Obligation | Obligatory if conditions met | Voluntary |
| Amount | Fixed rules (nisab/rate outline) | Any amount |
| Recipients | Qur''anic categories (9:60) | Broad need |
| Timing | Hawl / Ramadan often chosen; fitr before Eid | Any time |

Summary: Zakah is obligatory on qualifying wealth above nisab (2.5% outline for money) to Qur''anic recipient categories; sadaqah is voluntary giving in money or kindness. Zakat al-fitr precedes Eid al-Fitr.

Practice:
1. Distinguish zakah and sadaqah in three points.
2. Define nisab and hawl.
3. Name four zakah recipient categories.
4. Give two non-money sadaqah examples.
5. When is zakat al-fitr given, and why?

Answers:
1. Obligatory vs voluntary; fixed rules vs any amount; specified recipients vs broad need.
2. Nisab: minimum qualifying wealth. Hawl: lunar year held (for money-type wealth).
3. Any four from 9:60 list in notes.
4. Example: helping, teaching, removing harm, kind word/smile.
5. Before Eid al-Fitr prayer; so poor can celebrate Eid.'),
(7, 'Akhlaq: amanah, justice, patience, gratitude', '["7", "Akhlaq: amanah, justice, patience, gratitude", "Give school/home examples; control anger/speech", "Scenarios", "Scenario cards"]'::jsonb, '- **Week 7 — Akhlaq:** Amanah, ''adl (justice), sabr (patience), shukr (gratitude), anger control, neighbours'' rights. Activities: scenarios.', 'TOPIC: Akhlaq: amanah, ''adl, sabr, shukr

Meaning: JSS1 akhlaq: honesty, kindness, parents. JSS2 akhlaq: amanah (trust), ''adl (justice/fairness), sabr (patience), shukr (gratitude), with anger control and neighbours'' rights. Character is worship made visible.

Four qualities:
1. Amanah (trust): return borrowed items/deposits, keep secrets, do assigned duties, care for school property, return trusts even to opponents (Ali RA, Week 3). Breaking trust is hypocrisy trait in hadith theme — verify wording.
2. ''Adl (justice): be fair in games, sharing, judgement and speech, even against friend/family/self; never cheat, bribe or favour by tribe/wealth. Justice with mercy; zulm (injustice/oppression) is forbidden.
3. Sabr (patience): in hardship, in obedience (prayer/fasting/study), and in avoiding sin. Sabr is not silent acceptance of abuse/injustice — seek help/justice lawfully while remaining patient.
4. Shukr (gratitude): thank Allah (Alhamdulillah), thank people, use blessings well, do not waste food/water/time (Al-Asr, Week 1). Gratitude increases blessings as taught.

Anger and neighbours:
1. Control anger: silence, sit/lie down, wudu, seek refuge with Allah, delay reply. Hadith theme: strong person controls anger — verify wording.
2. Neighbours'' rights: greet, do not harm with noise/filth, share food, visit sick, respect privacy — Muslim or non-Muslim neighbour.
3. Good speech (Week 2) + justice + patience prevent most quarrels.

| Quality | School example | Opposite |
|---|---|---|
| Amanah | Return borrowed pen; own exam work | Betraying trust |
| ''Adl | Fair teams/marks; no favouritism | Zulm (injustice) |
| Sabr | Keep studying after poor mark | Hasty anger/despair |
| Shukr | Thank Allah/teachers; no waste | Ingratitude/waste |

Summary: Amanah keeps trusts, ''adl is fairness even against self, sabr endures hardship/obedience/avoiding sin, shukr thanks Allah and people without waste. Control anger; honour neighbours.

Practice:
1. Define amanah, ''adl, sabr, shukr.
2. Give one school example of ''adl against your own friend.
3. Why is sabr not silent acceptance of abuse?
4. Name three anger-control steps.
5. Name three neighbours'' rights.

Answers:
1. Trust; justice/fairness; patience; gratitude.
2. Example: admit friend broke rule / award fair mark/point against friend. Accept fair example.
3. Islam forbids zulm; patience means lawful seeking of help/justice without sinful reaction.
4. Silence, sit/lie, wudu, seek refuge, delay reply — any three.
5. Example: greet, no harm/noise/filth, share food, visit sick, privacy. Accept three.'),
(8, 'Arabic: long vowels, tanwin, al- (shamsi/qamari)', '["8", "Arabic: long vowels, tanwin, al- (shamsi/qamari)", "Read madd/tanwin words; pronounce al- correctly", "Reading practice", "Arabic chart"]'::jsonb, '- **Week 8 — Arabic:** Madd (long vowels ا و ي), tanwin, lam shamsiyyah/qamariyyah, reading joined words. Activities: reading/writing.', 'TOPIC: Arabic reading: madd, tanwin, lam shamsiyyah/qamariyyah

Meaning: JSS1 Arabic: 28 letters, joined forms, short vowels fatha/kasra/damma, sukun/shaddah mention. JSS2 reading: madd (long vowels), tanwin (nunation endings), and pronunciation of al- (ال) before sun/moon letters. Transliteration is an aid only — pronunciation orally from teacher. Copy Arabic script exactly from approved textbook/mushaf; do not improvise letterforms.

Madd — long vowels:
1. Alif ا after fatha lengthens "a": بَا = baa. Ya ي after kasra lengthens "i": بِي = bee. Waw و after damma lengthens "u": بُو = boo. [Teacher models length; tajwid detail orally.]
2. Examples: كِتَاب kitaab (book — long aa), دِين deen (religion — long ee), نُور noor (light — long oo). [Verify script/vowel marks in approved text.]
3. Do not shorten madd in Qur''an recitation; length changes words/meaning.

Tanwin — endings:
1. Fathatan (ـً) = "an": كِتَابًا kitaaban. Dammatan (ـٌ) = "un": كِتَابٌ kitaabun. Kasratan (ـٍ) = "in": كِتَابٍ kitaabin. [Verify forms; fathatan usually written with alif.]
2. Tanwin is nunation at the end of indefinite nouns/adjectives: -an, -un, -in; it is not the English article "a/an". At JSS2, recognise and pronounce it; do not add it where text has none.

Al- : lam shamsiyyah and qamariyyah:
1. Lam qamariyyah (moon letters): pronounce the l: الْقَمَرُ al-qamar (the moon), الْكِتَابُ al-kitaab (the book). Moon letters include ق ك م هـ و ي ب ج ح خ ع غ ف ا [verify list in approved text].
2. Lam shamsiyyah (sun letters): l assimilates, next letter doubled (shaddah): الشَّمْسُ ash-shams (the sun), النَّاسُ an-naas (mankind — Week 1), الصَّبْرُ as-sabr (patience). Sun letters include ت ث د ذ ر ز س ش ص ض ط ظ ل ن [verify list].
3. Reading rule: look at letter after al-; if sun letter, do not pronounce l separately.

| Feature | Sign/example | Sound |
|---|---|---|
| Madd alif | بَا | baa (long a) |
| Madd ya | بِي | bee (long i) |
| Madd waw | بُو | boo (long u) |
| Tanwin | كِتَابٌ | kitaabun |
| Qamari | الْقَمَرُ | al-qamar |
| Shamsi | الشَّمْسُ | ash-shams |

Summary: Madd ا/ي/و lengthens a/i/u; tanwin gives an/un/in endings; al- is pronounced al- before moon letters and assimilates before sun letters (ash-shams, an-naas).

Practice:
1. Read/transliterate: بَا, بِي, بُو. Name the madd letter in each.
2. Give tanwin sounds for ـً ـٌ ـٍ with kitaab example.
3. Pronounce: الْقَمَرُ and الشَّمْسُ. Which is shamsi, which qamari?
4. Why must madd length be kept in recitation?
5. Transliterate النَّاسُ and الصَّبْرُ with meanings.

Answers:
1. Baa (alif), bee (ya), boo (waw).
2. Kitaaban (an), kitaabun (un), kitaabin (in).
3. Al-qamar (qamari — l pronounced); ash-shams (shamsi — l assimilated).
4. Shortening changes words/meaning and breaks tajwid.
5. An-naas (mankind); as-sabr (patience).'),
(9, 'Fiqh: Hajj and Umrah outline', '["9", "Fiqh: Hajj and Umrah outline", "List hajj rites in order; distinguish umrah", "Sequencing", "Hajj chart/map"]'::jsonb, '- **Week 9 — Hajj/Umrah:** Ability condition, ihram, tawaf, sa''i, Arafah, Muzdalifah/Mina outline, Eid al-Adha; umrah difference. Activities: sequencing.', 'TOPIC: Fiqh: hajj and umrah

Meaning: Hajj is pilgrimage to Makkah in Dhul-Hijjah, fifth pillar of Islam, once in a lifetime for those physically/financially able. Umrah is lesser pilgrimage (ihram, tawaf, sa''i, hair) performable at any time of year. Its obligation varies by madhhab: sunnah/mustahabb in Hanafi/Maliki; obligatory once for the able in Shafi''i/Hanbali — teach the school''s madhhab. JSS1 named hajj; JSS2 learns rites in outline/order. [Rites detail/order differences: approved textbook/madhhab; no learner is required to perform hajj.]

Hajj outline in order:
1. Ihram: intention and special clothing/state from miqat, with talbiyah (Labbayk Allahumma labbayk — Here I am, O Allah — verify wording), avoiding ihram prohibitions as taught.
2. Tawaf al-qudum/arrival and sa''i between Safa and Marwah (remembering Hajar''s search for water, as taught), in outline order as textbook gives.
3. Day of Arafah (9 Dhul-Hijjah): standing (wuquf) at Arafah in du''a — heart of hajj.
4. Muzdalifah night, then Mina: stoning pillars (ramy al-jamarat), sacrifice (qurbani/udhiyah) for those required, shaving/cutting hair, tawaf al-ifadah, days of Tashreeq in Mina. [Sequence detail as taught.]
5. Eid al-Adha (10 Dhul-Hijjah) commemorates Ibrahim''s (AS) obedience/sacrifice story as taught; meat shared with family, friends and poor. (AS = alayhis-salam, peace be upon him, for prophets.)
6. Farewell tawaf before leaving Makkah.

Umrah and lessons:
1. Umrah: ihram, tawaf around Ka''bah (7 circuits), sa''i Safa–Marwah (7 lengths), shaving/cutting hair. No Arafah/Mina/Eid rites.
2. Ability (istita''ah) includes health, wealth beyond family needs, safe travel; hajj is not due until debt is settled and dependants'' needs are met (as taught).
3. Lessons: unity/equality in ihram, patience in crowds, remembrance of Ibrahim/Hajar/Ismail (AS), leaving sin and returning purified as taught.

| Rite | Place/time outline |
|---|---|
| Ihram/talbiyah | Miqat, start |
| Tawaf / Sa''i | Ka''bah / Safa–Marwah |
| Wuquf | Arafah, 9 Dhul-Hijjah |
| Ramy, sacrifice, hair | Mina, 10 Dhul-Hijjah onwards |
| Eid al-Adha | 10 Dhul-Hijjah |
| Umrah | Ihram+tawaf+sa''i+hair, most of year |

Summary: Hajj (able only, Dhul-Hijjah): ihram, tawaf/sa''i, Arafah standing, Muzdalifah/Mina rites, Eid al-Adha, farewell tawaf. Umrah is ihram, tawaf, sa''i and hair, without Arafah/Mina, at any time of year (obligation varies by madhhab — flag).

Practice:
1. List hajj rites in outline order.
2. What is wuquf, where and when?
3. Distinguish hajj and umrah in three points.
4. What does ability for hajj include?
5. Name two lessons of hajj.

Answers:
1. Ihram/talbiyah; tawaf/sa''i; Arafah; Muzdalifah; Mina ramy/sacrifice/hair/tawaf al-ifadah; farewell tawaf. Accept approved outline order.
2. Standing in du''a at Arafah on 9 Dhul-Hijjah.
3. Hajj fixed Dhul-Hijjah/Arafah/Mina/obligatory if able; umrah any time/no Arafah-Mina; voluntary in Hanafi/Maliki, obligatory once in Shafi''i/Hanbali (flag). Accept three.
4. Health, sufficient wealth beyond dependants'' needs, safe travel.
5. Example: unity/equality, patience, remembrance, purification from sin. Accept two.'),
(10, 'Revision', '["10", "Revision", "Show JSS1+JSS2 learning; BECE-style practice", "Mixed practice", "All term materials"]'::jsonb, '- **Week 10 — Revision:** No new topic; JSS1+JSS2 mixed revision and BECE-style practice.', 'TOPIC: Revision

Meaning: Revision prepares for examination. No new topic. JSS2 revision includes JSS1 foundations because BECE builds on both.

Revision topics:
1. JSS1: Qur''an revelation, Al-Ikhlas/Al-Falaq; intention/cleanliness hadith; early life/Makkah seerah; wudu/salah; honesty/kindness/parents; Arabic letters/joined forms/vowels; pillars of Islam/Iman.
2. JSS2 Qur''an/hadith: An-Nas/Al-Asr; brotherhood/good speech.
3. JSS2 seerah: Hijrah/Madinah charter/brotherhood; Badr–Farewell Sermon lessons/dates outline.
4. JSS2 fiqh: sawm, zakah/sadaqah, hajj/umrah outlines and exemptions/ability.
5. JSS2 akhlaq/Arabic: amanah/''adl/sabr/shukr, anger/neighbours; madd/tanwin/shamsi-qamari reading.

Examination readiness:
1. Read each question twice; answer list/explain/example as asked.
2. Memorisation exactly from mushaf; hadith theme/source unless exact verified wording required.
3. Fiqh answers: state outline and note valid differences where taught; never declare other valid practice wrong.

Summary: JSS1 foundations plus JSS2 An-Nas/Al-Asr, brotherhood/speech, Hijrah/Madinah seerah, sawm/zakah/hajj, amanah/justice/patience/gratitude, and Arabic madd/tanwin/al- reading.

Practice (mixed):
1. State lessons of An-Nas and Al-Asr (one sentence each).
2. List sawm invalidators/exemptions outline (two each).
3. Name four zakah recipient categories and distinguish sadaqah.
4. Order: Arafah, ihram, farewell tawaf, Mina rites.
5. Pronounce الشَّمْسُ and الْقَمَرُ; explain difference.

Answers:
1. An-Nas: seek Allah''s refuge from whispering in hearts. Al-Asr: time is loss except faith, deeds, truth and patience counsel.
2. Invalidators example: intentional eating/drinking, marital relations in hours. Exemptions example: illness, travel (also menstruation, inability).
3. Any four from 9:60 list; sadaqah voluntary/any amount/broad recipients.
4. Ihram → Arafah → Mina rites → farewell tawaf.
5. Ash-shams (shamsi, l assimilated); al-qamar (qamari, l pronounced).')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('jss2', 'history', 'History', 'history', 13, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live NERDC BEC JSS History curriculum in this run; re-check against the official document and the school''s approved textbook before printing.\n> 2. Early/medieval dates and traditions (Ghana/Mali/Songhai, Nri, Kwararafa, resistance figures) combine archaeology, written chronicles and oral tradition; teach ranges/traditions as the approved textbook gives them and mark legendary material as tradition, not proven fact.\n> 3. Civil war (1967–70), coups, June 12 1993 and other sensitive history must be taught factually and without ethnic/religious bias. Name actors, dates and policies accurately; avoid praising or blaming whole peoples; no graphic detail.\n> 4. Confirm BECE syllabus emphasis in this state (some states examine History within Social Studies/Civic combinations) and adjust Week 10 practice accordingly.\n> 5. Maps are described in words only here; use the school atlas/wall map for locations.\n> 6. Post-1999 politics is outline only (Fourth Republic founding); do not turn notes into current-party campaigning. Update presidents/dates only from approved text."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Historical enquiry: bias, corroboration, source analysis', '["1", "Historical enquiry: bias, corroboration, source analysis", "Evaluate sources; distinguish fact/opinion/tradition", "Source analysis", "Source extracts chart"]'::jsonb, '- **Week 1 — Enquiry:** Bias, corroboration, fact/opinion, tradition vs evidence, archaeology methods, source-question structure. Activities: source analysis.', 'TOPIC: Historical enquiry and source evaluation

Meaning: JSS1 classified sources (oral, written, archaeological) and chronology. JSS2 evaluates them: every source has an author, purpose and limits. Historical enquiry asks: Who made this? When? Why? What does it show? What does it hide? How can we check it?

Key enquiry concepts:
1. Bias: favouring one side. A colonial officer, a nationalist newspaper and an elder''s praise poem may describe the same event differently. Bias does not make a source useless — it must be identified and allowed for.
2. Corroboration: checking one source against independent sources. A claim supported by oral tradition + archaeology + written record is stronger than one source alone.
3. Fact, opinion, tradition: Fact = verifiable (amalgamation 1 Jan 1914). Opinion = judgement ("indirect rule was wise"). Tradition = handed-down account (Oduduwa origin) — respected as heritage, tested as evidence.
4. Provenance: origin/history of a source — author, date, place, how it survived. A 1960 newspaper is primary for independence; a 2020 textbook about 1960 is secondary (JSS1).
5. Silence: what a source does not mention (e.g. women''s roles, defeated side) is also evidence to question.

Archaeology and oral tradition — deeper:
1. Archaeologists excavate in layers (stratigraphy): deeper layers are generally older; artefacts are recorded in context, dated by methods such as radiocarbon for organic material. [Outline; verify textbook terms.]
2. Oral tradition is tested by: consistency between independent tellers, fit with archaeology/geography, and known exaggeration in praise/genealogy.
3. Historians state uncertainty honestly: "about", "tradition says", "evidence suggests" — never invent exact dates.

Source-question structure (BECE skill):
1. Identify: type, author, date. 2. Extract: what it says/shows (quote briefly). 3. Infer: what it suggests beyond literal words. 4. Evaluate: bias/limits. 5. Corroborate: what other source would check it?

| Question | What it tests |
|---|---|
| Who/when/why? | Provenance and bias |
| What does it show? | Extraction/inference |
| What is missing? | Silence/limits |
| How check it? | Corroboration |

Summary: Evaluate sources by provenance, bias, silence and corroboration. Separate fact, opinion and tradition, and state uncertainty honestly.

Practice:
1. Define bias and corroboration.
2. Fact, opinion or tradition: (a) Nigeria independent 1 Oct 1960. (b) "Colonial rule was a blessing." (c) Oduduwa founded Ife.
3. A trader''s letter praises his own company. Give two evaluation points.
4. Why are deeper excavation layers generally older?
5. Source: a chief''s praise poem lists only victories. What silence/bias do you note, and how corroborate?

Answers:
1. Bias: favouring one side. Corroboration: checking against independent sources.
2. (a) Fact. (b) Opinion. (c) Tradition.
3. Example: author has commercial interest; written to persuade/investors; check against customs records/other traders.
4. Layers build up over time; lower layers were deposited earlier (unless disturbed).
5. Defeats/others'' roles omitted; praise exaggerates. Corroborate with neighbours'' traditions, archaeology, written records.'),
(2, 'West African empires: Ghana, Mali, Songhai', '["2", "West African empires: Ghana, Mali, Songhai", "Compare empires, trade, learning (Timbuktu)", "Map/table comparison", "Map"]'::jsonb, '- **Week 2 — Ghana/Mali/Songhai:** Gold-salt trade, Sundiata/Mansa Musa, Askia Muhammad, Timbuktu/Sankore learning. Activities: map/table.', 'TOPIC: Ghana, Mali and Songhai empires

Meaning: Before Nigeria''s kingdoms (JSS1), great empires controlled West African gold-salt trade across the Sahara. Ghana, then Mali, then Songhai succeeded each other in the western Sudan (present Mali/Mauritania/Niger area). Dates are textbook ranges/traditions — teach as approved text gives. Note: ancient Ghana empire is not modern Ghana state, though modern Ghana took its name.

Ghana (Wagadou) — outline:
1. Capital Koumbi Saleh (Kumbi Saleh); wealth from taxing gold (from south) and salt (from Sahara) trade; king controlled gold nuggets as taught.
2. Strong army/cavalry; weakened from the 11th century and ended in the 13th century (Soso conquest, tradition) through internal/external pressures as taught. [Ranges vary.] [Verify Almoravid role wording in approved text — historians debate it.]

Mali:
1. Sundiata Keita founded Mali Empire about 1235 after defeating Sosso at Kirina (tradition/epic of Sundiata). Capital Niani.
2. Mansa Musa (reigned about 1312–1337): famous pilgrimage to Makkah 1324–25 with gold that affected Cairo prices in accounts; built mosques/schools, promoted Islam and learning.
3. Timbuktu and Djenné became centres of trade/learning; Sankore mosque/university tradition, manuscripts in Arabic. Mali declined by 15th century.

Songhai:
1. Sunni Ali (about 1464–1492) expanded Songhai, captured Timbuktu/Djenné, built river navy on Niger.
2. Askia Muhammad (1493–1528): organised administration, Islamic law/learning, standardised weights/measures, pilgrimage; Songhai at greatest extent.
3. Moroccan invasion (Battle of Tondibi, 1591) with firearms ended Songhai empire.

| Empire | Famous ruler | Wealth/learning |
|---|---|---|
| Ghana | (kings of Wagadou) | Gold-salt tax, Kumbi Saleh |
| Mali | Sundiata; Mansa Musa | Gold, 1324 pilgrimage, Timbuktu |
| Songhai | Sunni Ali; Askia Muhammad | Niger trade, administration, Sankore |

Summary: Ghana, Mali and Songhai grew rich taxing/controlling gold-salt trans-Saharan trade, built cities and Islamic learning at Timbuktu, and fell to internal decline and, for Songhai, Moroccan firearms in 1591.

Practice:
1. What two commodities made Ghana rich, and from where?
2. Who founded Mali, and about when?
3. Why is Mansa Musa famous? Give two points.
4. Name two Songhai rulers and one achievement each.
5. How did Songhai empire end, and when?

Answers:
1. Gold from south, salt from Sahara (taxed at Koumbi Saleh).
2. Sundiata Keita, about 1235.
3. 1324–25 pilgrimage with gold; mosques/learning/Timbuktu promotion. Accept two.
4. Sunni Ali — expansion/Timbuktu/river navy. Askia Muhammad — administration/learning/standard measures.
5. Moroccan invasion, Tondibi 1591, firearms.'),
(3, 'Other Nigerian systems: Igbo, Efik/Ibibio, Tiv, Nupe, Jukun, Igala', '["3", "Other Nigerian systems: Igbo, Efik/Ibibio, Tiv, Nupe, Jukun, Igala", "Compare centralised vs decentralised government", "Comparison table", "Map"]'::jsonb, '- **Week 3 — Nigerian systems:** Igbo assemblies/Nri, Efik Ekpe/Calabar, Tiv segmentary, Nupe Bida, Jukun Kwararafa, Igala Attah/confluence. Activities: comparison.', 'TOPIC: Nigerian political systems beyond JSS1 kingdoms

Meaning: JSS1 studied Ife/Oyo/Benin and Hausa/Kanem-Borno/Sokoto. Nigeria also had decentralised systems (no single king) and other centralised states. Comparing them explains why indirect rule (JSS1) fitted some areas and failed in others. Traditions marked as tradition.

Decentralised systems:
1. Igbo (south-east): village assemblies, umunna (lineage), age grades, titled men (ozo/nze), women''s groups (umuada) shared power. Nri kingdom/priest-king (Eze Nri) held religious influence; Igbo-Ukwu art (JSS1) shows early craft wealth. No single Igbo king ruled all Igbo.
2. Efik/Ibibio (Cross River): city-states such as Old Calabar (Duke Town, Creek Town); Ekpe society regulated trade/law; wealthy merchant houses traded with Europeans.
3. Tiv (Middle Benue): segmentary lineage system, councils of elders, no central king traditionally; age sets and tar (community) organisation. [Outline; verify terms.]

Centralised states:
1. Nupe (Niger valley): capital Bida, ruler Etsu Nupe; cavalry, trade on Niger, later part of Sokoto sphere as taught.
2. Jukun/Kwararafa (Benue valley): Aku Uka priest-king, Wukari; tradition of wide influence/wars in 17th century. [Mark extent as tradition/debated.]
3. Igala (Niger-Benue confluence, Idah): ruler Attah of Igala; controlled river trade at confluence, links with Benin/Jukun traditions.

Comparison lesson:
1. Centralised: king/emir + council + tax/courts (Oyo, Benin, Sokoto, Nupe, Igala). Decentralised: assemblies/age grades/societies share power (Igbo, Tiv, Efik houses).
2. Neither is "backward": both organised law, defence, trade and welfare in different ways.

| People | System | Key institution/ruler |
|---|---|---|
| Igbo | Decentralised | Village assembly, umunna, age grades; Eze Nri religious |
| Efik | City-states | Ekpe society, merchant houses, Calabar |
| Tiv | Segmentary | Elders'' councils, lineages |
| Nupe | Centralised | Etsu, Bida |
| Jukun | Centralised | Aku Uka, Wukari/Kwararafa |
| Igala | Centralised | Attah, Idah confluence |

Summary: Igbo/Tiv/Efik systems shared power through assemblies, lineages, age grades and societies; Nupe/Jukun/Igala were centralised under Etsu/Aku Uka/Attah. Both forms governed effectively.

Practice:
1. Define centralised and decentralised with one Nigerian example each.
2. Name three Igbo institutions sharing power.
3. What was Ekpe society''s role?
4. Match ruler to state: Attah, Etsu, Aku Uka.
5. Why did indirect rule struggle in decentralised areas? (Link JSS1.)

Answers:
1. Centralised: single ruler/council (e.g. Benin/Nupe). Decentralised: shared assembly power (e.g. Igbo/Tiv).
2. Village assembly, umunna, age grades, titled men, umuada — any three.
3. Regulated trade/law/order in Efik Calabar.
4. Attah—Igala; Etsu—Nupe; Aku Uka—Jukun.
5. No single king existed; imposed Warrant Chiefs lacked legitimacy.'),
(4, 'Pre-colonial economy: markets, currency, crafts, agriculture', '["4", "Pre-colonial economy: markets, currency, crafts, agriculture", "Explain production/trade/money before colonial rule", "Cause-effect chart", "Map, pictures"]'::jsonb, '- **Week 4 — Economy:** Farming, crafts/guilds, periodic markets, cowries/manillas/brass, Niger-Benue routes. Activities: chart.', 'TOPIC: Pre-colonial Nigerian economy

Meaning: Before colonial rule, Nigerians farmed, crafted, traded and used money. JSS1 met trans-Saharan and coastal trade; JSS2 studies internal economy: production, markets, currency and routes.

Production:
1. Agriculture: yam, cocoyam, millet, sorghum, rice (floodplain), palm produce, kola; shifting cultivation, mixed farming, irrigation in some northern areas as taught. Surplus fed towns/craftspeople.
2. Crafts/industries: blacksmiths (iron tools/weapons), bronze/brass casters (Benin/Ife/Igbo-Ukwu), weavers/dyers (Kano cloth, àdìrẹ, aṣọ òkè), leatherworkers (Kano), potters, canoe builders, salt makers. Guilds/family workshops trained apprentices.
3. Division of labour by age/gender/skill existed; women were major farmers/traders/market leaders in many societies.

Markets, currency, routes:
1. Periodic markets (every 4/8 days in many areas, rotating towns) and daily town markets; market women/men, brokers, credit/trust networks. [Market-day cycles vary — vet local example.]
2. Currency: cowrie shells (widely used), manillas/brass rods (coastal/Delta), cloth, salt, gold dust in some areas. Money stored wealth and paid bridewealth/tax/fines as taught.
3. Routes: Niger/Benue rivers by canoe, caravan paths linking forest–savanna–Sahara, coastal lagoon trade. Goods: kola south→north, salt/horses north→south, palm oil, cloth, iron, pottery.
4. Tax/tribute: rulers taxed trade/farms in kind/cowries/labour to fund courts/armies/public works.

Effects/change:
1. Trade created wealthy merchant houses (Calabar, Kano, Lagos) and towns at route junctions (Idah, Lokoja area, Onitsha later).
2. Slave trade (JSS1) distorted production; legitimate palm-produce trade later reoriented Delta economy.

| Sector | Example |
|---|---|
| Farming | Yam/millet/palm/kola surplus |
| Craft | Kano leather/cloth; Benin bronze; blacksmiths |
| Market | Periodic rotating markets; women traders |
| Currency | Cowries, manillas, brass rods |
| Routes | Niger/Benue canoes; forest–savanna paths |

Summary: Pre-colonial economy rested on farming surplus, skilled crafts/guilds, periodic markets, cowrie/manilla currency and river/land routes linking forest, savanna and Sahara.

Practice:
1. Name four pre-colonial farm products.
2. Name four crafts with one centre/example each.
3. What were periodic markets?
4. Name three currencies used before colonial coins.
5. Trace kola and salt routes (direction and reason).

Answers:
1. Any four: yam, cocoyam, millet, sorghum, rice, palm, kola.
2. Example: leather—Kano; bronze—Benin; weaving/dyeing—Kano/Yoruba towns; iron—blacksmiths. Accept four.
3. Markets held on rotating days (e.g. every 4/8 days) in different towns.
4. Cowries, manillas, brass rods (also cloth/salt/gold dust).
5. Kola forest south→savanna north (stimulant, scarce in north); salt Sahara/north→south (essential, scarce in forest).'),
(5, 'Resistance to colonial rule', '["5", "Resistance to colonial rule", "Retell resistance figures/movements with dates", "Timeline; biography cards", "Map, chart"]'::jsonb, '- **Week 5 — Resistance:** Jaja of Opobo, Nana Olomu, Ekumeku, Satiru, Aba women (deeper), Egba/Kosoko mention. Activities: timeline.', 'TOPIC: African resistance to British conquest/colonial rule

Meaning: JSS1 showed conquest was resisted. JSS2 names resisters and movements. Resistance took forms: diplomacy/trade defence, war, guerrilla/secret-society action, protest strikes and women''s movements. Britain usually won by superior firearms/organisation, not by consent alone.

Trade/diplomatic resistance:
1. King Jaja of Opobo (Delta): built Opobo trading state, resisted British merchants/consul control; arrested/deported to West Indies 1887, died 1891 returning.
2. Nana Olomu of Itsekiri (Warri): powerful trader/governor; resisted British trade restrictions; defeated/exiled 1894 after Ebrohimi war as taught.
3. Kosoko, Oba of Lagos, resisted the British bombardment of 1851 and was deposed; Lagos was annexed in 1861 under Oba Dosunmu (JSS1); Egba (Abeokuta) defended independence for decades (treaty/protectorate 1893; Egba United Government 1898). [Verify detail.]

Armed/movement resistance:
1. Ekumeku movement (Igbo, west of Niger, about 1883–1914): secret-society/guerrilla resistance to British penetration, missions and taxation; suppressed after long campaigns.
2. Satiru revolt (1906, near Sokoto): Mahdist-inspired revolt against British/emirate taxation after Sokoto conquest; crushed. [Teach factually.]
3. Aba Women''s War 1929 (JSS1 deeper): Igbo/Ibibio women protested feared taxation of women and Warrant Chief abuses; many women killed by colonial forces (estimates vary — teach approved figure/range); Warrant Chief system reformed after.
4. Benin 1897, Ijebu 1892, northern emirates 1900–03 (JSS1) also resistance, revised here for chronology.

Lessons:
1. Resisters defended sovereignty, trade, religion and livelihood; motives mixed (some also defended slave-trading profits — state honestly).
2. Failure did not mean acceptance: protest continued into nationalism (JSS1 Week 9).

| Resister/movement | Area/date | Form |
|---|---|---|
| Jaja of Opobo | Delta, deported 1887 | Trade/diplomatic |
| Nana Olomu | Itsekiri, exiled 1894 | Trade/armed |
| Ekumeku | Igbo west Niger, c.1883–1914 | Guerrilla/secret society |
| Satiru | Sokoto area, 1906 | Revolt |
| Aba women | South-east, 1929 | Mass protest |

Summary: Jaja, Nana, Ekumeku, Satiru and Aba women show Nigerians resisted conquest by diplomacy, trade defence, guerrilla action and mass protest, despite British military superiority.

Practice:
1. Who was Jaja of Opobo, and what happened in 1887?
2. How did Nana Olomu resist, and with what result?
3. What was Ekumeku, and how long did it last?
4. Give two causes of Aba Women''s War 1929.
5. Name three forms of resistance with examples.

Answers:
1. Opobo trading king; arrested/deported 1887.
2. Defended Itsekiri trade against British restrictions; defeated/exiled 1894.
3. Igbo secret-society/guerrilla resistance west of Niger, about 1883–1914.
4. Feared taxation of women; Warrant Chiefs abuse. Accept two.
5. Example: diplomatic/trade (Jaja), guerrilla (Ekumeku), mass protest (Aba). Accept three.'),
(6, 'Constitutional development & federalism (1922–1960)', '["6", "Constitutional development & federalism (1922–1960)", "Trace constitutions, regions, 1959 election, minorities", "Timeline", "Chart"]'::jsonb, '- **Week 6 — Constitutions:** Clifford→Lyttleton deeper, regions, Willink minorities, 1959 election/coalition, federalism meaning. Activities: timeline.', 'TOPIC: Constitutions, regions, minorities and 1959 election

Meaning: JSS1 outlined constitutions to independence. JSS2 explains federalism: power shared between central government and regions/states, each with own government. Nigeria became federal because peoples/regions demanded autonomy within one country.

Constitutional steps (deeper):
1. Clifford 1922: first elected Africans (Lagos/Calabar) to Legislative Council; governor still powerful.
2. Richards 1946: regional assemblies (North/West/East) created; nationalists criticised no consultation.
3. Macpherson 1951: wider franchise, central/regional ministers; regionalism strengthened parties (NPC North, AG West, NCNC East/centre — JSS1).
4. Lyttleton 1954: federal constitution — regions with premiers/legislatures, centre for defence/foreign affairs/currency etc.; Lagos federal capital territory.
5. London conferences 1957/1958: independence timetable; West/East self-governing 1957, North 1959.

Minorities and election:
1. Willink Commission (1957–58) heard minority fears (Middle Belt, Niger Delta, Calabar-Ogoja-Rivers) of domination by big regions; recommended safeguards, not new regions then. Minority question continued after independence.
2. Federal election December 1959: NPC won most seats, formed coalition with NCNC; Abubakar Tafawa Balewa Prime Minister, Awolowo (AG) Leader of Opposition. Independence 1 Oct 1960 (JSS1) under parliamentary system: Governor-General (later President), Prime Minister head of government, regional premiers.

Federalism — strengths/strains:
1. Strengths: autonomy for diverse peoples, competition/development (West free education 1955, North/East programmes), closer government.
2. Strains: regional/tribal parties, revenue sharing disputes, minority fears, census/election competition (Week 7).

| Date | Development |
|---|---|
| 1922 | Clifford — first elections |
| 1946 | Richards — regions |
| 1951 | Macpherson — ministers/wider vote |
| 1954 | Lyttleton — federation |
| 1957–58 | Willink minorities; London conferences |
| Dec 1959 | Federal election; NPC–NCNC coalition |
| 1 Oct 1960 | Independence, parliamentary federation |

Summary: Constitutions moved Nigeria from colonial council to federal parliamentary independence in 1960, with regions, minority safeguards debate, and NPC–NCNC coalition after 1959 election.

Practice:
1. Define federalism.
2. Match constitution to change: Clifford, Richards, Lyttleton.
3. What did Willink Commission examine, and recommend?
4. Result of 1959 federal election: coalition and opposition?
5. Give one strength and one strain of regional federalism.

Answers:
1. Power shared constitutionally between centre and regions/states.
2. Clifford—first elections; Richards—regional assemblies; Lyttleton—federation.
3. Minority fears; safeguards/rights, not immediate new regions.
4. NPC+NCNC coalition, Balewa PM; AG opposition under Awolowo.
5. Example strength: autonomy/development competition. Strain: tribal parties/revenue/minority disputes.'),
(7, 'First Republic (1960–1966)', '["7", "First Republic (1960–1966)", "Explain republic, crises and fall of civilian rule", "Timeline; cause-effect", "Chart"]'::jsonb, '- **Week 7 — First Republic:** 1963 republic, Azikiwe President/Balewa PM, Western/census/election crises. Activities: cause-effect.', 'TOPIC: First Republic and its crises

Meaning: First Republic (1960–66; republic from 1 Oct 1963, Queen head of state 1960–63) = Nigeria''s first civilian democratic period, independence 1960 to military coup January 1966. [Textbook usage varies.] Parliamentary federation: President ceremonial head of state (from 1963), Prime Minister head of government, powerful regional premiers.

Foundations:
1. 1 Oct 1963: Nigeria became republic; Dr Nnamdi Azikiwe first President, Sir Abubakar Tafawa Balewa Prime Minister (JSS1). Commonwealth membership continued.
2. Development: universities (Ibadan, Nsukka, Ife, Zaria, Lagos), Niger Dam/Kainji planning, roads, industrial estates; oil production growing in Delta. [Outline.]
3. Foreign policy: non-alignment, African unity (OAU founding 1963, Week 9), Commonwealth/UN membership.

Crises (cause-effect, factual):
1. Western Region crisis 1962: AG split (Awolowo vs Akintola), emergency rule, Awolowo treason trial/imprisonment 1963 — weakened opposition/trust.
2. Census crisis 1962–63: population figures disputed because seats/revenue depended on census; recount controversy damaged trust.
3. Tiv riots (Middle Belt, 1960/1964) and minority agitations showed regional domination fears (Willink, Week 6).
4. Federal election 1964 and Western election 1965: boycotts, rigging allegations, violence in West ("wetie" crisis). Government legitimacy collapsed in many eyes.
5. 15 January 1966: military coup ended First Republic; Balewa, Ahmadu Bello, Akintola and others killed. Teach factually; motives debated by historians.

| Year | Event |
|---|---|
| 1960 | Independence; Balewa PM |
| 1962 | Western crisis/emergency |
| 1963 | Republic; Azikiwe President; census dispute |
| 1964–65 | Election crises/violence |
| 15 Jan 1966 | Coup; First Republic ends |

Summary: First Republic built institutions/development but regional party conflict, census/election crises and violence destroyed trust, ending in January 1966 coup.

Practice:
1. Define First Republic with dates.
2. Who were President and Prime Minister in 1963 republic?
3. Name three crises weakening First Republic.
4. Why did census figures cause political crisis?
5. How did First Republic end, and when?

Answers:
1. Civilian parliamentary federation, 1960–Jan 1966 (republic from 1963).
2. Azikiwe President; Balewa Prime Minister.
3. Any three: Western crisis, census, Tiv/minority, 1964/65 elections.
4. Seats/revenue allocation depended on population; disputed figures threatened regional power.
5. Military coup 15 Jan 1966.'),
(8, 'Military rule & civil war (1966–1979)', '["8", "Military rule & civil war (1966–1979)", "Outline coups, war causes/effects, reconciliation, transition", "Timeline (sensitive, factual)", "Map, chart"]'::jsonb, '- **Week 8 — Military/civil war:** 1966 coups, Aburi, 12 states, Biafra war 1967–70, 3Rs, Gowon/Murtala/Obasanjo to 1979. Activities: factual timeline.', 'TOPIC: Coups, civil war, reconciliation and transition

Meaning: 1966–1979 Nigeria was under military rule, fought a civil war (1967–70), then returned to civilian rule in 1979. Teach factually, without ethnic blame or graphic detail; ordinary Nigerians on all sides suffered.

1966–67: coups and secession:
1. Jan 1966 coup: Major-General Johnson Aguiyi-Ironsi head of state; his Unification Decree No. 34 of 24 May 1966 abolished the regions and angered many in the North; July 1966 counter-coup killed Ironsi; Lt-Col Yakubu Gowon head of state. The 1966 killings — Igbo in the North, followed by reprisals against Northerners in parts of the East — caused mass flight to the East. [Factual outline; no collective blame.]
2. Aburi Accord (Jan 1967, Ghana): Gowon and Eastern leader Lt-Col Odumegwu Ojukwu agreed confederal-type arrangements; disagreement over implementation followed.
3. May 1967: Gowon created 12 states (breaking regions, including East into East-Central, Rivers, South-Eastern); Ojukwu declared Republic of Biafra secession 30 May 1967. Federal government rejected secession.

Nigerian Civil War (Biafran War) 1967–70:
1. War July 1967–January 1970 between federal forces and Biafran forces; fighting in East/Mid-West, blockade/famine caused huge civilian suffering/deaths (estimates vary widely — teach approved range, mark uncertainty).
2. Jan 1970: Ojukwu left; Philip Effiong surrendered Biafran forces; Gowon declared "No victor, no vanquished" and 3Rs: Rehabilitation, Reconstruction, Reconciliation.
3. Effects: deaths/displacement, damaged infrastructure/economy, oil importance grew, state creation continued, national unity/reconciliation remained long task. NYSC created 1973 to promote unity among graduates.

1970–79: oil, reform, transition:
1. Oil boom 1970s funded roads, universities, FESTAC 1977, ECOWAS founding 1975 (Week 9); also inflation/corruption/dependence on oil.
2. Murtala Muhammed (1975–76) anti-corruption/civil-service purge, new capital Abuja decision, states to 19; assassinated Feb 1976. Olusegun Obasanjo succeeded, completed transition programme.
3. 1979 constitution: presidential system (executive President, National Assembly, states), Shehu Shagari elected President, Second Republic began 1 Oct 1979.

| Date | Event |
|---|---|
| Jan/July 1966 | Coups; Ironsi then Gowon |
| May 1967 | 12 states; Biafra secession |
| 1967–70 | Civil war; Effiong surrender Jan 1970 |
| 1973 | NYSC |
| 1975–76 | Murtala; Abuja decision; assassination |
| 1 Oct 1979 | Second Republic, Shagari President |

Summary: Coups and 1966 killings led through Aburi failure, state creation and secession to civil war 1967–70, reconciliation under "no victor, no vanquished", oil-era military rule, and presidential Second Republic in 1979.

Practice:
1. Order: Biafra secession, Jan 1966 coup, Aburi, civil war end, Second Republic.
2. What was Aburi Accord, and what followed?
3. Give war dates and how it ended.
4. Explain "No victor, no vanquished" and 3Rs.
5. Name two 1970s developments (one positive, one problem).

Answers:
1. Jan 1966 coup → Aburi Jan 1967 → secession May 1967 → war end Jan 1970 → Second Republic 1979.
2. Gowon–Ojukwu agreement in Ghana on looser federation; implementation disputed, secession followed.
3. July 1967–Jan 1970; Effiong surrendered Biafran forces.
4. Reconciliation policy; Rehabilitation, Reconstruction, Reconciliation.
5. Example positive: infrastructure/universities/ECOWAS/NYSC. Problem: oil dependence/inflation/corruption. Accept two.'),
(9, 'Return to democracy & Nigeria in Africa/world', '["9", "Return to democracy & Nigeria in Africa/world", "Trace 1979–1999; explain OAU/AU, ECOWAS, UN role", "Timeline; matching", "Map"]'::jsonb, '- **Week 9 — Democracy/Africa:** Shagari, Buhari/Babangida, June 12 1993, Abacha/Abdulsalami, 1999 Fourth Republic; OAU/AU/ECOWAS/ECOMOG/UN. Activities: timeline/matching.', 'TOPIC: Second–Fourth Republics outline; OAU/AU, ECOWAS, UN

Meaning: Nigeria alternated civilian/military rule 1979–1999, then began Fourth Republic. Abroad, Nigeria promoted African unity, West African integration and peacekeeping. Outline only; no party campaigning.

1979–1999 outline:
1. Second Republic (1979–83): President Shehu Shagari (NPN), presidential system; oil price fall, debt, election disputes; military coup Dec 1983, Muhammadu Buhari head of state (anti-corruption/War Against Indiscipline outline).
2. Ibrahim Babangida (1985–93): structural adjustment (SAP) economic reforms, transition programme, two-party system; June 12 1993 presidential election (partial results announced by the military authorities showed Abiola leading) annulled by military government — national crisis. [Teach factually as approved text.]
3. Ernest Shonekan interim government (1993), then Sani Abacha (1993–98): authoritarian rule, human-rights abuses, Nigeria suspended from Commonwealth 1995; Abacha died 1998.
4. Abdulsalami Abubakar (1998–99) transition; 1999 constitution, Olusegun Obasanjo elected President, Fourth Republic began 29 May 1999. Democracy Day has been marked on 12 June since 2019 in honour of June 12.

Nigeria in Africa/world:
1. OAU (Organisation of African Unity) founded Addis Ababa 1963, Nigeria founding member; African Union (AU) replaced OAU 2002, headquarters Addis Ababa.
2. ECOWAS (Economic Community of West African States) founded Lagos Treaty 1975, headquarters Abuja; free movement/trade aims; ECOMOG peacekeeping in Liberia/Sierra Leone 1990s led largely by Nigeria.
3. Anti-apartheid: Nigeria supported liberation movements/sanctions against apartheid South Africa, called frontline supporter though geographically distant. UN: member since 1960, peacekeeping contributions, Security Council non-permanent terms outline.
4. Lessons: size/population/oil give influence; good governance at home strengthens voice abroad.

| Date | Development |
|---|---|
| 1979–83 | Second Republic, Shagari |
| 1983–85 | Buhari military |
| 1985–93 | Babangida; June 12 1993 annulment |
| 1993–98 | Shonekan interim; Abacha |
| 29 May 1999 | Fourth Republic, Obasanjo |
| 1963 / 1975 / 2002 | OAU / ECOWAS / AU |

Summary: After Second Republic, military rule, June 12 annulment and Abacha era, Nigeria returned to Fourth Republic in 1999. Nigeria co-founded OAU/ECOWAS, supports AU/UN peacekeeping and opposed apartheid.

Practice:
1. Order: Fourth Republic, June 12 election, Second Republic, Abacha rule.
2. What happened on/after 12 June 1993?
3. Who led transition to Fourth Republic, and when did it begin?
4. Expand OAU, AU, ECOWAS with founding years.
5. Give two examples of Nigeria''s Africa/world role.

Answers:
1. Second Republic 1979 → June 12 1993 → Abacha 1993–98 → Fourth Republic 1999.
2. Presidential election annulled by Babangida military government; crisis followed.
3. Abdulsalami Abubakar transition; Obasanjo President 29 May 1999.
4. Organisation of African Unity 1963; African Union 2002; Economic Community of West African States 1975.
5. Example: ECOMOG peacekeeping, anti-apartheid support, UN peacekeeping, ECOWAS/AU leadership. Accept two.'),
(10, 'Revision and BECE skills', '["10", "Revision and BECE skills", "Answer source/essay/objective items JSS1+JSS2", "Mixed practice", "Past-style items"]'::jsonb, '- **Week 10 — Revision/BECE:** No new topic; JSS1+JSS2 source, timeline, objective/essay practice.', 'TOPIC: Revision and BECE skills

Meaning: Revision prepares for examination. BECE History tests knowledge, chronology, source evaluation and short explanation. No new topic. JSS2 revision includes JSS1 foundations.

Revision topics:
1. JSS1: sources/chronology, Nok, Ife/Oyo/Benin, Hausa/Kanem-Borno/Sokoto, contacts, slave trade/abolition, conquest/amalgamation, indirect rule, nationalism/1960.
2. JSS2 enquiry/early: bias/corroboration, Ghana/Mali/Songhai, Igbo/Efik/Tiv/Nupe/Jukun/Igala systems, pre-colonial economy.
3. JSS2 colonial/constitutional: resistance (Jaja/Nana/Ekumeku/Satiru/Aba), constitutions/federalism/Willink/1959.
4. JSS2 since independence: First Republic crises, 1966 coups/civil war/3Rs, 1979–99 democracy struggle, OAU/ECOWAS/AU/UN.

Answering skills:
1. Objective: eliminate wrong options; exact dates (1914 amalgamation, 1960 independence, 1963 republic, 1967–70 war, 1999 Fourth Republic).
2. Source: identify provenance, extract, infer, evaluate bias, corroborate (Week 1 structure).
3. Short essay: point + evidence/example + link; balanced judgement for colonial/civil-war topics, no ethnic blame.
4. Timeline: order first, then cause-effect. Never explain effect before cause.

Summary: JSS1 Nigeria to independence plus JSS2 enquiry, empires/systems/economy, resistance, federal constitutions, First Republic, military/civil war, democracy return and Nigeria in Africa/world.

Practice (mixed/BECE-style):
1. Songhai fell to Moroccan invasion in: A. 1324 B. 1493 C. 1591 D. 1804
2. Warrant Chiefs were imposed mainly where government was: A. centralised B. decentralised C. federal D. military
3. Arrange: amalgamation, civil war begins, independence, Fourth Republic, Lyttleton Constitution.
4. Give two causes of First Republic collapse.
5. Source skill: a military ruler''s speech claims "everyone welcomed our coup." Give two evaluation points.

Answers:
1. C — 1591.
2. B — decentralised.
3. Amalgamation 1914 → Lyttleton 1954 → independence 1960 → civil war 1967 → Fourth Republic 1999.
4. Any two: Western crisis, census dispute, election rigging/violence, minority agitation.
5. Example: speaker justifies own seizure of power (bias/interest); check newspapers, civilian leaders, public reaction independently; "everyone" is unprovable exaggeration.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'jss2' and s.subject_key = 'history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;

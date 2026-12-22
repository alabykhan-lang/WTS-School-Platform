-- Teaching Compass SS2 seed: 18 subjects, 180 weeks.
insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name) values ('ss2', 'SS2', 'SS2 Curriculum', 15, '2nd Term') on conflict (class_key) do update set display_name = excluded.display_name, curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'english-studies', 'English Studies', 'english', 1, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- SS1/SS2 First Term assumed covered; recap lines only. Re-teach a recap if diagnostic shows a gap.\n- WAEC/NECO paper numbering, timing, essay length and oral format change by body/year — confirm current syllabus before printing timings/marks as fact; no timings or marks are assigned in this source — teacher sets practice timing/marks.\n- Week 8 is Literature-in-English preparation, not English Language paper content: WAEC/NECO English Language papers test essay/comprehension/summary, objective lexis/structure and orals, while literature is a separate SSCE subject (verify current paper structure). Week 8 uses original extracts for unseen analysis; it does not replace prescribed literature texts/editions for the cycle.\n- Oral: assess intelligible contrast, stress and intonation in Nigerian English, not foreign-accent imitation. Phonetic symbols are a British-model reference; accept Nigerian realisations (e.g. fuller vowels where used).\n- Topic order/ceilings are an MOA scaffold; re-check school''s approved NERDC document/textbook before printing. Week 10: revision/mock only, no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Advanced comprehension and summary: inference, tone, purpose', '["1", "Advanced comprehension and summary: inference, tone, purpose", "Reading"]'::jsonb, '### Week 1 — Advanced comprehension and summary
- Inference vs opinion; tone/attitude/purpose; vocabulary in context; summary aspect selection, paraphrase, sentence-limit discipline.', '**TOPIC:** Reading what is implied, judging how it is said, and summarising only the aspect asked.
*Recap:* SS1 literal/inferential/evaluative ladder. SS2 candidates lose marks not by failing to find facts but by importing opinion, missing tone, and summarising the whole passage instead of the named aspect.

#### Inference, tone and purpose
An **inference** is a conclusion the text licenses: clue + reasoning = inference. If no clue can be underlined, it is speculation. **Tone** is the writer''s attitude (approving, sceptical, ironic, urgent, detached), shown by diction, sentence length, punctuation and selection of detail. **Purpose** is what the text is trying to do — inform, persuade, warn, entertain, evaluate — and audience shapes both. Irony says one thing and means the opposite or exposes a gap between claim and reality; sarcasm is irony used to wound. Distinguish narrator from author in fiction: a character''s view is not automatically the writer''s.

```text
EVIDENCE TEST
Claim about text -> underline clue words -> state reasoning -> answer
No clue = opinion, not inference.  Tone word must match diction.
```

**Worked example — original passage:** "The new footbridge was opened with speeches, photographs and a ribbon wide enough for three pairs of scissors. By the following Monday, however, traders were again wading through the stream at dawn, because the bridge gate was locked until nine and the steps, polished for the ceremony, had become treacherous with algae. The council promised a review." Inference: the project prioritised ceremony over users'' daily needs — clues: gate locked until nine while traders cross at dawn; polished steps unsafe. Tone: quietly critical/ironic ("wide enough for three pairs of scissors"). Purpose: to expose poor planning, not merely report an opening. Vocabulary: "treacherous" here = dangerously slippery/unreliable, not disloyal.

#### Summary at examination depth
Method: (1) box the aspect and limit; (2) number points in the margin, one idea per number; (3) merge duplicates, delete examples/quotations/statistics unless the point itself is statistical; (4) paraphrase by changing structure and vocabulary, keeping names/figures that carry meaning; (5) one sentence per point where instructed; (6) count sentences, then check no point is outside the aspect. Paraphrase is not synonym-swapping word by word; "The gate was locked until nine" → "Access was unavailable before 9 a.m." preserves meaning in new structure. A summary earns no mark for a true point outside the aspect, and copied sentences may earn content but lose expression credit where paraphrase is required.

**Worked summary:** In two sentences, summarise the problems with the bridge. "Traders who needed to cross at dawn found the bridge gate locked until nine. Its steps had also become dangerously slippery with algae." Excluded: speeches/ribbon (not problems), council promise (response, not problem).

#### Summary points
- Inference needs an underlined clue; tone needs diction evidence.
- Answer the aspect asked, within the exact sentence/word limit.
- Paraphrase structure + vocabulary; add nothing.

#### Practice exercises
1. State the writer''s tone in one word and quote two clues. 2. Why is "The council does not care about traders at all" a weaker inference than the worked inference? 3. Summarise in one sentence the council''s response. 4. Give the contextual meaning of "review".
**Answers:** 1. Ironic/critical; "ribbon wide enough for three pairs of scissors", "polished for the ceremony" yet "treacherous". 2. "At all" overstates; text shows poor planning and a promised review, not total indifference. 3. The council promised to reconsider/examine the arrangements. 4. A fresh examination of the situation with a view to change.'),
(2, 'Precision lexis: collocation, register, affixation, idiom in formal writing', '["2", "Precision lexis: collocation, register, affixation, idiom in formal writing", "Lexis and Structure"]'::jsonb, '### Week 2 — Precision lexis
- Strong collocations; formal/informal/technical register; prefixes/suffixes changing class/meaning; idioms used sparingly and correctly; synonym precision.', '**TOPIC:** Choosing the word that fits this sentence, this audience and this purpose.
*Recap:* SS1 phrasal verbs/idioms/collocation introduced. SS2 tests precision: near-synonyms differ in strength, formality and the words they keep company with.

#### Collocation and synonym precision
**Collocation** is habitual word partnership: *make a decision, do homework, heavy rain, strong tea, raise a question, meet a deadline, conduct research, commit an offence*. Errors (*do a decision, make homework*) mark non-native control in objective and essay marking. Synonyms form a scale: *ask < request < demand*; *thin* (neutral), *slim* (approving), *skinny* (disapproving). In objective items, test each option in the sentence for grammar, collocation and meaning — all three.

| Weak/generic | Precise alternatives by context |
|---|---|
| get | obtain, acquire, receive, become, fetch |
| big | substantial, extensive, major, spacious |
| say | state, argue, claim, admit, suggest |
| thing | factor, item, aspect, matter |

#### Register and affixation
**Register** matches language to situation: informal (*kids, a lot of, gonna* — speech only), neutral formal (*children, many, going to*), technical (*photosynthesis, defendant, depreciation*). Formal writing avoids contractions, slang, second-person chattiness and idioms that sound flippant; one apt idiom may enliven a speech, five clutter an official letter. **Affixes** build families: *govern → government, governor, governance, governable, ungovernable*; prefixes negate/reverse (*in-, un-, dis-*), mark wrongly/badly (*mis-* = wrongly, e.g. misinform), suffixes change class (*-ness* noun, *-ly* adverb, *-ise/-ize* verb). Note spelling changes: *happy→happiness, decide→decision, permit→permission*.

```text
WORD FAMILY:  educate (v) -> education (n) -> educational (adj)
              -> educated (adj) -> educationally (adv) -> miseducate (v)
```

#### Summary points
- Collocation, register and connotation decide between near-synonyms.
- Formal writing: full forms, precise nouns/verbs, idiom sparingly.
- Learn words in families and in sentences, not as isolated lists.

#### Practice exercises
1. Choose: The committee will (make/do) a decision after it (conducts/carries) research. 2. Rewrite formally: "A lot of kids can''t get jobs." 3. Give noun/adjective forms of *decide, permit*. 4. Why is *slim* preferable to *skinny* in a compliment?
**Answers:** 1. make; conducts. 2. Many young people are unable to obtain employment. 3. decision/decisive (decisive = settling an issue/able to decide; decided = clear-cut/resolute); permission/permissible (permit as noun = licence). 4. *Slim* has approving connotation; *skinny* suggests unhealthy thinness.'),
(3, 'Conditionals, wish, subjunctive and inversion', '["3", "Conditionals, wish, subjunctive and inversion", "Lexis and Structure"]'::jsonb, '### Week 3 — Conditionals, wish, subjunctive, inversion
- Zero/first/second/third/mixed conditionals; wish/if only; mandative subjunctive; inversion after negative/restrictive adverbials and in conditionals.', '**TOPIC:** Talking about real, possible, unreal and impossible conditions accurately.
*Recap:* SS1 tenses. Conditionals combine tense forms to show reality status, not merely time.

#### The conditional system
| Type | If-clause | Main clause | Meaning |
|---|---|---|---|
| Zero | present simple | present simple | general truth: If water reaches 100°C at normal atmospheric pressure, it boils. |
| First | present simple | will/can/may + base | real future possibility |
| Second | past simple (were for be) | would/could/might + base | unreal present/future |
| Third | past perfect | would have + past participle | unreal past |
| Mixed | past perfect / past simple | would + base / would have + pp | past cause, present result, or reverse |

"If I had saved (third), I would be independent now (mixed)." *Unless* = if not; *provided/providing (that), as long as, on condition that* add requirement; *in case* = as a precaution, not condition ("Take an umbrella in case it rains" — not "if it will rain": no *will* in a future if-clause of condition). **Wish/if only:** wish + past simple = unreal present ("I wish I knew"); wish + past perfect = regret ("I wish I had revised"); wish + would = desired change, often complaint ("I wish you would listen") — not for one''s own deliberate action normally.

#### Subjunctive and inversion
Mandative subjunctive after *demand, insist, recommend, suggest, essential, vital* + that: base form for all persons — "The council demanded that the gate **be** opened"; "It is essential that every candidate **bring** identification." Formal inversion: after negative/restrictive adverbials (*never, rarely, seldom, hardly, no sooner, not only, only then*), invert auxiliary and subject: "Never **had she seen** such crowds"; "Hardly **had** the match begun **when** rain fell"; "No sooner **had** he arrived **than** the meeting started." Conditional inversion drops *if*: "**Had I known**, I would have come"; "**Were she** here, she would agree"; "**Should you** need help, call." Inversion is formal/examination structure; do not invert after ordinary fronted adverbials ("Yesterday I went", not "Yesterday did I go" in neutral prose).

```text
REALITY SCALE
certain/general -> possible future -> unreal now -> unreal past
zero               first              second        third
```

#### Summary points
- Form signals reality: past forms can mean unreal present.
- No *will* in a conditional if-clause; *in case* ≠ *if*.
- Inversion after negative adverbials and in formal conditionals without *if*.

#### Practice exercises
1. If she ___ (study) harder last term, she would have passed. 2. Rewrite with inversion: I had never seen such rain. 3. Complete: It is vital that he ___ (be) present. 4. Correct: If it will rain tomorrow, we will stay.
**Answers:** 1. had studied. 2. Never had I seen such rain. 3. be. 4. If it rains tomorrow, we will stay.'),
(4, 'Passive, causative and advanced reported speech', '["4", "Passive, causative and advanced reported speech", "Lexis and Structure"]'::jsonb, '### Week 4 — Passive, causative, advanced reported speech
- Passive with modal/perfect forms; get/have something done; reporting verbs and patterns; backshift and its exceptions; reporting questions/offers/suggestions.', '**TOPIC:** Shifting focus from doer to action/result, and reporting words with the right verb pattern.
*Recap:* SS1 direct/indirect basics and backshift. SS2 adds modal/perfect passives, causatives and reporting-verb grammar.

#### Passive and causative
Passive = *be* (in required tense/modal) + past participle; agent with *by* only if it adds information. "The results **will be released** on Friday"; "The bridge **should have been repaired** earlier"; "English **is spoken** here." Use passive when doer is unknown, obvious, unimportant, or focus is on result — not to dodge responsibility in a report where accountability matters. Avoid dangling participles: "Walking to school, the rain soaked me" wrongly makes rain walk. **Causative** *have/get something done* = arrange for another to do it: "We **had the gate repaired**"; "She **got her hair cut**." *Have someone do something* (active infinitive without *to*): "I had the technician check the meter." Contrast *do it yourself* vs *have it done*.

#### Reporting verbs and backshift exceptions
Reporting verbs carry attitude and govern patterns: *admit/deny/suggest + -ing or that-clause; promise/offer/refuse/agree + to-infinitive; advise/warn/encourage + object + to-infinitive; accuse someone of -ing; apologise for -ing; congratulate someone on -ing; insist on -ing / that-clause*. "She suggested **leaving** early" (not *suggested to leave*); "He advised **me to revise**." Backshift normally: present→past, past→past perfect, will→would, can→could; pronouns/time/place shift (*today→that day, here→there, tomorrow→the next day*). No backshift needed for universal truths ("The teacher said water boils at 100°C"), still-true states reported soon after, or past perfect already. Report questions with *asked if/whether* (yes/no) or wh-word, statement word order, no question mark: "She asked where I **lived**." Offers/suggestions: "He offered **to help**"; "She suggested **that we leave / leaving**."

```text
REPORTING PATTERNS
suggest/admit/deny + -ing      promise/offer/refuse + to + verb
advise/warn + person + to + verb   accuse + person + of + -ing
```

#### Summary points
- Passive focus must be deliberate; causative shows arrangement.
- Reporting verb determines the following pattern — learn them together.
- Backshift is default, with truth/still-true exceptions.

#### Practice exercises
1. Passive: They should have repaired the gate. 2. Causative: A tailor sewed her dress (she arranged it). 3. Report: "Why don''t we revise together?" she said. 4. Correct: He suggested to leave.
**Answers:** 1. The gate should have been repaired. 2. She had/got her dress sewn (by a tailor). 3. She suggested revising together / that they (should) revise together. 4. He suggested leaving / that we leave.'),
(5, 'Discursive/argumentative writing and debate speech', '["5", "Discursive/argumentative writing and debate speech", "Writing / Speaking"]'::jsonb, '### Week 5 — Discursive writing and debate speech
- Balanced discussion vs one-sided argument; thesis, concession, rebuttal; speech opening, signposting, audience address, closing appeal.', '**TOPIC:** Examining an issue fairly, or defending a position persuasively — and knowing which task is set.
*Recap:* SS1 argumentative essay. SS2 separates **discursive** (balanced discussion ending in reasoned judgement) from **argumentative** (one position defended throughout) and adds spoken debate form.

#### Structure and development
Read the rubric verb: *discuss* usually invites both sides; *argue for/against, defend, oppose* fixes a side; *to what extent* demands a qualified judgement. Plan before writing: thesis/judgement, three or four points, evidence/example per point, counter-argument and rebuttal or concession. Paragraph = topic sentence → explanation → evidence/example → link to thesis (TEEL). Evidence may be observed example, statistic from general knowledge stated cautiously, expert view attributed generally — never invent a precise fake statistic or quotation. Concession strengthens credibility: "Admittedly, phones distract some learners; nevertheless, a total ban removes a research tool and teaches no self-regulation." Rebuttal answers the strongest opposing point, not a straw man. Conclusion restates judgement in new words and may recommend action; introduce no new point there.

```text
DISCURSIVE PLAN
Intro: issue + judgement preview
Body 1-2: points for  |  Body 3: points against + concession/rebuttal
Conclusion: weighed judgement + recommendation
ARGUMENTATIVE: same spine, every body point serves one side.
```

#### Debate speech
Speech is written to be heard: address ("Mr Chairman, panel of judges, co-debaters, ladies and gentlemen" — adapt to school format), define the motion, state stance, signpost ("My first point…", "Turning to…"), use rhetorical questions and repetition sparingly, address opponents respectfully ("My opponents argue…; however…"), close with memorable appeal. Sentences shorter than essay prose; contractions acceptable in speech. Timing practice: speak the draft aloud; cut points rather than speed-read. In examination writing of a speech, layout/address and audience awareness earn credit; do not write stage directions unless the task asks.

**Worked opening (discursive):** "Whether mobile phones should be banned in secondary schools is often debated as if the choice were between learning and distraction. In reality, the question is how schools can secure the benefits of a powerful tool while controlling its misuse. This essay argues that regulated use, rather than a total ban, better serves learning." Note: issue, reframing, clear judgement — three moves in three sentences.

#### Summary points
- Rubric verb decides balanced vs one-sided treatment.
- Concede fairly, rebut the strongest counter-point, conclude with judgement.
- Speech: address, signpost, spoken rhythm, respectful rebuttal.

#### Practice exercises
1. Classify: "Discuss the advantages and disadvantages of boarding school" vs "Defend the view that boarding school should be abolished." 2. Write a concession sentence on school uniforms. 3. Give two signposts for a speech. 4. Why invent no statistics?
**Answers:** 1. Discursive/balanced; argumentative/one-sided. 2. Example: "Although uniforms limit self-expression, they reduce visible inequality among students." 3. "My second point concerns…"; "Let me now turn to…" 4. Fabricated precision is dishonest and examiners reward reasoning/evidence quality, not invented figures.'),
(6, 'Report, article and official letter', '["6", "Report, article and official letter", "Writing"]'::jsonb, '### Week 6 — Report, article, official letter
- Factual report structure; newspaper/magazine article headline/lead; official letter purpose, subject, tone, enclosures/reference where apt.', '**TOPIC:** Three formal genres with different readers, layouts and voices.
*Recap:* SS1 formal letter basics. SS2 adds factual report and publication article, and sharpens official-letter purpose.

#### Report
A **report** records findings for a reader who must act: title, introduction (purpose/scope), findings under subheadings, conclusion, recommendations where asked. Past tense for what was done/found, present for general truth, passive where doer is secondary, precise figures and dates, no personal anecdote or flowery language. "Findings" state evidence; "recommendations" propose action — do not mix them. If the task gives data/notes, use all relevant points and invent no contradictory facts.

#### Article
An **article** for a school magazine/newspaper informs and engages: arresting headline, lead paragraph answering who/what/where/when/why, body in descending importance or thematic order, quotations/voices where suitable, closing comment or call to action. Voice may be livelier than a report but remains accurate; subheadings help scanning. Distinguish fact from opinion and label opinion as view.

#### Official letter
Official letter: writer''s address, date, recipient''s designation/address, salutation (*Dear Sir/Madam* if name unknown; *Dear Mr/Mrs + surname* if known), subject heading underlined/capitalised, body paragraphs (purpose in first paragraph, details, requested action, polite close), complimentary close matching salutation (*Yours faithfully* with Dear Sir/Madam; *Yours sincerely* with named salutation in British convention taught in many Nigerian schools — follow school''s approved convention), signature, full name, designation where apt. Reference/enclosure lines only when the scenario supplies them. Tone firm but courteous; one letter, one main purpose; request a specific action and, where apt, a timeframe.

| Genre | Reader | Voice | Layout signals |
|---|---|---|---|
| Report | decision-maker | factual, impersonal | title, subheadings, recommendations |
| Article | public/school readers | engaging, accurate | headline, lead, subheadings |
| Official letter | named office | courteous, purposeful | addresses, subject, close |

#### Summary points
- Report = findings then recommendations; article = headline + lead; letter = purpose first, action requested.
- Layout and register are marked content, not decoration.

#### Practice exercises
1. Which genre for: (a) findings of a library survey to the principal; (b) magazine piece on the survey; (c) request to council to repair a road? 2. Write a headline + lead for a school science fair. 3. Pair salutation/close for unknown recipient. 4. Why separate findings/recommendations?
**Answers:** 1. Report; article; official letter. 2. Example headline "Young Inventors Light Up Science Fair"; lead stating who/what/where/when. 3. Dear Sir/Madam — Yours faithfully. 4. Evidence and proposed action have different functions; mixing them hides what was found.'),
(7, 'Oral English: connected speech, weak forms, emphatic stress, intonation', '["7", "Oral English: connected speech, weak forms, emphatic stress, intonation", "Listening and Speaking"]'::jsonb, '### Week 7 — Oral English: connected speech
- Weak forms, linking, assimilation in outline, consonant clusters, sentence/emphatic stress, intonation in questions, lists and tags.', '**TOPIC:** How English sounds in sentences, not only in isolated words.
*Recap:* SS1 vowel/consonant contrasts, word stress, rising/falling intonation. SS2 works on connected speech — the main source of listening-test difficulty.

#### Weak forms, linking and clusters
Grammar words often weaken in unstressed position: *to* /tə/, *and* /ən/, *of* /əv/, *a* /ə/, *can* /kən/ (but *can''t* keeps strong vowel — a key listening contrast). **Linking:** final consonant joins next vowel — "an apple" flows as one unit; intrusive/linking /r/ in some accents ("far away") — recognise it, do not force it. **Assimilation** in outline: sounds adjust to neighbours ("ten boys" may approach "tem boys") — for recognition in listening, while careful speech keeps clarity. **Consonant clusters** must not gain an inserted vowel or lose final consonants that carry grammar: *asked* /ɑːskt/, *desks*, *months*; past-tense *-ed* is /t/, /d/ or /ɪd/ by preceding sound (*walked* /t/, *played* /d/, *wanted* /ɪd/) and plural *-s* is /s/, /z/ or /ɪz/ (*cats, dogs, buses*).

#### Sentence stress and intonation
Content words (nouns, main verbs, adjectives, adverbs) carry stress; grammar words usually do not, creating English rhythm. **Emphatic/contrastive stress** shifts meaning: "**I** didn''t take it" (someone else did); "I **didn''t** take it" (denial); "I didn''t **take** it" (perhaps borrowed). Intonation: falling for statements and wh-questions normally; rising for yes/no questions, lists before final item, and polite requests; question tags fall when expecting agreement ("It''s hot, **isn''t it** ↘") and rise when genuinely asking ("You locked it, **didn''t you** ↗?"). In oral objective tests, listen for the stressed syllable and final pitch movement, not only the words.

```text
RHYTHM:  The  CAT  sat  on  the  MAT.   (stressed beats roughly even)
WEAK:    to /tə/   and /ən/   of /əv/   can /kən/  vs can''t (strong)
```

#### Summary points
- Weak forms and linking explain why known words are missed in listening.
- Final -ed/-s sounds carry grammar; clusters keep all consonants.
- Stress placement and tag intonation change meaning.

#### Practice exercises
1. Give -ed sound: hoped, lived, needed. 2. Give -s sound: books, pens, classes. 3. Explain stress difference: "**She** bought the book" vs "She bought the **book**." 4. Tag intonation expecting agreement?
**Answers:** 1. /t/, /d/, /ɪd/. 2. /s/, /z/, /ɪz/. 3. She (not another person); the book (not something else). 4. Falling.'),
(8, 'Unseen literature: poetry, drama and prose analysis', '["8", "Unseen literature: poetry, drama and prose analysis", "Literature"]'::jsonb, '### Week 8 — Unseen literature
- Speaker/persona, imagery, sound devices, dramatic irony/dialogue, characterisation, theme with quoted evidence; PEEL paragraphs.', '**TOPIC:** Analysing a text you have not memorised, with evidence.
*Recap:* SS1 genres/devices. SS2 builds examination paragraphs on unseen extracts; prescribed texts are taught separately from approved editions.

#### Reading an unseen text
Poetry: identify speaker/persona (not automatically poet), situation, tone shift, imagery (visual/auditory/tactile), sound devices (alliteration, assonance, rhyme, rhythm, enjambment), structure (stanza, refrain, volta/turn). Drama: dialogue, stage directions, conflict, dramatic irony (audience knows more than character), soliloquy/aside, character revealed by speech/action. Prose: narrator/point of view, characterisation (direct/indirect), setting as more than backdrop, foreshadowing, symbol vs motif (recurring element). Theme is a statement about life/human experience the text explores ("Ambition isolates"), not a topic word ("ambition") or plot summary.

#### PEEL paragraphs
**Point** (answer the question) → **Evidence** (short quotation) → **Explanation** (how language/device creates effect) → **Link** (back to question/theme). Two or three PEEL paragraphs beat retelling the whole plot. Quote briefly and embed: The speaker calls the gate "locked until nine", suggesting… — then explain. Device-spotting without effect earns little: name device + quote + effect + link.

**Worked mini-analysis — original lines:** "The bell rang over empty desks, / and chalk dust settled like first snow." Imagery of emptiness ("empty desks") and simile ("like first snow") create stillness and loss; the bell, normally signalling activity, now emphasises absence — an ironic contrast suggesting a school community disrupted. Note: point, two short quotes, effect, link.

| Weak answer | Strong answer |
|---|---|
| "There is a simile." | "The simile ''like first snow'' makes the classroom feel cold and abandoned." |
| Retells plot | Selects evidence for the set question |
| "Theme is death" | "The poem suggests grief turns familiar places strange" |

#### Summary points
- Speaker ≠ poet; theme = statement, not topic word.
- PEEL: point, evidence, explanation of effect, link.
- Short embedded quotations; no plot retelling.

#### Practice exercises
Use the worked lines. 1. Identify one sound/image device with effect. 2. State a theme as a full statement. 3. Why is "theme is school" weak? 4. Write one PEEL sentence.
**Answers:** 1. Simile "like first snow" — cold stillness/abandonment. 2. Example: "Loss makes familiar places feel empty and strange." 3. It is a topic, not a statement the text explores. 4. Example: "The ''empty desks'' suggest a community suddenly absent, reinforcing the sense of loss."'),
(9, 'Complex sentences, cohesion and advanced punctuation', '["9", "Complex sentences, cohesion and advanced punctuation", "Lexis and Structure / Writing"]'::jsonb, '### Week 9 — Complex sentences and cohesion
- Noun/relative/adverbial clauses, reduced clauses, parallelism, reference/substitution/lexical cohesion, colon/semicolon/dash/parenthesis.', '**TOPIC:** Building varied, clearly linked sentences that carry complex thought.
*Recap applied at exam depth:* clause types, defining/non-defining relatives and basic punctuation are SS1 recap; genuinely new SS2 load is reduced clauses, parallelism, cohesion, dash/parenthesis and sentence variety.

#### Clause types and reduction
**Noun clauses** act as subject/object/complement: "What she said surprised us"; "I know that he left." **Relative clauses:** defining (essential, no commas, *who/which/that*) vs non-defining (extra information, commas, *who/which*, never *that*): "Students who revise regularly improve" vs "My brother, who lives in Abuja, called." **Adverbial clauses** of time, reason, concession, condition, purpose, result: *although, whereas, so that, in order that, such…that*. Reduced clauses: "Having finished, she left"; "The report written by the committee…" — subject must match the main clause. **Parallelism** in lists/comparisons: "reading, writing and speaking" (not "reading, writing and to speak"). Sentence variety — short sentence for emphasis after longer ones — is a style tool, not random length change.

#### Cohesion and punctuation
Cohesion devices: reference pronouns (*this, it, they* with clear antecedent), substitution (*one, do so*), ellipsis, conjunctions/adverbials (*however, therefore, moreover, in contrast* — used accurately, not sprinkled), lexical chains (synonyms/repetition of key terms). **Semicolon** joins closely related independent clauses or separates complex list items; **colon** introduces explanation/list/quotation after a complete clause; **dash** marks abrupt addition/emphasis (sparingly in formal writing); **parentheses** add removable information; commas set off non-defining clauses and fronted adverbials. Apostrophe: possession (*students'' books*) vs contraction (*it''s* = it is; *its* = possessive, no apostrophe).

```text
CLAUSE MAP
Main clause + [noun clause: what...] / [relative: who/which...]
            + [adverbial: although/because/so that...]
Check: subject match in reduced clauses; commas round non-defining relatives.
```

#### Summary points
- Defining vs non-defining relatives differ in commas and meaning.
- Cohesion is logical linking, not linker-sprinkling.
- Semicolon/colon/dash each have a job; *its* ≠ *it''s*.

#### Practice exercises
1. Punctuate: My sister who lives in Kano is a nurse (extra information). 2. Correct parallelism: She enjoys reading, writing and to draw. 3. Choose its/it''s: The school changed ___ timetable; ___ now shorter. 4. Combine with concession: It rained. The match continued.
**Answers:** 1. My sister, who lives in Kano, is a nurse. 2. …and drawing. 3. its; it''s. 4. Although it rained, the match continued.

### Examination Depth: Common Errors and Extra Drills (Weeks 1–9)
**Week 1 drill — tone words bank.** Precise tone vocabulary earns more than "happy/sad": approving, admiring, sceptical, ironic, indignant, urgent, detached, nostalgic, contemptuous. Match intensity: a mildly critical passage is not "furious". For vocabulary in context, substitute every option and read the whole sentence; distractors are often dictionary synonyms that break collocation or grammar. Summary drill: take any two-paragraph school notice, box the aspect (e.g. "reasons for the change"), number points, delete examples, paraphrase, count sentences. Mark a partner''s summary only for: points within aspect, own words, sentence limit. That three-point marking mirrors examiner priorities and exposes copying quickly.
**Week 2 drill — register rewrite.** Rewrite this informal message as an official request, changing vocabulary, sentence structure and tone: "Hi sir, we really need the hall on Friday cos our rehearsal is messed up without it. Please help us out." Model direction: "Dear Sir, I respectfully request permission to use the school hall on Friday for rehearsal, as our present arrangement has been disrupted." Note full forms, precise verb *request*, reason given politely, no slang. Collocation drill: complete with make/do/take/raise/meet — ___ a decision, ___ research, ___ a question, ___ a deadline, ___ responsibility. Answers: make, do/conduct, raise, meet, take.
**Week 3 drill — reality check.** Before choosing a conditional form ask: is it generally true, possible, unreal now, or unreal past? "If you heat ice, it melts" (zero). "If the bus comes early, we will leave" (first). "If I were principal, I would…" (second, *were* for all persons in formal unreal). "If we had left earlier, we would have arrived" (third). Mixed: "If you had saved, you would not be borrowing now" (past condition, present result). Wish drill: present regret "I wish I understood" vs past regret "I wish I had listened" vs desired change "I wish the rain would stop".
**Week 4 drill — focus choice.** Active/passive is a meaning choice: "The committee approved the budget" (accountability clear) vs "The budget was approved" (result focus, actor backgrounded). In science/report writing passive is conventional ("The mixture was heated"); in argument, active is usually stronger. Reporting drill: convert with pattern change — "I will help you" → He offered to help. "You should rest" → She advised me to rest. "I broke it" → He admitted breaking it. "Shall we go?" → She suggested going/that they go.
**Week 5 drill — paragraph surgery.** Weak paragraph lists points; strong paragraph develops one: topic sentence, explanation, example, link. Take any body paragraph and label T-E-E-L in margin; if example is missing, add observed/school example; if link is missing, add sentence tying back to thesis. Debate drill: prepare 60-second rebuttal to the strongest opposing point only; conceding a minor point first ("It is true that…; however…") sounds confident, not weak.
**Week 6 drill — genre switch.** Same event, three genres: science fair as report to principal (findings/recommendations), magazine article (headline/lead/voices), official letter requesting funds (purpose/action). Writing all three from one set of facts teaches layout/register faster than definitions. Check letter close pairing and subject heading every time; layout marks are usually secured early, so check layout first (teacher practice guidance).
**Week 7 drill — listening traps.** Dictate pairs: can/can''t in sentences ("I can come" weak /kən/ vs "I can''t come" strong vowel + final /t/ often glottalised — listen for vowel strength). Final sounds: "She walked past the desks" — mark /t/ in walked, cluster in desks. Stress drill: say "I didn''t say **she** took it" vs "I didn''t say she **took** it" and explain meaning change. Tag drill: falling tag seeking agreement vs rising tag genuinely asking, with facial/context cues.
**Week 8 drill — device + effect.** Ban device-only answers in class: every device named must complete "…which suggests/creates/emphasises…". Compare two original images for rain: "rain hammered the roof" (violent, auditory) vs "rain stitched the dust" (gentle, visual/tactile). Same weather, opposite mood — diction creates tone. For drama, ask what audience knows that character does not (dramatic irony) and how tension results.
**Week 9 drill — sentence combining.** Combine short sentences three ways: concession ("Although…"), relative clause, reduced clause. "The report was long. It was clear. The committee wrote it." → "Although the report written by the committee was long, it was clear." Check reduced-clause subject match and comma placement. Cohesion drill: replace repeated noun with pronoun/synonym only where antecedent is unambiguous; ambiguous *it/they* loses clarity marks.
**Objective-test strategy (teacher practice guidance).** Eliminate options breaking grammar first, then collocation, then meaning. In lexis items the correct answer often forms a fixed partnership; in structure items identify the trigger (negative adverbial → inversion; suggest → -ing; wish + past). Do not change answers without a reason: do not change answers without a specific reason. Allocate time, attempt every item, return to flagged items only after completing paper.'),
(10, 'Revision and mock practice (original, WAEC/NECO style)', '["10", "Revision and mock practice (original, WAEC/NECO style)", "All strands"]'::jsonb, '### Week 10 — Revision and mock practice
- Objective, comprehension/summary, essay choice, oral discrimination; answers and technique.', '**TOPIC:** Mixed practice under time; no new topic. Attempt before reading answers.

#### Mock A — Objective (choose one)
1. Never ___ such a crowd. A. I had seen B. had I seen C. I have saw D. did I saw
2. She suggested ___ early. A. to leave B. leave C. leaving D. leaves
3. If he ___ harder last year, he would be in SS3 now. A. works B. worked C. had worked D. will work
4. The report ___ by Friday. A. will submit B. will be submitted C. submits D. submitting
5. It is essential that every candidate ___ identification. A. brings B. bring C. brought D. bringing
6. The committee made a ___ after conducting research. A. decision B. decide C. decisive D. deciding
7. Hardly had the lesson begun ___ the bell rang. A. than B. when C. then D. that
8. He had his car ___. A. repair B. repaired C. repairing D. repairs
9. "Treacherous steps" in Week 1 means steps that are A. disloyal B. dangerously slippery C. steep only D. newly built
10. Which tag expects agreement? A. rising B. falling C. level only D. whispered

#### Mock B — Summary and writing
11. In two sentences, summarise the problems in the Week 1 bridge passage. 12. Plan (thesis + three points + concession) a discursive essay: "Regulated phone use is better than a total ban in secondary schools." 13. Write the subject heading and first paragraph of an official letter to a local government chairman requesting repair of a school access road. 14. Oral: give -ed sounds in *stopped, cleaned, visited*.

#### Answers and technique
1 B (inversion). 2 C. 3 C (mixed conditional). 4 B. 5 B (subjunctive). 6 A. 7 B. 8 B (causative). 9 B. 10 B.
11. See Week 1 worked summary — two sentences, problems only. 12. Thesis for regulated use; points: research/communication, self-regulation, emergency contact; concession: distraction, rebutted by rules/storage. 13. Subject e.g. "REQUEST FOR REPAIR OF ACCESS ROAD TO … SCHOOL"; first paragraph states who writes, purpose, road/location. 14. /t/, /d/, /ɪd/.
Technique: objective — test options in sentence; summary — aspect + sentence count; essay — plan 5 minutes, PEEL/TEEL paragraphs, conclusion judgement; oral — listen for weak forms, clusters, stress. Review errors by type (form, collocation, inference, layout) and re-drill that type, not the whole term.

## Appendix: Revision Checklist
Reading: inference with clue, tone with diction, summary aspect/limit/paraphrase. Lexis: collocation, register, connotation, word families. Structure: conditional reality, wish forms, subjunctive base form, inversion triggers, passive focus, causative have/get done, reporting verb patterns, clause types, parallelism, cohesion, punctuation jobs. Writing: rubric verb, plan, TEEL/PEEL paragraphs, concession/rebuttal, genre layout (discursive, speech, report, article, official letter), conclusion judgement. Oral: weak forms, linking, clusters, -ed/-s sounds, word/sentence/emphatic stress, intonation/tags. Literature: speaker/persona, imagery/sound/structure, dramatic irony, characterisation, theme as statement, short embedded evidence. Examination: plan before writing, count summary sentences, test objective options in full sentence, attempt all, review errors by type.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'mathematics', 'Mathematics', 'mathematics', 2, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- Assumes SS1 + SS2 First Term (surds, variation, etc. as school scheme placed them); recap lines only — diagnose first.\n- WAEC/NECO paper structure, calculator rules and topic weightings change; confirm current syllabus. Show working: method marks reward it even if final answer slips.\n- Angles in degrees unless stated; π = 22/7 or 3.142 as question directs; state units.\n- MOA scaffold order; re-check approved NERDC document/textbook before printing. Week 10 revision/mock only.\n- All arithmetic below independently verified; students should verify by substitution/estimation."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Arithmetic and geometric progressions', '["1", "Arithmetic and geometric progressions", "Number/Algebra"]'::jsonb, '### Week 1 — Progressions
- AP nth term/sum; GP nth term/sum, sum to infinity |r|<1; arithmetic/geometric means; word problems.', '**TOPIC:** Sequences with constant difference or constant ratio.
*Recap:* SS1 functions/patterns. A **sequence** is an ordered list; a **series** is its sum.

#### Arithmetic progression (AP)
Constant difference d. nth term: **uₙ = a + (n−1)d**. Sum: **Sₙ = n/2[2a + (n−1)d] = n/2(a + l)** where l = last term. Arithmetic mean of x,y is (x+y)/2, inserted so differences stay equal.
**Worked example:** AP 3,7,11,… a=3, d=4. u₁₀ = 3+9(4)=39. S₁₀ = 10/2(3+39)=5×42=**210**. Check by pairing: (3+39)+(7+35)+… five pairs of 42 = 210. ✓
**Worked example 2:** How many terms of 5,9,13,… sum to 300? Sₙ=n/2[10+(n−1)4]=n/2(4n+6)=n(2n+3)=300 → 2n²+3n−300=0 → (2n+? ) solve: discriminant 9+2400=2409, not a perfect square — so 300 is not an exact partial sum; a well-set question would choose e.g. 275: 2n²+3n−275=0, disc=9+2200=2209=47², n=(−3+47)/4=11. Lesson: check discriminant; reject negative/non-integer n.

#### Geometric progression (GP)
Constant ratio r. **uₙ = arⁿ⁻¹**. **Sₙ = a(rⁿ−1)/(r−1)** (r≠1), or a(1−rⁿ)/(1−r). If |r|<1, sum to infinity **S∞ = a/(1−r)**. Geometric mean of positive x,y is √(xy).
**Worked example:** GP 2,6,18,… a=2,r=3. u₅=2×3⁴=2×81=**162**. S₅=2(3⁵−1)/(3−1)=2(242)/2=**242**. Check: 2+6+18+54+162=242 ✓.
**Worked example 2:** 8,4,2,… r=1/2, S∞=8/(1−½)=**16**. Partial sums approach but never reach 16. Applications: compound growth is GP (amount multiplies each year); simple-interest balances grow as AP. Identify which by asking: same amount added, or same ratio multiplied?

```text
AP:  a, a+d, a+2d, ...        add d each step
GP:  a, ar, ar^2, ...         multiply by r each step
```

#### Summary points
- AP: uₙ=a+(n−1)d; Sₙ=n/2(a+l). GP: uₙ=arⁿ⁻¹; S∞=a/(1−r) only if |r|<1.
- Reject impossible n; verify sums by pairing/adding small cases.

#### Practice exercises
1. AP a=5,d=−2: u₁₂, S₁₂. 2. GP a=3,r=2: u₈,S₈. 3. S∞ for 12,4,4/3,… 4. Insert arithmetic mean between 7 and 19.
**Answers:** 1. u₁₂=5+11(−2)=−17; S₁₂=6(5−17)=−72. 2. u₈=3×128=384; S₈=3(255)/1=765. 3. r=1/3, S∞=12/(2/3)=18. 4. 13.'),
(2, 'Quadratic inequalities, discriminant, sum/product of roots', '["2", "Quadratic inequalities, discriminant, sum/product of roots", "Algebra"]'::jsonb, '### Week 2 — Quadratic inequalities and discriminant
- Factorise/sign chart; b²−4ac nature of roots; sum/product; forming equation from roots.', '**TOPIC:** Beyond solving quadratics (SS1) to where they are positive/negative and what roots must look like.
*Recap:* Factorisation, quadratic formula, parabola shape.

#### Inequalities
Solve x²−5x+6<0. Factorise (x−2)(x−3)<0. Roots 2,3; parabola opens upward, negative **between** roots: **2<x<3**. x²−5x+6>0 gives x<2 or x>3 (outside). Sign chart method generalises when factorisation is not obvious; never divide an inequality by a negative without reversing sign, and never "cancel" a variable factor that could be negative/zero.
```text
y=x^2-5x+6:   + + + | - - - | + + +
                    2       3        negative between roots
```

#### Discriminant and roots
For ax²+bx+c=0, **Δ=b²−4ac**: Δ>0 two distinct real roots; Δ=0 equal/repeated root; Δ<0 no real roots. Example 2x²+5x+3: Δ=25−24=1>0, roots =(−5±1)/4 = −1, −3/2. Check product (−1)(−3/2)=3/2=c/a ✓, sum −5/2=−b/a ✓.
**Sum of roots α+β=−b/a; product αβ=c/a.** Form equation with roots α,β: x²−(α+β)x+αβ=0. Roots 3 and −4 → sum −1, product −12 → **x²+x−12=0**. Given one root, use sum/product to find the other without full solving: x²−7x+k=0 with root 2 → other root 5 (sum 7), k=10.

#### Summary points
- Upward parabola: negative between roots, positive outside (reverse if a<0 — multiply by −1 carefully).
- Δ decides root nature; sum/product check and construct equations.

#### Practice exercises
1. Solve x²−3x−10≥0. 2. Nature of roots of x²+4x+4=0; x²+2x+5=0. 3. Equation with roots 2/3 and −5. 4. x²+px+12=0 has root 3; find p and other root.
**Answers:** 1. (x−5)(x+2)≥0 → x≤−2 or x≥5. 2. Δ=0 equal root −2; Δ=4−20<0 no real roots. 3. Sum=−13/3, product=−10/3 → 3x²+13x−10=0. 4. Other root 4 (product 12), sum 7=−p → p=−7.'),
(3, 'Polynomials: factor and remainder theorems', '["3", "Polynomials: factor and remainder theorems", "Algebra"]'::jsonb, '### Week 3 — Polynomials
- Degree/coefficients; remainder theorem; factor theorem; factorising cubics; roots.', '**TOPIC:** Dividing polynomials and finding roots of cubics.
*Recap:* SS1 quadratic factorisation is polynomial factorisation of degree 2.

#### Definitions and theorems
Polynomial in x: terms aₙxⁿ+…+a₀, degree = highest power with non-zero coefficient. **Remainder theorem:** remainder on dividing f(x) by (x−a) is f(a). **Factor theorem:** (x−a) is a factor iff f(a)=0. Division by (ax−b): remainder f(b/a).
**Worked example:** f(x)=x³−2x²−5x+6. Try factors of 6: f(1)=1−2−5+6=0 → (x−1) factor. Divide: x³−2x²−5x+6=(x−1)(x²−x−6)=(x−1)(x−3)(x+2). Roots **1,3,−2**. Check sum of roots=2 = −(coefficient of x²)=2 ✓; product=1×3×(−2)=−6 = −constant for cubic x³+… ✓.
**Worked example 2:** Remainder when 2x³+3x²−x+5 is divided by (x+2): f(−2)=2(−8)+3(4)−(−2)+5=−16+12+2+5=**3**. No long division needed. If remainder is 0, factor theorem applies — the two theorems are one idea.

```text
f(a)=0  <=>  (x-a) is a factor  <=>  x=a is a root
Try a = factors of constant term / factors of leading coefficient.
```

#### Summary points
- Evaluate f(a) before dividing; factor cubic → quadratic → linear factors.
- Verify with root sum/product or expansion.

#### Practice exercises
1. Factorise x³−6x²+11x−6. 2. Remainder of x⁴−3x+7 ÷ (x−2). 3. Given (x+1) factor of x³+ax²−4x+4, find a. 4. Solve x³−4x=0.
**Answers:** 1. f(1)=0; =(x−1)(x²−5x+6)=(x−1)(x−2)(x−3). 2. f(2)=16−6+7=17. 3. f(−1)=−1+a+4+4=0 → a=−7. 4. x(x−2)(x+2)=0 → x=0,2,−2.'),
(4, 'Matrices and determinants', '["4", "Matrices and determinants", "Algebra"]'::jsonb, '### Week 4 — Matrices
- Order, addition, scalar, multiplication; 2×2 determinant/inverse; solving simultaneous equations; singular matrix.', '**TOPIC:** Arrays of numbers with their own arithmetic; a compact way to solve simultaneous equations.
*Recap:* SS1 simultaneous equations by elimination/substitution — matrices package the same information.

#### Operations
Order = rows×columns. Add/subtract only same order, elementwise. Scalar multiply every element. Multiply AB only if columns of A = rows of B; result order = rows of A × columns of B; generally AB≠BA.
**Worked example:** A=[[2,1],[3,4]], B=[[1,0],[2,5]]. AB row1: [2(1)+1(2), 2(0)+1(5)]=[4,5]; row2: [3(1)+4(2),3(0)+4(5)]=[11,20]. BA=[[2,1],[19,22]]≠AB ✓ (order matters).
**Determinant** of [[a,b],[c,d]] is ad−bc. A: det=8−3=5. **Inverse** A⁻¹=1/(ad−bc) [[d,−b],[−c,a]] if det≠0; det=0 → singular, no inverse. A⁻¹=(1/5)[[4,−1],[−3,2]]. Check AA⁻¹=I: row1 [ (8−3)/5, (−2+2)/5 ]=[1,0] ✓.
**Solving:** 3x+2y=13, x+4y=11. Matrix M=[[3,2],[1,4]], det=12−2=10, M⁻¹=(1/10)[[4,−2],[−1,3]]. [x,y]ᵀ=M⁻¹[13,11]ᵀ=(1/10)[52−22, −13+33]=(1/10)[30,20]=**x=3,y=2**. Check: 9+4=13 ✓, 3+8=11 ✓. Identity matrix I acts as 1; zero matrix as 0 for addition.

```text
[[a,b],[c,d]]  det = ad-bc
inverse = 1/det [[d,-b],[-c,a]]     (swap a,d; negate b,c)
```

#### Summary points
- Check orders before operating; AB≠BA generally.
- det=0 → singular, no inverse, simultaneous system has no unique solution.

#### Practice exercises
1. Det/inverse of [[5,2],[3,1]]. 2. Solve 2x+y=7, x−y=2 by matrix. 3. If A is 2×3 and B is 3×4, order of AB? BA? 4. Is [[2,4],[1,2]] singular?
**Answers:** 1. det=5−6=−1; inverse=−1[[1,−2],[−3,5]]=[[−1,2],[3,−5]]. 2. det=−3; x=3,y=1 (check 6+1=7,3−1=2). 3. AB 2×4; BA undefined (4≠2 inner). 4. det=4−4=0, singular.'),
(5, 'Vectors in the plane', '["5", "Vectors in the plane", "Geometry"]'::jsonb, '### Week 5 — Vectors
- Column vectors, magnitude, unit vector, addition/subtraction, scalar multiple, position vectors, parallel/collinear, midpoint.', '**TOPIC:** Quantities with magnitude and direction — displacement, velocity, force.
*Recap:* SS1 coordinate geometry: vectors are directed displacements between points.

#### Components and magnitude
Vector **a**=(3,4) as column: 3 right, 4 up. Magnitude |**a**|=√(3²+4²)=**5**. Unit vector in direction of a: â=**a**/|**a**|=(3/5,4/5), magnitude √(9/25+16/25)=1 ✓. Add/subtract componentwise (parallelogram/triangle law geometrically); scalar multiple k**a** scales length, reverses direction if k<0. **Position vector** of point P is **p**=OP from origin; displacement AB=**b**−**a**. Midpoint of AB: (**a**+**b**)/2. Vectors parallel iff one is scalar multiple of other; points A,B,C collinear iff AB is scalar multiple of AC (and share a point).
**Worked example:** A(1,2), B(4,6). AB=(3,4), |AB|=5. Midpoint ((1+4)/2,(2+6)/2)=(2.5,4). Point dividing AB in ratio 2:1 from A: A+(2/3)AB=(1+2,2+8/3)=(3,14/3). Check distances along line ratio by construction.
**Worked example 2:** **a**=(2,−1), **b**=(−1,3). 2**a**+**b**=(4−1,−2+3)=(3,1), magnitude √10≈3.16. Are **a** and (4,−2) parallel? (4,−2)=2**a**, yes, same direction.

```text
        B(4,6)
       /|
      / | 4
     /  |
A(1,2)--+      AB=(3,4), |AB|=5 (3-4-5 triangle)
   3
```

#### Summary points
- AB = b − a; magnitude by Pythagoras; unit vector = a/|a|.
- Parallel = scalar multiple; midpoint = average of position vectors.

#### Practice exercises
1. **a**=(−6,8): magnitude, unit vector. 2. A(2,−1),B(6,3): AB, midpoint. 3. **a**=(1,2),**b**=(3,−1): 3**a**−**b**. 4. Are (2,6) and (−1,−3) parallel? Direction?
**Answers:** 1. 10; (−3/5,4/5). 2. (4,4); (4,1). 3. (0,7). 4. Yes, (−1,−3)=−½(2,6), opposite direction.'),
(6, 'Circle geometry', '["6", "Circle geometry", "Geometry"]'::jsonb, '### Week 6 — Circle geometry
- Angle at centre/circumference, same segment, semicircle, cyclic quadrilateral, tangent-radius, alternate segment, intersecting chords (outline).', '**TOPIC:** Angle theorems that turn circle diagrams into solvable puzzles.
*Recap:* SS1 mensuration used arcs/sectors; SS2 uses angles. Always state the theorem as reason.

#### Core theorems
1. **Angle at centre = twice angle at circumference** on same chord/arc.
2. **Angles in same segment are equal** (same chord, same side).
3. **Angle in a semicircle is a right angle** (diameter as chord).
4. **Cyclic quadrilateral:** opposite angles sum to 180°; exterior angle = interior opposite.
5. **Tangent ⊥ radius** at point of contact; two tangents from one external point are equal in length.
6. **Alternate segment theorem:** angle between tangent and chord = angle in alternate segment.
7. **Intersecting chords** (outline): products of segments equal, AP·PB=CP·DP; perpendicular from centre bisects chord.

```text
          A
       .  |  .
     .    O----B     O centre; angle AOB = 2 x angle ACB
      .  /       (C on circumference, same arc AB)
        C
Tangent at T: OT perpendicular to tangent line at T.
```

**Worked example:** O centre, angle AOB=110°, C on major arc. Angle ACB=55° (centre twice circumference). Reflex angle AOB=250°, angle on minor arc=125°. Note 55+125=180 — cyclic quadrilateral check ✓.
**Worked example 2:** PQ is diameter, R on circle, angle PQR=35°. Angle PRQ=90° (semicircle), so angle QPR=180−90−35=55°. **Worked example 3:** Cyclic quadrilateral ABCD, A=95°, B=80° → C=85°, D=100° (opposite sum 180; total 360 ✓). Tangent: OT radius to tangent at T, angle between OT and tangent=90°; if angle between tangent and chord TA is 40°, angle in alternate segment=40°.

#### Summary points
- Name theorem for every angle step; mark centre, diameter, tangent points first.
- Reflex centre angle pairs with minor-arc angle — choose correct arc.

#### Practice exercises
1. Centre angle 140°, find circumference angle on major arc and on minor arc. 2. Cyclic quad angles 3x, 90°, x+20°, 90° in order — find x and all angles. 3. Diameter AB, C on circle, angle CAB=28°, find CBA. 4. Tangent at T, chord TS, angle tangent–TS=65°; angle in alternate segment?
**Answers:** 1. 70°; reflex 220°/2=110° (70+110=180 ✓). 2. Opposite: 3x+(x+20)=180 → x=40; angles 120°,90°,60°,90° (opposite pairs 180°/180° ✓). 3. Angle ACB=90°, CBA=62°. 4. 65°.'),
(7, 'Trigonometric identities, equations and bearings', '["7", "Trigonometric identities, equations and bearings", "Trigonometry"]'::jsonb, '### Week 7 — Trigonometry II
- Identities sin²+cos², tan; equations 0–360°; bearings, three-figure, back bearing; applications.', '**TOPIC:** From SS1 sine/cosine rules to identities, solving for angles, and navigation.
*Recap:* sin/cos/tan ratios, exact values at 30/45/60°.

#### Identities and equations
**sin²θ+cos²θ=1; tanθ=sinθ/cosθ.** Extension outline only: secθ=1/cosθ, cosecθ=1/sinθ, cotθ=1/tanθ, and 1+tan²θ=sec²θ. Prove by converting to sin/cos: tanθ·cosθ=sinθ. Solve equations on 0°≤θ≤360° using CAST/sign by quadrant or symmetry: sinθ=½ → θ=30° or 150°; cosθ=−½ → 120° or 240°; tanθ=1 → 45° or 225°. Quadratic in trig function: 2sin²θ−sinθ−1=0 → (2sinθ+1)(sinθ−1)=0 → sinθ=1 (θ=90°) or sinθ=−½ (θ=210°,330°). Reject values outside [−1,1] for sin/cos.
```text
CAST:  S | A     All positive in Q1; Sin Q2; Tan Q3; Cos Q4
       --+--     sin+ : 30,150   cos- : 120,240   tan+ : 45,225
       T | C
```

#### Bearings
**Bearing** = clockwise angle from north, three figures (045°, 180°, 270°). Back bearing = bearing ±180° (keep in 000–360). Bearing of B from A is 070° → bearing of A from B is 250°. Draw north lines at each point; alternate angles between parallel north lines solve most problems.
**Worked example:** Ship sails 10 km on bearing 060°, then 10 km on bearing 150°. Angle between legs: direction change 90°, so displacement is hypotenuse of right isosceles triangle: √(10²+10²)=√200≈**14.14 km**. Bearing of final position: first leg 60° from north, resultant bisects angle between legs'' directions in this equal-leg case: 060+45=**105°**. Check components: leg1 (E:10sin60=8.66, N:10cos60=5); leg2 (E:10sin150=5, N:10cos150=−8.66); total E=13.66,N=−3.66; magnitude √(186.6+13.4)=√200 ✓; bearing=atan2(E,N) in bearing convention = 105° ✓ (south of east, between 090 and 180).

#### Summary points
- Identities: convert to sin/cos; equations: find all angles in range via CAST.
- Bearings: from north, clockwise, three figures; draw north lines.

#### Practice exercises
1. Solve cosθ=√3/2, 0–360°. 2. Solve 2cos²θ−cosθ=0. 3. Back bearing of 315°; bearing halfway between north and east. 4. Prove (1−sin²θ)/cosθ=cosθ.
**Answers:** 1. 30°,330°. 2. cosθ(2cosθ−1)=0 → θ=90°,270° or cosθ=½ → 60°,300°; four solutions. 3. 135°; 045°. 4. LHS=cos²θ/cosθ=cosθ (cosθ≠0).'),
(8, 'Statistics: dispersion and correlation (scatter)', '["8", "Statistics: dispersion and correlation (scatter)", "Statistics"]'::jsonb, '### Week 8 — Dispersion and correlation
- Range, quartiles/IQR, variance/standard deviation (population/sample distinction), scatter diagrams, correlation direction/strength, line of best fit by eye.', '**TOPIC:** SS1 found centres (mean/median/mode, grouped data); SS2 measures spread and relationship.
*Recap:* Averages hide spread: sets 10,10,10 and 0,10,20 share mean 10 but differ completely.

#### Spread measures
**Range**=max−min (sensitive to outliers). **Quartiles:** Q1 lower, Q2 median, Q3 upper; **IQR=Q3−Q1** (middle 50%, robust). **Variance** = mean of squared deviations from mean; **standard deviation (SD)** = √variance, in original units.
**Worked example:** Data 6,8,10,12,14. Mean=50/5=10. Deviations −4,−2,0,2,4; squares 16,4,0,4,16 sum=40. Population variance=40/5=8, **SD=√8≈2.83**. Sample variance divides by n−1: 40/4=10, sample SD≈3.16. State which is used; WAEC school questions usually use population form unless stated — follow question wording. Range=8; Q1=7,Q3=13 (median-of-halves excluding median: lower half {6,8}, upper {12,14}), IQR=6. Methods for quartiles vary by textbook for small sets (inclusive hinges give Q1=8,Q3=12,IQR=4) — state method, accept consistent alternatives.
Grouped SD (outline): use class midpoints, variance=Σf(x−x̄)²/Σf. Keep table columns x, f, fx, (x−x̄)², f(x−x̄)² and check Σf.

#### Scatter and correlation
Plot paired data; **positive correlation** rises to right, **negative** falls, **zero** no pattern; strength by closeness to a line. Correlation ≠ causation: ice-cream sales and drowning both rise in hot weather; heat is confounder. Line of best fit by eye passes through mean point (x̄,ȳ), balances points above/below; use only within data range (extrapolation risky). Pearson coefficient r (−1 to 1) may be named for interpretation where syllabus requires; calculation only if school scheme includes it — flag before teaching formula.

```text
Positive:  . . *        Negative: * . .       Zero:  . * .
           . * .                  . * .              * . *
           * . .                  . . *              . * .
```

#### Summary points
- Report centre + spread together; IQR robust, range fragile.
- SD in original units; state population vs sample divisor.
- Correlation describes association, never proves cause.

#### Practice exercises
1. Data 2,4,4,6,9: mean, range, population SD. 2. Which is more consistent: SD 1.2 or SD 4.5, same mean/units? 3. Scatter of study hours vs score rising tightly: correlation? 4. Why not extrapolate best-fit line far beyond data?
**Answers:** 1. Mean=25/5=5; range=7; deviations −3,−1,−1,1,4 squares 9,1,1,1,16 sum28, var=5.6, SD≈2.37. 2. SD 1.2 (less spread). 3. Strong positive. 4. Relationship may change outside observed range.'),
(9, 'Probability: combined and conditional events', '["9", "Probability: combined and conditional events", "Probability"]'::jsonb, '### Week 9 — Combined probability
- Tree diagrams, with/without replacement, mutually exclusive/independent, conditional probability, complement.', '**TOPIC:** SS1 single events/sets stepped up to sequences and given information.
*Recap:* P(event)=favourable/total for equally likely outcomes; P(not A)=1−P(A).

#### Rules
**Mutually exclusive** (cannot both happen): P(A or B)=P(A)+P(B). **Independent** (one does not affect other): P(A and B)=P(A)×P(B). General addition: P(A or B)=P(A)+P(B)−P(A and B). **Conditional:** P(A|B)=P(A and B)/P(B) — restrict sample space to B.
**Worked example:** Bag 4 red, 6 blue. Two drawn **without replacement**: P(both red)=4/10×3/9=12/90=**2/15≈0.133**. P(at least one red)=1−P(both blue)=1−(6/10×5/9)=1−30/90=**2/3**. Check by cases: RR 12/90 + RB 24/90 + BR 24/90=60/90=2/3 ✓. With replacement both red=(4/10)²=0.16 — replacement raises it, as red proportion is restored.
**Worked example 2:** Two fair dice, given sum is even, P(sum=8)? Even sums: 18 of 36 outcomes. Sum 8 outcomes: (2,6),(3,5),(4,4),(5,3),(6,2)=5, all even. P=5/18. Conditional probability shrinks denominator from 36 to 18.
Tree diagrams: branches multiply along a path, paths add. Expected frequency = probability × trials (expectation, not guarantee).

```text
Bag 4R 6B, no replacement:
        /-- R 3/9  -> RR 12/90
-- R 4/10
        \-- B 6/9  -> RB 24/90
        /-- R 4/9  -> BR 24/90
-- B 6/10
        \-- B 5/9  -> BB 30/90     total 90/90 = 1 check
```

#### Summary points
- "Or" adds (subtract overlap), "and" multiplies; without replacement changes fractions.
- Conditional = restrict sample space; complement simplifies "at least one".

#### Practice exercises
1. Coin tossed 3 times: P(all heads); P(at least one tail). 2. Bag 3 green 5 yellow, two without replacement P(both green). 3. P(A)=0.4,P(B)=0.5,P(A and B)=0.2: P(A or B), P(A|B). 4. Expected sixes in 120 die rolls?
**Answers:** 1. 1/8; 7/8. 2. 3/8×2/7=6/56=3/28. 3. 0.7; 0.2/0.5=0.4 (=P(A), so independent). 4. 120×1/6=20 expected.

### Examination Depth: Extra Worked Problems (Weeks 1–9)
**Week 1 extra.** Savings: ₦5,000 first month, increasing ₦500 monthly (AP). Month 12 deposit = 5000+11(500)=₦10,500. Total year = 12/2(5000+10500)=6×15500=₦93,000. Investment growing 10% yearly (GP): ₦100,000 becomes 100000×1.1³ after 3 years = 100000×1.331=₦133,100. Contrast: AP adds fixed amount, GP multiplies fixed ratio — compound interest is GP, simple interest balance is AP. Geometric mean between 4 and 25 is √(100)=10; sequence 4,10,25 ratio 2.5 check: 4×2.5=10, 10×2.5=25 ✓.
**Week 2 extra.** Find k so x²−6x+k=0 has equal roots: Δ=36−4k=0 → k=9, root x=3 (double). Roots α,β of 2x²−7x+3=0: sum=7/2, product=3/2; α²+β²=(α+β)²−2αβ=49/4−3=37/4=9.25. Inequality with negative leading coefficient: −x²+4x−3>0 → multiply −1 reversing: x²−4x+3<0 → (x−1)(x−3)<0 → 1<x<3. Always normalise sign deliberately and state reversal.
**Week 3 extra.** f(x)=x³+2x²−5x−6: f(−1)=−1+2+5−6=0 → (x+1) factor; divide → x²+x−6=(x+3)(x−2); roots −1,−3,2. Sum roots −2 = −coefficient x² ✓. Remainder on division by (2x−1): f(1/2) — substitute fraction carefully with common denominator. If remainder asked and f(a)=0, state factor theorem as bonus conclusion.
**Week 4 extra.** Transformation outline: matrix [[2,0],[0,3]] stretches x by 2, y by 3; point (1,4)→(2,12). Determinant 6 = area scale factor. Reflection in x-axis [[1,0],[0,−1]], det −1 (orientation reverses). Solve check habit: substitute x,y into both original equations; matrix method errors usually inverse sign (swap a,d; negate b,c) or multiplication order.
**Week 5 extra.** Prove midpoint theorem with vectors: triangle OAB, M midpoint OA, N midpoint OB. MN = ON−OM = b/2−a/2 = (b−a)/2 = AB/2. Hence MN parallel AB and half length. Section formula: point dividing AB ratio m:n from A is (nA+mB)/(m+n) in position vectors — check weights reverse (closer to A when m small). Collinearity proof needs scalar multiple plus common point; parallel alone does not prove collinear.
**Week 6 extra.** Alternate segment + tangent: tangent at T, chord TA, angle between tangent and TA=55°, angle in alternate segment=55°; if that angle subtends arc TA, centre angle on same arc=110°. Intersecting chords: AP=4,PB=6,CP=3 → DP from 4×6=3×DP → DP=8. Perpendicular from centre to chord length 12 bisects it: half=6; radius 10 → distance from centre √(100−36)=8 (6-8-10 triangle).
**Week 7 extra.** Height/bearing combined: observer sees top of mast angle elevation 30° from 40 m: height=40tan30=40/√3≈23.1 m (add eye height if given). Solve sinθ=cosθ on 0–360: tanθ=1 → 45°,225°. Identity: (sinθ+cosθ)²+(sinθ−cosθ)²=2 — expand, cross terms cancel, use sin²+cos²=1 twice. Bearings: draw north at start and turning point; alternate angles between parallel north lines are equal — most bearing marks are diagram marks.
**Week 8 extra.** Compare consistency: Class A mean 60 SD 5, Class B mean 60 SD 12 → A more consistent, B wider spread; same mean hides difference. Coefficient of variation outline SD/mean×100% compares spread across different means/units: A 5/60=8.3%, B 12/60=20%. Outlier effect: adding 200 to data near 50 raises mean/range/SD sharply, median/IQR barely — choose robust measures and justify.
**Week 9 extra.** Three coins: P(exactly two heads)=3/8 (HHT,HTH,THH of 8). Two dice P(sum≥10): outcomes (4,6),(5,5),(6,4),(5,6),(6,5),(6,6)=6/36=1/6. Conditional with table: restrict to given row/column first, then favourable/restricted total. Independence test: P(A and B)=P(A)P(B) exactly (within rounding) — do not assume independence from story wording alone.
**General examination method.** Read command words: find/solve/prove/show (show needs derivation, answer given), hence (use previous result). Estimate magnitude, keep fractions exact until final step, state units/reasons, verify by substitution/total=1/opposite angles. Objective: eliminate impossible signs/magnitudes first. Structured: method marks accumulate — never leave blank, write formula and substitution even if arithmetic stalls.'),
(10, 'Revision and mock practice (original, WAEC/NECO style)', '["10", "Revision and mock practice (original, WAEC/NECO style)", "All"]'::jsonb, '### Week 10 — Revision and mock
- Mixed objective + structured questions with answers.', '**TOPIC:** Mixed practice; attempt before answers. Show working. Mock A is a shortened four-option (A–D) practice; WAEC/NECO objective papers commonly use five options (A–E) — verify current format.

#### Mock A — Objective
1. AP 4,9,14,… u₁₅ = A.69 B.74 C.79 D.64
2. GP sum to infinity 9,3,1,… = A.12 B.13.5 C.18 D.27
3. x²−6x+8<0 gives A.x<2 B.2<x<4 C.x>4 D.−4<x<−2
4. Discriminant of 3x²−5x+2 is A.1 B.−1 C.25 D.49
5. Remainder of x³+2x−5 ÷ (x−1) is A.−2 B.0 C.2 D.−8
6. det [[4,3],[2,5]] = A.26 B.14 C.−14 D.7
7. |(−5,12)| = A.7 B.13 C.17 D.√119
8. Centre angle 96°, major-arc circumference angle = A.192° B.48° C.84° D.96°
9. sinθ=−½, 0–360°: A.30,150 B.210,330 C.150,210 D.330 only
10. Back bearing of 040° is A.140° B.220° C.320° D.400°

#### Mock B — Structured
11. Solve by matrix: 4x+3y=18, 2x−y=4. 12. Factorise x³−7x+6. 13. Data 3,5,7,7,8: mean, population SD. 14. Bag 5 red 3 blue, two without replacement: P(different colours). 15. A(0,0),B(6,8): midpoint, |AB|, unit vector along AB.

#### Answers
1 B: 4+14(5)=74. 2 B: r=1/3, 9/(2/3)=13.5. 3 B: (x−2)(x−4)<0. 4 A: 25−24=1. 5 A: f(1)=1+2−5=−2. 6 B: 20−6=14. 7 B: √(25+144)=13. 8 B: 96/2. 9 B. 10 B: 40+180.
11. det=−4−6=−10; inverse=(−1/10)[[−1,−3],[−2,4]]; x=(−1/10)(−18−12)=3, y=(−1/10)(−36+16)=2. Check 12+6=18,6−2=4 ✓.
12. f(1)=0 → (x−1)(x²+x−6)=(x−1)(x+3)(x−2).
13. Mean=30/5=6; dev −3,−1,1,1,2 squares 9,1,1,1,4 sum16 var3.2 SD≈1.79.
14. RB+BR=5/8×3/7+3/8×5/7=30/56=15/28≈0.536.
15. Midpoint (3,4); |AB|=10; unit (3/5,4/5).
Technique: estimate before calculating, verify by substitution/pairing/total-probability=1, state theorem/reason in geometry, reject impossible roots/n.

## Appendix: Formula and Method Summary
AP: uₙ=a+(n−1)d; Sₙ=n/2[2a+(n−1)d]=n/2(a+l). GP: uₙ=arⁿ⁻¹; Sₙ=a(rⁿ−1)/(r−1), r≠1; S∞=a/(1−r), |r|<1. Quadratic ax²+bx+c=0: x=[−b±√(b²−4ac)]/(2a); Δ=b²−4ac; α+β=−b/a; αβ=c/a; equation x²−(α+β)x+αβ=0. Polynomial: remainder on ÷(x−a) is f(a); (x−a) factor iff f(a)=0. Matrix [[a,b],[c,d]]: det=ad−bc; inverse=1/det[[d,−b],[−c,a]]. Vector (x,y): magnitude √(x²+y²); unit vector divide by magnitude; AB=b−a; midpoint (a+b)/2. Circle: centre angle twice circumference; same segment equal; semicircle 90°; cyclic opposite 180°; tangent⊥radius; alternate segment. Trigonometry: sin²θ+cos²θ=1; tanθ=sinθ/cosθ; bearings clockwise from north, three figures, back bearing ±180°. Statistics: mean Σx/n; variance mean squared deviation; SD √variance; IQR Q3−Q1. Probability: complement 1−P; mutually exclusive add; independent multiply; conditional P(A|B)=P(A∩B)/P(B); tree paths multiply, outcomes add.
Method checklist: identify type, write formula, substitute carefully with signs/brackets, calculate stepwise, verify (substitution, pairing, total probability, angle sum, magnitude estimate), state answer with unit/reason. Common errors: AP n vs n−1, GP exponent n−1, inequality sign reversal, discriminant sign, matrix inverse signs/order, vector AB direction, reflex circle angle, trig solutions missing quadrants, bearing from east instead of north, SD forgetting square root, probability without replacement not updating denominator. Revision plan: one mixed set, mark by error type, re-drill weakest type, timed mock, review answers only after attempt.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'digital-technology', 'Digital Technology', 'digital-literacy', 3, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- Practical work assumes school lab/shared devices; every practical has an unplugged/paper equivalent — no learner needs a personal device or paid software. Python-like pseudocode is illustrative; school may teach another approved language — concepts transfer.\n- WAEC/NECO Computer Studies paper/practical format and permitted software change; confirm current syllabus before printing format as fact.\n- Security content is defensive/educational only: no instructions facilitating unauthorised access. Nigerian law references (Cybercrimes Act, Nigeria Data Protection Act 2023) in outline — verify current text before teaching detail.\n- Units: storage sizes use binary units (KiB/MiB = 1024) in notes; bandwidth uses decimal Mbps (1 MB = 8 Mb in Week 7 calculation). Examination questions must state the convention expected.\n- AI/emerging-tech claims date quickly; teach concepts and evaluation, verify product facts live. MOA scaffold; re-check approved NERDC document. Week 10 revision/mock only."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Data representation II: binary arithmetic, encoding, compression', '["1", "Data representation II: binary arithmetic, encoding, compression", "Data"]'::jsonb, '### Week 1 — Data representation II
- Binary addition/overflow, two''s complement outline, ASCII/Unicode, image/sound sampling, lossless/lossy compression, file size calculation.', '**TOPIC:** How computers calculate and store text, images and sound as bits.
*Recap:* SS1 binary/denary/hex conversion. SS2 calculates with binary and sizes real files.

#### Binary addition and overflow
Add columnwise: 0+0=0, 0+1=1, 1+1=10 (write 0 carry 1), 1+1+1=11. Example 1101₂+1011₂ (13+11): columns give 11000₂=24 ✓ (16+8). **Overflow:** result too large for fixed bits — 1111₂+0001₂ in 4 bits = 0000 with carry out; the true 16 needs 5 bits. Two''s complement (outline) represents negatives: invert bits and add 1; in 8 bits, −5 = 11111011₂. Check: 5+−5: 00000101+11111011=1 00000000 → discard carry → 0 ✓.
```text
  1101   (13)
+ 1011   (11)
------
 11000   (24)
```

#### Encoding and media size
**ASCII** uses 7 bits (128 characters, English letters/digits/punctuation); **Unicode** (e.g. UTF-8 encoding) covers world scripts including Yoruba/Hausa/Igbo diacritics — essential for Nigerian languages. Image file size = width×height×colour depth (bits): 100×100 image at 24-bit colour = 240,000 bits = 30,000 bytes ≈ 29.3 KiB. Sound size = sample rate×bit depth×channels×seconds: CD audio 44,100×16×2×60 bits/min = 84,672,000 bits = 10,584,000 bytes ≈ 10.1 MiB per minute. Higher resolution/sample rate = quality ↑, size ↑.
**Compression:** lossless (ZIP/PNG/FLAC) restores exact original — required for text/programs; lossy (JPEG/MP3) discards detail human senses notice least — smaller, never exact. Run-length encoding outline: AAAABBB → 4A3B.

#### Summary points
- Overflow is a fixed-width limit, not a computer "mistake".
- Unicode enables Nigerian-language text; ASCII cannot.
- Calculate size in bits, convert ÷8 to bytes; state units.

#### Practice exercises
1. Add 1010₂+0111₂, check in denary. 2. 8-bit overflow example: 11111111₂+1. 3. Size of 200×100 image, 8-bit colour, in bytes. 4. Lossless or lossy for: program file, photo for website?
**Answers:** 1. 10001₂=17 (10+7 ✓). 2. 1 00000000 — needs 9 bits; in 8 bits wraps to 0 with carry. 3. 200×100×8=160,000 bits=20,000 bytes. 4. Lossless; lossy acceptable.'),
(2, 'Computer architecture: CPU cycle, registers, cache, buses', '["2", "Computer architecture: CPU cycle, registers, cache, buses", "Hardware"]'::jsonb, '### Week 2 — Architecture
- Fetch-decode-execute, ALU/control unit/registers, cache/RAM/ROM/storage hierarchy, buses, clock/cores, performance factors.', '**TOPIC:** What happens inside the processor billions of times per second.
*Recap:* SS1 CPU/memory/storage identification. SS2 traces execution.

#### Fetch–decode–execute
Program instructions and data live in RAM. **Program counter (PC)** holds address of next instruction; **memory address register (MAR)** holds address being accessed; **memory data register (MDR)** holds data/instruction transferred; **current instruction register (CIR)** holds instruction being decoded; **accumulator (ACC)** holds ALU results. Cycle: fetch instruction from RAM address in PC → increment PC → decode in control unit → execute in ALU / memory / I/O → repeat. Clock speed (GHz = billions of cycles/sec), cores (parallel processors), cache size and RAM capacity all affect performance; a fast CPU starved by little RAM still swaps to slow storage.
```text
 RAM --instruction--> [PC -> MAR -> MDR -> CIR] --decode--> Control Unit
  ^                                                            |
  |______________ data / result (ACC, ALU) <___________________|
        FETCH -> DECODE -> EXECUTE -> repeat
```

#### Memory hierarchy and buses
Speed falls and capacity rises down the hierarchy: registers > cache (L1/L2/L3, SRAM) > RAM (DRAM, volatile) > SSD/HDD storage (non-volatile) > cloud/backup as off-site/archival tier (recurring cost, not simply cheaper per byte). **Cache** stores frequently used data near CPU; cache hit avoids RAM wait. ROM/firmware holds boot instructions. **Buses:** address bus (where), data bus (what), control bus (read/write signals). Von Neumann architecture: instructions and data share memory — flexible, but creates a bottleneck the cache eases. Embedded systems (washing machine, POS terminal, traffic light) have dedicated processors with fixed tasks.

#### Summary points
- PC/MAR/MDR/CIR/ACC each have one job; learn by tracing, not listing.
- Performance = CPU + cache + RAM + storage together, not GHz alone.

#### Practice exercises
1. Order: decode, fetch, execute; which register increments? 2. Why does more RAM speed a slow computer? 3. Volatile: RAM or SSD? Consequence for unsaved work? 4. Name three embedded systems.
**Answers:** 1. Fetch→decode→execute; PC. 2. Less swapping to slow storage; more programs/data held ready. 3. RAM volatile; unsaved work lost on power cut. 4. E.g. microwave controller, POS terminal, smart TV.'),
(3, 'Operating systems II: processes, memory, files, utilities', '["3", "Operating systems II: processes, memory, files, utilities", "Software"]'::jsonb, '### Week 3 — Operating systems II
- Process states/scheduling outline, memory management/virtual memory, file systems/paths/permissions, utilities, open-source vs proprietary.', '**TOPIC:** The manager software that shares hardware fairly and safely.
*Recap:* SS1 OS functions/applications. SS2 looks inside management.

#### Processes and memory
A **process** is a running program with its own memory/state; states: ready → running → waiting (for I/O) → terminated. Scheduler switches CPU rapidly between processes (multitasking illusion on one core; true parallel on many cores). Memory management allocates RAM, protects processes from each other, and uses **virtual memory** (storage as overflow RAM) when RAM fills — works, but slow (thrashing). Device drivers translate OS commands for specific hardware; interrupts signal CPU that a device needs attention; buffers smooth speed differences (printer/keyboard).

#### File systems and utilities
Files organised in folders/directories with paths (e.g. `Documents/SS2/project.docx`); file extension suggests type, not guarantee. Permissions (read/write/execute; owner/group/others in outline) protect files in multi-user systems. Fragmentation (HDD) scatters file parts; defragmentation regroups — SSDs use TRIM instead, do not defragment. Utilities: antivirus, backup, compression, disk cleanup, firewall. **Open-source** software (Linux, LibreOffice, Python) exposes source code under licence terms, often free; **proprietary** (Windows, MS Office) restricts copying/modification. Freeware ≠ open source; shareware is trial. User interface: GUI vs command line (CLI) — CLI is scriptable/powerful, GUI discoverable.

```text
PROCESS:  New -> Ready -> Running -> Terminated
                      ^        |
                      |        v
                      +-- Waiting (I/O)
```

#### Summary points
- Scheduler + memory protection make multitasking safe.
- Virtual memory prevents crashes at speed cost; save work, RAM is volatile.
- Licence type governs legal copying, not price alone.

#### Practice exercises
1. Process vs program? 2. Why is virtual memory slow? 3. Open-source vs freeware? 4. Path vs extension — what does each tell?
**Answers:** 1. Program is stored instructions; process is it running with state/memory. 2. Storage far slower than RAM. 3. Source available under licence vs free to use, source closed. 4. Location/name route vs suggested file type.'),
(4, 'Programming II: arrays, strings, functions, files, debugging', '["4", "Programming II: arrays, strings, functions, files, debugging", "Programming"]'::jsonb, '### Week 4 — Programming II
- Lists/arrays indexing, string operations, functions/parameters/return, file read/write, validation, debugging/testing.', '**TOPIC:** Handling collections of data and organising code into reusable parts.
*Recap:* SS1 variables/selection/loops. SS2 adds data structures and modularity. Examples in Python-like notation.

#### Arrays/lists and strings
A **list/array** stores ordered items under one name, indexed from 0 in most languages: `scores = [70, 55, 82]`; `scores[0]` is 70, `len(scores)` is 3, last index is len−1. Traverse with loop; accumulate total; track maximum. **Worked example:** total=0; for s in scores: total+=s → 70+55+82=207; average=207/3=69.0. Strings are sequences of characters: length, indexing, slicing, concatenation, upper/lower, split/join. Off-by-one errors (index len, loop one too many) are the classic bug — trace with small data.

#### Functions, files, testing
**Function:** named block with parameters (inputs) and return value (output): `def average(total, count): return total/count`. Benefits: reuse, readability, testable parts; local variables live inside function. **Files:** open → read/write → close (or context manager); text vs binary; append vs overwrite — overwrite destroys previous content, confirm before use. **Validation:** range check, type check, presence check on input; never trust user input. **Debugging:** syntax error (grammar), runtime error (crash, e.g. divide by zero), logic error (runs, wrong answer). Test with normal, boundary and erroneous data; trace table for loops.

```text
scores=[70,55,82]   index: 0->70  1->55  2->82   len=3
def average(total,count): return total/count   # parameters in, value out
```

#### Summary points
- Index from 0; last index len−1; trace loops on paper.
- Functions take parameters, return values; validate all input.
- Test normal/boundary/erroneous cases before declaring done.

#### Practice exercises
1. `names=["Ada","Bola","Chidi"]`: names[1], len. 2. Trace total loop for [4,7,9]. 3. Write function `area_rect(l,w)` returning area; call for 5,3. 4. Classify: missing colon; dividing by zero; average uses + instead of /.
**Answers:** 1. "Bola"; 3. 2. total 0→4→11→20. 3. `def area_rect(l,w): return l*w`; area_rect(5,3)=15. 4. Syntax; runtime; logic.'),
(5, 'Algorithms II: searching, sorting, stacks and queues', '["5", "Algorithms II: searching, sorting, stacks and queues", "Algorithms"]'::jsonb, '### Week 5 — Searching, sorting, structures
- Linear/binary search, bubble/selection sort traces, stack LIFO/queue FIFO, efficiency intuition.', '**TOPIC:** Finding and ordering data efficiently; structures with rules.
*Recap:* SS1 algorithms/flowcharts/pseudocode. SS2 compares efficiency.

#### Searching and sorting
**Linear search:** check each item; works unsorted; worst case n checks. **Binary search:** sorted data only; compare middle, discard half; 1,000 items need at most 10 comparisons (2¹⁰=1024). Trace binary search for 42 in [5,12,19,27,35,42,58,71]: mid 27 → go right [35,42,58,71]; mid 42 → found in 2 comparisons. **Bubble sort:** compare adjacent pairs, swap if out of order, repeat passes; largest "bubbles" to end each pass. Trace [5,2,4,1]: pass1 → [2,4,1,5]; pass2 → [2,1,4,5]; pass3 → [1,2,4,5]. **Selection sort:** repeatedly select smallest remaining. Both simple sorts are O(n²) in outline — fine for class lists, too slow for millions; built-in sorts are far faster. Efficiency intuition: doubling n roughly quadruples bubble-sort comparisons.

#### Stacks and queues
**Stack:** LIFO (last in, first out) — push/pop; undo, back button, function calls. **Queue:** FIFO (first in, first out) — enqueue/dequeue; print queue, ticket line. Choosing structure is design: undo needs stack (most recent first), fair service needs queue (earliest first).

```text
STACK (LIFO)          QUEUE (FIFO)
push -> [C] pop       enqueue -> [A][B][C] -> dequeue (A leaves first)
        [B]
        [A]
```

#### Summary points
- Binary search needs sorted data; halves search space each step.
- Trace sorts pass by pass; state comparisons/swaps.
- Stack LIFO, queue FIFO — match structure to problem.

#### Practice exercises
1. Binary search max comparisons for 64 items? 2. One bubble pass on [3,1,4,2]. 3. Push A,B,C then pop twice: what remains, what popped last? 4. Queue A,B,C, dequeue once, enqueue D: order?
**Answers:** 1. 7 comparisons worst case (6 halvings; some texts count 6), consistent with 10 comparisons for 1,000 items in the notes. 2. [1,3,2,4]. 3. Remains A; popped C then B (last popped B). 4. B,C,D.'),
(6, 'Databases II: relational design, normalisation, SQL', '["6", "Databases II: relational design, normalisation, SQL", "Data"]'::jsonb, '### Week 6 — Databases II
- Tables/records/fields/keys, relationships, 1NF–3NF outline, SQL SELECT/WHERE/ORDER BY/INSERT/UPDATE/DELETE, validation/integrity.', '**TOPIC:** Storing school data once, correctly, and asking it questions.
*Recap:* SS1 spreadsheet/database basics. SS2 designs relational tables.

#### Keys and relationships
**Table** = entity (Students), **record/row** = one student, **field/column** = attribute (name, class). **Primary key** uniquely identifies each row (admission number, not name — names repeat). **Foreign key** links to primary key in another table (student''s class_id → Classes). Relationships: one-to-many (one class, many students) most common; many-to-many needs junction table (students–subjects enrolment). **Normalisation** removes duplication/anomalies: 1NF atomic values, no repeating groups; 2NF no partial dependency on part of composite key; 3NF no transitive dependency (store class teacher in Classes, not repeated in every student row). Duplicated data causes update anomaly: change teacher in 30 rows, miss one, database contradicts itself.

```text
Classes(class_id PK, class_name, teacher)
Students(admission_no PK, name, class_id FK -> Classes)
Enrolment(admission_no FK, subject_id FK)   -- junction, many-to-many
```

#### SQL essentials
`SELECT name, class_id FROM Students WHERE class_id=''SS2A'' ORDER BY name;` — choose columns, filter rows, sort. `SELECT COUNT(*) FROM Students;` aggregate. `INSERT INTO Students VALUES (...); UPDATE Students SET class_id=''SS2B'' WHERE admission_no=''...''; DELETE FROM Students WHERE ...;` — UPDATE/DELETE without WHERE affect every row: the classic disaster; test with SELECT first, back up before bulk change. Validation (data type, range, required, lookup) and integrity (foreign key must exist) keep data trustworthy; database ≠ spreadsheet: enforced structure, concurrent multi-user access, queries across tables (JOIN in outline).

#### Summary points
- Primary key unique/stable; foreign key links tables; normalise to store once.
- SELECT…WHERE…ORDER BY; never UPDATE/DELETE without WHERE unchecked.

#### Practice exercises
1. Why is name a poor primary key? 2. Write SQL: names of SS2A students alphabetical. 3. Danger of `DELETE FROM Students;`? 4. Which normal form removes repeating groups?
**Answers:** 1. Names repeat and change. 2. `SELECT name FROM Students WHERE class_id=''SS2A'' ORDER BY name;` 3. Deletes all rows. 4. 1NF.'),
(7, 'Networks II: protocols, IP addressing, cloud', '["7", "Networks II: protocols, IP addressing, cloud", "Networks"]'::jsonb, '### Week 7 — Networks II
- LAN/WAN, topologies, TCP/IP, DNS, HTTP/HTTPS, IP/MAC, packets, cloud models, bandwidth/latency.', '**TOPIC:** How devices find each other and exchange packets across the world.
*Recap:* SS1 networks/internet/security basics. SS2 adds addressing and protocol layers in outline.

#### Protocols and packets
A **protocol** is agreed rules for communication. Data travels in **packets** with headers (source/destination, sequence), reassembled at destination; packet switching lets packets take different routes. **TCP** reliable, ordered, error-checked (web, email); **UDP** fast, no guarantee (live streaming, calls, games). **IP** addresses/routes packets; **DNS** translates domain names (school site) to IP addresses; **HTTP** web transfer, **HTTPS** encrypted (padlock — encryption, not honesty guarantee). Email SMTP/IMAP/POP3 in outline. **MAC address** identifies network interface hardware locally; **IP address** identifies device on network/internet (IPv4 e.g. 192.168.1.10 private LAN range; IPv6 longer, vast space). Router connects networks/forwards packets; switch connects LAN devices; modem/ONT links to ISP. Bandwidth (bits/sec capacity) ≠ latency (delay) — video call needs both adequate.

```text
Browser -> DNS lookup -> IP address -> TCP connection -> HTTPS request
Packets: [header|data][header|data][header|data] -> reassembled in order
LAN --router-- ISP -- Internet -- server        (cloud = others'' computers)
```

#### Topologies and cloud (topologies/LAN-WAN: SS1 recap, applied)
Star (central switch, common, single point failure at centre), bus (legacy), mesh (many paths, resilient, costly; internet is mesh-like). **Cloud:** computing/storage over internet — SaaS (apps), PaaS (platform), IaaS (infrastructure) in outline; benefits access/scalability/no local server, risks dependence on connectivity, recurring cost, data location/privacy. Backup rule 3-2-1 outline: 3 copies, 2 media, 1 offsite/cloud.

#### Summary points
- TCP reliable vs UDP fast; DNS names→IP; HTTPS encrypts.
- MAC local hardware, IP network location; bandwidth ≠ latency.

#### Practice exercises
1. TCP or UDP for: bank transfer, live football stream? 2. What does DNS do? 3. Padlock guarantees what, not what? 4. Star topology weakness?
**Answers:** 1. TCP; UDP. 2. Domain name → IP address. 3. Encrypted connection; not that site is honest/legitimate. 4. Central device failure disables network.'),
(8, 'Web development: HTML, CSS, JavaScript, accessibility', '["8", "Web development: HTML, CSS, JavaScript, accessibility", "Web"]'::jsonb, '### Week 8 — Web development
- HTML structure/semantics, CSS selectors/box model, JavaScript variables/events/DOM outline, accessibility, publishing/hosting/domain.', '**TOPIC:** Building accessible pages: structure, presentation, behaviour.
*Recap:* SS1 word processing/presentation. Web separates content/style/behaviour.

#### HTML and CSS
**HTML** marks structure/semantics: `<!DOCTYPE html>`, `<html>`, `<head>` (title/meta), `<body>`, headings h1–h6 in order, `<p>`, `<a href>`, `<img src alt>`, lists, `<header><nav><main><footer>` semantic landmarks. Alt text describes images for screen readers and broken links — accessibility is correctness, not extra. **CSS** styles: selector { property: value; } e.g. `h1 { color: green; }`; class (.) reusable, id (#) unique; box model content→padding→border→margin; responsive design adapts to phone/desktop (viewport meta, flexible widths). Inline style vs internal vs external stylesheet — external preferred for whole site consistency.

#### JavaScript and publishing
**JavaScript** adds behaviour in browser: variables, events (`onclick`), DOM manipulation (change text/style), validation before submit. Client-side validation improves experience; server must re-validate (client can be bypassed). **Publishing:** domain name (registered address) + hosting (server space) + DNS pointing domain to host; HTTPS certificate; test on phone, check links, compress images for data cost. Copyright: use own/licensed images/text, credit as licence requires; plagiarism rules apply online.

```text
HTML = structure   CSS = presentation   JavaScript = behaviour
<h1>Title</h1>     h1{color:green}      button -> onclick -> change text
Box: [margin [border [padding [content]]]]
```

#### Summary points
- Semantic HTML + alt text; external CSS; JS for interaction.
- Validate on server too; design mobile-first, light on data.

#### Practice exercises
1. Write HTML for heading + paragraph + link. 2. CSS to make all paragraphs 16px. 3. Why alt text? 4. Domain vs hosting?
**Answers:** 1. `<h1>…</h1><p>…</p><a href="https://example.com">…</a>` (example domain illustrative). 2. `p { font-size: 16px; }` 3. Screen readers, broken-image fallback, accessibility. 4. Address name vs server space storing files.'),
(9, 'Cybersecurity, privacy, ethics and emerging technology', '["9", "Cybersecurity, privacy, ethics and emerging technology", "Security/Society"]'::jsonb, '### Week 9 — Security, ethics, emerging tech
- Threats/defences, authentication/MFA, encryption outline, privacy/data protection, copyright/plagiarism, AI/ML/IoT/robotics evaluation.', '**TOPIC:** Defending systems and data; judging new technology with evidence.
*Recap:* SS1 security basics. SS2 adds authentication depth, law/ethics outline, AI evaluation. Defensive content only.

#### Threats and defences (malware/phishing/password block: SS1 recap; new load is MFA, encryption/hashing, law/ethics, AI)
Malware (virus/worm/trojan/ransomware), phishing (fraudulent messages harvesting credentials — check sender, urgency, link destination; navigate directly, do not enter credentials from message links), social engineering, weak/reused passwords, unpatched software, public Wi-Fi interception. Defences in layers: strong unique passwords/passphrases + password manager, **multi-factor authentication (MFA)**, updates, antivirus/firewall, least-privilege permissions, backups offline (ransomware), encryption in transit (HTTPS) and at rest, verify payment-change requests by separate channel. **Encryption** scrambles with key; hashing (password storage) is one-way — different tools. Biometrics convenient but cannot be changed if compromised; combine with PIN/device.

#### Privacy, law, ethics, emerging tech
Nigeria Data Protection Act 2023 (outline): lawful basis, purpose limitation, data minimisation, security, rights of data subjects; Cybercrimes Act offences for unauthorised access/fraud — verify current law, school policy first. Ethics: copyright/licensing, plagiarism, academic honesty with AI tools (disclose per school policy, verify output — AI can fabricate), digital footprint permanence, respectful communication, accessibility/inclusion. **AI/ML:** systems learn patterns from data; strengths prediction/generation, limits bias from data, hallucination, no understanding guarantee. **IoT** sensors/devices, robotics, cloud/edge — evaluate any technology: problem solved, cost, data collected, who benefits/excluded, failure mode, exit plan. No technology is adopted on hype alone.

```text
DEFENCE IN DEPTH: MFA + unique passwords + updates + backups
                  + least privilege + verify requests separately
```

#### Summary points
- Phishing exploits people; verify via separate channel, enable MFA.
- Collect minimum data, protect it, respect rights and licences.
- Judge AI/IoT by evidence, bias, cost and failure mode.

#### Practice exercises
1. Three phishing red flags. 2. Why MFA if password leaks? 3. Encryption vs hashing? 4. Two checks before trusting AI answer for assignment?
**Answers:** 1. Urgency/threat, mismatched sender/link, credential request, unexpected attachment (any three). 2. Second factor still blocks attacker. 3. Reversible with key vs one-way fingerprint. 4. Verify against textbook/teacher; check citations actually exist; disclose use per policy (any two).

### Examination Depth: Practical and Unplugged Tasks (Weeks 1–9)
**Week 1 practical.** Convert class register numbers to binary, add pairs, check in denary. Photograph same scene at high/low resolution (or compare provided files): record dimensions, colour depth, file size; calculate predicted size and explain difference (compression/metadata). Type name with Yoruba/Hausa/Igbo diacritics in ASCII-only vs Unicode editor; observe loss/replacement — encoding is inclusion.
**Week 2 unplugged CPU.** Learners act PC/MAR/MDR/CIR/ACC/ALU/control with instruction cards (LOAD, ADD, STORE): fetch-decode-execute a 3-instruction program, PC increments each fetch. Then compare two computer adverts: GHz alone vs RAM/SSD/cache — write buying advice for school office vs video editing, justifying whole-system balance.
**Week 3 practical.** Open task manager/activity monitor (teacher-led): list processes, memory use; identify waiting/background processes. Create folder structure for SS2 project with naming convention, set read-only permission on submitted file (where permitted), explain path. Compare LibreOffice vs proprietary suite: licence, cost, file compatibility, support — recommendation with criteria, not brand loyalty.
**Week 4 coding lab.** Program: input 5 scores into list, validate 0–100, output average, maximum, count above average. Test normal (50,60,70,80,90 → average 70, max 90, above average 2), boundary (0,100), erroneous (−5, text). Write function grade(score) returning A/B/C bands; test boundary values either side of each band. Save results to text file, reopen and display; discuss overwrite danger.
**Week 5 unplugged.** 15 numbered cards sorted: binary search for target, count comparisons; shuffle, linear search same target; compare. Bubble sort 6 cards recording passes/swaps; selection sort same cards; which fewer swaps? Stack of books push/pop vs queue at tap enqueue/dequeue — map undo/print queue. Efficiency discussion: class of 40 vs national database millions.
**Week 6 database lab.** Design Students/Classes/Enrolment tables on paper first: keys, foreign keys, data types, validation. Implement in available DBMS/spreadsheet-table simulation: insert 8 records, query one class alphabetical, count per class, update one class with WHERE, attempt delete without WHERE on copy only to see danger. Normalisation exercise: flat table repeating teacher per student → split, explain anomaly removed.
**Week 7 network lab.** Teacher-led: find device IP/MAC (settings), ping gateway/school site where permitted, trace DNS concept with diagram; no unauthorised scanning of others'' devices — ethics and permission. Bandwidth calculation: 100 MB file on 10 Mbps link ideal time = 800 Mb/10 = 80 seconds; real time longer (overhead, sharing, latency). Cloud decision: school records local vs cloud — cost, connectivity, privacy, backup, exit.
**Week 8 web lab.** Build one-page school club site: semantic header/nav/main/footer, heading order, alt text, external CSS, button with JavaScript changing message, form validation. Test phone width, keyboard navigation, image sizes/data cost. Peer accessibility audit: headings, contrast, alt text, link text meaningful ("Download timetable" not "click here").
**Week 9 security clinic.** Specimen phishing message analysis (teacher-provided, no live links): sender, urgency, link text vs destination, request type; write safe response steps. Password passphrase creation method (not sharing real passwords), MFA enrolment explanation, backup plan for school project 3-2-1. AI evaluation: ask AI factual question with citations, verify citations exist and support claim; record hallucination/bias found; school disclosure policy applied.
**Practical examination method.** Save early/often with clear filename, follow instruction order, screenshot/print only as directed, check output against task checklist before submitting. Theory: define, example, advantage/limitation, Nigerian school context. Calculation: formula, substitution, unit conversion bits↔bytes, sanity check magnitude.'),
(10, 'Revision and mock practice (original, WAEC/NECO style)', '["10", "Revision and mock practice (original, WAEC/NECO style)", "All"]'::jsonb, '### Week 10 — Revision and mock
- Theory objective/structured + practical-style tasks with answers.', '**TOPIC:** Theory + practical-style tasks; attempt before answers.

#### Mock A — Objective
1. 1011₂+0101₂ = A.10000₂ B.1111₂ C.10001₂ D.0110₂
2. Unicode advantage over ASCII: A.faster B.world scripts C.smaller always D.no encoding
3. Register holding next instruction address: A.ACC B.MAR C.PC D.MDR
4. Volatile memory: A.ROM B.SSD C.RAM D.DVD
5. scores=[5,9,7], scores[2]= A.5 B.9 C.7 D.error
6. Binary search requires data to be A.small B.sorted C.numeric only D.duplicated
7. Stack order: A.FIFO B.LIFO C.random D.sorted
8. Primary key must be A.long B.unique C.alphabetic D.secret
9. DNS translates A.IP to MAC B.domain to IP C.HTTP to HTTPS D.file to folder
10. Best phishing defence: A.click quickly B.verify separately + MFA C.reply asking D.share password

#### Mock B — Structured/practical-style
11. Trace bubble sort one pass: [6,3,8,2]. 12. SQL: count students in SS2B. 13. Calculate size: 50×50 image, 24-bit, bytes. 14. Write pseudocode/function to return largest of list. 15. School website plan: one HTML semantic element, one CSS rule, one accessibility feature, one security measure.

#### Answers
1 A (11+5=16). 2 B. 3 C. 4 C. 5 C. 6 B. 7 B. 8 B. 9 B. 10 B.
11. [3,6,2,8]. 12. `SELECT COUNT(*) FROM Students WHERE class_id=''SS2B'';` 13. 50×50×24=60,000 bits=7,500 bytes. 14. largest=list[0]; for each item if item>largest: largest=item; return largest (assumes list non-empty; empty-list handling should be mentioned for full credit). 15. E.g. `<main>`, `h1{color:…}`, alt text, HTTPS/MFA for admin.
Technique: trace code/search/sort on paper, show file-size unit conversion, state WHERE in SQL, justify security choices by threat.

## Appendix: Key Terms and Revision Checklist
Bit/binary digit; byte 8 bits; overflow result exceeds fixed width; ASCII 7-bit character code; Unicode world-script encoding; lossless exact compression, lossy approximate; CPU fetch-decode-execute; PC/MAR/MDR/CIR/ACC registers; cache fast memory near CPU; RAM volatile working memory; ROM/firmware boot code; bus address/data/control pathways; process running program; scheduler CPU sharing; virtual memory storage overflow for RAM; driver hardware translator; interrupt device signal; array/list ordered indexed collection; function reusable block with parameters/return; validation input checking; linear/binary search; bubble/selection sort; stack LIFO, queue FIFO; primary/foreign key; normalisation duplication removal; SQL query language; protocol communication rules; packet data unit with header; TCP reliable, UDP fast; IP network address, MAC hardware address; DNS name-to-IP; HTTPS encrypted web; HTML structure, CSS presentation, JavaScript behaviour; accessibility usable by all; phishing credential fraud; MFA multi-factor authentication; encryption reversible with key, hashing one-way; AI/ML pattern learning from data; IoT connected sensors/devices.
Checklist: calculate binary/file size with units; trace CPU cycle and code/search/sort; design tables/keys/SQL with WHERE; distinguish TCP/UDP, IP/MAC, domain/hosting, encryption/hashing, lossless/lossy, stack/queue; build accessible page outline; security response verify separately, MFA, updates, backups. Practical: save named files, test normal/boundary/erroneous, follow checklist, never share real passwords or access others'' devices/accounts without permission.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'digital-technology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'economics', 'Economics', 'business', 4, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- Nigerian statistics, tax rates, policy rates and agency programmes change — teach mechanisms with illustrative numbers, verify current figures from CBN/NBS/Federal Ministry/RMAFC/UNDP sources as relevant before stating as current fact.\n- Diagrams: label axes/curves, show shifts vs movements; WAEC/NECO reward labelled diagrams with explanation, not drawing alone.\n- Models simplify: state assumptions (ceteris paribus, rational consumer, perfect information where used) and limits.\n- MOA scaffold order; re-check approved NERDC document/textbook. Week 10 revision/mock only. Arithmetic verified; ₦ examples illustrative."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Consumer behaviour: utility', '["1", "Consumer behaviour: utility", "Microeconomics"]'::jsonb, '### Week 1 — Utility
- TU/MU, diminishing MU, consumer equilibrium MU/P equal, paradox of value outline.', '**TOPIC:** Why consumers buy what they buy, unit by unit.
*Recap:* SS1 demand curve slopes down. Utility theory explains why.

#### Total and marginal utility
**Utility** is satisfaction from consumption, measured in invented units (utils) for theory. **Total utility (TU)** rises with consumption at decreasing rate; **marginal utility (MU)** = change in TU from one more unit, and normally diminishes (law of diminishing MU): first bottle of water when thirsty gives great satisfaction, fifth far less. TU is maximum where MU=0; beyond, MU negative (TU falls).
| Bottles | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 |
|---|---|---|---|---|---|---|---|---|
| TU (utils) | 0 | 20 | 36 | 48 | 56 | 60 | 60 | 56 |
| MU | — | 20 | 16 | 12 | 8 | 4 | 0 | −4 |
Check MU sum to bottle 5: 20+16+12+8+4=60=TU ✓. TU maximum at bottle 6 where MU=0; bottle 7 MU negative, TU falls.

#### Consumer equilibrium
With limited income, consumer allocates so **MU per naira is equal** across goods: MUₓ/Pₓ = MU_y/P_y = … If MUₓ/Pₓ > MU_y/P_y, shifting ₦1 from Y to X gains satisfaction, so reallocate until equal. **Worked example:** Bread MU=30, price ₦300 → 0.10 util/₦; egg MU=12, price ₦200 → 0.06. Bread gives more per naira: buy more bread (its MU falls) and less egg (its MU rises) until ratios equal. This also explains demand slope: price falls → MU/P rises → buy more until MU falls to restore equality. **Paradox of value:** water essential but cheap (abundant, low MU), diamonds inessential but dear (scarce, high MU) — price reflects MU, not TU. Limits: utility unmeasurable, consumers not perfectly rational/informed, habits/advertising matter.

```text
TU ^            ____  TU max where MU=0
   |         _--
   |      _-
   |   _-            MU: falling steps 20,16,12,8,4
   +----------------> quantity
```

#### Summary points
- MU diminishes; TU max at MU=0.
- Equilibrium: MU/P equal across goods; price reflects MU.

#### Practice exercises
1. TU: 0,15,27,36,42 — MU each unit? 2. Good A MU=24 P=₦400; B MU=18 P=₦200: shift spending which way? 3. Explain paradox of value in two sentences. 4. Two limits of utility theory.
**Answers:** 1. 15,12,9,6. 2. A:0.06, B:0.09 → shift to B. 3. Water abundant, low MU, low price despite high TU; diamonds scarce, high MU/price. 4. Unmeasurable utils; irrational/habitual behaviour (any two).'),
(2, 'Indifference curves and budget line', '["2", "Indifference curves and budget line", "Microeconomics"]'::jsonb, '### Week 2 — Indifference curves
- Preferences, MRS, budget line shifts/rotation, equilibrium tangency, income/price effects outline.', '**TOPIC:** Consumer choice without pretending satisfaction is measurable.
*Recap:* Week 1 cardinal utility; SS2 ordinal approach ranks bundles.

#### Indifference curves
An **indifference curve (IC)** joins bundles giving equal satisfaction; higher IC (further from origin) preferred. Properties: slope down (more X compensates for less Y), convex to origin (diminishing marginal rate of substitution, MRS = amount of Y given up for one more X falls as X increases), never cross (crossing would contradict consistent preferences). Perfect substitutes: straight IC; perfect complements: L-shaped — outline only.

#### Budget line and equilibrium
**Budget line:** all bundles costing exactly income M: PₓX+P_yY=M. Intercepts M/Pₓ, M/P_y; slope −Pₓ/P_y. Income rise shifts line out parallel; price of X fall rotates line out on X-axis. **Equilibrium:** highest reachable IC tangent to budget line, where MRS=Pₓ/P_y.
**Worked example:** Income ₦2,000, bread ₦200, egg ₦100. Max bread=10, max eggs=20; budget: 200B+100E=2000. Bundle 6 bread+8 eggs costs 1200+800=2000 ✓ on line; 8 bread+8 eggs=2400 unaffordable. If income rises to ₦3,000, intercepts 15 bread/30 eggs, parallel shift. If bread price falls to ₦100 (income ₦2,000), bread intercept 20, egg intercept still 20 — rotation.
```text
Eggs ^ 20|\
         | \   budget line 200B+100E=2000
         |  \___ IC2 (tangent = equilibrium)
         |   \__ IC1
         +------------> Bread
              10
```

#### Summary points
- IC: equal satisfaction, convex, never cross; higher preferred.
- Budget slope −Pₓ/P_y; equilibrium tangency MRS=price ratio.

#### Practice exercises
1. Income ₦5,000, X ₦500, Y ₦250: intercepts, equation. 2. Price of X halves: shift or rotate? 3. Why ICs never cross? 4. Bundle cost check: 4X+12Y at above prices vs ₦5,000.
**Answers:** 1. 10 X, 20 Y; 500X+250Y=5000. 2. Rotate out on X-axis. 3. Crossing implies same bundle on two satisfaction levels, contradiction. 4. 2000+3000=5000, exactly affordable.'),
(3, 'Profit maximisation and market failure', '["3", "Profit maximisation and market failure", "Microeconomics"]'::jsonb, '### Week 3 — Profit maximisation, market failure
- MR=MC, normal/supernormal profit, externalities, public goods, merit/demerit goods, information failure, monopoly inefficiency.', '**TOPIC:** When firms maximise profit, and when markets fail society.
*Recap:* SS1 costs/revenue/market structures. SS2 applies MR=MC and welfare.

#### MR=MC rule (normal/supernormal profit and market-structure pricing: SS1 recap applied)
Profit maximised where **marginal revenue = marginal cost (MR=MC)**, MC cutting MR from below, provided price covers average variable cost in short run (shutdown rule outline). Normal profit: TR=TC (included in costs as opportunity cost); supernormal/abnormal: TR>TC; loss: TR<TC. Perfect competition: P=MR=AR, long-run normal profit only (free entry). Monopoly: MR<AR, output lower/price higher than competitive, supernormal profit may persist (barriers).
**Worked example:** Firm sells at ₦500/unit (price taker), MC of units: 300,350,420,500,580. Produce while MR≥MC: units 1–4 (MC 500=MR on 4th), stop before 5th (580>500 would cut profit by ₦80). Output=4. If TC at 4 units=₦1,600, TR=2,000, supernormal profit=₦400.

#### Market failure
Market fails when free market allocates inefficiently/inequitably: **externalities** (pollution negative production externality — social cost > private cost, overproduced; vaccination/education positive — underprovided), **public goods** non-excludable/non-rival (street lighting, defence — free-rider problem, government provides/funds), **merit goods** underconsumed (education/health — subsidise/provide), **demerit goods** overconsumed (tobacco — tax/regulate), monopoly power, information asymmetry (seller knows more), inequality. Remedies match cause: tax polluter, subsidise merit good, regulation, provision, competition policy — each with cost/government-failure risk (waste, capture, poor information).

```text
Price/cost ^      MC
           |     /  MR=MC -> profit-max output
           |----/------ MR (=P in perfect competition)
           +------------> output
Externality: MSC > MPC -> market output > social optimum (pollution)
```

#### Summary points
- Produce while MR≥MC; normal profit is a cost, not zero reward.
- Name failure, direction (over/under), remedy and its risk.

#### Practice exercises
1. P=₦200, MC units 120,160,200,240: output? 2. Classify: street light, cigarettes, primary education, factory smoke. 3. Why monopoly output lower? 4. TR=₦90,000 TC=₦90,000 profit type?
**Answers:** 1. 3 units. 2. Public; demerit; merit; negative externality. 3. MR<price, MR=MC at lower output, charges higher price. 4. Normal profit.'),
(4, 'Public finance: revenue, expenditure, budget, debt', '["4", "Public finance: revenue, expenditure, budget, debt", "Public economics"]'::jsonb, '### Week 4 — Public finance
- Tax types/principles, government expenditure, budget surplus/deficit, public debt, fiscal federalism outline.', '**TOPIC:** How government raises and spends money.
*Recap:* SS1 taxes/subsidies/price controls. SS2 whole budget system.

#### Revenue and tax principles (direct/indirect, canons, progressive/proportional/regressive, incidence: SS1 recap; new SS2 focus is budget, debt, fiscal federalism)
Revenue: taxes (direct on income/profit — PAYE, company income tax; indirect on spending — VAT, customs/excise duties), fees/fines, oil/mineral revenue, grants, borrowing (debt, not revenue in strict sense). Tax principles (Adam Smith canon): equity/ability to pay, certainty, convenience, economy of collection; modern additions simplicity, buoyancy, minimal distortion. **Progressive** tax takes rising % as income rises; **proportional** flat %; **regressive** falling % (burden heavier on poor relative to income — flat fees/VAT on necessities can be regressive in effect). Incidence: who finally bears tax ≠ who hands it over (SS1 elasticity link).
**Worked example:** Incomes ₦100,000 and ₦1,000,000. Progressive illustrative: 10% then 20% average → tax ₦10,000 and ₦200,000. Proportional 10% → ₦10,000/₦100,000. Flat ₦10,000 fee → 10% of small income, 1% of large — regressive in effect. Rates illustrative only, not current Nigerian schedule.

#### Expenditure, budget, debt
Capital expenditure creates assets (roads, schools, power); recurrent pays salaries, overheads, debt service. **Budget:** surplus revenue>expenditure, deficit expenditure>revenue, balanced equal. Deficit financed by borrowing (domestic/external), asset sales, or money creation (inflationary risk). **Public debt** is accumulated borrowing; sustainability depends on debt service/revenue, interest rate vs growth, currency composition, what borrowing funded (productive asset vs consumption). Fiscal federalism outline: federal/state/local governments share revenue/responsibilities; 13% derivation to mineral-producing states is taken off the top (constitutional outline — verify); current state horizontal criteria include equality, population, land mass, internally generated revenue and terrain — verify current RMAFC formula before teaching.
```text
BUDGET:  Revenue - Expenditure = surplus (+) / deficit (-)
Deficit -> borrow -> debt stock rises -> debt service in future budgets
```

#### Summary points
- Direct vs indirect; progressive/proportional/regressive by % of income.
- Capital vs recurrent; deficit is flow, debt is stock.

#### Practice exercises
1. Classify PAYE, VAT, customs duty. 2. Revenue ₦8.5trn, expenditure ₦10trn: budget position/size (illustrative). 3. Capital or recurrent: teacher salaries, new bridge, debt interest. 4. Why borrowing for consumption riskier than for power plant?
**Answers:** 1. Direct; indirect; indirect. 2. Deficit ₦1.5trn. 3. Recurrent; capital; recurrent (debt service). 4. No asset/return to service debt; plant can raise output/revenue.'),
(5, 'Fiscal and monetary policy', '["5", "Fiscal and monetary policy", "Macroeconomics"]'::jsonb, '### Week 5 — Fiscal/monetary policy
- Expansionary/contractionary, CBN tools, transmission, inflation/unemployment trade-off outline, policy lags/conflicts.', '**TOPIC:** Government and central bank steering demand, inflation and employment.
*Recap:* SS1 money/banking/inflation. SS2 policy instruments and conflicts.

#### Fiscal policy
Government spending/taxation to influence aggregate demand. **Expansionary:** raise spending/cut taxes → demand, output, employment ↑, deficit/debt/inflation risk ↑. **Contractionary:** reverse. Automatic stabilisers: tax receipts fall and welfare spending rises in recession without new law. Discretionary changes face recognition/decision/implementation lags; crowding out: government borrowing raises interest rates, discouraging private investment (outline).

#### Monetary policy (CBN instruments may recap SS1 central banking — confirm SS1 scope; new SS2 focus is transmission, lags, conflicts, policy mix)
Central Bank of Nigeria (CBN) influences money supply/interest rates/credit: policy rate (Monetary Policy Rate), open market operations (buy/sell securities), cash reserve ratio, liquidity ratio, moral suasion, exchange-rate management — verify current settings, teach direction: raise policy rate/reserve ratio/sell securities → credit dearer/scarcer → demand/inflation pressure ↓, investment/employment may ↓. Lower → opposite. Transmission takes time and depends on banking system, informal economy size, expectations. **Conflict:** fighting inflation (tighten) vs unemployment (loosen); stagflation (inflation+stagnation) makes demand policy alone painful — supply-side measures (power, transport, skills, competition) raise capacity.
```text
Inflation high -> tighten fiscal/monetary -> demand down -> inflation down
                                            \-> output/jobs may fall
Recession -> loosen -> demand up -> jobs up, inflation/debt risk up
```

#### Summary points
- Fiscal = budget; monetary = central bank/credit conditions.
- Every loosening/tightening trades inflation against output/jobs; lags matter.

#### Practice exercises
1. Inflation 25% illustrative, unemployment rising: dilemma name, policy tension. 2. CBN raises reserve ratio: credit direction? 3. Expansionary fiscal two tools, two risks. 4. Automatic stabiliser example.
**Answers:** 1. Stagflation-type dilemma; tighten worsens jobs, loosen worsens inflation. 2. Banks lend less, credit contracts. 3. Spend more/cut tax; deficit/debt, inflation. 4. Tax receipts fall in recession cushioning incomes.'),
(6, 'International trade: comparative advantage and protection', '["6", "International trade: comparative advantage and protection", "International"]'::jsonb, '### Week 6 — Comparative advantage, protection
- Absolute/comparative advantage calculation, terms of trade, tariffs/quotas/subsidies/embargo, arguments for/against protection, WTO outline.', '**TOPIC:** Why countries trade even when one is better at everything.
*Recap:* SS1 trade basics. SS2 proves gains with opportunity cost.

#### Comparative advantage
**Absolute advantage:** produce more with same resources. **Comparative advantage:** lower opportunity cost. Trade benefits both if exchange ratio lies between opportunity costs.
**Worked example:** One worker-day output — Nigeria: 10 bags cocoa or 5 bolts cloth; Ghana: 6 cocoa or 6 cloth (illustrative). Nigeria absolute advantage in cocoa, Ghana in cloth. Opportunity cost of 1 cocoa: Nigeria 5/10=0.5 cloth; Ghana 6/6=1 cloth → Nigeria comparative advantage cocoa. Cost of 1 cloth: Nigeria 2 cocoa; Ghana 1 cocoa → Ghana comparative advantage cloth. Specialise/trade at e.g. 1 cocoa = 0.75 cloth (between 0.5 and 1): both gain vs autarky. Check Nigeria: trade 10 cocoa for 7.5 cloth > 5 cloth alone ✓. Ghana: trade 6 cloth for 8 cocoa (6/0.75) > 6 cocoa alone ✓.
**Terms of trade** = (export price index/import price index)×100; improvement means exports buy more imports, but welfare also depends volumes/employment.

#### Protection
Tariff (tax on imports), quota (quantity limit), subsidy to domestic producers, embargo/ban, administrative barriers. Arguments for: infant industry, employment, strategic/security, anti-dumping, revenue. Against: higher prices, inefficiency sheltered, retaliation, smuggling, consumer loss, input costs for exporters. WTO promotes rules-based freer trade and dispute settlement in outline — verify current status before teaching (Appellate Body impaired since 2019; dispute-settlement arrangements have changed). Free trade vs protection is degree/timing/industry question, not slogan: temporary, targeted, performance-conditioned support differs from permanent blanket bans.

```text
Opp. cost 1 cocoa: Nigeria 0.5 cloth < Ghana 1 cloth -> Nigeria exports cocoa
Exchange 1 cocoa = 0.75 cloth -> both gain (check vs producing alone)
```

#### Summary points
- Comparative advantage = lower opportunity cost; gains check vs autarky.
- Protection helps producers, costs consumers; state who gains/loses.

#### Practice exercises
1. A: 20 rice or 10 yam; B: 12 rice or 12 yam (illustrative): comparative advantages? 2. Export price index 120, import 100: terms of trade, movement? 3. Tariff vs quota difference. 4. Two arguments against protection.
**Answers:** 1. Rice cost: A 0.5 yam, B 1 yam → A rice; B yam (cost 1 rice vs A 2). 2. 120, improved/favourable vs base 100. 3. Tax/price vs quantity limit. 4. Higher consumer prices; inefficiency/retaliation (any two).'),
(7, 'Balance of payments and exchange rate', '["7", "Balance of payments and exchange rate", "International"]'::jsonb, '### Week 7 — BOP, exchange rate
- Current/capital/financial account outline, deficit/surplus, appreciation/depreciation, fixed/floating/managed, effects on trade/inflation.', '**TOPIC:** A country''s accounts with the world and the price of its currency.
*Recap:* Week 6 trade flows. BOP records all transactions.

#### Balance of payments
Record of economic transactions between residents and rest of world over period. **Current account:** goods (visible trade), services (invisible: transport, travel, finance), primary income (interest/dividends/profits), secondary income (remittances/grants). **Capital account:** capital transfers and acquisition/disposal of non-produced non-financial assets. **Financial account:** investment flows (FDI, portfolio), loans, reserves change (BPM6 outline). Overall BOP balances by accounting (double entry); "deficit" usually means current account deficit or overall deficit before reserves — state which. Current account deficit financed by capital inflows/reserves/borrowing; persistent deficit may signal uncompetitiveness or investment-led imports — context decides. Remittances from diaspora support Nigeria''s current account — verify current magnitude before quoting.
**Worked example (illustrative $bn):** Exports 40, imports 55 → goods balance −15; services −5; income −3; transfers +8 → current account = −15−5−3+8 = **−15**. Financed by FDI/portfolio/loans/reserves of +15 for overall balance.

#### Exchange rate
Price of one currency in another. **Appreciation:** currency buys more foreign currency (imports cheaper, exports dearer abroad, inflation pressure down, exporters squeezed). **Depreciation:** reverse (exports cheaper abroad, imports dearer, imported inflation). Regimes: fixed/pegged, floating, managed float. Demand for naira comes from foreigners buying Nigerian exports/assets; supply from Nigerians buying imports/assets abroad. **Worked example:** $1=₦1,500 illustrative; imported machine $10,000 costs ₦15,000,000. Naira depreciates to $1=₦1,800 → ₦18,000,000 (+20% naira cost). Exporter earning $10,000 gains naira revenue similarly — depreciation helps exporters, hurts importers; net effect depends structure. Rates illustrative, verify live rate before teaching as current.

```text
Current account = goods + services + income + transfers
Naira appreciates: imports cheaper, exports dearer
Naira depreciates: imports dearer, exports cheaper abroad
```

#### Summary points
- State which BOP balance; overall accounts balance by construction.
- Appreciation/depreciation winners and losers differ; calculate both sides.

#### Practice exercises
1. Goods −10, services +2, income −1, transfers +6: current account? 2. $1=₦1,200→₦1,500: naira appreciation/depreciation? $5,000 import cost before/after (illustrative). 3. Who gains from depreciation? 4. Fixed vs floating regime difference.
**Answers:** 1. −3. 2. Depreciation; ₦6,000,000→₦7,500,000. 3. Exporters/foreign earners; importers/consumers lose. 4. Authority pegs/defends rate vs market supply/demand (managed float mixes).'),
(8, 'Economic growth, development and poverty', '["8", "Economic growth, development and poverty", "Development"]'::jsonb, '### Week 8 — Growth/development
- Real GDP, per capita, HDI, poverty measures, causes of underdevelopment, strategies, SDGs outline, sustainable development.', '**TOPIC:** More output is not the same as better lives.
*Recap:* SS1 national income/population. SS2 quality and distribution.

#### Growth vs development
**Growth (SS1 national-income recap applied):** increase in real GDP (inflation-adjusted) over time; per capita growth divides by population — GDP up 3% with population up 3% leaves per capita flat: (1.03/1.03)=1. **Development:** broader improvement — income, health, education, equality, freedom, environment. **HDI** combines life expectancy, education (mean and expected years of schooling) and GNI per capita at PPP, log-scaled (0–1) — verify annual UNDP HDI data/method before quoting values. Poverty: absolute (below basic-needs/income line — verify current national/international line before quoting), relative (below fraction of median), multidimensional (health/education/living standards). Inequality measures outline: Lorenz curve/Gini coefficient (0 equality to 1 maximum inequality).

#### Causes and strategies
Underdevelopment causes interact: low savings/investment, poor infrastructure/power, low human capital, weak institutions/corruption, primary-commodity dependence/price volatility, rapid population growth vs jobs, technology gaps, debt burden, climate shocks. Strategies: invest education/health, infrastructure, diversify economy, improve institutions/rule of law, support agriculture productivity and manufacturing value chains, financial inclusion, population/health policy, regional trade. **Sustainable development:** meet present needs without compromising future generations; SDGs (17 goals to 2030) outline — poverty, hunger, health, education, clean energy, decent work, climate among them. Growth without jobs/distribution/environmental care is not development.

```text
Real GDP growth - population growth approx = per capita growth
Development = income + health + education + equality + sustainability
```

#### Summary points
- Real, per capita, distribution and HDI complete the picture.
- Match strategy to diagnosed cause; sustainability constrains method.

#### Practice exercises
1. Real GDP +5%, population +2%: approx per capita growth? 2. HDI three dimensions. 3. Absolute vs relative poverty. 4. Why oil GDP growth may not reduce poverty?
**Answers:** 1. Approx +3% (exact 1.05/1.02−1≈2.94%). 2. Life expectancy, education, income. 3. Below basic line vs below relative standard in society. 4. Enclave sector, few jobs, revenue capture/inequality, volatility (reasoned).'),
(9, 'Nigerian economy II and regional integration', '["9", "Nigerian economy II and regional integration", "Nigerian economy"]'::jsonb, '### Week 9 — Nigeria II, integration
- Agriculture/industry/petroleum/services diversification, informal economy, ECOWAS/AfCFTA/AU, benefits/challenges of integration.', '**TOPIC:** Diversification at home, larger markets abroad.
*Recap:* SS1 sectors overview. SS2 structure, informality, integration. Verify current shares/statistics before quoting.

#### Structure and diversification (sector descriptions: SS1 recap; new focus diversification, informality, integration)
Agriculture employs many, productivity/food-security central; industry/manufacturing adds value/jobs but faces power/finance/logistics constraints; petroleum historically major export/government revenue earner, price-volatile, capital-intensive (few direct jobs); services (trade, telecoms, finance, transport) large and growing. **Informal economy:** unregistered activity — livelihood and flexibility, but limited finance/protection/tax base; policy formalises by lowering costs/benefits, not only enforcement. Diversification means broadening production/exports/revenue so one commodity price cannot destabilise budget/exchange rate: agro-processing, manufacturing, solid minerals, creative/digital services, tourism — value addition beats raw export. Constraints/opportunities analysis must name mechanism: unreliable power → generator cost → uncompetitive manufactures → imports.

#### Regional integration
**ECOWAS** West African bloc: free movement, trade liberalisation, common external tariff outline, peace/security role — verify current membership/status before teaching (Mali, Burkina Faso and Niger withdrew effective January 2025; free-movement/CET status for withdrawing states must be checked live). **African Union** continental body; **AfCFTA** African Continental Free Trade Area: larger market, rules of origin, phased tariff cuts — verify current implementation stage. Benefits: market size/economies of scale, specialisation, bargaining power, infrastructure corridors, peace. Challenges: revenue loss from tariffs, competition for weak industries, smuggling/rules-of-origin abuse, infrastructure gaps, policy harmonisation, distribution of gains. Integration stages outline: free trade area → customs union → common market → economic union.

```text
Diversify: raw cocoa -> processed products; crude -> refined/petrochemicals
Integration: bigger market + specialisation, but adjustment costs at home
```

#### Summary points
- Petroleum revenue ≠ broad employment; diversification reduces volatility.
- Integration gains need infrastructure, rules and adjustment support.

#### Practice exercises
1. Why is oil dependence risky? Two channels. 2. Informal economy one benefit, one cost. 3. ECOWAS vs AfCFTA scope. 4. Value addition example in agriculture.
**Answers:** 1. Price volatility hits revenue/exchange rate; few direct jobs/enclave. 2. Livelihood/flexibility; no protection/finance/tax. 3. West Africa vs continent-wide. 4. Cocoa beans→cocoa butter/chocolate; cassava→starch/flour (any).

### Examination Depth: Diagram, Calculation and Evaluation Drills (Weeks 1–9)
**Week 1–2 consumer drills.** Diagram discipline: IC axes goods, budget line intercepts labelled, equilibrium tangency marked E, higher IC unreachable, lower IC suboptimal. Income rise: parallel shift, new equilibrium higher IC (normal goods). Price fall: rotation, quantity of cheaper good usually rises — substitution effect (relatively cheaper) plus income effect (real income up) in outline; inferior/Giffen exceptions named only where syllabus requires. Evaluation: ordinal approach avoids measuring utils but still assumes rational consistent preferences and known prices/income.
**Week 3 welfare drills.** Negative externality diagram: MPC, MSC above it, MSB/MPB demand, market output Qm > social optimum Qs; tax equal to external cost at optimum internalises (outline). Positive externality: MSB>MPB, market underprovides, subsidy. Public good free-rider: each waits for others to pay, market underprovides to zero — government funding via taxation solves collection, creates tax distortion. Merit good: information failure/myopia, subsidy/provision/nudge; demerit: tax/regulation/advertising ban, watch smuggling/regressive burden.
**Week 4–5 policy drills.** Budget arithmetic: revenue/expenditure/deficit as % of GDP for scale — illustrative GDP ₦200trn, deficit ₦10trn = 5% of GDP. Debt sustainability: debt service/revenue ratio matters more than debt headline; borrowing in foreign currency adds exchange-rate risk. Policy mix: fiscal expansion + monetary tightening conflict (government spends, central bank raises rates, crowding out, debt cost up) vs coordinated disinflation. Supply-side policies: infrastructure, education, competition, deregulation where safe, tax simplification — slow but raise capacity without demand inflation.
**Week 6 trade drills.** Opportunity-cost table method: always state per unit, compare, specialise lower cost, choose exchange ratio between costs, verify both gain vs autarky quantities. Tariff diagram outline: world price, tariff raises domestic price, domestic output up, consumption down, imports shrink, government revenue rectangle, deadweight loss triangles — label gainers (domestic producers/government) and losers (consumers). Quota similar but revenue to licence holders/foreign exporters depending allocation.
**Week 7 BOP/exchange drills.** Classify transactions: oil export (goods credit), imported machinery (goods debit), tourist spending in Nigeria (services credit), profit repatriation (income debit), diaspora remittance (transfer credit), FDI into factory (financial inflow). Exchange calculation both directions: naira per dollar up = depreciation; dollar value of naira = 1/rate. Marshall-Lerner outline: depreciation improves trade balance only if export/import demand sufficiently elastic, with J-curve delay — name only if syllabus depth requires, mechanism always.
**Week 8 development drills.** HDI interpretation: high GDP per capita with low life expectancy/education gives lower HDI than income alone suggests. Lorenz curve: cumulative income share vs population share, diagonal equality, bow below = inequality; Gini area ratio outline. Poverty strategy evaluation: cash transfers (immediate, targeting/fiscal cost), education/health (long-run capability), infrastructure/jobs (growth), social protection floors — combine, sequence, fund sustainably.
**Week 9 Nigeria/integration drills.** Diversification audit: list export/revenue sources, concentration risk, value-addition stage, constraint (power/finance/logistics/skills/standards), policy remedy. AfCFTA readiness: standards/certification, customs efficiency, transport corridors, rules of origin documentation, SME finance, adjustment support for displaced workers/industries. Integration evaluation must separate short-run adjustment cost from long-run market/specialisation gain, and distribution among regions/groups.
**Essay method.** Define terms, diagram/calculation where apt, mechanism chain (cause → market/policy response → outcome), Nigerian example, evaluation (magnitude, time lag, who gains/loses, assumptions, alternative policy), conclusion judgement. Objective: watch "except/not", direction words (appreciation/depreciation, surplus/deficit), and units (% vs percentage points: inflation 20%→25% is +5 percentage points, +25% relative).'),
(10, 'Revision and mock practice (original, WAEC/NECO style)', '["10", "Revision and mock practice (original, WAEC/NECO style)", "All"]'::jsonb, '### Week 10 — Revision/mock
- Objective, structured, diagram/calculation questions with answers.', '**TOPIC:** Mixed practice; attempt before answers. Label diagrams.

#### Mock A — Objective
1. Total utility is at a maximum when marginal utility is A.rising B.zero C.negative D.equal price
2. Consumer equilibrium condition: A.TU equal B.MU/P equal C.prices equal D.income zero
3. Budget line slope: A.−Pₓ/P_y B.P_y/Pₓ C.income D.MRS always
4. Profit max where A.TR=TC B.MR=MC C.AR=AC D.MC minimum
5. Public good feature: A.excludable B.rival C.non-excludable/non-rival D.always private
6. Progressive tax: % of income A.falls B.rises with income C.flat D.zero
7. CBN tightens by A.lowering reserve ratio B.raising policy rate C.printing money D.cut taxes
8. Comparative advantage based on A.absolute output B.opportunity cost C.population D.currency
9. Current account excludes A.goods B.services C.remittances D.FDI
10. HDI excludes directly A.life expectancy B.education C.income D.military spending

#### Mock B — Structured/calculation
11. Income ₦4,000, X ₦400, Y ₦200: budget equation/intercepts; is 5X+10Y affordable? 12. Exports 30, imports 38, services −2, income −1, transfers +5 ($bn illustrative): current account. 13. A: 16 tea or 8 coffee; B: 9 tea or 9 coffee: comparative advantages with opportunity costs. 14. Explain stagflation policy dilemma. 15. Two benefits, two challenges of AfCFTA for Nigeria.

#### Answers
1 B. 2 B. 3 A. 4 B. 5 C. 6 B. 7 B. 8 B. 9 D (financial account). 10 D.
11. 400X+200Y=4000; intercepts 10X,20Y; 5X+10Y=2000+2000=4000 exactly affordable.
12. Goods −8; total −8−2−1+5=−6 ($bn deficit).
13. Tea cost A 0.5 coffee, B 1 coffee → A tea; coffee cost A 2 tea, B 1 tea → B coffee.
14. Inflation calls tightening, unemployment loosening; demand policy worsens one; supply-side needed.
15. Larger market/specialisation/bargaining; tariff revenue loss/competition/infrastructure (reasoned).
Technique: define, diagram labelled, mechanism chain, Nigerian example, evaluation (who gains/loses, limits) — list alone earns part marks.

## Appendix: Key Terms, Diagrams and Revision Checklist
Utility satisfaction; TU total, MU marginal; consumer equilibrium MU/P equal; indifference curve equal satisfaction; budget line combinations costing exactly income (boundary of affordable set); MRS substitution rate; MR/MC marginal revenue/cost, profit max MR=MC; normal profit TR=TC, supernormal TR>TC; externality third-party effect; public good non-excludable/non-rival; merit/demerit goods; direct/indirect tax; progressive/proportional/regressive; capital/recurrent expenditure; budget deficit flow, public debt stock; fiscal policy spending/tax, monetary policy central bank credit; comparative advantage lower opportunity cost; terms of trade export/import price index; tariff tax, quota quantity limit; balance of payments external transactions record; current account goods/services/income/transfers; appreciation currency stronger, depreciation weaker; real GDP inflation-adjusted; HDI health/education/income; poverty absolute/relative/multidimensional; diversification broadening production/exports; ECOWAS West Africa, AfCFTA continental trade.
Diagram checklist: axes labelled, curves named, equilibrium marked, shift vs movement distinguished, gainers/losers identified, explanation below diagram. Calculation checklist: opportunity cost per unit, budget intercepts, deficit/GDP, current account sum, exchange conversion direction, per capita growth. Essay checklist: define, mechanism, Nigerian example, evaluation, conclusion. Verify current Nigerian statistics/policy settings before quoting; illustrative numbers in notes are for method.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'economics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'citizenship-heritage-studies', 'Citizenship and Heritage Studies', 'social', 5, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles/scope/ceilings not verified document-by-document against live official NERDC revised curriculum in this run. Re-check official document and school approved scheme/textbook before printing; record differences as MOA adaptation.\n> 2. Constitutional references: Constitution of the Federal Republic of Nigeria 1999 (as amended). Verify section numbers/amendments in current official text; do not teach from memory of older constitutions. Current national anthem \"Nigeria, We Hail Thee\" (re-adopted 29 May 2024).\n> 3. Whether/how WAEC/NECO examine this subject in a given year and paper pattern must be confirmed; practice is WAEC-style, not a claim about a specific year.\n> 4. Ethnic/religious/traditional content factual and respectful; examples illustrative, never rank cultures/religions.\n> 5. Current-affairs facts (office holders, election dates, agency heads, treaty status) change — verify before teaching; notes use offices/institutions, not named current holders.\n> 6. SS1 Second Term coverage assumed from SS1 source; verify against school SS1 scheme so overlap/gaps are confirmed, not assumed. Security roles outline: verify current statutes/regulations (Police Act 2020, Armed Forces Act, state vigilance/community-policing laws) and school safeguarding rules.\n> 7. Confirm school position/consent/safeguarding for community service, voter education, heritage visits, guest speakers.\n> 8. Rights/security content: teach lawful civic action and safeguarding routes; never encourage confrontation with armed actors or unlawful protest. School management/policy first."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Constitution and Constitutionalism', '["1", "Constitution and Constitutionalism", "Explain supremacy, types, amendment, constitutionalism vs mere constitution", "Constitution extract study", "Constitution, chart"]'::jsonb, '- **Week 1 — Constitution/Constitutionalism:** Meaning, written/unwritten, rigid/flexible, supremacy (s.1 outline), amendment outline, constitutionalism, unconstitutional government.', 'TOPIC: The supreme law and the practice of limiting power by law
Meaning: A **constitution** is the fundamental law establishing government institutions, distributing power, and protecting rights. **Constitutionalism** is government actually conducted within constitutional limits — power limited, rights respected, courts obeyed. A country may possess a constitution document yet lack constitutionalism if rulers ignore it. SS1 rule of law now gains its source: in Nigeria, the 1999 Constitution (as amended) is supreme; any law inconsistent with it is void to extent of inconsistency (section 1 outline — verify official text).

Types and features:
1. Written (single codified document, Nigeria/USA) vs unwritten/uncodified (statutes, conventions, court decisions, UK outline). Written does not automatically mean rigid.
2. Rigid (special amendment procedure, Nigeria/federal systems) vs flexible (amended like ordinary law). Rigidity protects rights/federal bargain but can slow needed reform.
3. Federal vs unitary constitution by power distribution (Week 4); presidential vs parliamentary by executive-legislature relation (Week 3).
4. Amendment in Nigeria requires special legislative majorities and state approval for many provisions (section 9 outline — verify exact thresholds/procedure in official text before teaching numbers). Constitutions also change by judicial interpretation and convention, within limits.

```
CONSTITUTION (document)  +  obedience by rulers/citizens  =  CONSTITUTIONALISM
        |                                                        |
   supremacy, rights,                              limited power in practice
   institutions                                    courts obeyed, elections held
```

Constitutionalism safeguards: independent judiciary, free press/civil society, periodic elections, separation of powers, rights enforcement, civic education. Threats: military intervention (historical), disobedience of court orders, emergency powers abused, amendment for personal tenure, weak institutions. Emergency provisions exist for genuine crises with legislative/judicial controls outline — emergency is inside constitution, not above it.

Summary:
- Constitution = fundamental law; constitutionalism = limited government in practice.
- Supremacy means inconsistent laws/acts are void.
- Rigidity protects but must still allow lawful reform.

Practice:
1. Distinguish constitution/constitutionalism. 2. Written vs rigid — can written be flexible? 3. Two safeguards of constitutionalism. 4. Why amendment thresholds matter?
Answers: 1. Document vs practice of obeying limits. 2. Yes; written describes form, rigid describes amendment difficulty. 3. Independent courts, elections, free press (any two). 4. Prevents temporary majority/ruler changing fundamental rules easily.'),
(2, 'Fundamental Human Rights and Duties', '["2", "Fundamental Human Rights and Duties", "State rights, limits, enforcement routes, citizen duties", "Scenario rights clinic", "Chart, scenarios"]'::jsonb, '- **Week 2 — Rights/Duties:** Chapter IV outline, generations of rights outline, limits, courts/NHRC/Legal Aid outline, duties, rights of others.', 'TOPIC: Rights every person holds, their lawful limits, and how to enforce them
Meaning: **Fundamental human rights** are basic rights protected by Chapter IV of the 1999 Constitution (sections 33–46 outline): life, dignity (no torture/inhuman treatment/slavery/forced labour outline), personal liberty, fair hearing, privacy, thought/conscience/religion, expression/press, peaceful assembly/association, movement, freedom from discrimination, property — verify exact list/wording officially. SS1 met rights as citizenship content; SS2 studies enforcement and limits.

Limits and duties:
1. Most rights are qualified: law may restrict for public order, morality, health, rights of others (e.g. expression does not protect incitement/defamation; movement may be restricted by lawful court order/quarantine). Right to life exceptions in constitution outline (lawful sentence, defence, suppression of riot/insurrection as text provides) — teach from official text, sensitively.
2. Rights carry duties: obey law, pay tax, respect others'' rights, protect public property/environment, vote responsibly, defend country when lawfully called, respect symbols. My freedom ends where another''s begins.
3. Generations outline: civil/political (life, vote), socio-economic/cultural (education, health — often directive principles in Chapter II, generally non-justiciable outline), solidarity (development, environment). Distinguish enforceable rights from policy objectives; debate continues.

Enforcement routes (lawful, in outline):
1. Courts: fundamental-rights enforcement procedure, judicial review; Legal Aid Council outline for indigent persons; pro bono/civil society support.
2. National Human Rights Commission (NHRC): receives complaints, investigates, promotes rights — verify current powers.
3. Ombudsman/Public Complaints Commission, legislature petitions, media/civil society advocacy — lawful pressure, not mob action.
4. School level: report bullying/abuse to trusted teacher/management, safeguarding policy; preserve evidence safely, tell parent/guardian.

```
RIGHT -> threatened? -> lawful route: report -> NHRC/court/ombudsman
       -> remedy: release, compensation, injunction, apology, policy change
Never: self-help violence. Rights of others limit every right.
```

Summary:
- Chapter IV rights are enforceable; most are qualified by law.
- Enforcement through courts/NHRC/lawful advocacy, with duties attached.

Practice:
1. Name four Chapter IV rights. 2. Why is free expression not absolute? 3. Two enforcement routes. 4. One duty matching right to property.
Answers: 1. Life, liberty, fair hearing, expression (any four). 2. Defamation/incitement/public order limits protect others. 3. Court action, NHRC complaint (any two). 4. Respect others'' property; no theft, trespass or vandalism; lawful acquisition only with due process/compensation as constitution provides.'),
(3, 'Organs of Government and Separation of Powers', '["3", "Organs of Government and Separation of Powers", "Distinguish legislature/executive/judiciary, checks and balances", "Institution mapping", "Chart"]'::jsonb, '- **Week 3 — Organs/Separation:** National Assembly/state houses, executive, judiciary, checks/balances, judicial independence, rule-of-law link applied.', 'TOPIC: Legislature makes law, executive implements, judiciary interprets — each checking the others
Meaning: **Separation of powers** distributes government functions among legislature, executive and judiciary so power is not concentrated. **Checks and balances** let each organ restrain others lawfully. Nigeria operates presidential system outline: separately elected president, fixed terms, ministers not legislators.

Organs in Nigeria (outline, verify composition):
1. Legislature: National Assembly (Senate + House of Representatives) federal law, budget approval, oversight, impeachment process; State Houses of Assembly state laws. Functions: lawmaking, representation, scrutiny of executive, approval of appointments/loans outline.
2. Executive: President/Vice-President, ministers, agencies (federal); Governor/deputy/commissioners (state); local chairmen/vice-chairmen (with supervisory councillors and appointed secretary) as executive; elected councillors form the local legislative council. Implements law/policy, commands armed forces (president as commander-in-chief outline), conducts foreign affairs, assents to bills or veto subject to legislative override outline.
3. Judiciary: Supreme Court, Court of Appeal, Federal/State High Courts, magistrate/customary/sharia courts outline by jurisdiction. Interprets constitution/laws, settles disputes, judicial review declares unconstitutional acts void. Independence protected by appointment/tenure/remuneration provisions outline — verify.

Checks examples: legislature overrides veto/impeaches/controls budget; executive assents, appoints judges subject to confirmation outline; judiciary reviews laws/executive action; legislature confirms ministerial/judicial nominees outline. Separation is not isolation: organs must cooperate to govern; gridlock and executive dominance are opposite failures.

```
LEGISLATURE --makes law/budget/oversight--> EXECUTIVE --implements--> CITIZENS
     ^                                            |
     |________ judicial review / disputes ________|
                         JUDICIARY interprets constitution for all
```

Summary:
- Three organs, distinct functions, mutual checks.
- Judicial independence and legislative oversight prevent concentration.

Practice:
1. Which organ: passes budget, assents bills, declares law unconstitutional? 2. Two checks on executive. 3. Separation vs checks difference. 4. Why fixed presidential term matters?
Answers: 1. Legislature approves; executive assents; judiciary declares. 2. Budget control, impeachment, judicial review, confirmation (any two). 3. Distribution of functions vs restraints between organs. 4. Prevents indefinite tenure, regular accountability through election.'),
(4, 'Federalism and Local Government in Nigeria', '["4", "Federalism and Local Government in Nigeria", "Explain tiers, revenue, local functions, federalism challenges", "Tier-function matching", "Map/chart"]'::jsonb, '- **Week 4 — Federalism/Local Govt:** Federal/state/local tiers, exclusive/concurrent/residual outline, revenue allocation principles, local functions, challenges/reform debate.', 'TOPIC: Sharing power and revenue among federal, state and local tiers
Meaning: **Federalism** divides powers constitutionally between central and state governments, each supreme in its sphere. Nigeria: federal government, 36 states + Federal Capital Territory, 774 local government areas (verify current numbers officially before printing). SS1 unity/integration now meets institutional design.

Division of powers (outline):
1. Exclusive legislative list: federal only (defence, currency, foreign affairs, immigration outline).
2. Concurrent list: both federal/state (education, health outline areas — verify items).
3. Residual: states (matters not listed). Local government functions in Fourth Schedule outline: markets, motor parks, primary health/education participation, local roads, refuse — verify.
4. Revenue allocation: federation account shared by formula; principles debated include derivation (producing areas), equality of states, population, landmass/terrain, internal revenue effort, need. Fiscal federalism tension: states/localities want more revenue/autonomy; federation needs funds for national duties. Resource control, state police, local government autonomy are live reform debates — teach arguments both sides, verify current law/status.

Federalism benefits/challenges:
Benefits: unity in diversity, government closer to people, policy experimentation, minority protection through states. Challenges: duplication/cost, intergovernmental conflict, unequal state capacity, ethnic/state-of-origin tensions, local government weakness/funding control disputes. Citizenship implication: indigene/settler distinctions in access to opportunities conflict with constitutional citizenship/non-discrimination ideals — discuss lawfully and respectfully, verify current law/policy.

```
FEDERAL (defence, currency, foreign) 
   |  concurrent (education, health outline)
STATE (residual matters)
   |
LOCAL (markets, primary services, local roads outline)
Revenue shared; autonomy + accountability must grow together.
```

Summary:
- Exclusive/concurrent/residual lists divide lawmaking.
- Revenue/autonomy debates are federalism in action; verify current formula/law.

Practice:
1. Exclusive vs concurrent example. 2. Two local government functions. 3. Two revenue allocation principles. 4. One benefit, one challenge of federalism.
Answers: 1. Defence/currency; education/health outline. 2. Markets, local roads, refuse, primary health participation (any two, verify schedule). 3. Derivation, equality, population, need (any two). 4. Unity in diversity/closeness; cost/conflict/unequal capacity.'),
(5, 'Political Parties, Pressure Groups, Media and Digital Citizenship', '["5", "Political Parties, Pressure Groups, Media and Digital Citizenship", "Compare parties/groups, evaluate media/digital conduct", "Source-evaluation exercise", "Sample posts (specimen)"]'::jsonb, '- **Week 5 — Parties/Groups/Media/Digital:** Party functions/types, pressure groups, public opinion, mass media roles, misinformation, digital citizenship/ethics/law outline.', 'TOPIC: Organised voices between citizen and government — offline and online
Meaning: A **political party** organises to win elections and govern on a programme. A **pressure/interest group** seeks influence policy without seeking office itself. **Public opinion** is aggregated citizen views; **mass media** inform, educate, entertain, watchdog. SS1 elections/accountability now gain the organisations that mobilise them.

Parties and groups:
1. Party functions: recruit candidates, aggregate interests, manifesto/policy, mobilise voters, form government/opposition, political education. Healthy parties: internal democracy, clear ideology/programme, peaceful competition, acceptance of lawful results. Pathologies: godfatherism, vote buying, ethnic/religious mobilisation, violence, defection without principle — discuss factually.
2. Pressure groups: trade unions, professional bodies, student unions, faith/community associations, NGOs, business groups. Methods lawful: lobbying, petitions, research, media advocacy, peaceful protest within law, court action. Difference: parties seek power, groups seek influence.
3. Media watchdog: investigate corruption, give voice, set agenda; risks misinformation, sensationalism, ownership/political capture, trial by media. Verify before sharing: source, date, evidence, other reputable reports, official response.

Digital citizenship:
1. Rights online (expression, privacy, access) with duties: no cyberbullying, hate speech, fraud, impersonation, non-consensual image sharing; respect copyright; protect passwords/personal data; think before posting — screenshots outlive deletion.
2. Misinformation/disinfomation: false content spread without/with intent to deceive. Pause-check-share discipline; algorithms reward outrage, not truth.
3. Law outline: Cybercrimes Act, Nigeria Data Protection Act 2023, electoral law on false election information — verify current provisions; school ICT policy applies. Report abuse to platform/trusted adult/authorities as appropriate; preserve evidence safely.

```
CITIZEN -> party (seek office) ----> GOVERNMENT
        -> pressure group (influence) -> policy
        -> media/digital (inform/watchdog) -> public opinion -> accountability
Verify source/date/evidence before believing or sharing.
```

Summary:
- Parties seek office; pressure groups influence; media watch and inform.
- Digital rights require digital duties; verify before sharing.

Practice:
1. Party vs pressure group difference, example each (generic). 2. Two lawful pressure-group methods. 3. Three checks before sharing viral claim. 4. Two digital-citizenship duties.
Answers: 1. Win elections/govern vs influence policy; party vs union/NGO. 2. Petition, lobbying, peaceful protest, court (any two). 3. Source, date, corroboration, official response (any three). 4. No bullying/fraud, protect data, respect copyright (any two).'),
(6, 'Electoral Systems and Electoral Reform', '["6", "Electoral Systems and Electoral Reform", "Compare FPTP/PR, explain INEC, malpractice, reform, participation", "Results simulation", "Simulation cards"]'::jsonb, '- **Week 6 — Electoral Systems/Reform:** FPTP, proportional representation, two-round outline, INEC functions, voter registration/education, malpractice, reform, apathy.', 'TOPIC: How votes become seats, and how elections earn trust
Meaning: An **electoral system** converts votes into winners/seats. SS1 traced voting steps; SS2 compares systems and reform. INEC (Independent National Electoral Commission) conducts federal/state elections outline; state electoral commissions conduct local elections outline — verify current law.

Systems compared:
1. **First-past-the-post (FPTP/simple plurality):** candidate with most votes in constituency wins (Nigeria legislative/presidential plurality with constitutional spread requirements for president/governor outline — verify). Strengths: simple, clear winner, constituency link. Weakness: wasted votes, seat share may distort vote share, minorities underrepresented.
2. **Proportional representation (PR):** seats share approximates vote share, often party lists. Strengths: fairness/inclusion. Weakness: fragmented coalitions, weaker constituency link, list control by party.
3. Two-round/runoff and alternative vote outline: majority-seeking systems, cost/complexity trade-offs.
**Simulation:** 100 voters, parties A45 B35 C20 in one seat FPTP: A wins seat with 45% (55 voted otherwise). In 10-seat PR district approx A5? Exact allocation method matters: 45% of 10=4.5 seats — rounding formula decides 4 or 5; state method. Lesson: system shapes representation, no system neutral.

Reform and participation:
Malpractice: vote buying, ballot stuffing/snatching, result falsification, intimidation, underage/multiple voting, misinformation. Remedies: biometric accreditation, electronic transmission of results as law provides (verify current Electoral Act), transparent collation, election petitions/tribunals, prosecution, voter education, party internal reform. Voter apathy causes: distrust, hardship, violence fear, belief vote doesn''t count; remedies: credible process, civic education, accessible registration/polling, youth engagement. Citizen duties: register when eligible, vote peacefully, no selling vote, accept lawful results, use courts for disputes.

```
FPTP: most votes in constituency -> winner takes seat
PR:   vote share approx seat share (list/rounding method matters)
Trust = credible register + transparent process + lawful dispute route
```

Summary:
- FPTP simple/distorting; PR fairer/fragmenting; state trade-off.
- Reform combines technology, law, prosecution and citizen conduct.

Practice:
1. FPTP winner with votes A40 B35 C25? Majority? 2. PR strength/weakness. 3. Two malpractice forms, two remedies. 4. Two causes of apathy.
Answers: 1. A wins plurality, not majority (>50). 2. Seat-vote fairness; coalition fragmentation/list control. 3. Vote buying, falsification; biometrics, prosecution, tribunals, education (any). 4. Distrust, fear, hardship, low efficacy (any two).'),
(7, 'National Identity, Symbols and Heritage Preservation', '["7", "National Identity, Symbols and Heritage Preservation", "Explain identity/symbols, preservation institutions/methods, threats", "Heritage audit", "Photos/chart"]'::jsonb, '- **Week 7 — Identity/Heritage Preservation:** National identity/values, symbols/anthem/pledge, tangible/intangible heritage, museums/archives/UNESCO outline, threats, community role.', 'TOPIC: Who we are together, and keeping what ancestors left for descendants
Meaning: **National identity** is shared belonging/loyalty transcending ethnic/religious/state identities without erasing them — unity in diversity (SS1) expressed in symbols, values, history and heritage. **Heritage** is inherited tangible/intangible legacy: sites, objects, languages, music, festivals, crafts, oral traditions, knowledge systems.

Symbols and values (verify official descriptions):
National flag (green-white-green), coat of arms, national anthem "Nigeria, We Hail Thee", national pledge, currency, national honours outline. Symbols demand respectful treatment by law/custom outline; national motto is "Unity and Faith, Peace and Progress"; pledge values include faithfulness, loyalty, honesty, service, defence of unity, and upholding honour and glory — teach pledge from official wording. Identity built by fair treatment, shared institutions, common language of wider communication alongside mother tongues, national service (NYSC outline), sports/culture, truthful history teaching.

Preservation:
1. Institutions outline: National Commission for Museums and Monuments, National Archives, state cultural agencies, universities, community/traditional custodians; UNESCO World Heritage listing recognises outstanding universal value (Nigerian sites include Sukur Cultural Landscape and Osun-Osogbo Sacred Grove — verify current list/status).
2. Methods: documentation/inventory, conservation/restoration by specialists, museum storage/display, digital recording (with community consent), teaching languages/crafts, heritage tourism managed for community benefit, laws against illicit export/looting outline.
3. Threats: neglect, urbanisation/development without assessment, looting/illicit trade, conflict, climate/flood/fire, language loss, commercialisation distorting sacred practice. Preservation balances use and protection; communities whose heritage it is must consent/benefit, sacred/restricted knowledge respected.

```
HERITAGE: tangible (sites, objects) + intangible (language, music, craft, oral)
Preserve: document -> conserve -> teach -> community benefit
Threats: neglect, looting, development, climate, language loss
```

Summary:
- Identity unites without erasing diversity; symbols embody values.
- Preservation needs documentation, specialists, law and community consent.

Practice:
1. Tangible/intangible heritage example each. 2. Two preservation methods. 3. Two threats. 4. Why community consent matters?
Answers: 1. Historic site/object; language/festival/craft. 2. Inventory, conservation, museum, digital recording, teaching (any two). 3. Neglect, looting, development, climate (any two). 4. Heritage belongs to community; sacred knowledge/rights/benefit.'),
(8, 'Conflict, Peacebuilding, Security and Youth Nation-Building', '["8", "Conflict, Peacebuilding, Security and Youth Nation-Building", "Explain conflict causes, peace methods, lawful security roles, youth contribution", "Peace-plan design", "Scenario cards"]'::jsonb, '- **Week 8 — Conflict/Peace/Security/Youth:** Conflict types/causes, dialogue/mediation, peacebuilding, security agencies lawful roles outline, cultism/social vices prevention, youth service/enterprise.', 'TOPIC: Handling disagreement without violence; young citizens as builders
Meaning: **Conflict** is clash of interests/values/perceptions; conflict itself is normal, violence is failure to manage it. **Peacebuilding** addresses causes and rebuilds relationships/institutions, beyond stopping fighting (peacekeeping/ceasefire outline). SS1 unity/corruption now meet practical peace.

Causes and responses:
1. Causes interact: resource competition (land/water/jobs), ethnic/religious tension manipulated, political exclusion, injustice/corruption, rumour/misinformation, unemployment, arms proliferation, climate pressure on livelihoods. Diagnose cause before prescribing.
2. Peaceful methods: dialogue, negotiation, mediation (neutral third party), arbitration, courts, traditional/religious peace mechanisms outline, restorative justice, early-warning/community peace committees. Skills: listen, separate person from problem, interests not positions, verify rumours, agree/record/follow up.
3. Security: lawful roles outline — police internal law/order, armed forces external defence/aid to civil authority as constitution provides, intelligence, immigration/customs, civil defence; community policing/vigilance within law, report crime/suspicious activity to authorities, never mob justice. Citizens support security by information, obedience to lawful instructions, no harbouring criminals, no spreading panic.

Youth and social vices:
Cultism, drug abuse, cyber-fraud, examination malpractice, thuggery destroy lives/futures and citizenship. Prevention: positive peer groups, mentoring, sports/arts/enterprise skills, counselling, reporting recruitment/threats to trusted adults/authorities, school rules/law consequences. Youth nation-building: education, volunteering/community service, enterprise/job creation, voter education, peace advocacy, environmental action, digital innovation with ethics. Leadership begins with followership duties learned SS1: integrity in small trusts.

```
Conflict cause -> dialogue/mediation/court -> agreement -> follow-up = peacebuilding
Rumour? Verify before acting/sharing. Threat? Trusted adult/authorities, safety first.
```

Summary:
- Manage conflict early by cause; violence/mob justice never civic duty.
- Youth build nation through integrity, skills, service and peace advocacy.

Practice:
1. Conflict vs violence difference. 2. Mediation vs arbitration outline. 3. Two lawful citizen security roles. 4. Two youth nation-building actions.
Answers: 1. Disagreement/clash vs physical harm as method. 2. Mediator facilitates agreement; arbitrator decides. 3. Report crime, obey lawful instructions, community policing within law (any two). 4. Volunteering, enterprise, voter education, peace advocacy (any two).'),
(9, 'Nigeria in the World and Global Citizenship', '["9", "Nigeria in the World and Global Citizenship", "Explain foreign policy, ECOWAS/AU/UN, diaspora, SDGs", "Organisation matching", "Map/chart"]'::jsonb, '- **Week 9 — Nigeria in World:** Foreign policy objectives/principles outline, ECOWAS/AU/UN/Commonwealth outline, diaspora, global citizenship/SDGs, Nigeria image.', 'TOPIC: Foreign policy, regional/continental/global bodies, diaspora and shared planet
Meaning: **Foreign policy** is state''s strategy toward other states/international bodies: protect sovereignty/security, promote trade/investment, citizens abroad, African unity, world peace, national image — outline objectives, verify current policy statements. **Global citizenship** extends responsibility beyond borders: human rights, environment, peace, development.

Organisations (outline, verify current status/membership):
1. **ECOWAS:** West African integration, free movement/trade, peace/security interventions/standby arrangements outline.
2. **African Union (AU):** continental unity, peace/security, development agenda (Agenda 2063 outline), AfCFTA trade.
3. **United Nations (UN):** peace/security (Security Council), development/humanitarian agencies, human rights; Nigeria as member state/contributor to peacekeeping outline.
4. Commonwealth, OPEC and other bodies outline by interest. Membership brings benefits (market, voice, support) and obligations (dues, treaties, standards).

Diaspora and SDGs:
Nigerians abroad remit money, skills, networks; government diaspora engagement/consular protection outline; citizens abroad obey host laws, represent country well; dual citizenship rules SS1 applied. **Sustainable Development Goals:** 17 global goals to 2030 (poverty, hunger, health, education, gender equality, clean water/energy, decent work, climate, peace/justice outline) — local action (school sanitation, tree planting, girls'' education support, waste management) connects to global goals. National image: every citizen/leader conduct abroad/online shapes reputation; truthful promotion, not propaganda.

```
NIGERIA -> ECOWAS (West Africa) -> AU/AfCFTA (Africa) -> UN (world)
Global citizen: rights + environment + peace, local action, global effect
```

Summary:
- Foreign policy protects interests/values through bilateral/multilateral action.
- ECOWAS/AU/UN scopes differ; SDGs link local duty to global goals.

Practice:
1. ECOWAS/AU/UN scope each. 2. Two foreign-policy objectives. 3. Diaspora two contributions. 4. One SDG, one local school action.
Answers: 1. West Africa; Africa; world. 2. Security/sovereignty, trade, citizens abroad, African unity, peace (any two). 3. Remittances, skills/networks, investment. 4. E.g. clean water — maintain school water points, hygiene club.

## Examination Depth: Case Scenarios and Civic Action (Weeks 1–9)
**Week 1 scenario.** A state law conflicts with constitutional right; court declares law void; governor refuses compliance claiming popularity. Analysis: supremacy, judicial review, constitutionalism requires obedience even by popular rulers; lawful routes appeal/amendment, not defiance. Popularity does not amend constitution.
**Week 2 scenario.** Student detained by school security beyond school hours without parent/guardian informed; another student posts false theft accusation online. Rights: liberty/fair hearing/dignity, reputation/privacy, expression limited by defamation; routes parent/guardian, school management/safeguarding, NHRC/court where appropriate; evidence preserved, no retaliation/mob action. Distinguish school discipline within policy/law from unlawful detention/punishment.
**Week 3 scenario.** Legislature passes bill, president withholds assent, legislature overrides by required majority (verify procedure), executive agency refuses implement, court orders compliance. Map each check: veto, override, judicial review; separation with cooperation; refusal breaks constitutionalism. Oversight hearing vs lawmaking vs adjudication distinguished.
**Week 4 scenario.** Local council wants market fees for primary health centre; state controls local funds; federal grant tied to health. Analyse tiers, Fourth Schedule outline, revenue/autonomy/accountability triangle: autonomy without audit risks misuse, control without autonomy weakens local democracy. Reform proposals evaluated both sides.
**Week 5 scenario.** Viral post claims election postponed, screenshot no source/date; party supporters share, pressure group demands clarification, media verifies with electoral commission. Digital citizenship: pause, source/date/corroboration, official channel; parties/groups/media roles distinguished; false election information legal/ethical consequences outline.
**Week 6 simulation.** Class election three candidates, 60 votes A28 B20 C12: FPTP A wins 46.7% plurality; runoff A vs B redistributes C preferences (simulate second choices) may change winner; PR for 10 seats approx A5 B3 C2 by largest remainder check: quotas 4.67/3.33/2.0 → floors 4/3/2=9, extra seat largest remainder A → 5/3/2. System choice changes representation/legitimacy — state method/rounding.
**Week 7 heritage audit.** School/community audit: list tangible/intangible heritage, custodian, condition, threat, documentation status, consent needed, preservation action, benefit to community. Sacred/restricted items recorded only with custodian permission, location of vulnerable artefacts not publicised where looting risk. Language documentation: record elders with consent, transcribe, teach younger learners, archive copies safely.
**Week 8 peace plan.** Farmer-herder/resource, school prefect election, or market-space dispute scenario (fictional): stakeholders, interests, rumour check, dialogue/mediation steps, agreement, monitoring, escalation to lawful authorities if violence threatened. Safety first: learners never intervene physically in violent conflict; trusted adults/authorities.
**Week 9 global-local project.** Map one SDG to school/community action, ECOWAS/AU/UN body relevant, diaspora/community partner, measurable outcome, cost, safeguarding, report. Example clean water: hygiene club, water-point maintenance log, local government health department, outcome fewer broken taps/days without water. Global citizenship measured by local responsibility.
**Essay method.** Define, constitutional/institutional basis, Nigerian example, balance arguments, citizen action lawful, conclusion judgement. Objective: distinguish similar pairs — constitution/constitutionalism, party/pressure group, FPTP/PR, mediation/arbitration, tangible/intangible, ECOWAS/AU/UN scope. Verify current office holders/dates/law before examination; institutions and principles endure longer than headlines.'),
(10, 'Revision', '["10", "Revision", "Answer WAEC-style questions Weeks 1–9", "Timed practice", "Practice paper"]'::jsonb, '- **Week 10 — Revision:** No new topic; mixed objective/essay with answers/technique.', 'TOPIC: WAEC-style practice across Weeks 1–9; no new topic. Attempt before answers.

Mock A — Objective:
1. Constitutionalism means A.having document B.government within limits C.military rule D.one party
2. Supreme law in Nigeria: A.party manifesto B.1999 Constitution as amended C.custom D.decree
3. Chapter IV protects mainly A.fundamental rights B.tax rates C.party rules D.local boundaries
4. Organ interpreting constitution: A.executive B.legislature C.judiciary D.civil service
5. Exclusive list matters are for A.local only B.federal only C.states only D.traditional rulers
6. Pressure group seeks A.office B.influence policy C.army command D.judicial seat
7. FPTP winner needs A.majority always B.most votes C.all votes D.PM approval
8. Intangible heritage: A.building B.language C.statue D.site
9. Mediation third party A.decides B.facilitates C.arrests D.taxes
10. ECOWAS scope: A.world B.Africa C.West Africa D.Europe

Mock B — Essay (outline answers):
11. "A constitution without constitutionalism is mere paper." Discuss. 12. Explain four checks among organs of government. 13. Compare FPTP and PR, recommend with reasons for a diverse federation. 14. Discuss heritage threats and preservation measures. 15. Youth roles in peacebuilding and nation-building.

Answers:
1 B. 2 B. 3 A. 4 C. 5 B. 6 B. 7 B. 8 B. 9 B. 10 C.
11. Define both; supremacy/rights/institutions vs obedience, courts, elections, press; threats; conclusion. 12. Budget/impeachment/override, assent/appointments, judicial review, confirmation — explain each. 13. Definitions, simulation/trade-offs, diversity inclusion vs governability, justified recommendation. 14. Tangible/intangible, threats, documentation/conservation/law/community consent/education. 15. Integrity, education/skills, service, peace advocacy, voter education, enterprise, digital ethics; challenges/support.
Technique: define, explain with Nigerian institutional examples, balance arguments, conclude judgement; verify current facts before examination.

## Appendix: Key Terms and Revision Checklist
Constitution fundamental law; constitutionalism limited government in practice; supremacy constitution above other laws; rigid/flexible amendment difficulty; fundamental rights Chapter IV; qualified right lawfully limited; judicial review courts declare unconstitutional acts void; separation of powers organ distribution; checks and balances mutual restraint; federalism constitutional power sharing; exclusive/concurrent/residual lists; fiscal federalism revenue/responsibility sharing; political party seeks office; pressure group seeks influence; public opinion aggregated views; digital citizenship online rights/duties; misinformation false content, disinformation deliberate falsehood; FPTP plurality winner; proportional representation seats by vote share; electoral malpractice illegal manipulation; national identity shared belonging; tangible/intangible heritage; preservation documentation/conservation/community consent; conflict clash of interests; mediation facilitated agreement, arbitration decided settlement; peacebuilding addressing causes/rebuilding; foreign policy external strategy; ECOWAS West Africa, AU Africa, UN world; diaspora citizens abroad; SDGs global goals to 2030.
Checklist: define pairs accurately, cite institution/constitutional basis in outline, Nigerian example, balance arguments, lawful citizen action, conclusion. Verify current law, office holders, election arrangements, heritage list and treaty status before teaching/examination. Respectful discussion of ethnic/religious/traditional matters; safeguarding and school policy govern visits, guests, community action and online activity.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'citizenship-heritage-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'biology', 'Biology', 'science', 6, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary Biology, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Biology.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical/alternative-to-practical requirements and permitted materials from the current syllabus. Week 10 teaches transferable technique, not predictions.\n- **Diagram standard:** all diagrams here are labelled monospace (ASCII/Unicode) teaching diagrams. In examinations students draw in pencil, large, with label lines ruled and labels written horizontally — never shading, never arrows on label lines.\n- **Human reproduction/health ceiling:** structure, function and hygiene only, taught factually and respectfully; no diagnosis, treatment or contraceptive instruction beyond naming methods in syllabus terms. School policy and parental guidance govern depth.\n- **Genetics language:** inherited conditions are described neutrally; never label a person by a condition, and never use class family histories as examples.\n- **Calculations** (reaction time, percentage/probability in crosses, population density, energy transfer) are teaching examples with verified arithmetic; show working and units.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Nervous coordination and sense organs', '["1", "Nervous coordination and sense organs", "Trace reflex arc; label neurone, eye, ear; explain accommodation", "Reaction-time practical; diagram drill", "Charts/models, rulers"]'::jsonb, '- **Week 1 — Nervous coordination:** CNS/PNS, neurone, synapse, reflex arc, brain, eye, ear, skin. Activities: Reaction time, diagrams. Resources: Charts, rulers.', 'TOPIC: Nervous coordination — neurones, reflexes, brain, eye and ear

Meaning: Coordination is the working together of body parts in response to stimuli. Nervous coordination uses electrical impulses along neurones and is fast and short-lived; hormonal coordination (Week 2) is slower and longer-lasting.

The nervous system and neurones:
1. A stimulus is a change detected by a receptor (e.g. light, sound, touch, temperature, chemicals). An effector is a muscle or gland that responds. The pathway is: stimulus → receptor → sensory neurone → central nervous system (CNS: brain and spinal cord) → motor neurone → effector → response.
2. A neurone (nerve cell) has a cell body with nucleus, dendrites receiving impulses, and a long axon carrying impulses away, often covered by a myelin sheath made by Schwann cells in the peripheral nervous system (oligodendrocytes in the CNS), with gaps called nodes of Ranvier where the impulse jumps, speeding conduction.
3. Sensory neurones carry impulses from receptors to CNS; motor neurones from CNS to effectors; relay (intermediate) neurones connect them inside the CNS.
4. At a synapse, the impulse crosses a tiny gap chemically: vesicles release neurotransmitter, which diffuses across and starts a new impulse in the next neurone. Synapses ensure one-way travel and allow integration of signals.
5. A reflex action is a rapid, automatic, involuntary response to a stimulus, protecting the body (withdrawing hand from hot object, blinking, knee jerk). Most reflex arcs, e.g. withdrawal from heat, include a relay neurone: receptor → sensory neurone → relay neurone in spinal cord → motor neurone → effector. The knee jerk is monosynaptic: receptor → sensory neurone → motor neurone → effector, with no relay neurone. The brain is informed but does not initiate the spinal reflex, so it is fast.
6. The brain: cerebrum (thought, memory, voluntary actions, senses), cerebellum (balance and coordination of movement), medulla oblongata (breathing, heartbeat, swallowing), hypothalamus (temperature, hunger/thirst, controls pituitary gland). The spinal cord conducts impulses and controls reflexes; both are protected by bone (skull, vertebrae), membranes (meninges) and cerebrospinal fluid.

**Labelled diagram 1 — reflex arc:**
```text
  hot object
     | stimulus
  [RECEPTOR in skin] --sensory neurone--> [SPINAL CORD: relay neurone]
                                                    |
                                              motor neurone
                                                    v
                                            [EFFECTOR: arm muscle contracts]
                                                    |
                                              hand withdrawn (response)
```

**Labelled diagram 2 — motor neurone:**
```text
   dendrites        cell body          myelin sheath   node of Ranvier
      \  |  /       ( nucleus )   =================   o   =============  --> impulse
       \ | /___________|____________________________________________________  axon
                                                              |
                                                       muscle fibre endings
```

Sense organs — eye, ear and skin:
1. The eye: cornea (refracts light), iris (controls pupil size), lens (focuses by changing shape), ciliary muscles and suspensory ligaments, retina with rods (dim light, black-and-white) and cones (bright light, colour), optic nerve to brain, choroid (blood supply, absorbs stray light), sclera (tough outer coat), aqueous and vitreous humour (shape and nourishment).
2. Accommodation: for a near object, ciliary muscles contract, ligaments slacken, lens becomes fatter/rounder, refracting more. For a distant object, ciliary muscles relax, ligaments pull tight, lens thinner, refracting less. The image on the retina is inverted; the brain interprets it upright.
3. Eye defects: short sight (myopia) — image focused in front of retina, corrected by diverging (concave) lens; long sight (hypermetropia) — image behind retina, corrected by converging (convex) lens. Cataract is clouding of the lens.
4. The ear: pinna collects sound; ear canal; eardrum vibrates; ear ossicles (malleus, incus, stapes) amplify; oval window; cochlea converts vibrations to impulses sent by auditory nerve; Eustachian tube equalises pressure; semicircular canals detect balance/head movement.
5. Skin receptors detect touch, pressure, pain and temperature. The tongue detects tastes (sweet, salt, sour, bitter, umami) and the nose detects smells — both chemical senses.
6. Worked example (reaction time): a ruler dropped between fingers falls 20 cm = 0.20 m before being caught. Using s = ½gt² with g = 10 m/s²: 0.20 = 5t², t² = 0.04, t = 0.20 s. Verified.

**Labelled diagram 3 — human eye (section):**
```text
   cornea  iris/pupil   lens        retina (rods/cones)
      )      |  |      (  )        /‾‾‾‾‾‾‾‾‾\
   sclera ---+  +-- ciliary muscles + suspensory ligaments
      aqueous humour (front)   vitreous humour (main cavity)
      choroid (blood, dark) inside sclera; optic nerve leaves at back
```

**Labelled diagram 4 — human ear:**
```text
   pinna -> ear canal -> eardrum -> ossicles (malleus, incus, stapes)
        -> oval window -> cochlea -> auditory nerve -> brain
   semicircular canals (balance)   Eustachian tube (to throat, pressure)
```

| Part | Function | Part | Function |
|---|---|---|---|
| Retina | Light-sensitive layer | Cochlea | Hearing |
| Iris | Controls light entry | Semicircular canals | Balance |
| Lens | Focusing/accommodation | Eustachian tube | Pressure equalising |
| Optic nerve | Impulses to brain | Ossicles | Amplify vibration |

Summary: Receptor → sensory neurone → CNS → motor neurone → effector; reflexes are fast and protective; the eye focuses by accommodation and the ear hears through cochlea and balances through semicircular canals.

Practice:
1. State the reflex arc pathway for withdrawing a hand from a flame.
2. Explain accommodation for reading a book.
3. A dropped ruler falls 45 cm before capture (g = 10 m/s²). Calculate reaction time.
4. State two differences between rods and cones.

Answers:
1. Heat receptor in skin → sensory neurone → relay neurone in spinal cord → motor neurone → arm muscle contracts → hand withdrawn.
2. Ciliary muscles contract, suspensory ligaments slacken, lens rounder/fatter, refracts light more strongly onto retina.
3. s = 0.45 m = 5t² → t² = 0.09 → t = 0.30 s.
4. Rods: dim light, no colour, many, mainly at retina edge. Cones: bright light, colour vision, concentrated at fovea.'),
(2, 'Hormonal coordination', '["2", "Hormonal coordination", "Match glands/hormones to functions; explain feedback; plant hormones", "Table/chart work", "Charts"]'::jsonb, '- **Week 2 — Hormones:** Endocrine glands, insulin/glucagon, adrenaline, thyroxine, pituitary, feedback, auxins/gibberellins. Activities: Chart tables. Resources: Charts.', 'TOPIC: Endocrine glands, hormones, feedback control and plant hormones

Meaning: A hormone is a chemical messenger made by an endocrine (ductless) gland, carried in the blood to target organs where it changes activity. Hormonal responses are slower to start than nervous ones but last longer.

Endocrine glands and their hormones:
1. Pituitary gland (base of brain, "master gland"): growth hormone (body growth), ADH (made in hypothalamus, stored/released by posterior pituitary; water reabsorption in kidney — SS 1 retrieval), and hormones controlling thyroid, adrenal cortex and gonads.
2. Thyroid gland (neck): thyroxine controls metabolic rate and growth; needs iodine — shortage causes goitre (swollen thyroid) and, in children, stunted development. Iodised salt prevents it.
3. Adrenal glands (on kidneys): adrenaline prepares the body for emergency ("fight or flight") — heartbeat and breathing faster, blood diverted to muscles, liver releases glucose, pupils widen.
4. Pancreas (islets of Langerhans): insulin lowers blood glucose (cells take up glucose, liver stores glycogen); glucagon raises it (glycogen → glucose). Too little insulin/action causes diabetes mellitus — high blood glucose, glucose in urine, thirst, weight loss; managed medically; patients may self-monitor/self-inject only as prescribed — do not self-diagnose or self-medicate.
5. Gonads: testes make testosterone (male secondary sexual characteristics, sperm production); ovaries make oestrogen and progesterone (female characteristics, menstrual cycle, pregnancy maintenance).
6. Parathyroid glands: parathormone raises blood calcium; calcitonin from thyroid lowers it; vitamin D supports calcium absorption from food.

**Labelled diagram 1 — endocrine glands (body map):**
```text
              [PITUITARY]  base of brain
              [THYROID]    neck
        [ADRENALS] on top of [KIDNEYS]
              [PANCREAS]   behind stomach
              [OVARIES / TESTES]  gonads
   glands have NO ducts: hormone -> blood -> target organ
```

**Labelled diagram 2 — blood glucose feedback:**
```text
   blood glucose RISES --pancreas--> INSULIN --> liver stores glycogen,
        ^                                            cells take up glucose
        |                                                    |
        |                                                    v
   blood glucose FALLS --pancreas--> GLUCAGON --> glycogen -> glucose
   (negative feedback keeps glucose near a set level)
```

Feedback and plant hormones:
1. Negative feedback: a change triggers a response that reverses the change, keeping internal conditions steady (homeostasis): blood glucose, temperature, water (ADH). Positive feedback amplifies a change and is rarer (e.g. contractions in childbirth).
2. Worked example: a student''s fasting blood glucose is 5 mmol/L and after a meal 8 mmol/L; the rise is 3 mmol/L, i.e. 3 ÷ 5 × 100 = 60% increase, which insulin then brings back down. Verified. (Values are teaching examples, not diagnosis.)
3. Plant hormones (growth substances): auxins promote cell elongation in shoots, cause phototropism (bending to light) and geotropism, and are used as rooting powders and selective weedkillers; gibberellins promote stem elongation and seed germination; cytokinins promote cell division; abscisic acid promotes dormancy and leaf fall; ethene (ethylene) promotes fruit ripening — used to ripen bananas/plantain uniformly, and a ripe fruit speeds ripening of others.
4. Phototropism: light causes lateral redistribution of auxin to the shaded side; shaded side elongates faster, shoot bends toward light. Roots respond oppositely (auxin inhibits root elongation), bending away from light and toward gravity.

| Gland | Hormone | Main effect |
|---|---|---|
| Pituitary | Growth hormone, ADH | Growth; water balance |
| Thyroid | Thyroxine | Metabolic rate |
| Adrenal | Adrenaline | Emergency response |
| Pancreas | Insulin / glucagon | Lower / raise blood glucose |
| Testes / ovaries | Testosterone / oestrogen | Sexual development |

Summary: Endocrine glands release hormones into blood; negative feedback (insulin–glucagon, ADH, thyroxine) keeps the internal environment steady; auxins and other plant hormones control growth direction and ripening.

Practice:
1. Why is the pituitary called the master gland?
2. Explain how blood glucose is returned to normal after a sugary drink.
3. A shoot tip is covered with foil and lit from one side; predict and explain the response.
4. State two uses of plant hormones in agriculture.

Answers:
1. Its hormones control several other endocrine glands (thyroid, adrenal cortex, gonads) besides growth and ADH.
2. Glucose rises → pancreas releases insulin → liver converts glucose to glycogen and cells take up glucose → glucose falls; glucagon reverses a fall.
3. No bending (or much reduced): the tip detects light and makes auxin; covered tip cannot respond to one-sided light. (If only tip covered, stem below still elongates straight.)
4. Auxin rooting powder for cuttings; ethene for uniform fruit ripening; selective auxin weedkillers; gibberellin to break seed dormancy (any two).'),
(3, 'Support and movement', '["3", "Support and movement", "Compare skeletons; label bone/joint; explain antagonistic muscles", "Specimen/chart study", "Skeleton model/charts"]'::jsonb, '- **Week 3 — Support/movement:** Hydrostatic/exoskeleton/endoskeleton, bone structure, joints, muscles, locomotion examples. Activities: Model study. Resources: Skeleton/charts.', 'TOPIC: Skeletons, bones, joints, muscles and locomotion

Meaning: Support keeps the body shape and holds organs in place; movement changes position of body parts or the whole body (locomotion). In animals, muscles move bones at joints; in plants, turgor and woody tissue give support.

Types of skeleton:
1. Hydrostatic skeleton: fluid under pressure in a body cavity (earthworm, jellyfish). Circular and longitudinal muscles act against the fluid to burrow/crawl.
2. Exoskeleton: hard outer covering (insects, crabs — chitin; snails — shell). Protects and gives muscle attachment. Arthropod exoskeletons are moulted (ecdysis) for growth, limiting size; mollusc shells such as snail shells grow continuously by addition at the mantle edge and are not moulted.
3. Endoskeleton: internal bone/cartilage framework (vertebrates). Grows with the body, protects organs (skull, rib cage), stores calcium/phosphate, makes blood cells in red bone marrow, and acts as levers for movement.
4. Plant support: turgid cells (herbaceous plants wilt without water), collenchyma/sclerenchyma fibres, and lignified xylem in woody stems.

Bones, joints and muscles:
1. A long bone (femur/humerus): shaft (diaphysis) of compact bone, ends (epiphyses) of spongy bone, cartilage cap reducing friction, marrow cavity (yellow marrow fat; red marrow in ends makes blood cells), periosteum membrane for growth/repair. Bone is living tissue: hard salts (calcium phosphate) for strength, collagen fibres for slight flexibility.
2. Joints: fixed/immovable (skull sutures), slightly movable (vertebrae, with cartilage discs), freely movable synovial joints — ball-and-socket (shoulder, hip: movement in all planes), hinge (elbow, knee: one plane), pivot (neck: rotation), gliding (wrist/ankle). A synovial joint has cartilage, synovial fluid (lubricant), synovial membrane, capsule and ligaments (bone to bone). Tendons join muscle to bone.
3. Muscles work in antagonistic pairs: when one contracts (shortens) the other relaxes. Biceps contracts to flex (bend) the elbow; triceps contracts to extend (straighten) it. Muscles can only pull, never push.
4. Worked example (lever): biceps attaches 4 cm from elbow joint and lifts a load of 50 N held 32 cm from the joint. Effort × 4 = 50 × 32 → effort = 400 N. The arm is a speed/range lever (third class), sacrificing force. Verified.
5. Locomotion examples: fish — streamlined body, fins, tail side-to-side, swim bladder buoyancy; birds — hollow bones, flight feathers, large pectoral muscles, keeled sternum; mammals run/walk on limbs; earthworm uses setae and hydrostatic segments.
6. Health: calcium, vitamin D and exercise strengthen bone; poor posture, heavy loads on the head/back and accidents damage joints/back; arthritis is joint inflammation, commoner in older people but can occur at any age.

**Labelled diagram 1 — synovial (hinge) joint:**
```text
        femur (thigh bone)
           \  cartilage cap
            (   )  synovial fluid in capsule
        ----(   )---- ligaments (bone to bone)
           /  cartilage cap
        tibia (shin bone)      tendon: muscle to bone
```

**Labelled diagram 2 — antagonistic muscles at elbow:**
```text
   BEND (flex):  biceps CONTRACTS, triceps relaxes   forearm up
   STRAIGHTEN:   triceps CONTRACTS, biceps relaxes   forearm down
        upper arm ===== elbow joint ===== forearm + hand
```

| Skeleton | Example | Advantage | Limitation |
|---|---|---|---|
| Hydrostatic | Earthworm | Flexible burrowing | Needs moist, soft ground |
| Exoskeleton | Grasshopper | Protection | Moulting; size limit |
| Endoskeleton | Human, goat | Grows; levers; marrow | Less outer protection |

Summary: Endoskeletons of bone and cartilage, moved by antagonistic muscles at synovial joints, give vertebrates support, protection and locomotion; exoskeletons and hydrostatic skeletons suit smaller animals.

Practice:
1. Distinguish ligament from tendon.
2. Why must an insect moult to grow?
3. A load of 30 N is held 40 cm from the elbow; biceps acts at 5 cm. Calculate biceps force.
4. State three adaptations of a bird for flight.

Answers:
1. Ligament joins bone to bone at a joint; tendon joins muscle to bone.
2. Its exoskeleton is rigid and cannot stretch; it sheds it and expands before the new one hardens.
3. Effort × 5 = 30 × 40 → effort = 240 N.
4. Hollow light bones, flight feathers/wings, large pectoral muscles on keeled sternum, streamlined body, air sacs (any three).'),
(4, 'Reproduction in plants', '["4", "Reproduction in plants", "Label flower; explain pollination, fertilisation, dispersal, germination", "Flower dissection (teacher-directed)", "Hibiscus/flower, hand lens"]'::jsonb, '- **Week 4 — Plant reproduction:** Flower parts, pollination agents, fertilisation, fruit/seed, dispersal, germination conditions. Activities: Dissection. Resources: Flowers, lenses.', 'TOPIC: Flower structure, pollination, fertilisation, fruit, seed dispersal and germination

Meaning: Sexual reproduction in flowering plants joins a male gamete (in pollen) with a female gamete (ovum in the ovule) to form a zygote that grows into a seed. Vegetative (asexual) reproduction — runners, bulbs, tubers, cuttings, grafting — makes identical offspring.

Flower structure and pollination:
1. A typical flower (hibiscus): pedicel (stalk), receptacle, sepals (calyx, protect bud), petals (corolla, attract pollinators), stamens (male: filament + anther making pollen), carpel/pistil (female: stigma receives pollen, style, ovary containing ovules). A flower with both sexes is bisexual/hermaphrodite; maize has separate male (tassel) and female (cob/silk) flowers on one plant (monoecious); pawpaw often has sexes on different plants (dioecious).
2. Pollination is transfer of pollen from anther to stigma. Self-pollination: same flower/plant — reliable, less variation. Cross-pollination: different plant of same species — more variation, needs agents.
3. Insect-pollinated flowers: large, bright, scented petals, nectar, sticky/spiky pollen, stigma inside flower. Wind-pollinated: small dull petals or none, no nectar/scent, anthers hanging out on long filaments, feathery stigmas hanging out, light smooth abundant pollen (maize, grasses).
4. Adaptations preventing self-pollination: stamens and stigma ripen at different times, stigma above anthers, self-incompatibility, separate sexes.

**Labelled diagram 1 — hibiscus flower (half view):**
```text
              stigma (receives pollen)
                 |
              style
        petal \  |  / petal        anther (pollen) on filament
               \ | /                    *  *  *
                [OVARY with ovules]  stamens around style
                sepal (calyx)
                   |
                pedicel (stalk)
```

**Labelled diagram 2 — fertilisation in the ovule:**
```text
   pollen grain on stigma -> pollen tube grows down style
        -> enters ovule through micropyle
        male gamete + ovum (egg cell) -> ZYGOTE (2n) -> embryo
        second male gamete + two polar nuclei -> triploid (3n) endosperm (food store; used up in some seeds e.g. bean, where cotyledons store food)
        ovule -> SEED        ovary wall -> FRUIT (pericarp)
```

Fertilisation, fruit, dispersal and germination:
1. After pollination, the pollen grain germinates, a pollen tube grows down the style into the ovule; fertilisation joins male gamete and ovum to form the diploid zygote. The ovule becomes the seed (testa from ovule integuments, embryo with radicle and plumule, cotyledon(s) food store); the ovary becomes the fruit. A true fruit develops from the ovary (mango, tomato); a false/accessory fruit includes other parts (cashew — swollen pedicel/receptacle is eaten, nut is true fruit); pineapple is a multiple fruit formed from a whole inflorescence.
2. Seed dispersal spreads seeds away from the parent, reducing competition and colonising new ground: wind (light, wings/parachutes — moringa, cotton), water (buoyant, waterproof coat — coconut), animals (fleshy tasty fruit eaten, seeds passed out; hooks stick to fur — devil''s thorn), explosive/self (dry pods burst — bean, flamboyant).
3. Germination needs water (activates enzymes, softens testa), oxygen (respiration for energy) and suitable temperature; light is needed by some seeds only. Stages: water uptake, radicle emerges (first root, geotropic), plumule emerges (shoot, phototropic), cotyledons supply food until leaves photosynthesise. Epigeal germination: cotyledons carried above ground (bean). Hypogeal: cotyledons stay underground (maize).
4. Worked example: 200 maize seeds are planted and 170 germinate. Percentage germination = 170 ÷ 200 × 100 = 85%. Verified. Farmers use this to set seed rate.
5. Vegetative propagation in farming: yam setts, cassava stem cuttings, sugarcane setts, banana suckers, grafting/budding mango and citrus — faster, uniform, true to type, but disease spreads and no variation for adaptation.

| Feature | Insect-pollinated | Wind-pollinated |
|---|---|---|
| Petals | Large, bright, scented | Small/dull or absent |
| Nectar | Present | Absent |
| Pollen | Sticky, spiky, fewer | Light, smooth, abundant |
| Stigma | Inside flower, sticky | Feathery, hanging out |

Summary: Pollination moves pollen to stigma; fertilisation forms zygote and seed inside a fruit; dispersal and germination (water, oxygen, warmth) start the next generation.

Practice:
1. Distinguish pollination from fertilisation.
2. State four features of a wind-pollinated flower.
3. 250 cowpea seeds planted, 200 germinate. Calculate percentage germination.
4. Why is seed dispersal important? Give two methods with Nigerian examples.

Answers:
1. Pollination: pollen transfer anther → stigma. Fertilisation: fusion of male gamete with ovum in ovule forming zygote.
2. Small dull/no petals, no nectar/scent, anthers hanging out, feathery stigmas out, light abundant pollen (any four).
3. 200 ÷ 250 × 100 = 80%.
4. Reduces competition with parent/siblings, colonises new areas, escapes disease/pests. Wind — moringa/cotton; animal — mango eaten, hooks; water — coconut; explosive — bean (any two).'),
(5, 'Reproduction in animals and humans', '["5", "Reproduction in animals and humans", "Compare asexual/sexual; label reproductive systems; outline development", "Chart/model study", "Charts/models"]'::jsonb, '- **Week 5 — Animal/human reproduction:** Asexual vs sexual, gametes, systems, menstrual cycle outline, fertilisation, placenta, birth, care. Activities: Charts. Resources: Models.', 'TOPIC: Asexual and sexual reproduction, human reproductive systems, development and care

Meaning: Sexual reproduction joins male and female gametes, producing varied offspring. Asexual reproduction uses one parent and produces identical offspring (clones). Humans reproduce sexually with internal fertilisation and development inside the uterus.

Asexual vs sexual; gametes:
1. Asexual: binary fission (Amoeba, bacteria), budding (Hydra, yeast), fragmentation/regeneration (planarian, starfish), parthenogenesis (some insects/lizards — development without fertilisation). Fast, no mate needed, but no variation — one disease can wipe out all.
2. Sexual: gametes formed by meiosis (haploid, n) fuse at fertilisation restoring diploid (2n). Variation from meiosis and random fusion aids adaptation. External fertilisation (fish, frogs — eggs in water, many eggs, little care) vs internal fertilisation (reptiles, birds, mammals — fewer eggs/young, more protection).
3. Sperm: tiny, motile, head with nucleus and acrosome enzymes, midpiece with mitochondria, tail flagellum. Ovum: large, non-motile, food store (yolk/cytoplasm), nucleus. Both haploid (23 chromosomes in humans).

Human reproductive systems:
1. Male: testes in scrotum (cooler than body, make sperm and testosterone), epididymis (storage/maturation), vas deferens (sperm duct), seminal vesicles, prostate gland and bulbourethral (Cowper''s) glands (add fluid — semen), urethra (common duct for urine and semen, not at same time), penis.
2. Female: ovaries (make ova, oestrogen, progesterone), oviduct/fallopian tube (fertilisation site, cilia move ovum), uterus/womb (implantation and development, muscular wall, endometrium lining), cervix, vagina (birth canal), vulva.
3. Menstrual cycle (about 28 days, teaching outline): menstruation (lining shed, days 1–5), lining rebuilds under oestrogen, ovulation about day 14 (ovum released, controlled by pituitary LH surge), progesterone maintains lining; if no fertilisation, progesterone falls and menstruation follows. Cycles vary; this is a model, not a rule for any individual.
4. Fertilisation in the oviduct forms a zygote, which divides while moving to the uterus and implants in the endometrium. The placenta exchanges substances between mother and foetus (oxygen, glucose, amino acids in; carbon dioxide, urea out) without their bloods mixing; the umbilical cord connects them; amniotic fluid cushions the foetus. Gestation is about 40 weeks (9 months); birth is by uterine contractions, then placenta delivered.
5. Care and health: balanced diet, antenatal care, no alcohol/smoking/drugs in pregnancy, immunisation, breastfeeding (antibodies, nutrition, bonding). Sexually transmitted infections (STIs) including HIV are spread by unprotected sex and blood (including shared needles/untested transfusion) and from mother to child in pregnancy, birth or breastfeeding; prevention is abstinence, faithfulness, condom use, sterile instruments and tested blood — taught factually per school policy. Contraception (syllabus naming only): barrier, hormonal, intrauterine, natural and permanent methods act by preventing ovulation, fertilisation or implantation, or avoiding the fertile window (natural methods).
6. Worked example: gestation 40 weeks = 40 × 7 = 280 days. A baby born at 36 weeks is 4 weeks (28 days) early — premature, needing special care. Verified.

**Labelled diagram 1 — female system (front view, schematic):**
```text
   ovary o---- oviduct (fertilisation) ----o ovary
              \                        /
               [ UTERUS (womb) ]  endometrium lining
                      | cervix
                    vagina
```

**Labelled diagram 2 — male system (side view, schematic):**
```text
   seminal vesicles / prostate / bulbourethral glands (fluids)
                    |
   testis in scrotum -> epididymis -> vas deferens -> urethra -> penis
   (sperm + testosterone)  (maturation)  (sperm duct)  (common duct)
```

**Labelled diagram 3 — sperm and ovum:**
```text
   SPERM:  (head: nucleus+acrosome)(midpiece: mitochondria)~~~~ tail
   OVUM:   (  large cell, nucleus, food store, haploid 23 chromosomes )
   fertilisation: 23 + 23 = 46 chromosomes in zygote
```

| Feature | Asexual | Sexual |
|---|---|---|
| Parents | One | Two (usually) |
| Gametes | None | Male + female fuse |
| Offspring | Identical clones | Varied |
| Speed | Fast | Slower |
| Adaptation | Poor if conditions change | Better variation |

Summary: Meiosis makes haploid gametes; fertilisation restores diploid number and creates variation; human development is internal with placenta exchange and about 40 weeks gestation.

Practice:
1. State three differences between sperm and ovum.
2. Where does fertilisation occur in humans, and where does implantation occur?
3. State three functions of the placenta.
4. Why does sexual reproduction aid survival of a species in a changing environment?

Answers:
1. Sperm small/motile/no food store; ovum large/non-motile/food store; sperm many produced, ovum usually one per cycle (any three).
2. Fertilisation in oviduct/fallopian tube; implantation in uterus endometrium.
3. Exchange of oxygen/nutrients to foetus, removal of CO₂/urea, hormone production (progesterone), barrier to some substances (any three).
4. Variation among offspring means some may survive new conditions/disease and reproduce.'),
(6, 'Genetics I: Mendelian inheritance', '["6", "Genetics I: Mendelian inheritance", "Solve monohybrid/dihybrid crosses; sex determination", "Cross practice", "Punnett grids"]'::jsonb, '- **Week 6 — Genetics I:** Terms, Mendel, monohybrid, test cross, incomplete dominance, dihybrid, sex linkage outline. Activities: Crosses. Resources: Grids.', 'TOPIC: Genes, alleles, monohybrid and dihybrid crosses, sex determination

Meaning: Genetics is the study of heredity — how characteristics pass from parents to offspring. A gene is a length of DNA coding for a protein or RNA that contributes to a characteristic; alleles are alternative forms of a gene.

Key terms and Mendel''s work:
1. Chromosomes carry genes; humans have 46 chromosomes (23 pairs) in body cells, 23 in gametes. Dominant allele shows in phenotype even with one copy (capital letter, e.g. T); recessive shows only with two copies (t). Genotype is the allele combination (TT, Tt, tt); phenotype is the observable characteristic. Homozygous: same alleles (TT/tt); heterozygous: different (Tt, a carrier of the recessive).
2. Gregor Mendel crossed pea plants differing in one characteristic (monohybrid): tall (TT) × dwarf (tt) gave all tall F₁ (Tt); selfing F₁ (Tt × Tt) gave F₂ ratio 3 tall : 1 dwarf (genotypes 1 TT : 2 Tt : 1 tt).
3. A test cross (unknown dominant phenotype × homozygous recessive tt) reveals genotype: all tall offspring → TT; 1 tall : 1 dwarf → Tt.
4. Incomplete (partial) dominance: heterozygote is intermediate — red × white four-o''clock plant (Mirabilis) gives pink; selfing pink gives 1 red : 2 pink : 1 white. Codominance: both alleles show fully (blood group AB, Week 7).

**Labelled diagram 1 — monohybrid cross Tt × Tt (Punnett square):**
```text
   Parents:   Tt (tall)  x  Tt (tall)
   Gametes:   T , t          T , t
              +-------+-------+
           T  |  TT   |  Tt   |   tall, tall
              +-------+-------+
           t  |  Tt   |  tt   |   tall, dwarf
              +-------+-------+
   Phenotype ratio 3 tall : 1 dwarf   Genotype 1 TT : 2 Tt : 1 tt
```

**Labelled diagram 2 — sex determination:**
```text
   Mother XX  -> eggs all X        Father XY -> sperm X or Y
              X (egg)   X (egg)
           X   XX girl   XX girl
           Y   XY boy    XY boy
   Chance each child: 50% girl, 50% boy (father''s sperm decides)
```

Dihybrid crosses and sex linkage:
1. Dihybrid cross follows two characteristics: round yellow seeds (RRYY) × wrinkled green (rryy) → F₁ all round yellow (RrYy); F₁ × F₁ gives F₂ phenotype ratio 9 round yellow : 3 round green : 3 wrinkled yellow : 1 wrinkled green, showing independent assortment of genes on different chromosomes.
2. Sex determination: females XX, males XY; the Y chromosome carries the male-determining gene. Each conception is independently 50:50 — previous children do not change the chance.
3. Sex-linked genes sit on the X chromosome: colour blindness and haemophilia are recessive X-linked — males (XY) show it with one copy; females need two, so it is commoner in males; a carrier mother has a 50% chance of passing the allele to each son (affected) and 50% to each daughter (carrier); an affected father passes his X to all daughters (carriers) and Y to sons (unaffected).
4. Worked example: Tt × tt test cross gives 1 Tt tall : 1 tt dwarf, i.e. 50% tall, 50% dwarf expected. In 200 offspring, expect about 100 tall and 100 dwarf (actual counts vary by chance). Verified.
5. Worked example: two carrier parents for a recessive condition (Aa × Aa): 25% AA, 50% Aa carriers, 25% aa affected in each pregnancy. Verified from Punnett square.

| Cross | Offspring genotypes | Phenotype ratio |
|---|---|---|
| TT × tt | All Tt | All dominant |
| Tt × Tt | 1 TT : 2 Tt : 1 tt | 3 dominant : 1 recessive |
| Tt × tt | 1 Tt : 1 tt | 1 : 1 |
| RrYy × RrYy | 16 combinations | 9 : 3 : 3 : 1 |

Summary: Dominant/recessive alleles, Punnett squares and ratios (3:1, 1:1, 9:3:3:1) predict inheritance; sex is determined by X/Y chromosomes and some conditions are X-linked.

Practice:
1. Define genotype, phenotype, homozygous, heterozygous.
2. Cross Bb (black) × bb (white), black dominant. Give genotype and phenotype ratios.
3. Explain why colour blindness is commoner in males.
4. Two pink four-o''clock plants (Rr × Rr, incomplete dominance) are crossed. Give expected ratios.

Answers:
1. Genotype allele combination; phenotype observable trait; homozygous same alleles; heterozygous different alleles.
2. Gametes B,b × b,b → 1 Bb black : 1 bb white (50% each).
3. Gene is recessive on X; males have one X so one copy shows; females need two copies.
4. 1 RR red : 2 Rr pink : 1 rr white.'),
(7, 'Genetics II: variation and mutation', '["7", "Genetics II: variation and mutation", "Distinguish variation; blood groups; mutation; DNA outline", "Data/cross practice", "Charts"]'::jsonb, '- **Week 7 — Genetics II:** Continuous/discontinuous variation, mutation causes/effects, blood groups, sickle cell, DNA/protein outline. Activities: Data work. Resources: Charts.', 'TOPIC: Variation, mutation, inheritance of blood groups and sickle cell, DNA outline

Meaning: Variation is difference among individuals of a species. Heritable variation comes from genes; environmental variation comes from conditions of life and is not inherited.

Types and causes of variation:
1. Continuous variation: range of values, many genes plus environment (height, mass, skin colour shade) — plotted as a normal distribution bell curve. Discontinuous variation: distinct categories, usually one gene (blood group, tongue rolling, earlobe attachment) — plotted as a bar chart.
2. Causes of heritable variation: meiosis (crossing over, independent assortment), random fertilisation, and mutation. Environmental causes: nutrition, climate, exercise, disease — e.g. identical twins differ in mass if fed differently; a plant in shade grows pale and tall.
3. Mutation is a sudden change in gene/DNA or chromosome number/structure. Causes (mutagens): ionising radiation (X-rays, gamma), some chemicals, viruses; also spontaneous copying errors. Most mutations are harmful or neutral; rarely beneficial — raw material for evolution. Examples: sickle cell allele, albinism (little or no melanin), Down syndrome (extra chromosome 21, 47 chromosomes), polyploidy in plants (larger fruits, used in breeding).

Blood groups and sickle cell:
1. ABO blood groups: alleles Iᴬ, Iᴮ (codominant) and i (recessive). Genotypes: IᴬIᴬ/Iᴬi = group A; IᴮIᴮ/Iᴮi = B; IᴬIᴮ = AB (universal recipient); ii = O (universal donor). Transfusion must match to avoid agglutination (clumping); blood is always tested, never assumed.
2. Rhesus factor: Rh positive dominant over Rh negative; an Rh-negative mother carrying an Rh-positive baby needs medical care in later pregnancies.
3. Sickle cell: allele HbS changes haemoglobin; HbAHbA normal, HbAHbS carrier (sickle cell trait, some malaria resistance; disease phenotype recessive, but HbA and HbS are codominant at molecular level — carrier makes both haemoglobins), HbSHbS sickle cell disease — red cells sickle in low oxygen, blocking vessels, causing pain and anaemia. It is inherited recessively: two carriers have 25% chance of an affected child each pregnancy (Week 6). Knowing genotype through proper testing helps couples plan; it is never a label of worth.
4. Worked example: mother group O (ii) × father group AB (IᴬIᴮ): children Iᴬi (A) or Iᴮi (B), 50% each; none O or AB. Verified.
5. DNA outline: DNA is a double helix of nucleotides (sugar, phosphate, base A/T/C/G; A pairs T, C pairs G). A gene''s base sequence codes for a protein; proteins (enzymes, haemoglobin, keratin) determine characteristics. DNA replication copies the molecule before cell division; errors are mutations.

**Labelled diagram 1 — continuous vs discontinuous variation:**
```text
   CONTINUOUS (height)          DISCONTINUOUS (blood group)
        _--_                      |  #     #        #
      _/    \_   bell curve       |  #  #  #     #  #
   __/        \__                 +--A--B--AB--O----  categories
```

**Labelled diagram 2 — DNA double helix (schematic):**
```text
      \  A===T  /
       \ C===G /
        \T===A/      bases pair: A-T and C-G
        /G===C\      sugar-phosphate backbones outside
       / A===T \
      /  C===G  \
```

| Blood group | Genotypes | Can donate to* | Can receive from* |
|---|---|---|---|
| A | IᴬIᴬ, Iᴬi | A, AB | A, O |
| B | IᴮIᴮ, Iᴮi | B, AB | B, O |
| AB | IᴬIᴮ | AB | All (universal recipient) |
| O | ii | All (universal donor) | O |

*Teaching simplification; real transfusion follows hospital testing and Rh matching.

Summary: Variation is continuous or discontinuous, genetic or environmental; mutation creates new alleles; ABO groups show codominance and sickle cell shows recessive inheritance with carrier advantage against malaria.

Practice:
1. Give two examples each of continuous and discontinuous variation.
2. Parents both group A (Iᴬi × Iᴬi). Give possible children''s groups and ratio.
3. State three causes of mutation.
4. Explain why sickle cell allele remains common where malaria is common.

Answers:
1. Continuous: height, mass. Discontinuous: blood group, tongue rolling.
2. 1 IᴬIᴬ : 2 Iᴬi : 1 ii → 3 group A : 1 group O.
3. Ionising radiation, mutagenic chemicals, viruses/spontaneous copying errors.
4. Carriers (HbAHbS) resist severe malaria, so the allele is kept by natural selection despite harm in HbSHbS.'),
(8, 'Ecology I: populations and energy flow', '["8", "Ecology I: populations and energy flow", "Use quadrats; draw food webs; calculate energy transfer", "Field quadrat sampling", "Quadrats, tapes"]'::jsonb, '- **Week 8 — Ecology I:** Habitat/niche/population/community, quadrat method, food chains/webs, pyramids, nutrient cycles. Activities: Field sampling. Resources: Quadrats.', 'TOPIC: Ecological terms, sampling, food chains/webs, pyramids and nutrient cycles

Meaning: Ecology studies relationships between organisms and their environment. A habitat is where an organism lives; a niche is its role; a population is one species in an area; a community is all populations together; an ecosystem is community plus abiotic (non-living) factors.

Sampling and measuring populations:
1. Abiotic factors: light, temperature, rainfall/water, soil pH and minerals, wind, oxygen. Biotic factors: food, predators, competitors, parasites, disease. Distribution and abundance of a species depend on both.
2. Quadrat sampling for plants/slow animals: place square frames (e.g. 0.5 m × 0.5 m = 0.25 m²) randomly (random numbers/co-ordinates to avoid bias), count individuals or estimate percentage cover, repeat many times, calculate mean density, scale up to total area. Belt transects show change across a gradient (e.g. from stream bank to dry land).
3. Capture–mark–recapture for mobile animals: catch, mark harmlessly, release; later catch again; population estimate = (first catch × second catch) ÷ marked recaptured. Assumes closed population (no births/deaths/migration), marked animals mix randomly, and marks do not affect survival or recapture.
4. Worked example (quadrat): mean count 8 plants per 0.25 m² quadrat → density 8 ÷ 0.25 = 32 plants/m². In a 50 m² plot, estimated population = 32 × 50 = 1600 plants. Verified.
5. Worked example (mark–recapture): first catch 40 marked; second catch 50, of which 10 marked. Estimate = 40 × 50 ÷ 10 = 200 animals. Verified.

Food chains, webs and energy flow:
1. Producers (green plants) make food by photosynthesis; primary consumers (herbivores) eat producers; secondary consumers eat herbivores; tertiary consumers/top predators follow. Decomposers (bacteria, fungi) break down dead matter, recycling minerals. Arrows in a food chain show energy flow (food → eater): grass → grasshopper → frog → snake → hawk.
2. A food web links many chains; removing one species affects many others. Most animals feed at several levels (omnivores).
3. Energy is lost at each transfer: not all food eaten, not all digested, much used in respiration, movement, heat, excretion. Only about 10% passes to the next level (teaching rule), so chains are short (4–5 links) and top predators are few.
4. Worked example: producers fix 100,000 kJ; herbivores gain about 10,000 kJ; carnivores about 1,000 kJ; top predators about 100 kJ (10% each step). Verified.
5. Pyramids: of numbers (count), of biomass (dry mass — more reliable), of energy (always pyramid-shaped). A pyramid of numbers can be inverted (one tree, many insects).
6. Nutrient cycles: carbon cycle — photosynthesis removes CO₂, respiration/decomposition/combustion return it, fossil fuels store it; nitrogen cycle — nitrogen-fixing bacteria (root nodules of legumes, free-living), nitrifying bacteria make nitrates, plants absorb, animals eat, decomposers/ammonifying bacteria convert dead matter and urea to ammonia, nitrifying bacteria convert ammonia → nitrite → nitrate, and denitrifying bacteria convert nitrate → nitrogen gas; lightning and fertilisers also add nitrates. Water cycle links evaporation, transpiration, condensation, precipitation.

**Labelled diagram 1 — food web (school farm/grassland):**
```text
   grass ------> grasshopper ------> frog ------> snake ------> hawk
     |               |                                            ^
     |               +-----------> lizard ----------> snake ------+
     +------> goat
   maize ------> rat -------------------------------------------> owl
   every arrow points from food (eaten) to eater: energy flow
```

**Labelled diagram 2 — pyramid of energy:**
```text
              /‾‾‾‾‾‾\        snake/hawk        100 kJ
             /________\
            / frog/lizard\    carnivores       1,000 kJ
           /____________\
          /grasshopper/goat\  herbivores      10,000 kJ
         /________________\
        /      grass       \  producers     100,000 kJ
```

| Level | Name | Example | Energy (teaching) |
|---|---|---|---|
| 1 | Producer | Grass, maize | 100,000 kJ |
| 2 | Primary consumer | Grasshopper, goat | 10,000 kJ |
| 3 | Secondary consumer | Frog, lizard | 1,000 kJ |
| 4 | Tertiary consumer | Snake, hawk | 100 kJ |

Summary: Quadrats and mark–recapture estimate populations; energy flows producer → consumers with about 90% loss per level, while carbon, nitrogen and water cycle through ecosystems.

Practice:
1. Distinguish habitat from niche; population from community.
2. Mean count is 12 snails per 1 m² quadrat in a 30 m² garden. Estimate the population.
3. First catch 30 marked; second catch 40 with 8 marked. Estimate population.
4. Why are food chains usually short?

Answers:
1. Habitat: where it lives. Niche: its role/feeding. Population: one species in area. Community: all species together.
2. Density 12/m² × 30 m² = 360 snails.
3. 30 × 40 ÷ 8 = 150.
4. About 90% energy lost each level (respiration, heat, waste, uneaten parts), too little remains to support more levels.'),
(9, 'Ecology II: adaptation, succession, conservation', '["9", "Ecology II: adaptation, succession, conservation", "Explain adaptations; succession; pollution and conservation in Nigeria", "Local habitat survey", "Field notebooks"]'::jsonb, '- **Week 9 — Ecology II:** Adaptations (aquatic/terrestrial), succession, pollution, deforestation, conservation. Activities: Habitat survey. Resources: Notebooks.', 'TOPIC: Adaptations, ecological succession, human impact and conservation in Nigeria

Meaning: Adaptation is a feature helping an organism survive and reproduce in its habitat. Succession is the gradual change of a community over time until a stable climax vegetation forms (forest, savanna or other, by climate/soil).

Adaptations:
1. Aquatic (fish): streamlined body, scales and mucus reduce friction, gills extract dissolved oxygen, fins for steering/balance, swim bladder for buoyancy, lateral line detects vibrations. Water plants: air spaces (aerenchyma) for buoyancy, stomata on upper leaf surface (water lily), divided submerged leaves.
2. Terrestrial/dry (camel, cactus): camel stores fat in hump (metabolic water), long eyelashes/nostrils against sand, wide feet, can tolerate dehydration and temperature swings; cactus has thick waxy cuticle, spines instead of leaves (less water loss, defence), water-storing stem, shallow wide roots.
3. Mangrove/swamp: breathing roots (pneumatophores) above mud, salt-excreting leaves and/or salt exclusion at roots, viviparous seedlings. Rainforest plants: tall straight trunks, buttress roots, drip-tip leaves shedding water, epiphytes climbing for light.
4. Behavioural adaptations: nocturnal activity avoiding heat/predators, migration (birds, butterflies), hibernation/aestivation (lungfish in dry mud), camouflage, warning colouration, mimicry.

Succession and human impact:
1. Primary succession on bare rock/new land: pioneer lichens/mosses weather rock → soil forms → grasses → shrubs → trees → climax vegetation. Each stage changes conditions (more soil, shade, moisture) allowing next stage. Secondary succession follows clearing/fire/farming on existing soil — faster. A cleared plot with soil left fallow shows early weeds/grasses within a term or two; full succession takes years.
2. Pollution: air (smoke, exhaust, gas flaring — CO, SO₂ acid rain, particulates), water (sewage, fertiliser runoff causing eutrophication — algal bloom, oxygen depletion, fish death; oil spills in Niger Delta; plastic), land (dumps, pesticide residues). Effects: disease, loss of biodiversity, damaged fisheries/farms.
3. Deforestation for farming, fuelwood, timber and building causes erosion, flooding, loss of habitat and carbon storage, and desertification pressure in the north (with overgrazing and drought). Bush burning destroys soil organisms and nutrients.
4. Conservation: national parks and reserves (Yankari, Cross River, Gashaka-Gumti, Old Oyo), reforestation/afforestation, controlled grazing, recycling, renewable energy, environmental laws and impact assessment, community conservation and sustainable harvesting. In-situ conservation protects species in habitat; ex-situ in zoos, botanical gardens, seed banks.
5. Worked example: a forest of 10,000 hectares loses 2% per year. After 1 year: 10,000 × 0.98 = 9,800 ha. After 2 years: 9,800 × 0.98 = 9,604 ha — loss compounds. Verified.

**Labelled diagram 1 — succession on bare ground:**
```text
  bare rock -> lichens/mosses -> grasses -> shrubs -> young trees -> CLIMAX FOREST
  pioneers     soil begins     more soil   shade     canopy      stable community
  (each stage makes conditions better for the next)
```

**Labelled diagram 2 — eutrophication:**
```text
  fertiliser/sewage -> nitrates+phosphates in pond -> algal bloom (surface)
        -> algae die -> bacteria decompose, use oxygen -> oxygen falls
        -> fish and other animals suffocate -> pond life collapses
```

| Problem | Cause | Effect | Control |
|---|---|---|---|
| Eutrophication | Fertiliser/sewage runoff | Algal bloom, fish death | Buffer strips, treat sewage |
| Deforestation | Farming, fuelwood, timber | Erosion, habitat loss | Reforestation, alternatives |
| Oil pollution | Spills, bunkering | Dead fisheries/mangroves | Prevention, clean-up, law |
| Desertification | Overgrazing, drought, clearing | Farmland loss in north | Shelter belts, grazing control |

Summary: Adaptations fit organisms to aquatic, dry, swamp and forest life; succession builds climax communities; pollution, deforestation and desertification threaten Nigerian ecosystems and need conservation action.

Practice:
1. State four adaptations of a fish to aquatic life.
2. Distinguish primary from secondary succession.
3. Explain eutrophication step by step.
4. A reserve of 5,000 ha loses 10% in a year. How much remains?

Answers:
1. Streamlined body, gills, fins, swim bladder, scales/mucus, lateral line (any four).
2. Primary: starts on bare rock/no soil, slow. Secondary: after disturbance where soil remains, faster.
3. Nutrients enter water → algal bloom → algae die → decomposers use oxygen → oxygen depletion → fish die.
4. 5,000 × 0.90 = 4,500 ha.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/diagram/cross questions timed", "Timed mock and review", "Mock paper"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — coordination, support, reproduction, genetics, ecology

Meaning: Revision week. No new topic. Students revise diagrams, definitions, crosses and field methods from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Coordination (Weeks 1–2): reflex arc, neurone, eye accommodation, ear parts; endocrine table, insulin–glucagon feedback, auxin phototropism.
2. Support/movement (Week 3): skeleton types, synovial joint labels, antagonistic pairs, lever calculation.
3. Reproduction (Weeks 4–5): flower labels, pollination types, fertilisation → seed/fruit, dispersal, germination; gametes, human systems, placenta, cycle outline.
4. Genetics (Weeks 6–7): Punnett squares 3:1, 1:1, 9:3:3:1, test cross, sex determination, blood groups, sickle cell, variation graphs, mutation.
5. Ecology (Weeks 8–9): quadrat and mark–recapture calculations, food webs, 10% energy rule, cycles, adaptations, succession, pollution/conservation.
6. Exam technique: read fully, note command words (state, explain, distinguish, calculate), show cross working with gametes, label diagrams large with ruled lines, allocate time by marks, attempt all sections.

**Labelled diagram 1 — revision concept map:**
```text
        [COORDINATION]----[SUPPORT/MOVEMENT]
        nerves+hormones     bones+muscles
              |                    |
        [REPRODUCTION]------[GENETICS]
        plants+animals      crosses+variation
              \                  /
               [ECOLOGY: webs, energy, conservation]
```

**Labelled diagram 2 — Punnett square layout for theory answers:**
```text
   Parents: genotype + phenotype     Gametes: circled letters
   Square: 4 boxes filled            Ratio: genotype, then phenotype
   Conclusion: % chance stated for THIS pregnancy/offspring
```

Mock examination (original, past-question-style; 1 hour):
Objective (choose one):
1. Which part of the ear is for balance? A. Cochlea B. Semicircular canals C. Eardrum D. Ossicles
2. Insulin is produced by: A. liver B. pituitary C. pancreas D. thyroid
3. A hinge joint is found at the: A. shoulder B. hip C. elbow D. neck
4. Wind-pollinated flowers have: A. bright petals B. nectar C. feathery stigmas D. sticky pollen
5. Cross Tt × Tt gives dwarf offspring proportion: A. 0% B. 25% C. 50% D. 75%
6. Universal donor blood group is: A. A B. B C. AB D. O
7. Energy passing to next trophic level is about: A. 1% B. 10% C. 50% D. 90%
8. Pioneer organisms in primary succession are: A. trees B. shrubs C. lichens D. grasses
Theory:
9. (a) Draw and label a reflex arc (5 marks). (b) Explain accommodation for near vision (4 marks).
10. (a) Both parents are carriers (Aa × Aa) for a recessive condition. Show the cross and state chances (6 marks). (b) Explain why males show X-linked conditions more often (3 marks).
11. (a) Mean quadrat count 6 per 0.25 m²; estimate density per m² and population in 40 m² (4 marks). (b) Explain eutrophication (5 marks).
12. (a) Distinguish insect- and wind-pollinated flowers (4 marks). (b) State conditions for germination (3 marks).

Answers/marking guide:
1. B. 2. C. 3. C. 4. C. 5. B. 6. D. 7. B. 8. C.
9. Receptor → sensory → relay → motor → effector labelled; ciliary muscles contract, ligaments slacken, lens rounder.
10. 1 AA : 2 Aa : 1 aa; 25% affected, 50% carriers, 25% clear each pregnancy; males one X.
11. Density 6 ÷ 0.25 = 24/m²; population 24 × 40 = 960; nutrient → bloom → decomposition → oxygen loss → fish death.
12. Petals/nectar/pollen/stigma contrasts; water, oxygen, suitable temperature.

| Week | Must-know diagram | Must-know calculation/equation |
|---|---|---|
| 1–2 | Reflex arc; eye; feedback loop | Reaction time s = ½gt² |
| 3 | Synovial joint; antagonistic pair | Lever effort × arm = load × arm |
| 4–5 | Flower; fertilisation; systems | % germination; gestation days |
| 6–7 | Punnett squares; variation graphs | Ratios 3:1, 1:1, 9:3:3:1; % chances |
| 8–9 | Food web; energy pyramid; succession | Quadrat density; mark–recapture; 10% rule |

Summary: SS 2 Second Term Biology links control (nerves/hormones), movement, reproduction, heredity and ecology; WAEC/NECO success rests on labelled diagrams, correct crosses with ratios, and field calculations with units.

Practice: Complete the mock above under timed conditions, then mark strictly with the guide and redo every diagram/cross that lost marks.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'biology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'physics', 'Physics', 'science', 7, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary Physics, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Physics.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical requirements, constants and permitted materials from the current syllabus.\n- **Units/sign conventions:** SI throughout; angles for SHM/circular motion in radians where formulae require; state g and constants used.\n- **Calculations verified** in this source; students must show formula → substitution → answer with unit. Graphs: title, labelled axes with units, suitable scale, plotted points, best-fit line, gradient with units where required.\n- **Safety ceiling:** student circuits low-voltage only; no mains experiments; radioactive sources are teacher-demonstration/licensed only — students study data and simulations, never handle sources.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Circular motion and gravitation', '["1", "Circular motion and gravitation", "Use a = v²/r, F = mv²/r; apply Newton''s gravitation; satellites", "Whirling bung (teacher-directed); calculations", "String, masses, charts"]'::jsonb, '- **Week 1 — Circular/gravitation:** Angular velocity, centripetal acceleration/force, banking, Newton''s law, g variation, satellites/escape. Activities: Calculations. Resources: Charts.', 'TOPIC: Uniform circular motion, centripetal force and Newton''s law of gravitation

Meaning: A body in uniform circular motion moves at constant speed in a circle, but its velocity changes direction continuously, so it accelerates toward the centre. Gravitation is the mutual attraction between masses.

Circular motion:
1. Angular velocity ω = angle turned ÷ time = 2πf = 2π/T (rad/s), where f is frequency (Hz) and T period (s). Linear speed v = ωr.
2. Centripetal acceleration a = v²/r = ω²r, directed to centre. Centripetal force F = mv²/r = mω²r, also to centre — provided by tension (string), friction (car cornering), normal reaction component (banked road), or gravity (satellite). "Centrifugal force" is not a real force on the body; if the inward force vanishes, the body flies off tangentially (Newton''s first law).
3. Worked example: mass 0.5 kg on string radius 1.0 m at speed 4 m/s. F = mv²/r = 0.5 × 16 ÷ 1.0 = 8 N. a = v²/r = 16 m/s². Verified.
4. Worked example: a roundabout radius 2 m makes 1 revolution in 4 s. ω = 2π/4 = 1.57 rad/s; v = ωr = 3.14 m/s. Verified (π ≈ 3.14).
5. Banked roads and leaning cyclists: the normal reaction tilts, its horizontal component provides centripetal force, reducing reliance on friction.

Gravitation and satellites:
1. Newton''s law: F = Gm₁m₂/r², attraction between point masses (or spheres, r between centres). Inverse-square: doubling r quarters F.
2. Worked example: two masses 2 kg and 3 kg, 0.5 m apart. F = 6.67×10⁻¹¹ × 2 × 3 ÷ 0.25 = 6.67×10⁻¹¹ × 24 = 1.60×10⁻⁹ N — tiny; gravity matters for huge masses. Verified.
3. Weight mg = GMm/R² gives g = GM/R² at Earth''s surface. g decreases with altitude and depth, and varies slightly with latitude (Earth''s rotation and shape). Mass is constant; weight changes.
4. Satellites: gravity provides centripetal force, GMm/r² = mv²/r, so v = √(GM/r); higher orbit, slower speed, longer period. Geostationary satellites orbit above the equator with period 24 h, staying over one point — used for communication/weather. Escape velocity from Earth is about 11.2 km/s (v_esc = √(2GM/R), √2 × surface orbital speed).
5. Kepler outline: planets move in ellipses with Sun at a focus; T² ∝ r³ for orbits around the same body.

**Labelled diagram 1 — circular motion forces:**
```text
              v (tangent) -->
           . - - - - .
         /      |      \
        |       | F = mv^2/r (to centre)
         \      v      /
           '' - - - - ''
        centre o---- r ---- mass m, speed v
```

**Labelled diagram 2 — satellite orbit:**
```text
                 satellite o ---> v (tangent)
                    /  |
                   /   | gravity to centre
                  /    v
              [ EARTH ]  centre
        GMm/r^2 = mv^2/r   (gravity = centripetal force)
```

| Quantity | Formula | Unit |
|---|---|---|
| Angular velocity | ω = 2πf = 2π/T | rad/s |
| Linear speed | v = ωr | m/s |
| Centripetal acceleration | a = v²/r | m/s² |
| Centripetal force | F = mv²/r | N |
| Gravitation | F = Gm₁m₂/r² | N |

Summary: Circular motion needs a centre-directed force F = mv²/r; gravity supplies it for satellites and follows an inverse-square law.

Practice:
1. Mass 2 kg moves in circle radius 0.5 m at 3 m/s. Calculate centripetal force.
2. A wheel rotates at 5 Hz. Calculate ω.
3. Two 1 kg masses are 1 m apart. Calculate gravitational force (G = 6.67×10⁻¹¹).
4. Why does a geostationary satellite stay over one point?

Answers:
1. F = 2 × 9 ÷ 0.5 = 36 N.
2. ω = 2π × 5 = 31.4 rad/s.
3. F = 6.67×10⁻¹¹ × 1 × 1 ÷ 1 = 6.67×10⁻¹¹ N.
4. It orbits above equator with period 24 h, same direction/rate as Earth''s rotation.'),
(2, 'Simple harmonic motion', '["2", "Simple harmonic motion", "Use T = 2π√(l/g), T = 2π√(m/k); energy in SHM; damping and resonance", "Pendulum/spring practical, graphs", "Pendulums, springs, stopwatch"]'::jsonb, '- **Week 2 — SHM:** Definitions, pendulum, mass–spring, displacement/velocity/acceleration, energy, damping/resonance. Activities: Practical/graphs. Resources: Pendulums, springs.', 'TOPIC: Oscillations — pendulum, mass–spring system, energy, damping and resonance

Meaning: Simple harmonic motion (SHM) is oscillation where acceleration is proportional to displacement from equilibrium and directed back toward equilibrium: a = −ω²x.

SHM quantities and systems:
1. Amplitude A: maximum displacement. Period T: time for one complete oscillation. Frequency f = 1/T. Phase describes position in cycle.
2. Simple pendulum (small angles): T = 2π√(l/g) — depends on length and g, not mass or (small) amplitude. Worked example: l = 1.0 m, g = 10: T = 2π√0.1 = 2 × 3.14 × 0.316 = 1.99 s ≈ 2.0 s. Verified. A seconds pendulum (T = 2 s) is about 1.0 m long (0.99 m with g = 9.81).
3. Mass–spring: T = 2π√(m/k), k = spring constant (N/m). Worked example: m = 0.4 kg, k = 10 N/m: T = 2π√0.04 = 2 × 3.14 × 0.2 = 1.26 s. Verified.
4. Displacement x = A sin ωt (starting at equilibrium); velocity maximum at equilibrium, zero at extremes; acceleration maximum at extremes, zero at equilibrium — v and a are out of phase with x.
5. Energy in SHM: total constant (no damping), swapping kinetic ↔ potential (gravitational for pendulum, elastic ½kx² for spring). At equilibrium all kinetic; at extremes all potential. Maximum speed v_max = ωA. Worked example: A = 0.10 m, T = 2 s, ω = π ≈ 3.14, v_max = 0.314 m/s. Verified.
6. Practical graph: plot T² against l for pendulum — straight line through origin, gradient = 4π²/g, so g = 4π²/gradient. Time 20 oscillations and divide to reduce timing error.

Damping and resonance:
1. Damping: friction/air resistance removes energy, amplitude decays. Light damping: many oscillations. Critical damping: returns to equilibrium fastest without oscillating (car shock absorbers, meter needles). Overdamping: slow return.
2. Forced oscillation and resonance: when driving frequency equals natural frequency, amplitude becomes maximum (resonance). Examples: pushing a swing in time, radio tuning, vibrating bridges/buildings in wind/earthquakes (danger), musical instruments, microwave heating outline. Resonance is reduced by damping.
3. Worked example: pendulum length increased from 0.25 m to 1.0 m (×4). T ∝ √l, so T doubles: T₁ = 2π√(0.25/10) = 2π × 0.158 = 0.99 s; T₂ ≈ 1.99 s. Verified.

**Labelled diagram 1 — simple pendulum:**
```text
        support o
               |\  string length l
               | \ 
               |  o bob mass m
          <-- swing -->
        T = 2 pi sqrt(l/g)   (small angles)
```

**Labelled diagram 2 — displacement–time graph for SHM:**
```text
   x ^   A        _--_              _--_
     |          /      \          /      \
     +---------/--------\--------/--------\----> t
     |                  \      /
     |  -A               \_--_/
        period T = one full wave
```

| System | Period formula | Depends on |
|---|---|---|
| Pendulum | T = 2π√(l/g) | Length, g |
| Mass–spring | T = 2π√(m/k) | Mass, spring constant |
| Any SHM | f = 1/T, ω = 2πf | — |

Summary: SHM has a = −ω²x; pendulum period depends on length, spring period on mass and stiffness; resonance occurs when driving matches natural frequency.

Practice:
1. Pendulum length 0.4 m, g = 10. Calculate T.
2. Spring k = 40 N/m carries mass 0.1 kg. Calculate T.
3. Why time 20 oscillations in pendulum practical?
4. Give one useful and one dangerous example of resonance.

Answers:
1. T = 2π√(0.4/10) = 2π√0.04 = 2π × 0.2 = 1.26 s.
2. T = 2π√(0.1/40) = 2π√0.0025 = 2π × 0.05 = 0.31 s.
3. Timing error is shared over 20 periods, so error per period is 20 times smaller.
4. Useful: radio tuning/swing. Dangerous: bridge/building vibration, machine shaking loose.'),
(3, 'Elasticity and fluids', '["3", "Elasticity and fluids", "Hooke''s law, Young modulus; pressure, Archimedes, floatation", "Spring extension; displacement practical", "Springs, rulers, Eureka can"]'::jsonb, '- **Week 3 — Elasticity/fluids:** Hooke, stress/strain/Young modulus; pressure in liquids, Pascal, Archimedes, floatation, surface tension/viscosity outline. Activities: Practicals. Resources: Springs, Eureka can.', 'TOPIC: Hooke''s law, Young modulus, pressure in fluids, Archimedes'' principle and floatation

Meaning: Elasticity is return to original shape after deforming force is removed. Fluids (liquids and gases) exert pressure in all directions; immersed bodies experience upthrust.

Elasticity:
1. Hooke''s law: extension x ∝ force F up to elastic limit: F = kx. Graph of F against x is straight line through origin; gradient = k. Beyond elastic limit, permanent deformation; further, breaking point.
2. Worked example: spring extends 0.05 m under 10 N: k = F/x = 10 ÷ 0.05 = 200 N/m. Under 15 N extension = 15 ÷ 200 = 0.075 m. Verified.
3. Stress = force ÷ cross-sectional area (N/m² = Pa). Strain = extension ÷ original length (no unit). Young modulus E = stress ÷ strain — measures stiffness of material. Worked example: wire length 2.0 m, area 1.0×10⁻⁶ m², force 100 N extends it 0.001 m. Stress = 100 ÷ 10⁻⁶ = 1.0×10⁸ Pa. Strain = 0.001 ÷ 2.0 = 5.0×10⁻⁴. E = 1.0×10⁸ ÷ 5.0×10⁻⁴ = 2.0×10¹¹ Pa (steel-like). Verified.
4. Elastic potential energy stored = ½Fx = ½kx² (area under F–x graph). Worked example: k = 200 N/m, x = 0.1 m: E = ½ × 200 × 0.01 = 1.0 J. Verified.

Fluids:
1. Pressure p = F/A (Pa). In a liquid, p = ρgh (density × g × depth) plus atmospheric pressure at surface. Pressure acts equally in all directions at a point and increases with depth — dam walls thicker at base, divers feel ear pressure.
2. Worked example: water density 1000 kg/m³ at depth 5 m: p = 1000 × 10 × 5 = 50,000 Pa = 50 kPa above atmospheric. Verified.
3. Pascal''s principle: pressure applied to enclosed fluid transmits equally — hydraulic press/brakes: F₁/A₁ = F₂/A₂. Worked example: force 100 N on piston area 0.01 m² gives pressure 10,000 Pa; on piston 0.1 m² force = 10,000 × 0.1 = 1000 N. Verified.
4. Archimedes'' principle: upthrust = weight of fluid displaced = ρ_fluid × V_displaced × g. Floatation: floating body displaces its own weight of fluid. Relative density = density of substance ÷ density of water; hydrometers measure liquid density (battery acid, milk).
5. Worked example: block volume 0.002 m³ fully immersed in water: upthrust = 1000 × 0.002 × 10 = 20 N. If block weighs 15 N, net upward force while fully immersed is 5 N, so it rises until it floats, settling with 75% of its volume submerged (U = mg; displaced volume 0.0015 m³), 25% above the surface. Verified.
6. Surface tension (liquid surface behaves like stretched skin — insects walk on water, droplets spherical) and viscosity (internal friction; thick oil flows slowly; viscosity falls as temperature rises) outline.

**Labelled diagram 1 — force–extension graph:**
```text
   F ^            /  breaking point
     |           /
     |          /  elastic limit
     |         /
     |        /  straight line: F = kx, gradient = k
     |       /
     +------/------------> extension x
     area under line = elastic energy 1/2 Fx
```

**Labelled diagram 2 — floatation/upthrust:**
```text
        [ BLOCK ]  weight mg downward
        ~~~~~~~~~  water surface
        upthrust U = rho V g upward (weight of water displaced)
        floating: U = mg, displaced water weight = block weight
```

| Quantity | Formula | Unit |
|---|---|---|
| Spring constant | k = F/x | N/m |
| Stress / strain | F/A ; x/L | Pa ; none |
| Young modulus | stress/strain | Pa |
| Liquid pressure | p = ρgh | Pa |
| Upthrust | U = ρVg | N |

Summary: F = kx within elastic limit and E = stress/strain describe solids; p = ρgh, Pascal and Archimedes describe fluids and floatation.

Practice:
1. Spring k = 50 N/m stretched 0.2 m. Calculate force and stored energy.
2. Calculate pressure at 2 m depth in oil density 800 kg/m³ (g = 10).
3. Hydraulic press: small piston 0.005 m², large 0.05 m², input force 200 N. Output force?
4. Object displaces 0.001 m³ water. Calculate upthrust.

Answers:
1. F = 50 × 0.2 = 10 N. Energy = ½ × 50 × 0.04 = 1.0 J.
2. p = 800 × 10 × 2 = 16,000 Pa.
3. Pressure = 200 ÷ 0.005 = 40,000 Pa; output = 40,000 × 0.05 = 2000 N.
4. U = 1000 × 0.001 × 10 = 10 N.'),
(4, 'Dispersion, total internal reflection, instruments, EM spectrum', '["4", "Dispersion, total internal reflection, instruments, EM spectrum", "Explain spectrum, critical angle, fibre optics; microscope/telescope", "Prism ray work", "Prisms, ray box"]'::jsonb, '- **Week 4 — Optics II/EM spectrum:** Dispersion, colours, critical angle/TIR, optical fibre, eye defects recap, microscope/telescope, EM spectrum order/uses/dangers. Activities: Prism work. Resources: Prisms.', 'TOPIC: Colour, critical angle, fibre optics, microscope/telescope and EM waves

Meaning: White light is a mixture of colours. When light travels from a denser to a less dense medium beyond the critical angle, it reflects totally inside — the basis of optical fibres. All electromagnetic waves travel at c = 3.0×10⁸ m/s in vacuum.

Dispersion and colour:
1. A prism disperses white light into spectrum red–orange–yellow–green–blue–indigo–violet (ROYGBIV) because refractive index is slightly higher for violet (bent most) than red (bent least). A second inverted prism recombines them to white (Newton).
2. Rainbow: dispersion and internal reflection in raindrops. Colour of objects: object reflects its colour and absorbs others; white reflects all, black absorbs all. Primary colours of light: red, green, blue (additive, screens); filters subtract colours.
3. Worked example: green light wavelength 5.0×10⁻⁷ m. Frequency f = c/λ = 3.0×10⁸ ÷ 5.0×10⁻⁷ = 6.0×10¹⁴ Hz. Verified.

Total internal reflection and instruments:
1. Critical angle c: angle of incidence in denser medium giving refraction angle 90°. sin c = 1/n. For glass n = 1.5: sin c = 0.667, c ≈ 41.8°. For water n = 1.33: c ≈ 48.8°. Beyond c, total internal reflection (TIR) — no refracted ray, brighter than mirror reflection.
2. Applications: optical fibres (communications, endoscopes — light zigzags by TIR in glass core), prism binoculars/periscopes (45° prisms), diamond sparkle (small critical angle ≈ 24°, so most entering rays exceed it and are totally internally reflected several times before exiting), mirage (hot air layers), cat''s-eye road studs.
3. Compound microscope: objective (short focal length) forms magnified real image; eyepiece magnifies further as magnifying glass; total magnification = objective × eyepiece. Worked example: objective ×10, eyepiece ×15 → total ×150. Verified.
4. Astronomical telescope: objective (long focal length) forms image of distant object at focal plane; eyepiece magnifies it; angular magnification = f_objective ÷ f_eyepiece. Worked example: f_o = 100 cm, f_e = 5 cm → magnification 20. Verified. Final image inverted — acceptable for stars.
5. EM spectrum in order of increasing frequency (decreasing wavelength): radio, microwave, infrared, visible, ultraviolet, X-rays, gamma rays. All transverse, need no medium, c = fλ. Uses/dangers: radio/TV communication; microwaves cooking/radar/satellite (heating); infrared remote controls/thermal imaging (burns); visible sight/photosynthesis; UV sterilisation/vitamin D (sunburn, skin cancer, eye damage); X-rays medical imaging/security (ionising — dose control); gamma cancer treatment/sterilisation (highly ionising, shielding).

**Labelled diagram 1 — dispersion by prism:**
```text
   white light ---->  /\        red (bent least) ------
                     /  \       orange --------------
                    /____\      yellow --------------
                                green ---------------
                                blue ----------------
                                violet (bent most) ---
```

**Labelled diagram 2 — total internal reflection in optical fibre:**
```text
   light in ->  \/\/\/\/\/\/\/\/\/\/\  -> light out
                 glass core (denser), cladding outside
   incidence angle > critical angle at each bounce: no escape
```

| Wave | Typical use | Danger/control |
|---|---|---|
| Radio/microwave | Communication, cooking | Heating at high power |
| Infrared | Remote, thermal camera | Burns |
| Ultraviolet | Sterilise, vitamin D | Sunburn, eyes |
| X-ray/gamma | Imaging, cancer therapy | Ionising; shielding, dose limits |

Summary: Prisms disperse white light; beyond critical angle (sin c = 1/n) light reflects totally, enabling fibres; EM waves share speed c and differ in frequency, use and hazard.

Practice:
1. Calculate critical angle for material n = 2.0.
2. Microscope objective ×4, eyepiece ×10. Total magnification?
3. Red light λ = 7.0×10⁻⁷ m. Calculate frequency.
4. List EM spectrum in order of increasing wavelength.

Answers:
1. sin c = 1/2 = 0.5 → c = 30°.
2. 4 × 10 = ×40.
3. f = 3.0×10⁸ ÷ 7.0×10⁻⁷ ≈ 4.3×10¹⁴ Hz.
4. Gamma, X-ray, UV, visible, infrared, microwave, radio.'),
(5, 'Electrostatics and capacitance', '["5", "Electrostatics and capacitance", "Coulomb''s law, field, potential; C = Q/V, series/parallel", "Electroscope demos; calculations", "Electroscope, charts"]'::jsonb, '- **Week 5 — Electrostatics/capacitance:** Charge, Coulomb, field lines/strength, potential, capacitors series/parallel, energy stored. Activities: Demos/sums. Resources: Electroscope.', 'TOPIC: Electric charge, Coulomb''s law, electric fields, potential and capacitors

Meaning: Electrostatics studies stationary charges. Like charges repel, unlike attract. A capacitor stores charge and energy in an electric field.

Charge, force and field:
1. Charge is quantised in units of e = 1.6×10⁻¹⁹ C; electrons negative, protons positive. Charging by friction (insulators), conduction and induction (conductors). Earthing removes charge safely — lightning conductors, fuel tanker chains.
2. Coulomb''s law: F = kQ₁Q₂/r² with k = 9.0×10⁹ N m²/C². Worked example: Q₁ = Q₂ = 1.0×10⁻⁶ C, r = 0.10 m. F = 9.0×10⁹ × 10⁻¹² ÷ 0.01 = 9.0×10⁻³ ÷ 0.01 = 0.90 N. Verified.
3. Electric field strength E = F/Q (N/C), direction of force on positive charge. Field lines: from positive to negative, never cross, closer = stronger. Near a point charge E = kQ/r²; between parallel plates E = V/d (uniform).
4. Worked example: plates 0.02 m apart with p.d. 100 V: E = 100 ÷ 0.02 = 5000 N/C. Force on electron = E × e = 5000 × 1.6×10⁻¹⁹ = 8.0×10⁻¹⁶ N. Verified.
5. Electric potential V = work done per unit charge (J/C = volt). Equipotential lines are perpendicular to field lines; no work moving charge along them.

Capacitors:
1. Capacitance C = Q/V (farad, F; practical units µF = 10⁻⁶ F, pF = 10⁻¹² F). Parallel-plate capacitor C = ε₀ε_rA/d: bigger area, closer plates, dielectric (insulator between plates) increase C.
2. Worked example: C = 2 µF charged to 12 V: Q = CV = 2×10⁻⁶ × 12 = 24×10⁻⁶ C = 24 µC. Energy stored = ½CV² = ½ × 2×10⁻⁶ × 144 = 144×10⁻⁶ J = 0.144 mJ. Verified.
3. Capacitors in parallel: C_total = C₁ + C₂ + … (same voltage, charges add). In series: 1/C_total = 1/C₁ + 1/C₂ + … (same charge, voltages add) — opposite pattern to resistors.
4. Worked example: 2 µF and 3 µF in parallel: 5 µF. In series: 1/C = 1/2 + 1/3 = 5/6 → C = 1.2 µF. Verified.
5. Uses: smoothing power supplies, timing circuits, camera flash, tuning radios, defibrillators (medical), touch screens. Safety: large capacitors store dangerous charge — discharge through resistor before handling.

**Labelled diagram 1 — field lines:**
```text
   positive charge          negative charge        parallel plates
        \ | /                    \ | /             + + + + + +
         \|/      lines out       \|/   lines in    | | | | | |  uniform E
        --(+)--                  --(-)--            - - - - - -
         /|\                      /|\              E = V/d
```

**Labelled diagram 2 — parallel-plate capacitor:**
```text
   plate A (+ + + + +)   lead to battery +
        dielectric (insulator)
   plate B (- - - - -)   lead to battery -
   C = Q/V ;  energy = 1/2 C V^2 ;  C = eps0 eps_r A/d
```

| Quantity | Formula | Unit |
|---|---|---|
| Coulomb force | F = kQ₁Q₂/r² | N |
| Field strength | E = F/Q = V/d (plates) | N/C |
| Capacitance | C = Q/V | F |
| Energy stored | ½CV² = ½QV | J |

Summary: Coulomb''s inverse-square law, field E = F/Q and capacitance C = Q/V govern electrostatics; parallel capacitors add, series combine reciprocally.

Practice:
1. Charges 2 µC and 3 µC, 0.3 m apart. Calculate force (k = 9.0×10⁹).
2. Capacitor 5 µF at 10 V: charge and energy?
3. 4 µF and 4 µF in series, then in parallel: total capacitance each way.
4. Plates 0.01 m apart, p.d. 50 V. Calculate E.

Answers:
1. F = 9.0×10⁹ × 2×10⁻⁶ × 3×10⁻⁶ ÷ 0.09 = 9.0×10⁹ × 6×10⁻¹² ÷ 0.09 = 0.054 ÷ 0.09 = 0.60 N.
2. Q = 5×10⁻⁶ × 10 = 50 µC. Energy = ½ × 5×10⁻⁶ × 100 = 250×10⁻⁶ J = 0.25 mJ.
3. Series: 1/C = 1/4 + 1/4 = 1/2 → 2 µF. Parallel: 8 µF.
4. E = 50 ÷ 0.01 = 5000 N/C.'),
(6, 'DC circuits II: Kirchhoff, internal resistance', '["6", "DC circuits II: Kirchhoff, internal resistance", "Solve networks; E = I(R+r); potentiometer principle", "Circuit practical, graphs", "Cells, resistors, meters"]'::jsonb, '- **Week 6 — DC II:** Kirchhoff laws, network resistors, internal resistance, potentiometer, meter conversion (shunt/multiplier). Activities: Practical/graphs. Resources: Circuits.', 'TOPIC: Network analysis, e.m.f. and internal resistance, potentiometer, meter conversion

Meaning: SS 1 covered Q = It, V = IR and series/parallel rules. SS 2 analyses networks with Kirchhoff''s laws and real cells whose internal resistance drops terminal voltage under load.

Kirchhoff''s laws and networks:
1. First law (current/junction): sum of currents entering a junction = sum leaving (charge conservation). Second law (voltage/loop): sum of e.m.f.s around a closed loop = sum of p.d.s (energy conservation).
2. Worked example: junction currents in: 2 A and 3 A; out: 4 A and I. 2 + 3 = 4 + I → I = 1 A out. Verified.
3. Worked example (two-loop style, single loop with two cells): e.m.f.s 6 V and 3 V aiding, resistors 2 Ω and 1 Ω in series. Total e.m.f. 9 V, total resistance 3 Ω, current I = 9 ÷ 3 = 3 A. P.d. across 2 Ω = 6 V, across 1 Ω = 3 V; sum 9 V checks. Verified.
4. Resistors recap with power: series R = R₁ + R₂ (same current), parallel 1/R = 1/R₁ + 1/R₂ (same voltage); power P = VI = I²R = V²/R; energy = Pt (kWh for billing: 1 kWh = 3.6×10⁶ J).

Internal resistance and potentiometer:
1. A real cell: e.m.f. E, internal resistance r. Terminal p.d. V = E − Ir = IR (R external). Current I = E/(R + r). Short-circuit current (R = 0) is E/r — large and dangerous for car batteries.
2. Worked example: E = 12 V, r = 0.5 Ω, R = 5.5 Ω. I = 12 ÷ 6.0 = 2.0 A. Terminal V = IR = 2.0 × 5.5 = 11 V; lost volts Ir = 1 V; 11 + 1 = 12 V checks. Verified.
3. Graph of V against I is straight line: intercept = E, gradient = −r. Maximum power transfer when R = r — but efficiency is only 50% there, so this is not the condition for maximum efficiency.
4. Potentiometer: uniform wire with steady current; p.d. along wire ∝ length. At balance point galvanometer reads zero, so unknown e.m.f. measured without drawing current: E₁/E₂ = l₁/l₂ (balance lengths). Worked example: standard cell 1.02 V balances at 51 cm; unknown balances at 75 cm. E = 1.02 × 75 ÷ 51 = 1.50 V. Verified.
5. Meter conversion: galvanometer to ammeter — low shunt resistor in parallel (most current bypasses meter); to voltmeter — high multiplier resistor in series. Worked example: meter resistance 100 Ω, full-scale 1 mA, to measure 10 V: total R = V/I = 10 ÷ 0.001 = 10,000 Ω; multiplier = 10,000 − 100 = 9,900 Ω. Verified.

**Labelled diagram 1 — junction (Kirchhoff 1):**
```text
        2 A in \        / 4 A out
                \      /
                 [ J ] ---- 1 A out (found by balance)
                /
        3 A in /
        sum in = sum out: 2 + 3 = 4 + 1
```

**Labelled diagram 2 — cell with internal resistance:**
```text
      +----[ R external ]----+
      |                      |
   [ E, r inside cell ]   V = IR (terminal p.d.)
      |                      |
      +--------- I -------->+
      E = I(R + r) ;  V = E - Ir
```

| Quantity | Formula | Note |
|---|---|---|
| Junction | ΣI_in = ΣI_out | Charge conservation |
| Loop | ΣE = ΣIR | Energy conservation |
| Terminal p.d. | V = E − Ir | Falls as I rises |
| Potentiometer | E₁/E₂ = l₁/l₂ | Zero current at balance |

Summary: Kirchhoff''s laws solve networks; real cells lose Ir volts internally; potentiometer compares e.m.f.s accurately at null balance.

Practice:
1. Junction: currents in 5 A, 2 A; out 3 A and I. Find I.
2. Cell E = 6 V, r = 1 Ω, R = 5 Ω. Find I and terminal p.d.
3. Potentiometer: 1.5 V balances 60 cm; unknown balances 40 cm. Find unknown.
4. A 2 kW heater runs 3 h. Energy in kWh and joules?

Answers:
1. 5 + 2 = 3 + I → I = 4 A out.
2. I = 6 ÷ 6 = 1 A. V = 1 × 5 = 5 V.
3. E = 1.5 × 40 ÷ 60 = 1.0 V.
4. 2 × 3 = 6 kWh = 6 × 3.6×10⁶ = 21.6×10⁶ J = 21.6 MJ.'),
(7, 'Magnetism and electromagnetism', '["7", "Magnetism and electromagnetism", "Field patterns; force on conductor F = BIl; motor principle", "Compass plotting; motor model", "Magnets, compasses, coils"]'::jsonb, '- **Week 7 — Magnetism:** Poles/fields, Earth''s field, electromagnet, force on conductor/charge, DC motor, moving-coil meter. Activities: Plotting. Resources: Magnets, compasses.', 'TOPIC: Magnetic fields, electromagnets, force on a conductor and the DC motor

Meaning: Magnets produce magnetic fields. Electric currents also produce magnetic fields, and magnetic fields exert forces on currents — the basis of motors, meters and loudspeakers.

Magnetic fields:
1. Poles: north-seeking and south-seeking; like poles repel, unlike attract; poles cannot be isolated (cutting a magnet gives two smaller magnets). Field lines go from N to S outside magnet; direction shown by compass needle; closer lines = stronger field. Magnetic flux density B measured in tesla (T).
2. Earth''s magnetic field: compass points roughly geographic north; declination is angle between magnetic and geographic north; dip/inclination is angle field makes with horizontal. Soft iron shields magnetic fields; magnetism induced in soft iron is temporary, in steel permanent.
3. Electromagnet: current in solenoid (coil) makes field like bar magnet; strength increases with current, number of turns, soft-iron core. Right-hand grip rule: fingers curl with current, thumb points to north end. Uses: electric bell, relay, scrapyard crane, loudspeaker, MRI (superconducting).
4. Worked example (field of straight wire): B ∝ I/r — doubling current doubles B; doubling distance halves B. (Quantitative formula B = μ₀I/2πr: I = 10 A, r = 0.05 m, μ₀ = 4π×10⁻⁷: B = 4π×10⁻⁷ × 10 ÷ (2π × 0.05) = 4×10⁻⁵ T. Verified.)

Force on conductor and motor:
1. A current-carrying conductor in magnetic field experiences force F = BIl sinθ (θ between conductor and field; maximum at 90°). Direction: Fleming''s left-hand rule — First finger Field, seCond finger Current, Thumb Motion (force).
2. Worked example: B = 0.5 T, I = 2 A, l = 0.10 m, θ = 90°: F = 0.5 × 2 × 0.10 = 0.10 N. Verified.
3. DC motor: coil in field experiences opposite forces on its two sides → torque/rotation; split-ring commutator reverses current each half turn to keep rotation one way; speed increased by stronger field, more turns, larger current, larger coil area. Back e.m.f. induced in spinning coil limits current.
4. Moving-coil galvanometer: coil in radial field deflects against spring; deflection ∝ current — basis of ammeters/voltmeters (Week 6 conversion). Loudspeaker: varying current in coil in magnet field vibrates cone, making sound.
5. Force on moving charge: F = BQv sinθ, circular path in uniform field — used in mass spectrometers and cathode-ray deflection outline.

**Labelled diagram 1 — bar magnet field:**
```text
           . - - - - - - - .
         /    field lines    \
        |  N ============> S  |   lines N -> S outside
         \                   /
           '' - - - - - - - ''
        compass needle aligns with field direction
```

**Labelled diagram 2 — Fleming''s left-hand rule / motor coil:**
```text
        Field (first finger)  ---->
        Current (second)      into page on one side, out on other
        Motion (thumb)        up on one side, down on other -> rotation
             [N]  coil  [S]   split-ring commutator reverses current
```

| Device | Principle | Key part |
|---|---|---|
| Electromagnet | Current in coil + iron core | Solenoid |
| DC motor | Force on conductor, commutator | Coil in field |
| Galvanometer | Deflection ∝ current | Coil + spring |
| Loudspeaker | Varying force vibrates cone | Coil + magnet |

Summary: Currents make fields and fields push currents (F = BIl); Fleming''s left-hand rule gives direction; motors and meters exploit this.

Practice:
1. Conductor l = 0.2 m, I = 3 A, B = 0.4 T at 90°. Calculate force.
2. State three ways to strengthen an electromagnet.
3. Why does a DC motor need a commutator?
4. A compass near a straight wire deflects. What does this show?

Answers:
1. F = 0.4 × 3 × 0.2 = 0.24 N.
2. More current, more turns, soft-iron core.
3. To reverse coil current every half turn so torque keeps same rotational direction.
4. Current produces a magnetic field around the wire (Oersted).'),
(8, 'Electromagnetic induction and AC', '["8", "Electromagnetic induction and AC", "Faraday/Lenz; generator, transformer; rms values", "Induction demos; calculations", "Coils, magnets, galvanometer"]'::jsonb, '- **Week 8 — Induction/AC:** Faraday, Lenz, generator (AC/DC), transformer, transmission, rms/peak, reactance outline. Activities: Demos/sums. Resources: Coils.', 'TOPIC: Faraday''s and Lenz''s laws, generators, transformers and AC quantities

Meaning: Electromagnetic induction is production of e.m.f. by changing magnetic flux. It is the reverse of the motor effect and generates nearly all mains electricity.

Induction laws and generators:
1. Faraday''s law: induced e.m.f. ∝ rate of change of magnetic flux linkage (flux × turns). Bigger/faster change, more turns, stronger magnet → larger e.m.f. No change, no e.m.f. — steady field induces nothing.
2. Lenz''s law: induced current direction opposes the change causing it (energy conservation). Pushing magnet into coil: coil face becomes like pole to repel it; pulling out: attracts it back. Fleming''s right-hand rule (generator rule): thumb Motion, first finger Field, second finger induced Current.
3. AC generator (alternator): coil rotated in magnetic field; e.m.f. sinusoidal, reversing each half turn; slip rings keep AC output. DC generator: split-ring commutator rectifies output to pulsating DC. Bicycle dynamo, hydro/thermal power stations spin alternators with turbines.
4. Worked example: coil 200 turns, flux change 0.01 Wb in 0.05 s. E.m.f. ≈ NΔΦ/Δt = 200 × 0.01 ÷ 0.05 = 40 V. Verified.

Transformers and AC:
1. Transformer: AC in primary coil makes changing flux in laminated soft-iron core, inducing e.m.f. in secondary. V_s/V_p = N_s/N_p. Step-up: more secondary turns; step-down: fewer. Works only with AC (changing flux). Laminations reduce eddy currents; core losses and copper heating reduce efficiency.
2. Worked example: primary 240 V, N_p = 1200, N_s = 100. V_s = 240 × 100 ÷ 1200 = 20 V. Ideal power: V_pI_p = V_sI_s; if secondary current 6 A, primary current = 20 × 6 ÷ 240 = 0.5 A. Verified.
3. Electricity transmission: step up voltage for grid (about 330 kV transmission in Nigeria — check current TCN figure) so current is small and heating loss I²R in cables is tiny; step down in stages to nominal 240 V/50 Hz for homes (confirm nominal voltage against current syllabus/utility figure). Worked example: delivering the same power 240 kW at transmission voltage 240 V needs 1000 A; at 24,000 V needs 10 A. Cable heating loss = I²R_cable for the same cable resistance, so loss falls by factor (1000/10)² = 10,000. Verified.
4. AC quantities: peak voltage V₀, frequency f (Nigeria mains 50 Hz, period 0.02 s), rms values V_rms = V₀/√2 ≈ 0.707V₀ — the DC-equivalent heating value. Mains "240 V" is rms; peak ≈ 240 × 1.414 = 339 V. Verified.
5. Reactance outline: inductor opposes change of current (X_L = 2πfL), capacitor opposes more at low frequency (X_C = 1/2πfC); impedance combines resistance and reactance. Rectification (diodes) converts AC to DC for electronics.

**Labelled diagram 1 — transformer:**
```text
      primary coil        laminated iron core        secondary coil
      Np turns      ===========================      Ns turns
      AC in 240 V   |  changing flux in core  |      AC out Vs
                    ===========================
      Vs/Vp = Ns/Np   (step-up if Ns > Np, step-down if Ns < Np)
```

**Labelled diagram 2 — AC sine wave:**
```text
   V ^      peak V0
     |       _--_                 _--_
     |     /      \             /      \
     +----/--------\-----------/--------\----> t
     |              \        /
     |               \_--_ _/
        period T = 1/f ;  Vrms = V0/sqrt(2)
```

| Quantity | Formula | Note |
|---|---|---|
| Induced e.m.f. | E ∝ NΔΦ/Δt | Faraday |
| Transformer | V_s/V_p = N_s/N_p | AC only |
| Ideal transformer power | V_pI_p = V_sI_s | Efficiency < 100% real |
| RMS voltage | V_rms = V₀/√2 | Heating equivalent |

Summary: Changing flux induces e.m.f. (Faraday), opposing change (Lenz); generators and transformers supply and distribute AC efficiently at high voltage.

Practice:
1. Transformer: V_p = 240 V, N_p = 600, N_s = 50. Find V_s.
2. Mains peak voltage if rms is 240 V?
3. Why can''t a transformer work on steady DC?
4. Coil 100 turns, flux change 0.005 Wb in 0.01 s. Induced e.m.f.?

Answers:
1. V_s = 240 × 50 ÷ 600 = 20 V.
2. V₀ = 240 × 1.414 ≈ 339 V.
3. Steady DC gives constant flux; no flux change, no induced e.m.f. (except at switch on/off).
4. E = 100 × 0.005 ÷ 0.01 = 50 V.'),
(9, 'Atomic and nuclear physics', '["9", "Atomic and nuclear physics", "Atomic models, radioactivity, half-life, fission/fusion", "Data/graph work (no sources)", "Charts, graph paper"]'::jsonb, '- **Week 9 — Atomic/nuclear:** Models, spectra outline, α/β/γ, half-life, background, fission/fusion, uses/dangers, binding energy outline. Activities: Data work. Resources: Charts.', 'TOPIC: Atomic models, radioactivity, half-life, fission, fusion and uses

Meaning: Atoms have a tiny dense nucleus (protons and neutrons) with electrons around it. Unstable nuclei decay radioactively, emitting alpha, beta or gamma radiation.

Atomic structure:
1. Models: Dalton solid sphere → Thomson plum-pudding → Rutherford gold-foil (most alpha particles passed through, few deflected strongly: atom mostly empty, positive charge concentrated in nucleus) → Bohr electrons in shells/energy levels → modern electron cloud. Proton number Z defines element; nucleon number A = protons + neutrons; isotopes have same Z, different neutrons (carbon-12/13/14).
2. Electrons move between energy levels absorbing/emitting photons: emission spectra (coloured lines, each element unique — flame tests, star analysis), absorption spectra (dark lines). Ionisation removes electrons (radiation, heat, collisions).
3. Worked example: uranium-238 has Z = 92, A = 238, neutrons = 238 − 92 = 146. Verified.

Radioactivity and half-life:
1. Alpha (α): helium nucleus (2p + 2n), charge +2, stopped by paper/skin, strongly ionising, short range. Beta (β): fast electron from nucleus (neutron → proton + electron), charge −1, stopped by few mm aluminium. Gamma (γ): EM radiation, no charge/mass, reduced by thick lead/concrete, weakly ionising, long range.
2. Decay equations conserve A and Z: e.g. ²³⁸U → ²³⁴Th + ⁴He (alpha); ¹⁴C → ¹⁴N + β (beta). Decay is random and spontaneous — unaffected by temperature, pressure or chemical state.
3. Half-life: time for half the nuclei (or activity/count rate) to decay. Worked example: sample count rate 800 counts/min, half-life 5 days. After 5 days 400, after 10 days 200, after 15 days 100 counts/min (background subtracted). Verified. Graph of activity against time is exponential decay curve; half-life read where value halves.
4. Background radiation: cosmic rays, rocks/soil (radon), building materials, food, medical sources. Detection: Geiger–Müller tube, cloud chamber, photographic film, dosimeter badges for workers.
5. Uses and dangers: medical tracers/imaging, cancer radiotherapy, sterilising equipment/food, thickness gauges, smoke detectors (americium-241 alpha), carbon-14 dating (half-life 5,730 years; organic material only, useful to about 50,000 years). Ionising radiation damages cells/DNA — cancer, burns; safety: time short, distance large, shielding, tongs, labelled storage, never handle sources in school practicals.
6. Fission: heavy nucleus (uranium-235) splits by neutron into smaller nuclei + neutrons + energy — chain reaction controlled in nuclear reactors (moderator, control rods, coolant), uncontrolled in atomic bomb. Fusion: light nuclei join (hydrogen → helium in Sun/stars), huge energy, needs extreme temperature; research reactors aim for clean power. E = mc² links mass loss to energy released.

**Labelled diagram 1 — Rutherford atom:**
```text
              electron shell
           . - - - - - - - .
         /        ( + )       \    nucleus: protons + neutrons
        |      tiny, dense     |   electrons around, mostly empty space
         \                    /
           '' - - - - - - - ''
```

**Labelled diagram 2 — half-life decay curve:**
```text
   activity ^ 800 *
            |      \
            | 400 - - *        half-life = 5 days
            |          \
            | 200 - - - - *
            |              \
            | 100 - - - - - - *
            +----|----|----|----> time (days)
                 5    10   15
```

| Radiation | Nature | Charge | Stopped by | Ionising |
|---|---|---|---|---|
| Alpha | Helium nucleus | +2 | Paper | Strong |
| Beta | Electron | −1 | Aluminium (mm) | Medium |
| Gamma | EM wave | 0 | Lead/concrete (thick) | Weak |

Summary: Rutherford–Bohr atom, α/β/γ decay with half-life, and fission/fusion energy frame nuclear physics, with strict safety for ionising radiation.

Practice:
1. Carbon-14: Z = 6. How many neutrons?
2. Count rate 1,600/min, half-life 2 h. Rate after 6 h (background ignored)?
3. Which radiation is most penetrating, which most ionising?
4. Distinguish fission from fusion.

Answers:
1. 14 − 6 = 8 neutrons.
2. 6 h = 3 half-lives: 1600 → 800 → 400 → 200/min.
3. Gamma most penetrating; alpha most ionising.
4. Fission splits heavy nucleus; fusion joins light nuclei; both release energy.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/calculation/graph questions timed", "Timed mock and review", "Mock paper, graph paper"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — mechanics, optics, electricity/magnetism, atomic physics

Meaning: Revision week. No new topic. Students revise formulae, diagrams, graphs and calculations from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Mechanics (Weeks 1–3): F = mv²/r, gravitation, SHM periods, Hooke/Young modulus, p = ρgh, Archimedes. Graph skills: T²–l, F–x gradients.
2. Optics/EM (Week 4): dispersion order, sin c = 1/n, TIR/fibres, magnification, EM spectrum uses/dangers, c = fλ.
3. Electricity (Weeks 5–6): Coulomb, E = V/d, C = Q/V series/parallel, Kirchhoff, V = E − Ir, potentiometer ratio.
4. Magnetism/induction (Weeks 7–8): F = BIl, Fleming rules (left motor, right generator), Faraday/Lenz, transformer ratio, rms.
5. Atomic (Week 9): α/β/γ table, half-life halving, decay equations, fission/fusion.
6. Exam technique: formula → substitution with SI units → answer with unit; state constants; graphs titled with labelled axes; allocate time by marks.

**Labelled diagram 1 — revision formula map:**
```text
   [CIRCULAR F=mv^2/r]--[SHM T=2pi sqrt(l/g)]--[ELASTIC F=kx, p=rhog h]
              |                                        |
   [OPTICS sin c=1/n]--[CAPACITOR C=Q/V]--[KIRCHHOFF, V=E-Ir]
              |                                        |
   [MOTOR F=BIl]--[TRANSFORMER Vs/Vp=Ns/Np]--[HALF-LIFE halving]
```

**Labelled diagram 2 — answer layout for calculations:**
```text
   Given: values with SI units converted
   Formula: stated   Substitution: numbers in   Answer: value + unit
   Check: size sensible? sign/direction stated?
```

Mock examination (original, past-question-style; 1 hour):
Objective (choose one):
1. Centripetal force for m = 1 kg, v = 2 m/s, r = 0.5 m is: A. 2 N B. 4 N C. 8 N D. 16 N
2. Pendulum period depends on: A. mass B. amplitude (small) C. length D. bob material
3. Critical angle for n = 1.5 is about: A. 24° B. 42° C. 49° D. 60°
4. Capacitors 2 µF and 2 µF in parallel give: A. 1 µF B. 2 µF C. 4 µF D. 8 µF
5. Terminal p.d. falls under load because of: A. e.m.f. B. internal resistance C. capacitance D. inductance
6. Force on conductor is maximum when conductor is: A. parallel to field B. at 90° to field C. stationary D. uncharged
7. Transformer works on: A. DC only B. AC only C. both equally D. neither
8. Most ionising radiation: A. alpha B. beta C. gamma D. X-ray
Theory:
9. (a) Spring k = 100 N/m stretched 0.03 m: force and energy (4 marks). (b) Block displaces 0.0015 m³ water: upthrust (3 marks).
10. (a) Cell E = 9 V, r = 1 Ω, R = 8 Ω: current and terminal p.d. (4 marks). (b) State Kirchhoff''s laws (2 marks).
11. (a) Transformer 240 V to 12 V, primary turns 2000: secondary turns (3 marks). (b) Explain Lenz''s law with magnet/coil example (4 marks).
12. Sample activity 640/min, half-life 4 days. Activity after 12 days; sketch decay curve (5 marks).

Answers/marking guide:
1. C (1×4÷0.5=8). 2. C. 3. B. 4. C. 5. B. 6. B. 7. B. 8. A.
9. F = 3 N; E = ½×100×0.0009 = 0.045 J. Upthrust = 1000×0.0015×10 = 15 N.
10. I = 9÷9 = 1 A; V = 8 V. Junction currents; loop e.m.f.s = p.d.s.
11. N_s = 2000×12÷240 = 100 turns. Induced current opposes change; pushing N pole in makes coil face N to repel.
12. 12 days = 3 half-lives: 640→320→160→80/min; exponential curve labelled.

| Week | Must-know diagram | Must-know formula |
|---|---|---|
| 1–2 | Circular forces; SHM graph | F = mv²/r; T = 2π√(l/g) |
| 3–4 | F–x graph; prism; fibre | E = stress/strain; sin c = 1/n |
| 5–6 | Field lines; internal resistance | C = Q/V; V = E − Ir |
| 7–8 | Motor coil; transformer | F = BIl; V_s/V_p = N_s/N_p |
| 9 | Decay curve | Halving per half-life |

Summary: SS 2 Second Term Physics moves from circular motion to nuclear physics; success rests on formulae with SI units, labelled diagrams and gradient graphs.

Practice: Complete the mock above under timed conditions, then mark strictly with the guide and redo every calculation that lost unit/working marks.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'physics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'chemistry', 'Chemistry', 'science', 8, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary Chemistry, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Chemistry.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical requirements, data booklet values and permitted materials from the current syllabus.\n- **Calculations verified** in this source; students show balanced equation → mole ratio → substitution → answer with unit. State RAMs and molar volume used.\n- **Safety ceiling:** dilute reagents for student work; concentrated acids, chlorine/bromine generation and electrolysis of molten salts are teacher demonstration or theory only; organic flammables small quantities, no naked flames nearby.\n- **Organic scope:** naming, homologous series, properties and key reactions of alkanes, alkenes, alkynes, alkanols, alkanoic acids and esters; mechanisms beyond addition/substitution outlines are not required at this level.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Stoichiometry II', '["1", "Stoichiometry II", "Limiting reagent, % yield/purity, empirical/molecular formula, gas volumes", "Calculation drills", "Calculators, periodic table"]'::jsonb, '- **Week 1 — Stoichiometry II:** Mole ratios, limiting/excess, yield, purity, empirical/molecular, gas volumes, solution stoichiometry recap. Activities: Drills. Resources: Calculators.', 'TOPIC: Limiting reagent, percentage yield and purity, empirical formula, gas volumes

Meaning: Stoichiometry uses balanced equations and mole ratios to calculate masses, volumes and concentrations of reactants and products. SS 1 introduced the mole; SS 2 applies it to real, imperfect reactions.

Mole ratios and limiting reagent:
1. Steps for every calculation: write balanced equation → convert given quantity to moles → use mole ratio → convert to required quantity (mass = moles × molar mass; gas volume = moles × 22.4 dm³ at s.t.p.; solution moles = concentration × volume in dm³).
2. Limiting reagent is used up first and limits product; excess reagent remains. Worked example: Zn + 2HCl → ZnCl₂ + H₂. 6.5 g Zn (0.10 mol, Zn = 65) with 0.30 mol HCl. Zn needs 0.20 mol HCl; HCl is excess (0.10 mol left), Zn limiting. H₂ formed = 0.10 mol = 2.24 dm³ at s.t.p. Verified.
3. Percentage yield = (actual yield ÷ theoretical yield) × 100%. Losses: incomplete reaction, side reactions, transfer/filtration losses, reversible equilibrium. Worked example: theoretical CaO from limestone 56 g, actual 42 g: yield = 42 ÷ 56 × 100 = 75%. Verified.
4. Percentage purity: impure sample, only pure part reacts. Worked example: 10.0 g impure CaCO₃ (M = 100) gives 0.08 mol CO₂ on heating (CaCO₃ → CaO + CO₂). Pure CaCO₃ = 0.08 mol = 8.0 g. Purity = 8.0 ÷ 10.0 × 100 = 80%. Verified.

Empirical and molecular formulae:
1. Empirical formula: simplest whole-number ratio of atoms. From percentage composition: divide % by RAM, divide by smallest; if a ratio ends in .5 multiply all by 2 (by 3 for .33/.67 endings), then round to whole numbers. Worked example: compound 40% C, 6.7% H, 53.3% O. C: 40÷12 = 3.33; H: 6.7÷1 = 6.7; O: 53.3÷16 = 3.33. Divide by 3.33: C 1, H 2, O 1 → empirical CH₂O. Verified.
2. Molecular formula = empirical × n, where n = molar mass ÷ empirical mass. Above: empirical mass = 12 + 2 + 16 = 30. If molar mass 180 (glucose), n = 6 → C₆H₁₂O₆. Verified.
3. Gas volumes: equal moles of gases occupy equal volumes at same temperature/pressure (Avogadro). Volume ratios in equations = mole ratios for gases. Worked example: CH₄ + 2O₂ → CO₂ + 2H₂O. Burning 5 dm³ methane needs 10 dm³ oxygen, forms 5 dm³ CO₂ (same conditions). Verified.
4. Solution stoichiometry recap: moles = c × V(dm³). Worked example: 25.0 cm³ of 0.10 mol/dm³ NaOH contains 0.10 × 0.025 = 0.0025 mol. Verified.

**Labelled diagram 1 — stoichiometry road map:**
```text
   given mass/volume/concentration
              |  convert to MOLES
              v
   balanced equation mole ratio  (e.g. 1 : 2 : 1)
              |  convert moles to required quantity
              v
   mass (x M) / gas volume (x 22.4) / solution (c = n/V)
```

**Labelled diagram 2 — limiting reagent:**
```text
   Zn 0.10 mol  +  HCl 0.30 mol  ->  H2 0.10 mol
   [Zn used up]    [0.10 mol HCl left over]
   limiting = Zn (decides product)   excess = HCl
```

| Quantity | Conversion | Unit |
|---|---|---|
| Mass ↔ moles | n = m/M | g, mol |
| Gas volume (s.t.p.) | V = n × 22.4 | dm³ |
| Solution | n = c × V | mol/dm³, dm³ |
| Yield/purity | actual/theoretical × 100 | % |

Summary: Balanced equation mole ratios, limiting reagent, yield, purity and empirical formula calculations all route through moles.

Practice:
1. Mg + 2HCl → MgCl₂ + H₂. Mass of Mg (24) needed to make 0.25 mol H₂?
2. Theoretical yield 80 g, actual 60 g. Percentage yield?
3. Compound: 75% C, 25% H. Empirical formula?
4. Volume at s.t.p. of 0.50 mol CO₂?

Answers:
1. Ratio 1:1, Mg = 0.25 mol × 24 = 6.0 g.
2. 60 ÷ 80 × 100 = 75%.
3. C: 75÷12 = 6.25; H: 25÷1 = 25. Ratio 1:4 → CH₄.
4. 0.50 × 22.4 = 11.2 dm³.'),
(2, 'Chemical kinetics', '["2", "Chemical kinetics", "Measure rate; collision theory; factors and catalysts; graphs", "Rate practical (teacher-directed)", "Marble chips, dilute acid, gas syringe/balance"]'::jsonb, '- **Week 2 — Kinetics:** Rate definition/measurement, graphs, concentration/temperature/surface area/catalyst, collision theory, activation energy. Activities: Practical. Resources: Acid, chips.', 'TOPIC: Measuring rate, collision theory, factors affecting rate and catalysts

Meaning: Rate of reaction is change in amount/concentration of reactant or product per unit time. Fast: explosion, precipitation. Slow: rusting, fermentation.

Measuring and graphing rate:
1. Methods: volume of gas produced (gas syringe/inverted burette), loss in mass (balance, gas escapes), time for precipitate to obscure a mark (thiosulfate + acid), colour change, pH/conductivity change. Rate from graph gradient: steepest at start (highest concentration), flattening as reactants used up; gradient at a point = tangent slope.
2. Worked example: 60 cm³ gas produced in first 30 s: average rate = 60 ÷ 30 = 2.0 cm³/s over that interval; initial rate from tangent is higher. Verified.
3. Collision theory: reaction occurs when particles collide with energy at least activation energy (E_a) and correct orientation. Rate increases with more frequent and more energetic collisions.

Factors affecting rate:
1. Concentration (solutions) / pressure (gases): more particles per volume → more collisions. Worked example outline: doubling concentration of one reactant often roughly doubles rate in a simple first-order case (exact order is beyond this level unless data given).
2. Temperature: particles move faster, collide more often and much more exceed E_a. Rule of thumb: +10 °C roughly doubles rate for many reactions. Food spoils faster warm; fridge slows decay.
3. Surface area: powder reacts faster than lumps (more exposed particles) — powdered limestone vs chips with acid; flour dust explosion hazard.
4. Catalyst: provides alternative pathway with lower E_a, speeds reaction, unchanged chemically at end. Examples: MnO₂ in H₂O₂ decomposition, iron in Haber, V₂O₅ in Contact, enzymes in body/fermentation (biological catalysts, specific, denatured by heat/pH extremes). Inhibitors slow reactions (food preservatives).
5. Light: photosynthesis, silver salts in photography, chlorine–methane substitution.
6. Energy profile: reactants → peak (activated complex, E_a) → products. Catalyst lowers peak. Exothermic products lower than reactants; endothermic higher (Week 4).

**Labelled diagram 1 — volume–time graph:**
```text
   gas volume ^                    ______ plateau (reactant used up)
              |                ___/
              |             __/   gradient = rate
              |          _/       steepest at start
              |       _/
              |    _/
              +--/----------------------> time
```

**Labelled diagram 2 — energy profile with catalyst:**
```text
   energy ^            /\  peak without catalyst (Ea larger)
          |           /  \      /\ peak with catalyst (Ea smaller)
          | reactants/    \    /  \______ products
          | ________       \__/ 
          +--------------------------------> reaction progress
   Ea measured from reactant level to peak in each case; catalyst lowers peak
```

| Factor increase | Collision effect | Rate |
|---|---|---|
| Concentration/pressure | More frequent collisions | Faster |
| Temperature | More frequent + more energetic | Much faster |
| Surface area | More exposed particles | Faster |
| Catalyst | Lower E_a pathway | Faster |

Summary: Rate is measured by gas volume, mass loss or precipitate time; collision theory explains concentration, temperature, surface area and catalyst effects.

Practice:
1. State collision theory in two points.
2. Why does powdered CaCO₃ react faster with acid than chips?
3. 90 cm³ gas in 45 s: average rate?
4. What is a catalyst? Give two industrial examples.

Answers:
1. Particles must collide; collisions need energy ≥ E_a (and suitable orientation).
2. Larger surface area exposes more particles to acid, more collisions per second.
3. 90 ÷ 45 = 2.0 cm³/s.
4. Speeds reaction via lower E_a pathway, unchanged at end. Iron (Haber), V₂O₅ (Contact), MnO₂ (H₂O₂) any two.'),
(3, 'Chemical equilibrium', '["3", "Chemical equilibrium", "Dynamic equilibrium, Le Chatelier, Kc calculations", "Colour-change demo; calculations", "Charts, calculators"]'::jsonb, '- **Week 3 — Equilibrium:** Reversible reactions, dynamic equilibrium, Le Chatelier (concentration/pressure/temperature/catalyst), Kc expression/calculation, industrial compromise. Activities: Demo/sums. Resources: Charts.', 'TOPIC: Dynamic equilibrium, Le Chatelier''s principle and equilibrium constant Kc

Meaning: A reversible reaction proceeds both ways. At dynamic equilibrium forward and reverse rates are equal; concentrations stay constant (not necessarily equal).

Equilibrium and Le Chatelier:
1. Examples: N₂ + 3H₂ ⇌ 2NH₃ (Haber, exothermic forward); 2SO₂ + O₂ ⇌ 2SO₃ (Contact, exothermic); CaCO₃ ⇌ CaO + CO₂ (in closed vessel); hydrated copper(II) sulfate ⇌ anhydrous + water (blue ⇌ white, heat drives right; reversible in closed system/with water vapour present).
2. Le Chatelier''s principle: if a condition changes, equilibrium shifts to oppose the change. Increase concentration of reactant → shift right (more product). Increase pressure (gases) → shift to fewer gas moles. Increase temperature → shift in endothermic direction. Catalyst: reaches equilibrium faster, position unchanged (speeds both directions equally).
3. Haber compromise: high pressure favours NH₃ (4 mol gas → 2 mol) but plant costly/dangerous; low temperature favours NH₃ (exothermic) but too slow; industry uses about 450 °C, 200 atm, iron catalyst — acceptable rate and yield, unreacted gases recycled.
4. Worked example (pressure): N₂ + 3H₂ ⇌ 2NH₃: left 4 mol gas, right 2 mol; increasing pressure shifts right. For H₂ + I₂ ⇌ 2HI: 2 mol each side; pressure change has no effect on position. Verified by mole count.

Equilibrium constant:
1. For aA + bB ⇌ cC + dD, Kc = [C]ᶜ[D]ᵈ ÷ ([A]ᵃ[B]ᵇ), concentrations in mol/dm³ at equilibrium. Large Kc: products favoured. Small Kc: reactants favoured. Kc changes only with temperature.
2. Worked example: H₂ + I₂ ⇌ 2HI. Equilibrium [H₂] = 0.10, [I₂] = 0.10, [HI] = 0.80 mol/dm³. Kc = 0.80² ÷ (0.10 × 0.10) = 0.64 ÷ 0.01 = 64. Verified (Δn = 0, so units cancel). Kc units = (mol/dm³)^Δn, Δn = moles gaseous products − reactants.
3. Worked example: N₂O₄ ⇌ 2NO₂, [N₂O₄] = 0.20, [NO₂] = 0.40. Kc = 0.40² ÷ 0.20 = 0.16 ÷ 0.20 = 0.80 mol/dm³. Verified.
4. Colour demo outline: brown NO₂ ⇌ colourless N₂O₄; warming darkens (endothermic forward), cooling pales — Le Chatelier in action (teacher sealed tube only; NO₂ is toxic).

**Labelled diagram 1 — rates reaching equilibrium:**
```text
   rate ^  forward rate \
        |                \
        |                 \________ equal rates = equilibrium
        |                /‾‾‾‾‾‾‾‾
        |  reverse rate /
        +------------------------------> time
        concentrations constant (not equal) after this point
```

**Labelled diagram 2 — Haber shifts:**
```text
   N2 + 3H2  <====>  2NH3     forward exothermic, 4 mol -> 2 mol gas
   increase pressure  -> shift RIGHT (fewer moles)
   increase temperature -> shift LEFT (endothermic reverse)
   catalyst -> faster equilibrium, same position
```

| Change | Shift (Haber) | Reason |
|---|---|---|
| ↑ pressure | Right, more NH₃ | Fewer gas moles |
| ↑ temperature | Left, less NH₃ | Forward exothermic |
| ↑ [N₂] | Right | Oppose added reactant |
| Add catalyst | No shift | Both rates faster |

Summary: Dynamic equilibrium balances forward/reverse rates; Le Chatelier predicts shifts; Kc quantifies position and changes only with temperature.

Practice:
1. State Le Chatelier''s principle.
2. 2SO₂ + O₂ ⇌ 2SO₃ exothermic. Effect of (a) ↑ pressure (b) ↑ temperature on yield?
3. A ⇌ B + C, equilibrium [A] = 0.50, [B] = [C] = 0.30. Calculate Kc.
4. Why does catalyst not change equilibrium yield?

Answers:
1. System shifts to oppose imposed change.
2. (a) Right (3 mol → 2 mol), more SO₃. (b) Left, less SO₃.
3. Kc = (0.30 × 0.30) ÷ 0.50 = 0.09 ÷ 0.50 = 0.18 mol/dm³.
4. It speeds forward and reverse equally; position unchanged, reached sooner.'),
(4, 'Energetics', '["4", "Energetics", "Exo/endothermic, ΔH, Hess''s law, bond energies, calorimetry", "Calorimetry practical", "Calorimeters, thermometers"]'::jsonb, '- **Week 4 — Energetics:** ΔH sign, energy profiles, calorimetry Q = mcΔT, Hess cycles, bond energies, fuels. Activities: Calorimetry. Resources: Calorimeters.', 'TOPIC: Exothermic/endothermic reactions, calorimetry, Hess''s law and bond energies

Meaning: Chemical reactions involve energy changes. Enthalpy change ΔH is heat change at constant pressure; exothermic ΔH negative (heat released), endothermic ΔH positive (heat absorbed).

Energy profiles and calorimetry:
1. Exothermic: combustion, neutralisation, respiration, rusting (slow). Products lower energy than reactants; surroundings warm. Endothermic: photosynthesis, thermal decomposition of CaCO₃, dissolving ammonium nitrate (cold pack), electrolysis.
2. Calorimetry: heat change Q = mcΔT (m mass of solution/water g, c = 4.2 J/g/°C for water, ΔT temperature change). Then scale to per mole: ΔH = Q ÷ moles with sign — negative when reaction releases heat measured in water (exothermic), positive when it absorbs heat (endothermic).
3. Worked example: 100 g water heated by burning fuel, ΔT = 20 °C. Q = 100 × 4.2 × 20 = 8,400 J = 8.4 kJ absorbed by water, released by fuel. If 0.02 mol fuel burned, ΔH_c ≈ −8.4 ÷ 0.02 = −420 kJ/mol (heat losses make magnitude smaller than true value). Verified.
4. Worked example (neutralisation outline): 50 cm³ 1.0 mol/dm³ HCl + 50 cm³ 1.0 mol/dm³ NaOH, ΔT = 6.5 °C, total mass 100 g. Q = 100 × 4.2 × 6.5 = 2,730 J. Moles water formed = 0.050 mol. ΔH_neut = −2.73 ÷ 0.050 = −54.6 kJ/mol (accepted about −57 kJ/mol; losses explain difference). Verified.

Hess''s law and bond energies:
1. Hess''s law: total enthalpy change is independent of route. Use cycles to find ΔH values hard to measure directly (formation of CO, lattice processes outline).
2. Worked example: C + O₂ → CO₂ ΔH = −394 kJ/mol; CO + ½O₂ → CO₂ ΔH = −283 kJ/mol. Find C + ½O₂ → CO. Route: direct = via CO: −394 = ΔH + (−283) → ΔH = −111 kJ/mol. Verified.
3. Bond energies: breaking bonds absorbs energy (+), making bonds releases (−). ΔH ≈ Σ(bonds broken) − Σ(bonds formed). Average bond energies (kJ/mol): H–H 436, Cl–Cl 242, H–Cl 431, C–H 413, O=O 498, O–H 463, C=O (CO₂) 805, Br–Br 193, H–Br 366.
4. Worked example: H₂ + Cl₂ → 2HCl. Broken: 436 + 242 = 678. Formed: 2 × 431 = 862. ΔH = 678 − 862 = −184 kJ/mol. Verified.
5. Fuels compared: energy per gram, cost, availability, pollution (CO₂ greenhouse, SO₂ acid rain, CO poisoning, particulates). Hydrogen: high energy/g, product water, but storage/explosion issues. Biofuels renewable but land competition.

**Labelled diagram 1 — energy profiles:**
```text
   EXOTHERMIC (dH negative)        ENDOTHERMIC (dH positive)
   energy ^ reactants /\           energy ^            /\ products
          |          /  \                 |           /  \____
          |         /    \____ products   | reactants/
          |                               | ________/
          +-------------> progress        +-------------> progress
```

**Labelled diagram 2 — Hess cycle (carbon to CO2):**
```text
        C + O2 ---------------------> CO2
           \    dH = -394 kJ/mol     ^
            \                        | CO + 1/2 O2 -> CO2
             v  C + 1/2 O2 -> CO     | dH = -283
              --------> CO ----------+
        -394 = dH + (-283)  =>  dH = -111 kJ/mol
```

| Process | Sign of ΔH | Example |
|---|---|---|
| Combustion | Negative | CH₄ burning |
| Neutralisation | Negative | HCl + NaOH |
| Thermal decomposition | Positive | CaCO₃ heating |
| Photosynthesis | Positive | Plants making glucose |

Summary: ΔH negative exothermic, positive endothermic; calorimetry Q = mcΔT, Hess cycles and bond energies calculate enthalpy changes.

Practice:
1. 200 g water ΔT = 10 °C. Calculate Q (c = 4.2).
2. H–H 436, Br–Br 193, H–Br 366 kJ/mol. ΔH for H₂ + Br₂ → 2HBr?
3. Is dissolving ammonium nitrate in cold pack exo or endothermic? Explain.
4. State Hess''s law.

Answers:
1. Q = 200 × 4.2 × 10 = 8,400 J = 8.4 kJ.
2. Broken 436 + 193 = 629; formed 2 × 366 = 732; ΔH = 629 − 732 = −103 kJ/mol.
3. Endothermic: absorbs heat from surroundings, temperature falls.
4. Enthalpy change independent of route taken.'),
(5, 'Electrolysis', '["5", "Electrolysis", "Ions, electrodes, products, Faraday calculations", "Electrolysis practical (dilute solutions)", "Cells, electrodes, power supply"]'::jsonb, '- **Week 5 — Electrolysis:** Electrolytes, anode/cathode reactions, selective discharge, applications (plating, extraction, chlor-alkali), Faraday Q = It. Activities: Practical. Resources: Cells.', 'TOPIC: Electrolytes, electrode reactions, selective discharge, applications and Faraday''s laws

Meaning: Electrolysis decomposes an electrolyte (molten or aqueous ionic compound) by electric current. Cations move to cathode (negative electrode) and gain electrons (reduction); anions to anode (positive) and lose electrons (oxidation).

Electrode reactions and selective discharge:
1. Molten lead(II) bromide (theory/demo): Pb²⁺ + 2e⁻ → Pb at cathode; 2Br⁻ → Br₂ + 2e⁻ at anode. Molten sodium chloride gives sodium and chlorine (industrial, huge current).
2. Aqueous solutions: water ions H⁺/OH⁻ compete. Cathode: less reactive metal deposits (Cu, Ag); metals above zinc in electrochemical series (K, Na, Ca, Mg, Al) — hydrogen discharged instead from aqueous solution (aluminium obtained only from molten compounds, Week 5 point 4); zinc/iron are borderline and concentration matters. Rule: ion with more positive reduction potential discharges preferentially. Anode: halides (Cl⁻, Br⁻, I⁻) discharge to halogen in concentrated solution; sulfate/nitrate — oxygen from OH⁻/water: 4OH⁻ → O₂ + 2H₂O + 4e⁻.
3. Examples: copper(II) sulfate with inert electrodes — cathode Cu²⁺ + 2e⁻ → Cu (pink coating), anode O₂, solution pales, acid forms. With copper electrodes — anode dissolves, cathode gains copper, concentration constant: purification of copper and electroplating. Dilute H₂SO₄: H₂ at cathode, O₂ at anode, volume ratio 2:1. Concentrated NaCl (chlor-alkali): H₂, Cl₂ and NaOH formed.
4. Worked example (gas ratio): electrolysis of acidified water gives 40 cm³ H₂; oxygen volume = 20 cm³ (2:1). Verified.

Faraday calculations and applications:
1. Charge Q = It (coulombs = amperes × seconds). One mole of electrons = 96,500 C (1 faraday, F). Moles electrons = Q ÷ 96,500. Then electrode equation ratio gives moles/mass product.
2. Worked example: current 2.0 A for 30 min through CuSO₄. Q = 2.0 × 1800 = 3,600 C. Moles e⁻ = 3600 ÷ 96500 = 0.0373 mol. Cu²⁺ + 2e⁻ → Cu, so Cu = 0.0187 mol × 64 = 1.19 g. Verified.
3. Worked example: depositing 10.8 g Ag (108) needs 0.10 mol Ag; Ag⁺ + e⁻ → Ag needs 0.10 mol e⁻ = 9,650 C; at 1.0 A time = 9,650 s ≈ 2.68 h. Verified.
4. Applications: extraction of aluminium (molten cryolite/alumina, carbon anodes burn away), sodium/chlorine/NaOH (chlor-alkali), electroplating (chromium, silver, gold — object as cathode), copper purification, anodising aluminium. Costs: electricity expensive, so electrolysis only where chemical reduction fails or purity matters.

**Labelled diagram 1 — electrolysis cell:**
```text
      battery  -                    +
                  |                  |
             CATHODE (-)          ANODE (+)
             cations ->           <- anions
             gain e- (reduction)  lose e- (oxidation)
                  [ electrolyte solution ]
        e.g. Cu2+ + 2e- -> Cu      4OH- -> O2 + 2H2O + 4e-
```

**Labelled diagram 2 — copper purification:**
```text
   impure copper ANODE dissolves:  Cu -> Cu2+ + 2e-
   pure copper CATHODE grows:     Cu2+ + 2e- -> Cu
   electrolyte CuSO4 concentration stays constant
   impurities fall as anode sludge (contains silver/gold)
```

| Electrolyte (inert electrodes) | Cathode product | Anode product |
|---|---|---|
| Molten PbBr₂ | Lead | Bromine |
| CuSO₄ (aq) | Copper | Oxygen |
| Dilute H₂SO₄ | Hydrogen | Oxygen |
| Concentrated NaCl (aq) | Hydrogen (+ NaOH in solution) | Chlorine |

Summary: Cations reduce at cathode, anions oxidise at anode; selective discharge depends on reactivity/concentration; Faraday Q = It quantifies products.

Practice:
1. Products at each electrode: aqueous silver nitrate, inert electrodes.
2. Current 0.50 A for 20 min. Calculate charge.
3. Charge 19,300 C through molten ZnCl₂. Mass of Zn (65) deposited? (Zn²⁺ + 2e⁻ → Zn; F = 96,500)
4. Why is aluminium extracted by electrolysis, not carbon reduction?

Answers:
1. Cathode silver; anode oxygen (nitrate not discharged).
2. Q = 0.50 × 1200 = 600 C.
3. Moles e⁻ = 19300 ÷ 96500 = 0.20 mol; Zn = 0.10 mol × 65 = 6.5 g.
4. Aluminium is more reactive than carbon; carbon cannot reduce its oxide. Electrolysis of molten alumina/cryolite is used despite cost.'),
(6, 'Electrochemical cells', '["6", "Electrochemical cells", "Daniell cell, electrode potentials, reactivity, corrosion", "Cell practical, voltage measurement", "Metals, salt bridge, voltmeter"]'::jsonb, '- **Week 6 — Cells:** Galvanic cells, Daniell, standard electrode potential outline, electrochemical series, batteries/fuel cells, rusting/prevention. Activities: Practical. Resources: Metals, voltmeter.', 'TOPIC: Galvanic cells, electrode potentials, batteries and rusting

Meaning: An electrochemical (galvanic) cell converts chemical energy to electrical energy using a spontaneous redox reaction, with oxidation and reduction separated.

Cells and electrode potentials:
1. Daniell cell: zinc electrode in ZnSO₄, copper in CuSO₄, salt bridge (KNO₃-soaked paper) completes circuit and balances charge. Zinc oxidises: Zn → Zn²⁺ + 2e⁻ (negative terminal); copper ions reduce: Cu²⁺ + 2e⁻ → Cu (positive). Electrons flow Zn → Cu through wire; voltage about 1.10 V initially, falling as cell discharges.
2. Reactivity series link: cell voltage = E°(positive) − E°(negative) (point 3); zinc/copper (1.10 V) > copper/silver illustrates this — two reactive metals close in E° give small voltage. The more reactive metal is negative terminal and is oxidised (sacrificed).
3. Standard electrode potential E° (outline): tendency to gain electrons measured against hydrogen electrode (0.00 V). More negative: stronger reducing agent (K −2.93, Zn −0.76 — but K, Na, Ca, Mg, Al are never obtained from aqueous solution, hydrogen discharges instead); more positive: stronger oxidising agent (Cu +0.34, Ag +0.80). Cell voltage = E°(positive) − E°(negative). Worked example: Zn/Cu: 0.34 − (−0.76) = 1.10 V. Verified.
4. Worked example: Mg (−2.37) with Cu (+0.34): voltage = 0.34 − (−2.37) = 2.71 V (theoretical). Verified.
5. Batteries: dry cell (zinc–carbon, 1.5 V), alkaline cell, lead–acid accumulator (2 V per cell, 6 cells = 12 V car battery, rechargeable: Pb + PbO₂ + 2H₂SO₄ ⇌ 2PbSO₄ + 2H₂O), lithium-ion (phones, rechargeable), hydrogen–oxygen fuel cell (H₂ + ½O₂ → H₂O, continuous fuel supply, product water). Battery safety: never short-circuit, recycle lead/lithium properly, acid burns.

Corrosion:
1. Rusting needs iron, oxygen and water: hydrated iron(III) oxide forms; salt/acid speed it. Test: iron in dry air (no rust), in boiled water sealed from air (no rust), in air + water (rusts).
2. Prevention: barrier coatings (paint, oil/grease, plastic, galvanising with zinc), sacrificial protection (zinc/magnesium blocks on ships/pipelines — more reactive metal corrodes instead), alloying (stainless steel with chromium), cathodic protection with power supply.
3. Galvanising protects even when scratched: zinc more reactive, sacrifices itself. Tin-plating (food cans) protects only while intact; scratched tin makes iron corrode faster (iron more reactive than tin).
4. Worked example: car battery nominal 12 V, starter current 100 A for 3 s, assuming terminal voltage stayed at 12 V: charge = 300 C; energy = VIt = 12 × 100 × 3 = 3,600 J (real terminal voltage sags under cranking load, so delivered energy is less). Verified.

**Labelled diagram 1 — Daniell cell:**
```text
   Zn electrode (-)                Cu electrode (+)
   Zn -> Zn2+ + 2e-                Cu2+ + 2e- -> Cu
      | ZnSO4 solution   salt bridge   CuSO4 solution |
      +------ electrons flow Zn -----> Cu through wire/voltmeter
      voltage approx 1.10 V ; salt bridge completes circuit
```

**Labelled diagram 2 — sacrificial protection:**
```text
   ship hull (iron/steel) ---- zinc block attached
   zinc more reactive: oxidises first (sacrificed)
   iron protected while zinc remains; replace zinc blocks
```

| Cell | Voltage | Rechargeable? | Use |
|---|---|---|---|
| Zinc–carbon dry | 1.5 V | No | Torch, remote |
| Lead–acid | 2 V/cell | Yes | Car battery |
| Lithium-ion | ~3.7 V | Yes | Phone, laptop |
| H₂–O₂ fuel cell | ~1.23 V theory | Continuous fuel | Spacecraft, buses |

Summary: Galvanic cells separate redox to produce voltage (E° difference); reactivity predicts terminals; rusting needs air and water and is stopped by barriers or sacrificial metals.

Practice:
1. In Daniell cell, which electrode is negative and what reaction occurs there?
2. E° Al = −1.66, Cu = +0.34. Theoretical cell voltage?
3. State two conditions for rusting and two prevention methods.
4. Why does scratched galvanised iron not rust quickly?

Answers:
1. Zinc negative; Zn → Zn²⁺ + 2e⁻ (oxidation).
2. 0.34 − (−1.66) = 2.00 V.
3. Oxygen and water (with iron). Paint/oil, galvanising, sacrificial zinc, stainless alloy (any two).
4. Zinc more reactive than iron, corrodes sacrificially, protecting exposed iron.'),
(7, 'Organic I: hydrocarbons', '["7", "Organic I: hydrocarbons", "Alkanes/alkenes/alkynes, isomerism, cracking, tests", "Models; bromine-water test (teacher)", "Molecular models"]'::jsonb, '- **Week 7 — Hydrocarbons:** Homologous series, naming, combustion, substitution/addition, polymerisation, cracking, isomerism. Activities: Models/tests. Resources: Models.', 'TOPIC: Alkanes, alkenes, alkynes, isomerism, cracking and polymerisation

Meaning: Organic chemistry studies carbon compounds. Hydrocarbons contain carbon and hydrogen only. A homologous series has same general formula, similar properties, gradual change in physical properties.

Alkanes, alkenes, alkynes:
1. Alkanes: saturated single bonds, general formula CₙH₂ₙ₊₂: methane CH₄, ethane C₂H₆, propane C₃H₈, butane C₄H₁₀. Naming: meth-, eth-, prop-, but-, pent-, hex-, hept-, oct-, non-, dec- + suffix. Sources: natural gas, crude oil fractional distillation (refinery gas, petrol, kerosene, diesel, lubricating oil, bitumen by boiling point).
2. Alkane reactions: combustion (complete: CO₂ + H₂O; incomplete: CO/soot — ventilation essential), substitution with chlorine in UV light (CH₄ + Cl₂ → CH₃Cl + HCl, then further substitution to CH₂Cl₂, CHCl₃, CCl₄; free-radical chain outline), cracking of long alkanes to shorter alkanes + alkenes (heat/catalyst — petrol and ethene feedstock).
3. Alkenes: unsaturated C=C double bond, CₙH₂ₙ: ethene C₂H₄, propene C₃H₆. Addition reactions: bromine water decolourised (test for unsaturation), hydrogenation with Ni catalyst (margarine from vegetable oils), hydration with steam/acid catalyst → ethanol, addition of HBr/HCl. Polymerisation: many ethene → poly(ethene) (plastic); propene → poly(propene). Plastics: useful, non-biodegradable — recycling/reuse essential.
4. Alkynes: C≡C triple bond, CₙH₂ₙ₋₂: ethyne C₂H₂ (acetylene, welding gas, burns very hot with oxygen). Also decolourises bromine water.
5. Isomerism: same molecular formula, different structure/properties. Butane C₄H₁₀: straight-chain butane and branched methylpropane. Pentane C₅H₁₂ has three isomers. Structural formulae show bonding; displayed formulae show every bond.
6. Worked example: combustion of propane C₃H₈ + 5O₂ → 3CO₂ + 4H₂O. Burning 0.10 mol propane needs 0.50 mol O₂ and forms 0.30 mol CO₂. Verified by equation ratios.
7. Worked example: alkane with 8 carbons: C₈H₁₈ (2×8+2). Alkene C₈H₁₆. Verified.

**Labelled diagram 1 — displayed formulae:**
```text
   methane CH4        ethene C2H4          ethyne C2H2
       H                H   H                H−C≡C−H  (triple bond)
       |                 \ /                 (triple bond)
   H - C - H              C = C
       |                 / \
       H                H   H
   saturated          unsaturated C=C      unsaturated C triple C
```

**Labelled diagram 2 — cracking and polymerisation:**
```text
   long alkane C10H22 --heat/catalyst--> C8H18 (petrol range) + C2H4 ethene
   n CH2=CH2 --polymerisation--> -(CH2-CH2)n-  poly(ethene) plastic
```

| Series | General formula | Bond | Bromine water |
|---|---|---|---|
| Alkanes | CₙH₂ₙ₊₂ | Single, saturated | No change in dark/diffuse light; substitution only under strong UV — run test away from direct sunlight |
| Alkenes | CₙH₂ₙ | C=C | Orange → colourless |
| Alkynes | CₙH₂ₙ₋₂ | C≡C | Orange → colourless |

Summary: Alkanes substitute and burn; alkenes/alkynes add across multiple bonds, decolourise bromine water and polymerise; cracking upgrades crude oil fractions.

Practice:
1. Give molecular formulae: hexane, hexene, hexyne.
2. Test to distinguish ethane from ethene, with observation.
3. Balance: C₂H₆ + O₂ → CO₂ + H₂O.
4. Draw/describe two isomers of C₄H₁₀.

Answers:
1. C₆H₁₄, C₆H₁₂, C₆H₁₀.
2. Bromine water: ethene decolourises orange → colourless; ethane no change.
3. 2C₂H₆ + 7O₂ → 4CO₂ + 6H₂O.
4. Straight chain CH₃CH₂CH₂CH₃ (butane); branched CH₃CH(CH₃)CH₃ (methylpropane).'),
(8, 'Organic II: alkanols, acids, esters', '["8", "Organic II: alkanols, acids, esters", "Fermentation, oxidation, esterification, soaps/detergents", "Ester preparation (teacher-directed)", "Models, charts"]'::jsonb, '- **Week 8 — Functional groups:** Alkanols (fermentation, oxidation, dehydration), alkanoic acids, esters, soaps/detergents, fats/oils outline. Activities: Teacher demo. Resources: Charts.', 'TOPIC: Functional groups —OH, —COOH, —COO—, fermentation, esterification and detergents

Meaning: A functional group determines a family''s reactions. Alkanols have —OH, alkanoic acids —COOH, esters —COO—.

Alkanols and alkanoic acids:
1. Alkanols CₙH₂ₙ₊₁OH: methanol CH₃OH (toxic, fuel/solvent), ethanol C₂H₅OH (drinks, solvent, fuel, antiseptic), propanol, butanol. Ethanol made by fermentation: glucose → ethanol + CO₂, yeast enzymes, warm (about 25–35 °C; above about 40 °C yeast enzymes denature), anaerobic, then fractional distillation; actual yield below theoretical as ethanol inhibits yeast; or hydration of ethene (industrial, pure, continuous).
2. Alkanol reactions: combustion (clean flame, fuel), oxidation with acidified K₂Cr₂O₇ (orange → green): ethanol → ethanoic acid (vinegar souring of wine); dehydration with concentrated H₂SO₄/heat or Al₂O₃ catalyst → alkene + water (ethanol → ethene).
3. Alkanoic acids CₙH₂ₙ₊₁COOH: methanoic HCOOH, ethanoic CH₃COOH (vinegar), propanoic, butanoic (rancid butter). Weak acids: react with metals (H₂), carbonates (CO₂), bases/alkalis (salt + water: ethanoic acid + NaOH → sodium ethanoate + water).
4. Worked example: fermentation C₆H₁₂O₆ → 2C₂H₅OH + 2CO₂. From 180 g glucose (1 mol, M = 180): ethanol 2 mol × 46 = 92 g theoretical (actual lower); CO₂ 2 mol = 44.8 dm³ at s.t.p. Verified.

Esters, soaps and fats:
1. Esterification: alkanoic acid + alkanol ⇌ ester + water, concentrated H₂SO₄ catalyst, warm. Ethanoic acid + ethanol → ethyl ethanoate (fruity smell). Esters: flavourings, perfumes, solvents. Naming: alkyl (from alcohol) + alkanoate (from acid).
2. Saponification: fats/oils (esters of glycerol with long-chain acids) + NaOH/KOH → soap (sodium/potassium salt of fatty acid) + glycerol. Soap molecule: hydrophilic head (—COO⁻Na⁺, water-loving) and hydrophobic tail (hydrocarbon, grease-loving); micelles surround grease, rinsed away. Hard water (Ca²⁺/Mg²⁺) forms scum with soap, wasting it.
3. Detergents: synthetic, work in hard water, sometimes non-biodegradable causing foaming/pollution; modern ones biodegradable. Fats (solid, saturated, animal) vs oils (liquid, unsaturated, plant); hydrogenation hardens oils to margarine.
4. Worked example: ethanoic acid (60) + ethanol (46) → ethyl ethanoate (88) + water (18). Mass check: 60 + 46 = 106; 88 + 18 = 106. Verified.
5. Health/safety: methanol poisonous (blindness/death — never drink industrial alcohol); ethanol abuse damages liver/brain; concentrated H₂SO₄ corrosive/dehydrating — teacher handling only.

**Labelled diagram 1 — functional groups:**
```text
   alkanol:      R-O-H              e.g. CH3CH2OH ethanol
   alkanoic acid: R-C(=O)-O-H       e.g. CH3COOH ethanoic acid
   ester:         R-C(=O)-O-R''      e.g. CH3COOCH2CH3 ethyl ethanoate
```

**Labelled diagram 2 — soap micelle cleaning grease:**
```text
        o o o o o        o = hydrophilic head (in water)
       o  [GREASE]  o    tails (hydrocarbon) inside grease
        o o o o o        micelle rinses away with water
```

| Family | Functional group | Example | Key reaction |
|---|---|---|---|
| Alkanols | —OH | Ethanol | Oxidation, dehydration |
| Alkanoic acids | —COOH | Ethanoic acid | Salts, esterification |
| Esters | —COO— | Ethyl ethanoate | Hydrolysis, saponification |

Summary: —OH, —COOH and —COO— families link fermentation, oxidation, esterification and soap-making; mass and mole ratios still govern organic quantities.

Practice:
1. Name CH₃CH₂CH₂OH and CH₃CH₂COOH.
2. Equation in words for esterification of propanoic acid with methanol; name ester.
3. Why does soap form scum in hard water but detergent does not (outline)?
4. From 90 g glucose, theoretical ethanol mass by fermentation? Why is actual lower?

Answers:
1. Propan-1-ol (propanol); propanoic acid.
2. Propanoic acid + methanol ⇌ methyl propanoate + water.
3. Ca²⁺/Mg²⁺ precipitate soap as insoluble scum; detergent salts stay soluble in hard water.
4. 90 g = 0.50 mol glucose → 1.0 mol ethanol = 46 g theoretical; actual lower — ethanol inhibits/kills yeast and side reactions occur.'),
(9, 'Qualitative analysis and industrial chemistry', '["9", "Qualitative analysis and industrial chemistry", "Gas/ion tests, flame tests; Haber/Contact/Solvay outlines", "Test-tube analysis practical", "Reagents, flame test wires"]'::jsonb, '- **Week 9 — Qualitative/industrial:** Cation/anion/gas tests, flame colours; Haber, Contact, Solvay, fertilisers, environmental outline. Activities: Analysis practical. Resources: Reagents.', 'TOPIC: Tests for gases and ions, flame tests, and major industrial processes

Meaning: Qualitative analysis identifies substances by characteristic reactions. Industrial chemistry applies equilibrium, kinetics and energetics at scale.

Gas and ion tests:
1. Gases: hydrogen — lighted splint, squeaky pop. Oxygen — glowing splint relights. Carbon dioxide — limewater turns milky. Chlorine — bleaches damp litmus (teacher only, toxic). Ammonia — pungent, turns damp red litmus blue, white smoke with HCl vapour. Sulfur dioxide — pungent, turns acidified dichromate orange → green. Hydrogen chloride — steamy fumes, white smoke with ammonia.
2. Anions: carbonate — dilute acid, CO₂ to limewater. Chloride — dilute HNO₃ then AgNO₃, white precipitate (soluble in dilute ammonia). Bromide — cream precipitate; iodide — yellow precipitate (insoluble in ammonia). Sulfate — add dilute HCl first, then BaCl₂ solution, white precipitate (never sulfuric acid). Nitrate — warm NaOH + aluminium foil (or Devarda''s alloy) reduces nitrate to ammonia evolved; ammonium gives ammonia with NaOH alone, without metal — this distinguishes them (brown ring test is teacher/advanced).
3. Cations with NaOH (dropwise then excess): Cu²⁺ blue precipitate insoluble in excess; Fe²⁺ green precipitate browning in air; Fe³⁺ red-brown precipitate; Zn²⁺ white precipitate soluble in excess; Al³⁺ white soluble in excess; Ca²⁺ white slight, insoluble in excess; NH₄⁺ ammonia on warming. With aqueous ammonia: Cu²⁺ blue precipitate dissolving in excess to deep blue solution; Zn²⁺ white soluble in excess; Al³⁺/Fe³⁺ insoluble in excess — distinguishes Zn/Al.
4. Flame tests (clean nichrome wire, concentrated HCl): lithium crimson red, sodium intense yellow, potassium lilac, calcium brick-red, barium apple-green, copper blue-green.
5. Worked example (identification logic): white solid + dilute acid gives gas turning limewater milky → carbonate present. Solution + BaCl₂/HCl white precipitate would instead show sulfate. Flame brick-red → calcium. Conclusion: calcium carbonate. Verified by combined tests — never one test alone.

Industrial processes:
1. Haber (ammonia): N₂ (air) + 3H₂ (natural gas/steam) ⇌ 2NH₃, iron catalyst, about 450 °C, 200 atm (Week 3 compromise). Ammonia → fertilisers (urea, ammonium nitrate/sulfate), nitric acid, explosives, cleaning.
2. Contact (sulfuric acid): S + O₂ → SO₂; 2SO₂ + O₂ ⇌ 2SO₃ (V₂O₅ catalyst, about 450 °C, pressure about 1–2 atm); SO₃ absorbed in concentrated H₂SO₄ → oleum → diluted carefully to H₂SO₄. Uses: fertilisers, detergents, batteries, paints, steel pickling. Sulfuric acid is a major industrial indicator.
3. Solvay (sodium carbonate): brine + ammonia + CO₂ → NaHCO₃ precipitate → heat → Na₂CO₃ + CO₂ + H₂O; ammonia recycled. Uses: glass, detergents, water treatment. Chlor-alkali (Week 5): NaCl solution electrolysis → NaOH + Cl₂ + H₂.
4. Fertilisers supply N, P, K (NPK). Overuse: eutrophication of water, soil acidification, wasted money — right amount, right time, soil testing. Green chemistry outline: atom economy, renewable feedstocks, less waste, safer solvents, energy efficiency.
5. Worked example (atom economy): CaCO₃ → CaO + CO₂. Desired CaO mass 56 from 100 reactant: atom economy = 56 ÷ 100 × 100 = 56%. Verified.

**Labelled diagram 1 — anion test flow:**
```text
   unknown solution
     + dilute acid -> CO2 (limewater milky) = CARBONATE
     + dilute HCl, then BaCl2 -> white ppt = SULFATE
     + AgNO3/HNO3  -> white ppt = CHLORIDE (cream Br-, yellow I-)
     warm NaOH+Al  -> NH3 = NITRATE
```

**Labelled diagram 2 — Haber plant outline:**
```text
   N2 (air) + 3H2 (natural gas) -> compressor -> catalyst converter
        ^                                            | 450 C, 200 atm, Fe
        | unreacted gases recycled                   v
        +-------------- separator <- NH3 condensed (product)
```

| Test | Reagent | Positive result |
|---|---|---|
| CO₂ gas | Limewater | Milky |
| Chloride | AgNO₃/HNO₃ | White precipitate |
| Sulfate | dilute HCl, then BaCl₂ | White precipitate |
| Cu²⁺ | NaOH | Blue precipitate |
| Fe³⁺ | NaOH | Red-brown precipitate |
| K⁺ flame | Flame | Lilac |

Summary: Characteristic gas, precipitate and flame tests identify ions; Haber, Contact, Solvay and chlor-alkali apply kinetics/equilibrium/electrolysis industrially.

Practice:
1. Test and result for (a) oxygen (b) ammonia (c) sulfate ion.
2. Solution gives blue precipitate with NaOH, insoluble in excess; deep blue with excess ammonia. Cation?
3. State Haber conditions and why they are a compromise.
4. Flame colours: sodium, potassium, calcium.

Answers:
1. (a) Glowing splint relights. (b) Damp red litmus blue/pungent. (c) BaCl₂ + dilute HCl, white precipitate.
2. Cu²⁺ (copper(II)).
3. About 450 °C, 200 atm, iron catalyst: balance rate vs yield vs cost/safety.
4. Yellow; lilac; brick-red.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/calculation/practical-style questions timed", "Timed mock and review", "Mock paper"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — stoichiometry, kinetics, equilibrium, energetics, electrochemistry, organic, qualitative

Meaning: Revision week. No new topic. Students revise equations, calculations, tests and diagrams from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Calculations (Weeks 1, 3–6): mole road map, limiting/yield/purity, Kc, Q = mcΔT, bond energies, Faraday Q = It, cell voltage E° difference.
2. Concepts (Weeks 2–4): collision theory factors, Le Chatelier shifts, ΔH sign, energy profiles, Hess cycles.
3. Electrochemistry (Weeks 5–6): electrode products table, selective discharge, Daniell reactions, rust prevention.
4. Organic (Weeks 7–8): general formulae, naming, bromine test, addition/substitution, fermentation, esterification, soap action.
5. Qualitative/industrial (Week 9): gas/ion/flame tests table, Haber/Contact/Solvay conditions and uses.
6. Exam technique: balanced equations first, state RAMs and molar gas volume, answers to 3 significant figures, units in every answer, test + observation + conclusion format for qualitative questions.

**Labelled diagram 1 — revision concept map:**
```text
   [STOICHIOMETRY moles]--[KINETICS collisions]--[EQUILIBRIUM Le Chatelier]
              |                      |                        |
   [ENERGETICS dH]------[ELECTROLYSIS Faraday]------[CELLS E0, rust]
              |                      |                        |
   [ORGANIC families]----[QUALITATIVE tests]----[INDUSTRY Haber/Contact]
```

**Labelled diagram 2 — qualitative answer layout:**
```text
   Test: reagent + condition     Observation: colour/precipitate/gas
   Conclusion: ion/gas present   Confirm: second test where needed
```

Mock examination (original, past-question-style; 1 hour):
Objective (choose one):
1. 0.5 mol gas at s.t.p. (molar volume 22.4 dm³) occupies: A. 5.6 B. 11.2 C. 22.4 D. 44.8 dm³
2. Catalyst increases rate by: A. raising E_a B. lowering E_a C. heating D. adding product
3. Increasing pressure shifts N₂+3H₂⇌2NH₃: A. left B. right C. no change D. stops
4. Exothermic ΔH is: A. positive B. negative C. zero D. equal to activation energy
5. Cathode product, aqueous CuSO₄ inert electrodes: A. H₂ B. O₂ C. Cu D. SO₂
6. Daniell cell negative electrode: A. Cu B. Zn C. salt bridge D. voltmeter
7. Ethene + bromine water: A. stays orange B. decolourises C. turns blue D. precipitates
8. Flame colour of potassium: A. yellow B. lilac C. brick-red D. green
Theory:
9. (a) 13 g Zn (65) + excess HCl: moles Zn, volume H₂ at s.t.p. (5 marks). (b) Theoretical yield 50 g, actual 35 g: % yield (2 marks).
10. (a) H₂+I₂⇌2HI, [H₂]=[I₂]=0.20, [HI]=0.60: Kc (4 marks). (b) State Le Chatelier (2 marks).
11. (a) Current 3 A for 10 min: charge; moles electrons (F = 96,500) (4 marks). (b) Products of concentrated NaCl electrolysis (3 marks).
12. (a) Distinguish ethane/ethene by test (3 marks). (b) Name ester from ethanoic acid + methanol; equation in words (3 marks).

Answers/marking guide:
1. B. 2. B. 3. B. 4. B. 5. C. 6. B. 7. B. 8. B.
9. Zn + 2HCl → ZnCl₂ + H₂ (1:1). Zn = 13÷65 = 0.20 mol; H₂ = 0.20 mol × 22.4 = 4.48 dm³ at s.t.p. Yield = 35÷50×100 = 70%.
10. Kc = 0.60²÷(0.20×0.20) = 0.36÷0.04 = 9. System opposes change.
11. Q = 3×600 = 1,800 C; moles e⁻ = 1800÷96500 = 0.0187 mol. H₂, Cl₂, NaOH.
12. Bromine water decolourised by ethene only. Methyl ethanoate; ethanoic acid + methanol ⇌ methyl ethanoate + water.

| Week | Must-know table/diagram | Must-know calculation |
|---|---|---|
| 1–2 | Mole road map; rate graph | Limiting, yield, empirical |
| 3–4 | Haber shifts; energy profiles | Kc; Q = mcΔT; bond energies |
| 5–6 | Electrode products; Daniell cell | Faraday; E° difference |
| 7–8 | Functional groups; soap micelle | Combustion/fermentation ratios |
| 9 | Ion/flame tests; Haber plant | Atom economy |

Summary: SS 2 Second Term Chemistry is calculation-led: moles, Kc, ΔH, Faraday and organic ratios, backed by qualitative tests and industrial conditions.

Practice: Complete the mock above under timed conditions, then mark strictly with the guide and redo every calculation that lost equation/unit marks.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'chemistry' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'literature-in-english', 'Literature in English', 'english', 9, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Verify the prescribed list, spellings of names/titles and examination years against WAEC''s official harmonised list (2026–2030) and the school''s adopted texts before printing. NECO may use the same or a different list — confirm separately. If candidates sit outside 2026–2030, the list may differ.\n> 2. No prescribed text or poem is reproduced here. Comparative points are study scaffolds in original words; verify every character, event, image and theme in the actual text/edition the school uses. Where a summary and the book differ, the book wins. Do not invent quotations; short quotations for class must be checked in the edition in hand.\n> 3. Confirm WAEC/NECO paper structure, number of questions to answer, and which texts are compulsory/optional in the candidates'' year from the current syllabus. Do not teach paper details from memory or websites alone.\n> 4. Texts treat war, racism, sexual violence, death and political oppression. Teach factually and sensitively, follow school policy, and never require learners to disclose personal experiences.\n> 5. Known misreading checks carried from SS1 (Hermes review): Bendu Lewis is not a returnee; Anansewa has no other lover and the test is mock death; \"The Telephone Call\" prize is only the experience; \"The Stone\" is quarry death/grief; \"The Breast of the Sea\" is history/Sierra Leone, not a coastal nature poem. WAEC list typos include \"J. D. Priestley\" for J. B. Priestley and Gibson/Gipson variation — check the anthology.\n> 6. Author biographies are outline only. Verify dates/nationalities in a reliable reference before printing a biography handout. Pacing: comparison weeks assume SS1 reading is secure; diagnose in Week 1 and assign catch-up reading immediately where it is not."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Advanced unseen + comparative essay method', '["1", "Advanced unseen + comparative essay method", "Analyse unseen prose/poetry; plan balanced comparison", "Timed unseen; essay planning", "School extracts"]'::jsonb, '- **Week 1 — Method:** Unseen prose/drama/poetry at SS2 depth; comparative essay architecture (point-by-point vs block); evaluative vocabulary; quotation/evidence discipline.', 'TOPIC: From identifying devices to evaluating effect and comparing texts

Meaning: SS1 taught learners to **identify** genre, device and theme. SS2 requires them to **evaluate**: how well a technique works, what judgement the writer invites, and how two texts treat a shared concern differently. The unseen passage is where this is tested without preparation; the comparative essay is where it is tested across prescribed texts.

Unseen method at SS2 depth: (1) read twice — first for situation, second for technique; (2) name speaker/narrator, audience and purpose; (3) track one dominant image or pattern, not a shopping list of devices; (4) note shifts in tone/structure and where they occur; (5) answer with evidence + effect + judgement in every paragraph. Device-spotting without effect ("there is a metaphor") earns little; "the metaphor turns X into Y, forcing the reader to feel Z" earns marks.

Comparative essay architecture: **Point-by-point** (preferred at WAEC level): introduction with thesis naming both texts and the basis of comparison; body paragraphs each handling one point in both texts (similarity, then difference, then significance); conclusion reaching a judgement. **Block method** (all of Text A, then all of Text B) risks two retellings with comparison bolted on — use only if signposting is very strong. Balance is marked: a brilliant half-essay on one text cannot compensate for silence on the other.

```text
COMPARATIVE PARAGRAPH — ORGANOGRAM
 Point (shared concern)
        |
        +--> Text A: evidence + effect
        |
        +--> Text B: evidence + effect
        |
        +--> Significance: what the difference reveals
 Repeat for 3-4 points. Thesis first, judgement last.
```

Evaluative vocabulary to teach explicitly: *whereas, in contrast, similarly, more sympathetically, more critically, exposes, celebrates, undermines, complicates, ultimately*. Evidence discipline: paraphrase events accurately, quote only short checked phrases from the edition in hand, and never invent a quotation to sound prepared — examiners know the texts.

Summary: SS2 analysis = evidence + effect + judgement, balanced across both texts in comparison. Unseen success comes from tracking patterns and shifts, not listing devices.

Practice:
1. Plan (thesis + 3 points) a comparison of any two prescribed prose texts on "home".
2. Rewrite this weak sentence evaluatively: "There is imagery in the poem."
3. State two dangers of the block method.
4. In an unseen poem, what three things do you establish before analysing devices?

Answers/marking points:
1. Thesis names both texts + judgement; points balanced, each covering both texts; significance stated per point.
2. E.g. "The recurring sea imagery turns history into a tide that cannot be escaped, making the past feel present and inescapable" — image, transformation, reader effect.
3. Retelling twice; comparison forgotten; imbalance; conclusion forced.
4. Speaker/voice, situation/audience, dominant pattern/shift (tone, image, structure).'),
(2, 'African prose compared: Hollist & Shaw', '["2", "African prose compared: Hollist & Shaw", "Compare home, women, healing, narrative technique", "Comparative table; essay", "Prescribed texts"]'::jsonb, '- **Week 2 — African prose:** Migration/home vs post-war justice and healing; female protagonists and agency; community, tradition and change; structure and symbolism compared.', 'TOPIC: Home, women, community and healing (Hollist; Shaw)

Meaning: Both novels centre Sierra Leonean/Liberian West African experience, women carrying the cost of disruption, and the question whether home can be remade. They differ in direction: Hollist follows migration outward and the pull back; Shaw follows post-war Monrovia and the work of justice and healing at home. Verify all plot points in the texts; SS1 plot notes are assumed, not repeated.

Comparison points: (1) **Home and belonging** — diaspora longing and return in Hollist versus a home scarred by civil war in Shaw; in both, home is moral as much as geographical. (2) **Female agency** — women endure, decide and rebuild rather than merely suffer; compare how each novelist grants interior life and choices, and where community/tradition constrains them. (3) **Tradition and change** — customs, family obligation and communal judgement versus education, migration and new expectations. (4) **Violence and healing** — Shaw confronts war''s aftermath, justice versus revenge and the search for a lost daughter (Bendu Lewis is not a returnee — SS1 misreading check); Hollist treats dislocation and identity wounds. Compare endings: what healing is allowed, and at what cost. (5) **Technique** — narrative structure, symbolism of path/road in the titles, setting as moral landscape, and how each title''s central image organises the novel — Hollist''s path of tradition/family continuity, Shaw''s road of redemption/justice.

| Point | Hollist (outline) | Shaw (outline) |
|---|---|---|
| Journey | Migration out and return, pull of home | Remaining in post-war city, search |
| Wound | Identity, displacement | War trauma, loss, injustice |
| Healing | Reconnection, responsibility | Justice, truth, endurance |
| Title image | Path of tradition that does not die | Road toward redemption |

Essay danger: writing two plot summaries side by side. Every paragraph must contain both novelists and a significance sentence.

Summary: Hollist and Shaw both make home a moral task carried largely by women; Hollist stresses diaspora identity, Shaw post-war justice and healing. Title images of path (tradition) and road (redemption) organise both.

Practice:
1. Compare the title symbolism of the two novels in one paragraph (both texts + significance).
2. "Women rebuild what men and war destroy." Plan an essay for/against using both novels.
3. State two similarities and two differences in the treatment of home.
4. Why is Bendu Lewis''s status (not a returnee) important to Shaw''s theme?

Answers/marking points:
1. Path = continuity of identity/ancestry that must be kept alive; road = moral journey toward redemption after atrocity; both make the title image a moral inheritance, not mere travel: path as tradition to walk, road as way to justice/healing.
2. Balanced points: female endurance/agency, male violence/absence, community support/constraint, qualified judgement.
3. Similar: home moral, women central, community/family loyalty tested. Different: Fina''s migration to/return from the United States vs Bendu''s unbroken stay in post-war Monrovia; identity wound vs war wound (any two each, evidenced).
4. Her healing work is rooted in staying/facing Monrovia''s aftermath, not arriving from outside to rescue it.'),
(3, 'Non-African prose compared: Lee & Bellefeuille', '["3", "Non-African prose compared: Lee & Bellefeuille", "Compare narration, conscience, endurance", "Narrator study; essay", "Prescribed texts"]'::jsonb, '- **Week 3 — Non-African prose:** Child narrator vs journey/endurance narration; prejudice and conscience; suffering, faith/endurance and moral growth compared.', 'TOPIC: Narration, conscience, prejudice and endurance (Lee; Bellefeuille)

Meaning: Lee filters a segregated American South through a child narrator, Scout, whose innocence exposes adult prejudice and the conscience of Atticus. Bellefeuille''s Path of Lucas presents endurance through a frame narrative: Lucas recounts his life at his daughter''s hospital bedside; the ''journey'' is the life endured, not travel (verify in edition). SS2 compares **how** each narrative voice controls sympathy and moral judgement. Verify events in the editions used.

Comparison points: (1) **Narrator and sympathy** — child focalisation (reader understands more than Scout, creating irony) versus Lucas''s retrospective narration inside the hospital-bed frame, accumulating hardship and resolve; ask who is allowed to judge. (2) **Conscience under pressure** — Atticus defending an innocent Black man against a prejudiced community versus Lucas enduring circumstances without surrendering dignity/faith in outline; private conscience versus public courage. (3) **Prejudice and community** — Maycomb''s respectability, gossip and courtroom injustice; contrast with the family poverty, illness and grief Lucas must survive. (4) **Moral education** — Atticus teaching Scout empathy (climb into another''s skin and walk around in it, in paraphrase — quote only from edition) versus endurance as education through suffering. (5) **Symbolism** — mockingbird as innocent destroyed; path/journey as life endured. Compare how symbols gather meaning across each novel rather than appearing once.

Technique focus: dramatic irony in Lee (reader ahead of narrator), courtroom scene as moral theatre, and how Bellefeuille''s episodic journey structure builds cumulative effect. Evaluation question: which novelist makes the reader judge society more harshly, and by what means?

Summary: Lee uses child narration and irony to indict prejudice and celebrate conscience; Bellefeuille uses journey/endurance to celebrate perseverance. Both turn suffering into moral education, by opposite narrative routes.

Practice:
1. Explain dramatic irony in Lee''s child narration with one evidenced example.
2. Compare the mockingbird and path symbols.
3. Plan: "Conscience is easier in private than in public." Discuss with both novels.
4. State two ways narrative voice controls sympathy in each novel.

Answers/marking points:
1. Reader grasps prejudice/danger Scout only partly understands; effect: judgement of adults sharpens.
2. Mockingbird: innocence harmed by evil; path: life as endured journey; both organise theme, differ victim vs survivor emphasis.
3. Atticus public stand, community pressure; Lucas''s endurance of family hardship and loss; balanced judgement.
4. Lee: child focalisation/dramatic irony; Bellefeuille: retrospective frame narration, memory-scenes, direct reflection.'),
(4, 'Shakespeare advanced: Antony and Cleopatra', '["4", "Shakespeare advanced: Antony and Cleopatra", "Analyse language, imagery, staging, tragedy", "Scene/language study", "Prescribed text"]'::jsonb, '- **Week 4 — Shakespeare:** Rome/Egypt imagery, love vs duty, political rhetoric, Cleopatra''s language and staging, tragic structure and audience judgement.', 'TOPIC: Language, imagery, staging and tragic judgement

Meaning: SS1 followed plot and character. SS2 studies how Shakespeare''s language and staging make the audience judge Antony, Cleopatra and Octavius — and how Rome (duty, order, masculinity, empire) and Egypt (love, pleasure, fertility, theatricality) are built as opposing worlds that contaminate each other.

Language and imagery: (1) **Scale imagery** — Antony and Cleopatra speak of themselves in cosmic, oceanic, imperial terms; Octavius speaks in measured, calculating terms rising to imperial prophecy. Compare what each style reveals. (2) **Rome/Egypt imagery** — stone, discipline and war versus Nile, serpents, feasting and abundance; track how Antony is seen in Roman eyes as ruined by Cleopatra''s magic (paraphrase — quote only from edition) and enlarged in Egyptian eyes. (3) **Rhetoric and performance** — Cleopatra stages herself (costume, throne, death scene); Antony performs generosity and honour. Ask when performance is falsehood and when it is identity. (4) **Structure** — rapid scene changes across empire, messengers and reports, battles decided offstage: the play''s geography enacts Antony''s divided loyalties. (5) **Tragic judgement** — is Antony a great man ruined by love, a weak man exposed by it, or a man choosing a larger life? Is Cleopatra''s death defeat, escape, or victory over Octavius''s triumph? WAEC rewards argued judgement with scene evidence, not a single "correct" verdict.

```text
ANTONY AND CLEOPATRA — TWO WORLDS ORGANOGRAM
        ROME                         EGYPT
  duty, order, empire        love, pleasure, fertility
  Octavius: measured speech  Cleopatra: cosmic, theatrical
          \                         /
           \                       /
            +------ ANTONY -------+
              divided loyalty;
              judged differently
              by each world
```

Staging: entrances, costumes, the monument scene and Cleopatra''s final self-presentation should be discussed as theatre, not only text. Gloss difficult language from the school edition; never invent quotations.

Summary: Shakespeare builds Rome and Egypt through imagery, speech styles and staging; Antony is divided between them, Cleopatra turns performance into power, and the tragedy asks the audience to judge greatness, love and empire.

Practice:
1. Compare Octavius''s and Cleopatra''s speech styles and what they reveal.
2. "Antony is ruined by love." Argue for and against with scene evidence.
3. Explain two effects of the play''s rapid changes of place.
4. Is Cleopatra''s death defeat or victory? Reach a judgement.

Answers/marking points:
1. Measured/administrative vs cosmic/theatrical; control vs self-mythologising; empire as calculation/prophecy vs empire as spectacle.
2. For: neglects duty, follows Cleopatra, loses war. Against: Rome itself corrupt/cold, love enlarges him, choices are his. Judgement required.
3. Empire-wide scope, divided loyalty enacted, pace/inevitability, reports vs action.
4. Defeat militarily; victory over humiliation/triumph, reunion in death, self-authorship — argued either way with evidence.'),
(5, 'African drama compared: Ademilua-Afolayan & Sutherland', '["5", "African drama compared: Ademilua-Afolayan & Sutherland", "Compare satire, folklore, stage technique", "Staged reading; debate", "Prescribed texts"]'::jsonb, '- **Week 5 — African drama:** Once Upon an Elephant/power satire vs Ananse trickster/marriage customs; folklore, humour, audience participation, moral exposure compared.', 'TOPIC: Satire, folklore, humour and audience (Ademilua-Afolayan; Sutherland)

Meaning: Both plays use African oral/folkloric resources to expose power and social pretence before a live audience. Ademilua-Afolayan''s elephant symbolism satirises political power and its abuse in outline; Sutherland reworks Ananse the trickster and marriage customs into comedy with a moral test — Anansewa has no other lover, and the test is mock death (SS1 misreading check). Verify scenes in the texts.

Comparison points: (1) **Target of satire** — political leadership/greed versus social ambition, dowry/marriage bargaining and parental manipulation. (2) **Folklore function** — animal symbolism and communal memory versus Ananse trickster tradition; in both, folklore is not decoration but the weapon of criticism. (3) **Humour and audience** — laughter lowers defences, then judgement lands; direct address, song, proverb and participation where the texts use them. (4) **Women and marriage** — Anansewa''s position between father, suitors and custom; compare female agency/voice in the elephant play as text presents it. (5) **Ending and moral** — exposure, restoration or warning; how far comedy permits reform that tragedy would deny.

Stage technique: entrances, disguise/deception, asides, chorus/community figures, props and symbolic costume. In essays, name the dramatic moment and its audience effect; do not retell the folktale.

Summary: Both dramatists weaponise folklore and humour: one against political power, one against marriage-market ambition. Comedy exposes, audience judges.

Practice:
1. Compare the targets of satire in the two plays.
2. Explain how folklore functions as criticism, not decoration, in both.
3. Why does the mock-death test matter to Sutherland''s moral?
4. State two stage techniques and their audience effects (one per play).

Answers/marking points:
1. Political power/greed vs social/marriage ambition; both expose pretence.
2. Familiar tales carry communal values; deviation by powerful/ambitious characters is measured against them.
3. Reveals suitors''/community''s true motives; love/loyalty separated from wealth/display.
4. Disguise, aside, song/proverb, direct address, symbolic prop/costume — evidenced, effect stated.'),
(6, 'Non-African drama compared: Priestley & Bolt', '["6", "Non-African drama compared: Priestley & Bolt", "Compare responsibility, conscience, structure", "Scene study; essay", "Prescribed texts"]'::jsonb, '- **Week 6 — Non-African drama:** Inspector''s interrogation vs More''s silence/conscience; time, law, responsibility and dramatic irony compared.', 'TOPIC: Responsibility, conscience, law and dramatic structure (Priestley; Bolt)

Meaning: Priestley''s Inspector forces a respectable family to face shared responsibility for a young woman''s death; Bolt''s Thomas More refuses to bend conscience and law to a king''s will and pays with his life. Together they ask opposite questions: what do we owe strangers, and what may power demand of the individual soul? Verify scenes in the texts.

Comparison points: (1) **Conscience** — Birlings evade, Sheila/Eric learn, Gerald wavers; More holds. Compare conscience awakened from outside (Inspector) versus conscience held from inside (More). (2) **Law and morality** — Priestley: legal innocence is not moral innocence. Bolt: law as protection ("give the Devil benefit of law" in paraphrase — quote only from edition) and conscience above command. (3) **Power** — capitalist respectability and class in Priestley; monarchy, church and state in Bolt. Who can be shamed, who cannot? (4) **Structure and time** — Priestley''s interrogation sequence, revelations in order, final twist re-opening guilt; Bolt''s episodic scenes, Common Man figure and direct address in outline. Dramatic irony: audiences know outcomes (1912 setting before war; More''s historical fate) that characters do not. (5) **Endings** — Priestley leaves judgement with audience/society; Bolt leaves judgement with history/conscience. Which ending disturbs more, and why?

| Point | Priestley | Bolt |
|---|---|---|
| Moral agent | Inspector (outside) | More (inside) |
| Failure | Evading responsibility | Power demanding surrender |
| Law | Legal ≠ moral innocence | Law protects even the disliked |
| Audience role | Judge society | Judge power and self |

Summary: Priestley indicts evaded social responsibility; Bolt honours held conscience against power. Both use dramatic irony and direct moral pressure on the audience.

Practice:
1. Compare the Inspector and More as moral agents.
2. "Legal innocence is not moral innocence." Discuss with both plays.
3. Explain dramatic irony in each play.
4. Which ending leaves more responsibility with the audience? Argue a judgement.

Answers/marking points:
1. Outside interrogator awakening conscience vs inside holder refusing surrender; methods and effects.
2. Birlings legally distant, morally implicated; More legally careful, morally absolute; law''s limits and protections.
3. 1912 audience knowledge; More''s known fate; characters act in ignorance.
4. Either argued: Priestley''s open guilt/twist, or Bolt''s historical verdict — evidence + effect.'),
(7, 'African poetry compared (six poems)', '["7", "African poetry compared (six poems)", "Compare voice, image, theme across poems", "Annotation; comparative essay", "Anthology"]'::jsonb, '- **Week 7 — African poetry:** Innocence/hypocrisy, language, night/power, apathy, praise, history — paired comparisons and form.', 'TOPIC: Voice, image and theme across Okara, Kamara, Soyinka, Osundare, Afriyie-Vidza, Cheney-Coker

Meaning: SS1 close-read each poem. SS2 compares them in pairs and groups so learners can answer any comparative or thematic poetry question. No poem is reproduced; work from the anthology. SS1 misreading checks stand: "The Breast of the Sea" is history/Sierra Leone, not a coastal nature poem.

Thematic map (verify against anthology texts): Okara, "Once Upon a Time" — lost innocence, adult hypocrisy, masks and performed smiles, longing to relearn sincerity. Kamara, "New Tongue" — language, identity and finding voice in a tongue not originally one''s own in outline. Soyinka, "Night" — night as power, fear and the smallness of the human before larger forces in outline. Osundare, "Not My Business" — apathy before oppression until it reaches the speaker; civic cowardice indicted. Afriyie-Vidza, "Hearty Garlands" — praise, honour and communal celebration in outline. Cheney-Coker, "The Breast of the Sea" — Sierra Leone, history, slavery/return and the sea as memory in outline.

Productive comparisons: (1) Okara vs Osundare — private hypocrisy versus public apathy; both indict respectable silence/performance. (2) Kamara vs Okara — language as identity wound versus language as mask. (3) Soyinka vs Cheney-Coker — elemental power (night/sea) and human vulnerability/history. (4) Afriyie-Vidza vs Osundare — communal honour/praise versus communal failure to defend neighbours. (5) Form and voice — refrain, direct address, image patterns and shifts; always tie form to effect, never list devices.

```text
AFRICAN POETRY — THEMATIC MAP
 Hypocrisy (Okara) ---- Apathy (Osundare)
        |                      |
 Language/identity      Community: praise
 (Kamara)               (Afriyie-Vidza) vs failure
        |                      |
 Night/power (Soyinka) -- Sea/history (Cheney-Coker)
 Any essay: pair poems, balance evidence, judge.
```

Summary: The six poems circle sincerity, language, power, apathy, honour and history. Comparative answers pair poems by concern, balance image evidence, and judge which treatment cuts deeper.

Practice:
1. Compare Okara and Osundare on respectable failure.
2. Compare night (Soyinka) and sea (Cheney-Coker) as elemental images.
3. How does Kamara make language an identity question?
4. Plan a comparison of Afriyie-Vidza and Osundare on community.

Answers/marking points:
1. Performed smiles/masks vs "not my business" silence; private vs public cowardice; effects.
2. Night: fear/power/smallness. Sea: history/memory/Sierra Leone. Both dwarf the individual, differently.
3. New tongue as gain and loss; voice, belonging, authenticity — evidenced from anthology.
4. Praise/honour sustaining community vs apathy dissolving it; balanced points + judgement.'),
(8, 'Non-African poetry compared (six) + unseen', '["8", "Non-African poetry compared (six) + unseen", "Compare form/voice; master unseen poetry", "Annotation; timed unseen", "Anthology; unseen"]'::jsonb, '- **Week 8 — Non-African poetry:** Beauty, beast fable, labour/heritage, resilience, consumer satire, grief; unseen method under time.', 'TOPIC: Beauty, fable, labour, resilience, satire, grief (Byron; Chaucer; Heaney; Angelou; Adcock; Gibson)

Meaning: SS2 compares the six non-African poems and transfers the method to unseen poetry under time. No poem reproduced; anthology in hand. Misreading checks: "The Telephone Call" prize is only the experience; "The Stone" is quarry death/grief.

Thematic map (verify in anthology): Byron, "She Walks in Beauty" — idealised beauty, harmony of light/dark, admiration controlled by form. Chaucer, "The Nun''s Priest''s Tale" (shortened) — beast fable, pride/flattery, mock-heroic humour and moral. Heaney, "Digging" — labour, fathers/grandfathers, heritage, the pen as spade in outline. Angelou, "Still I Rise" — resilience against oppression, refrain, rising imagery, defiant voice. Adcock, "The Telephone Call" — consumer/prize satire, false excitement, bathos. Gibson, "The Stone" — quarry labour, death and grief, stone as burden/memorial in outline.

Productive comparisons: (1) Heaney vs Gibson — labour honoured as heritage versus labour killing; dignity and cost of work. (2) Angelou vs Adcock — genuine rising versus manufactured excitement; voice, refrain and irony. (3) Byron vs Angelou — woman idealised by observer versus woman speaking/rising herself; who holds the gaze/voice. (4) Chaucer vs Adcock — satire through fable/flattery versus satire through consumer prize; humour as moral weapon across centuries. Form: sonnet-like control, couplets/fable pace, free-verse refrain, dramatic monologue — tie every formal point to effect.

Unseen poetry under time (20-minute drill): voice/situation in 2 minutes, dominant image/shift in 5, plan 3 points, write evidence-effect-judgement paragraphs, final judgement sentence. Practise weekly; unseen is a skill, not luck.

Summary: The six poems contrast idealised and self-speaking women, honoured and killing labour, true resilience and false prizes, fable and modern satire. Unseen method transfers the same moves to new poems.

Practice:
1. Compare Heaney and Gibson on labour.
2. Compare Byron''s and Angelou''s presentation of women (gaze vs voice).
3. How do Chaucer and Adcock use humour to satirise?
4. Timed unseen: state your 3-point plan before writing (teacher supplies poem).

Answers/marking points:
1. Heritage/dignity/pen-spade vs death/grief/stone; both honour workers, opposite costs.
2. Observed ideal, harmony, silence vs speaking, rising, defiance; power shifts.
3. Beast fable, flattery/pride, mock-heroic vs prize bathos/consumer excitement; laughter then judgement.
4. Voice, image/shift, 3 balanced points, judgement — assessed on method + evidence.'),
(9, 'Cross-genre synthesis + objective mastery', '["9", "Cross-genre synthesis + objective mastery", "Link power/conscience/identity across genres", "Thematic map; objective drills", "All texts"]'::jsonb, '- **Week 9 — Synthesis:** Power, conscience, identity/home, women, language across prose/drama/poetry; objective-question traps and elimination.', 'TOPIC: Power, conscience, identity, women and language across prose, drama and poetry

Meaning: WAEC/NECO reward learners who see the prescribed list as a conversation, not nine separate books. This week builds four thematic bridges usable in any essay, then drills objective technique.

Bridge 1 — **Power and its abuse:** Elephant satire, Octavius/Rome, Birling respectability, Henry''s court (Bolt), Osundare''s oppressors, Maycomb prejudice. Ask: who holds power, who pays, who resists, with what result?
Bridge 2 — **Conscience:** Atticus, More, Sheila/Eric, Bendu''s justice, Inspector''s demand. Ask: private belief versus public act, cost of holding/evading.
Bridge 3 — **Identity and home:** Hollist diaspora, Shaw post-war home, Kamara''s tongue, Heaney''s heritage, Cheney-Coker''s Sierra Leone sea, Cleopatra''s Egypt. Ask: where is home, who defines it, what must be carried/left?
Bridge 4 — **Women speaking and spoken for:** Cleopatra performing herself, Anansewa bargained over, Scout learning, Angelou rising, Byron''s silent beauty, Shaw/Hollist rebuilders. Ask: voice, gaze, agency, constraint.

Objective mastery: (1) read stem for NOT/EXCEPT traps; (2) eliminate options contradicting known plot/character; (3) distrust options with absolute words (always/never) unless text proves them; (4) device questions require effect in context, not dictionary definition; (5) never change an answer without textual reason; (6) pace: secure known answers first, return to hard items. Confirm objective paper details from current syllabus — do not teach numbers from memory.

```text
CROSS-GENRE BRIDGES
 POWER ------ conscience ------ IDENTITY/HOME
   |              |                  |
 Elephant,     Atticus, More,    Hollist, Kamara,
 Octavius,     Sheila, Bendu     Heaney, Cleopatra
 Birlings
   \              |                  /
    +------ WOMEN: voice/gaze ------+
    Cleopatra, Anansewa, Scout, Angelou, Byron
```

Summary: Four bridges — power, conscience, identity/home, women''s voice — connect every prescribed category. Objective success is elimination, trap-awareness and pacing.

Practice:
1. Build a 3-text plan on conscience across prose, drama and poetry.
2. Build a 3-text plan on women speaking/spoken for.
3. State four objective-question traps and how to beat each.
4. Which bridge best fits "Not My Business" + An Inspector Calls? Justify.

Answers/marking points:
1. E.g. Atticus (prose), More/Sheila (drama), Osundare speaker (poetry); balanced, judged.
2. E.g. Cleopatra, Anansewa, Angelou/Byron; voice vs gaze, agency vs constraint.
3. NOT/EXCEPT, absolutes, plot-contradiction, device-without-context; elimination/pacing.
4. Conscience/responsibility and apathy; both indict bystanders, different genres/methods.'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Write timed WAEC-style essays; objective paper", "Timed mock; marking", "Practice paper"]'::jsonb, '- **Week 10 — Mock:** Timed essays on prescribed categories + unseen; objective practice; marking guide and technique.', 'TOPIC: Timed WAEC-style practice — no new topic

Revision map — expand each line from memory before looking back:
| Week | Must be able to do unaided |
|---|---|
| 1 | Unseen method; comparative paragraph architecture |
| 2 | Hollist/Shaw: home, women, healing, titles |
| 3 | Lee/Bellefeuille: narration, conscience, symbols |
| 4 | Antony and Cleopatra: imagery, staging, judgement |
| 5 | African drama: satire targets, folklore, audience |
| 6 | Priestley/Bolt: conscience, law, irony, endings |
| 7 | African poems paired by theme/form |
| 8 | Non-African poems paired; timed unseen |
| 9 | Four cross-genre bridges; objective technique |

Timed term mock (original questions in WAEC style; confirm real paper structure/questions-to-answer from current WAEC/NECO syllabus — this class mock does not reproduce it). 2 hours: answer THREE questions, at least one from prose/drama/poetry comparison or Shakespeare, plus the unseen. 25 marks each.
**Q1 (African prose).** Compare the treatment of home in So the Path Does Not Die and Redemption Road.
**Q2 (Shakespeare).** "Cleopatra defeats Octavius even in death." Discuss Antony and Cleopatra.
**Q3 (Drama).** Compare the use of humour/satire in Once Upon an Elephant and The Marriage of Anansewa, OR conscience in An Inspector Calls and A Man for All Seasons.
**Q4 (Poetry/unseen).** Compare any two prescribed poems on community/responsibility, OR answer the teacher-supplied unseen poem (voice, image, shift, judgement).

Mock marking points (not model essays — award evidence + effect + judgement, balanced):
**Q1.** Diaspora/home-longing vs post-war home; women rebuilders; path/road symbolism; healing costs; judgement on which home is harder to remake.
**Q2.** Military defeat vs denial of triumph/humiliation; staging of death; Antony''s judgement; Octavius''s measured power; argued verdict.
**Q3.** Satire targets, folklore, audience laughter→judgement; OR outside/inside conscience, law, irony, endings. Balance both plays.
**Q4.** Paired poems, image evidence, form-effect, judgement; OR unseen voice/image/shift with textual evidence. Device lists without effect score low.

Examination technique: (1) Underline comparative/evaluative words in the question; answer that wording. (2) Thesis in introduction, judgement in conclusion — never retell. (3) Balance both texts in every body paragraph. (4) Evidence: event, action, image, dramatic moment; quote only checked short phrases. (5) Manage time by marks; leave no question unattempted. (6) Objective: eliminate, watch NOT/EXCEPT, pace.

End of SS2 Second Term Literature in English source. Teacher verification flags are at the head of this file; re-check prescribed list, paper structure and ceilings against WAEC/NECO syllabus before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'literature-in-english' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'government', 'Government', 'social', 10, true, '["Week", "Topic", "Key content", "WAEC foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing. Some schemes place Nigerian constitutional development, military rule or international organisations in this term; move whole weeks to match, and use displaced weeks as WAEC foundation.\n2. **Nigerian facts change.** Party names, electoral law provisions, numbers of local governments (768 LGAs in Part I of the First Schedule plus 6 FCT Area Councils, 774 councils in all, s.3(6) — verify), civil-service structures and public-corporation status all change by law and policy. Confirm every current figure, name and provision before printing; no current political claim, office-holder or election result is asserted here.\n3. **Elections content is non-partisan.** Teach procedures, principles and safeguards; do not campaign for or against any party or candidate in class, and follow school policy on political discussion.\n4. **Privatisation/commercialisation examples** are taught as policy types in outline. Verify the present status of any named corporation before teaching it as current.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: revision with a timed mock in WAEC style, answers and technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Political parties', '["1", "Political parties", "Meaning, features, functions, types, formation/registration in outline", "Parties questions"]'::jsonb, '- **Week 1 — Political parties:** Meaning; organised group seeking power through elections; features (organisation, ideology/programme, membership); functions (interest articulation/aggregation, political education, recruitment, forming government/opposition, watchdog); types by ideology and membership; registration requirements in outline.', 'TOPIC: Meaning, features, functions and types

Meaning: A **political party** is an organised group of people with broadly common political aims and ideology who seek to gain and exercise governmental power, normally by contesting elections and winning public office. Three ideas must appear in every definition: **organisation**, **common aims/programme**, and **seeking power through elections**. A party differs from a crowd or movement by its permanent organisation, membership, constitution and manifesto.

Features: (1) formal organisation with officers, branches and membership; (2) an ideology or programme (manifesto) of policies it promises to implement; (3) aim of capturing political power and forming the government; (4) contesting elections and presenting candidates; (5) a name, symbol/logo and colours by which voters identify it (important where literacy is low); (6) discipline — members are expected to support party decisions, though discipline varies in strength.

Functions: (1) **Interest articulation and aggregation** — collecting many demands from society and combining them into a workable programme; (2) **political education/socialisation** — informing citizens about issues, policies and voting; (3) **recruitment of leaders** — selecting and presenting candidates for office; (4) **forming government** — the winning party implements its manifesto; (5) **opposition and watchdog** — losing parties criticise, check and offer alternatives to the government; (6) **link between government and people** — carrying public views upward and government policies downward; (7) **promoting national integration** where parties draw support across ethnic/religious lines (and the opposite danger where they do not).

```text
POLITICAL PARTY — ORGANOGRAM (typical structure in outline)
              +---------------------------+
              |   NATIONAL CONVENTION /   |
              |   NATIONAL EXECUTIVE      |
              +-------------+-------------+
                            |
        +-------------------+-------------------+
        |                   |                   |
 +------v------+     +------v------+     +------v------+
 | State       |     | State       |     | State       |
 | chapters    |     | chapters    |     | chapters    |
 +------+------+     +------+------+     +------+------+
        |                   |                   |
 +------v------+     +------v------+     +------v------+
 | Local govt  |     | Ward units  |     | Members /   |
 | branches    |     |             |     | supporters  |
 +-------------+     +-------------+     +-------------+
 Verify titles against the party constitution in use.
```

Types (classifications overlap — state the basis you are using): by **ideology** — conservative (preserve existing order, gradual change), liberal (individual freedom, limited state), socialist (greater equality, state role in economy); by **membership** — mass parties (large open membership) and cadre/elite parties (small, selective); by **appeal** — national/catch-all parties versus ethnic, regional or religious parties (the latter are restricted by Nigeria''s registration rules in outline — verify current electoral law). Formation/registration in outline: a party must have a constitution, identifiable officers, a national outlook and spread, and registration with the electoral commission before contesting; exact requirements are set by the constitution and Electoral Act — confirm current provisions before printing figures.

Summary: A party is an organised group seeking power through elections on a common programme. It articulates interests, educates voters, recruits leaders, forms government or opposition, and links people and government.

Practice:
1. Define a political party and state four features.
2. Explain four functions of political parties.
3. Distinguish a mass party from a cadre party.
4. State three dangers of ethnic/regional parties in a diverse federation.

Answers:
1. Organised group with common aims seeking power through elections. Features: formal organisation, ideology/manifesto, aims at power, contests elections, name/symbol, discipline (any four).
2. Interest aggregation, political education, recruitment, forming government, opposition/watchdog, link function, integration (any four explained).
3. Mass: large open membership, dues and branches, seeks broad support. Cadre: small selective membership of notables, relies on influence/finance rather than numbers.
4. Reinforce division over national loyalty; elections become ethnic census; minorities fear permanent exclusion; policy judged by group benefit, weakening national integration (any three).'),
(2, 'Party systems', '["2", "Party systems", "One-party, two-party, multi-party; merits/demerits; Nigeria in outline", "Party-system comparison"]'::jsonb, '- **Week 2 — Party systems:** One-party (de jure/de facto), two-party, multi-party; features, merits, demerits of each; dominant-party outline; Nigeria''s experience in outline (First Republic multi-party, Second Republic, present multi-party — verify current parties).', 'TOPIC: One-party, two-party and multi-party systems

Meaning: A **party system** is the pattern of parties operating in a country — how many parties exist and how they compete for or hold power. The number that matters is the number of parties with a realistic chance of forming government, not every registered name.

**One-party system:** only one party is legally allowed (**de jure**), or one party so dominates that others cannot realistically win (**de facto**/dominant-party in outline). Features of a de jure one-party state: party and state closely fused, no legal opposition, leadership chosen within the party. In a de facto/dominant-party system opposition parties are legal but cannot realistically win. Merits claimed: unity, stability, quick decisions, national mobilisation for development. Demerits: no choice for voters; no organised check on abuse; dissent suppressed; leadership may become dictatorial; errors uncorrected. Historical illustrations are standard textbook examples (verify before teaching as current).

**Two-party system:** two major parties alternate in government (smaller parties may exist). Features: clear government/opposition; voters choose between two programmes. Merits: stable government with clear majority; clear accountability — voters know whom to blame; strong opposition; moderate policies to win the centre. Demerits: limits voter choice; minority views under-represented; winner-takes-all can waste votes; parties may become similar.

**Multi-party system:** three or more parties with real chances of power; government often by coalition. Features: wide choice; coalition bargaining after elections. Merits: represents diverse views and minorities; checks concentration of power; encourages negotiation/compromise. Demerits: unstable coalitions and frequent government collapse; unclear accountability; small parties may hold disproportionate bargaining power; decision-making slower.

```text
PARTY SYSTEMS — COMPARISON ORGANOGRAM
 ONE-PARTY          TWO-PARTY           MULTI-PARTY
 +-----------+      +-----+ +-----+     +---+ +---+ +---+
 | ONE PARTY |      |  A  | |  B  |     | A | | B | | C |
 | = state   |      | govt| | opp.|     +---+ +---+ +---+
 +-----------+      +-----+ +-----+      coalition govt
 no legal           alternate in        wide choice,
 opposition         power               bargaining
```

Nigeria in outline (verify parties/dates before printing): independence 1 October 1960; First Republic (1 October 1963–15 January 1966) — multi-party federally (NPC–NCNC coalition) but de facto one-party in each region (NPC North, NCNC East, Action Group West); Second Republic (1979–83) — multi-party presidential; Third Republic (1992–93) — two-party structure imposed by decree in 1989 (SDP and NRC), elected governors/assemblies sat from 1992 but the 12 June 1993 presidential election was annulled; from 1999 — multi-party system, parties constitutionally barred from ethnic/religious identity and required to show national spread in outline (ss.222, 223 — verify). Lesson for WAEC: Nigeria has never constitutionally adopted a one-party system in its republics; debates concern how to make multi-party competition national rather than ethnic and how to manage coalition/accountability problems.

Summary: One-party gives unity without choice; two-party gives clear alternation and accountability with limited choice; multi-party gives wide representation at the risk of unstable coalitions. Nigeria''s republics have been multi-party in outline.

Practice:
1. Distinguish de jure from de facto one-party systems.
2. Give three merits and three demerits of a two-party system.
3. Explain why multi-party systems often produce coalition governments.
4. Outline Nigeria''s party-system experience since 1960.

Answers:
1. De jure: law permits only one party. De facto: other parties exist legally but one dominates so completely that alternation is unrealistic.
2. Merits: stable majority, clear accountability, strong opposition, moderation. Demerits: limited choice, minority under-representation, wasted votes (any three each).
3. No single party usually wins an outright majority of seats, so parties combine to reach a majority and share offices/policy compromises.
4. 1963–66 First Republic regional dominance within federal multi-party; 1979–83 multi-party; 1992–93 two-party Third Republic (SDP/NRC, 12 June 1993 election annulled); 1999–date multi-party (verify current position).'),
(3, 'Pressure groups', '["3", "Pressure groups", "Meaning, types, functions, methods, merits/demerits, vs parties", "Pressure-group questions"]'::jsonb, '- **Week 3 — Pressure groups:** Meaning; sectional/promotional, insider/outsider; functions; methods (lobbying, strikes, boycotts, litigation, media); merits/demerits; differences from political parties.', 'TOPIC: Meaning, types, functions, methods; pressure groups vs political parties

Meaning: A **pressure group** (interest group) is an organised group that seeks to influence government policy and decisions in favour of its members'' interests or a cause, **without itself seeking to form the government**. The dividing line from a party is the aim: influence, not capture of power.

Types: (1) **Sectional/interest groups** — defend members'' economic/professional interests (trade unions, manufacturers'' associations, professional bodies); (2) **promotional/cause groups** — promote a belief or cause for society (environmental, human-rights, anti-corruption groups); (3) **insider groups** — regularly consulted by government; **outsider groups** — not consulted, rely on public campaigns. Religious, student, ethnic/cultural and women''s organisations may act as pressure groups when they lobby on policy.

Functions: (1) articulating members'' interests to government; (2) providing government with information/expertise; (3) political education of members and public; (4) checking government power and defending rights; (5) representing minorities/interests parties may ignore; (6) helping implement policy (e.g. professional standards). Methods: lobbying legislators/officials, memoranda and petitions, media campaigns, public meetings and demonstrations, strikes and boycotts (industrial groups), litigation in court, sponsoring research, and supporting sympathetic candidates — without fielding their own candidates.

```text
PRESSURE GROUP INFLUENCE — FLOWCHART
 Members / cause
       |
       v
 +-------------------+      lobbying, memoranda,
 | PRESSURE GROUP    |----> media, litigation,
 | (influence only)  |      strikes, campaigns
 +-------------------+             |
                                   v
                        +---------------------+
                        | GOVERNMENT POLICY   |
                        | (law, budget, rules)|
                        +---------------------+
 Aim = influence decisions, NOT to form government.
```

Merits: widens participation; supplies expertise; protects minorities; checks abuse; educates citizens. Demerits: wealthy groups may dominate ("money talks"); sectional interest may override public interest; strikes/disruption can harm the economy and public; unelected leaders are not accountable to all voters; government may be captured by powerful lobbies.

Differences from parties (paired points): aim — influence vs capture power; elections — do not field candidates for government vs contest to govern; membership — narrow interest/cause vs broad programme for whole society; accountability — to members vs to all voters; permanence of programme — single/few issues vs comprehensive manifesto.

Summary: Pressure groups influence policy without seeking office. They enrich democracy with expertise and checks, but unequal resources and sectional selfishness are standing dangers.

Practice:
1. Define a pressure group and state how it differs from a political party.
2. Distinguish sectional from promotional groups with one example each (generic).
3. State four methods pressure groups use.
4. Give three merits and three demerits of pressure groups.

Answers:
1. Organised group influencing policy for members/cause without seeking to form government; party seeks power through elections.
2. Sectional: defends members'' interests (trade union). Promotional: advances a cause for society (environmental group).
3. Lobbying, memoranda/petitions, media campaigns, demonstrations, strikes/boycotts, litigation (any four).
4. Merits: participation, expertise, minority protection, check on power. Demerits: rich dominate, sectional over public interest, disruption, unaccountable leaders (any three each).'),
(4, 'Public opinion', '["4", "Public opinion", "Meaning, formation, agents, measurement, importance, mass media", "Public opinion/media"]'::jsonb, '- **Week 4 — Public opinion:** Meaning; how formed (family, education, media, parties, religion, events); agents of formation; measurement (polls, elections, media, meetings); importance and limits; mass media functions and control.', 'TOPIC: Meaning, formation, measurement, importance; the mass media

Meaning: **Public opinion** is the aggregate of views held by the public (or a significant section of it) on issues of public concern at a given time. It is not unanimous, not always informed, and it changes with events and information. Governments ignore it at electoral risk; wise governments also lead it rather than merely follow it.

Formation — agents/factors: (1) family and upbringing; (2) education; (3) mass media (press, radio, television, social media); (4) political parties and pressure groups; (5) religious and community leaders; (6) personal experience (prices, security, services); (7) government information/propaganda; (8) rumours and misinformation — a growing danger, hence media literacy. Measurement: opinion polls/surveys, election results, by-elections, media comment and phone-ins, public meetings/rallies, petitions, letters, and (cautiously) social-media trends, which over-represent the loud and connected.

```text
PUBLIC OPINION — FORMATION AND FEEDBACK
 Family, school, media, parties,
 religion, experience, events
              |
              v
      +------------------+
      |  PUBLIC OPINION  |
      +--------+---------+
               | expressed via polls, elections,
               | media, meetings, petitions
               v
      +------------------+
      |   GOVERNMENT     |--- policies respond / persuade
      +------------------+        |
               ^------------------+
                    feedback loop
```

Importance: guides government policy; legitimises or withdraws support; checks abuse between elections; informs parties'' manifestos; signals intensity of feeling on issues. Limits: may be uninformed, emotional or manipulated; majority opinion can threaten minority rights (hence constitutional protections); polls can be biased by sampling/question wording; silence is not consent.

Mass media: functions — inform, educate, entertain, watchdog over government (the "fourth estate" idea), agenda-setting, link between rulers and ruled. Control/regulation in outline: licensing of broadcasters, press laws, professional ethics, right of reply, court remedies for defamation; dangers are both state censorship and irresponsible/false publication. Teach balance: free media check power; false media mislead the public whose opinion then misguides policy.

Summary: Public opinion is the public''s prevailing view on public issues, formed by family, education, media, groups and experience, measured imperfectly by polls and elections, and powerful as both guide and check — provided it is informed and minority rights remain protected.

Practice:
1. Define public opinion and state four agents that form it.
2. State four ways public opinion is measured, with one weakness of polls.
3. Explain three reasons governments pay attention to public opinion.
4. State four functions of the mass media in a democracy.

Answers:
1. Aggregate public views on public issues at a time. Agents: family, education, media, parties/groups, religion, experience (any four).
2. Polls, elections, media comment, meetings, petitions (any four). Poll weakness: biased sample/wording, non-response, opinion changes after polling.
3. Electoral survival, legitimacy, early warning of grievances, policy guidance, check on abuse (any three explained).
4. Inform, educate, watchdog, agenda-setting, link rulers/ruled, entertain (any four).'),
(5, 'Elections and franchise', '["5", "Elections and franchise", "Meaning, types of election, franchise/universal adult suffrage, conditions for free and fair elections", "Elections questions"]'::jsonb, '- **Week 5 — Elections/franchise:** Meaning and types (general, bye-, primary, referendum/plebiscite in outline); franchise, universal adult suffrage, qualifications/disqualifications; secret ballot; conditions for free and fair elections; electoral offences in outline.', 'TOPIC: Meaning, types, universal adult suffrage, free and fair elections

Meaning: An **election** is a formal process by which voters choose persons to hold public office (or decide a question) by casting votes under laid-down rules. Elections legitimise authority, allow peaceful change of government, and make rulers accountable — when they are free, fair and credible.

Types: (1) **general election** — nationwide/statewide choice of government/legislature at the end of a term; (2) **bye-election** — fills a single vacancy between general elections; (3) **primary election** — party members/delegates choose the party''s candidates (direct/indirect primaries in outline — verify current law); (4) **referendum** — voters decide a specific question directly; **plebiscite** is used similarly for territorial/constitutional questions in textbook usage (state your textbook''s distinction); (5) local government elections.

**Franchise** is the right to vote. **Universal adult suffrage** means all adult citizens may vote regardless of sex, wealth, education, religion or ethnicity, subject only to general qualifications such as age and citizenship and registration. Its merits: equality, legitimacy, inclusion, government responsiveness to all. Historical restrictions (property, sex, literacy, race) are now rejected in democratic constitutions. Qualifications/disqualifications in outline (verify current Nigerian provisions before printing ages/periods): citizenship, minimum voting age, registration in a constituency, residence requirements where applicable; disqualification may follow certain convictions, mental incapacity as defined by law, or holding specified offices. The **secret ballot** protects voters from intimidation and vote-buying verification.

Conditions for free and fair elections: independent and impartial electoral commission; accurate voters'' register; freedom to campaign and access to media; secret ballot; transparent counting and declaration; security without intimidation; prompt, impartial election tribunals/courts; acceptance of results by losers; absence of vote-buying, thuggery and falsification (electoral offences punishable by law in outline).

```text
ELECTION PROCESS — FLOWCHART (outline; verify current law)
 Registration of voters
          |
          v
 Party primaries -> candidates nominated
          |
          v
 Campaigns (free, lawful, media access)
          |
          v
 Voting by secret ballot
          |
          v
 Counting at polling unit -> collation
          |
          v
 Declaration of results
          |
          v
 Petitions to tribunal/court (time limits)
          |
          v
 Swearing-in / peaceful handover
```

Summary: Elections choose rulers peacefully and legitimise power. Universal adult suffrage extends the vote to all adult citizens; credibility depends on independence, secrecy, transparency and lawful dispute resolution.

Practice:
1. Define election and franchise.
2. Distinguish general, bye- and primary elections.
3. State four merits of universal adult suffrage.
4. State five conditions for free and fair elections.

Answers:
1. Election: formal voting process choosing office-holders. Franchise: right to vote.
2. General: whole government/legislature at term end. Bye-: one vacancy mid-term. Primary: party chooses its candidates.
3. Equality, legitimacy, inclusion of all groups, responsiveness, peaceful change (any four).
4. Independent commission, accurate register, free campaign/media, secret ballot, transparent count, security, impartial tribunals (any five).'),
(6, 'Electoral systems', '["6", "Electoral systems", "Simple majority, proportional representation, second ballot, alternative vote; merits/demerits; electoral commission", "Electoral-system comparison"]'::jsonb, '- **Week 6 — Electoral systems:** Simple majority (first-past-the-post), proportional representation (list), second ballot, alternative vote; worked mini-examples; merits/demerits; electoral commission — composition in outline, functions, independence.', 'TOPIC: Simple majority, proportional representation, second ballot, alternative vote; electoral commission

Meaning: An **electoral system** is the set of rules converting votes cast into seats/offices won. The same votes can produce different results under different systems — WAEC expects worked examples, not definitions alone.

**Simple majority / first-past-the-post (FPTP):** in a single-member constituency, the candidate with the most votes wins, even without 50%. Example: A 40%, B 35%, C 25% — A wins; 60% voted against A. Merits: simple to understand/count; usually produces stable majority government; clear constituency link and accountability. Demerits: wasted votes; seats may not reflect vote shares; minorities/small parties under-represented; encourages tactical voting. Nigeria and the United Kingdom use versions of this for legislative elections in outline (verify current law).

**Proportional representation (PR):** seats allocated in proportion to votes, usually by party lists in multi-member constituencies. Example: 100 seats, party wins 40% of votes — about 40 seats. Merits: fair reflection of opinion; minorities represented; fewer wasted votes; encourages consensus. Demerits: coalition instability; weak constituency link (list members answer to party); complex counting; small extremist parties may gain platform.

**Second ballot:** if no candidate wins an absolute majority (over 50%) in the first ballot, a second ballot is held between the top candidates (rules vary). Merits: winner has majority support; voters can reconsider. Demerits: cost and time of two elections; lower turnout second time; bargaining between rounds.

**Alternative vote (AV/preferential):** voters rank candidates 1, 2, 3; if no candidate wins an absolute majority (50%+1), the lowest is eliminated and those votes transfer to next preferences until someone passes 50%. Merits: majority support in one election; less tactical voting. Demerits: complex counting; winner may not lead on first preferences; still single-member disproportionality nationally.

```text
SAME VOTES, DIFFERENT SYSTEMS (single-member; multi-member for PR)
 A 40%   B 35%   C 25%
 FPTP:        A wins with plurality (40%); no runoff
 Second ballot: A vs B runoff (C eliminated)
 Alternative vote: C voters'' 2nd preferences decide
 PR (multi-member): seats shared roughly 40:35:25
```

Electoral commission: the independent body that conducts elections — in Nigeria, the Independent National Electoral Commission (INEC) for federal and state elections and FCT Area Council elections, and State Independent Electoral Commissions (SIECs) for local government council elections in outline (verify current names, composition and tenure). Functions: register voters and parties (as law provides), delimit constituencies, organise polling/counting/declaration, voter education, monitor party finance where law provides, and prosecute/report electoral offences as empowered. Independence requires secure tenure, impartial appointments, adequate funding not controlled by contestants, and transparent procedures; without independence, no electoral system produces credible results.

Summary: FPTP is simple and stable but disproportional; PR is fair but coalition-prone; second ballot and AV seek majority winners at cost/complexity. An independent electoral commission is the safeguard common to all.

Practice:
1. In a constituency A=45%, B=30%, C=25%, who wins under FPTP and why is the result criticised?
2. Give three merits and three demerits of proportional representation.
3. Distinguish second ballot from alternative vote.
4. State four functions of an electoral commission and two safeguards of its independence.

Answers:
1. A wins with most votes though 55% voted for others — wasted votes/disproportionality criticism.
2. Merits: fairness, minority representation, fewer wasted votes. Demerits: coalition instability, weak constituency link, complexity (any three each).
3. Second ballot: fresh vote between top candidates if no majority. AV: one ballot with rankings; lowest eliminated, preferences transferred.
4. Register voters, delimit, conduct poll/count/declare, voter education (any four). Safeguards: secure tenure, impartial appointment, independent funding, transparency (any two).'),
(7, 'The civil service', '["7", "The civil service", "Meaning, features, structure, functions, recruitment, neutrality/anonymity, problems/reforms", "Civil-service questions"]'::jsonb, '- **Week 7 — Civil service:** Meaning; permanent, neutral, anonymous, merit-based; structure (ministries, departments, agencies; administrative/professional/clerical classes in outline); functions; recruitment/promotion/discipline in outline; problems and reforms.', 'TOPIC: Meaning, features, structure, functions, problems and reforms

Meaning: The **civil service** is the permanent body of government employees (excluding the armed forces, police in strict textbook usage, judiciary and political office-holders — state your textbook''s boundary) who implement government policies and run public administration under ministers. Ministers come and go with governments; civil servants remain.

Features/principles: (1) **permanence** — security of tenure, serves successive governments; (2) **neutrality/impartiality** — serves any lawful government without party bias; (3) **anonymity** — minister answers publicly for departmental actions; officials do not defend themselves in public; (4) **merit recruitment** — entry/promotion by qualification and performance, ideally through a civil service commission; (5) **hierarchy** — graded ranks with clear supervision; (6) **expertise/professionalism**; (7) **secrecy/confidentiality** of official information as law requires.

Structure in outline: ministries headed politically by ministers and administratively by permanent secretaries; departments/agencies under ministries; classes such as administrative, professional/technical, executive and clerical (verify current Nigerian structure/titles). Functions: advise ministers on policy; implement laws and policies; collect revenue and manage public funds under rules; provide public services; keep records and continuity; draft legislation/regulations for approval; represent government in routine administration.

```text
CIVIL SERVICE — ORGANOGRAM (one ministry, outline)
              +--------------------+
              |      MINISTER      | political head;
              |  (answers publicly)| anonymity principle
              +---------+----------+
                        |
              +---------v----------+
              | PERMANENT SECRETARY| administrative head
              +---------+----------+
                        |
        +---------------+---------------+
        |               |               |
 +------v------+ +------v------+ +------v------+
 | Directors / | | Professional| | Executive / |
 | admin class | | / technical | | clerical    |
 +-------------+ +-------------+ +-------------+
 Permanent, neutral, merit-based; verify titles in use.
```

Recruitment, promotion and discipline in outline run through civil service commissions and established rules (advertisement, examination/interview, probation, appraisal, query/sanction procedures) — verify current rules. Problems commonly cited: political interference and loss of neutrality; corruption and ghost workers; low pay/morale and brain drain; overstaffing in some areas, skill shortages in others; slow procedures/red tape; inadequate training/technology; ethnic/regional balancing tensions (federal character principle in outline — verify current application). Reforms in outline: merit and digital records/biometrics, performance appraisal, training, better pay/conditions, anti-corruption enforcement, downsizing/right-sizing debates, and service charters with measurable standards.

Summary: The civil service is the permanent, neutral, merit-based administrative machine that advises ministers and implements policy. Its strength is continuity and expertise; its dangers are politicisation, corruption and inefficiency.

Practice:
1. Define the civil service and state four features.
2. Explain neutrality and anonymity.
3. State four functions of the civil service.
4. State four problems of the civil service and one reform for each.

Answers:
1. Permanent government employees implementing policy under ministers. Features: permanence, neutrality, anonymity, merit, hierarchy, expertise (any four).
2. Neutrality: serve any lawful government impartially. Anonymity: minister answers publicly; officials stay out of public controversy.
3. Advise, implement, revenue/funds, services, records/continuity, drafting (any four).
4. Interference→protect tenure/merit; corruption→audit/sanctions; ghost workers→biometric payroll; low morale→pay/training; red tape→digital processes (any four paired).'),
(8, 'Public corporations', '["8", "Public corporations", "Meaning, reasons, features, control, problems, privatisation/commercialisation", "Public-corporation questions"]'::jsonb, '- **Week 8 — Public corporations:** Meaning; reasons for establishment; features; board/management; control (ministerial, parliamentary, judicial, audit); problems; privatisation and commercialisation — meanings, arguments for/against.', 'TOPIC: Meaning, reasons, features, control, problems; privatisation and commercialisation

Meaning: A **public corporation** (statutory corporation/parastatal in Nigerian usage) is a government-owned organisation established by law to provide a public service or run a business-like activity with a degree of operational autonomy, managed by a board. It is neither a ministry department nor a private company.

Reasons for establishment: provide essential services private firms may neglect (water, electricity transmission in outline, broadcasting, transport); control natural monopolies; promote development in strategic sectors; create employment; prevent foreign/private exploitation of key resources; raise revenue; ensure uniform national standards/prices. Features: created by statute defining powers; government-owned/financed wholly or mainly; board of directors appointed by government; separate legal personality (can sue/be sued, own property); staff are employees of the corporation, not civil servants; expected to balance public service with commercial efficiency.

Control: (1) **ministerial** — minister appoints board, approves budgets/major policy, issues directives as statute allows; (2) **parliamentary** — questions, committees, approval of funds/reports; (3) **financial/audit** — external audit and public accounts scrutiny; (4) **judicial** — courts review unlawful acts; (5) public/consumer pressure and media. Too much control kills autonomy/efficiency; too little invites waste and unaccountability — the central WAEC tension.

```text
PUBLIC CORPORATION — ORGANOGRAM AND CONTROL
   Government (owner) ---- appoints ----+
        |                               v
        |                        +-------------+
   Minister: policy,             |    BOARD    |
   budget approval               +------+------+
        |                               |
   Parliament: questions,               v
   committees, audit             +-------------+
        |                        | MANAGEMENT  |
   Courts: legality              +------+------+
                                        |
                                        v
                                 Public service /
                                 customers
 Created by statute; autonomous in daily operations.
```

Problems: political interference in appointments/contracts; corruption and waste; overstaffing; poor maintenance and low productivity; pricing below cost without subsidy causing losses/debts; weak accountability; monopoly complacency. **Privatisation** = transfer of government ownership (wholly/partly) to private owners. Arguments for: efficiency/profit motive, reduced fiscal burden, competition, better management/technology. Against: monopoly abuse and high prices, job losses, loss of strategic control, asset undervaluation/corruption in sale, neglect of poor/rural users. **Commercialisation** = corporation remains government-owned but must operate commercially, cover costs and reduce subvention. Verify the present status of any named Nigerian corporation before teaching it as current; teach types and arguments, not stale examples.

Summary: Public corporations deliver essential/strategic services with board autonomy under statute. Control must balance accountability with efficiency; privatisation and commercialisation are rival remedies for waste and losses, each with costs.

Practice:
1. Define a public corporation and state three features.
2. State four reasons governments establish public corporations.
3. Explain three methods of controlling public corporations.
4. Distinguish privatisation from commercialisation, with two arguments against privatisation.

Answers:
1. Government-owned statutory body with board autonomy providing service/business activity. Features: statute, government ownership/finance, board, legal personality (any three).
2. Essential services, monopoly control, strategic development, employment, revenue, uniform standards (any four).
3. Ministerial appointments/budget; parliamentary questions/committees/audit; judicial review (explain any three).
4. Privatisation transfers ownership to private hands; commercialisation keeps ownership, demands cost-covering operation. Against privatisation: monopoly prices, job losses, loss of control, poor neglected (any two).'),
(9, 'Local government', '["9", "Local government", "Meaning, reasons, functions, finance, problems, Nigeria''s system in outline", "Local-government questions"]'::jsonb, '- **Week 9 — Local government:** Meaning; reasons (closeness, participation, development, decongest centre); functions (mandatory/permissive in outline); sources of finance; problems; Nigerian structure and reforms in outline.', 'TOPIC: Meaning, reasons, functions, finance, problems; Nigeria in outline

Meaning: **Local government** is government at the grassroots level — an elected council (in democratic practice) exercising defined powers over a local area under the constitution/law, closer to the people than state/federal government. In Nigeria it is the third tier in outline, with councils for local government areas (768 LGAs plus 6 FCT Area Councils, 774 councils in all — verify before printing).

Reasons/importance: brings government closer to people; encourages participation and political education; provides local services suited to local needs; relieves state/federal government of local burdens; promotes grassroots development and mobilisation; trains future leaders; can respond faster to local problems. Functions in outline (verify constitutional/state lists): primary education and primary health care support, markets and motor parks, local roads/drainage, sanitation/refuse, cemeteries, registration of all births, deaths and marriages (Fourth Schedule function in outline), licensing of specified local trades/vehicles and control of outdoor advertising/restaurants/liquor sales in outline, community development. Distinguish functions assigned by constitution from those delegated by state law.

Finance: statutory allocations from federation/state accounts, internally generated revenue (rates, licences, fees, market levies within law), grants, and loans as law permits. Financial autonomy is limited where allocations pass through state mechanisms (joint account debates in outline — verify current constitutional/legal position before teaching).

```text
LOCAL GOVERNMENT — ORGANOGRAM (Nigeria, outline)
        +---------------------------+
        |   LOCAL GOVERNMENT AREA   |
        +-------------+-------------+
                      |
        +-------------+-------------+
        |                           |
 +------v-------+          +--------v-------+
 | CHAIRMAN     |          | COUNCILLORS    |
 | (executive)  |          | (legislative,  |
 +------+-------+          |  ward-based)   |
        |                  +----------------+
 +------v-----------------------------+
 | Departments: works, health,        |
 | education support, finance, etc.   |
 +------------------------------------+
 Verify structure/titles under current state law.
```

Problems: inadequate finance and delayed allocations; state interference and caretaker committees replacing elected councils (legality debated — verify current position); corruption and ghost workers; shortage of skilled staff; boundary/communal disputes; weak revenue base; overlapping functions with state agencies. Reforms in outline: constitutional/financial autonomy debates, regular elections, transparent audits, capacity building, clearer function lists, digital revenue collection. Teach the debate, not a partisan verdict.

Summary: Local government is grassroots government for participation and local services. Its promise is closeness and development; its recurring problems are finance, interference, capacity and accountability.

Practice:
1. Define local government and state four reasons for its existence.
2. State five functions of local government in Nigeria in outline.
3. State four sources of local government finance.
4. State four problems of local government and suggest a remedy for each.

Answers:
1. Elected grassroots council exercising defined powers locally. Reasons: closeness, participation, local services, decongest centre, development, leadership training (any four).
2. Primary education/health support, markets/parks, local roads, sanitation, registration, licensing (any five, outline).
3. Statutory allocation, rates/licences/fees, grants, lawful loans (any four).
4. Finance→autonomy/IGR; interference→elected councils; corruption→audit; skilled staff→training; overlap→clear lists (any four paired).'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper, answers, technique", "WAEC rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision, timed original mock, full answers and examination technique.', 'TOPIC: Whole-term integration — no new topic

Revision map — expand each line from memory before looking back:
| Week | Must be able to do unaided |
|---|---|
| 1 | Define party; features, functions, types |
| 2 | One/two/multi-party merits/demerits; Nigeria outline |
| 3 | Pressure groups: types, methods, vs parties |
| 4 | Public opinion formation/measurement; media functions |
| 5 | Election types; universal adult suffrage; free/fair conditions |
| 6 | FPTP/PR/second ballot/AV with worked examples; electoral commission |
| 7 | Civil service features, functions, problems/reforms |
| 8 | Public corporations: reasons, control, privatisation debate |
| 9 | Local government functions, finance, problems |

Timed term mock (original questions, WAEC Section-A style — Elements of Government; this is a class mock, not the full WAEC paper, which also examines Nigerian/West African constitutional development). 90 minutes, 60 marks: answer all four questions, 15 marks each — (a) 4, (b) 6, (c) 5 unless stated.
**Q1.** (a) Define a political party. (b) State four functions of political parties. (c) Give three merits and two demerits of a multi-party system.
**Q2.** (a) Distinguish a pressure group from a political party in three paired points. (b) State four methods of pressure groups. (c) Explain three ways public opinion is formed.
**Q3.** (a) What is universal adult suffrage? (b) State five conditions for free and fair elections. (c) A constituency votes A 42%, B 33%, C 25%: explain the result under simple majority and one criticism of it.
**Q4.** (a) State four features of the civil service. (b) Give four reasons for establishing public corporations. (c) State three problems of local government in Nigeria and a remedy for each.

Mock answers:
**Q1.** (a) Organised group with common programme seeking power through elections. (b) Aggregation, education, recruitment, government/opposition, link, integration (any four). (c) Merits: wide choice, minority representation, checks power. Demerits: coalition instability, unclear accountability (any three/two).
**Q2.** (a) Influence vs capture power; no candidates for government vs contest; narrow interest vs broad manifesto. (b) Lobbying, memoranda, media, demonstrations, strikes, litigation (any four). (c) Family, education, media, parties/groups, religion, experience (any three explained).
**Q3.** (a) All adult citizens may vote regardless of sex/wealth/education, subject to age/citizenship/registration. (b) Independent commission, accurate register, free campaign, secret ballot, transparent count, security, tribunals (any five). (c) A wins on plurality though 58% chose others; criticism: wasted votes/disproportionality.
**Q4.** (a) Permanence, neutrality, anonymity, merit, hierarchy (any four). (b) Essential services, monopoly control, strategic development, employment, revenue (any four). (c) Finance, interference, corruption, capacity, overlap with paired remedies (any three).

Examination technique: (1) "Distinguish" requires paired contrasts in the same order. (2) Define first, then features/functions, then evaluation — do not mix them. (3) Electoral-system answers need a worked numerical example. (4) Draw organograms where structure is asked; label every box. (5) Use Nigerian examples accurately in outline; do not invent current parties, office-holders or statistics. (6) Each point needs brief development: point + explanation/example. (7) Attempt every question.

End of SS2 Second Term Government source. Teacher verification flags are at the head of this file; re-check pacing, electoral/constitutional facts and ceilings against the approved state scheme before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'government' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 11, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live official NERDC revised curriculum or the current WAEC Islamic Studies syllabus in this run. Re-check against official documents and the school''s approved textbook before printing; move whole weeks to match the approved scheme.\n> 2. Qur''an references are by surah/verse with paraphrased meaning, not a substitute for the mushaf. Verify every Arabic term, transliteration and verse reference with a qualified Islamic Studies/Arabic teacher. Recitation/memorisation must be checked from the mushaf with tajwid taught orally.\n> 3. Hadith are summarised by theme with source named in outline; verify exact wording, narrator, numbering and grading in the approved textbook. Never present a paraphrase as the Prophet''s ﷺ exact words.\n> 4. Fiqh of mirath and waqf: schools of fiqh differ in details. Teach the school community''s approved position, state that valid differences exist, work only simple textbook examples, and do not issue fatwas, inheritance distributions or personal rulings in class. Family cases go privately to qualified scholars/guardians.\n> 5. Jihad (Week 8) must be taught exactly as defined here — striving in Allah''s cause in its full breadth, with strict Qur''anic limits on fighting — factually, without glorifying violence, and following school policy. No learner is to be pressed about personal/family views.\n> 6. History dates/names are outline. Verify chronology (caliphs, West African empires, Sokoto) in the approved textbook before printing. Confirm WAEC paper structure and prescribed Qur''an/Hadith portions for the candidates'' year."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Qur''an: Surah Al-Hujurat (49)', '["1", "Qur''an: Surah Al-Hujurat (49)", "Explain manners, verification, reconciliation, equality themes", "Recitation; theme mapping", "Mushaf, chart"]'::jsonb, '- **Week 1 — Al-Hujurat:** Respect for Prophet ﷺ/leaders in outline (49:1–5), verifying news (49:6), reconciliation (49:9–10), mockery/suspicion/backbiting (49:11–12), equality of peoples (49:13), iman vs islam (49:14–18 outline). SS1 touched 49:10,13 only.', 'TOPIC: Manners, verification, reconciliation and equality (49:1–18 in outline)

Meaning: Surah Al-Hujurat (الحجرات, "The Chambers") is a Madinan surah of 18 verses in the standard mushaf count — verify in the school mushaf. It is the Qur''an''s chapter of community manners: how believers speak, verify, reconcile and regard one another. SS1 used only 49:10 (brotherhood) and 49:13 (peoples/tribes); SS2 studies the whole surah in outline. Meanings are paraphrase; recite from the mushaf.

Themes: (1) **Respect and restraint** (49:1–5 outline): not putting oneself forward before Allah and His Messenger ﷺ; lowering voices; patience and courtesy toward leadership — applied today as respect for legitimate authority and teachers without blind obedience in sin. (2) **Verifying news** (49:6): if a fasiq (transgressor) brings news, verify it before acting, lest harm be done in ignorance and regretted. This is the Qur''anic basis of tabayyun — checking sources before forwarding messages, the direct antidote to rumour and social-media falsehood. (3) **Reconciliation** (49:9–10): if two groups of believers fight, make peace between them with justice; believers are brothers, so reconcile and fear Allah. (4) **Speech and suspicion** (49:11–12): no mockery, defamation or offensive nicknames; avoid much suspicion, spying and backbiting — backbiting pictured as eating a dead brother''s flesh, an image of disgust. (5) **Equality and honour** (49:13): mankind created from male and female, made peoples and tribes to know one another; noblest is most God-conscious (taqwa), not lineage, wealth or tribe. (6) **Iman and islam** (49:14–18 outline): outward submission versus faith entering the heart; Allah knows unseen; favour is Allah''s in guiding to faith.

```text
SURAH AL-HUJURAT — THEME ORGANOGRAM
 49:1-5   Respect / restraint
 49:6     VERIFY news (tabayyun)
 49:9-10  Reconcile with justice
 49:11-12 No mockery, suspicion, backbiting
 49:13    Equality; honour = taqwa
 49:14-18 Iman in the heart
 Community manners for school, home, online.
```

Application: verify before forwarding; reconcile quarrels fairly; refuse mockery, nicknames, spying and backbiting in person and online; judge honour by taqwa and character, not tribe or wealth.

Summary: Al-Hujurat builds a truthful, reconciled, equal community: respect, verification, just reconciliation, clean speech, honour by taqwa.

Practice:
1. State the theme of 49:6 and apply it to social media.
2. Explain 49:11–12 prohibitions with the backbiting image.
3. What does 49:13 teach about honour?
4. Distinguish islam and iman from 49:14 in outline.

Answers:
1. Verify news from unreliable sources before acting/forwarding; check source, seek confirmation, do not spread harm in ignorance.
2. No mockery/defamation/nicknames; avoid suspicion, spying, backbiting — pictured as eating dead brother''s flesh: repugnant and brother-violating.
3. Peoples/tribes for mutual knowledge; noblest is most God-conscious, not lineage/wealth.
4. Islam: outward submission; iman: faith settled in heart with obedience — verify wording in textbook.'),
(2, 'Hadith methodology + selections', '["2", "Hadith methodology + selections", "Explain isnad/matn, classification outline; apply selected hadith", "Hadith analysis", "Approved hadith text"]'::jsonb, '- **Week 2 — Hadith:** Isnad/matn, sahih/hasan/da''if in outline, narrator reliability, An-Nawawi selections on purity, lawful matters, excellence (ihsan) — verify numbers/wording.', 'TOPIC: Isnad, matn, classification in outline; applying An-Nawawi selections

Meaning: **Hadith** is the report of the Prophet''s ﷺ sayings, actions and tacit approvals. SS1 introduced themes; SS2 studies how scholars preserved and tested reports, then applies further selections. Exact wording/numbering must be verified in the approved text; paraphrase is never the Prophet''s ﷺ exact words.

Methodology in outline: every hadith has **isnad** (chain of narrators) and **matn** (text). Scholars examined narrators'' uprightness (''adalah) and accuracy (dabt), continuity of chain, and agreement with stronger reports. Classification in outline: **sahih** (authentic — sound chain/text), **hasan** (good — slightly lesser precision), **da''if** (weak — defect in chain/text). Collections differ in method (e.g. Bukhari/Muslim stringent conditions in outline). The point for WAEC: Islam preserved its sources by verification — the same tabayyun as 49:6 applied to religious knowledge. Weak/fabricated reports must not be spread as religion.

Selected themes (verify numbers/wording in approved An-Nawawi text): purity as half of faith in outline; lawful/clear matters and doubtful matters — avoiding doubt protects religion and honour; ihsan (excellence) in all things; removing harm from the path/charity of joints in outline; strong believer beloved to Allah in outline. For each: theme, evidence reference, explanation, application. Do not memorise numbers from this scaffold.

```text
HADITH STRUCTURE — ORGANOGRAM
 Prophet (peace be upon him)
        |
   Narrator 1 (RA)  --\
        |              |  ISNAD: chain tested for
   Narrator 2          |  uprightness + accuracy
        |              |  + continuity
   Collector        --/
        |
   MATN: the text reported
 Sahih / Hasan / Da''if (outline classification)
```

Summary: Hadith preservation rests on tested chains (isnad) and texts (matn), classified sahih/hasan/da''if in outline. Selected hadith teach purity, avoiding doubt, ihsan and active benefit.

Practice:
1. Distinguish isnad from matn.
2. State three narrator qualities scholars checked.
3. Distinguish sahih, hasan and da''if in outline.
4. Apply the "doubtful matters" theme to school life.

Answers:
1. Isnad: chain of narrators. Matn: reported text.
2. Uprightness, accuracy/memory, continuity/meeting, agreement with stronger reports (any three).
3. Sahih sound chain/text; hasan good, lesser precision; da''if defect present.
4. Avoid doubtful gains/answers/company; choose clear lawful path; protects religion/honour.'),
(3, 'Tawhid and shirk', '["3", "Tawhid and shirk", "Distinguish tawhid categories in outline; identify shirk types", "Chart completion", "Chart"]'::jsonb, '- **Week 3 — Tawhid:** Rububiyyah, uluhiyyah, asma'' wa sifat in outline; shirk akbar/asghar, riya''; effects on worship and society.', 'TOPIC: Categories of tawhid in outline; types and dangers of shirk

Meaning: **Tawhid** is affirming Allah''s absolute oneness — in lordship, worship, and names/attributes. It is the foundation of Islam; its opposite, **shirk**, associating partners with Allah, is the gravest sin in Qur''anic teaching (4:48, 31:13 outline — verify references). Teach categories as the approved textbook presents them; schools phrase classifications differently while agreeing Allah is One without partner.

Categories in outline: (1) **Tawhid ar-Rububiyyah** — Allah alone creates, owns, sustains and controls all things. (2) **Tawhid al-Uluhiyyah** — Allah alone deserves worship: prayer, supplication, sacrifice, vows, ultimate fear/hope/love directed to Him. (3) **Tawhid al-Asma'' wa as-Sifat** — affirming Allah''s names/attributes as He affirmed them, without likening Him to creation or denying them, in outline. Evidence in outline: Surah Al-Ikhlas (112) — Allah the One, the Eternal Refuge (As-Samad), neither begets nor is begotten, none comparable to Him (paraphrase; recite from mushaf).

Shirk in outline: **shirk akbar** (major) — directing worship to other than Allah, believing another shares His lordship/attributes; nullifies tawhid. **Shirk asghar** (minor) — including **riya''** (showing off in worship for people''s praise), which corrupts intention. Also warn against charms/amulets believed to protect independently, fortune-telling claims, and swearing by other than Allah as textbook presents — teach approved position respectfully, without mocking learners'' families. Effects of tawhid: sincerity, courage, freedom from fear of creation, unity of community, moral accountability. Effects of shirk: divided loyalty, fear/superstition, exploitation by charlatans, injustice.

```text
TAWHID — ORGANOGRAM (outline)
              TAWHID
   +--------------+---------------+
   |              |               |
Rububiyyah    Uluhiyyah     Asma'' wa as-Sifat
Lordship:     Worship:      Names/attributes:
Creator,      Allah alone   affirmed without
Sustainer     worshipped    likeness (outline)
   Opposite: SHIRK (akbar / asghar incl. riya'')
```

Summary: Tawhid affirms Allah alone in lordship, worship and attributes; shirk, major or minor (including riya''), divides what belongs to Allah alone. Tawhid liberates; shirk enslaves to fear and pretence.

Practice:
1. Define tawhid and state its three categories in outline.
2. Distinguish shirk akbar from shirk asghar, with riya'' explained.
3. State three effects of tawhid on a believer''s life.
4. Summarise Surah Al-Ikhlas in paraphrase.

Answers:
1. Allah''s absolute oneness; rububiyyah, uluhiyyah, asma'' wa sifat as above.
2. Akbar: worship/lordship shared with other. Asghar: lesser association, e.g. riya'' — worship for praise.
3. Sincerity, courage, freedom from superstition, unity, accountability (any three).
4. Say: He is Allah, the One; Allah, the Eternal Refuge; He neither begets nor is begotten; none is comparable to Him (112:1–4, paraphrase).'),
(4, 'Fiqh: Mirath (inheritance)', '["4", "Fiqh: Mirath (inheritance)", "State principles, heirs, shares in simple outline", "Worked simple examples", "Fiqh chart"]'::jsonb, '- **Week 4 — Mirath:** Meaning, sources (4:7, 4:11–12, 4:176 outline), heirs, fixed shares in simple cases, debts/wasiyyah order, wisdom; no personal distributions.', 'TOPIC: Principles, heirs and fixed shares in simple outline

Meaning: **Mirath** (also ''ilm al-fara''id) is the Qur''anic system distributing a deceased Muslim''s estate among prescribed heirs. It prevents the strong seizing all, guarantees women and children shares unknown in pre-Islamic custom, and binds wealth to family responsibility. Sources in outline: Qur''an 4:7 (men and women have shares), 4:11–12 (children, parents, spouses), 4:176 (siblings in specified case) — verify references/textbook. This week teaches principles and simple textbook cases only; real estates require qualified scholars/courts.

Order before distribution in outline: funeral expenses, debts of the deceased, then **wasiyyah** (bequest, normally up to one-third to non-heirs as textbook presents), then mirath shares. Heirs in outline include spouse, sons, daughters, father, mother, and in specified cases siblings/grandparents. Fixed shares (fard) commonly taught: husband 1/2 or 1/4, wife 1/4 or 1/8 depending on children; mother 1/6 with child/siblings, 1/3 otherwise (spouse-plus-parents: 1/3 of residue in outline); father residue/1/6-plus-residue/1/6 by case in outline; one daughter 1/2, two or more 2/3 collectively where no son (son makes daughters residuaries 2:1); son takes residue with daughters at 2:1 ratio in the Qur''anic rule for children (4:11 outline) — teach exactly as approved textbook, state conditions, and note the rule''s context of male maintenance obligations as scholars explain; do not debate learners'' family cases.

Simple worked outline (textbook-style, verify): estate after debts/wasiyyah = ₦240,000; heirs: wife, one son, one daughter. Wife (with children) 1/8 = ₦30,000. Residue ₦210,000 to son:daughter 2:1 = son ₦140,000, daughter ₦70,000. Check total. This arithmetic illustrates method only — conditions (other heirs, debts, school differences) change real cases.

```text
MIRATH — ORDER FLOWCHART (outline)
 Estate of deceased
        |
 Funeral expenses
        |
 Debts settled
        |
 Wasiyyah (bequest, limits in textbook)
        |
 Fixed shares (fard) -> residue to residuary heirs
 Real cases: qualified scholar / court only.
```

Wisdom: guaranteed shares for women/children, family solidarity, wealth circulation, prevention of disputes by fixed rules, accountability to Allah. Barriers to inheritance in outline (killing the deceased, difference of religion as textbook presents) — teach approved position.

Summary: Mirath distributes estates by Qur''anic fixed shares after funeral, debts and limited wasiyyah, guaranteeing women and children. Simple cases illustrate method; real cases need qualified authority.

Practice:
1. Define mirath and state its Qur''anic sources in outline.
2. State the order of payments before shares.
3. Wife + one son + one daughter, residue after wife''s share ₦210,000: divide son/daughter.
4. State three wisdoms of mirath.

Answers:
1. Qur''anic inheritance distribution; 4:7, 4:11–12, 4:176 outline.
2. Funeral, debts, wasiyyah within limit, then shares.
3. 2:1 — son ₦140,000, daughter ₦70,000.
4. Protect women/children, prevent seizure/disputes, circulate wealth, family solidarity (any three).'),
(5, 'Fiqh: Waqf and public welfare', '["5", "Fiqh: Waqf and public welfare", "Explain waqf, conditions, benefits, administration", "Scenario discussion", "Chart"]'::jsonb, '- **Week 5 — Waqf:** Meaning, origin in outline, conditions, types, benefits, administration, difference from sadaqah/zakah (SS1 link).', 'TOPIC: Endowment, conditions, benefits and administration

Meaning: **Waqf** is permanently dedicating property/asset so its benefit serves a charitable/public purpose while the principal is preserved — a mosque, school, well, library, land or fund whose yield helps others. It is sadaqah jariya''h (continuing charity) in institutional form, distinct from zakah (obligatory, specified categories — SS1) and ordinary sadaqah (given away and consumed).

Origin in outline: Companions (RA) endowing land/wells at the Prophet''s ﷺ guidance — verify narration/textbook (e.g. Umar''s (RA) land at Khaybar in outline). Conditions in outline: donor owns asset; dedication is permanent/irrevocable as textbook presents; purpose is lawful/charitable; administrator (mutawalli/nazir) manages honestly; benefit reaches stated beneficiaries. Types: **waqf khayri** (public/charitable — mosque, school, hospital, water) and **waqf ahli/dhurri** (family waqf in outline, validity/regulation varies — teach approved position). Modern forms in outline: cash waqf, educational/health endowments, waqf shares — verify textbook/regulation.

Benefits: funds education, worship, water, health across generations; reduces dependence on yearly appeals; preserves donor''s continuing reward; builds public infrastructure; protects assets from fragmentation/sale. Administration dangers: corrupt/negligent administrators, diverted yield, abandoned assets, unclear deeds — hence registration, audit and accountability. Nigerian application in outline: mosque/school endowments, community wells, scholarships; learners can propose a small school waqf (library shelf, water point) with deed, administrator and audit.

```text
WAQF — ORGANOGRAM
 Donor dedicates asset PERMANENTLY
              |
              v
   +---------------------+
   | PRINCIPAL preserved |
   | (land, building,    |
   |  fund, well...)     |
   +----------+----------+
              | yield / benefit only
              v
   Beneficiaries: students, worshippers,
   patients, community (as deed states)
 Administrator manages; audit protects.
```

Summary: Waqf preserves principal and spends benefit forever for lawful charitable purposes — continuing charity funding mosques, schools, water and welfare, provided administration is honest and audited.

Practice:
1. Define waqf and distinguish it from zakah and ordinary sadaqah.
2. State four conditions of a valid waqf in outline.
3. State four benefits of waqf to a community.
4. State three administration dangers and safeguards.

Answers:
1. Permanent dedication, principal preserved, benefit charitable. Zakah obligatory specified; sadaqah given/consumed.
2. Ownership, permanence, lawful purpose, administrator, stated beneficiaries (any four).
3. Education/worship/water/health funding, continuity, infrastructure, continuing reward (any four).
4. Corruption, diversion, neglect/unclear deed → registration, audit, accountability.'),
(6, 'History: Khulafa'' ar-Rashidun', '["6", "History: Khulafa'' ar-Rashidun", "Outline four caliphs, achievements, lessons", "Timeline work", "Timeline chart"]'::jsonb, '- **Week 6 — Khulafa:** Abu Bakr, Umar, Uthman, Ali (RA) — succession, major achievements, challenges, lessons in leadership.', 'TOPIC: The four rightly-guided caliphs (RA): succession, achievements, lessons

Meaning: **Al-Khulafa'' ar-Rashidun** are the first four caliphs after the Prophet ﷺ: Abu Bakr as-Siddiq, Umar ibn al-Khattab, Uthman ibn Affan and Ali ibn Abi Talib (RA). Their period (11–40 AH / 632–661 CE in outline — verify dates) is studied for leadership, consultation, justice and the preservation of Islam. Teach respectfully; disputed details follow the approved textbook.

Abu Bakr (RA): chosen by consultation/pledge after the Prophet''s ﷺ death; preserved unity during ridda (apostasy/rebellion) wars in outline; began compilation of Qur''an after heavy memoriser losses; known for firmness with gentleness, personal austerity. Umar (RA): expansion and administration — diwan (registers), provinces and governors, judges, public treasury (bayt al-mal), calendar, cities/garrisons in outline; famed justice, inspection of officials, protection of non-Muslim subjects'' rights in outline. Uthman (RA): standardisation of Qur''an mushaf copies sent to provinces; naval expansion, public works, generosity; later grievances, siege and martyrdom — teach causes factually from textbook. Ali (RA): knowledge, courage, justice; faced fitnah (civil strife — Jamal, Siffin in outline), arbitration; martyred. Lessons: shura in succession, accountability of rulers, treasury as trust, Qur''an preservation, justice over kinship, danger of fitnah and rumour (link 49:6).

```text
KHULAFA'' AR-RASHIDUN — TIMELINE (outline; verify dates)
 Abu Bakr (RA) -> Umar (RA) -> Uthman (RA) -> Ali (RA)
 unity, Qur''an   admin,       mushaf copies,  knowledge,
 compilation     justice      expansion       fitnah faced
 11-13 AH        13-23 AH     23-35 AH        35-40 AH
```

Summary: The four caliphs (RA) preserved unity, built administration and justice, standardised the mushaf and modelled accountable leadership; fitnah at the period''s end warns against rumour and division.

Practice:
1. Name the four caliphs (RA) in order.
2. State two achievements of Umar (RA) in administration.
3. Why did Uthman (RA) standardise mushaf copies?
4. State three leadership lessons from the period.

Answers:
1. Abu Bakr, Umar, Uthman, Ali (RA).
2. Diwan, provinces/governors, judges, bayt al-mal, calendar (any two).
3. Prevent dispute over readings as Islam spread; unify provinces on standard copies.
4. Shura, accountability, treasury as trust, justice, verify rumours, avoid fitnah (any three).'),
(7, 'History: Islam in West Africa/Nigeria', '["7", "History: Islam in West Africa/Nigeria", "Trace spread, empires, Sokoto in outline", "Map/timeline work", "Map, chart"]'::jsonb, '- **Week 7 — West Africa:** Trans-Saharan trade, Ghana/Mali/Songhai in outline, scholars, Hausaland, Sokoto Caliphate outline, Islam and education.', 'TOPIC: Spread, empires, scholarship and Sokoto in outline

Meaning: Islam reached West Africa mainly through trans-Saharan trade, travelling scholars and peaceful contact, then shaped empires, cities, law and education centuries before colonial rule. Dates/names are outline — verify in approved textbook/map.

Spread in outline: Muslim merchants and scholars crossed Sahara from North Africa; local rulers and towns adopted Islam while many customs continued; Timbuktu, Gao, Kano, Katsina and other cities became trade/scholarship centres. **Ghana Empire** (Soninke) — trade contact, Muslim quarters/advisers in outline. **Mali Empire** — Mansa Musa''s pilgrimage and Timbuktu scholarship in outline (verify dates). **Songhai Empire** — Askia Muhammad, administration, scholars such as Ahmad Baba in outline. Hausaland: Islam in Kano/Katsina/Zaria, scholars, Maghili''s influence in outline; Borno/Kanem also early Muslim kingdom in outline. **Sokoto Caliphate**: Usman dan Fodio''s reform/jihad movement, scholarship, administration, women''s education (Nana Asma''u in outline), emirate system — teach causes/achievements factually, including debate over practices he opposed. Yorubaland: Islam spread through trade/scholars, mosques and education in towns in outline. Contributions: literacy/Ajami writing, law/courts, architecture, trade networks, calendar, moral/educational institutions. Colonial period and independence in outline only if textbook requires; avoid present-day political claims.

```text
ISLAM IN WEST AFRICA — ROUTE ORGANOGRAM (outline)
 North Africa
      | trans-Saharan trade + scholars
      v
 Ghana -> Mali (Timbuktu) -> Songhai (Gao)
      |
      +--> Kanem-Borno
      +--> Hausaland (Kano, Katsina) -> Sokoto
      +--> Yorubaland towns (trade, scholars)
 Verify names/dates/routes on approved map.
```

Summary: Islam spread in West Africa by trade and scholarship, flourished in Ghana/Mali/Songhai, Hausaland, Borno and Sokoto, and left deep educational, legal and literary heritage.

Practice:
1. State three means by which Islam spread in West Africa.
2. Outline Timbuktu''s importance.
3. State three contributions of Sokoto Caliphate in outline.
4. State four contributions of Islam to West African civilisation.

Answers:
1. Trade, scholars, rulers/cities, migration, education (any three).
2. Trade + scholarship, manuscripts, university mosques in outline.
3. Administration/emirates, scholarship, women''s education, law (any three).
4. Literacy/Ajami, law, architecture, trade, education, calendar (any four).'),
(8, 'Jihad: meaning and limits', '["8", "Jihad: meaning and limits", "Define jihad broadly; state limits on fighting", "Source-reference study", "Chart"]'::jsonb, '- **Week 8 — Jihad:** Linguistic/technical meaning, jihad an-nafs, by tongue/wealth, fighting only under strict conditions/limits, treaties, protection of non-combatants in outline.', 'TOPIC: Striving in Allah''s cause; strict limits on fighting

Meaning: **Jihad** literally means striving/struggle. In Islamic teaching it is striving in Allah''s cause to obey Him, reform oneself and society, and defend the community — far broader than fighting. Reducing jihad to violence is a misreading this week corrects from Qur''an/Hadith references in outline. Teach factually, without glorifying violence, per school policy.

Types in outline: (1) **Jihad an-nafs** — struggling against one''s own sins/desires, learning and acting on knowledge, patience in obedience. (2) **Jihad by tongue/pen** — speaking truth, teaching, enjoining good and forbidding evil with wisdom (16:125 outline). (3) **Jihad by wealth** — spending for Allah''s cause, supporting family/community/charity. (4) **Jihad by hand/action** — changing wrong within one''s lawful authority. (5) **Fighting (qital)** — only one form, permitted in Qur''anic teaching under strict conditions: defence against aggression/persecution, legitimate authority, just cause, and limits below (2:190, 22:39–40 outline — verify references/textbook).

Limits in outline: fight only those who fight you, do not transgress (2:190 paraphrase); no killing non-combatants — women, children, elderly, monks/worshippers as textbook presents; no mutilation, treachery or breaking treaties; honour agreements; incline to peace if enemy inclines (8:61 outline); prisoners treated humanely; Separate da''wah principle (not a fighting limit): no compulsion in religion (2:256). Individual vigilantism is not jihad; lawful authority and public order matter. Application for learners: jihad today is study, character, truthful speech, service, lawful civic responsibility — never violence against neighbours.

```text
JIHAD — BREADTH ORGANOGRAM
              J I H A D (striving)
   +----------+-----------+----------+
   |          |           |          |
 Nafs:      Tongue/pen:  Wealth:    Defence:
 self-      truth,       spending   only under
 reform     teaching     for good   strict limits
 Limits: no transgression, protect non-combatants,
 keep treaties, incline to peace (outline refs).
```

Summary: Jihad is striving in Allah''s cause — self-reform, truth, spending, service, and, only under strict lawful conditions, defence with firm limits protecting non-combatants and treaties.

Practice:
1. Define jihad in its full meaning.
2. State four types of jihad in outline.
3. State five limits on fighting in outline.
4. Apply jihad to a student''s life today.

Answers:
1. Striving in Allah''s cause: self, society, defence under limits.
2. Nafs, tongue/pen, wealth, lawful defence (any four).
3. Defence only, legitimate authority, no transgression, protect non-combatants, keep treaties, incline to peace (any five).
4. Study, character, truthful speech, service, charity, lawful responsibility.'),
(9, 'Leadership, amanah and social justice', '["9", "Leadership, amanah and social justice", "Apply amanah/shura/adl to school/community", "Scenario discussion", "Chart"]'::jsonb, '- **Week 9 — Amanah:** Trust, shura, ''adl (justice), accountability, corruption prohibition, youth leadership application.', 'TOPIC: Trust, consultation, justice and accountability

Meaning: **Amanah** is trust — every responsibility (office, money, secret, duty) held for Allah and people. **Shura** is consultation in affairs (42:38, 3:159 outline). **''Adl** is justice — giving each their right without favour. Together they form Islamic leadership ethics, linking Khulafa lessons (Week 6) to school and community life.

Principles: (1) leadership is service and accountability, not privilege; rulers/officials answer to Allah and people. (2) **Shura**: consult those affected/knowledgeable before decisions; leader decides after hearing, then trust in Allah. (3) **Justice**: equal treatment, no bribery (rishwah), no nepotism over merit, witnesses truthful even against self/kin (4:135 outline). (4) **Amanah in wealth**: public funds are trust; corruption (fasad) prohibited; audit and transparency. (5) **Rights**: workers paid fairly/promptly in outline, minorities/neighbours protected, environment as trust. (6) **Obedience limits**: obey legitimate authority in good; no obedience in sin — stated respectfully per textbook.

Application: class/school offices, prefects, group funds, examination honesty, social-media leadership (verify, no mockery — Al-Hujurat), community service. Youth leadership exercise: propose a school project with shura, budget amanah, justice in roles, audit report.

```text
LEADERSHIP ETHICS — ORGANOGRAM
            AMANAH (trust)
           /              \
      SHURA                ''ADL
   consult before       justice without
   deciding             favour/bribery
           \              /
        ACCOUNTABILITY
     to Allah and to people
 Public funds = trust. Corruption prohibited.
```

Summary: Islamic leadership is amanah exercised through shura and ''adl, accountable to Allah and people, rejecting bribery, nepotism and corruption.

Practice:
1. Define amanah, shura and ''adl.
2. State Qur''anic references in outline for shura and justice.
3. State four qualities of a Muslim leader.
4. Apply amanah to handling class funds.

Answers:
1. Trust; consultation; justice.
2. Shura 42:38/3:159; justice 4:135 (outline, verify).
3. Honest, just, consultative, competent, accountable, humble (any four).
4. Record, spend as agreed, receipts, report/audit, no personal use.'),
(10, 'Revision and mock', '["10", "Revision and mock", "Answer WAEC-style questions Weeks 1–9", "Timed mock", "Practice paper"]'::jsonb, '- **Week 10 — Mock:** Mixed objective/essay practice with answers.', 'TOPIC: Whole-term integration — no new topic

Revision map — expand each line from memory before looking back:
| Week | Must be able to do unaided |
|---|---|
| 1 | Al-Hujurat themes 49:6, 9–13; application |
| 2 | Isnad/matn; sahih/hasan/da''if; selected themes |
| 3 | Tawhid categories; shirk akbar/asghar, riya'' |
| 4 | Mirath order, heirs, simple shares |
| 5 | Waqf conditions, benefits, administration |
| 6 | Four caliphs (RA), achievements, lessons |
| 7 | West African spread, empires, Sokoto outline |
| 8 | Jihad breadth and limits |
| 9 | Amanah/shura/''adl application |

Timed term mock (original questions, WAEC style; confirm real paper structure from current syllabus). 90 minutes, 60 marks: answer all four, 15 marks each.
**Q1.** (a) Explain the teaching of Surah Al-Hujurat 49:6. (b) State three prohibitions in 49:11–12. (c) Apply 49:13 to school life.
**Q2.** (a) Distinguish isnad from matn. (b) Explain tawhid al-uluhiyyah. (c) Distinguish shirk akbar from shirk asghar (riya'').
**Q3.** (a) State the order of payments before mirath shares. (b) Estate after debts/wasiyyah ₦240,000, heirs wife/son/daughter: calculate shares in outline. (c) Define waqf and state two benefits.
**Q4.** (a) Outline two achievements each of Umar (RA) and Uthman (RA). (b) Define jihad in full and state three limits on fighting. (c) Explain amanah and shura in leadership.

Mock answers:
**Q1.** (a) Verify news before acting/forwarding. (b) Mockery, defamation/nicknames, suspicion, spying, backbiting (any three). (c) Honour by taqwa/character, not tribe/wealth; mutual knowledge.
**Q2.** (a) Chain vs text. (b) Allah alone worshipped. (c) Major association vs minor association (shirk asghar): riya'' — showing off corrupts intention.
**Q3.** (a) Funeral, debts, wasiyyah, shares. (b) Wife 1/8 ₦30,000; son ₦140,000; daughter ₦70,000 (outline). (c) Permanent dedication, principal preserved; education/water/worship continuity (any two).
**Q4.** (a) Umar: diwan, judges, treasury, provinces. Uthman: mushaf copies, expansion/works. (b) Striving broadly; defence, authority, no transgression, protect non-combatants, treaties/peace (any three limits). (c) Trust accountable; consult before deciding.

Examination technique: (1) Define Arabic term first. (2) Evidence by surah/verse or hadith source reference in outline — never invent wording. (3) Explain, then apply. (4) Fiqh calculations: show order, shares, total check. (5) History: order, achievement, lesson. (6) Attempt every question.

End of SS2 Second Term Islamic Studies source. Teacher verification flags are at the head of this file; re-check pacing, references and ceilings against approved curriculum/textbook before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'financial-accounting', 'Financial Accounting', 'business', 12, true, '["Week", "Topic", "Key content", "WAEC/NECO foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing; do not label this \"the NERDC scheme\" until seen. Some schemes place branch accounts, consignments, joint ventures, hire purchase or bills of exchange in SS2 Second Term instead of departmental/company work — move whole weeks to match, and use displaced weeks as WAEC foundation. Company final accounts are placed here in outline-plus-worked-example form because WAEC examines them heavily in SS3; if the state ceiling defers companies to SS3, teach Week 9 as foundation and examine Weeks 1–8.\n2. **Terminology:** WAEC/NECO papers still use trading account, profit and loss account, appropriation account and balance sheet, and stock/debtors/creditors; modern texts may say income statement, statement of financial position, inventory, receivables and payables. Both sets are given so students recognise either. Nigerian company law references are to the Companies and Allied Matters Act 2020 (CAMA 2020) in outline only — teach the accounting, not the statute, and verify section references before printing. Note CAMA 2020 abolished \"authorised share capital\" (it now speaks of minimum and issued share capital), which older texts still use.\n3. **Money figures are teaching figures**, chosen round for SS2 arithmetic. They are not prices, interest rates, tax rates or fees and must not be quoted as current. The 5% interest on capital, 10% debenture rate and tax figures below are exam-style assumptions stated in each question.\n4. **Partnership law ceiling:** the Partnership Act default rules are taught only where they change the figures (no salary, no interest on capital, equal profit sharing, 5% interest on partner loans where the deed is silent — check the deed/scheme wording in use). Dissolution is taught to the realisation-account level; piecemeal distribution and the rule in Garner v Murray are SS3 extension, flagged where they arise.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: it is revision with a timed mock in WAEC style, full answers and examination technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Control accounts', '["1", "Control accounts", "Sales ledger and purchases ledger control accounts, contra entries, reconciliation with list of balances", "Control account preparation; locating errors"]'::jsonb, '- **Week 1 — Control accounts:** Purpose (check, error location, fraud deterrence, quick totals); sources of entries (day-book totals, cash book totals); sales ledger control (total debtors) and purchases ledger control (total creditors) in full ruled form; contra/set-off entries; bad debts, discounts, returns, dishonoured cheques; agreeing the control balance with the schedule/list of personal balances and investigating differences.', 'TOPIC: Sales ledger control account and purchases ledger control account

Meaning: A **control account** (total account) is an account in the general (nominal) ledger that summarises, in total, all the entries made in a subsidiary ledger. The **sales ledger control account** (total debtors account) summarises the personal accounts of all credit customers; the **purchases ledger control account** (total creditors account) summarises all credit suppliers. If the books are correct, the control account balance equals the total of the list (schedule) of personal balances extracted from the subsidiary ledger.

Why businesses keep them — the four WAEC points:
1. **Check on accuracy:** agreement between control balance and list of balances proves the personal accounts were posted correctly in total.
2. **Location of errors:** disagreement narrows the search to one ledger.
3. **Fraud deterrence:** a clerk who keeps the sales ledger cannot easily conceal a theft if another person keeps the control account from day-book and cash-book totals.
4. **Quick information:** total debtors and total creditors are available for final accounts without extracting every personal balance.

Sources of entries: credit sales and returns inwards totals from the day books; cash/cheques received, discounts, and payments from the cash book; bad debts and contra entries from the general journal. A **contra entry (set-off)** arises when the same person is both a debtor and a creditor: the smaller balance is set against the larger — debit purchases ledger control, credit sales ledger control.

Worked example — Chiamaka Fabrics Ltd, year ended 31 Dec (₦''000):
Sales ledger: opening debtors 180; credit sales 940; returns inwards 25; cash and cheques received from debtors 860; discount allowed 20; bad debts written off 15; contra with purchases ledger 10.

| Sales Ledger Control Account — Dr | ₦''000 | Sales Ledger Control Account — Cr | ₦''000 |
|---|---:|---|---:|
| Balance b/d (opening debtors) | 180 | Returns inwards | 25 |
| Credit sales | 940 | Cash/cheques received | 860 |
| | | Discount allowed | 20 |
| | | Bad debts written off | 15 |
| | | Contra (purchases ledger) | 10 |
| | | Balance c/d (closing debtors) | 190 |
| **Total** | **1,120** | **Total** | **1,120** |
| Balance b/d | 190 | | |

Check aloud: 180 + 940 = 1,120; deductions 25 + 860 + 20 + 15 + 10 = 930; closing debtors 1,120 − 930 = **₦190,000**, which must agree with the list of individual debtor balances.

Purchases ledger: opening creditors 140; credit purchases 720; returns outwards 18; paid to creditors 650; discount received 12; contra 10.

| Purchases Ledger Control Account — Dr | ₦''000 | Purchases Ledger Control Account — Cr | ₦''000 |
|---|---:|---|---:|
| Returns outwards | 18 | Balance b/d (opening creditors) | 140 |
| Cash/cheques paid | 650 | Credit purchases | 720 |
| Discount received | 12 | | |
| Contra (sales ledger) | 10 | | |
| Balance c/d (closing creditors) | 170 | | |
| **Total** | **860** | **Total** | **860** |
| | | Balance b/d | 170 |

Check: 140 + 720 = 860; deductions 18 + 650 + 12 + 10 = 690; closing creditors 860 − 690 = **₦170,000**. Note the mirror image: debtors are a debit balance (asset), creditors a credit balance (liability); every entry that increases debtors debits the sales control, every entry that reduces them credits it.

When the control balance and the list disagree, the error is in one of four places: an entry in a personal account not in the control (or the reverse), a wrong total carried from a day book, an arithmetical slip in the list itself, or an error inside the control account itself (wrong cast, entry on the wrong side, transposed figure) — the commonest WAEC answer. Dishonoured cheques reverse a receipt: debit sales ledger control (the debtor owes again), credit bank. Interest charged to overdue debtors debits the control; a provision for doubtful debts does **not** enter the control account at all — it is not a personal-account entry. That last point is a favourite WAEC trap.

Worked reconciliation: suppose the list of debtor balances totals ₦191,400 against the control balance of ₦190,000 above — a difference of ₦1,400. Investigation finds a credit note of ₦1,400 for goods returned, entered in the returns inwards book and therefore in the control account, but omitted from the customer''s personal account. Correcting the personal account (credit the customer ₦1,400) reduces the list to ₦190,000 and the two agree. Rule: correct whichever record is wrong; never force agreement with a suspense entry in a control account.

Summary: Control accounts summarise subsidiary ledgers in the general ledger, prove posting accuracy, locate errors and deter fraud. Sales control closing balance = total debtors; purchases control closing balance = total creditors. Contra entries appear in both. Provisions never enter control accounts.

Practice:
1. State four advantages of control accounts.
2. Opening debtors ₦120,000; credit sales ₦680,000; returns inwards ₦15,000; receipts from debtors ₦590,000; discount allowed ₦10,000; bad debts ₦5,000. Prepare the sales ledger control account and state closing debtors.
3. Explain how a dishonoured cheque from a debtor is entered in the control account, and why a provision for doubtful debts is excluded.

Answers:
1. Accuracy check; error location; fraud deterrence; quick totals for final accounts.
2. Debit side 120 + 680 = 800; credit deductions 15 + 590 + 10 + 5 = 620; **closing debtors ₦180,000**; account totals ₦800,000 each side.
3. Debit sales ledger control (debt revived), credit bank. A provision is an estimate against the total, not an entry in any personal account, so it cannot appear in an account that summarises personal accounts.'),
(2, 'Incomplete records I', '["2", "Incomplete records I", "Statement of affairs, capital comparison, mark-up and margin, finding credit sales/purchases from total debtors/creditors accounts", "Profit from incomplete records"]'::jsonb, '- **Week 2 — Incomplete records I:** Why records are incomplete (single entry, fire/theft, carelessness); statement of affairs at start and end; capital comparison method for profit; drawings and additional capital adjustments; mark-up versus margin and converting between them; total debtors and total creditors accounts to find credit sales and credit purchases.', 'TOPIC: Statement of affairs, capital comparison, mark-up and margin

Meaning: Records are **incomplete** when double entry has not been fully kept — a sole trader keeping single entry (only cash book and personal accounts), or books destroyed by fire, flood or theft. The accountant reconstructs profit and final accounts from fragments: bank statements, invoices, stock counts and opening/closing lists of assets and liabilities.

A **statement of affairs** is a list of assets and liabilities at a date; assets minus liabilities equals **capital** at that date. It looks like a balance sheet but is built from enquiry, not from ledger balances. The **capital comparison method** then finds profit:

> Profit = Closing capital + Drawings − Additional capital introduced − Opening capital

Worked example — Musa Provisions, year ended 31 Dec (₦''000):
Opening position 1 Jan: cash 20, bank 60, stock 90, debtors 70, furniture 40, delivery van 160; creditors 55, loan 100.
Closing position 31 Dec: cash 15, bank 85, stock 110, debtors 95, furniture 36, van 140; creditors 65, loan 80. During the year Musa withdrew drawings of 60 and introduced additional capital of 20.

| Statement of Affairs | 1 Jan ₦''000 | 31 Dec ₦''000 |
|---|---:|---:|
| Cash | 20 | 15 |
| Bank | 60 | 85 |
| Stock | 90 | 110 |
| Debtors | 70 | 95 |
| Furniture | 40 | 36 |
| Delivery van | 160 | 140 |
| Total assets | 440 | 481 |
| Less: Creditors | (55) | (65) |
| Less: Loan | (100) | (80) |
| **Capital** | **285** | **336** |

Profit = 336 + 60 − 20 − 285 = **₦91,000**. Read the formula in words: capital grew by 51 (336 − 285) even though Musa took out 60; he put in 20 of that himself, so the business itself earned 51 + 60 − 20 = 91. Drawings are added back because they reduced capital without being a business expense; additional capital is deducted because it increased capital without being profit.

**Mark-up and margin** — the two percentages WAEC loves to confuse. **Mark-up** is gross profit as a percentage of **cost**; **margin** is gross profit as a percentage of **selling price**. If goods costing ₦400,000 earn a mark-up of 25%, gross profit is ₦100,000 and sales are ₦500,000; the margin is 100/500 = 20%. Conversion: margin % = 100 × mark-up ÷ (100 + mark-up); mark-up % = 100 × margin ÷ (100 − margin). A 25% mark-up is a 20% margin; a 20% margin is a 25% mark-up. In incomplete records, a known mark-up/margin lets you find sales from cost (or cost from sales) when one is missing — e.g. cost of goods sold ₦520,000 at a margin of 30.67% is not a round exam figure, so examiners give the percentage and one figure and expect the other.

**Finding credit sales and credit purchases** uses total debtors and total creditors accounts — the Week 1 control accounts worked backwards, with the unknown as the balancing figure. Musa''s fragments: receipts from debtors 520, discount allowed 15, bad debts 10, returns inwards 20; debtors rose from 70 to 95.

| Total Debtors Account — Dr | ₦''000 | Total Debtors Account — Cr | ₦''000 |
|---|---:|---|---:|
| Balance b/d | 70 | Cash/cheques received | 520 |
| Credit sales (balancing figure) | 590 | Discount allowed | 15 |
| | | Bad debts | 10 |
| | | Returns inwards | 20 |
| | | Balance c/d | 95 |
| **Total** | **660** | **Total** | **660** |

Credit sales = 660 − 70 = **₦590,000**. Similarly, payments to creditors 430, discount received 10, returns outwards 12, creditors 55 → 65:

| Total Creditors Account — Dr | ₦''000 | Total Creditors Account — Cr | ₦''000 |
|---|---:|---|---:|
| Cash/cheques paid | 430 | Balance b/d | 55 |
| Discount received | 10 | Credit purchases (balancing figure) | 462 |
| Returns outwards | 12 | | |
| Balance c/d | 65 | | |
| **Total** | **517** | **Total** | **517** |

Credit purchases = 517 − 55 = **₦462,000**. The rule: put every known figure on its correct side, put the closing balance on its correct side, and the unknown is whatever makes the account balance.

Summary: Statement of affairs gives capital at a date; capital comparison gives profit after adjusting for drawings and additional capital. Mark-up is on cost, margin on selling price. Total debtors/creditors accounts find missing credit sales/purchases as balancing figures.

Practice:
1. Opening capital ₦260,000; closing capital ₦300,000; drawings ₦40,000; additional capital ₦10,000. Calculate profit.
2. Goods are sold at a mark-up of 50% on cost. Cost of goods sold is ₦600,000. Find gross profit, sales and the margin.
3. Debtors: opening ₦45,000, closing ₦60,000, receipts ₦380,000, discount allowed ₦8,000, returns inwards ₦7,000. Find credit sales.

Answers:
1. 300 + 40 − 10 − 260 = **₦70,000**.
2. Gross profit ₦300,000; sales ₦900,000; margin 300/900 = **33⅓%**.
3. Credit side known: 380 + 8 + 7 + 60 = 455; less opening 45; **credit sales ₦410,000**.'),
(3, 'Incomplete records II', '["3", "Incomplete records II", "Full final accounts reconstructed from incomplete records; cash/bank summaries", "Trading, P&L and balance sheet from fragments"]'::jsonb, '- **Week 3 — Incomplete records II:** Assembling trading account, profit and loss account and balance sheet from the Week 2 fragments; cash and bank summary accounts; proving the reconstructed balance sheet balances and that net profit agrees with the capital comparison.', 'TOPIC: Reconstructing full final accounts

This week assembles Musa Provisions'' trading account, profit and loss account and balance sheet from the Week 2 fragments — the standard WAEC incomplete-records question. Extra fragments: cash sales 180; cash purchases 90; expenses paid — wages 52, rent 36, insurance 12. Depreciation is the fall in book values already visible in the statements of affairs: furniture 40 → 36 (₦4,000), van 160 → 140 (₦20,000), total ₦24,000 (assuming no purchases or disposals of fixed assets — state that assumption).

Step 1 — sales and purchases totals. Total sales = cash 180 + credit 590 = 770, less returns inwards 20 = **750**. Total purchases = cash 90 + credit 462 = 552, less returns outwards 12 = **540**.

Step 2 — trading account (₦''000):

| Trading Account — Dr | ₦''000 | Trading Account — Cr | ₦''000 |
|---|---:|---|---:|
| Opening stock | 90 | Sales (770 − returns 20) | 750 |
| Purchases (552 − returns 12) | 540 | Closing stock | 110 |
| Gross profit c/d | 230 | | |
| **Total** | **860** | **Total** | **860** |

Cost of goods sold = 90 + 540 − 110 = 520; gross profit = 750 − 520 = **₦230,000** (margin 230/750 ≈ 30.7%; mark-up 230/520 ≈ 44.2% — not round, because this example is built to reconcile exactly rather than to a set percentage; in the exam the percentage is given and one figure derived).

Step 3 — profit and loss account (₦''000). Discount allowed 15 and bad debts 10 come from the total debtors account; discount received 10 from total creditors.

| Profit and Loss Account — Dr | ₦''000 | Profit and Loss Account — Cr | ₦''000 |
|---|---:|---|---:|
| Wages | 52 | Gross profit b/d | 230 |
| Rent | 36 | Discount received | 10 |
| Insurance | 12 | | |
| Discount allowed | 15 | | |
| Bad debts | 10 | | |
| Depreciation (4 + 20) | 24 | | |
| Net profit | 91 | | |
| **Total** | **240** | **Total** | **240** |

Net profit **₦91,000** — exactly the Week 2 capital-comparison profit. That agreement is the proof the reconstruction is right; in WAEC, if the two profits disagree, a fragment has been missed or double-counted. Expenses total 52 + 36 + 12 + 15 + 10 + 24 = 149; 230 + 10 − 149 = 91.

Step 4 — balance sheet at 31 Dec (₦''000), with the capital account proved:

| Capital Account — Dr | ₦''000 | Capital Account — Cr | ₦''000 |
|---|---:|---|---:|
| Drawings | 60 | Balance b/d | 285 |
| Balance c/d | 336 | Additional capital (bank) | 20 |
| | | Net profit | 91 |
| **Total** | **396** | **Total** | **396** |
| | | Balance b/d | 336 |

| Balance Sheet at 31 Dec | ₦''000 | ₦''000 |
|---|---:|---:|
| Fixed assets: Furniture 36 + Van 140 | | 176 |
| Current assets: Stock 110 + Debtors 95 + Bank 85 + Cash 15 | 305 | |
| Less current liabilities: Creditors | (65) | |
| Working capital | | 240 |
| | | **416** |
| Capital | 336 | |
| Long-term liability: Loan | 80 | |
| | | **416** |

Assets 176 + 305 = 481 = capital 336 + loan 80 + creditors 65. The balance sheet balances, and every figure in it came from a fragment — that is the whole skill.

**Cash/bank summary accounts** are the third reconstruction tool: when cash sales or drawings are unknown, a summarised cash and bank account (opening balance + all receipts − all payments = closing balance) yields the missing figure as the balancing item, exactly as total debtors yielded credit sales. Lay out every known receipt and payment; the unknown — often cash sales or drawings — balances the account. Never invent a figure: if two unknowns sit in the same account, one must come from mark-up/margin or another account first.

Summary: Reconstruct in order — total debtors/creditors for credit figures, cash summary for cash figures, mark-up/margin for sales or cost — then trading account, P&L, balance sheet. Net profit must agree with the capital comparison; the balance sheet must balance. State assumptions (no fixed-asset purchases/disposals) in the answer.

Practice:
1. Why must the P&L net profit agree with the capital-comparison profit?
2. A trader''s cash summary: opening cash ₦10,000, closing cash ₦14,000, receipts from debtors ₦150,000, cash purchases ₦60,000, expenses ₦45,000, drawings ₦30,000, cash paid into bank ₦50,000. Find cash sales.
3. State two assumptions you would declare when reconstructing final accounts from incomplete records.

Answers:
1. Both measure the same year''s profit — one from income and expenses, one from the change in net assets; disagreement means a missing or double-counted fragment.
2. Receipts needed: payments 60 + 45 + 30 + 50 = 185, plus closing 14 = 199; known receipts 10 + 150 = 160; cash sales = 199 − 160 = **₦39,000**. Always test whether a balancing figure is sensible (positive, plausible) before writing it down — a negative figure means a fragment is wrong.
3. E.g. no fixed assets bought or sold during the year (falls in value are depreciation); all drawings/additional capital are known; stock figures are at cost.'),
(4, 'Partnership I: formation and appropriation', '["4", "Partnership I: formation and appropriation", "Partnership deed, profit and loss appropriation account, fixed/fluctuating capital, current accounts", "Appropriation account; current accounts"]'::jsonb, '- **Week 4 — Partnership I:** Meaning and features; partnership deed contents; default rules when the deed is silent; profit and loss appropriation account (interest on capital, partners'' salaries, interest on drawings, residual profit share); fixed capital with current accounts versus fluctuating capital; balance sheet extract.', 'TOPIC: Partnership deed, appropriation account, capital and current accounts

Meaning: A **partnership** is the relationship between persons carrying on a business in common with a view of profit (CAMA 2020 s.19(1) fixes two to twenty partners, exempting partnerships practising law or accountancy and co-operatives; CAMA 2020 also created the limited liability partnership, with no maximum, and the limited partnership, maximum twenty — outline only, verify before printing). Partners share profits, are jointly liable for the firm''s debts (unlimited liability), and each is an agent of the firm. A **partnership deed** (agreement) records: capital contributed, profit-sharing ratio, interest on capital, partners'' salaries/commission, interest on drawings, interest on partner loans, drawings limits, and what happens on admission, retirement or death.

Where the deed is silent, the default rules apply — memorise them, WAEC tests them directly: profits and losses shared **equally**; **no** interest on capital; **no** salary for a partner; **no** interest on drawings; interest on a partner''s **loan** to the firm at **5%** per annum; every partner may take part in management. Any deed provision overrides the default.

The **profit and loss appropriation account** starts where the P&L account ends: it appropriates (divides) net profit among the partners according to the deed. Interest on capital and partners'' salaries are **appropriations of profit, not expenses** — they are debited in the appropriation account, never in the P&L account. Interest on drawings is income of the firm, credited in the appropriation account. What remains — **residual profit** — is shared in the profit-sharing ratio.

Worked example — Ada and Bello, deed: capitals Ada ₦600,000, Bello ₦400,000 (fixed); interest on capital 5%; Ada''s salary ₦60,000; interest on drawings Ada ₦8,000, Bello ₦4,000; residual profit shared 3:2. Net profit for the year ₦488,000 (₦''000 below).

| Profit and Loss Appropriation Account (Dr) | ₦''000 | Profit and Loss Appropriation Account (Cr) | ₦''000 |
|---|---:|---|---:|
| Interest on capital: Ada 30, Bello 20 | 50 | Net profit b/d | 488 |
| Salary: Ada | 60 | Interest on drawings: Ada 8, Bello 4 | 12 |
| Residual profit: Ada (3/5 × 390) 234, Bello (2/5 × 390) 156 | 390 | | |
| **Total** | **500** | **Total** | **500** |

Residual profit = 488 + 12 − 50 − 60 = 390; Ada 234, Bello 156. With **fixed capital accounts**, all appropriations and drawings pass through **current accounts**, so capital stays at the deed figure. Current account opening balances: Ada Cr 25, Bello Cr 10; drawings during the year Ada 180, Bello 120.

| Ada Current Account — Dr | ₦''000 | Ada Current Account — Cr | ₦''000 |
|---|---:|---|---:|
| Drawings | 180 | Balance b/d | 25 |
| Interest on drawings | 8 | Interest on capital | 30 |
| Balance c/d | 161 | Salary | 60 |
| | | Share of residual profit | 234 |
| **Total** | **349** | **Total** | **349** |
| | | Balance b/d | 161 |

| Bello Current Account — Dr | ₦''000 | Bello Current Account — Cr | ₦''000 |
|---|---:|---|---:|
| Drawings | 120 | Balance b/d | 10 |
| Interest on drawings | 4 | Interest on capital | 20 |
| Balance c/d | 62 | Share of residual profit | 156 |
| **Total** | **186** | **Total** | **186** |
| | | Balance b/d | 62 |

Balance sheet extract: fixed capitals 600 + 400 = 1,000; current accounts 161 + 62 = 223; total partners'' funds **₦1,223,000**, represented by the firm''s net assets. A **debit** balance on a current account means the partner has overdrawn — it is shown as a deduction from capital (or as an asset, amount owing by the partner). Under **fluctuating capital** there are no current accounts: every item passes through the capital account itself, whose balance changes each year. WAEC questions state which system to use; if silent, fixed capital with current accounts is the safer presentation when interest/salary/drawings all appear.

Guaranteed minimum profit share (a partner guaranteed at least ₦X, deficiency borne by others in an agreed ratio) and commission on net profit after charging the commission itself (commission = rate ÷ (100 + rate) × profit before commission) are standard WAEC variations — set them as class drills from this example''s figures.

Summary: The deed governs; defaults apply only where it is silent. Appropriation account divides net profit: interest on capital and salaries are appropriations, interest on drawings is a credit, residual profit follows the ratio. Fixed capital keeps deed capitals intact and routes everything else through current accounts.

Practice:
1. State four default rules that apply when there is no partnership deed.
2. Two partners share residual profit 3:2. Net profit ₦310,000; interest on capital total ₦40,000; one partner''s salary ₦60,000; interest on drawings total ₦10,000. Calculate residual profit and each share.
3. Distinguish fixed from fluctuating capital accounts.

Answers:
1. Equal profit sharing; no interest on capital; no partner salary; no interest on drawings (5% on partner loans).
2. Residual = 310 + 10 − 40 − 60 = **₦220,000**; shared 3:2 = **₦132,000 and ₦88,000**.
3. Fixed: capital unchanged, appropriations/drawings in current accounts. Fluctuating: all items in the capital account, balance changes yearly.'),
(5, 'Partnership II: admission of a partner', '["5", "Partnership II: admission of a partner", "Goodwill (premium and revaluation methods), revaluation account, new profit-sharing ratio", "Admission adjustments that balance"]'::jsonb, '- **Week 5 — Partnership II (admission):** Reasons for admission; new profit-sharing ratio and sacrificing ratio; goodwill — meaning, premium method and revaluation (goodwill raised and written off) method; revaluation account for asset/liability changes; capital accounts after admission; proving total capital equals net assets.', 'TOPIC: Goodwill, revaluation account, new profit-sharing ratio

A new partner is admitted to bring capital, skill or connections. Three adjustments dominate WAEC questions: the **new profit-sharing ratio**, **goodwill**, and **revaluation** of assets and liabilities so the incoming partner neither gains from past appreciation nor suffers past losses.

**Goodwill** is the value of a firm''s reputation, customer connection and earning capacity above the value of its net assets — the amount a buyer pays over and above net assets for the right to future profits. An incoming partner who will share future profits must compensate the old partners for the share of goodwill he acquires. Two treatments:
- **Premium method:** the new partner pays his share of goodwill in cash, credited to old partners in their **sacrificing ratio** (old share − new share). Goodwill does not appear in the books.
- **Revaluation method:** goodwill is raised as an asset (debit Goodwill, credit old partners in old ratio), then written off against all partners including the new one in the new ratio — same effect on the partners'' capitals as the premium method (the premium method additionally brings the premium in cash, so total capital differs), goodwill account closed. If goodwill is left in the books, it stands as an asset; WAEC usually requires it written off.

Worked example — Amina and Bola share profits 3:2, capitals ₦500,000 and ₦300,000. They admit Chidi, who brings ₦200,000 cash capital for a **¼ share** of profits. Goodwill is valued at ₦160,000 and is not to remain in the books. On admission, land is revalued upward by ₦80,000, stock is written down ₦10,000, and a provision for doubtful debts of ₦5,000 is created (₦''000 below).

New ratio: Chidi takes ¼; the remaining ¾ is shared by Amina and Bola in their old 3:2 — Amina ¾ × 3/5 = 9/20, Bola ¾ × 2/5 = 6/20, Chidi 5/20. Sacrificing ratio: Amina 3/5 − 9/20 = 3/20, Bola 2/5 − 6/20 = 2/20 — i.e. 3:2, the old ratio, as always when the new partner''s share comes out of the old partners proportionally. Chidi''s share of goodwill = ¼ × 160 = 40, credited Amina 24, Bola 16 (3:2).

| Revaluation Account — Dr | ₦''000 | Revaluation Account — Cr | ₦''000 |
|---|---:|---|---:|
| Stock write-down | 10 | Land appreciation | 80 |
| Provision for doubtful debts | 5 | | |
| Profit on revaluation: Amina (3/5) 39, Bola (2/5) 26 | 65 | | |
| **Total** | **80** | **Total** | **80** |

Revaluation profit 80 − 10 − 5 = 65, shared in the **old** ratio (it arose before Chidi arrived). Capital accounts after admission:

| Capital Accounts | Amina ₦''000 | Bola ₦''000 | Chidi ₦''000 |
|---|---:|---:|---:|
| Balance b/d / cash introduced | 500 | 300 | 200 |
| Revaluation profit | 39 | 26 | — |
| Goodwill adjustment (net: raised 160 in old ratio, written off in new ratio 9:6:5) | 24 | 16 | (40) |
| **Balance c/d** | **563** | **342** | **160** |

Proof: total capital 563 + 342 + 160 = **1,065**. Net assets before admission 800 (500 + 300), plus Chidi''s cash 200, plus revaluation gain 65 = **1,065**. The proof must always be shown — it catches ratio errors instantly. Journal entries: Dr Cash 200 / Cr Chidi Capital 200; Dr Chidi Capital 40 / Cr Amina Capital 24, Cr Bola Capital 16 (goodwill); Dr Land 80 / Cr Revaluation 80; Dr Revaluation 15 / Cr Stock 10, Cr Provision 5; Dr Revaluation 65 / Cr Amina 39, Cr Bola 26.

If instead Chidi paid a ₦40,000 goodwill premium in cash on top of capital, the entry is Dr Cash 40 / Cr Amina 24, Cr Bola 16, and his capital stays at 200 while total capital becomes 1,105 against net assets 800 + 240 + 65 = 1,105 — same proof, different route. State which method the question requires.

Summary: Admission = new ratio + goodwill compensation in sacrificing ratio + revaluation in old ratio. Prove total capital equals net assets after every admission question.

Practice:
1. Define goodwill and state two factors that create it.
2. Old partners share 5:3. A new partner takes ⅕. Find the new ratio and sacrificing ratio.
3. In the worked example, what would Chidi''s capital be if goodwill were left in the books as an asset after being raised, with no write-off?

Answers:
1. Value of reputation/earning capacity above net assets; e.g. good location, loyal customers, skilled staff, favourable contracts.
2. Remaining ⅘ in 5:3 — first partner ⅘ × 5/8 = ½, second ⅘ × 3/8 = 3/10, new partner ⅕. New ratio 5:3:2. Sacrifices: 5/8 − ½ = ⅛ and 3/8 − 3/10 = 3/40 — ratio 5:3 (old ratio again).
3. Goodwill raised: Dr Goodwill 160, Cr Amina 96, Cr Bola 64 (old 3:2); Chidi''s capital untouched at **₦200,000**, total capital 500+96+39 + 300+64+26 + 200 = 1,225 against net assets 800 + 200 + 65 + goodwill 160 = 1,225.'),
(6, 'Partnership III: retirement, death and dissolution', '["6", "Partnership III: retirement, death and dissolution", "Amount due to outgoing partner, loan account, realisation account on dissolution", "Retirement and dissolution accounts"]'::jsonb, '- **Week 6 — Partnership III (retirement/dissolution):** Amount due to a retiring/deceased partner (capital, current account, goodwill share, revaluation share); settlement by cash and loan account; gaining ratio; dissolution — realisation account, sale of assets, payment of creditors, distribution of remaining cash.', 'TOPIC: Amount due to an outgoing partner; realisation account

On **retirement or death**, the outgoing partner (or his estate) is entitled to: capital balance, current account balance, share of goodwill, share of revaluation profit/loss, and share of profit to the date of leaving — less drawings and any share of losses. Settlement is usually part cash, the balance transferred to a **loan account** repayable over time, often with interest. The remaining partners'' goodwill adjustment follows the **gaining ratio** (new share − old share).

Worked example — X, Y and Z share profits 2:2:1; capitals ₦400,000, ₦300,000, ₦200,000; Y''s current account credit balance ₦18,000. Y retires. Goodwill is valued at ₦150,000 (not to remain in the books); revaluation shows a net loss of ₦30,000. Y is paid ₦100,000 cash immediately, the balance to remain as a loan; ignore any profit share to the date of retirement (₦''000).

Y''s entitlement: capital 300 + current 18 + goodwill share (2/5 × 150 = 60) − revaluation loss share (2/5 × 30 = 12) = **366**. Cash paid 100; **loan account 266**. X and Z continue sharing in their old relative ratio 2:1, so their gaining ratio is 2:1 and Y''s goodwill of 60 is debited X 40, Z 20. Revaluation loss shares: X 2/5 × 30 = 12, Z 1/5 × 30 = 6.

| Capital Accounts | X ₦''000 | Y ₦''000 | Z ₦''000 |
|---|---:|---:|---:|
| Balance b/d | 400 | 300 | 200 |
| Current account transferred | — | 18 | — |
| Goodwill adjustment | (40) | 60 | (20) |
| Revaluation loss | (12) | (12) | (6) |
| Cash paid | — | (100) | — |
| Loan account transferred | — | (266) | — |
| **Balance c/d** | **348** | **—** | **174** |

Proof: X 348 + Z 174 + Y loan 266 = **788**. Net assets before: capitals 900 + Y current 18 = 918; less revaluation loss 30, less cash paid out 100 = **788**. On death the same computation is made for the deceased partner''s executors, adding profit share to date of death (often estimated from the previous year''s profit or by time apportionment — the question will state the basis).

**Dissolution** ends the firm: assets are sold, creditors paid, and remaining cash distributed. The **realisation account** collects book values of assets (debit), sale proceeds and creditor discounts (credit), dissolution expenses (debit); its balance — profit or loss on realisation — is shared in the profit-sharing ratio. Creditors and cash/bank stay out of the realisation account (cash is the medium, creditors are paid from it); a provision for doubtful debts is credited to realisation (it was a deduction from debtors now transferred gross).

Worked example — P and Q share 3:2, capitals ₦260,000 and ₦160,000. Assets (book value ₦500,000, including debtors gross; no opening cash) are sold for ₦430,000. Creditors of ₦80,000 accept ₦78,000 in full settlement. Dissolution expenses ₦12,000 (₦''000).

| Realisation Account — Dr | ₦''000 | Realisation Account — Cr | ₦''000 |
|---|---:|---|---:|
| Assets transferred (book value) | 500 | Discount received from creditors (80 − 78) | 2 |
| Dissolution expenses | 12 | Cash — sale proceeds | 430 |
| | | Loss on realisation: P (3/5) 48, Q (2/5) 32 | 80 |
| **Total** | **512** | **Total** | **512** |

Cash account: proceeds 430 − creditors 78 − expenses 12 = **340** available. P receives 260 − 48 = **212**; Q receives 160 − 32 = **128**; 212 + 128 = 340 — cash exactly exhausted, the dissolution proof. Note capitals plus creditors (260 + 160 + 80 = 500) equalled assets book value, as they must before dissolution begins. If a partner''s capital goes into debit after sharing a loss, he must contribute cash (or, if insolvent, the solvent partners bear his deficiency — Garner v Murray, SS3 extension, flag it and move on).

Summary: Outgoing partner''s entitlement = capital + current + goodwill share ± revaluation − drawings; settle by cash plus loan. Dissolution runs through realisation account; loss/profit shared in ratio; final cash distribution must exactly exhaust the cash account.

Practice:
1. List four items making up a retiring partner''s entitlement.
2. In the dissolution example, assets instead realise ₦470,000. Recalculate the loss and each partner''s receipt.
3. Why is the provision for doubtful debts credited to the realisation account?

Answers:
1. Capital, current account balance, goodwill share, revaluation share (plus profit to date, less drawings).
2. Loss = 500 + 12 − 470 − 2 = 40; P bears 24, Q 16. Cash = 470 − 78 − 12 = 380; P receives 236, Q 144; total 380.
3. Debtors are transferred to realisation at gross value; the provision, a credit balance against them, must follow to avoid overstating the loss.'),
(7, 'Manufacturing accounts', '["7", "Manufacturing accounts", "Prime cost, factory overheads, work-in-progress, cost of production, transfer to trading account", "Manufacturing account preparation"]'::jsonb, '- **Week 7 — Manufacturing accounts:** Direct materials consumed, direct wages, direct expenses, prime cost; factory overheads; opening/closing work-in-progress; cost of production transferred to trading account; finished goods stock; factory profit in outline (flagged extension).', 'TOPIC: Prime cost, factory overheads, cost of production

A manufacturer needs to know the **cost of production** of goods made, not merely bought. The manufacturing account builds that cost in three layers: **direct costs** (traceable to each unit — direct materials, direct wages, direct expenses) sum to **prime cost**; **factory overheads** (indirect production costs — indirect wages, factory rent, power, depreciation of plant, factory insurance) are added; opening and closing **work-in-progress** (partly finished goods) adjust for work started but not finished. The resulting cost of production transfers to the trading account as the equivalent of purchases.

Worked example — Sahel Plastics, year ended 31 Dec (₦''000): raw materials opening 80, purchases 420, carriage inwards on materials 20, closing raw materials 100; direct wages 180; direct expenses (royalties) 20; factory overheads — indirect wages 60, factory rent 40, power 35, depreciation of plant 45, factory insurance 15; work-in-progress opening 50, closing 70; finished goods opening 60, closing 85; sales 1,100; office/administration 120, selling and distribution 80, finance costs 10.

| Manufacturing Account (vertical format) | ₦''000 | ₦''000 |
|---|---:|---:|
| Opening raw materials | 80 | |
| Add purchases of raw materials | 420 | |
| Add carriage inwards | 20 | |
| | 520 | |
| Less closing raw materials | (100) | |
| **Direct materials consumed** | | 420 |
| Direct wages | | 180 |
| Direct expenses | | 20 |
| **Prime cost** | | **620** |
| Factory overheads: indirect wages 60 + factory rent 40 + power 35 + depreciation 45 + insurance 15 | | 195 |
| | | 815 |
| Add opening work-in-progress | | 50 |
| Less closing work-in-progress | | (70) |
| **Cost of production** (to trading account) | | **795** |

| Trading and Profit & Loss Account | ₦''000 | ₦''000 |
|---|---:|---:|
| Sales | | 1,100 |
| Opening finished goods | 60 | |
| Add cost of production | 795 | |
| Less closing finished goods | (85) | |
| Cost of goods sold (deduction from sales) | | (770) |
| **Gross profit** | | **330** |
| Administration | (120) | |
| Selling and distribution | (80) | |
| Finance costs | (10) | (210) |
| **Net profit** | | **120** |

Checks: materials consumed 80 + 420 + 20 − 100 = 420; prime cost 420 + 180 + 20 = 620; cost of production 620 + 195 + 50 − 70 = 795; COGS 60 + 795 − 85 = 770; gross profit 1,100 − 770 = 330; net profit 330 − 210 = 120. Classification traps WAEC sets: carriage **inwards** on materials is a direct cost, carriage **outwards** is a selling expense; factory rent/power/insurance go to manufacturing, office rent/insurance to P&L — apportion mixed figures on the basis stated (floor area is usual); wages of factory supervisors are indirect, machine operators direct; depreciation of delivery vans is distribution, of plant is factory overhead. **Factory profit** — transferring finished goods to trading at market value plus a percentage, with a provision for unrealised profit on closing stock — is an extension: mention it, examine it only if the scheme requires.

Summary: Manufacturing account = materials consumed + direct wages + direct expenses = prime cost; + factory overheads ± work-in-progress = cost of production, which enters trading account in place of purchases.

Practice:
1. Distinguish prime cost from cost of production.
2. Raw materials: opening ₦30,000, purchases ₦210,000, closing ₦40,000. Direct wages ₦90,000; factory overheads ₦55,000; WIP opening ₦15,000, closing ₦25,000. Calculate cost of production.
3. Classify: carriage outwards; factory supervisor''s salary; royalties per unit produced; office electricity.

Answers:
1. Prime cost is direct costs only; cost of production adds factory overheads and WIP adjustment.
2. Materials consumed 200,000; prime cost 290,000; + overheads 55,000 + WIP 15,000 − 25,000 = **₦335,000**.
3. Selling expense (P&L); factory overhead (indirect wages); direct expense; administration (P&L).'),
(8, 'Departmental accounts', '["8", "Departmental accounts", "Departmental trading and P&L, apportionment bases for common expenses", "Departmental profit; apportionment"]'::jsonb, '- **Week 8 — Departmental accounts:** Purpose; departmental trading account columns; direct versus common expenses; apportionment bases (floor area, sales value, stock value, number of employees, asset value); departmental net profit and overall profit; inter-departmental transfers in outline.', 'TOPIC: Departmental trading and profit & loss accounts; apportionment

A business with distinct departments (a store with provisions, textiles and electronics sections) prepares **departmental accounts** to see each department''s profit, judge managers, and decide whether a department should expand, shrink or close. Direct items (sales, purchases, stocks, departmental wages) are charged to their department. **Common expenses** are apportioned on the fairest basis:

| Common expense | Usual apportionment basis |
|---|---|
| Rent, rates, lighting, heating, building insurance | Floor area occupied |
| Advertising, salesmen''s commission, carriage outwards, discount allowed | Sales value |
| Insurance of stock, stock-related costs | Value of stock |
| Canteen, welfare, supervision | Number of employees |
| Depreciation, insurance of equipment | Value of assets in each department |
| Manager''s salary | Time spent (stated ratio) |

Worked example — City Stores, Departments A and B (₦''000): sales A 600, B 400; purchases A 340, B 230; opening stock A 70, B 50; closing stock A 90, B 60; direct wages A 60, B 40. Common expenses: rent 90 (floor area A:B = 2:1), advertising 50 (sales 3:2), insurance 30 (equal), manager''s salary 60 (A 35, B 25 as stated). General expenses not apportioned (interest on loan) 10.

| Departmental Trading Account | A ₦''000 | B ₦''000 | Total ₦''000 |
|---|---:|---:|---:|
| Sales | 600 | 400 | 1,000 |
| Opening stock | 70 | 50 | 120 |
| Purchases | 340 | 230 | 570 |
| Direct wages | 60 | 40 | 100 |
| Less closing stock | (90) | (60) | (150) |
| Cost of goods sold | (380) | (260) | (640) |
| **Gross profit** | **220** | **140** | **360** |

| Departmental Profit & Loss | A ₦''000 | B ₦''000 | Total ₦''000 |
|---|---:|---:|---:|
| Gross profit | 220 | 140 | 360 |
| Rent (2:1) | (60) | (30) | (90) |
| Advertising (3:2) | (30) | (20) | (50) |
| Insurance (equal) | (15) | (15) | (30) |
| Manager''s salary | (35) | (25) | (60) |
| **Departmental net profit** | **80** | **50** | **130** |
| Less general expenses (interest) | | | (10) |
| **Overall net profit** | | | **120** |

Checks: A COGS 70 + 340 + 60 − 90 = 380, GP 220; B COGS 50 + 230 + 40 − 60 = 260, GP 140. Gross margins: A 220/600 = 36.7%, B 140/400 = 35% — close; net margins A 13.3%, B 12.5%. Interpretation point for WAEC theory: a department showing a loss after apportionment may still contribute to common costs, so closing it could reduce overall profit — decisions use contribution (gross profit less direct expenses), not fully-apportioned profit alone. **Inter-departmental transfers** (goods moved from A to B at cost or at selling price) are credited to the supplying department and debited to the receiving one; if at selling price, unrealised profit in closing stock must be provided for — extension, flag it.

Summary: Departmental accounts split direct items by department and apportion common expenses on stated fair bases; departmental profits sum, less unapportioned general expenses, to overall profit.

Practice:
1. State the usual apportionment basis for rent, advertising and canteen expenses.
2. Department C: sales ₦500,000, COGS ₦320,000, direct expenses ₦40,000, apportioned common expenses ₦90,000. Find gross profit, contribution and departmental net profit.
3. Why might closing a loss-making department reduce total profit?

Answers:
1. Floor area; sales value; number of employees.
2. GP ₦180,000; contribution 180,000 − 40,000 = ₦140,000; net profit 140,000 − 90,000 = **₦50,000**.
3. Its contribution helps pay common costs that would remain; closing loses the contribution but not all the apportioned costs.'),
(9, 'Company accounts', '["9", "Company accounts", "Share issue (application, allotment, calls, premium, arrears), debentures, final accounts, reserves, dividends, EPS", "Company final accounts; share issue ledgers"]'::jsonb, '- **Week 9 — Company accounts:** Public/private companies in outline; ordinary and preference shares; share issue by instalments — application, allotment, calls, share premium, oversubscription and refunds, calls in arrears and in advance; debentures and debenture interest; company final accounts (income statement, statement of changes in equity in outline, statement of financial position); reserves, dividends, earnings per share and dividend cover.', 'TOPIC: Share and debenture issues; final accounts; reserves and dividends

A **limited company** is a separate legal person from its owners; shareholders'' liability is limited to any amount unpaid on their shares. **Ordinary shares** carry voting rights and variable dividends; **preference shares** carry a fixed dividend rate, paid before ordinary dividends. **Debentures** are long-term loans to the company, secured or unsecured, bearing fixed interest that must be paid whether or not profit is made — debenture holders are creditors, not owners. This distinction (dividend = appropriation, debenture interest = expense) is the week''s central WAEC point.

**Share issue by instalments.** Worked example — issuing 200,000 ordinary shares of ₦1 each at ₦1.20 (20 kobo **share premium**), payable: application ₦0.70 (including the premium), allotment ₦0.30, first and final call ₦0.20. Applications received for 240,000 shares; excess application money refunded. Holders of 5,000 shares fail to pay the final call (**calls in arrears**).

Journal entries (₦):
| Account debited / account credited | Dr ₦ | Cr ₦ |
|---|---:|---:|
| Bank / Application and allotment (240,000 × 0.70 received) | 168,000 | 168,000 |
| Application and allotment / Share capital (200,000 × 0.50) and Share premium (200,000 × 0.20) | 140,000 | 100,000 / 40,000 |
| Application and allotment / Bank (refund 40,000 × 0.70) | 28,000 | 28,000 |
| Allotment / Share capital (200,000 × 0.30) | 60,000 | 60,000 |
| Bank / Allotment | 60,000 | 60,000 |
| First and final call / Share capital (200,000 × 0.20) | 40,000 | 40,000 |
| Bank / First and final call (195,000 × 0.20) | 39,000 | 39,000 |

Result: share capital called up ₦200,000 less calls in arrears ₦1,000 (5,000 × 0.20) = ₦199,000 paid up; share premium ₦40,000; bank received 168,000 − 28,000 + 60,000 + 39,000 = **₦239,000** = 199,000 + 40,000. The proof always holds: cash in = paid-up capital + premium. Share premium is a capital reserve — it may be used only for permitted capital purposes (CAMA 2020 s.145(4) in outline: bonus shares, preliminary expenses of a newly incorporated company, expenses/commission on an issue of shares, premium on redemption of redeemable shares — verify before printing; note the 2020 list no longer includes discount on debentures), never for dividends. **Calls in advance** (paid before due) are a liability until the call is made; interest may be payable on them. Oversubscription may instead be handled pro-rata, excess application money set against allotment — read the question. Shares may be **forfeited** for non-payment of calls after due notice and reissued — extension.

**Debentures:** issuing ₦100,000 10% debentures at 98 brings in ₦98,000 cash; the ₦2,000 discount is a capital loss written off over the debenture life. Annual interest ₦10,000 is charged in the P&L account before profit is struck.

**Company final accounts.** Worked example — a company with 500,000 ordinary shares of ₦1 (₦''000): revenue 1,800; cost of sales 1,100; distribution costs 150; administrative expenses 180; debenture interest 10; tax 90; interim dividend paid 50; proposed final dividend 80; retained earnings brought forward 160; share premium already in issue 100; 10% debentures 100 (interest 10 agrees).

| Income Statement (extract) | ₦''000 |
|---|---:|
| Revenue | 1,800 |
| Cost of sales | (1,100) |
| Gross profit | 700 |
| Distribution costs | (150) |
| Administrative expenses | (180) |
| Finance costs (debenture interest) | (10) |
| Profit before tax | 360 |
| Tax | (90) |
| **Profit after tax** | **270** |

Statement of changes in equity (extract, replacing the appropriation account for a company): retained earnings b/f 160 + profit after tax 270 − dividends (interim 50 + proposed 80) = **retained earnings c/f 300**. Statement of financial position (extract): non-current assets 790; current assets — stock 260, receivables 180, bank 120 = 560; total assets **1,350**. Equity — share capital 500, share premium 100, retained earnings 300 = 900; debentures 100; current liabilities — payables 180, tax payable 90, proposed dividend 80 = 350. Total equity and liabilities 900 + 100 + 350 = **1,350** — balances. Note: tax payable is a genuine liability; the proposed dividend is shown as a current liability under WAEC/NECO convention — under IFRS a dividend proposed after the reporting date is not recognised as a liability until approved by members, so flag the difference if students meet modern texts.

**Reserves:** revenue reserves (retained earnings, general reserve) are available for dividends; capital reserves (share premium, revaluation reserve) are not. **Earnings per share** = profit after tax ÷ number of ordinary shares = 270,000 ÷ 500,000 = **54 kobo**. **Dividend cover** = profit after tax ÷ total dividends = 270 ÷ 130 ≈ **2.08 times** — the dividend is covered twice over by earnings. Dividend per share = 130,000 ÷ 500,000 = 26 kobo.

Summary: Dividends appropriate profit; debenture interest is an expense. Share issue cash = paid-up capital + premium; arrears deduct from called-up capital. Final accounts balance equity + liabilities to assets; EPS and dividend cover summarise shareholder return.

Practice:
1. Distinguish a preference share from a debenture (three points).
2. 100,000 shares of ₦1 issued at ₦1.50, payable application ₦0.80 (including premium), allotment ₦0.40, call ₦0.30. All money received except call on 2,000 shares. State bank received, paid-up capital and share premium.
3. Profit after tax ₦420,000; ordinary shares 600,000; total dividends ₦210,000. Calculate EPS and dividend cover.

Answers:
1. Preference dividend only from profits, debenture interest payable regardless; preference holders are owners, debenture holders creditors; debentures usually secured and repayable at a date, shares are permanent capital.
2. Application 80,000 (capital 30,000 + premium 50,000); allotment 40,000; call received 98,000 × 0.30 = 29,400. Bank = **₦149,400**; paid-up capital 100,000 − arrears 600 = **₦99,400**; premium **₦50,000**; proof 99,400 + 50,000 = 149,400.
3. EPS = 420,000/600,000 = **70 kobo**; cover = 420/210 = **2.0 times**.'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper, answers, technique", "WAEC/NECO rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision of Weeks 1–9, a timed original mock paper, full worked answers and WAEC/NECO examination technique.', 'TOPIC: Whole-term integration — timed WAEC/NECO-style mock

No new topic. Sit this paper timed (2 hours), closed book, showing all workings. Then mark against the answers and rework every lost mark.

**Section A — Theory (answer all, 5 marks each)**
1. State four advantages of control accounts.
2. Distinguish mark-up from margin, with a numerical example.
3. State four default rules applying where a partnership deed is silent.
4. Define goodwill and state two methods of treating it on admission of a partner.
5. Distinguish prime cost from cost of production, and a debenture from a preference share.

**Section B — Practical (answer all; Q10 is optional if Week 9 was taught as foundation only)**
6. **Control account (15 marks).** Opening debtors ₦90,000; credit sales ₦520,000; returns inwards ₦10,000; receipts from debtors ₦430,000; discount allowed ₦8,000; bad debts ₦7,000. Prepare the sales ledger control account.
7. **Incomplete records (20 marks).** Opening capital ₦340,000; closing capital ₦390,000; drawings ₦55,000; additional capital ₦15,000. (a) Calculate profit. (b) Debtors rose from ₦60,000 to ₦75,000; receipts ₦460,000; discount allowed ₦9,000; returns inwards ₦6,000. Calculate credit sales. (c) Goods sold at 40% mark-up; cost of goods sold ₦700,000. Calculate sales and margin.
8. **Partnership (20 marks).** (a) Net profit ₦416,000; interest on capital ₦50,000 in total; salary to one partner ₦70,000; interest on drawings ₦14,000 in total; residual profit shared 3:2. Prepare the appropriation account. (b) A and B have capitals ₦600,000 and ₦400,000 sharing 3:2. They admit C, who brings ₦250,000 cash for a ⅕ share. Goodwill is valued at ₦200,000 (not to remain in the books) and revaluation shows a gain of ₦50,000. Calculate each partner''s capital after admission and prove total capital equals net assets.
9. **Manufacturing and departmental (20 marks).** (a) Raw materials opening ₦40,000, purchases ₦260,000, closing ₦50,000; direct wages ₦110,000; factory overheads ₦70,000; WIP opening ₦20,000, closing ₦35,000. Calculate cost of production. (b) Department D: sales ₦450,000, cost of goods sold ₦300,000, direct expenses ₦30,000, apportioned common expenses ₦70,000. Calculate gross profit, contribution and departmental net profit, and state apportionment bases for rent and advertising.
10. **Company accounts (20 marks).** Revenue ₦1,050,000; cost of sales ₦610,000; distribution ₦100,000; administration ₦130,000; debenture interest ₦20,000; tax ₦50,000; ordinary shares 500,000. Calculate profit after tax and earnings per share.

**Model answers**
1. Accuracy check; error location; fraud deterrence; quick totals for final accounts.
2. Mark-up on cost, margin on selling price; cost ₦400,000 + 25% mark-up = ₦500,000 sales, margin 20%.
3. Equal sharing; no interest on capital; no salary; no interest on drawings (5% on partner loans).
4. Value of reputation/earning capacity above net assets; premium method and revaluation (raise and write off) method.
5. Prime cost = direct costs; cost of production adds factory overheads and WIP. Debenture: creditor, fixed interest payable regardless of profit; preference share: owner, fixed dividend only from profits.
6. Ruled account (₦): Dr Balance b/d 90,000; Dr Credit sales 520,000; total 610,000. Cr Returns inwards 10,000; Cr Cash/cheques received 430,000; Cr Discount allowed 8,000; Cr Bad debts 7,000; Cr Balance c/d **155,000**; total 610,000. Balance b/d 155,000.
7. (a) 390,000 + 55,000 − 15,000 − 340,000 = **₦90,000**. (b) 460,000 + 9,000 + 6,000 + 75,000 − 60,000 = **₦490,000**. (c) Gross profit 40% × 700,000 = ₦280,000; **sales ₦980,000**; margin 280,000/980,000 = **28.6%**.
8. (a) Ruled appropriation account (₦): Cr Net profit 416,000; Cr Interest on drawings 14,000; total 430,000. Dr Interest on capital 50,000; Dr Salary 70,000; Dr Residual profit 310,000 (186,000 / 124,000 in ratio 3:2); total 430,000. (b) C''s goodwill share ⅕ × 200,000 = 40,000, credited A 24,000, B 16,000 (sacrificing ratio 3:2); revaluation gain 50,000 credited A 30,000, B 20,000 (old ratio). Capitals: A 600,000 + 30,000 + 24,000 = **654,000**; B 400,000 + 20,000 + 16,000 = **436,000**; C 250,000 − 40,000 = **210,000**. Total 1,300,000 = net assets 1,000,000 + cash 250,000 + revaluation 50,000. ✓
9. (a) Materials consumed 40,000 + 260,000 − 50,000 = ₦250,000; prime cost 360,000; cost of production 360,000 + 70,000 + 20,000 − 35,000 = **₦415,000**. (b) Gross profit **₦150,000**; contribution 150,000 − 30,000 = **₦120,000**; departmental net profit 120,000 − 70,000 = **₦50,000**. Rent: floor area. Advertising: sales value.
10. Gross profit 440,000; profit before tax 440,000 − 100,000 − 130,000 − 20,000 = 190,000; profit after tax **₦140,000**; EPS 140,000 ÷ 500,000 = **28 kobo**.

**Examination technique:** Read the whole question before writing; underline the required statements; lay out workings in labelled accounts, not loose arithmetic; prove every account (control to list, capital to net assets, cash exhausted on dissolution, issue cash to capital + premium); state assumptions in incomplete records; never put interest on capital or partners'' salaries in the P&L account, and never put debenture interest in the appropriation account. In theory questions, one mark per distinct point — write points, not paragraphs.

**Term summary:** Control accounts prove subsidiary ledgers. Incomplete records rebuild profit and final accounts from fragments, proved two ways. Partnership appropriation, admission, retirement and dissolution all turn on ratios and the capital-equals-net-assets proof. Manufacturing builds cost of production; departmental accounts apportion common costs fairly. Company accounts separate owners from creditors — dividends from profits, interest regardless.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'financial-accounting' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'commerce', 'Commerce', 'business', 13, true, '["Week", "Topic", "Key content", "WAEC/NECO foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing; do not label this \"the NERDC scheme\" until seen. Some schemes place business units/ownership forms, stock exchange or public enterprises in SS2 Second Term instead of parts of this sequence — move whole weeks to match, and use displaced weeks as WAEC foundation.\n2. **Institutions and figures that change:** bank names, regulator structures, insurance market bodies, exchange rates, interest rates and statutory details must be confirmed from current official sources before printing; none is asserted here as current. Nigerian institutions are named in their standard textbook roles (Central Bank of Nigeria, Nigeria Deposit Insurance Corporation, National Insurance Commission, Securities and Exchange Commission, Nigerian Exchange, Standards Organisation of Nigeria, Federal Competition and Consumer Protection Commission) — verify names/mandates at print time.\n3. **Money figures are teaching figures**, chosen round for SS2 arithmetic — not current premiums, rates or prices.\n4. **Diagrams are labelled ASCII charts and organograms in monospace blocks.** Copy labels exactly; in WAEC an unlabelled diagram earns little.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: revision with a timed mock in WAEC style, answers and technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Business finance', '["1", "Business finance", "Internal/external sources, short/medium/long-term, shares vs debentures vs loans, retained profit", "Sources of capital; matching term to need"]'::jsonb, '- **Week 1 — Business finance:** Why businesses need finance (start-up, working capital, expansion); internal sources (retained profit, sale of assets, owner''s savings); external sources by term — short (trade credit, bank overdraft, bills), medium (hire purchase, leasing, medium-term loans), long (shares, debentures, long-term loans, mortgage); matching source term to asset life; cost and control implications.', 'TOPIC: Sources of finance and matching them to needs

Every business needs finance to start (premises, equipment, initial stock), to run (wages, stock, rent before sales money arrives — **working capital**), and to grow. Sources divide first into **internal** (from within the business) and **external** (from outside), and external sources by **term**.

**Internal sources:** retained profit (ploughed-back profit — no interest, no loss of control, but limited to past profits); owner''s savings/additional capital; sale of surplus assets; tighter credit control and stock reduction releasing cash. **External short-term** (repayable within about a year): trade credit from suppliers, bank overdraft (flexible, interest only on amount overdrawn, repayable on demand), bills of exchange discounted, factoring of debts. **Medium-term** (roughly one to five years): hire purchase, leasing, medium-term bank loans. **Long-term:** issue of shares (permanent, no fixed repayment, but dilutes control and dividends depend on profit), debentures (fixed interest, repayable, no control dilution, but interest must be paid even in bad years), long-term loans and mortgages. (Retained profit, accumulated over years, remains an internal source — it has no term and is not external finance.)

The golden rule WAEC examines: **match the term of finance to the life of the need** — long-term assets (land, buildings, machinery) with long-term finance; fluctuating working capital with short-term finance. Funding a factory with an overdraft invites crisis when the bank demands repayment; funding stock with a 20-year mortgage wastes interest.

```text
SOURCES OF BUSINESS FINANCE
|
+-- INTERNAL: retained profit | owner''s savings | sale of assets
|
+-- EXTERNAL
    +-- SHORT-TERM : trade credit, overdraft, bills discounted
    +-- MEDIUM-TERM: hire purchase, leasing, medium-term loans
    +-- LONG-TERM  : shares, debentures, long-term loans, mortgage

MATCHING RULE:  factory/machine  -> long-term finance
                seasonal stock   -> short-term finance
```

Choosing a source weighs: amount needed, period, cost (interest/dividends), security required, effect on control, risk (fixed charges in bad years), and availability to the business form — a sole trader cannot issue shares; a public company can. Government and development-finance support (grants, soft loans, credit guarantee schemes) exists in various forms — verify current schemes before naming any in class; the examination point is that small businesses face a **finance gap**: too small/risky for capital markets, lacking security for bank loans.

Summary: Internal versus external, short versus medium versus long term; match finance term to asset life; shares risk control, debentures risk fixed interest.

Practice:
1. Distinguish internal from external sources, with two examples of each.
2. A trader needs ₦2,000,000 for extra stock for the festive season and ₦40,000,000 for a warehouse. Recommend a source for each and justify.
3. Why is retained profit called a cheap but limited source?

Answers:
1. Internal from within (retained profit, sale of assets); external from outside (overdraft, shares).
2. Seasonal stock: overdraft/trade credit (short-term, repaid after season). Warehouse: long-term loan/mortgage or shares/debentures (long-life asset, long-term finance).
3. No interest or issue costs and no control loss, but limited to profits actually earned and retained.'),
(2, 'Banking', '["2", "Banking", "Commercial and central banks, account types, cheques, clearing, e-banking, NDIC", "Functions of banks; cheque features"]'::jsonb, '- **Week 2 — Banking:** Commercial bank functions and services; current, savings, fixed deposit and domiciliary accounts; cheques — parties, crossing, endorsement, dishonour; clearing house; central bank functions (note issue, banker to government and banks, monetary policy, lender of last resort, supervision); deposit insurance; e-banking (ATM, POS, mobile/USSD, internet banking) benefits and risks.', 'TOPIC: Commercial banks, central bank, cheques and e-banking

**Commercial (deposit money) banks** are profit-making banks serving the public; the banking system also includes merchant banks (wholesale/corporate banking) and microfinance and development banks serving small borrowers and priority sectors — the central bank stands above them all (below). Functions/services: accepting deposits (current accounts — withdrawable by cheque/transfer, little or no interest; savings accounts — interest-bearing, notice may be required; fixed deposit accounts — locked for a term at higher interest; domiciliary accounts — in foreign currency); lending (loans, overdrafts); payment services (cheques, transfers, cards, standing orders, direct debits); agency and advisory services; foreign exchange; safe custody. Banks create credit by lending part of deposits while keeping a cash reserve — the basis of the banking system.

A **cheque** is a written order by a customer (drawer) to his bank (drawee) to pay a stated sum to a named person (payee) or bearer. Essentials: in writing and unconditional; date; the drawee bank named; payee or bearer; amount in words and figures agreeing; drawer''s signature; account details. **Crossing** (two parallel lines) forces payment through a bank account — safer; "account payee only" restricts further. **Endorsement** (payee signing the back) transfers an order cheque. A cheque is **dishonoured** if funds are insufficient, signature differs, it is stale (more than six months old under CBN clearing rules — verify at print time), post-dated, or payment stopped. The **clearing house** settles cheques between banks so only net balances move.

```text
CHEQUE JOURNEY
Drawer writes cheque --> Payee deposits at Bank B
                              |
                     Bank B presents cheque for clearing
                              |
                     Clearing house (net settlement)
                              |
              Bank A debits drawer''s account; net balance to Bank B
                              |
                     Bank B credits payee
Dishonoured if: no funds | signature differs | stale | stopped
```

The **central bank** (Central Bank of Nigeria) is the apex, non-profit regulator: issues currency notes and coins; banker and adviser to government; banker to commercial banks (holds their reserves, lender of last resort); implements monetary policy (interest rates, reserve requirements, open-market operations) to control money supply and inflation; supervises banks; manages external reserves and exchange rate policy. **Deposit insurance** (Nigeria Deposit Insurance Corporation) protects depositors up to a stated limit per depositor, per bank, if a bank fails — verify the current limit before quoting it (do not quote a figure from memory). **E-banking** — ATM, point-of-sale (POS), mobile apps, USSD codes, internet banking — gives 24-hour access, speed and records, but carries fraud, network-failure and exclusion risks for the unbanked.

Summary: Commercial banks take deposits, lend and move payments; cheques are orders to pay, made safer by crossing; the central bank issues currency, banks the government and banks, and runs monetary policy.

Practice:
1. State four functions of the central bank.
2. Distinguish a current account from a fixed deposit account.
3. Give three reasons a cheque may be dishonoured and state the effect of crossing a cheque.

Answers:
1. Note issue; banker to government; banker to banks/lender of last resort; monetary policy and supervision.
2. Current: withdrawable on demand by cheque/transfer, little interest. Fixed: locked for agreed term, higher interest, penalty for early withdrawal.
3. Insufficient funds, signature mismatch, staleness (also post-dating, stop payment). Crossing forces payment into a bank account, reducing theft/fraud risk.'),
(3, 'Insurance', '["3", "Insurance", "Principles (indemnity, utmost good faith, insurable interest, proximate cause, subrogation, contribution, mitigation), types, premium, average clause, reinsurance", "Principles applied to cases"]'::jsonb, '- **Week 3 — Insurance:** Meaning and pooling of risk; principles — indemnity, utmost good faith, insurable interest, proximate cause, subrogation, contribution, mitigation; types — life, fire, motor (third party/comprehensive), marine, burglary, fidelity guarantee, consequential loss; premium calculation; average clause and under-insurance; reinsurance in outline; role of the regulator.', 'TOPIC: Principles and types of insurance

**Insurance** pools risk: many policyholders pay premiums into a fund from which the few who suffer insured losses are compensated. It does not prevent loss; it spreads its financial burden and gives businesses confidence to trade, borrow (banks require cover) and invest.

The principles — WAEC applies them to cases, so learn each with its example:
1. **Indemnity:** the insured is restored to the financial position before the loss — no profit from insurance. Applies to fire, motor, marine; **not** to life insurance, where the sum assured is paid in full (a life cannot be valued).
2. **Utmost good faith (uberrima fides):** both parties must disclose all material facts; non-disclosure or concealment makes the policy voidable at the insurer''s option (the insurer may avoid it and keep the premium).
3. **Insurable interest:** the insured must stand to lose financially from the event — you may insure your own shop, not a stranger''s.
4. **Proximate cause:** the nearest effective cause of loss must be an insured peril.
5. **Subrogation:** after paying, the insurer steps into the insured''s shoes to recover from a negligent third party.
6. **Contribution:** if the same risk is insured with several insurers, they share the claim — total recovery cannot exceed the loss.
7. **Mitigation:** the insured must act to minimise loss as if uninsured.

**Types:** life assurance (whole life, endowment, term); fire; motor — third party (legal minimum in outline: covers injury/damage to others) versus comprehensive (also own vehicle); marine (hull and cargo); burglary/theft; fidelity guarantee (employee dishonesty); consequential loss (loss of profit after fire); liability (public, employer''s); goods-in-transit. **Premium** is the price of cover, based on risk. Factors affecting the premium: age, health and occupation of the insured (life/personal covers), value of the property and sum insured, nature and location of the risk, the term of cover, any excess payable by the insured, and past claim history: e.g. stock valued ₦4,000,000 insured at a premium rate of 2.5% costs ₦100,000 a year. **Under-insurance and the average clause:** if stock worth ₦4,000,000 is insured for only ₦3,000,000 and a fire causes ₦600,000 loss, the insurer pays 3,000,000/4,000,000 × 600,000 = **₦450,000** — the insured bears the rest as his own insurer for the uninsured portion. **Reinsurance** — insurers insuring part of their own risk with bigger insurers — spreads catastrophic risk. The sector regulator (National Insurance Commission) licenses and supervises insurers — verify current mandate details before printing.

```text
HOW INSURANCE POOLS RISK
Many policyholders --premiums--> [ INSURER''S FUND ] --claims--> The few who suffer loss
Average clause: claim paid = (sum insured / true value) x loss
                = (3,000,000 / 4,000,000) x 600,000 = 450,000
```

Summary: Insurance spreads loss through pooling. Indemnity (except life), utmost good faith, insurable interest, proximate cause, subrogation, contribution and mitigation govern every claim; under-insurance triggers the average clause.

Practice:
1. A trader insures his neighbour''s shop against fire and claims when it burns. Which principle defeats the claim, and why?
2. Stock worth ₦5,000,000 is insured for ₦4,000,000. Fire loss ₦1,000,000. Calculate the claim under the average clause.
3. Why does indemnity not apply to life assurance?

Answers:
1. Insurable interest — he suffers no financial loss from the neighbour''s fire.
2. 4,000,000/5,000,000 × 1,000,000 = **₦800,000**.
3. A human life has no measurable financial value to restore; the agreed sum assured is paid.'),
(4, 'Transport', '["4", "Transport", "Modes compared, documents, containerisation, factors in choice, Nigerian transport problems", "Mode selection with justification"]'::jsonb, '- **Week 4 — Transport:** Road, rail, water (inland/ocean), air, pipeline — cost, speed, capacity, flexibility, safety compared; factors governing choice; documents (waybill, bill of lading, air waybill, consignment note); containerisation and intermodal transport; problems of Nigerian transport and remedies.', 'TOPIC: Modes of transport compared; documents; containerisation

Transport moves goods and people, widening markets and equalising prices between regions. Choice of mode weighs cost, speed, capacity, flexibility (door-to-door), safety, distance, nature of goods (perishable, bulky, fragile, valuable) and infrastructure available.

| Mode | Strengths | Weaknesses | Best for |
|---|---|---|---|
| Road | Flexible, door-to-door, fast over short distances | Small capacity per vehicle, traffic, accidents, road condition | Short/medium distances, distribution |
| Rail | Large bulk capacity, cheap per tonne-km, safe | Fixed routes/timetables, terminal handling | Bulk goods over long land distances |
| Water (inland/ocean) | Cheapest for very large bulk, huge capacity | Slow, ports/rivers only, weather | International bulk trade, heavy goods |
| Air | Fastest, safe for valuables | Most expensive, limited capacity/weight | Perishables, urgent, high-value light goods |
| Pipeline | Continuous flow, low running cost | Only liquids/gases, high set-up cost, fixed route | Crude oil, gas, water |

Documents (revision of SS1 trade documents, stepped up — receipt versus contract versus document of title): **waybill/consignment note** (road/rail — details of goods, sender, receiver); **bill of lading** (sea — receipt, contract of carriage, and document of title: whoever holds it is entitled to claim the goods; ownership passes by endorsement and delivery of the bill); **air waybill** (air — receipt and contract, not a document of title). **Containerisation** packs goods in standard steel containers moved between ship, rail and truck without unpacking (**intermodal transport**) — faster handling, less theft/damage, lower insurance. Nigerian transport problems for WAEC essays: poor road maintenance, congestion, inadequate rail network, port delays, high vehicle/fuel costs, insecurity on routes; remedies — maintenance funding, rail revival, port reform, intermodal terminals, enforcement of safety standards. Verify current projects before naming them in class.

```text
CHOOSING A MODE — DECISION CHART
Perishable / urgent / valuable & light? -----> AIR
Very bulky, long distance, not urgent? -----> WATER (sea) or RAIL
Door-to-door, short/medium distance? -------> ROAD
Liquid/gas in continuous flow? -------------> PIPELINE
```

Summary: No mode is best in itself; match cost, speed, capacity and flexibility to the goods and distance. Bill of lading is a document of title; containers make intermodal movement efficient.

Practice:
1. Recommend and justify a mode for: (a) fresh fish from coast to inland city; (b) 50,000 tonnes of cement clinker imported by sea; (c) parcels to shops across a state.
2. State three functions of a bill of lading.
3. Give three advantages of containerisation.

Answers:
1. (a) Air or refrigerated road — speed/perishability. (b) Ocean shipping — bulk capacity, low cost. (c) Road — flexibility, door-to-door.
2. Receipt for goods; evidence of contract of carriage; document of title to the goods.
3. Faster handling, less damage/theft, easy transfer between modes (lower insurance/handling cost).'),
(5, 'Communication and ICT', '["5", "Communication and ICT", "Postal, telecoms, internet, e-mail, video conferencing; ICT in trade; barriers", "Communication methods compared"]'::jsonb, '- **Week 5 — Communication and ICT:** Meaning; postal services; telephone/mobile; internet, e-mail, websites, social media, video conferencing; ICT applications in banking, retail, logistics and government; advantages and limitations; barriers to effective communication.', 'TOPIC: Means of communication; ICT in modern trade

**Communication** in commerce is the exchange of information between traders, customers and institutions — orders, prices, payments advice, complaints. Speed and record-keeping decide the method. **Postal services:** letters, parcels, registered mail, courier/express services — cheap, physical documents and goods, but slower. **Telecommunications:** telephone and mobile networks — instant voice, SMS, USSD banking. **Internet-based:** e-mail (fast, written record, attachments), websites and e-commerce platforms, social media messaging, video conferencing (meetings without travel), cloud accounting and inventory systems, electronic data interchange between businesses.

**ICT in trade:** banks run core banking, ATMs and mobile apps; retailers use point-of-sale, barcode scanners and inventory software; logistics firms track vehicles and containers; manufacturers automate production and quality control; government collects tax and issues documents online. Benefits: speed, accuracy, lower cost per transaction, wider markets, better records and decisions. Limitations/risks: cost of equipment and data, power and network failure, cybercrime and fraud, skills gaps, exclusion of customers without devices or literacy.

**Barriers to effective communication:** noise/distortion, language differences, poor network, ambiguous messages, information overload, distrust. Remedies: clear simple language, confirmation/feedback, choosing the right channel, keeping records.

```text
COMMUNICATION CHOICE
Need a signed original / physical parcel? --> POST / COURIER
Need instant discussion? ------------------> PHONE / VIDEO CALL
Need fast message WITH written record? ----> E-MAIL / MESSAGING APP
Need many customers at once? --------------> WEBSITE / SOCIAL MEDIA
```

Summary: Match channel to urgency, record needs and audience. ICT speeds trade and improves records but brings cost, fraud and exclusion risks.

Practice:
1. State three uses of ICT in banking and two in retail trade.
2. A supplier must send a signed contract and discuss urgent price changes the same day. Recommend channels and justify.
3. Give three barriers to effective business communication.

Answers:
1. Banking: core banking records, ATM/mobile transfers, fraud alerts. Retail: POS/barcode checkout, inventory control.
2. Courier/registered post or scanned signed copy by e-mail for the contract; phone/video call for urgent discussion, confirmed by e-mail.
3. Network failure, language ambiguity, information overload (also noise, distrust).'),
(6, 'Advertising and sales promotion', '["6", "Advertising and sales promotion", "Types, media, informative/persuasive, promotion tools, advantages/criticisms", "Media choice; advertising effects"]'::jsonb, '- **Week 6 — Advertising and sales promotion:** Meaning and objectives; informative versus persuasive; media — print, broadcast, outdoor, digital/social; factors in media choice; sales promotion tools (samples, coupons, premiums, competitions, price cuts); advantages to producers, traders and consumers; criticisms and regulation.', 'TOPIC: Advertising media, objectives and criticisms; promotion tools

**Advertising** is paid, non-personal presentation of goods, services or ideas by an identified sponsor to inform and persuade buyers. **Informative advertising** gives facts (new product, price, where to buy); **persuasive advertising** builds preference and brand loyalty. Objectives: introduce products, increase sales, counter competitors, build goodwill, educate consumers, support retailers.

**Media** and their fit: newspapers/magazines (detailed, local or specialist reach, short life for dailies); radio (wide reach including rural areas, sound only, language flexibility); television (sight, sound, motion — powerful, expensive); outdoor (billboards, posters — constant reminder, brief message); cinema; direct mail/flyers (targeted); digital/social media (targeted by age/interest/location, measurable, interactive — but excludes offline audiences). Media choice weighs target audience, cost per reach, message complexity, geography, timing and competitor activity.

**Sales promotion** is short-term incentive to buy now: free samples, coupons, price reductions, buy-one-get-one-free, premiums/gifts, competitions and raffles, trade allowances to retailers, exhibitions and demonstrations. Advertising builds long-term demand; promotion triggers immediate purchase — WAEC distinguishes them exactly there.

Advantages: informs consumers, widens markets and enables large-scale production (lower unit costs), supports competition and product improvement, creates media/creative jobs. Criticisms: adds to prices, can mislead or create artificial wants, encourages monopoly brands, wasteful duplication, offensive content. Regulation: the Advertising Regulatory Council of Nigeria (ARCON, under the ARCON Act 2022, replacing APCON — verify before printing) and consumer-protection law require advertisements to be legal, decent, honest and truthful.

```text
ADVERTISING vs SALES PROMOTION
Advertising      : paid media message | long-term demand | brand image
Sales promotion  : samples, coupons, price cuts, gifts | buy NOW
Media fit: radio = wide/rural | TV = sight+sound, costly
           print = detail     | social = targeted, measurable
```

Summary: Advertising informs and persuades through paid media; promotion incentivises immediate buying. Choose media by audience, cost and message; advertising must remain honest under regulation.

Practice:
1. Distinguish informative from persuasive advertising with examples.
2. A new brand of bottled water targets students in one city on a small budget. Recommend two media and justify.
3. State three criticisms of advertising and two sales-promotion tools.

Answers:
1. Informative: "Now open — prices from ₦500" (facts). Persuasive: lifestyle/brand-loyalty appeals.
2. Social media (targeted, cheap, measurable) and outdoor posters near campuses (constant reminder); radio jingles also acceptable with justification.
3. Raises prices, misleads, creates artificial wants. Tools: samples, coupons (also price cuts, competitions).'),
(7, 'Business law', '["7", "Business law", "Contract essentials, offer/acceptance, sale of goods, agency, hire purchase in outline", "Legal concepts applied to scenarios"]'::jsonb, '- **Week 7 — Business law:** Contract — offer, acceptance, consideration, intention, capacity, legality; void/voidable/unenforceable; sale of goods — conditions and warranties, caveat emptor and its limits; agency — types of agent, duties; hire purchase and credit sale distinguished in outline.', 'TOPIC: Contract, sale of goods and agency

A **contract** is an agreement enforceable by law. Essentials: **offer** (clear proposal), **acceptance** (unqualified agreement to the offer — a counter-offer kills the original offer), **consideration** (something of value exchanged by each side), **intention** to create legal relations (assumed in business), **capacity** (parties legally competent — minors and persons of unsound mind have limited capacity), and **legality** of purpose. A contract may be **void** (no legal effect from the start, e.g. illegal purpose), **voidable** (valid until the wronged party cancels, e.g. obtained by fraud or duress), or **unenforceable** (valid but a court will not enforce it, e.g. missing required writing). Breach remedies in outline: damages (money compensation), specific performance, injunction, rescission; alternatively the innocent party may accept the other side''s repudiation and terminate the contract.

**Sale of goods:** the seller transfers ownership of goods for a price. Terms are **conditions** (vital — breach allows rejection of goods and damages) or **warranties** (minor — damages only). Implied terms in outline: seller has right to sell; goods match description; goods are of satisfactory quality/fit for purpose where the buyer relies on the seller''s skill. **Caveat emptor** ("let the buyer beware") puts inspection duty on the buyer, but modern consumer law limits it where goods are misdescribed or defective. Risk normally passes with ownership unless agreed otherwise.

**Agency (revision of SS1 agents, stepped up — duties, conflicts, del credere liability):** an **agent** acts on behalf of a **principal** to bring the principal into contract with third parties. Types include brokers, auctioneers, factors, commission agents, del credere agents (who guarantee buyers will pay, for extra commission). Duties of agent: obey lawful instructions, exercise care and skill, account for money, avoid conflict of interest, not make secret profit. Duties of principal: pay agreed commission, indemnify the agent for lawful acts. **Hire purchase** (goods hired, ownership passes after final instalment; seller may repossess on default under the agreement/law) versus **credit sale** (ownership passes immediately, price paid by instalments) — a classic WAEC distinction.

```text
CONTRACT ESSENTIALS
Offer + Acceptance + Consideration + Intention + Capacity + Legality
  |          |
  |          +-- silence is NOT acceptance
  +------------- a counter-offer kills the original offer
Void = never valid | Voidable = valid until cancelled | Unenforceable = court won''t enforce
```

Summary: No offer, acceptance and consideration — no contract. Conditions outrank warranties; caveat emptor is limited by consumer law; agents bind principals and must account.

Practice:
1. A shop displays a phone at ₦80,000. Is the display an offer or an invitation to treat? Explain.
2. Distinguish a condition from a warranty, and hire purchase from credit sale.
3. State three duties of an agent.

Answers:
1. Invitation to treat — the customer makes the offer at the till; the shop may accept or refuse.
2. Condition: vital term, breach allows rejection; warranty: minor, damages only. Hire purchase: ownership after final payment; credit sale: ownership immediately.
3. Obey instructions, care and skill, account for money (also no secret profit/conflict).'),
(8, 'Business growth and integration', '["8", "Business growth and integration", "Internal/external growth, merger, takeover, horizontal/vertical/lateral integration, multinationals", "Integration types with examples"]'::jsonb, '- **Week 8 — Growth and integration:** Internal (organic) growth; external growth — merger, takeover/acquisition, amalgamation; horizontal, vertical (forward/backward) and lateral/conglomerate integration; reasons for and problems of growth; multinational corporations — benefits and criticisms in Nigeria; small firms surviving alongside large ones.', 'TOPIC: How firms grow; integration; multinational corporations

Firms grow **internally (organically)** — reinvesting profit, opening branches, launching products — slowly but under full control; or **externally** — **merger** (two firms combine by agreement), **takeover/acquisition** (one buys control of another), **amalgamation** (firms dissolve into a new company). Reasons for growth: economies of scale, market power, diversification, survival against competitors, access to finance and skilled staff, owners'' ambition.

**Integration** describes the direction of combination:
- **Horizontal:** firms at the same stage of production/trade combine (two breweries; two banks) — market share, scale economies; risk of monopoly.
- **Vertical:** firms at different stages combine — **backward** toward raw materials (manufacturer buys supplier) or **forward** toward the consumer (manufacturer buys retail outlets) — secure supplies/markets, control quality and margins.
- **Lateral integration:** firms at the same stage in related but different products combine (a bakery buying a confectionery maker). **Conglomerate integration:** firms in unrelated businesses combine (a bank owning a farm and a hotel) — diversification spreads risk. Some texts use "lateral" loosely for conglomerate; check the term your scheme uses and keep the two distinct.

```text
INTEGRATION MAP (example: bread industry)
BACKWARD vertical : bakery buys wheat farm / flour mill
HORIZONTAL        : bakery merges with another bakery
FORWARD vertical  : bakery buys retail bread shops
LATERAL           : bakery buys a confectionery maker (related, same stage)
CONGLOMERATE      : bakery buys a hotel and a transport firm (unrelated)
```

Problems of growth: diseconomies of scale (slow decisions, poor communication, low staff morale), integration difficulties, monopoly abuse (high prices, less choice — why competition law and the consumer/competition regulator exist), job losses after mergers. **Multinational corporations** operate in many countries: benefits to Nigeria include capital inflow, jobs, technology and skills transfer, tax revenue, export links; criticisms include profit repatriation, exploitation of cheap labour/resources, crowding out local firms, cultural/environmental harm, transfer-pricing tax avoidance. Small firms survive alongside giants through personal service, specialisation, local knowledge, flexibility and low overheads.

Summary: Growth is internal or external; integration is horizontal, vertical (backward/forward) or lateral. Scale brings economies and market power but also diseconomies and monopoly risk.

Practice:
1. A cement manufacturer buys a limestone quarry and a chain of building-material shops. Identify each integration type.
2. State three reasons firms merge and two problems of very large size.
3. Give two benefits and two criticisms of multinational corporations in Nigeria.

Answers:
1. Quarry: backward vertical. Shops: forward vertical.
2. Economies of scale, market power, diversification/survival. Problems: diseconomies (communication, morale), monopoly abuse/job losses.
3. Benefits: jobs, technology/tax. Criticisms: profit repatriation, crowding out local firms (also environmental harm).'),
(9, 'Consumer protection and e-commerce', '["9", "Consumer protection and e-commerce", "Consumer rights, SON/FCCPC roles, standards, e-commerce benefits/risks, business ethics", "Protection agencies; online trade"]'::jsonb, '- **Week 9 — Consumer protection and e-commerce:** Consumer rights; ways consumers are exploited; Standards Organisation of Nigeria, Federal Competition and Consumer Protection Commission, sector regulators; trade associations and consumer education; e-commerce — meaning, forms (B2B, B2C, C2C), benefits, risks (fraud, delivery, data), safeguards; business ethics and social responsibility.', 'TOPIC: Consumer rights, protection agencies, online trade and ethics

Consumers are exploited through adulterated/substandard goods, false weights and measures, misleading advertising, hoarding and artificial scarcity, exorbitant prices, and refusal of redress. **Consumer rights** in standard textbook form: safety, information, choice, being heard, redress, consumer education, healthy environment, satisfaction of basic needs.

Protection machinery (verify current names/mandates before printing): **Standards Organisation of Nigeria (SON)** sets and enforces product standards and certification; **Federal Competition and Consumer Protection Commission (FCCPC)** protects consumers and promotes competition, investigating unfair practices; sector regulators — NAFDAC (food and drugs), NCC (communications), NERC (electricity), CBN and NAICOM (banking, insurance), and the Weights and Measures Department — police their industries (verify names/mandates before printing); weights-and-measures inspection; courts and small-claims routes; trade associations'' codes; consumer education and media exposure. Businesses also protect consumers voluntarily through quality control, honest labelling, guarantees/warranties and after-sales service — good practice builds goodwill.

**E-commerce** is buying and selling over electronic networks: **B2B** (business to business), **B2C** (business to consumer — online shops/marketplaces), **C2C** (consumer to consumer — classifieds/social selling). Benefits: 24-hour global market, lower overheads, price comparison, convenience, digital records. Risks: fraud and non-delivery, payment/data theft, fake reviews, delivery failures, returns difficulty, exclusion of offline customers. Safeguards: buy from verifiable sellers, secure payment (escrow/pay-on-delivery where offered), strong passwords and two-factor authentication, checking reviews and return policies, consumer-protection law applying online as offline.

**Business ethics and social responsibility:** honest weights, fair prices, safe products, prompt payment of workers/tax, environmental care, community support. Ethical conduct is not charity — it protects reputation, repeat custom and the licence to operate.

```text
CONSUMER PROTECTION MACHINERY (outline — verify before printing)
                            Government / Law
                            |
  +------------------------+------------------------+
  |                        |                        |
  SON (standards)          FCCPC (competition and   Sector regulators
  product standards        consumer protection)     food/drugs, telecoms,
  and certification                                 banking, insurance
                            |
                            Consumer education + courts + trade codes
```

Summary: Rights need machinery — standards, competition/consumer protection, sector regulators, courts and education. E-commerce widens markets but demands fraud safeguards; ethics protects long-term goodwill.

Practice:
1. State four consumer rights and two ways consumers are exploited.
2. Distinguish the roles of SON and the FCCPC in outline.
3. Give three benefits and three risks of e-commerce, with one safeguard for each risk.

Answers:
1. Safety, information, choice, redress (also heard, education). Exploitation: adulteration, false measures, misleading adverts, hoarding.
2. SON: product standards/certification. FCCPC: consumer protection and competition/unfair practices.
3. Benefits: 24-hour market, lower overheads, price comparison. Risks/safeguards: fraud — verifiable sellers/escrow; data theft — strong passwords/2FA; non-delivery — pay-on-delivery/return policy checks.'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper, answers, technique", "WAEC/NECO rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision, timed original mock, full answers and WAEC/NECO technique.', 'TOPIC: Whole-term integration — timed WAEC/NECO-style mock

No new topic. Sit timed (1½ hours), closed book, then mark and rework lost marks.

**Section A — Short answers (2 marks each; paper total 72 marks: 12 + 60)**
1. Name two internal and two external long-term sources of finance.
2. State two functions of the central bank.
3. Which insurance principle prevents profiting from a claim?
4. Which transport document is a document of title?
5. Distinguish advertising from sales promotion in one sentence each.
6. Name the three types of integration.

**Section B — Essay (answer four, 15 marks each)**
7. A manufacturer needs finance for (a) seasonal stock and (b) a new factory. Recommend sources and justify by the matching rule.
8. Explain four principles of insurance with examples. Stock worth ₦5,000,000 insured for ₦4,000,000 suffers ₦1,000,000 fire loss — calculate the claim.
9. Compare road, rail, water and air transport for a trader moving goods across Nigeria and abroad.
10. Explain the essentials of a valid contract and distinguish conditions from warranties.
11. Discuss benefits and criticisms of multinational corporations in Nigeria, and how small firms survive beside them.
12. Explain how consumers are protected in Nigeria and the risks of e-commerce with safeguards.

**Model answer points**
1. Internal: retained profit, sale of assets. External long-term: shares, debentures (also long-term loans/mortgage).
2. Note issue; banker to government/banks; monetary policy; supervision (any two).
3. Indemnity.
4. Bill of lading.
5. Advertising: paid media message building demand. Promotion: short-term incentive to buy now.
6. Horizontal, vertical, lateral/conglomerate.
7. Seasonal stock: overdraft/trade credit (short-term need, short-term finance). Factory: shares/debentures/long-term loan (long-life asset). Matching rule, cost, control and fixed-charge risk discussed.
8. Any four of indemnity, utmost good faith, insurable interest, proximate cause, subrogation, contribution, mitigation, each with example. Claim = 4/5 × 1,000,000 = **₦800,000**.
9. Table comparison by cost, speed, capacity, flexibility, safety; recommendation matched to goods/distance.
10. Offer, acceptance, consideration, intention, capacity, legality; condition vital/rejection, warranty minor/damages.
11. Benefits: capital, jobs, technology, tax. Criticisms: repatriation, crowding out, environmental harm. Small-firm survival: personal service, specialisation, flexibility, local knowledge.
12. SON standards, FCCPC, sector regulators, courts, education; e-commerce risks fraud/data/delivery with safeguards.

**Examination technique:** Answer the question set — "distinguish" needs both sides, "discuss" needs advantages and disadvantages, "recommend and justify" needs a choice plus reasons. Use Nigerian examples. In calculation parts show the formula first. One mark per distinct point: write points, not padding.

**Term summary:** Finance must match the need''s term. Banks move and guard money; the central bank guards the system. Insurance pools risk under seven principles. Transport and communication choices trade cost against speed and reach. Advertising builds demand, promotion triggers buying. Contract law underpins every deal. Firms grow horizontally, vertically or laterally — and consumers need protection offline and online alike.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'commerce' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'geography', 'Geography', 'science', 14, true, '["Week", "Topic", "Key content", "WAEC/NECO foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing; do not label this \"the NERDC scheme\" until seen. Some schemes place Nigeria''s relief/drainage/climate in detail, agriculture, industry, transport or world regions in SS2 Second Term instead of parts of this sequence — move whole weeks to match, and use displaced weeks as WAEC foundation. Nigerian examples are woven through so either scheme is partly served.\n2. **Facts that change:** population figures, census results, administrative counts and climate normals must be confirmed from current official sources before printing; none is asserted here as current. Worked population examples use round teaching figures for a fictional district. Heights, areas and landform examples are standard textbook approximations for teaching.\n3. **Diagrams are labelled ASCII maps, cross-sections and charts in monospace blocks**, not surveyed maps. They teach shape, labelling and relationships; students must still practise with a real atlas and topographic maps for WAEC mapwork.\n4. **Mapwork ceiling:** contour interpretation, gradient and cross-section drawing are taught to WAEC foundation level in Week 3 and examined in Week 10; full topographic-map analysis (drainage patterns, settlement siting from maps, intervisibility) belongs with continued practice through SS3.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: revision with a timed mock in WAEC style, answers and technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Rocks and minerals', '["1", "Rocks and minerals", "Igneous, sedimentary, metamorphic rocks; rock cycle; Nigerian minerals and uses", "Rock types with examples; mineral distribution"]'::jsonb, '- **Week 1 — Rocks and minerals:** Three rock families by formation with Nigerian examples; rock cycle; characteristics and uses (building, industry); minerals — metallic/non-metallic/fuels, Nigerian occurrences in outline (tin/columbite Jos Plateau, coal Enugu, limestone, crude oil/gas Niger Delta, iron ore, gold), importance and problems of mining.', 'TOPIC: Rock families, the rock cycle, Nigerian minerals

Rocks are classified by how they formed. **Igneous rocks** solidify from molten magma/lava: intrusive (cooled slowly underground, large crystals — granite, gabbro) and extrusive (cooled quickly at the surface, small crystals — basalt, pumice, obsidian). Nigeria''s basement complex is largely granite, gneiss and migmatite; the Jos Plateau carries the younger granites that host its tin and columbite, while the Biu Plateau is the classic basalt plateau. **Sedimentary rocks** form from compacted sediments laid in layers (strata), often with fossils: sandstone, limestone, shale, coal, conglomerate — the Niger Delta sedimentary basin holds oil and gas, and the Benue trough/Anambra Basin holds coal. **Metamorphic rocks** are older rocks changed by heat and pressure: limestone → marble, shale → slate, sandstone → quartzite, granite → gneiss.

```text
THE ROCK CYCLE
   magma/lava --cooling--> IGNEOUS ROCK --weathering/erosion--> SEDIMENTS
        ^                                                          |
        | melting (any rock type)                    compaction    v
   METAMORPHIC ROCK <--heat/pressure-- SEDIMENTARY ROCK
        ^                                     |
        +--- any rock buried, heated, squeezed-+
   (igneous and sedimentary rocks also melt back to magma)
```

Uses: granite and limestone for building/cement, marble for decoration, sandstone for building, clay/shale for bricks and pottery, coal for fuel, crude oil and gas for energy and petrochemicals. **Minerals** divide into metallic (iron ore, tin, columbite, gold, lead/zinc), non-metallic (limestone, kaolin, barytes, gemstones) and fuels (coal, crude oil, natural gas). Nigerian occurrences in outline: tin and columbite on the Jos Plateau; coal around Enugu; limestone at Ewekoro, Shagamu, Gboko and elsewhere for cement; iron ore at Itakpe and Ajaokuta area; crude oil and gas in the Niger Delta and offshore; gold in parts of the southwest/northwest. Verify current production status before quoting any mine as active — WAEC rewards location and importance, not production statistics.

Importance of mining: export earnings and government revenue, employment, raw materials for industry, infrastructure development around mines. Problems: environmental degradation (pits, tailings, oil spills, gas flaring in outline), health hazards, displacement of communities, price fluctuations, exhaustion of deposits, illegal mining. Remedies: environmental regulation and reclamation, diversification of the economy, local processing/value addition, community development agreements.

Summary: Igneous from cooling, sedimentary from compaction, metamorphic from heat and pressure — and the cycle turns. Sedimentary basins hold Nigeria''s fuels; mining brings revenue and environmental cost together.

Practice:
1. Classify granite, limestone, marble, basalt, shale and slate by family, giving the formation process for each family.
2. Why are crude oil and coal found in sedimentary rocks?
3. State three benefits and three problems of mining in Nigeria.

Answers:
1. Igneous: granite (intrusive), basalt (extrusive). Sedimentary: limestone, shale. Metamorphic: marble (from limestone), slate (from shale).
2. They form from buried organic remains compacted in sedimentary layers/basins.
3. Benefits: revenue/exports, jobs, industrial raw materials. Problems: land degradation/pollution, health hazards, deposit exhaustion/illegal mining.'),
(2, 'Weathering and mass movement', '["2", "Weathering and mass movement", "Mechanical, chemical, biological weathering; soil creep, landslides, mudflows; effects", "Weathering processes and landforms"]'::jsonb, '- **Week 2 — Weathering and mass movement:** Weathering versus erosion; mechanical (freeze–thaw, exfoliation/onion-skin, thermal expansion), chemical (solution, oxidation, hydrolysis, carbonation), biological; factors (climate, rock type, relief, vegetation, time); mass movement — soil creep, landslips/landslides, mudflows, rockfalls; human triggers and control.', 'TOPIC: Breakdown of rocks in place; movement of weathered material

**Weathering** is the breakdown of rocks **in place** (in situ) by atmospheric and biological agents; **erosion** is the wearing away and removal of material by moving agents (water, wind, ice). Weathering prepares material; erosion and mass movement remove it.

**Mechanical (physical) weathering** breaks rock without chemical change: **freeze–thaw** (water in cracks freezes, expands, wedges rock apart — high mountains/temperate lands); **exfoliation/onion-skin** (repeated heating/cooling peels surface layers — hot deserts and exposed granite domes, producing rounded boulders and inselberg slopes); **thermal expansion** of different minerals at different rates; salt crystallisation in coastal/desert rocks; pressure release. **Chemical weathering** changes composition, fastest in hot wet climates: **solution** (soluble minerals such as rock salt and gypsum removed in solution), **carbonation** (rainwater + CO₂ = weak carbonic acid attacking limestone — caves, sinkholes), **oxidation** (iron minerals rust — red/yellow lateritic soils), **hydrolysis** (feldspar in granite → clay). **Biological weathering:** plant roots wedging cracks, burrowing animals, decaying matter producing acids.

Factors controlling weathering: climate (hot + wet = fast chemical; hot + dry = mechanical), rock type and jointing, relief/slope, vegetation cover, time. In southern Nigeria chemical weathering dominates — deep lateritic soils; in the dry north, mechanical weathering and wind action dominate.

**Mass movement** is the downslope movement of weathered material under gravity, often aided by water: **soil creep** (slow, tilts trees and fence posts), **landslides/landslips** (rapid sliding of a mass along a slip plane — steep slopes, heavy rain, road cuttings, deforestation), **mudflows** (saturated soil flowing like liquid), **rockfalls** (blocks falling from cliffs). Human triggers: deforestation, quarrying, road construction, building on steep slopes. Control: afforestation, terracing, drainage channels, retaining walls, avoiding building on unstable slopes.

```text
EXFOLIATION (onion-skin)          LANDSLIDE
    _.-''''-._   peeled layers         trees tilted
  .''  _--_  ''.      |                    \  \  |
 |  .''    ''.  |  granite dome      _______\__\____  slope
  ''. ''----'' .''                     \  slipped mass \
    ''-....-''                        \______________\ slip plane
 rounded boulders at base            road/river at foot
```

Summary: Weathering breaks rock in place — mechanically, chemically, biologically; mass movement carries the debris downslope under gravity, from slow soil creep to destructive landslides.

Practice:
1. Distinguish weathering from erosion.
2. Explain how exfoliation and carbonation each break down rock, naming the climate where each dominates.
3. Give three causes of landslides and three control measures.

Answers:
1. Weathering: breakdown in place. Erosion: wearing away plus removal by moving agents.
2. Exfoliation: heating/cooling peels layers — hot dry/desert and exposed rock. Carbonation: weak carbonic acid dissolves limestone — hot wet limestone areas.
3. Causes: steep slopes, heavy rain saturation, deforestation/road cuttings. Control: afforestation, drainage, retaining walls/terracing, land-use planning.'),
(3, 'River landforms', '["3", "River landforms", "Erosion/transport/deposition; V-valleys, waterfalls, meanders, floodplains, deltas; gradient and cross-sections", "River course diagram; mapwork calculations"]'::jsonb, '- **Week 3 — Rivers:** Hydrological cycle in outline; erosion (hydraulic action, abrasion/corrasion, attrition, solution), transport (solution, suspension, saltation, traction), deposition; upper course (V-valley, interlocking spurs, waterfall, gorge), middle (meanders, river cliffs/slip-off slopes), lower (floodplain, levees, ox-bow lakes, delta — Niger Delta); contour gradient calculation and cross-section drawing.', 'TOPIC: Erosion, transport and deposition from source to mouth

A river **erodes** by hydraulic action (force of water), abrasion/corrasion (load scraping bed and banks), attrition (load particles colliding and rounding each other) and solution/corrosion (dissolving soluble rock). It **transports** load by solution (dissolved), suspension (fine particles carried), saltation (bouncing) and traction (rolling/sliding along the bed). It **deposits** when velocity falls — inside of meander bends, floodplains, mouths.

**Upper course** (steep gradient, vertical erosion): V-shaped valleys, interlocking spurs, rapids, **waterfalls** (hard rock band over soft rock undercut, plunge pool, gorge retreat) — e.g. Gurara and Erin-Ijesha (Olumirin) falls in Nigeria in outline. **Middle course** (lateral erosion): **meanders** — fast water on the outside bend erodes a river cliff, slow water inside deposits a slip-off slope/point bar; meanders migrate. **Lower course** (deposition): wide floodplain, **levees** (raised natural banks from flood deposits), **ox-bow lakes** (cut-off meanders), braided channels, and a **delta** at the mouth where distributaries drop load into still water — the Niger Delta, one of the world''s large deltas, built by the Niger and Benue system.

```text
RIVER LONG PROFILE AND LANDFORMS
source
  \  UPPER: V-valley, interlocking spurs, waterfall, gorge
   \____
        \___  MIDDLE: meanders (cliff outside, slip-off inside)
            \________
                     \______ LOWER: floodplain, levees,
                              ox-bow lake, delta -> sea
MEANDER CROSS-SECTION
 river cliff (erosion)        slip-off slope (deposition)
      |‾‾‾\________              __________/‾‾‾
      |     deep pool   shallow      point bar
```

**Mapwork — gradient and cross-section.** Gradient = vertical rise ÷ horizontal distance. Contours rising from 200 m to 280 m over 4,000 m on the ground give gradient 80/4,000 = **1 in 50**. Closely spaced contours = steep slope; widely spaced = gentle; V-shaped contour patterns pointing upstream mark valleys, pointing downstream mark spurs/ridges. To draw a cross-section: lay a paper strip along the line on the map, mark each contour crossing with its height, transfer to graph paper with a sensible vertical scale, plot points and join smoothly, label features (river, road, settlement) where they cross the line, and state vertical exaggeration if the vertical scale is stretched.

Summary: Rivers erode, transport and deposit; landforms change from V-valleys and waterfalls upstream to meanders, floodplains and deltas downstream. Gradient is rise over distance; cross-sections turn contours into a profile.

Practice:
1. Name the four erosion processes and four transport methods.
2. Explain with a labelled diagram how a waterfall forms and retreats.
3. Contours rise 120 m over a horizontal distance of 3,000 m. Calculate the gradient. What do widely spaced contours indicate?

Answers:
1. Hydraulic action, abrasion, attrition, solution. Solution, suspension, saltation, traction.
2. Hard rock over soft; soft undercut by erosion/plunge pool; overhang collapses; waterfall retreats upstream leaving a gorge.
3. 120/3,000 = **1 in 25**. Gentle slope.'),
(4, 'Coastal landforms', '["4", "Coastal landforms", "Wave erosion/deposition; cliffs, caves, arches, stacks, beaches, spits, lagoons; Niger Delta coast", "Coastal diagram labelling"]'::jsonb, '- **Week 4 — Coasts:** Waves (constructive/destructive), longshore drift; erosion landforms (cliff, wave-cut platform, cave, arch, stack, stump, bay/headland); deposition landforms (beach, spit, bar, tombolo, lagoon, salt marsh); Nigerian coast — barrier-lagoon (southwest), Niger Delta, coastal erosion and protection.', 'TOPIC: Wave erosion and deposition; the Nigerian coast

**Constructive waves** (low, long wavelength, strong swash, weak backwash) build beaches; **destructive waves** (steep, strong backwash) erode. **Longshore drift** moves beach material along the coast in a zigzag — swash pushes material up the beach at an angle, backwash pulls it straight down — building spits and bars in the drift direction.

**Erosion landforms:** waves attack the cliff foot (hydraulic action, abrasion, solution) cutting a notch; cliff collapses and retreats leaving a **wave-cut platform**; bays erode faster than headlands (differential erosion of soft and hard rock), leaving resistant headlands projecting between bays; cracks enlarge to **caves**, caves through a headland form an **arch**, arch roof collapses leaving a **stack**, stack erodes to a **stump**. **Deposition landforms:** **beaches** (sand/shingle), **spits** (ridge of material extending across a bay/river mouth, often with a hooked end), **bars** (spit joining two headlands, enclosing a **lagoon**), **tombolo** (bar joining island to mainland), salt marshes behind sheltered coasts.

```text
COASTAL EROSION SEQUENCE (headland)
 cliff        cave --> arch --> stack --> stump
  |‾‾‾‾\        /\        /‾‾\      | |       _ _
  |     \______/  \______/    \____| |______/   \___ wave-cut platform
  ~~~~~~~ sea ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
DEPOSITION:  headland ~~~~ spit ~~~~>  (longshore drift)
             bar across bay encloses LAGOON behind
```

Nigeria''s coast in outline: the southwest has a **barrier-lagoon coast** (long sand bars enclosing lagoons — Lagos lagoon system); the Niger Delta coast is a maze of distributaries, creeks, mangrove swamps and barrier islands; the southeast (Cross River estuary) is also low and swampy. Coastal problems: erosion threatening settlements and infrastructure (notably around Lagos and delta communities), flooding, pollution from oil activities and waste, sand mining. Protection: sea walls, groynes (trap drift), beach nourishment, mangrove restoration, land-use setbacks. Verify current projects before naming them.

Summary: Destructive waves erode cliffs into caves, arches and stacks; constructive waves and longshore drift build beaches, spits and bars. Nigeria''s coast is low — barrier-lagoon in the southwest, deltaic in the south-south.

Practice:
1. Distinguish constructive from destructive waves.
2. Describe the cave–arch–stack–stump sequence with a diagram.
3. Explain how a spit forms and name two Nigerian coastal problems with remedies.

Answers:
1. Constructive: strong swash, builds beach. Destructive: strong backwash, erodes.
2. Crack → cave by erosion; cave through headland → arch; roof collapse → stack; stack worn down → stump.
3. Longshore drift carries material along coast and deposits it across a bay/mouth. Problems: erosion, flooding/pollution. Remedies: groynes/sea walls, mangrove restoration, setbacks.'),
(5, 'Arid and glacial landforms', '["5", "Arid and glacial landforms", "Wind erosion/deposition (dunes, loess); glacial erosion/deposition in outline; harmattan/dust", "Desert landforms; comparison"]'::jsonb, '- **Week 5 — Arid and glacial:** Hot desert processes — wind erosion (deflation, abrasion), deposition (barchan/transverse/longitudinal dunes, loess), inselbergs, wadis, oases; harmattan dust and desertification link; glacial erosion (cirque/corrie, arête, pyramidal peak, U-valley, hanging valley) and deposition (moraine, drumlins, outwash) in outline with world examples.', 'TOPIC: Wind action in deserts; ice action in outline

In hot deserts, sparse vegetation and loose dry sand give wind free play. **Wind erosion:** **deflation** blows away fine particles, leaving stony desert (reg) and deflation hollows; **abrasion** sand-blasts rock into mushroom rocks and yardangs. **Wind deposition:** when wind drops, sand accumulates as **dunes** — **barchan** (crescent, horns pointing downwind, limited sand), **transverse** (ridges across wind, plentiful sand), **longitudinal/seif** (long ridges along wind direction); fine dust carried far and deposited as **loess** (fertile, e.g. in China in outline). Other desert features: **inselbergs** (isolated residual hills), **wadis** (dry valleys flooded after rare rain), **oases** (water at surface — settlement and farming), salt flats/playas. The Sahara borders Nigeria''s far north; the **harmattan** (dry dusty northeasterly wind, roughly November–February) carries dust south, lowering humidity and visibility — link back to SS1 climate.

```text
DESERT LANDFORMS
   mushroom rock        barchan dune (plan)     inselberg
      ____                  )  horns downwind        /\
     /    \   wind -->     )   wind -->             /  \
    |______|  abrasion    )    crescent           /____\
      |  |  undercut     sand accumulates     residual hill
```

**Glacial landforms (outline, world examples):** valley glaciers erode by plucking and abrasion, deepening V-valleys into **U-shaped troughs** with truncated spurs and **hanging valleys** (waterfalls where tributaries join); at the head, **cirques/corries** (armchair hollows) separated by knife-edge **arêtes** and **pyramidal peaks** (e.g. the Alps, and Kilimanjaro and Mount Kenya in East Africa — glaciers now small and retreating, landforms largely relict; verify ice extent before printing). Deposition: **moraine** (lateral, medial, terminal ridges of debris), **drumlins** (streamlined hills), outwash plains, erratics. Nigeria has no present glaciers — teach for WAEC comparison questions (river versus glacial valley; desert versus glacial deposition).

**Desertification** — land degradation in drylands — advances in Nigeria''s far north from this same wind/drought system; it is treated fully with deforestation in Week 7 (causes, effects, remedies).

Summary: Wind erodes by deflation and abrasion and deposits dunes and loess; ice carves U-valleys and cirques and dumps moraine. Desertification threatens Nigeria''s dry north.

Practice:
1. Distinguish deflation from abrasion, and barchan from longitudinal dunes.
2. Compare a river valley with a glacial valley (shape, spurs, tributaries).
3. State two features of hot-desert landscapes that make farming difficult, and one way an oasis changes settlement.

Answers:
1. Deflation removes fines; abrasion sand-blasts rock. Barchan: crescent with horns pointing downwind, limited sand. Longitudinal: long ridges parallel to the wind.
2. River: V-shape, interlocking spurs, tributaries join at grade. Glacial: U-shape, truncated spurs, hanging tributary valleys.
3. Scanty/unreliable rain, shifting sand and high evaporation; an oasis provides water, attracting settlement and irrigated farming.'),
(6, 'Soils', '["6", "Soils", "Formation factors, soil profile, Nigerian soil types, fertility, erosion and conservation", "Soil profile diagram; conservation"]'::jsonb, '- **Week 6 — Soils:** Soil formation factors (parent material, climate, organisms, relief, time — CLORPT); soil profile horizons O/A/B/C/R; Nigerian soils (lateritic/ferrallitic south, ferruginous tropical, alluvial, hydromorphic, lithosols); fertility and farming; soil erosion causes/effects and conservation (terracing, cover crops, afforestation, contour ploughing, gully control).', 'TOPIC: Soil formation, profile, Nigerian soils and conservation

**Soil** is the thin surface layer of weathered rock material mixed with organic matter, water and air, supporting plant growth. Formation factors — **CLORPT**: **C**limate (temperature/rainfall control weathering and leaching), **O**rganisms (plants, animals, microbes add humus, mix soil), **R**elief (steep slopes thin/eroded, flat land deep, valleys accumulate), **P**arent material (rock type sets texture and minerals — limestone gives fertile, granite sandy acidic soils), **T**ime (older surfaces deeper soils). Human activity now modifies all five.

```text
SOIL PROFILE (generalised)
 O  organic litter (leaves, decaying matter)
 A  topsoil: dark, humus-rich, most roots — farming layer
 B  subsoil: minerals leached down accumulate here (iron, clay)
 C  weathered parent material (rock fragments)
 R  solid bedrock (parent rock)
 Leaching: rain washes nutrients A --> B (heavy in wet south)
```

**Nigerian soils in outline:** **ferrallitic/lateritic soils** of the humid south — deep, red, heavily leached, acidic, low natural fertility once forest cleared (nutrients held in vegetation, not soil); **ferruginous tropical soils** of the savanna — less leached, moderate fertility, main grain-farming soils; **alluvial soils** along rivers/floodplains (Niger, Benue, fadama lands) — fertile, renewed by flooding; **hydromorphic soils** — waterlogged swamp soils of the delta/coast, mangrove muds; **lithosols** — thin stony soils on steep/high ground (Jos Plateau, Mambilla). Soil fertility depends on humus, nutrients (NPK), texture, structure, pH and water retention.

**Soil erosion** — sheet, rill and gully erosion (gullies are severe in parts of the southeast) — is caused by deforestation, overgrazing, bush burning, poor farming on slopes, heavy rainfall and construction. Effects: loss of fertile topsoil, falling yields, silting of rivers/dams, flooding, destruction of land and property. **Conservation:** afforestation and cover crops, contour ploughing and terracing, strip cropping and crop rotation, mulching, controlled grazing, gully reclamation (check dams, grassing), fertiliser/manure to replace nutrients, avoiding bush burning.

Summary: Climate, organisms, relief, parent material and time make soil; the profile runs O–A–B–C–R. Southern lateritic soils leach fast; savanna and alluvial soils farm better; conservation keeps topsoil in place.

Practice:
1. List the five soil-forming factors and explain two.
2. Draw and label a soil profile; state where leaching moves nutrients.
3. Why do rainforest soils lose fertility quickly after clearing? Give three conservation measures.

Answers:
1. Climate, organisms, relief, parent material, time; e.g. climate controls weathering/leaching; parent material sets texture/minerals.
2. O/A/B/C/R as diagram; leaching washes nutrients from A down to B.
3. Nutrients are stored in vegetation and recycled; heavy rain leaches exposed soil. Conservation: cover crops, contour ploughing/terracing, afforestation/rotation.'),
(7, 'Vegetation zones', '["7", "Vegetation zones", "World/Nigerian zones south–north, mangrove to Sahel, adaptation, deforestation/desertification", "Nigeria''s vegetation transect (schematic)"]'::jsonb, '- **Week 7 — Vegetation:** World biomes in outline; Nigeria south–north transect — mangrove swamp, rainforest, derived savanna, Guinea savanna, Sudan savanna, Sahel; adaptation of plants to rainfall; importance of vegetation; deforestation and desertification causes, effects, remedies; climograph reading.', 'TOPIC: Nigeria''s vegetation transect from coast to Sahel

Vegetation follows rainfall: as rainfall decreases and dry season lengthens from south to north, forest gives way to savanna and then semi-desert. World biomes in outline — equatorial rainforest, savanna, hot desert, Mediterranean, temperate forest/grassland, tundra — follow the same climate logic; WAEC depth is on Nigeria.

```text
NIGERIA VEGETATION TRANSECT (schematic — north at top, south at bottom; NOT to scale)
  SAHEL            sparse shrubs, thorn, short grass; driest far north
  SUDAN SAVANNA    short grass, scattered drought-resistant trees (acacia, baobab)
  GUINEA SAVANNA   tall grass, scattered trees (widest zone, middle belt)
  DERIVED SAVANNA  grassland where rainforest was cleared by farming/fire
  RAINFOREST       tall evergreen trees, canopy layers, lianas; wet south
  FRESHWATER SWAMP forest behind mangroves, taller, less salty
  MANGROVE SWAMP   salt-tolerant mangroves, creeks; Niger Delta/coast
        ~ ~ ~ Atlantic Ocean ~ ~ ~
Rainfall and tree height DECREASE northward; dry season LENGTHENS.
```

**Mangrove swamp:** tidal, salty, waterlogged — mangroves with breathing roots; fishing, timber, oil pollution risk. **Freshwater swamp forest** sits behind the mangroves where river water dilutes the salt — taller trees, raffia palms. **Rainforest:** high rainfall, evergreen, three canopy layers, mahogany/iroko-type hardwoods, cocoa/oil-palm/rubber farming; cleared rapidly for farms, timber, settlements. **Derived savanna:** forest destroyed by human activity, grass and fire-resistant trees remain. **Guinea savanna:** tall grasses, scattered trees, main grain/livestock zone, seasonal burning. **Sudan savanna:** shorter grass, acacia/baobab, drought-resistant crops (millet, sorghum, groundnuts in outline). **Sahel:** very short grass, thorn scrub, nomadic pastoralism, desertification front.

Plant adaptations to dryness: deep roots, small/thick waxy leaves, thorns, water-storing stems, shedding leaves in dry season, short life cycle (grasses). Importance of vegetation: food, timber, medicine, fuel, soil protection, rainfall recycling, wildlife habitat, carbon storage. **Deforestation** causes (logging, farming, fuelwood/charcoal, urbanisation, mining) and effects (erosion, flooding, climate change, biodiversity loss, desertification advance) with remedies (afforestation, reserves, alternative energy, agroforestry, enforcement) — a standard WAEC essay skeleton.

**Climograph reading:** bars show monthly rainfall, line shows temperature. From a southern station expect high rainfall most months with a short dry season; from a northern station, rain concentrated in a few mid-year months and a long dry season. Always quote figures from the graph in answers.

```text
CLIMOGRAPH SKETCH (teaching shapes only — read real data in exams)
South: rain |||||||||||  (high, most months)  temp ---- fairly steady
North: rain     ||||     (few months only)    temp --\/-- wider swing
       J F M A M J J A S O N D
```

Summary: Nigeria''s vegetation grades mangrove → rainforest → derived/Guinea/Sudan savanna → Sahel as rainfall falls northward. Deforestation and desertification squeeze the transect from both ends.

Practice:
1. List Nigeria''s vegetation zones from south to north with one characteristic each.
2. State four adaptations of savanna/Sahel plants to drought.
3. Give three causes and three effects of deforestation.

Answers:
1. Mangrove (tidal salt swamp), freshwater swamp forest, rainforest (tall evergreen), derived savanna (cleared forest), Guinea savanna (tall grass), Sudan savanna (short grass/acacia), Sahel (thorn scrub, driest).
2. Deep roots, small waxy leaves, thorns, leaf shedding/water storage.
3. Causes: logging, farming, fuelwood. Effects: erosion, flooding/climate change, biodiversity loss.'),
(8, 'Population', '["8", "Population", "Distribution and density, growth, census, migration, dependency, Nigeria''s pattern", "Density/dependency calculations; pyramid"]'::jsonb, '- **Week 8 — Population:** Distribution and density (arithmetic/physiological), factors (relief, climate, soil, water, minerals, industry, history); population growth (birth/death rates, natural increase), census uses/problems; migration — internal (rural–urban) and international, push/pull factors; age–sex structure and dependency ratio; Nigeria''s pattern in outline.', 'TOPIC: Distribution, density, growth, migration and structure

**Population distribution** is where people live; **density** is people per unit area. Arithmetic density = total population ÷ total area. Worked example (teaching figures, fictional district): population 480,000, area 1,200 km² → density = 480,000 ÷ 1,200 = **400 persons/km²**. **Physiological density** divides population by cultivated land only — higher than arithmetic density (equal only if all land is cultivated), and the better measure of pressure on farmland.

Factors affecting distribution: physical — relief (flat land denser than mountains), climate (moderate rainfall favoured), soil fertility, water supply, mineral deposits; human — industry and jobs, transport, urbanisation, government policy, history (slave trade, colonial capitals), security. Nigeria''s pattern in outline: dense southwest (Lagos–Ibadan axis), dense southeast, dense Kano and northern commercial centres, sparse middle-belt and arid far north-east areas — verify any figures from current official sources; WAEC rewards pattern and reasons, not memorised totals.

**Population growth** = births − deaths (natural increase) + net migration. High birth rates with falling death rates (better medicine, sanitation, food) produce rapid growth — Nigeria''s situation in outline — straining schools, housing, jobs and land, though a young population is also a future workforce and market. **Census** — official counting of population — is needed for planning schools, hospitals, constituencies and revenue allocation; problems include cost, difficult terrain, illiteracy, suspicion/politicisation of figures, nomadic populations.

**Migration:** internal (rural–urban, rural–rural, urban–urban, return) and international (emigration/immigration). **Push factors** (unemployment, land shortage, poor services, insecurity, drought) drive people out; **pull factors** (jobs, education, amenities, higher wages) attract them. Rural–urban migration swells cities while draining villages of young labour, though remittances flow back.

**Age–sex structure** is shown by a **population pyramid**: broad base = many children/high birth rate; narrow top = few elderly. **Dependency ratio** = (children + elderly) ÷ working-age population × 100. Teaching example: children 180,000, elderly 60,000, working age 360,000 → (240,000 ÷ 360,000) × 100 = **66.7%** — every 100 workers support about 67 dependants.

```text
POPULATION PYRAMID (teaching shape: young population)
Age 65+        ##  ##
Age 45-64     ####  ####
Age 25-44   ########  ########
Age 15-24  ##########  ##########
Age 0-14  ##############  ##############   broad base = high birth rate
          males          females
Dependency = (0-14 + 65+) / (15-64) x 100
```

Summary: Density is population over area; distribution follows physical and human factors. Growth comes from natural increase and migration; pyramids and dependency ratios show the burden structure.

Practice:
1. A district has 750,000 people on 2,500 km². Calculate arithmetic density.
2. State three push and three pull factors in rural–urban migration.
3. Children 200,000, elderly 50,000, working age 500,000. Calculate the dependency ratio and interpret it.

Answers:
1. 750,000 ÷ 2,500 = **300 persons/km²**.
2. Push: unemployment, land shortage, poor services. Pull: jobs, education, amenities.
3. 250,000 ÷ 500,000 × 100 = **50%** — 50 dependants per 100 workers.'),
(9, 'Settlement and urbanisation', '["9", "Settlement and urbanisation", "Rural/urban settlement types and patterns, functions, urbanisation causes/problems/solutions", "Settlement patterns; urban problems"]'::jsonb, '- **Week 9 — Settlement and urbanisation:** Rural settlement types (dispersed, nucleated, linear) and factors; urban settlement, site/situation, functions (administrative, commercial, industrial, port, educational); urbanisation — causes, problems (housing, congestion, unemployment, sanitation, crime), solutions (planning, rural development, satellite towns); conurbation/megalopolis in outline.', 'TOPIC: Rural and urban settlements; growth of towns

A **settlement** is a place where people live. **Rural settlements** are small, agriculture-based: **dispersed** (scattered farmsteads — abundant land, water everywhere), **nucleated/clustered** (houses grouped around a centre — defence, water point, market), **linear** (along roads/rivers/coasts). Site factors: water, fertile soil, defence, route junction, mineral deposits. **Urban settlements** are larger, with non-agricultural functions: administrative (capital cities), commercial, industrial, port, educational, mining towns — most Nigerian cities combine several. **Site** is the exact ground occupied; **situation** is position relative to surroundings (routes, region) — situation usually decides growth.

**Urbanisation** is the increasing proportion of population living in towns, and the growth of towns themselves. Causes: rural–urban migration (push/pull factors, Week 8), natural increase in towns, industrialisation and job concentration, administrative/commercial functions, better amenities and education. Nigeria''s urbanisation is rapid in outline — verify rates from current sources.

Problems of rapid urbanisation: housing shortage and slums/informal settlements, congestion and transport breakdown, unemployment and underemployment, inadequate water/sanitation/waste disposal, crime and social strain, pressure on schools and hospitals, environmental pollution and flooding from blocked drainage. Solutions: urban planning and enforcement, low-cost housing, public transport investment, water/sanitation infrastructure, industrial decentralisation and rural development (roads, electricity, agro-processing) to reduce push factors, satellite/new towns, slum upgrading rather than demolition alone.

```text
SETTLEMENT PATTERNS (plan view)
Dispersed:    .     .        Nucleated:     . . .
      .          .                .  [market]  .
   .        .                        . . .
Linear:  . . . . . . . . .   (along road / river)
         ============ road ============
```

Summary: Rural patterns are dispersed, nucleated or linear; towns grow by function and situation. Urbanisation brings opportunity and strain together; solutions must develop both city and countryside.

Practice:
1. Distinguish dispersed from nucleated settlement and give one factor favouring each.
2. State four causes and four problems of rapid urbanisation in Nigeria.
3. Distinguish site from situation with an example.

Answers:
1. Dispersed: scattered farmsteads, abundant land/water. Nucleated: clustered around centre, defence/water/market.
2. Causes: migration, natural increase, industrialisation, amenities. Problems: housing/slums, congestion, unemployment, sanitation.
3. Site: exact ground (e.g. river bank). Situation: relative position (e.g. junction of trade routes serving a region).'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper with mapwork, answers, technique", "WAEC/NECO rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision, timed original mock including mapwork calculations, full answers and WAEC/NECO technique.', 'TOPIC: Whole-term integration — timed WAEC/NECO-style mock with mapwork

No new topic. Sit timed (2 hours), closed book, labelled diagrams throughout, then mark and rework lost marks.

**Section A — Short answers (3 marks each)**
1. Classify granite, limestone and marble by rock family.
2. Distinguish weathering from erosion.
3. Name two upper-course and two lower-course river landforms.
4. What is longshore drift?
5. List Nigeria''s vegetation zones from south to north.
6. Define arithmetic density and dependency ratio.

**Section B — Essays (answer four of Q7–Q11, 15 marks each; Q12 mapwork compulsory, 15 marks; paper total 93 marks)**
7. Describe the formation of a waterfall and a delta, with labelled diagrams.
8. Explain coastal erosion landforms from cave to stump, and two problems of Nigeria''s coast with remedies.
9. Discuss soil formation factors and soil conservation measures in Nigeria.
10. Examine factors affecting population distribution in Nigeria and the effects of rapid population growth.
11. Discuss causes, problems and solutions of rapid urbanisation.
12. **Mapwork and calculations (compulsory):** Contours on a map rise from 150 m to 270 m over a ground distance of 2,400 m. (a) Calculate the gradient. (b) A district of 900 km² holds 360,000 people — calculate density. (c) Children 150,000, elderly 30,000, working age 300,000 — calculate dependency ratio. (d) State what closely spaced contours and V-shaped contours pointing upstream indicate.

**Model answer points**
1. Igneous (intrusive), sedimentary, metamorphic.
2. Breakdown in place versus wearing away and removal.
3. Upper: V-valley, waterfall (also interlocking spurs, gorge). Lower: floodplain, delta (also levees, ox-bow lake).
4. Zigzag movement of beach material along the coast by swash and backwash.
5. Mangrove, freshwater swamp forest, rainforest, derived savanna, Guinea savanna, Sudan savanna, Sahel.
6. Population ÷ area; (children + elderly) ÷ working age × 100.
7. Hard-over-soft rock, undercutting, plunge pool, retreat/gorge; deposition at mouth, distributaries, Niger Delta example; diagrams labelled.
8. Cave → arch → stack → stump sequence; erosion/flooding/pollution; groynes, sea walls, mangrove restoration, setbacks.
9. CLORPT factors explained; erosion causes; terracing, contour ploughing, cover crops, afforestation, rotation.
10. Relief, climate, soil, water, minerals, industry, history; growth strains services/jobs/land, young workforce/market benefits.
11. Migration push/pull, natural increase, industrialisation; housing, congestion, unemployment, sanitation; planning, rural development, infrastructure, satellite towns.
12. (a) Rise 120 m ÷ 2,400 m = **1 in 20**. (b) 360,000 ÷ 900 = **400 persons/km²**. (c) 180,000 ÷ 300,000 × 100 = **60%**. (d) Steep slope; a valley.

**Examination technique:** Every landform answer needs a labelled diagram and a Nigerian/world example. "Describe" wants what/where; "explain" wants process; "discuss" wants both sides. Quote figures from graphs/maps in mapwork. Never assert population totals from memory — describe pattern and reasons.

**Term summary:** Rocks cycle through igneous, sedimentary and metamorphic forms. Weathering and mass movement prepare and move debris; rivers, waves, wind and ice carve and deposit landforms. Soils and vegetation follow climate south to north. Population and settlement patterns reflect physical opportunity and human pull — and urbanisation tests both.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'geography' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'agricultural-science', 'Agricultural Science', 'agriculture', 15, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary Agricultural Science, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Agriculture.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical requirements and permitted materials from the current syllabus.\n- **Local values:** seed rates, spacings, fertiliser doses, stocking rates and prices in examples are teaching illustrations — confirm against current extension/research recommendations and local prices before farm use. Never apply chemical doses from notes without label/extension guidance.\n- **Calculations verified** in this source (plant population, fertiliser quantity, feed, profit, depreciation); students show formula, substitution, answer with unit.\n- **Animal welfare and environment:** humane handling, biosecurity, safe manure/chemical disposal away from water sources throughout.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Soil and water conservation; soil testing', '["1", "Soil and water conservation; soil testing", "Explain erosion control; interpret pH/NPK; calculate fertiliser needs", "Soil sampling/pH test", "Soil kit, samples"]'::jsonb, '- **Week 1 — Soil/water:** Erosion types/control, conservation structures, irrigation/drainage, soil sampling, pH, fertiliser calculations. Activities: Soil tests. Resources: Kit.', 'TOPIC: Erosion control, irrigation and drainage, soil sampling and fertiliser calculation

Meaning: Soil conservation protects soil from erosion and exhaustion. Soil testing measures pH and nutrients so fertiliser is applied by need, not guesswork.

Erosion and conservation:
1. Erosion agents: water (splash, sheet, rill, gully) and wind. Causes: deforestation, bush burning, overgrazing, cultivation up-down slope, bare soil in heavy rain. Effects: topsoil and nutrient loss, gullies, silted streams/dams, flooding, falling yields.
2. Agronomic control: cover crops/mulching, contour farming (ridges across slope), strip cropping, crop rotation, intercropping, agroforestry (trees with crops), minimum tillage, grass strips/vegetative barriers.
3. Mechanical/structural control: terraces on steep land, contour bunds, diversion ditches, check dams in gullies, windbreaks/shelter belts against wind erosion.
4. Water management: irrigation supplies water in dry season (surface/furrow, sprinkler, drip — drip most efficient, costly); drainage removes excess (surface drains, ridges/mounds in wet areas, subsurface pipes). Waterlogging starves roots of oxygen; drought stops growth. Rainwater harvesting and mulching conserve moisture.

Soil testing and fertiliser calculations:
1. Sampling: take many sub-samples in zigzag across field at plough depth (0–15/20 cm), mix, quarter down to about 0.5–1 kg, label field/date/crop, send to laboratory. Avoid unusual spots (old manure heap, fence line) or sample separately.
2. pH scale: below 7 acidic, 7 neutral, above alkaline. Most crops prefer pH 5.5–7.0, though specific crops differ (tea acid-tolerant, legumes near neutral). Acid soil: lime (CaCO₃) raises pH, improves nutrient availability. Alkaline/sodic: gypsum and organic matter outline. Legumes and nutrient uptake suffer in strongly acid soil; aluminium toxicity increases.
3. Fertiliser grades: NPK 15-15-15 means 15% N, 15% P₂O₅, 15% K₂O by mass. Urea 46% N; SSP about 18% P₂O₅; MOP about 60% K₂O (teaching values — check bag label).
4. Worked example: need 60 kg N/ha using urea (46% N). Urea required = 60 ÷ 0.46 = 130.4 kg/ha ≈ 130 kg/ha. For 0.5 ha: 65 kg. Verified.
5. Worked example: 200 kg NPK 15-15-15 supplies N = 0.15 × 200 = 30 kg N (likewise 30 kg P₂O₅, 30 kg K₂O). Verified.
6. Organic matter: manure/compost improves structure, water holding, nutrient supply and biology; apply well-rotted, incorporate before planting, keep away from water sources when storing.

**Labelled diagram 1 — contour farming on slope:**
```text
   hill top
      \  ridge ---- contour line (across slope) ----
       \    crop row ==============================
        \     grass strip ~~~~~~~~~~~~~~~~~~~~~~~~~
         \      ridge ==============================
          \_______ valley / stream (protected by buffer)
   water slowed, soil trapped; never ridge up-and-down slope
```

**Labelled diagram 2 — zigzag soil sampling:**
```text
   field boundary +------------------------------+
                  | x\        /x\        /x      |
                  |   \      /   \      /       |
                  |    \    /     \    /        |
                  |     x--/       x--/          |
                  +------------------------------+
   walk W/zigzag traverse; x = sub-sample points on traverse
   mix sub-samples, quarter down, label, send to laboratory
```

| Method | Controls | Example |
|---|---|---|
| Cover/mulch | Splash/sheet erosion | Mucuna, straw mulch |
| Contour ridges | Runoff on slope | Hillside yam/maize |
| Terraces/bunds | Steep-land erosion | Highland farms |
| Windbreaks | Wind erosion | Neem belts, north |
| Drip irrigation | Water waste | Vegetable enterprise |

Summary: Cover, contours, structures and windbreaks stop erosion; soil testing and grade arithmetic target fertiliser and lime by need.

Practice:
1. State four causes and four controls of soil erosion.
2. Need 45 kg N/ha from urea 46% N. Calculate urea per hectare.
3. How much K₂O in 150 kg NPK 20-10-10?
4. Why sample soil in zigzag with many sub-samples?

Answers:
1. Causes: deforestation, burning, overgrazing, up-down slope cultivation, bare soil. Controls: cover crops, contour farming, terraces/bunds, windbreaks, mulching, rotation (any four each).
2. 45 ÷ 0.46 = 97.8 ≈ 98 kg/ha.
3. 0.10 × 150 = 15 kg K₂O.
4. To represent whole field variation; single spot misleads fertiliser/lime decisions.'),
(2, 'Cereal and legume enterprises', '["2", "Cereal and legume enterprises", "Plan maize/rice and cowpea/groundnut production; population sums", "Plot measurement", "Tapes, seeds"]'::jsonb, '- **Week 2 — Cereals/legumes:** Maize, rice, cowpea, groundnut: ecology, varieties, planting, management, harvest, population/yield sums. Activities: Plot work. Resources: Tapes.', 'TOPIC: Maize, rice, cowpea and groundnut production

Meaning: Cereals (maize, rice, sorghum, millet) supply energy foods; legumes (cowpea, groundnut, soybean) supply protein and fix atmospheric nitrogen through root-nodule bacteria.

Maize and rice:
1. Maize: warm climate, well-drained fertile loam, rainfall well distributed. Improved/hybrid varieties, seed treatment, spacing teaching example 75 cm × 25 cm (one plant/stand after thinning) or 75 cm × 50 cm two plants. Basal NPK at planting/2 weeks, urea top-dress at knee height; weed early (first 6 weeks critical); pests: stem borer, armyworm, weevils in store; diseases: streak virus, downy mildew, smut. Harvest when husks dry, grains hard; dry to safe moisture, store in cribs/silos with approved protection.
2. Plant population formula: plants/ha = 10,000 m² ÷ (row spacing m × plant spacing m) × plants per stand. Worked example: 0.75 m × 0.25 m, one plant: 10,000 ÷ 0.1875 = 53,333 plants/ha. Verified.
3. Rice: swamp/lowland (flooded) and upland types. Nursery then transplanting at 20 cm × 20 cm teaching spacing, or direct seeding. Water control, levelling/bunding, fertiliser split doses, bird scaring at grain filling, harvest when panicles golden, thresh, winnow, parboil/mill. Pests: stem borers, birds, rodents; diseases: blast, bacterial blight.
4. Worked example: rice spacing 0.20 × 0.20 m: hills/ha = 10,000 ÷ 0.04 = 250,000 hills/ha (at 2–3 seedlings/hill, seedling need is 500,000–750,000/ha). Verified.

Cowpea and groundnut:
1. Cowpea: drought-tolerant legume, fixes nitrogen, protein-rich grain and leaves. Spacing teaching example 60 cm × 30 cm; inoculation rarely needed where cowpea grown before; phosphorus fertiliser helps nodulation. Pests: aphids, thrips, pod borers, storage weevils (bruchids — store in airtight containers, solar/heat treatment outline). Harvest pods dry, thresh carefully.
2. Groundnut: sandy loam, calcium for pod filling (gypsum at flowering where advised), spacing teaching example 60 cm × 15–20 cm, earthing up, harvest when leaves yellow and pods mature, dry thoroughly to prevent aflatoxin mould — never eat/store mouldy groundnuts. Products: oil, cake for feed, snacks.
3. Rotation value: legume after cereal restores nitrogen, breaks pest cycles. Intercropping maize + cowpea spreads risk, covers soil, uses land fully — manage competition for light/water.
4. Worked example: maize yield 3.0 t/ha on 2.5 ha = 7.5 t total. At teaching price ₦400,000/t, gross revenue = 7.5 × 400,000 = ₦3,000,000 (illustrative price only). Verified arithmetic.

**Labelled diagram 1 — maize spacing/population:**
```text
   row spacing 75 cm
   |<--------------->|
   o       o       o      o = plant stand, 25 cm within row
   o       o       o
   population = 10,000 / (0.75 x 0.25) = 53,333 plants/ha
```

**Labelled diagram 2 — cereal–legume rotation:**
```text
   Year 1: MAIZE (heavy nitrogen feeder)
      |
   Year 2: COWPEA (fixes nitrogen, breaks pests)
      |
   Year 3: MAIZE or yam on improved soil
```

| Crop | Family value | Key management | Major pest/problem |
|---|---|---|---|
| Maize | Energy, feed | Early weeding, N fertiliser | Stem borer, armyworm |
| Rice | Staple grain | Water control, bird scaring | Birds, blast |
| Cowpea | Protein, N-fixation | Pod pest control, dry storage | Bruchid weevils |
| Groundnut | Oil, protein | Calcium, thorough drying | Aflatoxin mould |

Summary: Cereals need nitrogen and early weed control; legumes fix nitrogen and supply protein; population and yield calculations plan seed and revenue.

Practice:
1. Calculate population: spacing 60 cm × 30 cm, one plant/stand.
2. Why rotate cowpea with maize?
3. State three reasons for drying groundnuts thoroughly.
4. Yield 2.4 t/ha on 1.5 ha: total yield?

Answers:
1. 10,000 ÷ (0.60 × 0.30) = 10,000 ÷ 0.18 = 55,556 plants/ha.
2. Cowpea fixes nitrogen for maize, breaks pest/disease cycles, improves soil cover/organic matter.
3. Prevent mould/aflatoxin, storage pests, germination/rotting; keep quality/price.
4. 2.4 × 1.5 = 3.6 t.'),
(3, 'Root/tuber, vegetable and tree crops', '["3", "Root/tuber, vegetable and tree crops", "Plan yam/cassava, tomato/pepper, cocoa/oil palm enterprises", "Farm visit/charts", "Charts, specimens"]'::jsonb, '- **Week 3 — Roots/vegetables/tree crops:** Yam, cassava, tomato, pepper, okra outline, cocoa, oil palm, citrus outline. Activities: Specimens. Resources: Charts.', 'TOPIC: Yam, cassava, tomato, pepper, cocoa and oil palm

Meaning: Root/tuber crops store starch underground; vegetables give quick income and vitamins; tree crops are long-term perennial investments.

Yam and cassava:
1. Yam: propagated by setts/minisetts, mounds/ridges, staking vines, fertile soil, long season (7–12 months by variety). Minisett technique multiplies seed yam. Pests/diseases: yam beetles, nematodes, anthracnose, mosaic virus. Harvest carefully to avoid bruising; store in barns, ventilated, inspect and remove rotting tubers.
2. Cassava: stem cuttings (mature stems, 15–25 cm, several nodes), spacing teaching example 1 m × 1 m = 10,000 plants/ha. Drought tolerant, grows in poorer soils, harvest 9–18 months. Products: garri, fufu, flour, starch, chips, ethanol outline. Bitter varieties contain cyanide compounds — proper processing (grating, fermenting, pressing, roasting) makes safe; never eat raw bitter cassava. Diseases: cassava mosaic virus (whitefly vector, resistant varieties, clean cuttings), bacterial blight.
3. Worked example: cassava fresh yield 20 t/ha; garri recovery teaching figure 25% gives 5.0 t garri/ha. Verified (recovery varies by variety/process).

Vegetables and tree crops:
1. Tomato/pepper: nursery raising (4–6 weeks), transplanting in cool hours, spacing teaching examples tomato 60 cm × 50 cm, pepper 60 cm × 40 cm; staking tomato, mulching, regular water, fertiliser split, pest/disease control (fruit borers, wilts, blights), harvest at breaker/ripe stage for market distance, handle gently — perishable, plan market before planting. Okra, leafy vegetables (amaranth, fluted pumpkin) give repeated harvests.
2. Worked example: tomato population 0.60 × 0.50 m: 10,000 ÷ 0.30 = 33,333 plants/ha. Verified.
3. Cocoa: forest-zone perennial, shade when young, spacing teaching example 3 m × 3 m (1,111 trees/ha: 10,000 ÷ 9 = 1,111). Pruning, black pod disease control (sanitation, approved fungicide by adults), harvest ripe pods, ferment beans in heaps/boxes (flavour), dry, bag. Income delayed 3–5 years, then decades.
4. Oil palm: spacing teaching example 9 m triangular: palms/ha = 10,000 ÷ (9 × 9 × 0.866) ≈ 143 palms/ha. Fresh fruit bunches harvested ripe (loose fruits), processed to palm oil and kernels; by-products palm kernel cake, fibre, shell fuel. Other tree crops: citrus (budded seedlings), mango, cashew, rubber, kola — plan land tenure and waiting period.
5. Enterprise choice factors: land tenure, capital, labour, market distance/perishability, water, risk, waiting period, family food needs.

**Labelled diagram 1 — cassava processing to garri:**
```text
   harvest roots -> peel -> wash -> grate -> ferment/press (remove cyanide water)
        -> sieve -> roast/fry -> GARRI (dry, store airtight)
   proper processing makes bitter cassava safe
```

**Labelled diagram 2 — tree crop spacing:**
```text
   cocoa 3 m x 3 m:   o-----o-----o     10,000/9 = 1,111 trees/ha
                       |     |     |
                       o-----o-----o
   oil palm 9 m triangular: about 143 palms/ha, canopy room for decades
```

| Enterprise | Cycle | Cash flow | Key risk |
|---|---|---|---|
| Tomato/pepper | 2–4 months | Quick, perishable | Price crash, wilt |
| Cassava | 9–18 months | Flexible harvest | Mosaic, processing labour |
| Yam | 7–12 months | Seasonal, storable | Seed cost, beetles |
| Cocoa/oil palm | Years–decades | Delayed then steady | Disease, price, tenure |

Summary: Tubers store energy, vegetables turn cash quickly but perish, tree crops reward patience; spacing/population sums and safe processing decide profit.

Practice:
1. Cassava at 1 m × 0.8 m: population/ha?
2. Why must bitter cassava be processed before eating?
3. Cocoa at 3 m × 3 m on 2 ha: number of trees?
4. State three factors in choosing vegetable enterprise near a city.

Answers:
1. 10,000 ÷ 0.8 = 12,500 plants/ha.
2. Contains cyanide compounds; grating/fermenting/pressing/roasting removes them.
3. 1,111 × 2 = 2,222 trees.
4. Market demand/price, water for irrigation, transport/perishability, labour, input cost (any three).'),
(4, 'Crop improvement, seed and mechanisation', '["4", "Crop improvement, seed and mechanisation", "Explain breeding, seed certification, machinery choice and costing", "Seed germination test", "Seeds, charts"]'::jsonb, '- **Week 4 — Improvement/mechanisation:** Selection, hybridisation, biotechnology outline, seed classes/certification, tractor/implements, hire vs own. Activities: Germination test. Resources: Seeds.', 'TOPIC: Plant breeding, seed certification, biotechnology outline and farm machinery choice

Meaning: Crop improvement develops varieties with higher yield, quality, pest/disease resistance and adaptation. Mechanisation uses machines to do farm work faster and more timely.

Crop improvement and seed:
1. Methods: introduction of varieties, selection (mass/pure-line), hybridisation (crossing parents, hybrid maize vigour), mutation breeding outline, tissue culture (disease-free cassava/banana plantlets), genetic modification outline (genes transferred for insect resistance/drought tolerance — regulated, debated; follow national biosafety rules).
2. Seed classes: breeder seed → foundation seed → certified seed → farmer-saved seed. Certification checks varietal purity, germination, moisture, weed/disease seeds; labelled bags show variety, germination %, date. Quality seed gives uniform, vigorous stands.
3. Germination test: 100 seeds on moist paper/cloth, count normal seedlings after set days. Worked example: 88 germinate of 100 = 88% germination. Seed rate adjustment: if target needs 20 kg/ha at 100%, at 88% use 20 ÷ 0.88 = 22.7 kg/ha. Verified.
4. Seed storage: dry (low moisture), cool, airtight containers, away from pests; test before planting season.

Mechanisation:
1. Operations mechanised: land clearing/preparation (plough, harrow, ridger), planting (seed drill/planter), weeding (cultivator, herbicide sprayer), harvesting (combine harvester, thresher), processing (mills, graters), transport (tractor trailer, pickup).
2. Advantages: timeliness, larger area, reduced drudgery, uniform planting depth/spacing, higher yield. Limitations: purchase/hire cost, fuel, repairs/spare parts, operator skill, small fragmented plots, soil compaction when wet/heavy.
3. Own vs hire decision: compare annual ownership cost (depreciation, interest, repairs, fuel, operator) with hire charges × hectares/days. Cooperatives and hire-service centres spread cost.
4. Worked example (depreciation straight line): machine cost ₦12,000,000, scrap ₦2,000,000, life 10 years. Annual depreciation = (12,000,000 − 2,000,000) ÷ 10 = ₦1,000,000/year. Verified (illustrative prices).
5. Worked example (work rate): tractor ploughs 0.5 ha/hour; 6 ha needs 6 ÷ 0.5 = 12 hours. At hire ₦80,000/ha, cost = 6 × 80,000 = ₦480,000. Verified arithmetic, illustrative rate.
6. Safety: guards on moving parts/PTO, no riders on implements, trained operators only, switch off before unblocking, protective clothing for spraying (adults).

**Labelled diagram 1 — seed multiplication chain:**
```text
   breeder seed -> foundation seed -> CERTIFIED seed -> farmer field
   (research)      (multiplication)   (tested, labelled)  (quality stand)
   each step: purity + germination + moisture checked
```

**Labelled diagram 2 — tractor and implements:**
```text
        [TRACTOR]---- plough (turn soil)
              |----- harrow (break clods, level)
              |----- ridger (make ridges)
              |----- planter (seed at spacing/depth)
              +----- trailer (transport)
```

| Improvement aim | Example | Benefit |
|---|---|---|
| Yield | Hybrid maize | More grain/ha |
| Resistance | Mosaic-resistant cassava | Stable yield |
| Quality | High-lysine maize outline | Better nutrition |
| Earliness | Early cowpea | Escapes drought/pests |

Summary: Breeding and certified seed raise yield potential; mechanisation delivers timeliness where economics and plot size justify own/hire choices.

Practice:
1. Germination 75 of 100 seeds. Percentage? Seed needed if standard rate 24 kg/ha at 100%?
2. Machine ₦8,000,000, scrap ₦1,000,000, life 7 years. Annual depreciation?
3. State three advantages and three limitations of mechanisation.
4. List seed classes in order.

Answers:
1. 75%. Rate = 24 ÷ 0.75 = 32 kg/ha.
2. (8,000,000 − 1,000,000) ÷ 7 = ₦1,000,000/year.
3. Timeliness, area, less drudgery, uniformity; cost, repairs, skill, fragmentation, compaction (any three each).
4. Breeder → foundation → certified → farmer-saved.'),
(5, 'Pasture, forage and rangeland', '["5", "Pasture, forage and rangeland", "Establish/manage pasture; make hay/silage; rotational grazing", "Forage identification", "Forage samples"]'::jsonb, '- **Week 5 — Pasture/forage:** Grasses/legumes, establishment, grazing systems, hay/silage making, rangeland improvement. Activities: Identification. Resources: Samples.', 'TOPIC: Forage grasses and legumes, grazing systems, hay and silage

Meaning: Pasture is land grown with grasses/legumes for grazing. Forage is feed from grasses, legumes and browse. Rangeland is extensive natural grazing land, mainly in drier zones.

Forage plants and establishment:
1. Grasses: Guinea grass, elephant/Napier grass, Rhodes grass, signal grass, star grass, Gamba grass (northern rangeland). Legumes: Centrosema, Stylosanthes (stylo), Pueraria (tropical kudzu), Leucaena/Gliricidia browse trees. Legumes add protein and fix nitrogen; grass–legume mixtures balance energy/protein and soil fertility.
2. Establishment: clear, plough/harrow, sow seed or plant cuttings/splits at rains, fertiliser (phosphorus for legumes), weed young pasture, rest until established before grazing, fence paddocks, provide water/shade.
3. Management: rotational grazing (move animals between paddocks, rest regrowth), strip grazing with movable fence, zero grazing/cut-and-carry (stall feeding — manure collected, labour high), deferred grazing (rest in growing season, graze dry season), stocking rate matched to forage (overstocking → overgrazing, bare soil, erosion, poor animals).
4. Worked example: paddock 2 ha carries 10 cattle for 7 days, then rest. Stocking during grazing = 10 ÷ 2 = 5 cattle/ha for that week; with 4 paddocks rotation cycle = 28 days, each paddock rests 21 days. Verified.

Hay, silage and rangeland:
1. Hay: cut grass at early flowering, dry quickly in sun (turning), bale/store dry under roof. Quality falls if rained on or over-mature (stemmy, low protein).
2. Silage: chop green forage, pack tightly in pit/bunker/drum excluding air, seal; fermentation produces lactic acid preserving feed. Feed out gradually, reseal face. Mouldy silage discarded.
3. Dry-season strategies: hay/silage reserves, crop residues (maize stover, groundnut haulms), browse trees, concentrate supplements, early destocking/sale before animals lose condition.
4. Rangeland improvement: reseeding legumes, bush clearing/control burning (managed, legal, firebreaks), water points spaced to spread grazing, veterinary care, agreed grazing reserves/routes reducing farmer–herder conflict.
5. Worked example: cow eats dry matter about 2.5% of body weight daily (teaching figure). 400 kg cow: 0.025 × 400 = 10 kg dry matter/day. If hay is 90% dry matter, hay needed = 10 ÷ 0.90 = 11.1 kg/day. Verified.

**Labelled diagram 1 — rotational grazing:**
```text
   +----------+----------+----------+----------+
   | PADDOCK1 | PADDOCK2 | PADDOCK3 | PADDOCK4 |
   | grazing  | resting  | resting  | ready    |
   +----------+----------+----------+----------+
   move herd weekly; each paddock rests and regrows
```

**Labelled diagram 2 — silage pit:**
```text
      soil/plastic seal (airtight)
   =================================
   chopped forage packed tight, no air pockets
   fermentation -> lactic acid -> preserved silage
   =================================  pit walls/floor
```

| Feed | Making | Season value |
|---|---|---|
| Fresh pasture | Graze/cut in rains | High quality, cheap |
| Hay | Cut, sun-dry, store | Dry-season roughage |
| Silage | Chop, pack, seal, ferment | Juicy dry-season feed |
| Crop residues | Collect after harvest | Filler, needs supplement |

Summary: Grass–legume pastures, rotational grazing at right stocking rate, and hay/silage reserves carry ruminants through dry season.

Practice:
1. Why mix legumes with grasses in pasture?
2. Distinguish hay from silage making.
3. 300 kg cow, dry matter intake 2.5% body weight. Daily dry matter?
4. State three effects of overgrazing.

Answers:
1. Legumes add protein and fix nitrogen, improving feed and soil; grasses give bulk/energy.
2. Hay: cut and dried in sun, stored dry. Silage: chopped green, packed airtight, fermented by lactic acid.
3. 0.025 × 300 = 7.5 kg/day.
4. Bare soil/erosion, weed invasion, poor animal growth/milk, pasture degradation (any three).'),
(6, 'Advanced animal enterprises', '["6", "Advanced animal enterprises", "Dairy/beef, small ruminant and poultry enterprise management", "Records exercise", "Record books, charts"]'::jsonb, '- **Week 6 — Animal enterprises:** Dairy/beef, goat/sheep, poultry layers/broilers enterprise indicators and records. Activities: Records. Resources: Books.', 'TOPIC: Dairy and beef cattle, small ruminants and poultry enterprise management

Meaning: Enterprise management combines breeding, feeding, health, housing and records to produce milk, meat, eggs or breeding stock profitably and humanely. (Detailed species systems are in Livestock Farming; here the enterprise indicators.)

Dairy, beef and small ruminants:
1. Dairy: breeds/crosses (Friesian crosses, White Fulani improved), clean milking (wash hands/udder, strip cup check, clean containers, cool milk quickly), mastitis prevention (teat dipping, dry-cow care by veterinary advice), feeding for yield (forage + concentrate by production), records per cow (yield, calving, service). Milk is perishable — collection/chilling/processing plan essential.
2. Beef/fattening: buy/store cattle, feedlot finishing on forage + concentrate, body condition scoring, weighing, target market weight/festival demand timing. Worked example: steer gains 0.8 kg/day for 90 days: gain = 72 kg. If feed cost ₦1,500/day, feed cost = ₦135,000; cost per kg gain (feed only) = 135,000 ÷ 72 = ₦1,875/kg. Verified arithmetic, illustrative prices — cost per kg gain must be below sale price per kg for profit.
3. Goats/sheep: West African Dwarf (trypanotolerant, humid zone), Red Sokoto, Yankasa, Uda. Housing raised slatted floors in wet areas, browse + supplementary feed, deworming/vaccination programme by veterinary advice, controlled breeding, kid/lamb care, marketing by weight/condition not guess.
4. Records and indicators: birth/weaning weights, mortality %, calving/kidding interval, feed conversion, cost per litre/kg/dozen eggs, gross margin per animal.

Poultry enterprise:
1. Layers: point-of-lay pullets, lighting programme, layer mash with calcium (shell quality), nest boxes, egg collection twice daily, records: hen-day production % = eggs ÷ hens present × 100. Worked example: 180 eggs from 200 hens in a day = 90% hen-day production. Verified.
2. Broilers: day-old chicks, brooding heat first weeks, starter/finisher feeds, all-in/all-out batches, target weight 6–8 weeks, feed conversion ratio FCR = feed eaten ÷ liveweight gain. Worked example: bird eats 3.6 kg feed, gains 1.8 kg: FCR = 3.6 ÷ 1.8 = 2.0. Verified. Lower FCR is better.
3. Health/biosecurity: vaccination schedule (Newcastle, Gumboro etc. by veterinary/extension advice), clean water, litter dry, visitors restricted, dead birds disposed safely by adults, never sell sick birds.
4. Worked example: 500 broilers, mortality 4%: deaths = 20, survivors 480. At 1.8 kg average, total liveweight = 864 kg. Verified.

**Labelled diagram 1 — enterprise record flow:**
```text
   births/purchases -> feeding/health records -> production (milk/eggs/gain)
          |                                            |
          +---------- costs vs revenue = gross margin -+
   decisions: cull poor producers, adjust feed, time sales
```

**Labelled diagram 2 — layer house essentials:**
```text
   roof (cool, ventilated)  =====================
   perches / cages          nest boxes (dark, clean)
   feeders (layer mash)     drinkers (clean water)
   litter dry / droppings removed; eggs collected twice daily
```

| Indicator | Formula | Good direction |
|---|---|---|
| Hen-day production | eggs ÷ hens × 100 | Higher |
| FCR (broiler) | feed ÷ gain | Lower |
| Mortality % | deaths ÷ started × 100 | Lower |
| Daily gain | weight gain ÷ days | Higher (economic) |

Summary: Dairy, beef, small-ruminant and poultry enterprises are judged by recorded indicators — yield, FCR, mortality, cost per unit — not by appearance.

Practice:
1. 240 eggs from 300 hens/day: hen-day %?
2. Broiler eats 4.0 kg, gains 2.0 kg: FCR?
3. 1,000 chicks, 5% mortality: survivors?
4. State four clean-milk practices.

Answers:
1. 240 ÷ 300 × 100 = 80%.
2. 4.0 ÷ 2.0 = 2.0.
3. Deaths 50, survivors 950.
4. Wash hands/udder, strip-cup check, clean utensils, cool quickly, healthy cows, clean shed (any four).'),
(7, 'Fishery and apiculture enterprises', '["7", "Fishery and apiculture enterprises", "Pond management calculations; hive management and honey hygiene", "Pond/hive observation", "Charts, nets (adult)"]'::jsonb, '- **Week 7 — Fishery/apiculture:** Pond construction/stocking/feeding/water quality sums; bee colony, hive types, honey harvest/hygiene. Activities: Observation. Resources: Charts.', 'TOPIC: Pond fish production and beekeeping for honey and pollination

Meaning: Fishery produces fish in ponds/cages or captures from wild waters. Apiculture keeps bees for honey, wax and crop pollination.

Pond fish production:
1. Species: African catfish (Clarias — hardy, air-breathing, fast, carnivorous), tilapia (herbivorous/omnivorous, breeds readily — control numbers, often monosex males), carp outline. Polyculture combines species using different pond foods.
2. Pond: site with clay soil holding water, clean water source, inlet/outlet screened, dyke/bund, depth teaching range 1–1.5 m, liming/fertilising by advice to grow plankton, predator/frog control, fence against theft/predators.
3. Stocking and feeding: fingerlings acclimatised (float bag, mix water gradually), stocking density by system (extensive low, intensive high with aeration/feed). Feed protein by stage (fry high protein, grower lower), feeding rate % body weight, sample-weigh monthly to adjust ration.
4. Worked example: 1,000 catfish average 200 g: biomass = 1,000 × 0.2 = 200 kg. Feeding at 3% body weight/day: feed = 0.03 × 200 = 6 kg/day. Verified.
5. Water quality: dissolved oxygen (aeration, avoid overfeeding), pH, ammonia from waste, temperature, transparency (Secchi). Fish gasping at dawn signals low oxygen — reduce feed, exchange/aerate water, seek advice. Harvest by netting/draining, grade sizes, ice/cold chain, smoking/drying for preservation.
6. Capture fishery and conservation: mesh-size rules, closed seasons, no poison/dynamite fishing, mangrove/nursery protection — sustainable yield.

Apiculture:
1. Colony: one queen (lays eggs), workers (females — forage, build comb, feed larvae, guard), drones (males, mating). Bees communicate food direction/distance by waggle dance outline; pollinate crops (citrus, melon, sunflower, cocoa midges aside) raising yields.
2. Hives: traditional (pot/log), Kenyan top-bar hive (movable bars, cheap, inspectable), Langstroth frame hive (frames, honey super, extractor). Apiary: shade, water nearby, flowering plants, away from paths/livestock, stands against ants/termites, smoker and protective clothing — hives opened only by trained adults in protective clothing, students observe from a distance.
3. Management: inspect calmly in good weather, check queen/brood/food, add supers in honey flow, control pests (wax moth, ants, hive beetle), avoid chemicals near hives, harvest only capped ripe honey frames, extract/filter/settle, store in clean food-grade containers, label honestly — never adulterate honey.
4. Worked example: 20 hives average 12 kg honey/hive/year: total = 240 kg. At illustrative ₦6,000/kg, revenue = ₦1,440,000 before costs. Verified arithmetic.
5. Products: honey, beeswax (candles, cosmetics), propolis, pollen, royal jelly outline, pollination services, nucleus colonies for sale.

**Labelled diagram 1 — fish pond cross-section:**
```text
   inlet (screened) ->  water surface  -> outlet (screened)
   dyke/bund  \________________________/  dyke
               pond depth 1-1.5 m, clay bottom
               fish, plankton food web, feed input
```

**Labelled diagram 2 — top-bar hive:**
```text
        roof (rain shade)
      =====================
      | | | | | | | | | |   top bars, comb hangs from each bar
      | comb   brood   honey|
      =====================  entrance (bee space, guard bees)
           stand (ants/termites control)
```

| Enterprise | Main product | Key input | Main risk |
|---|---|---|---|
| Catfish pond | Table fish | Feed, fingerlings, water | Low oxygen, feed cost |
| Tilapia pond | Table fish | Plankton, feed | Overbreeding, stunting |
| Apiary | Honey, wax, pollination | Hives, forage, skill | Pesticides, absconding |

Summary: Pond biomass and feeding-rate sums, water quality care, and calm hive management with hygienic honey harvest define these enterprises.

Practice:
1. 500 tilapia average 100 g: biomass? Feed at 4% body weight/day?
2. State three signs/actions for low pond oxygen.
3. Roles of queen, worker, drone.
4. 15 hives × 10 kg honey: total? Revenue at illustrative ₦5,000/kg?

Answers:
1. Biomass = 500 × 0.1 = 50 kg. Feed = 0.04 × 50 = 2 kg/day.
2. Gasping at surface at dawn, lethargy, deaths; aerate/exchange water, stop/reduce feeding, remove dead fish, seek advice.
3. Queen lays eggs; workers forage/build/feed/guard; drones mate with queen.
4. 150 kg; revenue = 150 × 5,000 = ₦750,000 before costs.'),
(8, 'Farm power, machinery, structures and surveying', '["8", "Farm power, machinery, structures and surveying", "Compare power sources; plan farmstead; simple surveying", "Chain/tape survey of plot", "Tapes, pegs"]'::jsonb, '- **Week 8 — Power/structures/surveying:** Human/animal/mechanical/electrical power, farm buildings, fencing, farmstead layout, chain surveying, area calculation. Activities: Survey. Resources: Tapes/pegs.', 'TOPIC: Power sources, farm buildings and fencing, farmstead layout and simple surveying

Meaning: Farm power does work — human, animal, mechanical, electrical, solar, wind, water. Farm structures house animals, store produce/inputs and protect the enterprise. Surveying measures land for planning and records.

Power and structures:
1. Human power: simple tools (hoe, cutlass, sickle) — cheap, slow, drudgery. Animal traction: oxen/donkeys ploughing/carting in north — needs training, feed, harness, veterinary care. Mechanical: tractor, power tiller, engines. Electrical/solar: pumps, lighting, incubators, cold rooms — solar increasingly for irrigation/lighting off-grid.
2. Structures: poultry house, goat shed, cattle kraal, piggery, fish pond, store/barn, silo/crib, processing shed, farm office, fence/gate. Siting: drainage, wind direction (odour away from house/well), water access, road access, expansion room, biosecurity separation.
3. Fencing: live fence (hedges), wire/barbed (cattle), chain-link (poultry/security), electric fence outline. Worked example: rectangular plot 50 m × 40 m perimeter = 2 × (50 + 40) = 180 m fencing. Posts every 3 m around closed perimeter: 180 ÷ 3 = 60 spaces and 60 posts (closed loop returns to first post; plus gate posts). A straight 180 m fence would need 61 posts. Verified.
4. Storage structures protect against moisture, pests, theft: raised cribs, hermetic bags/drums for grain/cowpea, ventilated yam barn, cold room for vegetables/milk/fish.

Surveying and farmstead planning:
1. Chain/tape surveying: measure baseline, offsets to boundaries/features, pegs, ranging poles, compass bearings outline, field book recording, plot to scale on paper. Area of rectangle = length × width; triangle = ½ × base × height; irregular fields divided into triangles/trapezoids.
2. Worked example: plot 80 m × 50 m: area = 4,000 m² = 0.4 ha (1 ha = 10,000 m²). Worked example: triangle base 60 m, height 40 m: area = ½ × 60 × 40 = 1,200 m². Verified.
3. Farmstead layout plan: house/office, animal houses downwind and downhill from well, stores near road, ponds low area with water, crop fields, pasture, woodlot, roads/paths, future expansion — drawn to scale with north point and legend.
4. Land tenure outline: family/communal land, lease, purchase with title/C of O, government allocation — secure tenure before perennial/tree investment; written agreements prevent disputes.

**Labelled diagram 1 — farmstead layout (plan):**
```text
   N ^   road ================================
         [office/store]      [crop fields]
         [house]   well      [vegetables + irrigation]
         [poultry] [goats]   [pasture]
         [cattle kraal]      [pond - low area]
         animal houses downwind/downhill from well and house
```

**Labelled diagram 2 — dividing irregular field into triangles:**
```text
        A ____________ B
         |\    T1     |
         |  \         |
         | T2 \_______|
        D ----- C
   diagonal A-C divides quadrilateral ABCD into
   triangle T1 = ABC and triangle T2 = ACD
   area = 1/2 x base x height (T1) + 1/2 x base x height (T2)
```

| Power source | Strength | Limitation |
|---|---|---|
| Human | Cheap, available | Slow, drudgery |
| Animal | Plough/cart, manure | Feed, disease, training |
| Tractor | Fast, large area | Cost, fuel, repairs |
| Solar/electric | Pumps, light, cold room | Capital, battery care |

Summary: Power choice, well-sited structures/fencing and tape surveying with area sums turn land into a planned, recordable farmstead.

Practice:
1. Plot 120 m × 75 m: area in m² and hectares? Perimeter?
2. Triangle base 50 m height 30 m: area?
3. State four siting factors for poultry house.
4. Fencing 240 m perimeter, posts every 4 m: spaces/posts approx?

Answers:
1. Area = 9,000 m² = 0.9 ha. Perimeter = 2 × 195 = 390 m.
2. ½ × 50 × 30 = 750 m².
3. Drainage, ventilation/wind, water access, road/market access, biosecurity distance, expansion (any four).
4. 240 ÷ 4 = 60 spaces; closed perimeter needs 60 posts (plus gate posts); straight fence would need 61.'),
(9, 'Agribusiness, marketing, credit and extension', '["9", "Agribusiness, marketing, credit and extension", "Cost enterprises; marketing channels; cooperatives; extension methods", "Enterprise budget exercise", "Budget templates"]'::jsonb, '- **Week 9 — Agribusiness:** Enterprise budgets, gross margin, marketing functions/channels, cooperatives, credit, insurance outline, extension methods/adoption. Activities: Budget. Resources: Templates.', 'TOPIC: Enterprise budgets, marketing channels, farm credit, cooperatives and extension methods

Meaning: Agribusiness treats farming as business: cost every enterprise, market deliberately, finance wisely, cooperate for strength, and adopt proven innovations through extension.

Budgets and records:
1. Enterprise budget: revenue (yield × price) minus variable costs (seed, fertiliser, feed, labour, transport) = gross margin. Minus fixed costs (depreciation, rent, interest) = net profit. Break-even yield = total cost ÷ price per unit.
2. Worked example: maize 1 ha revenue ₦1,200,000; variable costs ₦750,000; gross margin = ₦450,000. Fixed costs ₦150,000; net profit = ₦300,000. Break-even revenue = ₦900,000 total cost. Verified arithmetic, illustrative figures.
3. Worked example: broiler batch cost ₦2,000,000, birds sold 900 at ₦3,500: revenue = ₦3,150,000; profit before fixed costs = ₦1,150,000. Verified.
4. Records: farm diary, input/output records, cash book, inventory, production records (Week 6) — basis for loans, tax, decisions and detecting theft/losses.

Marketing, credit, cooperatives, extension:
1. Marketing functions: assembling, grading/standardisation, packaging, storage, transport, processing, financing, risk bearing, market information. Channels: farm gate → rural assembler → wholesaler → retailer → consumer; direct sales, cooperatives, processors/contracts, online/social media marketing. Perishables need speed/cold chain; storables can wait for price — storage cost/risk counted.
2. Price factors: supply/demand, season (harvest glut low, off-season high), quality/grade, distance/transport, information. Value addition: processing (garri, oil, smoked fish), packaging/branding, certification.
3. Credit: informal (family, moneylender — fast, costly), cooperatives, microfinance, commercial banks, government schemes (verify current programmes/terms). Borrow for productive investment with repayment plan from enterprise cash flow; interest cost calculated before signing. Insurance outline: crop/livestock insurance against drought, flood, disease — read exclusions.
4. Cooperatives: member-owned; bulk input purchase, joint marketing, savings/credit, shared machinery/processing; democratic control, records/audit essential. Worked example: cooperative buys fertiliser ₦45,000/bag vs retail ₦50,000; 200 bags save 200 × 5,000 = ₦1,000,000. Verified illustrative.
5. Extension: agricultural advisers link research to farmers. Methods: farm/home visits, demonstration plots, field days, group meetings, radio/TV, mobile phone/SMS/apps, farmer field schools. Adoption stages: awareness → interest → evaluation → trial → adoption; early adopters influence neighbours. Feedback from farmers shapes research.

**Labelled diagram 1 — marketing channel:**
```text
   FARMER -> assembler -> wholesaler -> retailer -> CONSUMER
      |          grading, storage, transport, processing at each step
      +-> cooperative / processor / direct & online sales (shorter channel)
   shorter channel + value addition = larger farmer share (if costs managed)
```

**Labelled diagram 2 — gross margin budget:**
```text
   Revenue (yield x price)          1,200,000
   minus variable costs             -  750,000
   = GROSS MARGIN                     450,000
   minus fixed costs                -  150,000
   = NET PROFIT                       300,000  (illustrative naira)
```

| Concept | Meaning | Decision use |
|---|---|---|
| Gross margin | Revenue − variable costs | Compare enterprises |
| Break-even | Cost ÷ price | Minimum yield/price |
| Cooperative | Member-owned group | Bulk buy/sell, credit |
| Extension | Research–farmer link | Adopt innovations |

Summary: Budgets, marketing channels, careful credit, cooperatives and extension turn production into profit and adoption of better methods.

Practice:
1. Revenue ₦900,000, variable costs ₦550,000, fixed ₦100,000: gross margin and net profit?
2. Total cost ₦600,000, price ₦300,000/t: break-even yield?
3. State four marketing functions.
4. State adoption stages in order.

Answers:
1. Gross margin = ₦350,000. Net = ₦250,000.
2. 600,000 ÷ 300,000 = 2.0 t.
3. Assembling, grading, packaging, storage, transport, processing, financing, information (any four).
4. Awareness → interest → evaluation → trial → adoption.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/calculation questions timed", "Timed mock and review", "Mock paper"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — soil/water, crops, pasture, animals, fishery/bees, structures, agribusiness

Meaning: Revision week. No new topic. Students revise enterprises, calculations and diagrams from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Soil/water (Week 1): erosion control table, sampling, pH/lime, fertiliser grade sums.
2. Crops (Weeks 2–4): maize/rice/cowpea/groundnut, yam/cassava/vegetables/tree crops, population formula, breeding/seed classes, mechanisation costing.
3. Pasture/animals (Weeks 5–6): forage mixtures, rotational grazing, hay/silage, hen-day %, FCR, mortality, daily gain.
4. Fishery/bees/structures (Weeks 7–8): pond biomass/feeding %, hive management, fencing perimeter, area/hectares, farmstead layout.
5. Agribusiness (Week 9): gross margin, break-even, marketing channel, cooperatives, credit caution, extension/adoption.
6. Exam technique: name crop/animal + specific practice (not generalities), show calculation working with units, label diagrams, allocate time by marks.

**Labelled diagram 1 — revision concept map:**
```text
   [SOIL/WATER]--[CROP ENTERPRISES]--[IMPROVEMENT/MACHINES]
        |               |                       |
   [PASTURE]----[ANIMAL ENTERPRISES]----[FISH/BEES]
        |               |                       |
   [STRUCTURES/SURVEY]-------[AGRIBUSINESS/MARKETING]
```

**Labelled diagram 2 — calculation answer layout:**
```text
   Formula stated -> numbers substituted with units -> answer with unit
   e.g. population = 10,000/(0.75x0.25) = 53,333 plants/ha
```

Mock examination (original, past-question-style; 1 hour):
Objective (choose one):
1. Contour farming means ridging: A. up slope B. across slope C. in circles D. without ridges
2. Urea contains about: A. 15% N B. 20% N C. 46% N D. 60% N
3. Legumes improve soil by: A. fixing nitrogen B. removing phosphorus C. compacting soil D. drying soil
4. Certified seed is checked for: A. colour only B. purity/germination C. price D. bag size
5. Silage is preserved by: A. drying B. lactic acid fermentation C. smoking D. freezing
6. Hen-day 85% means: A. 85 eggs/100 hens/day B. 85 hens dead C. 85 kg feed D. 85 days
7. FCR lower is: A. worse B. better C. irrelevant D. mortality
8. 1 hectare equals: A. 1,000 m² B. 5,000 m² C. 10,000 m² D. 100,000 m²
Theory:
9. (a) Maize spacing 75 cm × 50 cm, 2 plants/stand: population/ha (4 marks). (b) Need 90 kg N/ha from urea 46%: quantity (3 marks).
10. (a) Distinguish hay and silage (4 marks). (b) 400 kg cow dry-matter intake at 2.5%: kg/day (2 marks).
11. (a) 800 fish average 250 g: biomass; feed at 3% body weight (4 marks). (b) State four clean honey harvest practices (4 marks).
12. (a) Revenue ₦1,500,000, variable ₦950,000, fixed ₦200,000: gross margin, net profit (4 marks). (b) State four marketing functions (4 marks).

Answers/marking guide:
1. B. 2. C. 3. A. 4. B. 5. B. 6. A. 7. B. 8. C.
9. Stands = 10,000÷(0.75×0.50)=26,667; plants = 53,333/ha. Urea = 90÷0.46 = 195.7 ≈ 196 kg/ha.
10. Hay sun-dried; silage chopped/packed/sealed/fermented. Intake = 10 kg/day.
11. Biomass = 800×0.25 = 200 kg; feed = 6 kg/day. Harvest capped frames, clean extractor/containers, filter/settle, label honestly, no adulteration.
12. Gross margin ₦550,000; net ₦350,000. Assembling/grading/storage/transport/processing/information.

| Week | Must-know diagram/table | Must-know calculation |
|---|---|---|
| 1–2 | Contour; sampling zigzag | Fertiliser grade; population |
| 3–4 | Cassava processing; seed chain | Tree population; depreciation |
| 5–6 | Rotation paddocks; indicators | Dry-matter intake; FCR; hen-day |
| 7–8 | Pond section; farmstead plan | Biomass/feed %; area/perimeter |
| 9 | Marketing channel; budget | Gross margin; break-even |

Summary: SS 2 Agricultural Science is enterprise management: soil/water care, named crops and animals, structures and budgets, all quantified.

Practice: Complete the mock above under timed conditions, then mark strictly with the guide and redo every calculation that lost working/unit marks.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'agricultural-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'livestock-farming', 'Livestock Farming', 'agriculture', 16, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary documents, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Agriculture.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical requirements and permitted materials from the current syllabus.\n- **Local values:** stocking densities, rations, drug/vaccine schedules, prices and performance targets in examples are teaching illustrations — confirm against current veterinary/extension recommendations, breed guides and local prices before farm use. No medicine dose is given in these notes.\n- **Calculations verified** in this source (floor area, stocking, FCR, hatchability, ration Pearson square, gross margin); students show formula, substitution, answer with unit.\n- **Welfare/biosecurity:** five freedoms, quarantine, all-in/all-out where suitable, safe manure/chemical disposal away from wells/streams throughout.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Advanced housing, environment and waste', '["1", "Advanced housing, environment and waste", "Design housing; calculate floor/feeder space; plan manure/biogas", "Measure school unit", "Tapes, charts"]'::jsonb, '- **Week 1 — Housing/waste:** Ventilation, temperature, stocking density, feeder/drinker space, litter, manure compost/biogas, effluent control. Activities: Measuring. Resources: Tapes.', 'TOPIC: Housing design, stocking density, ventilation and manure systems

Meaning: Good housing protects animals from weather, predators and disease while giving air, light, space and easy management. Poor environment wastes feed and spreads disease even with good breeds.

Housing design and space:
1. Site: well drained, away from wells/streams and neighbours'' houses, road access, water/electricity, expansion room, prevailing wind carrying odour away from dwellings. Orientation: long axis east–west in hot tropics reduces sun entering; open sides with curtains/nets for ventilation and bird/rodent control.
2. Ventilation removes heat, moisture, ammonia and dust; brings fresh air. Signs of poor ventilation: ammonia smell stinging eyes, wet litter, respiratory disease, poor growth. Temperature: young stock need warmth (brooding), adults suffer heat stress (panting, reduced feed/milk/eggs) — shade, cool water, roof insulation/reflective paint, fans/misters where economic.
3. Stocking density teaching examples (confirm breed guide): broilers about 10–12 birds/m² floor, layers deep litter about 5–7 hens/m², pigs grower about 0.8–1.0 m²/pig, goats about 1.5–2 m²/goat housed, cattle about 4–5 m²/head feedlot pen or 6–10 m²/head loose yard (systems vary). Overcrowding: competition, pecking/cannibalism, disease, wet litter, poor FCR.
4. Worked example: broiler house 20 m × 8 m = 160 m². At 11 birds/m² capacity = 160 × 11 = 1,760 birds. Allowing brooding/equipment area, stocking 1,600 is prudent. Verified.
5. Feeder/drinker space: all animals eat/drink without excessive competition; linear feeder space teaching example broilers about 5 cm/bird at trough edge (both sides count), layers about 10 cm/hen. Worked example: 1,000 layers need 1,000 × 0.10 m = 100 m trough edge; troughs used both sides need 50 m of trough length. Verified.
6. Floors/litter: deep litter dry and friable (wood shavings/rice husk), raised slatted floors for goats/pigs in wet areas, concrete with drainage slope for cattle/pigs, sand bedding. Footbath, quarantine pen, isolation pen, feed store rodent-proof, carcass disposal point planned before stocking.

Waste and environment:
1. Manure value: nitrogen, phosphorus, potassium, organic matter for crops; composting (heap layers, moisture, turning, heat kills many pathogens/weed seeds) before field use. Fresh manure on vegetables eaten raw is unsafe; interval and composting essential.
2. Biogas: anaerobic digestion of dung + water in sealed digester produces methane for cooking/lighting and slurry fertiliser. Safety: gas flammable, pressure relief, no leaks, trained installation.
3. Effluent: wash water to soakaway/manure lagoon, never directly to stream/well; buffer strips, covered manure store on concrete, fly control by dryness/removal, odour control by ventilation/composting.
4. Worked example: 100 layers produce teaching figure about 12 kg fresh droppings/day (0.12 kg/hen). In 30 days: 360 kg. Composted and applied to vegetables after proper treatment. Verified arithmetic; actual varies with feed/litter.

**Labelled diagram 1 — poultry house cross-section:**
```text
        reflective roof, ridge ventilation
           /‾‾‾‾‾‾‾‾‾‾‾‾‾‾‾\
          /  hot air out ^   \
   net/curtain |  birds, feeders, drinkers  | net/curtain
   fresh air ->|  dry litter floor          |<- fresh air
               =============================  concrete/drained base
```

**Labelled diagram 2 — manure compost/biogas flow:**
```text
   dung + litter -> covered compost heap -> turn/moisten -> mature compost -> crops
   dung + water  -> sealed BIOGAS digester -> methane (cook/light) + slurry -> crops
   never: fresh manure -> stream/well; dead animals -> bush/water
```

| Factor | Good sign | Poor sign/action |
|---|---|---|
| Ventilation | Fresh air, dry litter | Ammonia smell: open curtains/fans |
| Stocking | All feed/rest calmly | Pecking, competition: reduce numbers |
| Litter | Dry, friable | Wet/caked: add litter, fix drinkers |
| Temperature | Normal feeding/activity | Panting/huddling: cool/warm stock |

Summary: Space, air, light, dry litter and planned manure/biogas systems convert housing from shelter into production and environmental protection.

Practice:
1. House 15 m × 6 m, broilers at 10/m²: capacity?
2. 600 layers, feeder space 10 cm/hen both sides of trough: trough length needed?
3. State four signs of poor ventilation.
4. Why compost manure before use on vegetables?

Answers:
1. Area 90 m² × 10 = 900 birds.
2. Edge needed 600 × 0.10 = 60 m; trough length = 60 ÷ 2 = 30 m.
3. Ammonia smell, wet litter, respiratory disease, poor growth, eye irritation (any four).
4. Heat/microbes reduce pathogens and weed seeds, stabilise nutrients, reduce odour/flies; safer for crops eaten raw.'),
(2, 'Poultry II: hatchery and performance', '["2", "Poultry II: hatchery and performance", "Manage incubation; calculate hatchability, FCR, egg indices", "Egg candling demo (adult)", "Eggs, charts"]'::jsonb, '- **Week 2 — Poultry II:** Breeder/egg selection, incubation conditions, candling, hatchability, broiler/layer indices, egg quality/grading. Activities: Candling demo. Resources: Eggs.', 'TOPIC: Incubation, hatchability, broiler and layer indices, egg quality

Meaning: Hatchery management turns fertile eggs into vigorous chicks. Performance indices measure how efficiently birds convert feed and housing into meat and eggs.

Incubation:
1. Hatching eggs: from healthy breeders, clean, normal shape/size, stored cool (about 15–18 °C teaching range), pointed end down, set within about 7 days, fumigation/disinfection only by trained adults with approved products.
2. Incubator conditions (teaching values, follow machine/breed guide): temperature about 37.5 °C, humidity about 55–60% rising to about 65–70% at hatching, turning eggs several times daily until day 18, ventilation for oxygen/CO₂ removal. Chicken incubation 21 days; duck/turkey about 28 days; quail about 17–18 days.
3. Candling: light through egg in dark room — day 7 fertile shows blood vessels/embryo, clear egg infertile; day 18 dark chick with air cell. Remove infertile/dead eggs. Worked example: 1,000 eggs set, 850 fertile: fertility = 85%. Chicks hatched 765: hatchability of fertile = 765 ÷ 850 × 100 = 90%; hatch of eggs set = 76.5%. Verified.
4. Chick quality: dry, fluffy, active, healed navel, no deformity; brood promptly with heat, water (with electrolytes/vitamins only by advice), starter feed, vaccination programme by veterinary advice.

Performance indices:
1. Broilers: FCR = feed consumed ÷ liveweight gain; mortality %; average daily gain; European-style efficiency outline combines weight, survival, age and FCR. Worked example: 1,000 chicks placed, 960 sold at 2.0 kg, feed used 3,840 kg. Liveweight sold = 1,920 kg. FCR (on sold weight, teaching simplification) = 3,840 ÷ 1,920 = 2.0. Mortality = 4%. Verified.
2. Layers: hen-day production %, hen-housed eggs, feed per dozen eggs, egg mass. Worked example: 500 hens eat 55 kg feed/day, lay 425 eggs. Hen-day = 85%. Feed per dozen = 55 ÷ (425 ÷ 12) = 55 ÷ 35.42 = 1.55 kg/dozen. Verified.
3. Egg quality: shell strength/cleanliness, albumen height, yolk colour (diet), blood/meat spots, grading by weight, candling cracks, storage cool with pointed end down, first-in-first-out. Calcium and vitamin D for shell; heat stress reduces shell quality.
4. Breeder management: male:female ratio teaching example layers breeders about 1:10, broiler breeders about 1:8–10; body weight control, lighting, fertile egg collection several times daily.

**Labelled diagram 1 — incubator control:**
```text
   [thermostat 37.5 C] [humidity tray] [turning rack] [ventilation]
        eggs: turn to day 18 -> stop turning, raise humidity -> hatch day 21
        candle day 7 (fertility) and day 18 (live chick/air cell)
```

**Labelled diagram 2 — egg structure/quality:**
```text
        shell (calcium, pores)  air cell (blunt end)
       /----------------------\
      | albumen (egg white)    |
      |     ( yolk )  germinal disc |
       \----------------------/
   grade: weight, shell cleanliness/strength, freshness
```

| Index | Formula | Interpretation |
|---|---|---|
| Fertility % | fertile ÷ set × 100 | Breeder/mating quality |
| Hatchability (fertile) | hatched ÷ fertile × 100 | Incubation quality |
| FCR | feed ÷ gain | Lower better |
| Hen-day % | eggs ÷ hens × 100 | Laying rate |

Summary: Temperature, humidity, turning and ventilation hatch chicks; fertility, hatchability, FCR and hen-day indices judge breeders, hatchery and laying/broiler units.

Practice:
1. 2,000 eggs set, 1,700 fertile, 1,530 hatched: fertility and hatchability of fertile?
2. Broilers gain 1,500 kg on 3,300 kg feed: FCR?
3. 400 hens lay 320 eggs, eat 44 kg feed: hen-day % and feed/dozen?
4. Incubation periods: chicken, duck, quail.

Answers:
1. Fertility = 85%. Hatchability = 1530 ÷ 1700 × 100 = 90%.
2. 3300 ÷ 1500 = 2.2.
3. Hen-day = 80%. Dozen = 26.67; feed/dozen = 44 ÷ 26.67 = 1.65 kg.
4. About 21, 28, 17–18 days.'),
(3, 'Dairy and beef production', '["3", "Dairy and beef production", "Milk hygiene/quality; body condition; finishing economics", "Condition scoring practice", "Charts, records"]'::jsonb, '- **Week 3 — Dairy/beef:** Lactation curve, clean milk, mastitis control, calf rearing, beef finishing, carcass/meat hygiene outline. Activities: Scoring. Resources: Charts.', 'TOPIC: Lactation, clean milk, calf rearing, beef finishing and meat hygiene

Meaning: Dairy production harvests milk daily from lactating cows/goats; beef production grows and finishes animals for meat. Both depend on feeding, health, breeding and records.

Dairy management:
1. Lactation curve: yield rises to peak about 6–8 weeks after calving, then declines; dry period about 6–8 weeks before next calving restores udder/body. Calving interval target about 12–13 months in managed herds (teaching target). Heat detection and timely service/AI, pregnancy diagnosis by veterinary personnel.
2. Clean milk: healthy cows, clean shed, wash hands, wash/dry udder, strip-cup fore-milk check (clots/watery = mastitis suspect, separate milk, veterinary advice), clean seamless utensils, milk quickly/cool quickly, covered transport, no added water/antibiotics residue — withdrawal periods obeyed.
3. Mastitis: udder inflammation, mainly bacterial; prevention by milking hygiene, teat dipping, dry clean bedding, correct machine milking where used, prompt treatment by veterinary advice, culling chronic cases. Milk from treated cows discarded per label.
4. Calf rearing: colostrum within first hours (antibodies), navel disinfection by trained person, clean pen, milk/milk replacer measured, starter feed and water early, weaning by weight/intake, dehorning/castration only by trained personnel with welfare standards.
5. Worked example: cow yields 12 L/day for 270 days: lactation yield = 3,240 L. At illustrative ₦800/L, gross milk revenue = ₦2,592,000 before costs. Verified arithmetic.

Beef and meat hygiene:
1. Beef systems: cow–calf, backgrounding/growing on pasture, feedlot finishing with energy-rich ration, festival/seasonal fattening. Body condition scoring (1 thin to 5 fat outline) guides feeding/breeding; weighing or weigh-band estimates growth.
2. Worked example: bull bought 250 kg, finished 400 kg in 150 days: gain 150 kg, daily gain = 1.0 kg/day. Feed and other costs must be compared with value of 150 kg gain. Verified.
3. Transport/slaughter hygiene: humane transport, rest/water, ante-mortem inspection, approved slaughter slab/abattoir, clean water, sharp knives by trained personnel, carcass inspection, chilling, protected display — no meat from dead/sick animals, no informal slaughter for sale where law requires inspection.
4. By-products: hide/skin (leather), horns/bones, blood meal (processed safely), manure, biogas. Value addition: yoghurt, cheese (wara), butter/ghee, smoked/dried meat (kilishi) with hygiene and packaging.

**Labelled diagram 1 — lactation curve:**
```text
   milk yield ^        peak (6-8 weeks)
              |       /‾‾‾\
              |      /     \____ declining
              |     /           \____ dry period -> next calving
              +--------------------------------> months after calving
```

**Labelled diagram 2 — clean milk chain:**
```text
   healthy cow -> clean hands/udder -> strip cup check -> clean utensils
        -> cool milk quickly -> covered transport -> pasteurise/process -> consumer
   mastitis/treated-cow milk separated, never sold
```

| Stage | Key practice | Record |
|---|---|---|
| Calving | Colostrum, navel care | Birth date/weight |
| Lactation | Feed by yield, clean milking | Daily yield |
| Dry period | Rest udder, body condition | Expected calving |
| Finishing | Energy ration, weigh | Daily gain, FCR |

Summary: Peak-and-decline lactation, strict clean-milk chain, colostrum calf care and weighed beef finishing make dairy/beef enterprises measurable and safe.

Practice:
1. Cow 10 L/day × 300 days: lactation yield?
2. Steer 280 kg to 430 kg in 125 days: daily gain?
3. State four mastitis prevention practices.
4. Why colostrum in first hours?

Answers:
1. 3,000 L.
2. Gain 150 kg ÷ 125 = 1.2 kg/day.
3. Milking hygiene, teat dipping, dry bedding, strip-cup detection, correct machine use, treat/cull chronic (any four).
4. Rich in antibodies; calf gut absorbs them best soon after birth, giving immunity.'),
(4, 'Small ruminant and pig enterprises', '["4", "Small ruminant and pig enterprises", "Kidding/lambing and farrowing management; weaning indices", "Records exercise", "Record books"]'::jsonb, '- **Week 4 — Small ruminants/pigs:** Breeding cycles, pregnancy, kidding/lambing/farrowing care, creep feeding, weaning, finishing indices. Activities: Records. Resources: Books.', 'TOPIC: Goat and sheep breeding/kidding, pig farrowing and finishing indices

Meaning: Goats and sheep (small ruminants) suit smallholders — lower capital, browse use, quick reproduction. Pigs grow fast and convert feed efficiently but need quality feed and strict health control.

Goats and sheep:
1. Breeds: West African Dwarf goat/sheep (small, trypanotolerant, humid south), Red Sokoto goat, Yankasa/Uda/Balami sheep (north). Selection: mothering, twinning, growth, hardiness, conformation; cull barren/chronic sick.
2. Breeding: gestation about 150 days (5 months) goats/sheep; oestrus cycle about 21 days (sheep seasonal in some breeds); flushing (better feeding before mating) raises ovulation; controlled mating records sire/date; pregnancy feeding increased late gestation; kidding/lambing pen clean/dry, assist only if needed by trained person, colostrum, navel care, identification.
3. Management: browse + grass, mineral lick, clean water, raised slatted housing in wet areas, hoof trimming, deworming/vaccination (PPR in goats/sheep is major — vaccination by veterinary programme), isolation of new/sick animals. Weaning about 3 months (teaching), creep feed for young.
4. Worked example: 40 does, kidding rate 90%, average litter 1.6 kids: kids born = 40 × 0.90 × 1.6 = 57.6 ≈ 58 kids. At 10% kid mortality, weaned ≈ 52 kids. Verified.

Pigs:
1. Breeds/types: Large White, Landrace, Duroc and crosses; local pigs hardy but slower. Gestation 114 days (3 months, 3 weeks, 3 days); litter 8–14 piglets in improved sows; farrowing pen (crate only temporarily around farrowing where used, sow condition/space checked, group/loose housing an acceptable alternative) prevents crushing, heat lamp/creep area for piglets, iron supplementation and teeth/tail procedures only by trained personnel under welfare/veterinary guidance.
2. Feeding: sow gestation ration controlled (not fat), lactation feed high; piglet creep feed from about 1 week, weaning about 4–6 weeks (system dependent), growers/finishers energy-protein balanced (Week 8). Clean water always; swill feeding only if legally permitted and properly heat-treated — disease risk (African swine fever) makes untreated swill dangerous; follow current veterinary rules.
3. Health: African swine fever (no vaccine widely available — biosecurity is defence), foot-and-mouth, parasites; all-in/all-out finishing, quarantine, visitor/vehicle control, no contact with wild pigs, prompt reporting of unusual deaths.
4. Worked example: sow farrows 12, weans 10: pre-weaning mortality = 2 ÷ 12 × 100 = 16.7%. Finisher eats 240 kg feed, gains 100 kg: FCR = 2.4. Verified.
5. Worked example: 20 sows × 2 litters/year × 10 weaned = 400 weaners/year. Verified.

**Labelled diagram 1 — pig production flow:**
```text
   gilt/sow -> mating (record) -> gestation 114 days -> farrowing
        -> lactation + creep feed -> weaning 4-6 weeks
        -> grower -> finisher -> market (all-in/all-out batches)
```

**Labelled diagram 2 — goat kidding pen:**
```text
   clean dry pen, bedding, water, feed rack
   doe + kids: colostrum first hours, navel care, identification
   quiet observation; assist only if prolonged/difficult (trained help)
```

| Species | Gestation | Typical litter | Weaning (teaching) |
|---|---|---|---|
| Goat | ~150 days | 1–3 kids | ~3 months |
| Sheep | ~150 days | 1–2 lambs | ~3 months |
| Pig | 114 days | 8–14 piglets | 4–6 weeks |

Summary: Five-month small-ruminant and 114-day pig gestation, recorded mating, colostrum care, biosecurity and litter/weaning indices drive these enterprises.

Practice:
1. 30 ewes, lambing 90%, litter 1.3: lambs born approx?
2. Sow farrows 14, weans 12: pre-weaning mortality %?
3. State pig gestation in days and memory phrase.
4. Why is untreated swill dangerous for pigs?

Answers:
1. 30 × 0.90 × 1.3 = 35.1 ≈ 35 lambs.
2. 2 ÷ 14 × 100 = 14.3%.
3. 114 days: 3 months, 3 weeks, 3 days.
4. Can carry African swine fever and other diseases; heat treatment/legal rules essential.'),
(5, 'Rabbits, grasscutters, snails and emerging stock', '["5", "Rabbits, grasscutters, snails and emerging stock", "Manage micro-livestock; turkey/duck/quail outline", "Unit observation", "Charts, specimens"]'::jsonb, '- **Week 5 — Micro/emerging stock:** Rabbit kindling, grasscutter colonies, snail pens, turkey/duck/quail, guinea fowl outline. Activities: Observation. Resources: Charts.', 'TOPIC: Micro-livestock management — rabbits, grasscutters, snails, turkey, duck, quail

Meaning: Micro-livestock need small space/capital and suit urban/peri-urban and school farms. Emerging stock diversify income where markets exist. Assumed from SS 1: species identification, basic housing and feeding of rabbits, grasscutters and snails — SS 2 adds breeding schedules, records, grow-out targets and enterprise checks.

Rabbits and grasscutters:
1. Rabbits: breeds New Zealand White, Californian, Chinchilla, Flemish Giant crosses. Gestation about 31 days, litter 6–10 kits (kindling), nest box with bedding/fur, doe pulls fur, kits blind/naked, eyes open about 10 days, weaning 6–8 weeks. Hutches wire floor with resting board/plastic mesh section and hock checks (droppings fall), shade/ventilation, forage + pellets, clean water; heat stress and coccidiosis/parasites controlled by hygiene, dry hutches, veterinary advice. Bucks/doe ratio teaching example 1:5–10; take doe to buck''s cage for mating, record date.
2. Worked example: 10 does × 6 litters/year × 7 kits weaned = 420 rabbits/year theoretical; real output lower with rest, mortality, market limits — plan sales first. Verified arithmetic.
3. Grasscutters (cane rats): colonies of one male with several females (teaching example 1:4), concrete/block pens with hideouts, cut grass (elephant grass, Guinea grass), supplementary feed, gestation about 5 months, litter 2–6, slow multiplication — patience, breeding stock expensive, market for meat strong but verify demand/permits for wildlife farming rules.

Snails and emerging poultry:
1. Snails: giant African land snails (Archachatina/Achatina), pens/trenches with moist humus soil, shade, leaf litter, calcium source (crushed shell/limestone), feed leaves/fruits/vegetables, water spray in dry season, aestivation in dry/cold, eggs buried in soil hatch in weeks, harvest mature snails, purge gut before processing by accepted method, cook thoroughly. Protect from ants, rodents, theft, pesticide spray.
2. Turkey: poults need careful brooding, high-protein starter, blackhead disease risk (separate from chickens where advised), males heavy table birds for festive market, longer growing than broilers.
3. Ducks: hardy, water for head dipping/swimming where possible, wet litter management, eggs/meat; Muscovy quiet, good mothers. Quail: tiny, mature about 6 weeks, eggs/meat niche market, high protein feed, delicate chicks. Guinea fowl: hardy, noisy guards, seasonal laying, keets delicate.
4. Advanced management: rabbit breeding schedule (mate, record, nest box day 28, kindling day 31, wean 6–8 weeks, rest doe between litters by condition), kindling/weaning records per doe, heat-stress control (shade, ventilation, cool water); grasscutter colony establishment budget (breeding stock, pens, forage plot) and wildlife-farming permit check before purchase; snail breeding (egg clutches in moist soil, hatchling care, grow-out to market size over many months, grading by size); turkey poults brooded warm with high-protein starter to market at about 16–24 weeks by type, meat ducks about 7–10 weeks, quail laying from about 6 weeks — targets vary by breed/feed, confirm breeder guide.
5. Enterprise caution: niche markets saturate quickly; start small, secure buyers, cost feed (main cost), keep records, obey wildlife/food safety rules.
6. Worked example: snail pen 4 m × 3 m = 12 m² at teaching density 20 adult snails/m² (system dependent) holds 240 snails. Verified arithmetic; confirm density by species/system.

**Labelled diagram 1 — rabbit hutch:**
```text
   roof/shade =====================
   wire mesh front   [nest box] [feed hopper] [water]
   wire floor (droppings fall to tray/pit below)
   doe + kits quiet, dry, ventilated, predator-proof
```

**Labelled diagram 2 — snail pen:**
```text
   net cover (shade, keep snails in, predators out)
   moist humus soil + leaf litter + hideouts (tiles/pots)
   calcium dish   feed leaves/fruit   water spray
   eggs buried in soil; harvest mature snails only
```

| Stock | Gestation/incubation | Output | Main caution |
|---|---|---|---|
| Rabbit | 31 days gestation | 6–10 kits/litter | Heat, coccidiosis |
| Grasscutter | ~5 months | 2–6 young | Slow breeding, capital |
| Snail | Eggs hatch in weeks | Meat, shells | Dryness, predators, theft |
| Quail | ~17–18 days incubation | Eggs/meat at ~6 weeks | Niche market, delicate chicks |

Summary: Rabbits multiply fast, grasscutters slowly, snails need moist shade and calcium, emerging poultry need niche markets secured before scaling.

Practice:
1. 8 does × 5 litters × 6 weaned: rabbits/year?
2. Gestation: rabbit, grasscutter. Incubation: quail.
3. State four snail pen requirements.
4. Why start emerging stock small?

Answers:
1. 8 × 5 × 6 = 240 rabbits/year theoretical.
2. Rabbit about 31 days; grasscutter about 5 months; quail about 17–18 days.
3. Moist humus, shade/net cover, calcium, feed leaves/fruit, water spray, predator protection (any four).
4. Niche market saturation, feed cost, inexperience mortality; test demand/profit first.'),
(6, 'Aquaculture II', '["6", "Aquaculture II", "Water chemistry, pond construction sums, feed conversion", "Water test kit demo", "Test kit, tapes"]'::jsonb, '- **Week 6 — Aquaculture II:** Dissolved oxygen, pH, ammonia, pond volume/liming sums, feeding tables, FCR, harvesting/preservation. Activities: Water tests. Resources: Kit.', 'TOPIC: Dissolved oxygen, pH, ammonia, pond construction calculations and feed conversion

Meaning: Fish live in their waste water. Water chemistry management separates profitable ponds from fish kills.

Water quality:
1. Dissolved oxygen (DO): from photosynthesis (day) and aeration; consumed by fish, plankton, decomposition (night minimum at dawn). Warm water holds less oxygen. Low DO: gasping at surface, poor feeding/growth, deaths. Actions: aerators/paddle wheels, water exchange, reduce feeding/stocking, remove excess algae/organic matter.
2. pH: teaching comfort range about 6.5–8.5 for many pond fish; photosynthesis raises pH by day, respiration lowers at night. Acid ponds limed by soil/water test advice. Ammonia: toxic un-ionised form increases with pH/temperature; source uneaten feed/faeces; control by feeding discipline, water exchange, biofiltration in recirculating systems.
3. Temperature, transparency (Secchi disc — plankton density), salinity in brackish systems. Test kits used by trained persons; record morning/evening values, act on trends.
4. Worked example: pond surface 20 m × 15 m = 300 m², average depth 1.2 m: volume = 360 m³ = 360,000 litres. Stocking catfish teaching example 5 fish/m² (semi-intensive) = 1,500 fish. Verified arithmetic; density depends on aeration/feed/water exchange.

Feeding, growth and economics:
1. Feeding table by fish size: fry/fingerlings higher % body weight and protein; growers lower %. Sample-weigh 30+ fish monthly, estimate biomass, adjust ration, observe feeding response, stop when appetite falls.
2. FCR = feed given ÷ fish biomass gain. Worked example: feed used 1,800 kg, harvest biomass gain 1,200 kg: FCR = 1.5. Lower better; wasted feed worsens FCR and water quality. Verified.
3. Worked example: stock 1,500 fingerlings, survival 90% = 1,350 fish, harvest average 1.0 kg: biomass = 1,350 kg. At illustrative ₦2,500/kg revenue = ₦3,375,000 before costs. Verified.
4. Systems: earthen pond (cheap, plankton food), concrete/tarpaulin tanks (control, cost), cages in lakes/rivers (permits, water flow), recirculating aquaculture system RAS (filtration/aeration, capital/skill/power). Integrated fish–poultry/vegetable systems recycle nutrients with hygiene care.
5. Harvest/preservation: partial harvest grading, total drain harvest, ice immediately, smoking/drying/salting, cold room, transport live in oxygenated water for premium market. Records: stocking, feed, mortality, water tests, harvest, costs.

**Labelled diagram 1 — pond oxygen daily cycle:**
```text
   DO ^              afternoon peak (photosynthesis)
      |             /‾‾‾\
      |            /     \___ evening
      |   dawn ___/           \___ night fall (respiration)
      |  minimum
      +--------------------------------> 24 hours
   danger time: dawn, cloudy days, after heavy feeding/algal crash
```

**Labelled diagram 2 — recirculating system outline:**
```text
   fish tank -> solids filter -> biofilter (ammonia -> nitrate)
        ^                                  |
        +------ aeration/oxygen <----------+
   water reused; power, skill and backup essential
```

| Parameter | Teaching comfort | Corrective action |
|---|---|---|
| Dissolved oxygen | Target above ~5 mg/L in grow-out ponds* (target, not minimum tolerance — Clarias tolerates lower briefly) | Aerate, exchange, reduce feed |
| pH | ~6.5–8.5 | Lime acid pond by test advice |
| Ammonia | As low as possible | Less feed, exchange, biofilter |
| Transparency | Moderate plankton bloom | Fertiliser/feed adjustment |

*Teaching guide only; species/system targets from current aquaculture advice.

Summary: Dawn oxygen, pH and ammonia control, biomass-based feeding and FCR records decide aquaculture profit.

Practice:
1. Pond 25 m × 20 m, depth 1.0 m: volume m³/litres?
2. Feed 2,400 kg, gain 1,600 kg: FCR?
3. Stock 2,000, survival 85%, average 0.8 kg: harvest biomass?
4. Why is dawn dangerous for pond fish?

Answers:
1. Volume = 500 m³ = 500,000 litres.
2. 2400 ÷ 1600 = 1.5.
3. Survivors 1,700 × 0.8 = 1,360 kg.
4. Night respiration without photosynthesis makes oxygen lowest at dawn.'),
(7, 'Apiculture II', '["7", "Apiculture II", "Queen rearing outline, hive products, pollination service", "Hive inspection (trained adult)", "Protective clothing, smoker"]'::jsonb, '- **Week 7 — Apiculture II:** Queen cells/rearing outline, colony division, honey/wax/propolis quality, pollination contracts, pest control. Activities: Inspection. Resources: Veils/smoker.', 'TOPIC: Colony multiplication, honey and wax quality, pollination services and bee health

Meaning: Advanced apiculture multiplies colonies, harvests quality products and sells pollination as a service, not only honey.

Queen rearing and colony multiplication:
1. Queen cells: large peanut-shaped cells where larvae fed royal jelly become queens (about 16 days egg to emergence; worker 21 days, drone 24 days). Natural swarm cells (colony reproduction), supersedure cells (replacing failing queen), emergency cells (queen lost).
2. Colony division/split: move frames/bars with brood, bees, food to new hive; one part keeps queen, other raises new queen from young larvae or receives queen cell/mated queen; feed if forage poor, reduce entrance, monitor laying after mating flights. Worked example: apiary 20 colonies split half successfully: 20 + 10 = 30 colonies. Verified arithmetic; success depends on season/forage/skill.
3. Grafting larvae into queen cups is skilled work — demonstration by experienced beekeeper only. Select breeder colonies: gentle, productive, disease-resistant, good honey stores; avoid inbreeding by introducing outside queens periodically.
4. Swarming control: space/supers before congestion, young queens, ventilation/shade, regular inspection in season. Capturing swarms: trained adult, protective clothing, box/hive, evening settling — never disturb bees near public paths.

Products, pollination and health:
1. Honey quality: harvest capped ripe frames/bars, smoke lightly (excess smoke taints), extract/press with clean food-grade equipment, filter, settle, store airtight labelled (apiary, date, batch), moisture low enough to prevent fermentation (refractometer where available), never add sugar/water — adulteration is fraud and health risk.
2. Beeswax: render old comb/cappings in solar wax melter/water bath (adult, fire care), filter, mould blocks for candles/cosmetics/foundation. Propolis: resin collected by bees, scraped, used in varnish/health products outline. Pollen traps outline — take only surplus.
3. Pollination service: hives placed in/near flowering crops (citrus, melon, cucumber, sunflower, cashew outline) by agreement, timing with bloom, pesticide-free window negotiated with farmer, hive density by crop/extension advice. Bees raise fruit set/quality; farmer and beekeeper both gain.
4. Bee health/pests: wax moth (weak colonies, stored comb), small hive beetle, ants/termites (stands, grease/ash barriers), Varroa mite (major globally — monitor/control by current approved methods), foulbrood diseases (report suspect, veterinary/apiary inspector advice, never move infected equipment), pesticide poisoning (communicate spraying, move/cover hives by expert advice).
5. Worked example: 30 hives, honey 10 kg/hive, wax 0.5 kg/hive: honey 300 kg, wax 15 kg. At illustrative honey ₦6,000/kg and wax ₦8,000/kg, revenue = 1,800,000 + 120,000 = ₦1,920,000 before costs. Verified arithmetic.

**Labelled diagram 1 — bee development times:**
```text
   QUEEN:  egg -> larva (royal jelly) -> pupa -> adult   about 16 days
   WORKER: egg -> larva -> pupa -> adult                 about 21 days
   DRONE:  egg -> larva -> pupa -> adult                 about 24 days
   queen cell: large, peanut-shaped, hanging down
```

**Labelled diagram 2 — pollination service:**
```text
   apiary hives placed at crop bloom (agreement with farmer)
   bees forage flowers -> pollen transfer -> fruit set/quality up
   no insecticide during bloom/foraging; water provided; hives removed after
```

| Product/service | Quality point | Market |
|---|---|---|
| Honey | Ripe, capped, clean, labelled | Retail, processors |
| Beeswax | Clean rendered blocks | Candles, cosmetics |
| Nucleus colonies | Laying queen, brood, food | New beekeepers |
| Pollination | Strong colonies at bloom | Crop farmers |

Summary: Splits and queen cells multiply colonies; ripe clean honey, rendered wax and timed pollination diversify apiary income.

Practice:
1. Development days: queen, worker, drone?
2. 40 hives split 25% successfully: new total?
3. State four honey quality practices.
4. Why negotiate pesticide timing with crop farmer?

Answers:
1. About 16, 21, 24 days.
2. Splits = 10; total = 50 colonies.
3. Harvest capped ripe honey, clean equipment, filter/settle, airtight labelled storage, no adulteration (any four).
4. Insecticide during bloom/foraging kills bees and destroys pollination/honey.'),
(8, 'Advanced nutrition and feed milling', '["8", "Advanced nutrition and feed milling", "Pearson square, least-cost thinking, feed quality/mycotoxins", "Ration formulation exercise", "Feed samples, calculators"]'::jsonb, '- **Week 8 — Nutrition II:** Nutrient requirements by stage, Pearson square, energy/protein balance, feed milling, storage, mycotoxin prevention. Activities: Formulation. Resources: Samples.', 'TOPIC: Pearson square, energy–protein balance, feed milling, storage and mycotoxins

Meaning: Ration formulation balances energy, protein, fibre, minerals, vitamins and water for species and stage at least cost without harming health or product quality.

Requirements and Pearson square:
1. Nutrients: energy (carbohydrates/fats — maize, sorghum, cassava, oils), protein/amino acids (soybean, groundnut cake, fish meal, blood meal processed), fibre (forage, bran — ruminants digest via microbes), minerals (calcium/phosphorus, salt, trace), vitamins, water (most critical — clean, always).
2. Stages differ: broiler starter higher protein than finisher; layer needs calcium for shell; lactating cow/sow high energy/protein; dry/pregnant animals controlled condition; fish fry high protein. Ruminants use urea/non-protein nitrogen only under expert formulation — excess poisons; never feed urea to poultry/pigs/horses.
3. Pearson square mixes two ingredients to target protein. Worked example: maize 9% crude protein, soybean meal 44%, target 20% protein mix. Parts maize = 44 − 20 = 24; parts soybean = 20 − 9 = 11; total 35 parts. Maize % = 24÷35×100 = 68.6%; soybean = 31.4%. For 100 kg: 68.6 kg maize, 31.4 kg soybean meal (before minerals/premix adjustment). Verified.
4. Worked example check: protein = 0.686×9 + 0.314×44 = 6.17 + 13.82 = 19.99 ≈ 20%. Verified.
5. Least-cost thinking: cheapest per kg is not cheapest per unit nutrient/performance. Compare cost per kg protein/energy, availability, anti-nutritional factors (raw soybean trypsin inhibitors — heat process; cottonseed gossypol; cassava cyanide — process), palatability, pellet quality.

Feed milling and quality:
1. Milling steps: ingredient inspection, cleaning, grinding (particle size by species), weighing by formula, mixing uniformly, pelleting/crumbling where available, bagging/labelling (formula, date, batch), storage dry/ventilated on pallets, first-in-first-out.
2. Quality tests outline: moisture, crude protein/fibre laboratory analysis, smell/colour, insect infestation, rancidity of fats, pellet durability. Reject mouldy, wet, chemically contaminated ingredients.
3. Mycotoxins: aflatoxin from Aspergillus mould on groundnut/maize in warm moist storage — liver damage, poor growth, egg/milk drop, cancer risk, residues. Prevention: dry grain properly, store dry/ventilated, sort mouldy nuts/grain, use tested ingredients, toxin binders only by professional advice — never feed visibly mouldy feed to "use it up".
4. Worked example: feed cost ₦700/kg, broiler FCR 1.8, gain 2.0 kg: feed eaten = 3.6 kg, feed cost/bird = 3.6 × 700 = ₦2,520. Verified illustrative.
5. Forage quality: young leafy forage higher protein/digestibility; mature stemmy forage needs supplementation; silage/hay quality (Agricultural Science Week 5) decides concentrate need.

**Labelled diagram 1 — Pearson square:**
```text
   maize 9% CP  \                    / 24 parts maize
                  \    target 20%   /
                  /                \
   soybean 44%  /                    \ 11 parts soybean
   parts = diagonal differences; total 35 parts
   maize 68.6%, soybean 31.4% for 20% CP mix
```

**Labelled diagram 2 — feed mill flow:**
```text
   ingredients inspected -> cleaned -> ground -> weighed by formula
        -> mixed uniformly -> pelleted/crumbled -> bagged/labelled
        -> dry store on pallets -> FIFO use, records by batch
```

| Ingredient | Main nutrient | Caution |
|---|---|---|
| Maize/sorghum | Energy | Mould/aflatoxin if wet |
| Soybean meal | Protein/amino acids | Raw bean inhibitors; heat process |
| Groundnut cake | Protein | Aflatoxin risk, test/source carefully |
| Fish meal | Protein, minerals | Cost, salt, adulteration |
| Limestone/oyster shell | Calcium | Balance phosphorus/vitamin D |

Summary: Pearson square balances protein; least-cost formulation, milling discipline and mycotoxin prevention protect performance and food safety.

Practice:
1. Pearson: ingredient A 10% CP, B 40% CP, target 22%: parts and percentages?
2. Feed ₦650/kg, FCR 2.0, gain 1.8 kg: feed cost/bird?
3. State four mycotoxin prevention practices.
4. Why is water called most critical nutrient?

Answers:
1. Parts A = 40−22 = 18; B = 22−10 = 12; total 30. A = 60%, B = 40%.
2. Feed = 3.6 kg; cost = 3.6 × 650 = ₦2,340.
3. Dry grain, dry ventilated store, sort mouldy material, tested ingredients, FIFO, pallets off floor (any four).
4. Body processes, digestion, milk/egg production and temperature control fail quickly without clean water; intake drop cuts feed intake/performance.'),
(9, 'Breeding genetics, health programme and value chain', '["9", "Breeding genetics, health programme and value chain", "Selection, AI outline, KPI records, biosecurity audit, marketing", "Enterprise budget/audit", "Templates, records"]'::jsonb, '- **Week 9 — Genetics/health/value chain:** Heritability/selection, crossbreeding, AI, vaccination/deworming programme planning, KPI dashboard, processing/marketing. Activities: Budget/audit. Resources: Templates.', 'TOPIC: Selection and crossbreeding, artificial insemination outline, KPI dashboard and marketing

Meaning: Genetic improvement, planned health care and honest records raise output per animal. Value-chain thinking follows product from farm to consumer and captures margin fairly.

Genetics and breeding:
1. Heritability: proportion of variation due to genes. Growth/milk yield moderately heritable — selection works; fertility/survival lower heritability — management matters greatly. Selection: choose parents by records (yield, growth, litter, mothering, health), not appearance alone; cull consistently poor/diseased; avoid mating close relatives (inbreeding depression).
2. Crossbreeding: hybrid vigour (heterosis) — local hardiness × exotic production (Friesian × White Fulani dairy crosses, broiler/layer hybrids, pig crosses). Crossbred females often retained as mothers; plan feed/health to match genetic potential — high-potential animals starve on poor management.
3. Artificial insemination (AI): semen collected, tested, frozen/extended, inseminated at heat by trained technician; spreads superior sires, controls venereal disease, needs heat detection/records/cold chain. Embryo transfer outline for elite cattle — specialist, costly.
4. Worked example: selection differential outline — herd average milk 8 L/day, selected sires and dams average 11 L (selection on both parents), heritability teaching figure 0.25: expected response ≈ h² × S = 0.25 × (11 − 8) = 0.75 L/day in offspring. Selecting dams only would give half this response. Verified arithmetic; real prediction uses breeding values.

Health programme, KPIs and value chain:
1. Health programme planned with veterinary service: vaccination schedule by species/disease/area, deworming by faecal/condition/season advice, ectoparasite control (ticks, lice, mange), quarantine new stock, isolation sick, biosecurity audit (gate, visitors, vehicles, feed/water, dead disposal, rodent/bird control), medicine records and withdrawal periods, prompt reporting of notifiable disease signs.
2. KPI dashboard reviewed monthly: mortality %, FCR, hen-day %, hatchability, calving/kidding interval, weaning %, daily gain, milk/cow/day, cost per kg/L/dozen, gross margin. Compare with target and previous batch; investigate deviations before next batch.
3. Value chain: input suppliers → farm production → collection/transport → processing (milk yoghurt/cheese, meat cuts/kilishi, smoked fish, graded eggs, bottled honey) → wholesale/retail → consumer. Margins captured by quality, grading, packaging, branding, cold chain, contracts, cooperative bargaining, direct/online sales — with food-safety licensing where required.
4. Worked example: eggs sold ungraded ₦4,500/crate; graded/packaged ₦5,400/crate; extra cost ₦300/crate. Extra margin = 5,400 − 4,500 − 300 = ₦600/crate. On 200 crates = ₦120,000. Verified illustrative.
5. Worked gross-margin example: 200 layers, egg/manure revenue ₦1,800,000 in a period; variable costs feed ₦1,150,000, veterinary ₦60,000, labour/transport ₦140,000 (total ₦1,350,000). Gross margin = 1,800,000 − 1,350,000 = ₦450,000. Fixed costs (housing depreciation/interest) ₦120,000, so net profit = ₦330,000. Verified arithmetic, illustrative figures.
6. Enterprise budget recap: revenue − variable costs = gross margin; minus fixed costs = net profit; sensitivity check feed price/mortality/price changes before borrowing/expanding.

**Labelled diagram 1 — genetic improvement loop:**
```text
   record performance -> select best parents -> mate/AI (avoid inbreeding)
          ^                                            |
          +------ measure offspring, cull poor --------+
   feed/health/housing must match genetic potential
```

**Labelled diagram 2 — livestock value chain:**
```text
   inputs -> FARM -> collection/transport -> processing -> retail -> consumer
   feed, chicks,    milk/meat/eggs/fish/honey   grading, packaging,
   vet, equipment                               cold chain, branding
   margin captured by quality + safety + market information
```

| KPI | Formula | Action if poor |
|---|---|---|
| Mortality % | deaths ÷ started × 100 | Health/biosecurity review |
| FCR | feed ÷ gain | Feed quality, health, wastage |
| Calving interval | days between calvings | Heat detection, nutrition |
| Cost/dozen eggs | total cost ÷ dozens | Feed, lay rate, mortality |

Summary: Record-based selection/crossbreeding/AI, planned veterinary health, KPI review and value addition convert livestock keeping into improving business.

Practice:
1. Herd average gain 0.6 kg/day, selected sires and dams average 0.9, heritability 0.3: expected response (h² × S) above herd?
2. State four biosecurity audit points.
3. Graded honey adds ₦1,000/kg price, extra cost ₦250/kg, 300 kg: extra margin?
4. Why avoid close inbreeding?

Answers:
1. 0.3 × (0.9 − 0.6) = 0.09 kg/day above herd average (both parents selected).
2. Gate/visitor control, quarantine, vehicle/footbath, feed/water protection, dead disposal, rodent/bird control, isolation pen (any four).
3. Extra margin/kg = ₦750; total = 300 × 750 = ₦225,000.
4. Inbreeding depression: lower fertility, survival, growth, more recessive defects.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/calculation questions timed", "Timed mock and review", "Mock paper"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — housing, poultry, ruminants, micro-stock, aquaculture, bees, nutrition, genetics

Meaning: Revision week. No new topic. Students revise enterprises, indices and calculations from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Housing/poultry (Weeks 1–2): stocking/feeder sums, ventilation signs, manure/biogas, incubation conditions, fertility/hatchability, FCR, hen-day.
2. Ruminants/pigs/micro-stock (Weeks 3–5): lactation/clean milk, daily gain, gestation/litter/weaning indices, rabbit/grasscutter/snail systems.
3. Aquaculture/apiculture (Weeks 6–7): dawn oxygen, pH/ammonia, pond volume/FCR, queen/worker/drone days, honey quality, pollination.
4. Nutrition/genetics/business (Weeks 8–9): Pearson square, mycotoxins, selection/crossbreeding/AI, health programme, KPI table, value chain, gross margin.
5. Exam technique: species + specific practice, formula → substitution → unit, welfare/biosecurity points in management answers, time by marks.

**Labelled diagram 1 — revision concept map:**
```text
   [HOUSING/SPACE]--[POULTRY INDICES]--[DAIRY/BEEF]
          |                |                  |
   [SMALL RUMINANT/PIG]-[MICRO-STOCK]--[FISH WATER]
          |                |                  |
   [BEES/PRODUCTS]--[RATION PEARSON]--[GENETICS/KPI/VALUE CHAIN]
```

**Labelled diagram 2 — index answer layout:**
```text
   Index named -> formula -> numbers with units -> result -> interpretation
   e.g. FCR = 3840/1920 = 2.0 (lower is better)
```

Mock examination (original, past-question-style; 1 hour):
Objective (choose one):
1. Broiler house 160 m² maximum capacity at 11 birds/m² is: A. 1,100 B. 1,600 C. 1,760 D. 2,200
2. Chicken incubation period: A. 17 B. 21 C. 28 D. 31 days
3. Colostrum is important for: A. antibodies B. fat only C. colour D. teeth
4. Pig gestation: A. 31 B. 90 C. 114 D. 150 days
5. Rabbit gestation about: A. 21 B. 31 C. 60 D. 150 days
6. Pond oxygen lowest at: A. noon B. afternoon C. dawn D. midnight only
7. Queen bee development about: A. 16 B. 21 C. 24 D. 31 days
8. Aflatoxin is produced by: A. bacteria B. mould C. virus D. tick
Theory:
9. (a) 1,500 eggs set, 1,275 fertile, 1,148 hatched approx: fertility and hatchability of fertile (5 marks). (b) State incubator conditions (3 marks).
10. (a) 50 does, kidding 90%, litter 1.6: kids born (3 marks). (b) Sow farrows 13 weans 11: mortality % (2 marks).
11. (a) Pearson square: maize 9% CP, soybean 44%, target 18%: percentages (5 marks). (b) State three mycotoxin controls (3 marks).
12. (a) Feed 4,500 kg, fish gain 3,000 kg: FCR and interpretation (3 marks). (b) State four biosecurity audit points (4 marks).

Answers/marking guide:
1. C. 2. B. 3. A. 4. C. 5. B. 6. C. 7. A. 8. B.
9. Fertility = 1275÷1500×100 = 85%. Hatchability = 1148÷1275×100 ≈ 90.0%. About 37.5 °C, humidity 55–60% rising at hatch, turning to day 18, ventilation.
10. Kids = 50×0.90×1.6 = 72. Mortality = 2÷13×100 = 15.4%.
11. Parts maize = 44−18 = 26; soybean = 18−9 = 9; total 35. Maize = 74.3%, soybean = 25.7%. Dry storage, sort mouldy, tested ingredients, FIFO.
12. FCR = 1.5, lower better/efficient. Gate, quarantine, footbath/vehicles, dead disposal, rodent/bird control, isolation.

| Week | Must-know diagram/table | Must-know calculation |
|---|---|---|
| 1–2 | House section; incubator controls | Stocking/feeder space; hatchability; FCR |
| 3–5 | Lactation curve; gestation table | Daily gain; litter/weaning indices |
| 6–7 | Oxygen cycle; bee development | Pond volume; fish FCR; colony splits |
| 8–9 | Pearson square; value chain | Ration %; KPI; extra margin |

Summary: SS 2 Livestock Farming is measured enterprise management: space, indices, water chemistry, ration formulation, genetics and value chain, under welfare and biosecurity.

Practice: Complete the mock above under timed conditions, then mark strictly with the guide and redo every index/calculation that lost formula/unit marks.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'livestock-farming' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'yoruba-language', 'Yoruba Language', 'yoruba', 17, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching (Yoruba orthography)**\n> 1. Yoruba tone marks and underdots in this file must be verified word by word by a qualified Yoruba teacher against the school''s approved textbook/dictionary before printing. Mid tone is normally unmarked; high tone takes acute (á), low tone grave (à); underdots distinguish ẹ, ọ, ṣ from e, o, s. A missing tone/underdot can change meaning. English glosses do not replace correct Yoruba spelling.\n> 2. Topic titles, scope and ceilings were not verified document-by-document against live NERDC curriculum or current WAEC/NECO Yoruba syllabus in this run. Confirm strands, paper structure and prescribed texts/years against official syllabus for candidates'' year. Written-literature set books must be confirmed from official list — do not teach titles from websites alone.\n> 3. Dialect variation is real: standard written Yoruba (èdè àjùmọ̀lò) is the examination target. Respect home dialects; do not mock dialect forms while teaching the standard.\n> 4. Àṣà content on kingship, festivals and traditional religion must be taught factually and respectfully. Learners must never be required to participate in a rite against their faith. No divination is practised in class; Ifá/oríkì are studied as literature/culture in outline only.\n> 5. Proverbs/examples are short commonly taught forms in original explanation; verify exact wording, tones and meanings in approved texts. Do not reproduce prescribed literature texts. Grammar/literature terms must be confirmed against school glossary.\n> 6. Translation/comprehension passages must be school-provided or original teacher-made; do not lift WAEC/NECO past-paper passages without checking copyright/examination rules."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Èdè: Àkàyé àti àkótán', '["1", "Èdè: Àkàyé àti àkótán", "Infer, summarise in own words within limit", "Timed passage + summary", "School passages"]'::jsonb, '- **Week 1 — Àkàyé/àkótán:** Inference, vocabulary in context, main points, summary rules (own words, no examples/opinion, word limit).', 'TOPIC: Inference and summarising in own words

Meaning: **Àkàyé** is reading a passage (àyọkà) and answering questions on it. SS1 taught literal questions; SS2 stresses **inference** — what the passage implies — and **àkótán** (summary): restating main points briefly in one''s own words. Verify Yoruba terms against school glossary.

Question types at SS2: (1) literal — directly stated; (2) inferential — implied by evidence; (3) vocabulary in context — meaning as used, not dictionary first meaning; (4) author''s purpose/tone; (5) summary — main points only. Method: read questions first, read passage twice, underline evidence, answer in complete sentences where required, use passage information not outside knowledge.

Àkótán rules: (1) identify main points, discard examples, repetition, illustrations; (2) rewrite in own words — copying sentences loses marks; (3) keep order/logic of passage; (4) obey word limit (count roughly, state count if required); (5) no personal opinion, no new information; (6) one flowing paragraph unless points required. Common traps: including examples as points, copying topic sentences verbatim, exceeding limit, adding conclusion the author did not make.

```text
ÀKÓTÁN — FLOWCHART
 Read passage twice
        |
 Underline main points (not examples)
        |
 List points in passage order
        |
 Rewrite in OWN words, link smoothly
        |
 Check word limit + no opinion added
```

Example in outline (teacher supplies passage): passage explains three causes of flooding — blocked drainage, heavy rain, building on waterways — with examples of each. Summary keeps three causes, drops examples, own wording, within limit.

Summary (Àkótán): Àkàyé is comprehension — literal and inferential questions answered with evidence; àkótán is main points in own words within limit, without examples or opinion.

Practice:
1. Distinguish literal from inferential questions.
2. State four àkótán rules.
3. Why does copying sentences lose summary marks?
4. Teacher passage: write summary within set limit; peer-check against rules.

Answers (Ìdáhùn):
1. Literal: stated directly. Inferential: implied, must cite evidence.
2. Main points only, own words, passage order, word limit, no opinion (any four).
3. Summary tests understanding/restatement; copying shows location, not comprehension.
4. Assessed: points complete, examples dropped, own words, limit obeyed.'),
(2, 'Èdè: Àròkọ alálàyé àti àríyànjiyàn', '["2", "Èdè: Àròkọ alálàyé àti àríyànjiyàn", "Write expository/argumentative essays", "Planning; debate; drafting", "Model outline"]'::jsonb, '- **Week 2 — Àròkọ:** Alálàyé (explain process/idea), àríyànjiyàn (argue for/against), thesis, paragraphs, proverb/idiom apt use, conclusion.', 'TOPIC: Explaining clearly and arguing persuasively

Meaning: **Àròkọ** is composition/essay. SS1 wrote àròkọ oníròyìn (narrative). SS2 adds **àròkọ alálàyé** (expository — explains how/why) and **àròkọ àríyànjiyàn** (argumentative — argues for or against a proposition). Verify terms in school glossary.

Alálàyé structure: title, introduction defining topic, body paragraphs each explaining one aspect/process in logical order (cause-effect, steps, classification), conclusion restating importance. Language: clear, factual, linking words (lákọ̀ọ́kọ́, lẹ́yìn náà, nítorí náà, ní ìparí — verify tones), examples that clarify, proverb only if apt. Àríyànjiyàn structure: introduction stating position (thesis) clearly, body points with evidence/examples, acknowledge opposing view and answer it (counter-argument), conclusion restating position. Language: persuasive but respectful; no abuse; facts over shouting.

```text
ÀRÒKỌ ÀRÍYÀNJIYÀN — ORGANOGRAM
 Ìfáàrà: position stated clearly
        |
 Point 1 + evidence/example
        |
 Point 2 + evidence/example
        |
 Opposing view -> answer it
        |
 Ìparí: restate position
 Proverb/idiom: apt, not forced. Tones checked.
```

Planning: brainstorm, select 3–4 strong points, order strongest last or first consistently, paragraph = one point. Accuracy: tone marks, underdots (ẹ/ọ/ṣ), sentence boundaries. Length/word guidance per school/WAEC requirement — confirm current requirement, do not teach from memory.

Summary: Alálàyé explains in logical order; àríyànjiyàn argues a clear position with evidence, answers opposition, and concludes firmly — both in accurate standard Yoruba.

Practice:
1. Distinguish alálàyé from àríyànjiyàn and oníròyìn.
2. Plan àríyànjiyàn: "Fóònù alágbèéká ṣe àǹfààní fún akẹ́kọ̀ọ́ ju ìpalára lọ" (mobile phones benefit students more than harm — verify wording/tones before use).
3. State four linking expressions with glosses (verify tones).
4. Write introduction stating a clear position on the topic above.

Answers/marking points:
1. Explain vs argue vs narrate; purpose and structure differ.
2. Thesis, 3 points + evidence, counter-argument answered, conclusion.
3. E.g. lákọ̀ọ́kọ́ (firstly — verify tones), lẹ́yìn náà (after that), nítorí náà (therefore), ní ìparí (finally) — tones verified by teacher.
4. Position unmistakable in introduction; respectful, factual tone.'),
(3, 'Èdè: Lẹ́tà kíkọ', '["3", "Èdè: Lẹ́tà kíkọ", "Write formal/informal letters correctly", "Letter drafting", "Model formats"]'::jsonb, '- **Week 3 — Lẹ́tà:** Formal vs informal lẹ́tà (Yoruba labels per school glossary), addresses, date, salutation, body, closing; application/complaint letters.', 'TOPIC: Formal and informal letters in standard Yoruba

Meaning: **Lẹ́tà** is a letter. SS2 masters formal letters (to school, organisation, newspaper in outline) and informal letters (to family/friend), with correct layout in standard Yoruba. Verify school terminology for formal/informal and required layout — examination boards specify formats; confirm current WAEC/NECO requirement.

Formal letter elements in outline: writer''s address, date, recipient''s address/title, salutation (e.g. Ọ̀gá mi / Alàgbà — verify usage), heading/subject where required, body paragraphs (purpose first, details, requested action), polite closing, signature and full name. Tone: respectful, clear, no slang, no proverb stuffing. Types: application (ìwé ẹ̀bẹ̀ fún iṣẹ́/ààyè in outline), complaint, request, letter to editor. Informal letter: writer''s address, date, affectionate salutation, news/feelings in organised paragraphs, warm closing. Tone: personal, idiom/proverb natural, still accurate orthography.

```text
LẸ́TÀ FORMAL — LAYOUT ORGANOGRAM (verify board format)
 Writer''s address
 Date
 Recipient''s address / title
 Salutation
 Heading (subject) where required
 Body: purpose -> details -> action requested
 Polite closing
 Signature + full name
```

Common faults: missing addresses/date, slang in formal letter, purpose buried at end, tone errors changing meaning, signing only nickname in formal letter, mixing English layout uncritically where board expects Yoruba conventions — teach board format explicitly.

Summary: Formal lẹ́tà is respectful, purposeful and correctly laid out; informal lẹ́tà is warm and personal. Both require accurate tones/underdots.

Practice:
1. List formal-letter elements in order.
2. Distinguish formal from informal tone with examples.
3. Draft formal letter requesting library books for school (teacher sets details).
4. Draft informal letter to a friend about school term.

Answers/marking points:
1. As organogram, board format verified.
2. Respectful/clear/no slang vs warm/personal/idiomatic.
3–4. Assessed: layout, purpose early (formal), paragraphs, closing, orthography.'),
(4, 'Èdè: Gbólóhùn', '["4", "Èdè: Gbólóhùn", "Analyse sentence types/structure", "Sentence analysis", "Chart"]'::jsonb, '- **Week 4 — Gbólóhùn:** Simple/compound/complex in outline, subject–verb–object order, ẹ̀yán (qualifier), negation, question forms (verify terms).', 'TOPIC: Sentence types, word order and qualification

Meaning: **Gbólóhùn** is a sentence. SS1 identified word classes (ìsọ̀rí ọ̀rọ̀); SS2 analyses how words combine into sentences and how meaning changes with structure. Verify grammar terms (ẹ̀yán, àpólà (phrase) and others) against school glossary before teaching labels.

Word order in outline: Yoruba basic order is subject–verb–object. Example: "Ọmọ náà ka ìwé náà" (The child read the book — verify tones: ọmọ, ìwé). Qualifiers (**ẹ̀yán** in outline) follow/attach to nouns they qualify; possessives and demonstratives have set positions taught from textbook. Negation and question formation use particles/patterns from textbook (e.g. kò / kì í in outline, ṣé for yes/no questions in outline — verify forms/tones with examples). Sentence types in outline: simple (one main clause), compound (joined clauses), complex (main + subordinate) — Yoruba labels per glossary; joining words (àti, ṣùgbọ́n, nítorí, tí in outline) signal relations.

```text
GBÓLÓHÙN — STRUCTURE ORGANOGRAM
 Ọmọ náà      ka       ìwé náà
 Subject  +  Verb  +   Object
 (who)      (action)  (what)
 Qualifier (ẹ̀yán) attaches to noun it qualifies.
 Verify tones/labels in school glossary.
```

Analysis method: find verb first, ask who/what does it (subject), what receives it (object), then qualifiers and joining words. Translation trap: English adjective-before-noun order must not be copied into Yoruba.

Summary: Gbólóhùn analysis finds verb, subject, object, qualifiers and clause relations; Yoruba order differs from English and must be respected.

Practice:
1. Analyse subject/verb/object: "Olùkọ́ náà kọ́ àwọn akẹ́kọ̀ọ́" (verify tones/meaning with teacher).
2. Distinguish simple, compound and complex sentences in outline.
3. Why must English word order not be copied into Yoruba?
4. Join two simple sentences with ṣùgbọ́n / nítorí (teacher supplies, tones checked).

Answers:
1. Olùkọ́ náà = subject, kọ́ = verb, àwọn akẹ́kọ̀ọ́ = object (verify).
2. One clause; joined equal clauses; main + subordinate.
3. Qualifier/order rules differ; copying produces un-Yoruba sentences, meaning/accuracy lost.
4. Assessed: joining word apt, tones/underdots accurate.'),
(5, 'Èdè: Fonọ́lọ́jì advanced', '["5", "Èdè: Fonọ́lọ́jì advanced", "Apply elision/assimilation, tone in context", "Minimal-pair drills", "Sound chart"]'::jsonb, '- **Week 5 — Fonọ́lọ́jì:** Ìsúnkì/ìjẹyọ (elision/assimilation outline), syllabic nasal, tone changes in compounds, àkọtọ́ traps.', 'TOPIC: Elision, assimilation, syllabic nasal and tone in connected speech

Meaning: **Fonọ́lọ́jì** studies sounds. SS1 covered vowels, consonants, tones, underdots. SS2 studies what happens when words meet: sounds drop, merge or change, and spelling must still follow standard **àkọtọ́** (orthography). Verify process names (ìsúnkì, ìjẹyọ and related terms) in school glossary.

Processes in outline: (1) **Elision** — a vowel/sound drops where words join in speech; writing follows standard convention taught in textbook, not every spoken reduction. (2) **Assimilation** — a sound becomes like neighbouring sound. (3) **Syllabic nasal** — n/m carrying tone as syllable (e.g. in names/words from textbook). (4) **Tone in compounds/connected speech** — tones may change from citation form; dictionary tone is starting point, context rules from textbook. (5) **Minimal pairs** — words differing only by tone/underdot (teacher supplies verified pairs; learners must hear and spell difference). Àkọtọ́ traps: e/ẹ, o/ọ, s/ṣ confusion; missing tone where required; writing dialect pronunciation as standard spelling.

```text
FONỌ́LỌ́JÌ IN CONTEXT — ORGANOGRAM
 Word alone (dictionary tone)
        |
 Words join in sentence
        |
 Elision / assimilation / tone change (outline)
        |
 Standard àkọtọ́ spelling for examination
 Speech varies; written standard is target.
```

Drill method: listen–repeat–spell–use in sentence. Dictation (àkọsílẹ̀ in outline, verify term) with tone/underdot marking is core SS2 practice.

Summary: Connected speech drops/merges sounds and shifts tones; examination writing follows standard àkọtọ́. Minimal-pair and dictation drills build accuracy.

Practice:
1. Distinguish elision from assimilation in outline.
2. What is a syllabic nasal?
3. State three àkọtọ́ traps.
4. Dictation: teacher reads verified sentences; learners write with tones/underdots.

Answers:
1. Sound drops vs sound becomes like neighbour.
2. Nasal consonant forming syllable, carrying tone.
3. e/ẹ, o/ọ, s/ṣ; missing tones; dialect spelling (any three).
4. Assessed on tone/underdot accuracy.'),
(6, 'Àṣà: Oyè jíjẹ, ìjọba ìbílẹ̀', '["6", "Àṣà: Oyè jíjẹ, ìjọba ìbílẹ̀", "Explain kingship/chieftaincy, councils", "Chart discussion", "Chart"]'::jsonb, '- **Week 6 — Oyè/ìjọba:** Ọba, ìjòyè, ìgbìmọ̀, ààfin, selection/installation outline, checks on power, modern local government link.', 'TOPIC: Ọba, ìjòyè, councils and checks on power

Meaning: **Àṣà** is culture/custom. Traditional Yoruba government centred on the **ọba** (king) in the **ààfin** (palace), advised and checked by chiefs (**ìjòyè**) and councils, with town/quarter organisation below. Systems varied by kingdom (e.g. Ọ̀yọ́, Ifẹ̀, Ìjẹ̀bú, Èkìtì in outline) — teach general principles, verify local details, do not present one town''s system as universal. Tone-markings of names/titles to verify.

Structure in outline: ọba as symbol of unity, custodian of custom, final arbiter; ìjòyè/chiefs heading quarters, lineages, military, religious or occupational groups; council deliberation before major decisions; palace officials; age grades, guilds and women''s leaders (e.g. ìyálọ́jà, market leader, in outline) with defined roles. Selection in outline: eligible royal lineages, kingmakers'' consultation, divination/ritual elements described factually only, installation ceremonies — no participation required, no divination practised. Checks on power: council advice, custom/law, religious sanctions in belief, public opinion, deposition/removal customs in extreme cases in outline; Ọ̀yọ́ Mèsì and checks on Aláàfin are standard textbook illustration — verify details.

```text
ÌJỌBA ÌBÍLẸ̀ — ORGANOGRAM (general outline; varies by kingdom)
              +-----------+
              |    ỌBA    | unity, custom, final arbiter
              |  (ààfin)  |
              +-----+-----+
                    | advised / checked by
              +-----v-----+
              | ÌJÒYÈ /   | chiefs, council,
              | council   | kingmakers
              +-----+-----+
                    |
        +-----------+-----------+
        |                       |
  Quarters / lineages     Guilds, age grades,
                          women''s leaders
 Verify titles/system for locality taught.
```

Modern link: traditional rulers today play cultural/advisory/community roles alongside elected local/state government; constitutional position varies — verify current law, avoid political claims. Values: consultation, respect for elders, communal responsibility, restraint of power.

Summary: Traditional government joined ọba, ìjòyè and councils with checks through custom and consultation; forms varied by kingdom and now sit alongside modern government in cultural/advisory roles.

Practice:
1. State three roles of the ọba in outline.
2. How was an ọba''s power checked?
3. State roles of ìjòyè and ìyálọ́jà in outline.
4. Why must one kingdom''s system not be taught as universal?

Answers:
1. Unity symbol, custom custodian, arbiter, community head (any three).
2. Council, custom/law, public opinion, religious belief, removal custom in outline.
3. Chiefs: quarters/lineages/advice. Ìyálọ́jà: market/women''s leadership (verify).
4. Kingdoms differed in titles, councils, selection; local verification required.'),
(7, 'Àṣà: Ọdún àti ẹ̀sìn ìbílẹ̀', '["7", "Àṣà: Ọdún àti ẹ̀sìn ìbílẹ̀", "Explain festivals/beliefs factually", "Discussion", "Chart"]'::jsonb, '- **Week 7 — Ọdún/ẹ̀sìn:** Òrìṣà in outline, annual festivals, masquerade (egúngún) as culture, respect/no participation rule.', 'TOPIC: Òrìṣà, annual festivals and masquerade as culture

Meaning: Traditional Yoruba religion (**ẹ̀sìn ìbílẹ̀**) centres on Olódùmarè (Supreme Being) and **òrìṣà** (divinities) associated with nature, crafts and human concerns, with ancestors (**egúngún** in outline) honoured. Teach factually and respectfully as culture/history; learners never participate in rites against faith, and no divination is practised. Verify names/tones and local festival details.

Outline content: Olódùmarè as creator; òrìṣà examples commonly taught (e.g. Ṣàngó — thunder, Ògún — iron/war/craft, Ọ̀ṣun — river/fertility, Ifá/Ọ̀rúnmìlà — wisdom/divination literature) — verify spellings/tones/associations in approved text, present as belief system, not as class practice. **Ọdún** (annual festivals) renew community bonds, honour òrìṣà/ancestors, display music, dance, costume, food and moral teaching; egúngún masquerade honours ancestors and entertains/teaches. Social functions: unity, identity, moral instruction, tourism/economy, preservation of oral literature. Change: many Yoruba today are Muslim/Christian; festivals may be cultural celebrations, religious observances, or both — respect each family''s position, avoid stereotyping.

```text
Ẹ̀SÌN ÌBÍLẸ̀ / ỌDÚN — ORGANOGRAM (outline; verify names/tones)
           OLÓDÙMARÈ (Supreme Being)
                    |
        +-----------+-----------+
        |                       |
      ÒRÌṢÀ                 EGÚNGÚN
  divinities in belief    ancestors honoured
        |                       |
        +-----------+-----------+
                    |
              ỌDÚN festivals
     unity, music, dance, moral teaching
 Study as culture. No rite participation in class.
```

Summary: Traditional belief honours Olódùmarè, òrìṣà and ancestors; ọdún festivals unite community and preserve arts/morals. Study is factual and respectful, without participation.

Practice:
1. Distinguish Olódùmarè, òrìṣà and egúngún in outline.
2. State four social functions of ọdún.
3. How should festivals be treated in a multi-faith class?
4. State two ways festivals preserve oral literature.

Answers:
1. Supreme Being; divinities; ancestor masquerade/honour (outline).
2. Unity, identity, morals, arts, economy/tourism (any four).
3. Factual, respectful, no forced participation, no mockery/stereotyping.
4. Songs, oríkì, proverbs, drama performed/transmitted.'),
(8, 'Lítíréṣọ̀ alóhùn advanced', '["8", "Lítíréṣọ̀ alóhùn advanced", "Analyse Ifá/oríkì/ẹ̀gún/àlọ́ as literature", "Performance/analysis", "Prescribed texts"]'::jsonb, '- **Week 8 — Alóhùn:** Oríkì Ifá, ẹ̀gún drama, àlọ́ Ìjàpá — form, performance, themes, appreciation terms.', 'TOPIC: Oral literature as performance and moral philosophy

Meaning: **Lítíréṣọ̀ alóhùn** is oral literature — performed, memorised, communal. SS1 introduced òwe (proverbs), oríkì (praise poetry) and àlọ́ (folktales). SS2 analyses prescribed oral forms at appreciation level: Ojúlówó Oríkì Ifá, Ẹ̀gún Aláré (drama) and Àkójọpọ̀ Àlọ́ Ìjàpá in SS1 outline — verify titles/authors/genre labels against official WAEC list; no text reproduced, no divination practised.

Appreciation points: (1) **Form** — oríkì praise-names, epithets, repetition, rhythm; àlọ́ opening/closing formulas, animal characters (Ìjàpá the tortoise as trickster in outline), song interludes; drama dialogue, costume, audience response. (2) **Performance** — voice, gesture, music, audience participation; oral text lives in performance, print is record. (3) **Themes/morals** — wisdom, pride and fall, greed, patience, communal values; Ifá verses as repository of philosophy/history in outline. (4) **Language** — proverb, idiom, imagery, tone-play; translation loses sound — explain effect in Yoruba terms. (5) **Preservation** — memorisation, apprenticeship, modern recording/print; dangers of loss.

```text
LÍTÍRÉṢỌ̀ ALÓHÙN — APPRECIATION ORGANOGRAM
 Form (oríkì / àlọ́ / drama)
        |
 Performance (voice, music, audience)
        |
 Language (òwe, imagery, rhythm)
        |
 Theme / moral for community
 Evidence from prescribed text + effect.
```

Essay method: name form, cite moment/image from text in hand, explain performance/language effect, link to theme, judge. Retelling tale without analysis earns low marks.

Summary: Oral literature is performed communal art: oríkì, àlọ́ and drama carry philosophy and morals through form, performance and proverb-rich language.

Practice:
1. Distinguish oríkì, àlọ́ and oral drama by form.
2. State three performance features and their effects.
3. How does Ìjàpá function as trickster in outline?
4. State three ways oral literature is preserved today.

Answers:
1. Praise poetry; folktale narrative; enacted dialogue/costume.
2. Voice, music/song, gesture, audience response — memory, emotion, participation.
3. Cleverness exposing greed/pride; wins by wit, sometimes punished (verify text).
4. Memorisation/apprenticeship, print, recording/media, school study (any three).'),
(9, 'Lítíréṣọ̀ kíkọ comparative', '["9", "Lítíréṣọ̀ kíkọ comparative", "Compare written prose/drama/poetry", "Comparative essay", "Prescribed texts"]'::jsonb, '- **Week 9 — Kíkọ:** Written prose/drama/poetry appreciation, comparison, evidence, judgement.', 'TOPIC: Appreciation, comparison and judgement in written literature

Meaning: **Lítíréṣọ̀ kíkọ** is written literature — authored prose, drama and poetry in print. SS2 compares written texts (prescribed list verified from official syllabus) and transfers appreciation terms across genres. No prescribed text reproduced; teach with books open.

Appreciation framework: (1) **Prose** — plot, character, setting, theme, narrative voice, language. (2) **Drama** — dialogue, stage directions, conflict, character, audience effect, theme. (3) **Poetry** — speaker, image, rhythm/rhyme where present, form, tone, theme. Comparison method (as Literature in English Week 1): thesis naming both texts, point-by-point paragraphs balanced across texts, evidence + effect, judgement conclusion. Themes commonly compared: ìwà ọmọlúàbí (good character), power and pride, love/marriage, tradition and change, suffering and endurance — verify in set texts, never assume theme without evidence.

```text
COMPARATIVE LÍTÍRÉṢỌ̀ — PARAGRAPH ORGANOGRAM
 Point (shared theme/technique)
        |
        +--> Text A: evidence + effect
        |
        +--> Text B: evidence + effect
        |
        +--> Judgement: significance of difference
 Balance both texts. No retelling alone.
```

Language accuracy: literary answers in Yoruba need standard orthography, tone marks, and precise terms (verify glossary: e.g. kókó ọ̀rọ̀ theme, ìwà ẹ̀dá character in outline). Quote only short checked phrases from edition in hand.

Summary: Written prose, drama and poetry are appreciated by genre-appropriate evidence and compared point-by-point with balanced judgement.

Practice:
1. State appreciation points for prose, drama and poetry.
2. Plan comparative essay on ìwà ọmọlúàbí in two set texts (teacher names texts).
3. Why does retelling earn low marks?
4. State three literary terms with glosses (verify tones/glossary).

Answers/marking points:
1. As framework above, genre-specific.
2. Thesis, balanced points, evidence/effect, judgement.
3. Analysis/judgement marked, not story memory alone.
4. Assessed against school glossary, tones accurate.'),
(10, 'Revision and mock', '["10", "Revision and mock", "Answer WAEC-style Èdè/Lítíréṣọ̀/Àṣà", "Timed mock", "Practice paper"]'::jsonb, '- **Week 10 — Mock:** Mixed WAEC-style practice with answers/marking points.', 'TOPIC: Whole-term integration — no new topic

Revision map — expand each line from memory before looking back:
| Week | Must be able to do unaided |
|---|---|
| 1 | Àkàyé inference; àkótán rules |
| 2 | Alálàyé vs àríyànjiyàn structure |
| 3 | Formal/informal lẹ́tà layout/tone |
| 4 | Gbólóhùn analysis, word order |
| 5 | Elision/assimilation, àkọtọ́ traps |
| 6 | Ọba/ìjòyè/council, checks |
| 7 | Ọdún/ẹ̀sìn outline, respectful treatment |
| 8 | Alóhùn form/performance/theme |
| 9 | Kíkọ comparison, evidence/judgement |

Timed term mock (original questions, WAEC style; confirm real paper structure from current WAEC/NECO syllabus). Teacher supplies àkàyé passage and names set texts. 2 hours, 60 marks: answer all sections as directed.
**Section A — Èdè (25):** Àkàyé passage: literal, inferential, vocabulary questions + àkótán within limit (15); àròkọ àríyànjiyàn plan + introduction OR formal lẹ́tà (10).
**Section B — Gírámà/Fonọ́lọ́jì (10):** Analyse two gbólóhùn; explain elision/assimilation; correct àkọtọ́ errors (teacher supplies).
**Section C — Àṣà (10):** Explain ọba/ìjòyè checks (5); social functions of ọdún (5).
**Section D — Lítíréṣọ̀ (15):** Compare two prescribed texts (alóhùn or kíkọ) on a named theme, balanced with evidence and judgement.

Mock marking points:
**A.** Inference evidenced; summary main points/own words/limit; essay thesis/counter-argument or letter layout/purpose; orthography.
**B.** Verb/subject/object/qualifier; processes defined; e/ẹ, o/ọ, s/ṣ and tones corrected.
**C.** Council/custom/opinion checks; unity/identity/morals/arts functions; factual, no stereotyping.
**D.** Thesis, balanced points, form/performance/language evidence, theme, judgement; retelling alone low.

Examination technique: (1) Read instructions/limits first. (2) Àkótán: own words, no examples/opinion. (3) Àròkọ/lẹ́tà: plan, purpose/position early. (4) Check every ẹ/ọ/ṣ and tone before submitting. (5) Lítíréṣọ̀: evidence + effect + judgement, balance texts. (6) Attempt every section.

End of SS2 Second Term Yoruba Language source. Teacher verification flags are at the head of this file; re-check tones/underdots, prescribed texts, paper structure and ceilings against approved syllabus/textbook before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss2', 'marketing', 'Marketing', 'business', 18, true, '["Week", "Topic", "Key content", "WAEC/NECO foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing; do not label this \"the NERDC scheme\" until seen. Some schemes introduce marketing in SS1 or place sales management, retailing in depth or international marketing in SS2 Second Term instead of parts of this sequence — move whole weeks to match, and use displaced weeks as WAEC foundation.\n2. **Examples and platforms that change:** social-media platforms, payment systems, regulator names and market examples must be confirmed as current before printing; none is asserted here as current. Nigerian examples are generic (food, telecoms, banking, retail) so they age slowly.\n3. **Money figures are teaching figures**, chosen round for SS2 arithmetic — not current prices, costs or margins.\n4. **Diagrams are labelled ASCII charts and organograms in monospace blocks.** Copy labels exactly; in WAEC an unlabelled diagram earns little.\n5. **Syllabus-scope flag (Hermes review):** Weeks 2 (STP/positioning), 5 (PLC), 6 (break-even/mark-up) and 9 (services/ethics/green marketing) go beyond the WAEC/NECO marketing topic lists as checked — treat them as enrichment that supports, not replaces, examinable topics. Conversely, WAEC/NECO topics not covered this term — merchandising detail, transport documents, warehousing, price determinants and haggling, market unions/facilitators, international marketing, ICT/e-marketing abuses, entrepreneurship and market outlets, history/functions of marketing — must be confirmed in the other terms before the year plan is signed off.\n6. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: revision with a timed mock in WAEC style, answers and technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Marketing concept and environment', '["1", "Marketing concept and environment", "Meaning, marketing vs selling, orientations, 4Ps/7Ps, micro/macro environment", "Concept definitions; environment analysis"]'::jsonb, '- **Week 1 — Marketing concept:** Definitions; needs, wants, demand, exchange, value, satisfaction; production, product, selling, marketing and societal orientations; marketing versus selling; marketing mix 4Ps and services 7Ps; internal, micro (customers, competitors, suppliers, intermediaries, publics) and macro (political, economic, social, technological, environmental, legal — PESTEL) environment.', 'TOPIC: What marketing is; orientations; the marketing mix; environment

**Marketing** is the process by which companies create value for customers and build strong customer relationships in order to capture value from customers in return — in WAEC''s shorter form, the activities involved in identifying, anticipating and satisfying customer needs profitably. Core ideas: **needs** (basic requirements — food, shelter), **wants** (needs shaped by culture/personality — a specific food, a smartphone), **demand** (wants backed by purchasing power), **exchange** (obtaining something by offering something in return), **value and satisfaction** (benefits received versus cost paid).

**Orientations** show how firms think: **production** concept (make it cheap and available), **product** concept (make it best quality/features), **selling** concept (push hard with promotion — starts from the factory, focuses on existing products, aims at sales volume), **marketing** concept (starts from the target market, focuses on customer needs, aims at profit through satisfaction), **societal marketing** concept (satisfy customers while protecting society''s long-term welfare). **Marketing versus selling** is the classic WAEC distinction: selling sells what the firm makes; marketing makes what the firm can sell — research first, product second.

The **marketing mix** is the set of controllable tools: **Product, Price, Place (distribution), Promotion** — the 4Ps. Services add **People, Process, Physical evidence** — 7Ps (Week 9).

```text
THE MARKETING MIX (4Ps)
+---------------------+---------------------+
| PRODUCT             | PRICE               |
| quality, features,  | list price,         |
| brand, packaging    | discounts, credit   |
+---------------------+---------------------+
| PLACE               | PROMOTION           |
| channels, coverage, | advertising, selling,|
| logistics, outlets  | PR, digital         |
+---------------------+---------------------+
All four Ps are built around the target customer.
```

**Marketing environment:** internal (the firm''s own resources, departments); **micro-environment** — customers, competitors, suppliers, marketing intermediaries, publics (media, government, community); **macro-environment** — political, cultural, religious, economic, technological and social factors (the WAEC syllabus list), conveniently framed as **PESTEL**: Political, Economic (income, inflation, exchange rate), Social/cultural (including religious), Technological, Environmental, Legal forces. The firm controls its mix, influences its micro-environment, and only adapts to macro forces — hence environmental scanning.

Summary: Marketing satisfies needs profitably through exchange; the marketing concept starts from the customer, selling starts from the product. The 4Ps are controllable; PESTEL forces are not.

Practice:
1. Distinguish needs, wants and demand with one product example.
2. State three differences between the selling concept and the marketing concept.
3. A drinks firm faces rising sugar taxes and a new social-media trend. Classify each force (micro/macro, PESTEL letter) and suggest a response.

Answers:
1. Need: thirst/food. Want: a particular branded drink. Demand: wanting it and able to pay.
2. Starting point (factory vs market), focus (existing products vs customer needs), aim (sales volume vs profit through satisfaction).
3. Sugar tax: macro, Political/Legal (also Economic) — reformulate, adjust price/pack sizes. Social trend: macro Social/Technological — engage via digital promotion, new flavours.'),
(2, 'Segmentation, targeting, positioning', '["2", "Segmentation, targeting, positioning", "Bases of segmentation, target strategies, positioning, niche/mass marketing", "STP applied to products"]'::jsonb, '- **Week 2 — STP:** Market segmentation bases — geographic, demographic, psychographic, behavioural; requirements of effective segments (measurable, accessible, substantial, differentiable, actionable); targeting strategies — undifferentiated, differentiated, concentrated/niche, micromarketing; positioning and perceptual maps; repositioning.', 'TOPIC: Dividing markets and choosing where to compete

No firm can serve everyone well. **Market segmentation** divides a market into groups of buyers with similar needs/characteristics who respond similarly to marketing. Bases: **geographic** (region, urban/rural, climate), **demographic** (age, gender, income, occupation, family size — easiest to measure), **psychographic** (lifestyle, personality, social class), **behavioural** (usage rate, loyalty, benefits sought, occasion). Effective segments are **measurable, accessible, substantial (large/profitable enough), differentiable and actionable**.

**Targeting strategies:** **undifferentiated (mass) marketing** — one offer for all (basic commodities); **differentiated** — separate offers per segment (different phone models per income level); **concentrated/niche** — one segment served deeply (luxury, specialist products); **micromarketing** — local or individual customisation. Choice weighs segment size/growth, profitability, competition, and firm resources.

**Repositioning** later moves a brand to a new place in customers'' minds (e.g. a low-price brand relaunching up-market with new packaging and price). **Positioning** is arranging for a product to occupy a clear, distinctive, desirable place in target customers'' minds relative to competitors — on attributes (quality, price), benefits, usage occasion or user type. A **perceptual map** plots brands on two dimensions to find gaps.

```text
PERCEPTUAL MAP — bottled drinks (teaching example)
  High price |                  Brand A (premium)
  Mid price  |        Brand B        Brand D
  Low price  | Brand C
             +----------------------------------
               Low quality        High quality
  Gap: high quality at low price = positioning opportunity.
STP FLOW: Segmentation --> Targeting --> Positioning
```

Summary: Segment by geography, demographics, psychographics or behaviour; target mass, differentiated, niche or micro; position distinctively in the customer''s mind.

Practice:
1. A bank launches a student account. Segment the market on two bases and state the targeting strategy.
2. List four requirements of an effective segment.
3. Using a perceptual map, explain how a new soap brand might find a positioning gap.

Answers:
1. Demographic (age/students, low income) and behavioural (mobile-first, small frequent transactions); concentrated/niche or differentiated targeting.
2. Measurable, accessible, substantial, actionable (also differentiable).
3. Plot rival soaps by price and quality/benefit; choose an unoccupied combination the firm can deliver credibly.'),
(3, 'Consumer behaviour', '["3", "Consumer behaviour", "Buying decision process, influences, buyer types, organisational buying", "Decision stages with examples"]'::jsonb, '- **Week 3 — Consumer behaviour:** Five-stage buying decision process; psychological influences (motivation, perception, learning, beliefs/attitudes); personal (age, occupation, income, lifestyle), social (family, reference groups, roles/status) and cultural influences; types of buying behaviour (complex, dissonance-reducing, habitual, variety-seeking); organisational/industrial buying in outline.', 'TOPIC: How buyers decide; influences on buying

The **buying decision process** has five stages: **need recognition** (internal stimulus — hunger; external — advert), **information search** (personal, commercial, public, experiential sources), **evaluation of alternatives** (comparing attributes), **purchase decision** (brand, seller, quantity, timing, payment — influenced by others'' attitudes and unexpected events), post-purchase behaviour (satisfaction if performance meets or exceeds expectation, dissatisfaction if below; separately, **cognitive dissonance** — doubt about whether the right choice was made — is common after expensive or risky purchases even when the product performs, hence follow-up calls, guarantees and reviews). Marketers act at every stage: trigger needs, supply information, highlight deciding attributes, ease purchase, and reassure after sale to win repeat buying and referrals.

**Influences:** **cultural** (culture, subculture, social class); **social** (reference groups, family — often the strongest influence, roles and status); **personal** (age/life-cycle stage, occupation, economic situation, lifestyle, personality); **psychological** (motivation, perception — selective attention/distortion/retention, learning, beliefs and attitudes). **Types of buying behaviour:** complex (expensive, risky, many brand differences — car, house), dissonance-reducing (expensive, few differences — carpet, furniture), habitual (cheap, frequent, few differences — salt, matches), variety-seeking (cheap, many differences — snacks, biscuits).

**Organisational buying** (businesses, government, institutions) differs: fewer, larger buyers; derived demand; professional purchasing; group decisions; formal procedures (tenders, quotations); closer supplier relationships. WAEC contrasts consumer and organisational markets directly.

```text
BUYING DECISION PROCESS
Need recognition -> Information search -> Evaluation
      ^                                        |
      |                                        v
Post-purchase behaviour <---- Purchase decision
(satisfaction / dissonance)
Influences at every stage: cultural | social | personal | psychological
```

Summary: Buyers move through five stages, filtered by cultural, social, personal and psychological influences. Expensive/risky purchases get complex behaviour; cheap frequent ones become habit.

Practice:
1. Trace a student''s purchase of a smartphone through the five stages.
2. Classify buying behaviour for salt, a wedding outfit and a new brand of biscuit, justifying each.
3. State three differences between consumer and organisational buying.

Answers:
1. Need (old phone fails/social), search (friends, reviews, shops), evaluation (camera, battery, price), purchase (seller, payment plan), post-purchase (satisfaction/dissonance, reviews).
2. Salt: habitual. Wedding outfit: complex (cost, social risk). Biscuit: variety-seeking.
3. Organisational: fewer/larger buyers, derived demand, professional/formal procedures (also group decisions).'),
(4, 'Marketing research and information', '["4", "Marketing research and information", "Research process, primary/secondary data, sampling, questionnaire, MIS", "Research design; data sources"]'::jsonb, '- **Week 4 — Marketing research:** Meaning and uses; research process (define problem, plan, collect, analyse, report); primary data (survey, observation, experiment, focus groups) versus secondary data (internal records, government statistics, publications); sampling (random, stratified, quota, convenience) and sample size; questionnaire design rules; marketing information system.', 'TOPIC: Gathering evidence for marketing decisions

**Marketing research** is the systematic design, collection, analysis and reporting of data relevant to a marketing decision — launching products, setting prices, choosing locations, testing adverts, measuring satisfaction. The **research process:** define the problem and objectives → develop the research plan (sources, methods, instruments, sample) → collect data → analyse → present findings and recommendations. A poorly defined problem wastes the whole exercise: "sales are falling" is a symptom; research must find whether cause is price, quality, distribution or competition.

**Secondary data** already exist: internal records (sales, complaints), government statistics, trade publications, previous research — cheap and fast, but may be outdated or not fit the exact problem. **Primary data** are collected for the purpose: **surveys** (questionnaires — flexible, but people may not answer truthfully), **observation** (watching behaviour — truthful actions, no motives), **experiments** (test markets, price tests — cause and effect), **focus groups** (small guided discussions — depth, small numbers), interviews.

**Sampling:** studying a part to infer the whole. **Probability** samples (simple random, stratified — population divided into groups, sampled within each) allow statistical inference; **non-probability** samples (quota, convenience) are cheaper and quicker but carry no measurable sampling error, so results may be unrepresentative (bias risk). Sample size balances accuracy against cost/time. **Questionnaire rules:** simple clear language, one idea per question, no leading questions, logical order (easy first, sensitive last), closed questions for counting, open questions for depth, pre-test before full use. A **marketing information system (MIS)** continuously collects and distributes internal records, marketing intelligence (competitor/market monitoring) and research findings to decision-makers.

```text
RESEARCH PROCESS
Define problem -> Plan (sources/methods/sample) -> Collect
      ^                                                |
      |                                                v
Decide & act <---- Report findings <---- Analyse data
Secondary data first (cheap) -> Primary data for the gaps.
```

Summary: Research defines the problem before collecting anything; secondary data first, primary data by survey, observation, experiment or focus group; sampling and questionnaire quality decide whether findings can be trusted.

Practice:
1. A bakery''s sales fall after a rival opens nearby. Frame two researchable problems and one method for each.
2. Distinguish primary from secondary data with examples; state when each is preferred.
3. Write two good questionnaire questions and one leading question to avoid, for a school canteen survey.

Answers:
1. E.g. Is the fall due to price or product range? (customer survey/exit interviews.) Which customer groups switched? (sales records analysis + focus group.)
2. Primary: collected for the purpose (survey). Secondary: existing (sales records, statistics). Secondary first for speed/cost; primary when data must fit the exact decision.
3. Good: "How many times did you buy lunch here in the last 7 days? (0 / 1–2 / 3–4 / 5+)" "Rate price fairness 1–5." Leading to avoid: "Don''t you agree our prices are the fairest?"'),
(5, 'Product decisions', '["5", "Product decisions", "Product levels, classification, PLC, branding, packaging, new product development", "PLC diagram and strategies"]'::jsonb, '- **Week 5 — Product:** Product levels (core, actual, augmented); classification (convenience, shopping, specialty, unsought; industrial goods); product life cycle stages and marketing strategies per stage; branding (brand name, mark, trademark, brand equity, own-label); packaging functions; labelling; new product development stages; product mix, line, width and depth.', 'TOPIC: Product levels, life cycle, branding, packaging, new products

A **product** is anything offered to a market for attention, acquisition, use or consumption that satisfies a need — goods, services, ideas, places, persons. Three levels: **core product** (the benefit — transport, cleanliness), **actual product** (features, design, brand, packaging, quality), **augmented product** (warranty, delivery, installation, after-sales service). Consumer goods classify as **convenience** (frequent, low effort — bread, soap), **shopping** (compared on price/quality — clothes, furniture), **specialty** (unique, brand-loyal — designer goods), **unsought** (not normally thought of — insurance, funeral services). Industrial goods: materials/parts, capital items, supplies/services.

The **product life cycle (PLC)** tracks sales/profit over time: **introduction** (low sales, high costs, heavy promotion — inform), **growth** (rapid sales, rising profit, competitors enter — build preference, widen distribution), **maturity** (sales peak, intense competition — differentiate, defend share), **decline** (sales fall — harvest, revive or withdraw). Strategies differ per stage; length varies from weeks (fads) to decades.

```text
PRODUCT LIFE CYCLE
Sales
  ^                    ______ maturity
  |                 __/      \___
  |              __/ growth      \__ decline
  |           __/
  |  ________/  introduction
  +------------------------------------> Time
Profit: negative in introduction -> rises through growth -> peaks around the growth/maturity turn -> falls in late maturity and decline
```

**Branding:** a brand is a name, term, sign, symbol or design identifying a seller''s goods and differentiating them. **Brand name** (spoken), **brand mark** (symbol), **trademark** (legally protected). Benefits: identification, quality assurance, loyalty, premium pricing, easier new-product launch. **Brand equity** is the added value a strong brand gives. Retailer **own-labels** compete with manufacturer brands. **Packaging** protects, contains, informs (contents, expiry, instructions), promotes on the shelf, and eases handling/storage; **labelling** carries legally required and marketing information. **New product development:** idea generation → screening → concept development/testing → marketing strategy → business analysis → product development → test marketing → commercialisation. Most new products fail — screening and testing exist to fail cheaply. The **product mix** is all the product lines a firm sells; **width** is the number of lines, **depth** the number of variants in each line (e.g. a drinks firm with soft drinks, juices and bottled water has width three; five flavours of soft drink give that line depth five). In WAEC/NECO language this week''s branding, packaging and labelling content is **merchandising** — recognise the exam word.

Summary: Products are core benefit plus actual and augmented layers. PLC stage dictates strategy; branding and packaging differentiate and protect; new products pass staged gates before launch.

Practice:
1. Give core, actual and augmented levels for a smartphone.
2. A product''s sales peak and competitors multiply. Name the PLC stage and two strategies.
3. State four functions of packaging and four stages of new product development.

Answers:
1. Core: communication. Actual: handset, camera, brand, design. Augmented: warranty, delivery, software updates, service.
2. Maturity. Differentiate/improve product, defend distribution, promotional pricing/loyalty schemes.
3. Protect, contain, inform, promote (also handling). Stages: idea generation, screening, concept testing, business analysis (also development, test marketing, commercialisation).'),
(6, 'Pricing decisions', '["6", "Pricing decisions", "Objectives, cost-plus, mark-up/margin, break-even, pricing strategies, elasticity in outline", "Break-even calculation and chart"]'::jsonb, '- **Week 6 — Pricing:** Pricing objectives (survival, profit, market share, quality leadership); cost-plus and mark-up/margin calculations; break-even analysis (fixed/variable costs, contribution, margin of safety); demand/elasticity in outline; strategies — penetration, skimming, psychological, promotional, discriminatory, product-line pricing; price changes and competitor reactions.', 'TOPIC: Objectives, cost-based pricing, break-even, strategies

Price is the only mix element that produces revenue; the rest produce cost. **Pricing objectives:** survival, maximum current profit, market-share leadership, product-quality leadership, preventing competition. Price must cover costs, reflect perceived value, and survive competitor reaction.

**Cost-plus pricing:** total unit cost plus a mark-up. Teaching example: unit cost ₦1,800, mark-up 25% on cost → price ₦2,250; margin on selling price = 450 ÷ 2,250 = **20%**. (Mark-up is on cost, margin on price — the same distinction as accounting.) **Break-even analysis** finds the sales volume covering all costs: contribution per unit = price − variable cost per unit; break-even units = fixed costs ÷ contribution. Teaching example: fixed costs ₦600,000, price ₦2,500, variable cost ₦1,500 → contribution ₦1,000 → break-even **600 units**; contribution ratio 1,000/2,500 = 40%. **Margin of safety** = budgeted (or actual) sales − break-even sales, in units or as a percentage: at 1,000 units here it is 400 units (40%). Break-even assumes fixed/variable costs behave neatly and price stays constant — state limitations in essays. **Price elasticity** in outline: demand is elastic if a price rise cuts quantity demanded proportionally more (substitutes available), inelastic if quantity barely moves (necessities, strong brands).

**Strategies:** **penetration** (low launch price for share — mass markets, price-sensitive buyers); **skimming** (high launch price, lowered later — new/unique products, inelastic early buyers); **psychological** (₦999, prestige pricing); **promotional** (temporary cuts, loss leaders); **discriminatory** (different prices by segment/location/time — student fares, off-peak rates); **product-line** (price steps across a range); **geographical** (delivery-inclusive or zonal pricing). Price increases need justification (cost, quality); price cuts risk price wars and quality suspicion.

```text
BREAK-EVEN CHART (fixed cost 600,000; price 2,500; variable cost 1,500)
Naira
  ^                                / Total revenue (slope 2,500)
  |                              /  <- break-even: 600 units,
  |              . . . . . . . ./. .   revenue = total cost = 1,500,000
  |          ___/______________/  Total cost (starts at 600,000, slope 1,500)
  | 600,000-/   /
  |        /   / Fixed cost 600,000 (horizontal)
  +-------+---+--------------------------> Units
  0      600
Price 2,500 - variable cost 1,500 = contribution 1,000
600,000 / 1,000 = 600 units; check: 600 x 2,500 = 1,500,000 = 600,000 + 600 x 1,500
```

Summary: Price for an objective, check against cost (mark-up/margin), break-even volume and customer value; choose penetration, skimming or other strategies to fit the market.

Practice:
1. Unit cost ₦4,000, mark-up 20%. Find price and margin on price.
2. Fixed costs ₦900,000, price ₦3,000, variable cost ₦1,800. Calculate break-even units and profit at 1,000 units.
3. Recommend penetration or skimming for (a) a new luxury perfume, (b) a new mass-market soap, justifying each.

Answers:
1. Price ₦4,800; margin 800/4,800 = **16.7%**.
2. Contribution ₦1,200; break-even 900,000/1,200 = **750 units**; profit at 1,000 = 250 × 1,200 = **₦300,000**.
3. (a) Skimming — prestige, inelastic early buyers. (b) Penetration — price-sensitive mass market, share building.'),
(7, 'Distribution and logistics', '["7", "Distribution and logistics", "Channel types/length, intermediaries'' functions, logistics, retail/wholesale marketing angle", "Channel choice justification"]'::jsonb, '- **Week 7 — Distribution:** Channel levels (direct, one/two/three intermediaries); functions of intermediaries (breaking bulk, assortment, storage, transport, finance, information, risk-bearing); channel choice factors; intensive/selective/exclusive distribution; logistics — warehousing, inventory, transport, order processing; retail formats and wholesaling from the marketing angle (avoiding commerce repetition).', 'TOPIC: Channels, intermediaries and physical distribution

**Place** decisions get the right product to the right place at the right time. **Channel levels:** direct (producer → consumer — farm-gate, online, own shops), one intermediary (producer → retailer → consumer), two (producer → wholesaler → retailer → consumer), three (adding agents/brokers). Longer channels suit widely scattered small buyers; direct/short channels suit perishables, expensive/technical goods and services.

**Intermediaries** (wholesalers, retailers, agents) earn their margin by functions: breaking bulk, building assortments, storage, transport, financing (credit to retailers), risk-bearing (stock, spoilage), market information, promotion and after-sales contact. Removing an intermediary removes the margin but not the functions — the producer must then perform them. **Channel choice factors:** product nature (perishability, bulk, value), market (size, spread, buying habits), firm resources, competitor channels, legal/economic environment. **Distribution intensity:** **intensive** (everywhere — convenience goods), **selective** (chosen outlets — shopping goods), **exclusive** (one outlet per area — luxury/technical goods, dealer control).

**Logistics (physical distribution):** order processing, warehousing (location, number), inventory levels (balancing stock-out cost against holding cost), transport mode choice, materials handling. Retail formats from the marketing angle — supermarkets, convenience stores, specialty shops, markets, online retail — differ in assortment, service and price image; wholesaling formats (full-service, cash-and-carry) differ in functions performed. (Commerce SS1 covered trade structure; here the question is always which channel serves the target customer profitably.)

```text
CHANNEL LEVELS
Zero level (direct)      : Producer --------------------------------> Consumer
One level (retailer)     : Producer -> Retailer --------------------> Consumer
Two levels (wholesaler,  : Producer -> Wholesaler -> Retailer ------> Consumer
  retailer)
Three levels (agent,     : Producer -> Agent -> Wholesaler -> Retailer -> Consumer
  wholesaler, retailer)
Intensity: intensive (everywhere) | selective | exclusive (one area outlet)
```

Summary: Channels lengthen as buyers scatter and shrink for perishable/technical goods. Intermediaries perform functions someone must perform; logistics moves and stores goods at lowest total cost for the service level promised.

Practice:
1. Recommend a channel and intensity for (a) bottled water, (b) industrial generators, (c) luxury watches. Justify.
2. State four functions of intermediaries.
3. A manufacturer considers dropping wholesalers. State two gains and two costs of doing so.

Answers:
1. (a) Long channel, intensive. (b) Direct/short, selective/exclusive dealers with service. (c) Exclusive outlets.
2. Breaking bulk, assortment, storage, finance (also transport, risk, information).
3. Gains: margin saved, control/contact with retailers. Costs: must finance/store/transport itself, reach may shrink.'),
(8, 'Promotion mix', '["8", "Promotion mix", "Advertising, sales promotion, personal selling, public relations, direct/digital marketing, AIDA", "Promotion tools compared"]'::jsonb, '- **Week 8 — Promotion:** Promotion mix elements compared; advertising objectives/media in marketing-decision form; sales promotion tools; personal selling process and salesforce role; public relations and publicity; direct marketing and digital/social media marketing; AIDA model; push versus pull strategies; promotion budget methods in outline.', 'TOPIC: Communicating value — advertising, selling, PR, digital

**Promotion** communicates value and persuades purchase. The mix: **advertising** (paid, non-personal, sponsor identified — reach and repetition, no immediate feedback); **sales promotion** (short-term incentives — samples, coupons, price cuts, competitions, premiums — quick response, temporary); **personal selling** (face-to-face presentation — feedback, relationship, expensive per contact; process: prospecting, pre-approach, approach, presentation/demonstration, handling objections, closing, follow-up); **public relations** (planned image-building: events, sponsorship, press releases — credible, more control) and **publicity** (unpaid news coverage — credible, but the firm controls neither content nor timing); **direct and digital marketing** (e-mail, SMS, social media, search, influencers, websites — targeted, measurable, interactive; risks: spam, fraud, platform dependence — verify platform examples as current).

**Advertising media choice** (examinable): television — sight, sound, motion, wide reach, expensive, fleeting; radio — wide/rural reach, language flexibility, sound only; newspapers/magazines — detail, specialist audiences, short life; outdoor (billboards/posters) — constant reminder, brief message; digital/social — targeted, measurable, interactive, excludes offline audiences. Choose by target audience''s media habits, reach and frequency needed, message complexity, cost per contact and budget. The **AIDA model** sequences promotion effects: **Attention → Interest → Desire → Action**. **Push strategy** promotes to intermediaries to push product through channels (trade allowances, dealer incentives); **pull strategy** promotes to final consumers who demand it from retailers (consumer advertising). Most firms combine both. Promotion budget methods in outline: affordable, percentage of sales, competitive parity, objective-and-task (most logical: set objectives, cost the tasks).

```text
PROMOTION MIX COMPARED
Advertising      : wide reach, repetition | no feedback, costly
Sales promotion  : buy now, quick lift     | temporary, margin cost
Personal selling : feedback, trust, close  | expensive per contact
Public relations : credibility, image      | not paid-for space; message partly surrendered to media
Digital/direct   : targeted, measurable    | spam/fraud risk
AIDA: Attention -> Interest -> Desire -> Action
Push = promote to trade | Pull = promote to consumers
```

Summary: Each promotion tool trades reach, feedback, cost and control differently. AIDA orders the message journey; push works through the trade, pull through the consumer.

Practice:
1. A new yoghurt brand has small budget and needs trial. Recommend two promotion tools and justify.
2. Distinguish push from pull strategy with examples.
3. List the personal selling process stages and state where AIDA fits.

Answers:
1. Sales promotion (samples/introductory price) and targeted digital/social advertising (cheap, measurable) — radio also acceptable with justification.
2. Push: trade discounts/incentives to retailers. Pull: consumer advertising creating demand retailers must stock for.
3. Prospecting, pre-approach, approach, presentation, objections, closing, follow-up. AIDA runs through approach–presentation–closing.'),
(9, 'Marketing planning, services and ethics', '["9", "Marketing planning, services and ethics", "Marketing plan structure, SWOT, services 7Ps, consumerism, ethics", "SWOT; services characteristics (enrichment — see Flag 6)"]'::jsonb, '- **Week 9 — Planning, services, ethics:** Marketing plan structure (executive summary, situation/SWOT analysis, objectives, strategy, action programmes, budget, controls); SMART objectives; services characteristics (intangibility, inseparability, variability, perishability) and 7Ps; consumerism and consumer rights; marketing ethics and social responsibility; green marketing in outline.', 'TOPIC: Plans, SWOT, services marketing, consumerism and ethics

A **marketing plan** turns strategy into action: executive summary; current situation analysis (market, product, competition, distribution, macro-environment); **SWOT analysis** — internal **Strengths/Weaknesses**, external **Opportunities/Threats**; objectives (SMART: specific, measurable, achievable, relevant, time-bound); marketing strategy (target market, positioning, mix); action programmes (what, who, when); budget; controls (monitoring sales, share, satisfaction against plan and correcting course).

```text
SWOT ANALYSIS
                 Helpful              Harmful
Internal   |  STRENGTHS          |  WEAKNESSES
           |  strong brand,      |  high costs,
           |  wide distribution  |  weak online sales
External   |  OPPORTUNITIES      |  THREATS
           |  growing middle     |  new competitor,
           |  class, exports     |  rising taxes
Strategy: use strengths to seize opportunities;
          fix weaknesses that expose the firm to threats.
```

**Services marketing:** services differ from goods — **intangibility** (cannot be seen/touched before buying — hence physical evidence, testimonials), **inseparability** (produced and consumed together — people quality matters), **variability** (quality varies by provider/occasion — training and standardisation), **perishability** (cannot be stored — empty seats/rooms are lost; hence off-peak pricing). The 7Ps add People, Process and Physical evidence to the 4Ps. Nigerian service examples: banking, telecoms, transport, education, hospitality.

**Consumerism** is the organised movement to protect consumer rights (safety, information, choice, redress) against unfair marketing: misleading adverts, unsafe products, deceptive pricing/packaging, high-pressure selling. **Marketing ethics and social responsibility:** honest claims, fair prices, safe products, respect for privacy in digital marketing, environmental care (**green marketing** — recyclable packaging, reduced waste, truthful environmental claims; false claims are "greenwashing"). Ethical marketing protects long-term brand equity; unethical shortcuts invite regulation, boycotts and lost trust.

Summary: Plans analyse (SWOT), set SMART objectives, strategise, budget and control. Services need 7Ps because they are intangible, inseparable, variable and perishable. Ethics and consumer rights bound every mix decision.

Practice:
1. Construct a SWOT for a school-based snack business (two points per box).
2. State the four service characteristics and one marketing response to each.
3. Give three unethical marketing practices and the long-term cost of each.

Answers:
1. Example — S: captive market, low rent. W: limited capital, no storage. O: school events, pre-orders by phone. T: rival vendors, price rises.
2. Intangibility → evidence/testimonials. Inseparability → select, train and reward frontline staff, since the service is produced by the person serving. Variability → standardise procedures, train and monitor quality. Perishability → off-peak pricing/booking.
3. Misleading adverts (lost trust/regulation), unsafe products (harm, liability, boycott), deceptive packaging (complaints, brand damage).'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper, answers, technique", "WAEC/NECO rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision, timed original mock, full answers and WAEC/NECO technique.', 'TOPIC: Whole-term integration — timed WAEC/NECO-style mock

No new topic. This is a **school mock in WAEC style, not WAEC format** (78 marks, 1½ hours): WAEC Paper 2 is 2 hours, six essay questions, answer any four, 80 marks with no short-answer section; NECO Paper 2 is 1 hour 40 minutes, nine essays, answer any five, 70 marks — verify current formats before printing. Sit timed, closed book, then mark and rework lost marks.

**Section A — Short answers (3 marks each)**
1. Distinguish needs, wants and demand.
2. Name the 4Ps and the three extra services Ps.
3. List four segmentation bases.
4. State the five buying-decision stages.
5. Distinguish primary from secondary data.
6. Name the four PLC stages.

**Section B — Essays/calculations (answer four, 15 marks each)**
7. Distinguish the selling concept from the marketing concept, and explain PESTEL analysis with examples.
8. A firm launches a student banking app. Apply segmentation, targeting and positioning.
9. Explain the product life cycle with a diagram and strategies for two stages; state four functions of packaging.
10. Fixed costs ₦1,200,000, price ₦3,600, variable cost ₦2,100. Calculate break-even and profit at 1,100 units. Distinguish penetration from skimming pricing.
11. Recommend channels and promotion tools for (a) bottled water and (b) industrial generators, justifying each choice.
12. Construct a SWOT for a small bakery and outline its marketing plan; state four service characteristics if it adds a café.

**Model answer points**
1. Need basic, want shaped, demand backed by purchasing power.
2. Product, Price, Place, Promotion; People, Process, Physical evidence.
3. Geographic, demographic, psychographic, behavioural.
4. Need recognition, information search, evaluation, purchase decision, post-purchase behaviour.
5. Primary collected for the purpose; secondary already existing.
6. Introduction, growth, maturity, decline.
7. Starting point/focus/aim contrasted; PESTEL letters with Nigerian business examples.
8. Demographic/behavioural segments; concentrated/differentiated targeting; positioning on cost/convenience with perceptual gap.
9. PLC diagram labelled; stage strategies; packaging protects, contains, informs, promotes.
10. Contribution ₦1,500; break-even 1,200,000/1,500 = **800 units**; profit at 1,100 = 300 × 1,500 = **₦450,000**. Penetration low launch price for share; skimming high then falling.
11. (a) Long channel, intensive distribution, advertising + sales promotion. (b) Direct/selective dealers, personal selling + PR/technical support.
12. SWOT boxes completed plausibly; plan sections in order; intangibility, inseparability, variability, perishability.

**Examination technique:** Define terms before applying them; every recommendation needs a justification tied to the product/customer; diagrams labelled; calculations show formula, substitution, answer with units. Nigerian examples earn application marks — generic lists alone do not.

**Term summary:** Marketing starts from customer needs, segments and targets markets, positions distinctively, researches before deciding, and manages product, price, place and promotion as one mix — planned with SWOT, delivered ethically, and measured against objectives.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss2' and s.subject_key = 'marketing' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;

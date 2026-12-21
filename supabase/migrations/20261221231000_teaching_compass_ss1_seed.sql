-- Teaching Compass SS1 seed: 17 subjects, 170 weeks.
insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name) values ('ss1-general', 'SS1', 'SS1 Curriculum', 14, '2nd Term') on conflict (class_key) do update set display_name = excluded.display_name, curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'english-studies', 'English Studies', 'english', 1, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** SS1 First Term is assumed to have introduced parts of speech, basic tenses, paragraph writing, comprehension types, dictionary use, and simple narrative/descriptive writing. This term steps up to examination technique: summary, concord, reported speech, argumentative/formal writing, oral English and literary analysis. If First Term coverage differed, re-teach the recap line at the start of each week before the new material.\n- **Examination flag:** WAEC and NECO English Language normally test objective lexis/structure and comprehension, essay/comprehension/summary writing, and oral English, but paper numbering, timing, number of questions, word limits and oral format can change by body and year. Confirm the current syllabus and examination format before printing any timing or mark allocation as fact. This source therefore teaches transferable skills and labels timings as practice guidance only.\n- **Literature flag:** Week 8 teaches literary terms and analysis skills using short original extracts. It does **not** replace the school''s prescribed WAEC/NECO literature texts, which change by examination cycle and must be taught from the approved list and editions.\n- **Oral English flag:** Phonetic symbols below follow standard dictionary transcription for Nigerian school use. Accept intelligible Nigerian English pronunciation; assess contrast of sounds, stress and intonation, not imitation of a foreign accent.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC document and approved textbook before printing.\n- Week 10 is revision and mock practice only; no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Comprehension and summary writing', '["1", "Comprehension and summary writing", "Reading"]'::jsonb, '### Week 1 — Comprehension and summary writing
- Subtopics: main idea, inference, vocabulary in context, writer''s attitude; summary selection, paraphrase, one-sentence-per-point discipline.', '**TOPIC:** Reading for meaning beyond the words, then reducing a passage to its essential points in your own words.
*Brief recap:* JSS comprehension asked who, where and when. Senior secondary comprehension also asks why, how, what is implied, and what the writer thinks but does not state directly.

#### Meaning
**Comprehension** is understanding a text at three levels: literal (what is stated), inferential (what is implied by evidence), and evaluative (the writer''s attitude, purpose and effectiveness). A **summary** is a shortened version containing only the main points required by the question, written in the candidate''s own words, without examples, repetition or personal opinion.

#### Reading method
Read the questions first only to know what to look for, then read the whole passage for the general sense before answering. Underline topic sentences — often, not always, the first sentence of a paragraph. For vocabulary-in-context questions, replace the tested word with each option in the sentence; the correct option must fit both grammar and meaning in that passage, not merely be a dictionary synonym elsewhere. For inference, every answer must be traceable to a clue: if you cannot point to words in the passage that support it, it is probably your own opinion, not an inference.

```text
COMPREHENSION LADDER
  Evaluative   : attitude / purpose / effect   "The writer approves of..."
       ^
  Inferential  : implied meaning               "This suggests that..."
       ^
  Literal      : stated fact                   "The passage says..."
```

**Worked example — original passage:** "When the school library extended its opening hours to 6 p.m., borrowing rose within a month. Students who had training after lessons could now return books, and teachers noticed more completed reading assignments. The librarian, however, warned that longer hours would fail unless damaged books were repaired and new titles replaced the worn ones."
- Literal: Why did borrowing rise? Because students busy after lessons could now use the library before 6 p.m.
- Inferential: What problem threatens the improvement? Poor stock condition; longer access alone will not sustain reading if books remain damaged and outdated.
- Vocabulary: "worn" here means damaged by use, not "put on" as clothing.
- Attitude: The librarian is cautiously supportive — pleased by access, concerned about stock.

#### Summary technique
A summary question usually limits the number of sentences or words and specifies the aspect to summarise, for example "the benefits of longer library hours" rather than the whole passage. Method: (1) identify the required aspect; (2) list points in rough, one point per line; (3) delete examples, illustrations, quotations and repeated points; (4) paraphrase each point, changing vocabulary and sentence structure while keeping meaning; (5) write one clear sentence per point if instructed; (6) count sentences before submitting.

```text
SUMMARY FLOW
Passage -> select required points -> delete examples/repetition
        -> paraphrase each point -> one sentence per point -> check limit
```

**Worked summary:** Summarise in two sentences the benefits in the passage above. Answer: "Longer opening hours allowed students occupied after lessons to borrow and return books. Teachers also observed that more reading assignments were completed." Note what is excluded: the librarian''s warning is not a benefit, so including it would lose marks even though it is true to the passage. Common errors are copying whole sentences, adding opinion ("libraries are very important"), exceeding the sentence limit, and summarising the whole passage when only one aspect was asked.

#### Summary points
- Answer inference questions from textual evidence, not personal knowledge.
- Vocabulary answers must fit the passage context.
- Summary: select, delete examples, paraphrase, obey the sentence/word limit exactly.
- Never add opinion or information not in the passage to a summary.

#### Practice exercises
Use the library passage above.
1. In one sentence, state the librarian''s warning in your own words.
2. What does "extended" mean in context: (a) stretched physically (b) made longer (c) offered formally?
3. Give one literal and one inferential question a teacher could set on the passage, with answers.
4. A student summarises: "The library is good and everybody should read always." Identify two faults.

**Answers:** 1. Longer hours will not succeed unless damaged books are repaired and old titles are replaced. 2. (b). 3. Example literal: "Until what time is the library now open?" — 6 p.m. Inferential: "Why might borrowing later fall?" — because damaged, outdated stock will discourage readers. 4. It adds opinion not in the passage and gives no specific point from the text; it also copies no required detail and would earn no summary mark.'),
(2, 'Concord: subject–verb agreement', '["2", "Concord: subject–verb agreement", "Lexis and Structure"]'::jsonb, '### Week 2 — Concord
- Subtopics: singular/plural subjects, intervening phrases, indefinite pronouns, collective nouns, either/neither, proximity, fractions and quantities.', '**TOPIC:** Making the verb agree with its true subject, even when other words intervene.
*Brief recap:* A singular subject takes a singular verb (she writes); a plural subject takes a plural verb (they write). This week handles the traps examination setters love.

#### Core rules with examples
1. **Ignore intervening phrases.** The subject is not the nearest noun. "The quality of the mangoes **is** poor." "The students in the hall **were** quiet." Cross out "of the mangoes" / "in the hall" mentally and agreement becomes clear.
2. **Indefinite pronouns:** each, every, either, neither, everyone, everybody, someone, nobody, one — singular. "Each of the boys **has** a ruler." "Neither answer **is** correct."
3. **Either … or / neither … nor:** the verb agrees with the nearer subject (proximity). "Neither the teacher nor the students **were** late." "Neither the students nor the teacher **was** late."
4. **Collective nouns** (team, committee, family, class) take a singular verb when acting as one unit, plural when members act separately: "The committee **has** submitted its report." "The committee **are** divided in their opinions" (acceptable where individuality is stressed; in school examinations, singular with "its" is the safer default unless the sentence clearly separates members).
5. **Fractions, percentages and quantities:** agreement follows the noun after "of": "Half of the water **is** gone." "Half of the bottles **are** empty." Fixed sums take singular: "₦5,000 **is** enough." Distances/time as units: "Ten kilometres **is** far."
6. **Titles, names and subjects ending in -s:** "Mathematics **is** compulsory." "The news **is** good." But "scissors/trousers" are plural unless "a pair of" precedes: "These scissors **are** blunt." "A pair of scissors **is** on the desk."
7. **There is/are:** agree with what follows: "There **is** a book and two pens" is common in speech, but careful examination style prefers agreement with the first item or rewording; "There **are** two pens and a book" is unambiguously correct.
8. **Many a / more than one:** "many a + singular noun" and "more than one + singular noun" take a singular verb: "Many a student **has** tried." "More than one student **was** absent."
9. **Relative clauses:** who/which/that takes the verb of its antecedent: "She is one of the students who **have** passed" (who = students, plural). Contrast "She is the only one of the students who **has** passed."

```text
CONCORD TRAP DIAGRAM
The quality [of the mangoes] is poor.
    ^ subject    ^ ignore        ^ singular verb
Each [of the boys] has a ruler.
 ^ singular pronoun               ^ singular verb
```

#### Worked examples
- "A number of students **were** absent" (a number of = many, plural) but "The number of students **was** increasing" (the number = a figure, singular). This pair is a WAEC/NECO favourite.
- "Bread and butter **is** my breakfast" — one combined dish, singular; "Bread and butter **are** on the table" — two separate items, plural. Meaning decides.
- "The principal, together with the teachers, **has** arrived" — "together with" does not create a plural subject; only "and" does.

#### Summary points
- Find the true subject first; ignore phrases between subject and verb.
- Each/every/either/neither/everyone are singular.
- With either/neither … or/nor, agree with the nearer subject.
- "A number of" is plural; "the number of" is singular.

#### Practice exercises
Choose the correct verb.
1. The list of names (was/were) read aloud.
2. Neither of the answers (is/are) acceptable.
3. A number of pupils (has/have) submitted the project.
4. Mathematics (is/are) taught daily.
5. The teacher, as well as the students, (was/were) present.
6. Half of the oranges (is/are) ripe.

**Answers:** 1. was (subject: list). 2. is (neither, singular). 3. have (a number of = many). 4. is. 5. was (subject: teacher). 6. are (oranges, plural).'),
(3, 'Tenses, aspect and reported speech', '["3", "Tenses, aspect and reported speech", "Lexis and Structure"]'::jsonb, '### Week 3 — Tenses, aspect and reported speech
- Subtopics: simple/continuous/perfect forms, time markers, sequence of tenses, direct to indirect speech, reporting questions and commands.', '**TOPIC:** Placing actions correctly in time, and reporting what someone said without quoting directly.
*Brief recap:* Present simple for habits and facts; past simple for finished past actions; future forms for what is yet to happen. Aspect adds whether an action is ongoing or completed with present relevance.

#### Tense and aspect map

| Form | Pattern | Use | Example |
|---|---|---|---|
| Present simple | base / -s | habit, fact | She **teaches** commerce. |
| Present continuous | am/is/are + -ing | happening now, temporary | She **is teaching** now. |
| Present perfect | have/has + past participle | past with present result, experience | She **has taught** here for five years. |
| Past simple | -ed / irregular | finished, definite past time | She **taught** yesterday. |
| Past continuous | was/were + -ing | action in progress at a past moment | At 8 a.m. she **was teaching**. |
| Past perfect | had + past participle | earlier of two past actions | The lesson **had ended** before I arrived. |
| Future | will / going to + base | decision/prediction; plan/intention | I **will help** you. We **are going to travel** on Friday. |

**Time markers** guide choice: yesterday, last week, in 2020 → past simple; since 2020, already, yet, ever, just → present perfect; "for + period" takes present perfect only when the period continues to the present ("She has lived there for five years"), but past simple for a finished period ("She lived there for five years"); at this time yesterday → past continuous; before/by the time + past event → past perfect for the earlier action. A classic error is combining present perfect with a definite past time: "I have seen him yesterday" is wrong; say "I **saw** him yesterday" or "I **have seen** him today." Stative verbs (know, believe, own, love in the sense of a state) normally avoid the continuous: "I **know** the answer," not "I am knowing."

**Worked example:** "When we reached the hall, the programme ___ (start)." Two past actions; starting was earlier, so past perfect: "the programme **had started**." Contrast: "While the choir was singing, the lights went out" — long background action in past continuous, short interrupting action in past simple.

#### Reported (indirect) speech
When the reporting verb is past (said, told), tenses usually move one step back: present simple → past simple; present continuous → past continuous; present perfect → past perfect; will → would; shall → should; can → could; may → might; must (obligation) → had to ("must" may stay for a continuing deduction, e.g. "He said it must be true"). Pronouns and time/place words also shift: I → he/she, today → that day, tomorrow → the next day, here → there, now → then, yesterday → the day before.
- Direct: "I am busy today," Ada said. → Ada said that she **was** busy **that day**.
- Direct: "We will submit it tomorrow," they said. → They said they **would** submit it **the next day**.
- Questions: use if/whether for yes/no questions and keep statement word order: "Are you ready?" → He asked **if I was ready** (not "if was I ready"). Wh-questions keep the question word: "Where is the office?" → She asked where the office **was**.
- Commands/requests: told/asked + object + to-infinitive: "Close the door," he said → He told me **to close** the door. Negative: "Don''t shout" → She told us **not to shout**.
- No backshift is needed when reporting a universal truth or when the reporting verb is present: The teacher says the earth **revolves** round the sun.

```text
REPORTED SPEECH SHIFT
"I will come tomorrow"  --said-->  He said he would come the next day.
  I -> he    will -> would    tomorrow -> the next day
```

#### Summary points
- Definite past time markers require past simple, not present perfect.
- Past perfect marks the earlier of two past actions.
- Reported speech: backshift tense, adjust pronouns and time words, use statement order in reported questions.

#### Practice exercises
1. She ___ (live) here since 2019.
2. By the time the bus arrived, we ___ (wait) for an hour. (Use past perfect continuous if taught; otherwise past perfect of wait with "had waited".)
3. Report: "I have finished my work," Bello said.
4. Report: "Will you attend the meeting?" she asked me.
5. Report: "Do not leave the hall," the invigilator said to us.

**Answers:** 1. has lived. 2. had been waiting (or had waited). 3. Bello said that he had finished his work. 4. She asked me if/whether I would attend the meeting. 5. The invigilator told us not to leave the hall.'),
(4, 'Lexis: phrasal verbs, idioms, collocation, word formation', '["4", "Lexis: phrasal verbs, idioms, collocation, word formation", "Lexis and Structure"]'::jsonb, '### Week 4 — Lexis
- Subtopics: phrasal verbs, idioms in context, synonyms/antonyms, collocation, prefixes/suffixes, register-appropriate word choice.', '**TOPIC:** Choosing the exact word or phrase a context demands — the heart of objective lexis questions.
*Brief recap:* JSS work built vocabulary by topic. SS lexis tests precision: near-synonyms differ in collocation, register and meaning.

#### Phrasal verbs
A **phrasal verb** is a verb + particle (up, out, off, down, on) whose meaning often cannot be guessed from the parts. Learn them in sentences, not lists alone:
- put off = postpone: "The match was **put off** because of rain."
- put up with = tolerate: "I cannot **put up with** this noise."
- look into = investigate; look after = care for; look forward to = anticipate with pleasure (followed by -ing: "I look forward to **seeing** you").
- run out of = have none left; come across = find by chance; bring up = raise a child / mention a topic; turn down = refuse / reduce volume; take after = resemble a parent; give in = surrender; break down = stop working / collapse emotionally.

#### Idioms
An **idiom** is a fixed expression whose meaning is figurative: "to let the cat out of the bag" (reveal a secret), "a blessing in disguise" (a hidden benefit), "to beat about the bush" (avoid the main point), "once in a blue moon" (very rarely), "to read between the lines" (understand implied meaning). In examinations, choose the option that matches the figurative meaning in context, not the literal words. Avoid stuffing essays with idioms; one apt idiom is worth more than five forced ones, and formal writing usually prefers plain expression.

#### Synonyms, antonyms and collocation
**Collocation** is the natural partnership of words: we **make** a decision, **do** homework, **take** a photograph, **commit** a crime, **heavy** rain (not "strong rain"), **strong** tea. Objective questions test collocation heavily: "She made a mistake" is correct; "She did a mistake" is not, though "do" and "make" are near-synonyms elsewhere. Synonym questions likewise test degree, register and collocation, not rough similarity: "big" and "enormous" differ in degree, "ask" and "enquire" in formality, and only one near-synonym will collocate in the given sentence. Antonym questions require the opposite in the sense used: "light" bag ↔ heavy; "light" room ↔ dark. Always read the whole sentence before choosing.

#### Word formation
Prefixes change meaning: un- (unfair), in-/im-/il-/ir- (invisible, impossible, illegal, irregular), dis- (disagree), re- (rewrite), pre- (preview), mis- (misunderstand), over- (overcrowded), under- (underpaid). Suffixes change word class: -ness (kindness, noun), -ful/-less (careful/careless), -ly (quickly, adverb), -er/-or (teacher, actor), -tion (education), -able (readable), -ise/-ize (organise). Examination word-formation items give a root and a gap; first decide the word class the gap needs, then build the form: "His ___ (care) driving caused the accident" needs an adjective → **careless**.

| Root | Noun | Verb | Adjective | Adverb |
|---|---|---|---|---|
| educate | education | educate | educational | educationally |
| decide | decision | decide | decisive | decisively |
| success | success | succeed | successful | successfully |

#### Summary points
- Phrasal verbs and idioms must be learned as whole units in context.
- Collocation decides between near-synonyms: make a decision, do homework, heavy rain.
- For word formation, identify the required word class before adding affixes.

#### Practice exercises
1. The meeting was ___ because the chairman travelled. (put off / put up / put on)
2. Choose the correct collocation: She ___ a photograph of the class. (made / took / did)
3. "He rarely visits; once in a blue moon" means he visits (a) at night (b) very seldom (c) monthly.
4. Form the correct word: The ___ (decide) of the committee was final.
5. Use "look into" in a sentence showing its meaning.

**Answers:** 1. put off. 2. took. 3. (b). 4. decision. 5. Example: "The principal promised to look into the complaint about missing books" (investigate).'),
(5, 'Narrative and descriptive essays', '["5", "Narrative and descriptive essays", "Writing"]'::jsonb, '### Week 5 — Narrative and descriptive essays
- Subtopics: plot arc, point of view, dialogue, sensory description, opening/closing techniques, planning under time.', '**TOPIC:** Telling a story that holds the reader, and painting a scene in words.
*Brief recap:* Every essay needs a plan, paragraphs with one main idea each, and a clear beginning, middle and end. This week adds craft: plot, viewpoint and sensory detail.

#### Narrative essay
A **narrative** recounts events, real or imagined, usually in past tense. Its structure is an arc: exposition (who/where/when), rising action (problem or conflict), climax (turning point), falling action, resolution. Examination prompts often give a title or an opening/closing sentence; obey it exactly — if the story must end with a given sentence, build towards it and reproduce it unchanged as the final sentence.

```text
NARRATIVE ARC
                    climax
                   /      \
        rising    /        \   falling
   exposition ___/          \___ resolution
```

Techniques that earn marks: begin in the middle of action or with dialogue rather than "One day, I woke up in the morning"; show emotion through action ("Her hands shook as she opened the envelope") instead of naming it flatly ("She was afraid"); use varied sentence lengths — short sentences for tension, longer ones for reflection; keep one consistent point of view (first person "I" or third person "he/she") and one main tense; include dialogue punctuated correctly, each new speaker starting a new paragraph; end with a resolution or a reflective closing line, not "That is the end of my story."

**Worked opening contrast:** Weak: "I want to tell a story about the day I travelled. It was a good day." Stronger: "The bus had already started moving when I remembered that my examination slip was still on the table at home." The second creates immediate tension and a question the reader wants answered.

#### Descriptive essay
A **descriptive** essay creates a picture of a person, place, object or scene. Organise spatially (from entrance to far end, top to bottom, near to far) or by importance, and use the senses beyond sight: sound, smell, touch, taste where apt. Choose precise nouns and verbs over strings of adjectives: "The market roared with haggling voices" beats "The market was very noisy and busy." A dominant impression should govern selection — a description of a hospital as calm and clean selects different details from one presenting it as chaotic. Present tense often suits description of a place as it generally is; past tense suits a remembered scene. Keep the chosen tense consistent.

**Paragraph discipline (both types):** topic sentence, supporting details, linking words (first, then, meanwhile, however, finally) used naturally, not mechanically at the start of every sentence. Length guidance in examinations is a target range, not a licence to pad: a well-shaped essay within the range beats a longer rambling one.

#### Summary points
- Narrative: arc of exposition, conflict, climax, resolution; show, do not merely tell.
- Obey given opening/closing sentences exactly.
- Description: dominant impression, sensory detail, spatial order, precise verbs.
- One viewpoint, one main tense, new paragraph for each speaker.

#### Practice exercises
1. Write an opening sentence for a story ending: "…and that was how I learnt that honesty pays."
2. Rewrite with showing, not telling: "He was very angry."
3. List three sensory details (not sight) for describing a school kitchen.
4. Correct the dialogue punctuation: Musa said I have found it. (Add quotation marks and punctuation.)

**Answers (sample):** 1. "When the conductor handed me ₦4,500 change for a ₦5,000 note after a ₦500 fare, I stared at the money for a long moment." 2. "He slammed the book shut and his jaw tightened as he turned away." 3. Smell of wood smoke and palm oil; clatter of metal bowls; heat on the skin / steam. 4. Musa said, "I have found it."'),
(6, 'Expository and argumentative essays; formal letter', '["6", "Expository and argumentative essays; formal letter", "Writing"]'::jsonb, '### Week 6 — Expository and argumentative essays; formal letter
- Subtopics: thesis, topic sentences, evidence, counter-argument, letter layout, tone and purpose.', '**TOPIC:** Explaining clearly, persuading fairly, and writing to officials in the correct form.
*Brief recap:* Narrative tells, description shows; exposition explains and argument persuades. Formal letters follow a fixed layout that itself earns marks.

#### Expository essay
An **expository** essay explains a process, idea or phenomenon: "How to prepare for examinations," "The causes of flooding in our town." Structure: introduction defining the topic and previewing points; body paragraphs each developing one point with explanation and example; conclusion summarising. Use present tense for general truths, logical connectors (because, therefore, as a result, for example, in addition), and precise, unemotional language. A process essay follows chronological order and often uses imperative or passive forms: "The seeds are first soaked overnight."

#### Argumentative essay
An **argumentative** essay takes a position on a debatable topic: "Students should be allowed to use mobile phones in school." Structure: introduction stating the issue and your thesis (position); body paragraphs each presenting one argument with evidence or example; a counter-argument paragraph acknowledging the other side and rebutting it ("Admittedly, phones can distract; however, with school rules…"); conclusion restating the position. Examiners reward balance and reasoning, not volume of opinion. Avoid insults, sweeping generalisations ("all teachers are…"), and sitting on the fence after promising a position. If the prompt asks you to write for or against, commit fully to the side chosen.

```text
ARGUMENT STRUCTURE
Introduction (issue + thesis)
  -> Argument 1 + evidence
  -> Argument 2 + evidence
  -> Counter-argument -> rebuttal
Conclusion (restate position)
```

**Worked topic sentences:** For "Reading should be compulsory in schools": (1) "Regular reading enlarges vocabulary, which improves performance in every subject." (2) "Reading also builds concentration and independent learning." Counter: "Some argue that compulsory reading kills enjoyment; yet a guided choice of books can protect both habit and pleasure." Each topic sentence promises exactly what its paragraph must deliver.

#### Formal letter
A **formal letter** is written to an official or organisation: principal, local government chairman, company manager, newspaper editor. Layout (traditional Nigerian school convention, sometimes called semi-block; strict block style aligns every part to the left): writer''s address top right, date below it, recipient''s address left, salutation ("Dear Sir/Madam,"), heading/title of subject underlined or in capitals, body in paragraphs (purpose, details, requested action), closing ("Yours faithfully," when the recipient is unnamed Dear Sir/Madam; "Yours sincerely," when named Dear Mr Bello), signature, full name. Tone is polite, direct and free of slang, contractions are best avoided, and every paragraph serves the purpose. An informal letter to a friend uses the writer''s address and date, "Dear Tunde," a chatty tone, and "Yours sincerely" or "Your friend" — do not mix the two registers.

**Worked purpose opening:** "I write to request permission to use the school hall for the Literary and Debating Society''s inter-house debate on Friday, 14 March, from 2 p.m. to 4 p.m." One sentence states who, what, when — the official can act on it. Contrast a vague opening: "I am writing this letter to tell you something important." It wastes the reader''s time and earns no content mark.

#### Summary points
- Exposition explains with logic and examples; argument persuades with thesis, evidence, counter-argument and rebuttal.
- Commit to one side when asked for/against.
- Formal letter: correct layout, subject heading, polite direct tone, "Yours faithfully" for Dear Sir/Madam.

#### Practice exercises
1. Write a thesis sentence for: "Social media does more harm than good to students." (Take a side.)
2. Give one counter-argument and rebuttal for your thesis.
3. Arrange in order: signature, writer''s address, salutation, date, subject heading, closing.
4. Rewrite formally: "Hey sir, I want you to let us use the hall abeg."

**Answers (sample):** 1. "Although social media connects students to information, its distraction and misinformation do more harm than good in school life." 2. Counter: it aids research and group study; rebuttal: the same benefits are available through supervised school internet without constant personal distraction. 3. Writer''s address, date, salutation, subject heading, closing, signature. 4. "Dear Sir, I respectfully request permission to use the school hall."'),
(7, 'Oral English: sounds, stress and intonation', '["7", "Oral English: sounds, stress and intonation", "Listening and Speaking"]'::jsonb, '### Week 7 — Oral English
- Subtopics: vowel and consonant contrasts, minimal pairs, word stress, sentence stress, rising/falling intonation, listening discrimination.', '**TOPIC:** Hearing and producing the sound contrasts that WAEC/NECO oral papers test.
*Brief recap:* English spelling is an unreliable guide to sound (through, tough, though). Phonetic symbols represent sounds consistently; each symbol is one sound.

#### Vowels and consonants
English has about 20 vowel sounds (12 pure vowels, 8 diphthongs in standard descriptions) and 24 consonants. Key contrasts for Nigerian learners include: /iː/ vs /ɪ/ (sheep vs ship), /uː/ vs /ʊ/ (pool vs pull), /æ/ vs /ɑː/ (cat vs cart), /ɒ/ vs /ɔː/ (cot vs caught in many accents), /e/ vs /eɪ/ (pen vs pain). Consonant contrasts: /θ/ vs /t/ or /s/ (think), /ð/ vs /d/ (this), /ʃ/ vs /tʃ/ (sheep vs cheap), /ʒ/ vs /dʒ/ (measure vs major), /v/ vs /f/ (leave vs leaf), final consonant clusters (asked /ɑːskt/). A **minimal pair** differs by one sound: ship/sheep, pull/pool, fan/van, tin/thin. Oral objective questions typically present a word and ask which option contains the same sound as an underlined letter, or which word rhymes, or which has a different sound.

```text
MINIMAL PAIR CONTRAST
ship  /ʃɪp/   short vowel /ɪ/
sheep /ʃiːp/  long vowel /iː/
pull  /pʊl/   short /ʊ/
pool  /puːl/  long /uː/
```

Silent letters also matter: knight (k, gh silent), write (w), listen (t), island (s), debt (b), honest (h). Homophones sound alike but differ in spelling and meaning: right/write, peace/piece, principal/principle, stationary/stationery.

#### Stress
**Word stress** is the syllable pronounced with greater force. It can change meaning or word class: **RE**cord (noun) vs re**CORD** (verb); **PRE**sent (noun/adjective) vs pre**SENT** (verb); **CON**tract (noun) vs con**TRACT** (verb). Longer words: pho-**TOG**-ra-phy, **PHO**-to-graph, pho-to-**GRAPH**-ic — stress shifts with suffixes. In oral questions, candidates identify the stressed syllable, often shown by capital letters or an apostrophe mark. **Sentence stress** falls on content words (nouns, main verbs, adjectives, adverbs), while grammar words (a, the, of, to) are usually weak: "The **STU**dents **SUB**mitted the **PRO**ject." Weak forms matter in listening: "can" /kən/ versus "can''t" /kɑːnt/ is a classic discrimination item.

#### Intonation
**Intonation** is the rise and fall of the voice. Falling intonation suits statements, wh-questions and commands: "Where do you live? ↘" Rising intonation suits yes/no questions and unfinished lists: "Are you ready? ↗" Tag questions fall when the speaker is sure ("You are coming, aren''t you? ↘") and rise when genuinely asking. Contrastive stress changes meaning: "**I** did not say he stole the money" (someone else said it) versus "I did not say **he** stole the money" (someone else stole it).

```text
INTONATION CONTOURS
Statement / wh-question :  pitch falls    "I am ready.  \\"
Yes-no question         :  pitch rises    "Are you ready? /"
List (unfinished items) :  pitch rises, final item falls
```

#### Summary points
- One phonetic symbol = one sound; spelling does not predict sound reliably.
- Minimal pairs train the contrasts oral papers test.
- Stress can distinguish noun from verb (REcord / reCORD).
- Falling intonation: statements and wh-questions; rising: yes/no questions.

#### Practice exercises
1. Which word has the same vowel sound as "ship": sheep, sit, seat?
2. Mark the stressed syllable: photograph, photography.
3. Which is the noun: REcord or reCORD?
4. State the intonation: (a) "What is your name?" (b) "Is this your book?"
5. Give the homophone of "principal" and use both in sentences.

**Answers:** 1. sit (/ɪ/). 2. **PHO**-to-graph; pho-**TOG**-ra-phy. 3. REcord. 4. (a) falling. (b) rising. 5. principle: "The principal addressed the assembly." "Honesty is a principle he never breaks."'),
(8, 'Literature foundation: genres, devices and analysis', '["8", "Literature foundation: genres, devices and analysis", "Literature"]'::jsonb, '### Week 8 — Literature foundation
- Subtopics: prose, poetry, drama; theme, character, setting, plot, figures of speech, answering analysis questions with evidence.', '**TOPIC:** The language for talking about stories, poems and plays — with evidence.
*Brief recap:* JSS literature enjoyed stories and poems. SS analysis asks how a writer creates meaning and effect, and every claim needs a quotation or reference.

#### Genres and elements
The three main genres are **prose** (novels, short stories, written in paragraphs), **poetry** (verse, lines and stanzas, concentrated language) and **drama** (plays, dialogue and stage directions, meant for performance). Shared elements: **theme** (central idea, e.g. ambition corrupts), **plot** (sequence of events), **character** (persons, revealed by speech, action, others'' reactions), **setting** (time and place), **point of view** (first/third person, omniscient/limited), **conflict** (person vs person, society, nature, self), **tone/mood** (writer''s attitude / atmosphere created).

#### Figures of speech and poetic devices
- **Simile:** comparison with like/as — "Her voice was like a bell."
- **Metaphor:** direct identification — "Time is a thief."
- **Personification:** human qualities to non-human things — "The wind whispered through the trees."
- **Hyperbole:** deliberate exaggeration — "I have told you a million times."
- **Irony:** meaning opposite to the literal — praising a careless driver as "a careful genius" after a crash.
- **Symbolism:** an object representing an idea — a broken mirror for a shattered hope.
- **Alliteration:** repeated initial consonant sounds — "silent silver streams."
- **Onomatopoeia:** words imitating sound — buzz, hiss, splash.
- **Rhyme, rhythm, stanza, imagery** (language appealing to senses) complete the basic toolkit.

**Worked analysis — original lines:** "The old mango tree behind the house / still drops its fruit for children it will never know." Devices: personification in "know" (the tree is given human awareness); imagery of fruit dropping; theme of generosity across generations — the tree, planted by someone long gone, benefits children unborn when it was planted. A strong answer names the device, quotes it, and explains its effect; naming alone earns little.

#### Answering literature questions
Use point–evidence–explain: make a claim about theme/character, support with a short quotation or precise reference, explain how it proves the claim. Avoid retelling the whole plot when asked about a character''s qualities; select two or three decisive moments. For unseen poetry, read twice, note speaker, situation, tone shift, and the effect of the ending before writing. Character questions distinguish what a character says about himself from what his actions prove.

```text
ANALYSIS ANSWER FRAME
Point      : "The speaker is generous..."
Evidence   : "...''drops its fruit for children it will never know''"
Explain    : "The image shows giving without expecting return..."
```

#### Summary points
- Prose, poetry and drama differ in form; theme, character, setting, plot and conflict apply across them.
- Name the device, quote it, explain its effect — all three steps.
- Plot retelling is not analysis.

#### Practice exercises
Identify the device and its effect.
1. "The classroom was a furnace by noon."
2. "Peter Piper picked a peck of pickled peppers."
3. "He is as brave as a lion."
4. In two sentences, analyse: "Grandmother''s hands, rough as bark, folded the cloth with a surgeon''s care."

**Answers:** 1. Metaphor — classroom identified with a furnace to stress extreme heat. 2. Alliteration of /p/ — playful, musical effect. 3. Simile — bravery emphasised through comparison. 4. Sample: The simile "rough as bark" shows a life of hard work. The phrase "a surgeon''s care" reveals gentleness and precision; together they present strength joined with tenderness.'),
(9, 'Clauses, sentence types, punctuation and register', '["9", "Clauses, sentence types, punctuation and register", "Lexis and Structure / Writing"]'::jsonb, '### Week 9 — Clauses, punctuation and register
- Subtopics: main/subordinate clauses, sentence types, comma/semicolon/colon/apostrophe, formal/informal/technical register.', '**TOPIC:** Building sentences of examination quality and matching language to situation.
*Brief recap:* A sentence needs a subject and a finite verb and must express a complete thought. This week combines clauses and controls punctuation and tone.

#### Clauses and sentence types
A **clause** contains a subject and finite verb. A **main clause** can stand alone; a **subordinate clause** cannot and begins with a subordinator (because, although, when, if, who, which, that). Sentence types: **simple** (one main clause: "The students submitted the project."); **compound** (two main clauses joined by and/but/or/so: "The bell rang and the students left."); **complex** (main + subordinate: "Although it rained, the match continued."); **compound-complex** (both). Relative clauses add information: defining ("the book that I borrowed" — essential) versus non-defining, set off by commas ("My brother, who lives in Abuja, visited us" — extra information). Examination structure questions test clause combination, correct subordinator choice, and avoiding fragments ("Because he was late." is not a sentence) and run-ons.

```text
CLAUSE TREE
Although it rained,        the match continued.
\_________________/        \_________________/
 subordinate clause          main clause
 (cannot stand alone)        (complete thought)
```

#### Punctuation that changes meaning
- **Comma:** separates items, clauses and non-defining information. "Let''s eat, Grandma" versus "Let''s eat Grandma" shows its life-saving power.
- **Semicolon:** joins closely related main clauses without a conjunction: "The rain stopped; the match resumed."
- **Colon:** introduces a list or explanation: "Bring three items: a ruler, a pen and a notebook."
- **Apostrophe:** possession (the student''s book, the students'' books) and contraction (don''t). "Its" is possessive; "it''s" means it is. Plurals do not take apostrophes: "mangoes," not "mango''s."
- **Quotation marks** enclose direct speech; full stop/comma placement follows the taught convention consistently.

#### Register
**Register** is language variety suited to audience and purpose: formal (official letters, examinations), informal (friends, family), technical (science, law, commerce — precise terms like photosynthesis, defendant, depreciation), and colloquial/slang (avoid in examinations). The same message in three registers: informal "Send me the stuff sharp-sharp"; formal "Please forward the documents promptly"; technical (commerce) "Please remit the invoice and supporting vouchers." Objective questions ask for the most appropriate expression for a situation; essay markers penalise slang in formal tasks.

#### Summary points
- Main clause stands alone; subordinate clause does not.
- Vary sentence types; avoid fragments and run-ons.
- Apostrophe shows possession/contraction, never ordinary plural.
- Match register to audience: no slang in formal writing.

#### Practice exercises
1. Identify the subordinate clause: "When the results were released, the students rejoiced."
2. Combine into a complex sentence: "He studied hard. He passed with distinction." (Use because.)
3. Punctuate: the teachers meeting was postponed dont come early
4. Rewrite formally: "I go show for your office tomorrow morning."
5. Correct: "Its a pity the dog lost it''s collar."

**Answers:** 1. "When the results were released." 2. "Because he studied hard, he passed with distinction." 3. "The teachers'' meeting was postponed; don''t come early." 4. "I will report at your office tomorrow morning." 5. "It''s a pity the dog lost its collar."'),
(10, 'Revision and mock practice (original, WAEC/NECO style)', '["10", "Revision and mock practice (original, WAEC/NECO style)", "All strands"]'::jsonb, '### Week 10 — Revision and mock practice
- Subtopics: objective practice, summary task, essay choice, oral discrimination, answers and examination technique.', '**TOPIC:** Integrating the term under examination conditions.
*Brief recap:* Weeks 1–9 built comprehension/summary, concord, tenses/reported speech, lexis, essay types, oral English, literature analysis, clauses/punctuation/register. This week practises selection, timing and checking.

#### Examination technique
In objective papers, answer the questions you are sure of first, mark difficult ones, and return; never leave blanks, since a guess can only gain. For lexis/structure, read the whole sentence and test each option in the gap. In essay papers, spend the first minutes planning: choose the prompt you can sustain, sketch paragraph points, then write; reserve final minutes to check tense consistency, concord, punctuation and spelling of common words. For summary, count sentences before writing the final version. In oral papers, listen for the stressed syllable and the exact sound contrast; similar-looking spellings are deliberate traps.

#### Mock Section A — Objective (choose the best option)
1. The quality of the products ___ improved. (a) have (b) has (c) are (d) were
2. Neither the principal nor the teachers ___ present at the briefing. (a) was (b) is (c) were (d) has
3. She has lived in this town ___ 2018. (a) for (b) from (c) since (d) by
4. Report: "I will call you tomorrow," he said. He said he ___ call me the next day. (a) will (b) would (c) shall (d) can
5. The project was put ___ because funds were delayed. (a) up with (b) off (c) on (d) out
6. She made a ___ decision after weighing the evidence. (a) decisive (b) decision (c) decide (d) decisively
7. Which word has the same vowel sound as "pool"? (a) pull (b) put (c) school (d) book
8. The stressed syllable in "photography" is: (a) PHO (b) TOG (c) RA (d) PHY
9. "The sun smiled on the harvest" contains: (a) simile (b) personification (c) hyperbole (d) irony
10. Choose the formal expression: (a) "Send the stuff now" (b) "Please forward the documents promptly" (c) "Abeg send am" (d) "You must send it sharp-sharp"

**Answers:** 1. (b) has — subject "quality." 2. (c) were — nearer subject "teachers." 3. (c) since. 4. (b) would. 5. (b) off — put off = postpone. 6. (a) decisive (adjective before noun). 7. (c) school /uː/. 8. (b) TOG. 9. (b) personification. 10. (b).

#### Mock Section B — Summary task
Passage: "School farms teach more than agriculture. Students who tend plots learn patience, because crops cannot be hurried. They also practise record keeping, measuring beds and costing seeds, which strengthens mathematics. Produce from the farm supplements school meals, and surplus sales fund small projects. Teachers report that learners who work on the farm cooperate better in class."
Task: In **three sentences**, summarise the benefits of school farms.
**Model answer:** "Working on a school farm teaches students patience as they wait for crops to mature. It also strengthens mathematics through record keeping, measuring and costing. In addition, its produce improves school meals, surplus sales fund projects, and learners cooperate better in class." Check: three sentences, own words, benefits only, no opinion added. Note the third sentence groups three closely related benefits because the three-sentence limit requires grouping here; where the limit allows, keep one point per sentence.

#### Mock Section C — Essay choice (plan one in detail)
1. Narrative: Write a story ending with: "…and from that day, I never judged a book by its cover."
2. Argumentative: "Boarding schools are better than day schools." Write for or against.
3. Formal letter: Write to the chairman of your local government council requesting the repair of the road leading to your school.
**Planning guidance:** For (1), invent an incident where first impression misled you; build to the exact final sentence. For (2), thesis, two/three arguments with examples, counter-argument and rebuttal, conclusion. For (3), full formal layout, subject heading, three body paragraphs: present condition, effects on students, specific request.

#### Revision checklist
- Concord traps: intervening phrases, each/neither, a number of / the number of.
- Present perfect with since/for, never with yesterday.
- Reported speech backshift and statement order.
- Phrasal verbs and collocation in context; word class before word formation.
- Essay plan first; summary sentence count last.
- Oral: minimal pairs, REcord/reCORD, falling vs rising intonation.
- Literature: point–evidence–explain, never plot retelling alone.

**End of SS1 Second Term English Studies source.**')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'mathematics', 'Mathematics', 'mathematics', 2, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** SS1 First Term is assumed to have covered number bases, fractions/decimals/percentages, simple indices, sets, algebraic expressions, linear equations and inequalities in one variable, angles and basic mensuration. JSS foundations (factorisation, Pythagoras, basic trigonometry, averages, probability) are recapped in one line per week, not re-taught. If First Term coverage differed, use the recap lines to diagnose gaps first.\n- **Examination flag:** WAEC/NECO Mathematics normally combines objective and theory papers, with calculator rules and formula provision varying by body and year. Confirm the current format before printing any timing, mark or calculator rule as fact. Non-calculator-friendly numbers are used wherever possible so the notes work either way.\n- **Stretch label:** discriminant interpretation, inverse/composite functions, ogive quartiles and combined probability are foundation-stretch items — secure the core method first; mastery depth is built in SS2–SS3.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC document and approved textbook before printing.\n- π is taken as 22/7 where the radius is a multiple of 7, otherwise 3.142. Money examples use naira (₦). Trigonometric values are exact for special angles or taken to 3–4 significant figures as stated.\n- Week 10 is revision and mock practice only; no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Indices and logarithms', '["1", "Indices and logarithms", "Number and Numeration"]'::jsonb, '### Week 1 — Indices and logarithms
- Subtopics: laws of indices, zero/negative/fractional indices, standard form link, logarithms as inverse of powers, laws of logarithms, simple equations.', '**TOPIC:** Powers as a shorthand for repeated multiplication, and logarithms as the inverse question.
*Brief recap:* JSS indices: aⁿ means a multiplied by itself n times; a² is "a squared," a³ "a cubed."

#### Laws of indices
For the same base: aᵐ × aⁿ = aᵐ⁺ⁿ; aᵐ ÷ aⁿ = aᵐ⁻ⁿ; (aᵐ)ⁿ = aᵐⁿ; (ab)ⁿ = aⁿbⁿ. Special cases follow from the laws: a⁰ = 1 (a ≠ 0); a⁻ⁿ = 1/aⁿ; a^(1/n) = ⁿ√a; a^(m/n) = (ⁿ√a)ᵐ.
**Worked examples:** 2³ × 2⁴ = 2⁷ = 128. 5⁶ ÷ 5⁴ = 5² = 25. (3²)³ = 3⁶ = 729. 8^(2/3) = (³√8)² = 2² = **4**. 16^(−1/2) = 1/√16 = **1/4**. Simplify (x³y²)² ÷ (xy³) = x⁶y⁴ ÷ xy³ = **x⁵y**. Solve 2^(x+1) = 32: write 32 as 2⁵, so x + 1 = 5 and **x = 4**. The method — same base, equate indices — solves most SS1 index equations. Standard form is indices applied to 10: 45,000 = 4.5 × 10⁴; 0.0036 = 3.6 × 10⁻³.

#### Logarithms
logₐN = x means aˣ = N. The logarithm is the index. So log₁₀1000 = 3 because 10³ = 1000; log₂32 = 5 because 2⁵ = 32; log₅25 = 2; log₃(1/9) = −2 because 3⁻² = 1/9. Laws mirror index laws: log(MN) = log M + log N; log(M/N) = log M − log N; log(Mⁿ) = n log M; logₐa = 1; logₐ1 = 0.
**Worked examples:** log₁₀2 + log₁₀5 = log₁₀10 = **1**. log₂24 − log₂3 = log₂8 = **3**. 2 log₁₀5 + log₁₀4 = log₁₀25 + log₁₀4 = log₁₀100 = **2**. Solve log₃x = 4 → x = 3⁴ = **81**. Solve log₂(x − 1) = 3 → x − 1 = 8 → **x = 9**. Warning: log(M + N) does **not** split into log M + log N; the product law is about multiplication inside the log.

```text
INDEX <-> LOGARITHM (inverse pair)
   2^5 = 32        log_2 32 = 5
   base^index = value   log_base(value) = index
```

#### Summary points
- Same base: add indices to multiply, subtract to divide, multiply for a power of a power.
- a⁰ = 1; negative index means reciprocal; fractional index means root.
- logₐN = x ⇔ aˣ = N; log laws mirror index laws; log of a sum does not split.

#### Practice exercises
1. Simplify 3⁴ × 3⁻².
2. Evaluate 27^(1/3) and 9^(−1/2).
3. Solve 3^(2x) = 81.
4. Evaluate log₅125 and log₁₀7 − log₁₀70. (Second: log₁₀(7/70) = log₁₀(1/10).)
5. Simplify (a⁴b⁻¹)² ÷ a³.

**Answers:** 1. 3² = 9. 2. 3; 1/3. 3. 81 = 3⁴, so 2x = 4, x = 2. 4. 3; −1. 5. a⁸b⁻² ÷ a³ = a⁵b⁻² = a⁵/b².'),
(2, 'Quadratic equations and quadratic graphs', '["2", "Quadratic equations and quadratic graphs", "Algebraic Processes"]'::jsonb, '### Week 2 — Quadratic equations and graphs
- Subtopics: factorisation, completing the square, quadratic formula, discriminant awareness, roots as x-intercepts, vertex.', '**TOPIC:** Equations with x² as the highest power — three solution methods and what the graph shows.
*Brief recap:* JSS factorising: x² + 5x + 6 = (x + 2)(x + 3). A product is zero only if a factor is zero.

#### Methods
**1. Factorisation:** x² − 5x + 6 = 0 → (x − 2)(x − 3) = 0 → **x = 2 or x = 3**. Check: 4 − 10 + 6 = 0 ✓; 9 − 15 + 6 = 0 ✓.
**2. Completing the square:** x² + 6x + 5 = 0 → (x + 3)² − 9 + 5 = 0 → (x + 3)² = 4 → x + 3 = ±2 → **x = −1 or x = −5**. The form (x + 3)² − 4 also reveals the vertex of y = x² + 6x + 5 at (−3, −4), a minimum.
**3. Quadratic formula:** for ax² + bx + c = 0, x = [−b ± √(b² − 4ac)]/(2a). Example 2x² − 5x − 3 = 0: x = [5 ± √(25 + 24)]/4 = [5 ± 7]/4 → **x = 3 or x = −1/2**. The expression b² − 4ac is the **discriminant**: positive → two distinct real roots; zero → one repeated root; negative → no real roots. For x² + 2x + 5, discriminant = 4 − 20 = −16 < 0, so the graph never meets the x-axis.

#### Graphs
y = ax² + bx + c is a parabola. a > 0 opens upward (minimum); a < 0 opens downward (maximum). Roots of ax² + bx + c = 0 are the x-intercepts; c is the y-intercept; the vertex x-coordinate is −b/(2a), midway between roots.

```text
y = x^2 - 5x + 6          y
                          ^        *
                          |       *
                      6 --*      *
                          | *   *
                      0 --+--*--*------> x
                          0  2  3
                             \_/
                        vertex (2.5, -0.25)
     roots (x-intercepts) at x = 2 and x = 3; y-intercept 6
```

**Worked application:** A rectangle''s length is 3 cm more than its width; area is 40 cm². Let width = x: x(x + 3) = 40 → x² + 3x − 40 = 0 → (x + 8)(x − 5) = 0 → x = 5 (reject −8, length cannot be negative). Width **5 cm**, length **8 cm**. Rejecting impossible roots with a stated reason is an examination mark.

#### Summary points
- Factorise if possible; otherwise complete the square or use the formula.
- Discriminant sign predicts the number of real roots.
- Roots = x-intercepts; vertex x = −b/(2a); reject impossible roots in context.

#### Practice exercises
1. Solve x² − 7x + 12 = 0.
2. Solve x² + 4x − 5 = 0 by completing the square.
3. Use the formula: x² − 3x − 10 = 0.
4. State the discriminant and number of real roots of x² + 4x + 4 = 0.
5. The product of two consecutive integers is 72. Find them (positive pair).

**Answers:** 1. (x − 3)(x − 4) = 0, x = 3 or 4. 2. (x + 2)² = 9, x = 1 or −5. 3. [3 ± √(9 + 40)]/2 = [3 ± 7]/2, x = 5 or −2. 4. 16 − 16 = 0, one repeated root (x = −2). 5. x(x + 1) = 72 → x² + x − 72 = 0 → (x + 9)(x − 8) = 0 → 8 and 9.'),
(3, 'Simultaneous equations and linear inequalities', '["3", "Simultaneous equations and linear inequalities", "Algebraic Processes"]'::jsonb, '### Week 3 — Simultaneous equations and inequalities
- Subtopics: linear pairs by elimination/substitution, one linear + one quadratic, linear inequalities, graphical regions.', '**TOPIC:** Two equations, two unknowns; and inequalities whose solutions are regions.
*Brief recap:* JSS elimination and substitution for linear pairs; inequality signs flip when multiplying/dividing by a negative.

#### Linear pairs
**Elimination:** 2x + y = 11 and x − y = 4. Add: 3x = 15, x = 5; then 10 + y = 11, y = 1. Check in both: 2(5) + 1 = 11 ✓; 5 − 1 = 4 ✓.
**Substitution** suits an equation already giving y (or x) alone: y = 2x − 3 and 3x + y = 12 → 3x + 2x − 3 = 12 → 5x = 15 → x = 3, y = 3.
**Word problem:** 3 pens and 2 rulers cost ₦850; 1 pen and 4 rulers cost ₦950. Let pen = p, ruler = r: 3p + 2r = 850; p + 4r = 950. Multiply second by 3: 3p + 12r = 2850. Subtract first: 10r = 2000, r = ₦200; then p + 800 = 950, p = ₦150. Check: 450 + 400 = 850 ✓.

#### One linear, one quadratic
Substitute the linear into the quadratic. y = x + 1 and x² + y = 7 → x² + x + 1 = 7 → x² + x − 6 = 0 → (x + 3)(x − 2) = 0 → x = 2 or x = −3. Corresponding y values: x = 2 → y = 3; x = −3 → y = −2. Solutions are pairs: **(2, 3) and (−3, −2)**. Graphically, a line cuts a parabola at up to two points — exactly the two solution pairs.

```text
Line y = x + 1 meets parabola x^2 + y = 7
        y ^          *
          |        *   /
          |      *   /   <- line
          |    *  /
      ----+--*--/----------> x
          | /  *
       (-3,-2) and (2,3) are the intersection points
```

#### Inequalities
Solve like equations, but reverse the sign when multiplying or dividing by a negative: −2x > 6 → x < −3. Compound: 3 < 2x + 1 ≤ 9 → subtract 1: 2 < 2x ≤ 8 → divide 2: **1 < x ≤ 4**. On a number line, open circle for < or >, filled circle for ≤ or ≥.
**Graphical regions:** For y > x + 1, draw the line y = x + 1 dashed (points on the line are excluded), test a point not on the line, e.g. (0,0): 0 > 1 is false, so shade the side **not** containing the origin. Solid line for ≥ or ≤. With several inequalities, the solution region is where all shadings overlap; label it R and state the inequalities beside the diagram.

```text
Region y > x + 1 (dashed boundary, shade above)
        y ^   //////////
          |  /////////
          | ///////  - - line y = x + 1 (dashed)
          |//// - -
          +--------------> x
       test (0,0): 0 > 1 false -> origin side NOT shaded
```

#### Summary points
- Elimination when coefficients align; substitution when a variable stands alone.
- Linear + quadratic: substitute, solve quadratic, pair each x with its y.
- Flip the inequality sign on multiplying/dividing by a negative; test a point to choose the shaded side.

#### Practice exercises
1. Solve x + y = 9, x − y = 3.
2. Solve y = 3x − 2, 2x + y = 13.
3. Solve y = x − 2, x² − y = 10. (Substitute: x² − x + 2 = 10.)
4. Solve 5 − 2x ≥ 1.
5. For the region y ≤ 2x + 3, is the point (1, 4) inside? Is (0, 5)?

**Answers:** 1. Adding: 2x = 12, x = 6, y = 3. 2. 2x + 3x − 2 = 13, x = 3, y = 7. 3. x² − x − 8 = 0 does not factorise neatly — use formula: x = [1 ± √(1 + 32)]/2 = [1 ± √33]/2 ≈ 3.37 or −2.37; y ≈ 1.37 or −4.37. (Deliberate: not every quadratic factorises.) 4. −2x ≥ −4, x ≤ 2. 5. (1,4): 4 ≤ 5 true, inside. (0,5): 5 ≤ 3 false, outside.'),
(4, 'Relations and functions', '["4", "Relations and functions", "Algebraic Processes"]'::jsonb, '### Week 4 — Relations and functions
- Subtopics: domain, codomain, range, function notation, types of functions, composite and inverse awareness, graphs.', '**TOPIC:** Rules that link inputs to outputs, and the special relations called functions.
*Brief recap:* JSS met f(x) notation briefly. This week defines domain, range and function types precisely.

#### Definitions
A **relation** links elements of one set to another. The **domain** is the set of inputs; the **codomain** is the set declared for outputs; the **range** (image set) is the outputs actually produced. A **function** is a relation in which every input has **exactly one** output. f(x) = 2x + 1: f(3) = 7, f(0) = 1, f(−2) = −3. Solving f(x) = 9 gives 2x + 1 = 9, x = 4.
**Worked example:** f(x) = x² − 3x. f(4) = 16 − 12 = **4**; f(−1) = 1 + 3 = **4**. One output (4) from two inputs is allowed in a function; one input giving two outputs is not. That is why x = y² is not a function of x (x = 4 gives y = 2 or −2), while y = x² is.
**Vertical line test:** a graph is a function if every vertical line cuts it at most once.
**Graphs of functions:** plot points (x, f(x)) from a table, or sketch from known shapes (straight line for f(x) = mx + c, parabola for quadratic f). Read the **domain** from the x-values the graph covers and the **range** from the y-values it reaches: for y = x² the graph covers all x (domain: all real x) but only y ≥ 0 (range: y ≥ 0); for y = 2x + 1 both domain and range are all real numbers. The vertical-line test is then applied to the drawn graph.

```text
FUNCTION TEST
 y = x^2 (function)        x = y^2 (not a function)
      y ^  *     *              y ^    *
        |   *   *                 |  *   *
        |    * *                  | *     *
        +--------> x              +--------> x
   vertical line cuts once    vertical line cuts twice
```

#### Types and operations (foundation)
- **One-to-one:** different inputs give different outputs (f(x) = 2x + 1).
- **Many-to-one:** several inputs share an output (f(x) = x²).
- **Onto (surjective) awareness:** range equals codomain.
- **Composite:** fg(x) means apply g first, then f. If f(x) = x + 2 and g(x) = 3x, fg(x) = f(3x) = 3x + 2; gf(x) = g(x + 2) = 3x + 6. Order matters: fg ≠ gf in general.
- **Inverse awareness:** f⁻¹ undoes f. If f(x) = 2x + 1, then y = 2x + 1 → x = (y − 1)/2, so f⁻¹(x) = (x − 1)/2. Check: f(4) = 9; f⁻¹(9) = 4 ✓. Only one-to-one functions have function inverses.
- **Domain restrictions:** denominators cannot be zero and square roots need non-negative inputs (real numbers): f(x) = 1/(x − 2) has domain x ≠ 2; g(x) = √(x − 1) needs x ≥ 1.

#### Summary points
- Function: each input, exactly one output; vertical line test.
- Domain = inputs, range = actual outputs.
- fg(x) applies g first; f⁻¹ undoes f and needs one-to-one.

#### Practice exercises
1. f(x) = 3x − 5. Find f(4) and solve f(x) = 10.
2. Is the relation {(1,2), (2,3), (1,4)} a function? Why?
3. f(x) = x², g(x) = x + 1. Find fg(2) and gf(2).
4. Find the inverse of f(x) = 3x − 6.
5. State the domain of h(x) = 5/(x + 3).

**Answers:** 1. f(4) = 7; 3x − 5 = 10, x = 5. 2. No — input 1 has two outputs, 2 and 4. 3. fg(2) = f(3) = 9; gf(2) = g(4) = 5. 4. y = 3x − 6 → x = (y + 6)/3, f⁻¹(x) = (x + 6)/3. 5. x ≠ −3.'),
(5, 'Coordinate geometry', '["5", "Coordinate geometry", "Geometry"]'::jsonb, '### Week 5 — Coordinate geometry
- Subtopics: distance, midpoint, gradient, parallel/perpendicular lines, equation of a straight line.', '**TOPIC:** Geometry with algebra — distance, midpoint, gradient and the equation of a line.
*Brief recap:* Plotting points (x, y); gradient = rise/run from JSS straight-line graphs.

#### Distance and midpoint
Distance between (x₁,y₁) and (x₂,y₂): √[(x₂ − x₁)² + (y₂ − y₁)²] — Pythagoras in disguise. Midpoint: ((x₁ + x₂)/2, (y₁ + y₂)/2).
**Worked example:** A(2,3), B(7,15). Distance = √[(5)² + (12)²] = √(25 + 144) = √169 = **13 units**. Midpoint = ((2+7)/2, (3+15)/2) = **(4.5, 9)**.

```text
DISTANCE AS PYTHAGORAS
              B(7,15)
             /|
            / |
       13  /  | 12
          /   |
     A(2,3)---+ 
           5
   AB^2 = 5^2 + 12^2 = 169, AB = 13
```

#### Gradient and lines
Gradient m = (y₂ − y₁)/(x₂ − x₁). For A(2,3), B(7,15): m = 12/5 = 2.4. Parallel lines have equal gradients; perpendicular lines have gradients whose product is −1 (m₁m₂ = −1), so a line perpendicular to gradient 2/3 has gradient −3/2.
**Equation forms:** y = mx + c (gradient–intercept); y − y₁ = m(x − x₁) (point–gradient); ax + by + c = 0 (general). Line through (2,3) with gradient 12/5: y − 3 = (12/5)(x − 2). Line through (1,2) and (3,8): m = 6/2 = 3; y − 2 = 3(x − 1) → **y = 3x − 1**. Check (3,8): 9 − 1 = 8 ✓. Intercepts: y-intercept where x = 0; x-intercept where y = 0. For 2x + 3y = 12: x-intercept 6, y-intercept 4.
**Collinearity check:** points are collinear if gradients between pairs are equal. (0,1), (2,5), (4,9): gradients 4/2 = 2 and 4/2 = 2, so collinear on y = 2x + 1.

#### Summary points
- Distance = √[(Δx)² + (Δy)²]; midpoint averages coordinates.
- Parallel: equal gradients. Perpendicular: product of gradients = −1.
- Build line equations with y − y₁ = m(x − x₁), then simplify and check.

#### Practice exercises
1. Distance between (1,2) and (4,6).
2. Midpoint of (−2,5) and (6,−1).
3. Gradient of the line through (0,4) and (5,−6); gradient of a perpendicular line.
4. Equation of the line through (2,−1) with gradient 4.
5. x- and y-intercepts of 3x − 2y = 6.

**Answers:** 1. √(9 + 16) = 5. 2. (2, 2). 3. −10/5 = −2; perpendicular gradient 1/2. 4. y + 1 = 4(x − 2), y = 4x − 9. 5. x-intercept 2 (y = 0); y-intercept −3 (x = 0).'),
(6, 'Trigonometry: sine rule, cosine rule, area of a triangle', '["6", "Trigonometry: sine rule, cosine rule, area of a triangle", "Geometry"]'::jsonb, '### Week 6 — Trigonometry
- Subtopics: ratios and special angles recap, sine rule, cosine rule, area = ½ab sin C, bearings link.', '**TOPIC:** Solving any triangle, not only right-angled ones.
*Brief recap:* In a right-angled triangle sin θ = opposite/hypotenuse, cos θ = adjacent/hypotenuse, tan θ = opposite/adjacent. Special angles: sin 30° = 1/2, cos 60° = 1/2, sin 45° = cos 45° = √2/2, tan 45° = 1.

#### Labelling convention
In triangle ABC, side a is opposite angle A, side b opposite B, side c opposite C. Always label the diagram before substituting.

```text
            A
           / \
        c /   \ b
         /     \
        B-------C
            a
   side a opposite A, side b opposite B, side c opposite C
```

#### Sine rule
a/sin A = b/sin B = c/sin C. Use when a side and its opposite angle are both known (a "matching pair").
**Worked example:** A = 30°, B = 50°, a = 10 cm. b/sin 50° = 10/sin 30° = 10/0.5 = 20, so b = 20 × sin 50° ≈ 20 × 0.766 = **15.3 cm**. Finding an angle: sin B = b sin A / a; remember the ambiguous case awareness — sin θ = sin(180° − θ). For an acute known angle A with known sides a (opposite A) and b (opposite B), two triangles exist only when b sin A < a < b; if a = b sin A there is one right-angled triangle; if a < b sin A there is no triangle. Always check that the angles sum to less than 180°. At SS1 foundation, state the acute value and note the possible supplement where the condition holds.

#### Cosine rule
a² = b² + c² − 2bc cos A. Use when two sides and the included angle are known, or all three sides (to find an angle: cos A = (b² + c² − a²)/(2bc)).
**Worked example:** b = 5, c = 8, A = 60°. a² = 25 + 64 − 2(5)(8)(cos 60°) = 89 − 80 × 0.5 = 89 − 40 = 49, so **a = 7 cm**. Notice how the special angle makes the arithmetic exact — examination setters do this deliberately.

#### Area of a triangle
Area = ½bc sin A (two sides and the included angle). **Worked example:** sides 10 cm and 8 cm with included angle 30°: area = ½ × 10 × 8 × sin 30° = 40 × 0.5 = **20 cm²**. This generalises ½ × base × height, since height = b sin A.
**Bearings link:** a ship sails 10 km on bearing 060°, then 8 km on bearing 150°. The angle between the two legs inside the displacement triangle is 90° (bearings differ by 90°), so displacement = √(100 + 64) = √164 ≈ **12.8 km**. Draw the north lines and mark alternate angles before calculating.

#### Summary points
- Sine rule needs a matching side–angle pair.
- Cosine rule: two sides + included angle, or three sides for an angle.
- Area = ½ab sin C with the included angle between the two sides.
- Label a, b, c opposite A, B, C before substituting.

#### Practice exercises
1. Triangle with A = 40°, B = 60°, a = 12 cm. Find b (sin 40° ≈ 0.643, sin 60° ≈ 0.866).
2. Sides 6 cm and 10 cm include an angle of 60°. Find the third side.
3. Area of a triangle with sides 9 cm, 12 cm and included angle 30°.
4. Sides of a triangle are 5, 12, 13. Find the largest angle.
5. State sin 30°, cos 30°, tan 60° exactly.

**Answers:** 1. b = 12 × 0.866/0.643 ≈ 16.2 cm. 2. a² = 36 + 100 − 120 × 0.5 = 76, a ≈ 8.72 cm. 3. ½ × 9 × 12 × 0.5 = 27 cm². 4. Opposite 13: cos A = (25 + 144 − 169)/(2 × 5 × 12) = 0, A = 90°. 5. 1/2; √3/2; √3.'),
(7, 'Mensuration: arcs, sectors and solids', '["7", "Mensuration: arcs, sectors and solids", "Mensuration"]'::jsonb, '### Week 7 — Mensuration
- Subtopics: arc length, sector area, surface area and volume of cylinder, cone, sphere and composite solids.', '**TOPIC:** Lengths, areas and volumes beyond straight-edged shapes.
*Brief recap:* Circumference 2πr, circle area πr², cylinder volume πr²h from JSS. This week takes fractions of circles and adds cone and sphere.

#### Arc length and sector area
For angle θ at the centre: arc length = (θ/360) × 2πr; sector area = (θ/360) × πr².
**Worked example:** r = 14 cm, θ = 90°. Arc = (90/360) × 2 × (22/7) × 14 = ¼ × 88 = **22 cm**. Sector area = ¼ × (22/7) × 196 = ¼ × 616 = **154 cm²**. Perimeter of the sector adds two radii: 22 + 14 + 14 = **50 cm** — a favourite trap; sector perimeter is not just the arc.

```text
SECTOR (r = 14 cm, angle 90 degrees)
        ____________
       /            \
      /   sector     )  arc = 22 cm
     /______________/
     centre O, radii 14 cm each
     area = 154 cm^2, perimeter = 22 + 14 + 14 = 50 cm
```

#### Solids

| Solid | Volume | Surface area (total) |
|---|---|---|
| Cylinder (r, h) | πr²h | 2πr² + 2πrh |
| Cone (r, h, slant l) | ⅓πr²h | πr² + πrl, where l = √(r² + h²) |
| Sphere (r) | (4/3)πr³ | 4πr² |
| Hemisphere | (2/3)πr³ | 3πr² (curved 2πr² + base πr²) |

**Worked cone:** r = 7 cm, h = 24 cm. Slant l = √(49 + 576) = √625 = 25 cm. Volume = ⅓ × (22/7) × 49 × 24 = **1,232 cm³**. Curved surface = πrl = (22/7) × 7 × 25 = **550 cm²**. Total surface adds base πr² = 154, giving 704 cm².
**Worked sphere:** r = 7 cm. Volume = (4/3) × (22/7) × 343 = **1,437⅓ cm³** (approx. 1,437 cm³). Surface area = 4 × (22/7) × 49 = **616 cm²**.
**Composite solids:** add or subtract parts. A solid hemisphere on a cylinder of the same radius: volume = cylinder + hemisphere; surface area excludes the joined circular face (counted in neither part''s exposed area). Always sketch and mark which faces are exposed before computing.
**Units discipline:** lengths cm, areas cm², volumes cm³; convert before calculating if units are mixed (1 m = 100 cm; 1 litre = 1,000 cm³).

```text
CONE (r=7, h=24, slant l=25)
           /\
          /  \
         /    \  l = 25
        /  h=24\
       /________\
          r=7
   V = (1/3) pi r^2 h = 1232 cm^3; curved area = pi r l = 550 cm^2
```

#### Summary points
- Arc and sector are the θ/360 fraction of circumference and circle area; sector perimeter adds two radii.
- Cone slant height comes from Pythagoras: l = √(r² + h²).
- Composite solids: add/subtract volumes; count only exposed faces for surface area.

#### Practice exercises
1. Arc length and sector area for r = 21 cm, θ = 60° (π = 22/7).
2. Volume and total surface area of a cylinder r = 7 cm, h = 10 cm.
3. A cone has r = 6 cm, h = 8 cm. Find slant height and volume (π = 3.142).
4. Surface area of a hemisphere r = 7 cm (total, including base).
5. How many litres in 2,500 cm³?

**Answers:** 1. Arc = (60/360) × 2 × (22/7) × 21 = 22 cm. Area = (1/6) × (22/7) × 441 = 231 cm². 2. V = (22/7) × 49 × 10 = 1,540 cm³. SA = 2 × 154 + 2 × (22/7) × 7 × 10 = 308 + 440 = 748 cm². 3. l = √(36 + 64) = 10 cm. V = ⅓ × 3.142 × 36 × 8 ≈ 301.6 cm³. 4. 3πr² = 3 × 154 = 462 cm². 5. 2.5 litres.'),
(8, 'Statistics: grouped data, histograms and ogives', '["8", "Statistics: grouped data, histograms and ogives", "Statistics and Probability"]'::jsonb, '### Week 8 — Statistics
- Subtopics: grouped frequency, estimated mean, modal class, median class, histogram, cumulative frequency and ogive.', '**TOPIC:** Summarising large data sets grouped into classes.
*Brief recap:* Mean = Σx/n, median = middle value, mode = most frequent, for ungrouped data.

#### Grouped frequency and estimated mean
When data are grouped, exact values are lost, so use the class midpoint as representative. Estimated mean = Σfx / Σf, where x is the midpoint and f the frequency.
**Worked example:** Marks of 20 students: 0–9 (f = 2, x = 4.5), 10–19 (f = 5, x = 14.5), 20–29 (f = 8, x = 24.5), 30–39 (f = 5, x = 34.5). Σfx = 9 + 72.5 + 196 + 172.5 = 450. Estimated mean = 450/20 = **22.5 marks**. (Using midpoints 5, 15, 25, 35 for classes 0–10, 10–20, 20–30, 30–40 with the same frequencies gives Σfx = 460 and mean 23 — always state which class convention the table uses.) The **modal class** is 20–29 (highest frequency). The **median class** contains the 10th/11th values: cumulative frequencies 2, 7, 15, 20, so the median lies in 20–29.

| Class | f | Midpoint x | fx | Cumulative f |
|---|---|---|---|---|
| 0–9 | 2 | 4.5 | 9.0 | 2 |
| 10–19 | 5 | 14.5 | 72.5 | 7 |
| 20–29 | 8 | 24.5 | 196.0 | 15 |
| 30–39 | 5 | 34.5 | 172.5 | 20 |
| Total | 20 | — | 450.0 | — |

#### Histogram
Bars touch (continuous data), drawn over class boundaries with height = frequency when class widths are equal. If widths differ, height = frequency density = f ÷ class width, so bar **area** represents frequency.
**Ogive (cumulative frequency curve):** plot cumulative frequency against upper class boundary, join with a smooth curve. Read off the median at cumulative frequency n/2, lower quartile at n/4, upper quartile at 3n/4; interquartile range = Q3 − Q1.

```text
OGIVE (cumulative frequency vs upper boundary)
 cum f
  20 |                              *
     |                           *
  15 |                    *  <- Q3 read at 15 (3n/4)
     |                 *
  10 |              *  <- median read at 10 (n/2)
     |          *
   5 |       *  <- Q1 read at 5 (n/4)
     |    *
   0 +--------------------------------> upper boundary
        9.5   19.5   29.5   39.5
```

#### Summary points
- Grouped mean is an estimate using midpoints: Σfx/Σf.
- Modal class = highest frequency; median class from cumulative frequency.
- Histogram bars touch; unequal widths need frequency density.
- Ogive reads median and quartiles at n/2, n/4, 3n/4.

#### Practice exercises
Classes 0–10, 10–20, 20–30, 30–40 with frequencies 3, 7, 6, 4.
1. Estimated mean using midpoints 5, 15, 25, 35.
2. Modal class and median class.
3. Cumulative frequencies at each upper boundary.
4. Why is the mean called "estimated"?

**Answers:** 1. Σfx = 15 + 105 + 150 + 140 = 410; n = 20; mean = 20.5. 2. Modal class 10–20; cumulative 3, 10, 16, 20. With n = 20 the median is the mean of the 10th and 11th values; the 10th lies in 10–20 and the 11th in 20–30, so the grouped median estimate is 20, at the common boundary. Median class is convention-dependent (10–20 under ''first cumulative frequency ≥ n/2'', 20–30 under ''first cumulative frequency > n/2'') — state the convention used. 3. 3, 10, 16, 20. 4. Individual values within classes are unknown; midpoints approximate them.'),
(9, 'Sets, Venn diagrams and probability', '["9", "Sets, Venn diagrams and probability", "Statistics and Probability"]'::jsonb, '### Week 9 — Sets and probability
- Subtopics: set notation, union/intersection/complement, Venn diagram problems, probability rules, combined events.', '**TOPIC:** Collections and chance, united by counting.
*Brief recap:* Probability = favourable outcomes ÷ total equally likely outcomes, between 0 and 1.

#### Sets
A **set** is a well-defined collection. Notation: ∈ (is an element of), ∉, ⊂ (subset), ∪ (union: in either or both), ∩ (intersection: in both), A′ (complement: not in A, within universal set ξ), n(A) (number of elements), ∅ (empty set). A = {2, 3, 5, 7}, B = {3, 5, 9}: A ∪ B = {2, 3, 5, 7, 9}; A ∩ B = {3, 5}; n(A ∪ B) = n(A) + n(B) − n(A ∩ B) = 4 + 3 − 2 = 5 ✓ (the subtraction removes double-counting).
**Venn problem:** In a class of 40, 25 offer Biology, 20 offer Chemistry, 10 offer both. Biology only = 25 − 10 = 15; Chemistry only = 20 − 10 = 10; either subject = 15 + 10 + 10 = 35; neither = 40 − 35 = **5**. Always fill the intersection first, then work outwards.

```text
VENN DIAGRAM (class of 40)
  +--------------------------------------+
  |  Biology        Chemistry            |
  |   +---------+  +---------+           |
  |   | 15 only |10| 10 only |   neither |
  |   +---------+  +---------+      5    |
  |        total either = 35             |
  +--------------------------------------+
```

#### Probability rules
- P(not A) = 1 − P(A).
- General addition rule: P(A or B) = P(A) + P(B) − P(A ∩ B), subtracting the overlap counted twice. For **mutually exclusive** events (cannot happen together, P(A ∩ B) = 0) this reduces to P(A or B) = P(A) + P(B). Rolling a die: P(2 or 5) = 1/6 + 1/6 = 1/3. Example with overlap: P(even or greater than 3) on a die = 3/6 + 3/6 − 2/6 = 4/6 = 2/3 (overlap: 4 and 6).
- Independent events (one does not affect the other): P(A and B) = P(A) × P(B). Two coins both heads: ½ × ½ = **1/4**. A die and a coin: P(six and head) = 1/6 × ½ = 1/12.
- Without replacement, probabilities change: a bag has 3 red, 2 blue balls. P(two reds) = (3/5) × (2/4) = 6/20 = **3/10**. The second fraction uses the reduced bag.
- Sample space diagrams/tables list all outcomes: two dice have 36 outcomes; sums of 7 occur 6 ways — (1,6),(2,5),(3,4),(4,3),(5,2),(6,1) — so P(sum 7) = 6/36 = **1/6**, the most likely sum.
- Expected frequency = probability × number of trials: rolling a die 120 times, expect about 120 × 1/6 = 20 sixes (an expectation, not a guarantee).

#### Summary points
- Fill Venn intersection first; n(A ∪ B) = n(A) + n(B) − n(A ∩ B).
- "Or" with mutually exclusive events adds; "and" with independent events multiplies.
- Without replacement, update the denominator (and numerator) for the second draw.

#### Practice exercises
1. ξ = {1,…,10}, A = even numbers, B = multiples of 3. List A ∩ B and n(A ∪ B).
2. 50 students: 30 play football, 22 play basketball, 12 play both. How many play neither?
3. A bag has 4 white, 6 black balls. One ball is drawn. P(white)? P(not white)?
4. Two dice are thrown. P(sum is 11)?
5. P(two heads) with two fair coins; P(at least one head).

**Answers:** 1. A ∩ B = {6}; n(A) = 5, n(B) = 3, n(A ∪ B) = 5 + 3 − 1 = 7. 2. Either = 30 + 22 − 12 = 40; neither = 10. 3. 4/10 = 2/5; 3/5. 4. (5,6),(6,5): 2/36 = 1/18. 5. 1/4; 1 − P(no heads) = 1 − 1/4 = 3/4.'),
(10, 'Revision and mock practice (original, WAEC/NECO style)', '["10", "Revision and mock practice (original, WAEC/NECO style)", "All strands"]'::jsonb, '### Week 10 — Revision and mock practice
- Subtopics: objective and theory practice, answers, examination technique, error log.', '**TOPIC:** Integrating the term under examination conditions.
*Brief recap:* Indices/logarithms, quadratics, simultaneous equations/inequalities, functions, coordinate geometry, trigonometry, mensuration, grouped statistics, sets/probability.

#### Examination technique
In objective papers, work steadily, skip and return to hard items, and eliminate impossible options (sign, size, units). In theory papers, show working line by line — method marks survive an arithmetic slip, a bare answer does not. State reasons for rejected roots, label diagrams, give units, and check answers by substitution where possible. Keep an error log from this mock: classify each lost mark as concept, method, arithmetic or reading, and revise the largest class first.

#### Mock Section A — Objective
1. 2⁵ × 2⁻³ = (a) 2² (b) 2⁸ (c) 2⁻² (d) 4³
2. log₃81 = (a) 3 (b) 4 (c) 9 (d) 27
3. Roots of x² − 9x + 20 = 0 are (a) 4, 5 (b) −4, −5 (c) 2, 10 (d) 9, 20
4. If f(x) = x² − 2, f(−3) = (a) −11 (b) 7 (c) 11 (d) 1
5. Gradient of line through (1,1) and (4,10) is (a) 1/3 (b) 3 (c) 9 (d) 11/5
6. Distance between (0,0) and (6,8) is (a) 14 (b) 10 (c) 48 (d) 100
7. In a triangle, area with sides 6, 8 and included angle 30° is (a) 48 cm² (b) 24 cm² (c) 12 cm² (d) 6 cm²
8. Volume of sphere r = 3 (π = 3.142) is approx. (a) 28.3 (b) 113.1 (c) 84.8 (d) 37.7 cubic units
9. P(two tails) with two fair coins is (a) 1/2 (b) 1/3 (c) 1/4 (d) 3/4
10. Solution of 3x − 4 > 5 is (a) x > 1/3 (b) x > 3 (c) x < 3 (d) x > 9

**Answers:** 1. (a) 2² = 4. 2. (b) 4 (3⁴ = 81). 3. (a) (x − 4)(x − 5). 4. (b) 9 − 2 = 7. 5. (b) 9/3 = 3. 6. (b) √(36 + 64) = 10. 7. (c) ½ × 6 × 8 × ½ = 12. 8. (b) (4/3) × 3.142 × 27 ≈ 113.1. 9. (c) 1/4. 10. (b) 3x > 9, x > 3.

#### Mock Section B — Theory
1. Solve simultaneously: 3x + 2y = 16; x − y = 2.
2. A sector of radius 21 cm subtends 120° at the centre. Find its perimeter (π = 22/7).
3. In a class of 45, 28 study Economics, 24 study Geography, 9 study neither. How many study both?
4. Triangle PQR has p = 8 cm, P = 30°, Q = 90°. Find q.

**Model answers:**
1. From second, x = y + 2. Substitute: 3(y + 2) + 2y = 16 → 5y + 6 = 16 → y = 2, x = 4. Check: 12 + 4 = 16 ✓.
2. Arc = (120/360) × 2 × (22/7) × 21 = (1/3) × 132 = 44 cm. Perimeter = 44 + 21 + 21 = **86 cm**.
3. Either subject = 45 − 9 = 36. Both = 28 + 24 − 36 = **16**.
4. Sine rule: q/sin 90° = 8/sin 30° = 16, so q = **16 cm** (the hypotenuse, twice the side opposite 30°).

#### Revision checklist
- Index/log laws and the log-of-sum trap.
- Three quadratic methods; discriminant; reject impossible roots with reasons.
- Simultaneous pairs as (x, y); inequality sign flip; region test point.
- Function test, fg order, inverse check.
- Distance/midpoint/gradient; parallel equal, perpendicular product −1.
- Sine rule matching pair; cosine rule included angle; area ½ab sin C.
- Sector perimeter includes radii; cone slant by Pythagoras; exposed faces only.
- Grouped mean estimate; ogive quartiles. Venn intersection first; P(A or B) = P(A) + P(B) − P(A ∩ B) in general (plain addition only if mutually exclusive); multiply for ''and'' only if independent.

**End of SS1 Second Term Mathematics source.**')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'digital-technology', 'Digital Technology', 'digital-literacy', 3, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Subject-name flag:** Schools and examination bodies have used Computer Studies, Data Processing and Digital Technology for overlapping senior secondary provision. Confirm the exact subject name, syllabus and practical-paper requirements under which this class will be examined before printing; this source covers the common core of all three.\n- **Assumption flag:** SS1 First Term is assumed to have introduced computer types and generations, input/output devices, basic keyboarding, file management and simple word processing. This term steps up to how the machine works inside, how data is represented, programming logic, networks/security and data handling.\n- **Practical flag:** Programming examples use simple Python-style syntax because it is readable and free to practise, but the logic (sequence, selection, iteration) transfers to BASIC, JavaScript or any school language. If the school examines a specific language or package version, map the examples to it; do not teach menu paths from memory — verify on the actual machines.\n- **Safety flag:** Week 7 security content is defensive only: recognising threats and protecting accounts/data. No instructions for unauthorised access are included or should be added.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC document and approved textbook before printing.\n- Week 10 is revision and mock practice only; no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Computer hardware: CPU, memory and storage', '["1", "Computer hardware: CPU, memory and storage", "Hardware"]'::jsonb, '### Week 1 — Hardware
- Subtopics: system unit, CPU (ALU, control unit, registers), primary vs secondary storage, RAM/ROM/cache, storage media and capacity.', '**TOPIC:** What is inside the system unit and how the parts work together.
*Brief recap:* Input devices feed data in, output devices present results, and the system unit processes and stores. This week opens the box.

#### The CPU
The **Central Processing Unit (CPU)** is the processor — the "brain" that executes instructions. It contains: the **Arithmetic and Logic Unit (ALU)**, which performs calculations and comparisons; the **Control Unit (CU)**, which fetches instructions, decodes them and coordinates the other parts; and **registers**, tiny very-fast storage locations inside the CPU holding the instruction and data currently being used. The CPU works in a repeated **fetch–decode–execute cycle**: fetch the next instruction from memory, decode what it means, execute it, then repeat. Instructions and data move between CPU, memory and input/output devices along **buses**: the **address bus** carries the memory location being accessed, the **data bus** carries the actual data/instruction, and the **control bus** carries timing and control signals (read/write). CPU speed is measured in hertz (cycles per second); modern processors run at gigahertz (GHz), billions of cycles per second, and may contain several cores, each able to process instructions.

```text
SYSTEM UNIT (simplified)
+--------------------------------------------------+
|  CPU                                             |
|   +----------------+  +----------------------+   |
|   | Control Unit   |  | ALU                  |   |
|   | fetch/decode   |  | arithmetic + logic   |   |
|   +----------------+  +----------------------+   |
|   Registers (fastest, smallest storage)          |
+--------------------------------------------------+
|  RAM (main memory)     ROM (start-up firmware)   |
|  Storage: SSD/HDD      Motherboard links all     |
+--------------------------------------------------+
```

#### Memory: primary storage
**RAM (Random Access Memory)** is the main working memory: programs and data in use are loaded into RAM. It is **volatile** — contents are lost when power goes off — and it is fast and relatively expensive per gigabyte. **ROM (Read Only Memory)** holds permanent start-up instructions (firmware) that run when the computer is switched on; it is **non-volatile**. **Cache** is a small, very fast memory between CPU and RAM storing frequently used data. Memory hierarchy principle: the closer to the CPU, the faster, smaller and costlier per byte: registers → cache → RAM → secondary storage.

#### Secondary storage
**Secondary storage** keeps data permanently when power is off: **HDD** (hard disk drive, spinning magnetic platters, large capacity, slower, moving parts), **SSD** (solid state drive, flash memory, faster, no moving parts, costlier per gigabyte), **flash/USB drives and memory cards** (portable), **optical discs** (CD/DVD, read by laser, now less common). Capacity units: 1 byte = 8 bits; 1 KB ≈ 1,000 bytes in marketing (1,024 in strict binary usage — state the convention your examination expects); 1 MB ≈ 1,000 KB; 1 GB ≈ 1,000 MB; 1 TB ≈ 1,000 GB. A 500 GB drive holds roughly 500,000 MB. Examination trap: RAM size (e.g. 8 GB) is working memory, storage size (e.g. 512 GB) is permanent space — they are not interchangeable in an answer.

| Feature | RAM | ROM | SSD/HDD |
|---|---|---|---|
| Volatile? | Yes | No | No |
| Holds | Programs/data in use | Start-up firmware | Files and programs permanently |
| Speed | Fast | Read-only; generally slower than RAM | Slower than RAM |
| Typical size | 4–32 GB | Small | 256 GB – several TB |

#### Summary points
- CPU = ALU + Control Unit + registers; speed in GHz.
- RAM is volatile working memory; ROM holds start-up firmware; cache speeds access.
- Secondary storage is permanent: SSD faster, HDD cheaper per gigabyte.
- Do not confuse memory (RAM) with storage capacity.

#### Practice exercises
1. Name the CPU part that performs comparisons, and the part that coordinates instruction execution.
2. Why is RAM called volatile, and what happens to unsaved work at power failure?
3. A computer has 8 GB RAM and a 512 GB SSD. Explain what each figure means.
4. Arrange in speed order, fastest first: HDD, registers, RAM, cache.
5. Convert 2 TB to approximate GB.

**Answers:** 1. ALU; Control Unit. 2. Contents need power; unsaved work in RAM is lost — hence saving to secondary storage. 3. 8 GB working memory for running programs; 512 GB permanent storage for files/programs. 4. Registers, cache, RAM, HDD. 5. ≈ 2,000 GB.'),
(2, 'Software: operating systems and applications', '["2", "Software: operating systems and applications", "Software"]'::jsonb, '### Week 2 — Software
- Subtopics: system vs application software, operating system functions, utilities, translators, open-source vs proprietary, licensing.', '**TOPIC:** The instructions that make hardware useful.
*Brief recap:* Hardware is the physical machine; software is the programs. Without software, hardware does nothing.

#### Categories
**System software** runs and manages the computer: the **operating system (OS)**, utility programs and language translators. **Application software** performs user tasks: word processors, spreadsheets, browsers, games, school portal software.
**Operating system functions:** (1) manages hardware resources (CPU time, memory, storage, devices) and shares them between programs; (2) provides the user interface — graphical (windows, icons, menus, pointer) or command-line; (3) manages files and folders (create, copy, rename, delete, permissions); (4) runs and schedules programs (multitasking); (5) handles security — user accounts, passwords, access rights; (6) manages input/output through device drivers. Examples: Windows, macOS, Linux distributions, Android, iOS. The OS loads at start-up (booting) from storage into RAM, guided by ROM firmware.
**Utility programs** maintain the system: antivirus, disk cleanup, backup, file compression, defragmentation (for HDDs). **Language translators** convert human-written code to machine code: a **compiler** translates the whole program before running; an **interpreter** translates and runs line by line; an **assembler** translates assembly language.

```text
SOFTWARE LAYERS
  User
   |
  Application software   (word processor, browser, games)
   |
  Operating system       (manages resources, files, security)
   |
  Hardware               (CPU, RAM, storage, devices)
```

#### Licensing and types
**Proprietary software** is owned by a company and used under licence, often paid (e.g. commercial office suites). **Open-source software** makes source code available for use, study and modification under its licence (e.g. Linux, LibreOffice) — often free of charge, but "open source" describes the licence, not automatically the price. **Freeware** is free to use but source code is not open; **shareware** is trial-then-pay. Copying proprietary software beyond its licence is **software piracy** — illegal and a common examination ethics point. **Malware** is malicious software (viruses, worms, trojans, ransomware, spyware); it is software too, which is why "software" alone is not a compliment.

#### Summary points
- System software manages the machine; application software does user tasks.
- OS: resources, interface, files, multitasking, security, drivers.
- Compiler = whole program first; interpreter = line by line.
- Respect licences; piracy is illegal; open source ≠ automatically free of all conditions.

#### Practice exercises
1. Classify: Windows, spreadsheet, antivirus, compiler, web browser — system or application (note utilities/translators).
2. List four functions of an operating system.
3. Distinguish compiler and interpreter.
4. A student copies a paid program for ten friends. Name the offence and one risk besides illegality.
5. Give one example each of proprietary and open-source software.

**Answers:** 1. Windows — system (OS); spreadsheet — application; antivirus — system utility; compiler — system (translator); browser — application. 2. Any four from the list above. 3. Compiler translates whole program before execution; interpreter translates/runs line by line. 4. Software piracy; risk: malware, no updates/support, penalties. 5. E.g. Microsoft Office/Windows; Linux/LibreOffice.'),
(3, 'Number systems and data representation', '["3", "Number systems and data representation", "Data Representation"]'::jsonb, '### Week 3 — Number systems
- Subtopics: binary, octal, hexadecimal conversions, bits/bytes, ASCII/Unicode, binary addition.', '**TOPIC:** How computers store numbers, text and everything else as bits.
*Brief recap:* Decimal (base 10) uses digits 0–9 with place values powers of 10. Other bases work the same way with different digit sets.

#### Bases
**Binary (base 2)** uses 0 and 1 — matching two-state electronic switches (off/on). **Octal (base 8)** uses 0–7. **Hexadecimal (base 16)** uses 0–9 then A–F (A = 10 … F = 15), a compact way to write binary (each hex digit = 4 bits). Place values: binary … 16, 8, 4, 2, 1.

**Conversions — worked examples:**
- Binary to decimal: 101101₂ = 32 + 0 + 8 + 4 + 0 + 1 = **45**.
- Decimal to binary: divide repeatedly by 2 and read remainders upward. 45 ÷ 2 = 22 r1; 22 ÷ 2 = 11 r0; 11 ÷ 2 = 5 r1; 5 ÷ 2 = 2 r1; 2 ÷ 2 = 1 r0; 1 ÷ 2 = 0 r1 → read up: **101101₂** ✓ (matches above).
- Hexadecimal: FF₁₆ = 15 × 16 + 15 = **255**. 45 decimal = 2D₁₆ (2 × 16 + 13, D = 13). Binary 101101 groups in fours from the right: 10 1101 → 2 D → 2D₁₆ ✓.
- Octal: 45 decimal = 55₈ (5 × 8 + 5); binary groups in threes: 101 101 → 5 5 ✓.
- Binary addition: 1011 + 0110: column by column with carries (1 + 1 = 10₂). 1011₂ = 11, 0110₂ = 6, sum = 17 = **10001₂**. Check every binary answer by converting to decimal.

```text
BINARY PLACE VALUES
  32   16    8    4    2    1
   1    0    1    1    0    1
  32 + 0  + 8  + 4  + 0  + 1  = 45
```

#### Representing text and data
A **bit** is one binary digit; a **byte** is 8 bits, giving 2⁸ = 256 possible patterns. **ASCII** assigns numbers to characters (A = 65, a = 97, 0 = 48) using 7 bits originally, stored in a byte. **Unicode** extends this to cover world scripts and symbols, including Nigerian language characters with tone marks. Images are stored as pixels with colour values; sound as sampled numbers. The unifying idea: all data — numbers, text, images, sound — are stored as binary patterns; the software interprets the pattern.
**Signed numbers and subtraction (awareness):** computers represent negative numbers in **two''s complement** form, which lets subtraction be done by addition — one reason the ALU needs only adder circuits. In 8 bits, −5 is stored as 11111011. **BCD (Binary Coded Decimal)** stores each decimal digit in 4 bits (45 → 0100 0101) and is used where exact decimal display matters, e.g. some calculators and financial systems. Full two''s-complement arithmetic is developed later; recognise the ideas and why they exist.
**File size estimation:** a text file of 2,000 characters ≈ 2,000 bytes ≈ 2 KB. An uncompressed image 1,000 × 1,000 pixels at 3 bytes per pixel = 3,000,000 bytes ≈ 3 MB. Compression (e.g. ZIP, JPEG) reduces size, losslessly (exact recovery) or lossily (some detail discarded).

#### Summary points
- Binary base 2, octal base 8, hexadecimal base 16 (A–F = 10–15).
- Convert by place values or repeated division; check by converting back.
- 1 byte = 8 bits = 256 patterns; ASCII/Unicode code characters as numbers.

#### Practice exercises
1. Convert 110010₂ to decimal.
2. Convert 58 to binary.
3. Convert 1A₁₆ to decimal, and 200 decimal to hexadecimal.
4. Add in binary: 1101 + 1011. Check in decimal.
5. How many different patterns can 2 bytes represent?

**Answers:** 1. 32 + 16 + 0 + 0 + 2 + 0 = 50. 2. 111010₂ (32 + 16 + 8 + 0 + 2 + 0). 3. 1 × 16 + 10 = 26; 200 = 12 × 16 + 8 = C8₁₆. 4. 1101 = 13, 1011 = 11, sum 24 = 11000₂. 5. 2¹⁶ = 65,536.'),
(4, 'Logic gates and Boolean algebra', '["4", "Logic gates and Boolean algebra", "Data Representation"]'::jsonb, '### Week 4 — Logic gates
- Subtopics: AND, OR, NOT, NAND, NOR, XOR; truth tables; simple Boolean expressions and circuits.', '**TOPIC:** The decision-making circuits inside the CPU.
*Brief recap:* Binary values 0 (false/off) and 1 (true/on) from Week 3 now combine by rules.

#### Gates and truth tables
A **logic gate** takes one or more binary inputs and produces one binary output by a fixed rule. **NOT** inverts. **AND** outputs 1 only if all inputs are 1. **OR** outputs 1 if at least one input is 1. **NAND** = NOT AND; **NOR** = NOT OR; **XOR** outputs 1 if inputs differ.

| A | B | AND | OR | NAND | NOR | XOR |
|---|---|---|---|---|---|---|
| 0 | 0 | 0 | 0 | 1 | 1 | 0 |
| 0 | 1 | 0 | 1 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 | 1 | 0 | 1 |
| 1 | 1 | 1 | 1 | 0 | 0 | 0 |

NOT: input 0 → output 1; input 1 → output 0.

```text
GATE SYMBOLS (text form)
AND :  A ---\
             )--- output        (flat back, round front)
       B ---/
OR  :  A ---\
             )--- output        (curved back, pointed front)
       B ---/
NOT :  A ---|>o--- output       (triangle + small circle = invert)
NAND:  AND symbol + small circle at output
NOR :  OR symbol + small circle at output
```

#### Boolean expressions and circuits
Write AND as · or juxtaposition (A·B), OR as +, NOT as a bar or ′ (A′). Expression Q = A·B + C means (A AND B) OR C. **Worked example:** A = 1, B = 0, C = 1: A·B = 0; Q = 0 + 1 = **1**. Build the truth table for Q = (A + B)·C′ over all 8 input combinations as an exercise in systematic listing (000 to 111). Real uses: a burglar alarm sounds if (door opened AND alarm set) OR panic button pressed; a washing machine starts only if door closed AND water available AND programme selected — AND logic as safety interlock. Adders in the ALU add binary numbers, linking Week 3 addition to hardware: a **half adder** uses XOR for the sum bit and AND for the carry bit; a **full adder** (which also accepts a carry-in) combines two half adders plus an OR gate to merge the carries.

**Boolean laws (foundation):** commutative (A·B = B·A; A + B = B + A), associative (grouping does not matter), distributive (A·(B + C) = A·B + A·C), and **De Morgan''s theorems**: (A·B)′ = A′ + B′ and (A + B)′ = A′·B′ — which is why NAND and NOR are called **universal gates**: any logic circuit can be built from NAND gates alone, or from NOR gates alone.

#### Summary points
- AND: all 1s give 1. OR: any 1 gives 1. NOT inverts. XOR: inputs differ.
- NAND/NOR are AND/OR followed by NOT.
- Evaluate expressions stepwise; truth tables list inputs in counting order.

#### Practice exercises
1. A = 1, B = 1, C = 0. Evaluate (A·B) + C and A·(B + C).
2. Complete the truth table for Q = A′·B.
3. A light turns on if switch A AND switch B are on, OR override C is on. Write the Boolean expression.
4. Which single gate gives output 0 only when both inputs are 1?
5. Evaluate XOR for inputs (1,1) and (1,0).

**Answers:** 1. (1) + 0 = 1; 1·(1 + 0) = 1. 2. A B → Q: 0 0 → 0; 0 1 → 1; 1 0 → 0; 1 1 → 0. 3. Q = A·B + C. 4. NAND. 5. 0; 1.'),
(5, 'Algorithms, flowcharts and pseudocode', '["5", "Algorithms, flowcharts and pseudocode", "Programming"]'::jsonb, '### Week 5 — Algorithms
- Subtopics: algorithm properties, flowchart symbols, pseudocode, tracing, dry runs.', '**TOPIC:** Planning a solution precisely before writing code.
*Brief recap:* A program is instructions in a language; an algorithm is the step-by-step method behind it, language-independent.

#### Algorithms
An **algorithm** is a finite, ordered set of unambiguous steps that solves a problem. Properties: clear **input**, correct **output**, **definiteness** (each step unambiguous), **finiteness** (must end), and **effectiveness** (each step simple and feasible to perform). Everyday algorithms (recipe, long division) fail if a step is vague ("add some salt") — computers need exactness. Three building blocks combine into every program: **sequence** (steps in order), **selection** (choose by condition), **iteration/loop** (repeat while/until a condition).

#### Flowcharts
Standard symbols: oval = start/end (terminal); parallelogram = input/output; rectangle = process; diamond = decision (yes/no branches); arrows = flow direction.

```text
FLOWCHART: print larger of two numbers
        ( Start )
            |
        / Input A, B /
            |
          < A > B ? >---- No ----+
            | Yes                 |
        / Print A /          / Print B /
            |                     |
            +----------+----------+
                       |
                    ( End )
```

#### Pseudocode
**Pseudocode** is structured plain language resembling code without strict syntax:
```text
START
  INPUT A, B
  IF A > B THEN
    PRINT A
  ELSE
    PRINT B
  ENDIF
END
```
**Tracing (dry run):** follow the algorithm with sample values in a table, recording each variable. For "sum of first 4 numbers": total = 0; for count = 1 to 4: total = total + count. Trace: count 1 → total 1; count 2 → total 3; count 3 → total 6; count 4 → total 10. Print 10. Tracing finds logic errors before coding and is heavily examined: given an algorithm, state the output for given inputs. Test with normal, boundary (zero, maximum) and invalid data.

#### Summary points
- Algorithm: finite, ordered, unambiguous steps; sequence, selection, iteration.
- Flowchart: oval terminal, parallelogram input/output, rectangle process, diamond decision.
- Trace with sample values in a table; test boundary cases.

#### Practice exercises
1. Write pseudocode to input a mark and print "Pass" if mark ≥ 50, else "Fail".
2. Trace: x = 5; y = 2; x = x + y; y = x − y; print x, y.
3. Draw (in text) a flowchart for the pass/fail algorithm.
4. An algorithm loops "while number ≠ 0, subtract 1" starting at −3. What goes wrong?
5. State the output: total = 1; repeat 3 times: total = total × 2. Print total.

**Answers:** 1. START / INPUT mark / IF mark >= 50 THEN PRINT "Pass" ELSE PRINT "Fail" / END. 2. x = 7; y = 7 − 2 = 5; prints 7, 5. 3. Oval Start → parallelogram Input mark → diamond mark ≥ 50? → Yes: Print Pass; No: Print Fail → oval End. 4. It never reaches 0 (decreases forever: −4, −5, …) — infinite loop; condition/step must guarantee termination. 5. 1 → 2 → 4 → 8; prints 8.'),
(6, 'Programming foundations: variables, selection, loops', '["6", "Programming foundations: variables, selection, loops", "Programming"]'::jsonb, '### Week 6 — Programming
- Subtopics: variables and data types, input/output, arithmetic, if/else selection, for/while loops, debugging.', '**TOPIC:** Turning Week 5 algorithms into running code.
*Brief recap:* Pseudocode planned the logic; now exact syntax matters. Examples use Python-style code; the concepts transfer to any language.

#### Variables and data types
A **variable** is a named storage location whose value can change. **Data types:** integer (whole numbers), float/real (decimals), string (text, in quotes), boolean (True/False). Assignment uses = and means "store the right-hand value in the left-hand variable": `score = score + 5` increases score by 5 — it is not an equation. Input arrives as text and must be converted for arithmetic: `age = int(input("Enter age: "))`. Output: `print("Age:", age)`.
Arithmetic operators: + − * / (division), // (integer division), % (remainder/modulus), ** (power). 17 // 5 = 3; 17 % 5 = 2; 2 ** 4 = 16. Comparison: == (equal to), != (not equal), <, >, <=, >=. The single = assigns; double == compares — confusing them is the classic beginner bug.

#### Selection and loops
```python
mark = int(input("Enter mark: "))
if mark >= 50:
    print("Pass")
else:
    print("Fail")
```
```python
total = 0
for count in range(1, 5):      # count = 1, 2, 3, 4
    total = total + count
print(total)                   # 10
```
```python
number = 8
while number > 0:
    print(number)
    number = number - 3        # 8, 5, 2  then stops
```
A **for loop** repeats a known number of times; a **while loop** repeats while a condition holds and must change something towards ending, or it loops forever. **Worked program — average of three scores:**
```python
a = float(input("Score 1: "))
b = float(input("Score 2: "))
c = float(input("Score 3: "))
average = (a + b + c) / 3
print("Average =", average)
```
With scores 60, 75, 90: average = 225/3 = **75.0**.
**Debugging:** syntax errors break language rules (missing bracket/quote); logic errors run but give wrong answers (using + instead of ×); runtime errors crash during execution (dividing by zero). Test with known answers, boundary values and invalid input.

```text
PROGRAM FLOW = Week 5 blocks in code
sequence : statements top to bottom
selection: if / elif / else
iteration: for (known count) , while (condition)
```

#### Summary points
- Variable = named storage; = assigns, == compares.
- Convert input text to numbers before arithmetic.
- for = known repetitions; while = condition-controlled, must progress to ending.
- Distinguish syntax, logic and runtime errors; test with known results.

#### Practice exercises
1. What does `x = 4; x = x * 3 + 1; print(x)` output?
2. Evaluate 23 % 4 and 23 // 4.
3. Write code to print "Even" or "Odd" for a number input (hint: number % 2).
4. Trace: `n = 1; while n < 20: n = n * 2` — final n?
5. Find the logic error: average of a and b written as `a + b / 2`.

**Answers:** 1. 13. 2. 3; 5. 3. `n = int(input()); if n % 2 == 0: print("Even") else: print("Odd")`. 4. 1 → 2 → 4 → 8 → 16 → 32; final n = 32. 5. Division happens first: it computes a + (b/2). Correct: `(a + b) / 2`.'),
(7, 'Networks, internet and cybersecurity', '["7", "Networks, internet and cybersecurity", "Communication Technology"]'::jsonb, '### Week 7 — Networks and security
- Subtopics: LAN/WAN, topologies, internet services, protocols in outline, threats, passwords, backup, digital citizenship.', '**TOPIC:** Connecting computers, using the internet safely.
*Brief recap:* A network links computers to share data and resources such as printers and internet access.

#### Networks
A **LAN (Local Area Network)** covers a building/site (school computer lab); a **WAN (Wide Area Network)** spans cities/countries; the **internet** is the global network of networks. Devices: **switch** connects devices within a LAN; **router** connects networks and directs traffic; **modem** links to the internet service provider; **server** provides services/files to **clients**. Wired (Ethernet cable, fast and stable) versus wireless (Wi-Fi, convenient, range/security limits). **Transmission media:** guided media carry signals along a physical path — **twisted pair** (common LAN cable), **coaxial cable**, and **fibre optic** (light pulses, fastest, long distance); unguided media use radio waves (Wi-Fi, mobile networks, satellite).
**Topologies** (layout): **bus** (single backbone cable; cheap, one break can disrupt), **star** (all devices to a central switch; common today, central failure affects all), **ring** (each device to two neighbours in a loop), **mesh** (many interconnections; resilient, costly).

```text
STAR TOPOLOGY (school lab)
   PC1        PC2
     \        /
      \      /
       [ SWITCH ] ---- Router ---- Internet
      /      \
     /        \
   PC3        Printer
```

#### Internet services and protocols (outline)
The **World Wide Web** is pages linked by hyperlinks, accessed by a browser using URLs; email, file transfer, video calls, cloud storage and social media are other internet services — the web is part of the internet, not the whole. **Protocols** are agreed communication rules. The internet runs on **TCP/IP**: **IP** addresses devices and routes packets between networks; **TCP** breaks data into segments, ensures reliable ordered delivery and reassembles it. Application protocols include **HTTP/HTTPS** for web pages (S = secure/encrypted), **FTP** for file transfer, **SMTP** for sending email and **POP3/IMAP** for receiving it; **DNS** translates names (example.com) into IP addresses. **Cloud computing** stores data/runs software on remote servers accessed via internet: benefits (access anywhere, backup, sharing), risks (needs connectivity, privacy, account security).

#### Cybersecurity and digital citizenship
Threats: **malware** (virus, worm, trojan, ransomware, spyware), **phishing** (fake messages/sites stealing credentials), **password attacks**, **social engineering** (manipulating people). Protection: strong unique passwords or passphrases, two-factor authentication, updated software/antivirus, not opening suspicious attachments/links, checking sender and URL before entering credentials, regular **backups** (keep a copy separate from the device), a **firewall** filtering incoming/outgoing network traffic, **encryption** protecting data in transit and in storage so intercepted data is unreadable, and logging out on shared computers. **Digital citizenship:** respect others online, do not share others'' private information or images without consent, verify before forwarding claims, credit sources, and remember that posts can persist. Personal data (full name, address, school, photos, passwords, one-time codes) must never be shared with strangers or entered on unverified pages — a legitimate service will not ask for your password or one-time code by message.

#### Summary points
- LAN local, WAN wide, internet global; switch within LAN, router between networks.
- Star is the common LAN topology; mesh is most resilient.
- Web ≠ internet; HTTPS encrypts web traffic; DNS maps names to IP addresses.
- Strong unique passwords, 2FA, updates, backups, phishing awareness.

#### Practice exercises
1. Distinguish LAN and WAN with examples.
2. Which device connects a school LAN to the internet, and which connects lab PCs to each other?
3. A message claims your bank account is locked and links to a login page. Name the threat and two checks before acting.
4. Give three rules for strong passwords.
5. Why is a backup on the same laptop not a true backup?

**Answers:** 1. LAN: one site, e.g. school lab; WAN: wide area, e.g. bank branches across states/internet. 2. Router (via modem/ISP); switch. 3. Phishing; check sender address and actual URL, contact the bank through its official channel, never enter credentials from the link. 4. Long, unique per account, mix of character types/passphrase, not personal details, not shared. 5. Theft, damage or ransomware affecting the laptop destroys both copies; keep a separate/offline or cloud copy.'),
(8, 'Word processing and presentation', '["8", "Word processing and presentation", "Productivity Applications"]'::jsonb, '### Week 8 — Word processing and presentation
- Subtopics: formatting, styles, tables, headers/footers, mail merge awareness, slide design, presenting data honestly.', '**TOPIC:** Producing professional documents and slides.
*Brief recap:* Basic typing, saving and printing from First Term. This week adds structure and design discipline.

#### Word processing
Key features and examination uses: **formatting** (font, size, bold/italic/underline, alignment, line spacing, margins); **styles** (Heading 1, Normal) for consistent structure and automatic table of contents; **bullets/numbering** for lists; **tables** for organised data; **headers/footers** with page numbers; **find and replace**; **spell/grammar check** (a tool, not a substitute for proofreading — it misses correctly spelled wrong words: "their/there"); **columns, text boxes, images with captions**; **mail merge** (one letter template + a data list producing personalised letters, e.g. report invitations for 300 parents). Document types and conventions: formal letter layout, report with title/contents/headings, CV. Always save in a sensible folder with a meaningful filename, keep backup copies, and use print preview before printing.
**Worked task outline:** Produce a one-page notice: centred bold heading (style Heading 1), date, three short paragraphs, a numbered list of items to bring, footer with school name and page number. Marks come from applying features correctly, not from decorative excess: one or two fonts, consistent spacing, alignment chosen for purpose (justified for formal body text, centred for headings).

```text
DOCUMENT STRUCTURE
+--------------------------------+
|        HEADING (centred)       |
|  Date                          |
|  Paragraph: purpose            |
|  1. First item                 |
|  2. Second item                |
|  Paragraph: closing            |
|  Footer: school name    Page 1 |
+--------------------------------+
```

#### Presentation
Slides support a speaker; they are not the speech. Rules: one main idea per slide; few words (keywords, not paragraphs); large readable fonts; high contrast; consistent template; images/charts that carry information; speaker notes for detail. **Presenting data honestly:** label axes, start bar-chart axes at zero unless clearly marked, do not stretch images, cite data sources. A chart that exaggerates is a communication fault, and in examinations a content error.

#### Summary points
- Styles give structure; headers/footers, tables, lists and mail merge are core features.
- Proofread beyond spellcheck; preview before printing; back up files.
- Slides: one idea, few words, readable, honest charts.

#### Practice exercises
1. Which feature produces 300 personalised letters from one template and a class list?
2. Why use Heading styles instead of manually bolding every heading?
3. A spellchecker passes "The students submitted there work." What is wrong?
4. List four rules for readable slides.
5. A bar chart starts its axis at 90 to make a small increase look huge. Name the fault.

**Answers:** 1. Mail merge. 2. Consistency, easy global change, automatic contents/navigation. 3. "there" should be "their" — correctly spelled wrong word. 4. One idea per slide, few words, large font, high contrast (also consistent design). 5. Misleading/truncated axis exaggerating differences.'),
(9, 'Spreadsheets and databases', '["9", "Spreadsheets and databases", "Productivity Applications"]'::jsonb, '### Week 9 — Spreadsheets and databases
- Subtopics: cells, formulas, functions, charts, sorting/filtering; tables, fields, records, primary keys, queries.', '**TOPIC:** Calculating with data and organising records for retrieval.
*Brief recap:* Tables organise data in rows and columns. Spreadsheets compute; databases store and query.

#### Spreadsheets
A **workbook** contains worksheets; the grid is **columns** (letters) and **rows** (numbers); each **cell** has an address like B3 and holds a value, text or formula. **Formulas** begin with = and recalculate automatically when inputs change: `=A1+B1`, `=C2*D2`. **Functions** are built-in formulas: SUM, AVERAGE, MAX, MIN, COUNT. `=SUM(B2:B6)` adds B2 to B6; `=AVERAGE(B2:B6)` averages them. **Relative references** adjust when copied (B2 becomes B3 one row down); **absolute references** ($B$2) stay fixed — used for constants like a tax rate. **Worked example:** scores in B2:B5 are 60, 75, 90, 45. SUM = 270; AVERAGE = 67.5; MAX = 90; MIN = 45; COUNT = 4. If a score changes, all results update — the spreadsheet''s power. **Charts** (column, bar, line, pie) visualise data: line for trends over time, pie for parts of a whole, column for comparing categories. **Sorting** orders records; **filtering** shows only rows meeting a condition. Format numbers appropriately (currency, percentage, decimals) and label units.

```text
SPREADSHEET (scores)
      A           B
  1   Student     Score
  2   Ada         60
  3   Bello       75
  4   Chidi       90
  5   Dara        45
  6   Total       =SUM(B2:B5)      -> 270
  7   Average     =AVERAGE(B2:B5)  -> 67.5
```

#### Databases
A **database** is an organised collection of related data. A **table** stores one type of entity (Students); each **record** is a row (one student); each **field** is a column (Name, Class, Date of Birth) with a data type. A **primary key** uniquely identifies each record (Admission Number) — no duplicates, never empty. A **query** retrieves records meeting criteria: "Class = SS1A AND Score ≥ 50." Advantages over paper files: fast searching/sorting, less duplication, validation (rejecting impossible entries), security/access control, backup. **Validation** checks data on entry (range check: mark 0–100; type check: number in a number field; presence check: required field filled) — garbage in, garbage out applies to every system in this course.
A **DBMS (Database Management System)** is the software used to create and manage databases (e.g. Microsoft Access, MySQL). In linked tables, a **foreign key** is a field in one table referencing the primary key of another (e.g. ClassID in Students referencing Classes), creating relationships — commonly **one-to-many** (one class, many students). **Referential integrity** ensures a foreign key always points to a record that exists.
**Spreadsheet or database?** Spreadsheet for calculation and analysis of moderate data; database for large, structured, multi-user records needing queries and integrity.

#### Summary points
- Formulas start with =; SUM/AVERAGE/MAX/MIN/COUNT over ranges like B2:B6.
- Relative references move when copied; $ makes a reference absolute.
- Database: table, record, field, primary key, query, validation.

#### Practice exercises
1. Cells A1 = 12, A2 = 8, A3 = 20. Give results of =SUM(A1:A3), =AVERAGE(A1:A3), =MAX(A1:A3).
2. Formula in C2 is =A2*$B$1. Copied to C3, what does it become?
3. Which chart suits monthly rainfall over a year, and which suits share of a budget?
4. In a Students table, suggest a primary key and explain why "Name" is a poor choice.
5. Write query criteria for students in SS1B scoring at least 70.

**Answers:** 1. 40; 40/3 = 13⅓ ≈ 13.33 (to 2 d.p.); 20. 2. =A3*$B$1 (A2 relative moves, $B$1 fixed). 3. Line (or column) chart for trend over time; pie chart for shares of a whole. 4. Admission number; names can repeat and change spelling, keys must be unique and stable. 5. Class = "SS1B" AND Score >= 70.'),
(10, 'Revision and mock practice (original, WAEC/NECO style)', '["10", "Revision and mock practice (original, WAEC/NECO style)", "All strands"]'::jsonb, '### Week 10 — Revision and mock
- Subtopics: objective practice, theory answers, practical-style tasks, examination technique.', '**TOPIC:** Integrating the term under examination conditions.
*Brief recap:* Hardware, software, number systems, logic gates, algorithms, programming, networks/security, documents/slides, spreadsheets/databases.

#### Examination technique
Objective items test precise distinctions (RAM vs storage, compiler vs interpreter, LAN vs WAN): read every option. Theory answers earn marks for named points with brief explanations and examples — a list of bare words scores less than the same list explained. For conversion/tracing questions, show working steps; a correct method with one slip still earns method marks. In practical tasks, save early and often, use meaningful filenames, and check print preview/output before submitting.

#### Mock Section A — Objective
1. The part of the CPU that performs calculations is the (a) CU (b) ALU (c) RAM (d) ROM
2. Which is volatile? (a) SSD (b) ROM (c) RAM (d) HDD
3. 1010₂ in decimal is (a) 8 (b) 10 (c) 12 (d) 20
4. Hexadecimal F equals decimal (a) 10 (b) 12 (c) 15 (d) 16
5. AND gate output is 1 when (a) any input is 1 (b) all inputs are 1 (c) inputs differ (d) input is 0
6. In a flowchart, a diamond represents (a) start (b) input (c) process (d) decision
7. In programming, == means (a) assign (b) compare equal (c) add (d) comment
8. A network covering one school building is a (a) WAN (b) LAN (c) internet (d) mesh only
9. =AVERAGE(B2:B5) computes (a) total (b) largest (c) mean (d) count
10. A primary key must be (a) a name (b) unique for each record (c) numeric only (d) the first field always

**Answers:** 1. (b). 2. (c). 3. (b) 8 + 2 = 10. 4. (c). 5. (b). 6. (d). 7. (b). 8. (b). 9. (c). 10. (b).

#### Mock Section B — Theory
1. Distinguish RAM and ROM under volatility, contents and purpose.
2. Convert 75 decimal to binary, showing working, and check your answer.
3. Write pseudocode to input 5 numbers and print their sum. (Use a loop.)
4. Explain phishing and give three ways to protect against it.
5. A shop records sales in a spreadsheet: item, quantity, unit price. Write the formula for total value of the item in row 2 (quantity in B2, price in C2), and a function to total all values in D2:D20.

**Model answers:**
1. RAM: volatile, holds programs/data in use, working memory. ROM: non-volatile, holds start-up firmware, permanent instructions.
2. 75 ÷ 2 = 37 r1; 37 ÷ 2 = 18 r1; 18 ÷ 2 = 9 r0; 9 ÷ 2 = 4 r1; 4 ÷ 2 = 2 r0; 2 ÷ 2 = 1 r0; 1 ÷ 2 = 0 r1 → read up: 1001011₂. Check: 64 + 0 + 0 + 8 + 0 + 2 + 1 = 75 ✓.
3. START; total = 0; FOR count = 1 TO 5: INPUT number; total = total + number; ENDFOR; PRINT total; END.
4. Phishing: fraudulent messages/sites imitating trusted organisations to steal credentials/data. Protection: verify sender/URL, never enter credentials from message links, use official channels, enable 2FA, keep software updated (any three).
5. D2: `=B2*C2`; total: `=SUM(D2:D20)`.

#### Revision checklist
- CPU parts; RAM/ROM/cache/storage distinctions and units.
- OS functions; compiler vs interpreter; licensing and piracy.
- Binary/octal/hex conversions with checks; byte = 8 bits; ASCII/Unicode.
- Gate truth tables; Boolean expressions; flowchart symbols; tracing.
- Variables, = vs ==, selection, for/while, error types.
- LAN/WAN, topologies, HTTPS/DNS, phishing, passwords, backups.
- Styles, mail merge, slide rules, honest charts.
- Spreadsheet formulas/functions/references; database keys, queries, validation.

**End of SS1 Second Term Digital Technology source.**')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'digital-technology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'economics', 'Economics', 'business', 4, true, '["Week", "Topic", "Strand"]', '["**Flags:**\n- **Assumption flag:** SS1 First Term is assumed to have covered meaning/scope of Economics, scarcity, choice and opportunity cost, basic economic problems, economic systems, and introductory demand and supply. This term builds the analytical core: equilibrium, elasticity, costs, markets, national income and money. If First Term differed, use each week''s recap line as a diagnostic.\n- **Data flag:** Nigerian examples are illustrative and undated. Do not print current statistics (inflation, unemployment, GDP, exchange rates) from this source; obtain current figures from official releases (e.g. National Bureau of Statistics, Central Bank of Nigeria) at the time of teaching and date them in class.\n- **Diagram flag:** All diagrams are labelled ASCII/Unicode in monospace blocks so they render as text in the portal/PDF. Axes, curves and equilibrium points must be labelled exactly as shown when redrawn on the board; unlabelled diagrams earn no marks in examinations.\n- Topic order and ceilings are an MOA scaffold, not a quotation of an official NERDC document. Re-check against the school''s approved NERDC document and approved textbook before printing.\n- Week 10 is revision and mock practice only; no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Demand, supply and market equilibrium', '["1", "Demand, supply and market equilibrium", "Price Theory"]'::jsonb, '### Week 1 — Demand, supply, equilibrium
- Subtopics: demand/supply schedules and curves, movement vs shift, equilibrium price/quantity, shortage/surplus, changes in equilibrium.', '**TOPIC:** How price is determined where buyers'' and sellers'' plans meet.
*Brief recap:* Demand is quantity buyers are willing and able to buy at each price; supply is quantity sellers are willing and able to sell. Willingness without ability is not effective demand.

#### Laws, schedules and curves
**Law of demand:** other things equal (ceteris paribus), quantity demanded rises as price falls and falls as price rises — demand curve slopes downward. Reasons: substitution effect, income effect, diminishing marginal utility.
**Law of supply:** quantity supplied rises as price rises — supply curve slopes upward, because higher price covers higher costs of expanding output and attracts sellers.
**Movement vs shift:** a change in the good''s own price causes movement **along** the curve (extension/contraction of quantity). A change in any other factor **shifts** the whole curve: demand shifters include income, prices of substitutes/complements, tastes, population, expectations; supply shifters include input costs, technology, taxes/subsidies, weather (agriculture), number of sellers, expectations.

| Price (₦) | Quantity demanded | Quantity supplied |
|---|---|---|
| 10 | 90 | 30 |
| 20 | 60 | 60 |
| 30 | 30 | 90 |

At ₦10, demand 90 > supply 30: **shortage** of 60, price is bid up. At ₦30, supply 90 > demand 30: **surplus** of 60, price falls. **Equilibrium** is where quantity demanded equals quantity supplied: price **₦20**, quantity **60 units**. Algebraically, if Qd = 100 − 2P and Qs = 20 + 2P, equilibrium requires 100 − 2P = 20 + 2P, so 80 = 4P, P = ₦20 and Q = 100 − 40 = **60** ✓ (same result as the table pattern).

```text
MARKET EQUILIBRIUM (schematic, not to scale)
 Price
   ^  D \               / S
   |     \             /
30 |      D           S    surplus at P=30: Qs=90 > Qd=30
   |       \         /
20 |........ \---E---/ ....  E (P=20, Q=60)
   |          /   \
10 |         S     D       shortage at P=10: Qd=90 > Qs=30
   |        /       \
   +--------------------------------> Quantity
           30      60      90
   D slopes down, S slopes up, crossing only at E
```

**Changes in equilibrium:** demand increases (curve shifts right) → equilibrium price and quantity both rise. Supply increases (shifts right) → price falls, quantity rises. Demand and supply both increase → quantity rises, price effect uncertain. Always state price **and** quantity effects, and draw the shift, not a movement.

#### Summary points
- Own-price change = movement along; other factors = shift of the curve.
- Equilibrium: Qd = Qs; below it shortage pushes price up, above it surplus pushes price down.
- State both price and quantity effects of any shift, with a labelled diagram.

#### Practice exercises
1. Qd = 80 − 2P, Qs = 20 + 2P. Find equilibrium price and quantity.
2. Price of a substitute rises. What happens to demand for this good, and to equilibrium price/quantity?
3. At a price above equilibrium, is there shortage or surplus, and what happens to price?
4. Improved technology cuts production cost. Show the effect on supply, price and quantity (describe the diagram).

**Answers:** 1. 80 − 2P = 20 + 2P → 60 = 4P → P = ₦15, Q = 80 − 30 = 50. 2. Demand shifts right; equilibrium price and quantity rise. 3. Surplus; unsold stock forces price down towards equilibrium. 4. Supply shifts right; equilibrium price falls, quantity rises.'),
(2, 'Elasticity of demand and supply', '["2", "Elasticity of demand and supply", "Price Theory"]'::jsonb, '### Week 2 — Elasticity
- Subtopics: price elasticity of demand, income and cross elasticity, elasticity of supply, determinants, revenue implications.', '**TOPIC:** Measuring how strongly quantity responds to price and other changes.
*Brief recap:* Week 1 showed direction of response; elasticity measures its size — essential for pricing and tax decisions.

#### Price elasticity of demand (PED)
PED = percentage change in quantity demanded ÷ percentage change in price. The sign is normally negative (price up, quantity down); compare the absolute value: |PED| > 1 elastic, = 1 unit elastic, < 1 inelastic, = 0 perfectly inelastic, infinite perfectly elastic.
**Worked example (arc/midpoint method, used for sizeable changes):** Price rises from ₦100 to ₦120; quantity demanded falls from 50 to 40. Arc PED = [(40 − 50)/45] ÷ [(120 − 100)/110] = (−0.222) ÷ (0.182) ≈ **−1.22**, elastic. The midpoint method avoids the answer depending on which endpoint is the base. For small changes the simple percentage method (percentages from original values) is acceptable at this level, but state the method used. An inelastic example: price rises 20% and quantity falls only 10% gives PED ≈ **−0.5** — typical of necessities with few substitutes (salt, basic foodstuffs, fuel in the short run).
**Determinants:** availability of substitutes (more substitutes → more elastic), necessity vs luxury, proportion of income spent, time period (longer → more elastic as consumers adjust), definition of the market (a specific brand is more elastic than the product class), habit/addiction.
**Revenue rule:** Total revenue = P × Q. If demand is elastic, a price cut raises total revenue (quantity rises proportionally more); if inelastic, a price rise raises total revenue. Check with the example: ₦100 × 50 = ₦5,000; ₦120 × 40 = ₦4,800 — demand is elastic, so the price rise reduces total revenue, exactly as the rule predicts. (Unit elastic means total revenue is unchanged, e.g. price ₦100 → ₦125 with quantity 50 → 40 keeps revenue at ₦5,000 and gives arc PED = −1.0.)

```text
ELASTIC vs INELASTIC DEMAND
 Price ^  |\
       |  | \   inelastic (steep): quantity responds little
       |  |  \
       |  |\  \
       |  | \___\___ elastic (flat): quantity responds strongly
       +----------------> Quantity
```

#### Other elasticities
**Income elasticity (YED)** = % change in quantity demanded ÷ % change in income. Positive for normal goods; negative for inferior goods (quantity falls as income rises, e.g. some low-quality staples); greater than 1 for luxuries. Example: income rises 20%, quantity demanded rises 10% → YED = +0.5, normal necessity.
**Cross elasticity (XED)** = % change in quantity of good A ÷ % change in price of good B. Positive → substitutes (tea/coffee); negative → complements (cars/petrol, printers/ink).
**Price elasticity of supply (PES)** = % change in quantity supplied ÷ % change in price, normally positive. Determinants: spare capacity, availability of inputs, time period, storability of the product, ease of switching production.

#### Summary points
- PED = %ΔQd ÷ %ΔP; compare absolute value with 1.
- Elastic: price cut raises revenue. Inelastic: price rise raises revenue.
- YED sign separates normal/inferior; XED sign separates substitutes/complements.

#### Practice exercises
1. Price falls 10%, quantity demanded rises 30%. Calculate PED and classify.
2. Price rises from ₦50 to ₦60; quantity falls from 100 to 90. PED? (Percentages from original values.)
3. Income rises 10%, demand for a good falls 5%. YED and classification?
4. Price of petrol rises; demand for cars falls. Sign of cross elasticity and relationship?
5. A seller of an inelastic necessity wants higher revenue. Raise or cut price? Why?

**Answers:** 1. PED = +30/−10 = −3, elastic. 2. Price +20%, quantity −10%, PED = −0.5, inelastic. 3. YED = −0.5, inferior good. 4. Negative; complements. 5. Raise price — quantity falls proportionally less, so P × Q rises.'),
(3, 'Production, costs and revenue', '["3", "Production, costs and revenue", "Production"]'::jsonb, '### Week 3 — Production, costs, revenue
- Subtopics: factors of production, total/average/marginal product, law of diminishing returns, fixed/variable/total/average/marginal cost, revenue concepts.', '**TOPIC:** How firms turn inputs into output, and what it costs.
*Brief recap:* Factors of production: land (rent), labour (wages), capital (interest), entrepreneur (profit). Production is creation of utility.

#### Product concepts and diminishing returns
With one variable factor (labour) added to fixed land/capital: **Total Product (TP)** is total output; **Average Product AP = TP ÷ labour**; **Marginal Product MP = change in TP from one extra worker**.
**Worked table:** Workers 0–5, TP = 0, 10, 24, 36, 44, 48. MP = 10, 14, 12, 8, 4. AP at 3 workers = 36/3 = 12; at 4 workers = 44/4 = 11. MP first rises (specialisation) then falls — the **law of diminishing returns**: as more of a variable factor is added to a fixed factor, marginal product eventually declines, because the fixed factor becomes crowded. It is a short-run law (at least one factor fixed). Returns to scale, by contrast, describe the long run when all factors change.

| Workers | TP | MP | AP |
|---|---|---|---|
| 0 | 0 | — | — |
| 1 | 10 | 10 | 10.0 |
| 2 | 24 | 14 | 12.0 |
| 3 | 36 | 12 | 12.0 |
| 4 | 44 | 8 | 11.0 |
| 5 | 48 | 4 | 9.6 |

#### Costs and revenue
**Fixed cost (FC)** does not vary with output in the short run (rent, insurance). **Variable cost (VC)** varies with output (raw materials, casual wages). **Total cost TC = FC + VC.** **Average cost AC = TC ÷ Q. Marginal cost MC = change in TC from one extra unit.** Average fixed cost falls continuously as output spreads FC; AC is U-shaped; MC cuts AC at AC''s minimum.
**Worked example:** FC = ₦100; VC = 20Q + 5Q² (illustrative). Q = 1: TC = 100 + 20 + 5 = ₦125, AC = ₦125. Q = 2: TC = 100 + 40 + 20 = ₦160, AC = ₦80, MC of 2nd unit = 160 − 125 = ₦35. Q = 4: TC = 100 + 80 + 80 = ₦260, AC = ₦65. Q = 5: TC = 100 + 100 + 125 = ₦325, AC = ₦65; the discrete MC of the 5th unit is TC(5) − TC(4) = ₦65. (From the cost function, continuous MC = 20 + 10Q, so MC at Q = 5 is ₦70, and true AC minimum is at Q ≈ 4.47 where MC = AC ≈ ₦64.72 — the discrete table only approximates the rule that MC cuts AC at its minimum.)
**Revenue:** Total revenue TR = P × Q; Average revenue AR = TR/Q = P; Marginal revenue MR = change in TR from one extra unit. **Profit = TR − TC.** A firm expands output while MR > MC and stops where MR = MC (foundation statement of the profit-maximising rule).

```text
COST CURVES (short run)
 Cost ^        MC
      |       /
      |      / \        AC (U-shaped)
      |     /   \______/
      |    /  AVC  \__
      |   /    \______\___
      |  /  AFC falls continuously
      +----------------------> Output
   MC cuts AC and AVC at their minimum points
```

**Division of labour** splits production into specialised tasks, each worker concentrating on one operation. Advantages: greater skill and speed, time saved switching tasks, machinery can be used for specific operations, training is quicker. Disadvantages: monotony and boredom, loss of craftsmanship, interdependence (one stoppage halts the line), risk of unemployment if a specialised skill becomes obsolete.
**Scale of production:** as a firm grows, **internal economies of scale** (bulk buying, specialised machinery/management, cheaper finance, spreading fixed costs) lower long-run average cost; beyond a point **diseconomies** (management/communication problems, worker alienation) raise it. **External economies** benefit all firms in an industry/area (skilled labour pool, infrastructure, supplier networks). Distinguish: diminishing returns is short-run with a fixed factor; returns/economies of scale are long-run when all factors can change.

#### Summary points
- AP = TP/L; MP = ΔTP/ΔL; diminishing returns is a short-run law.
- TC = FC + VC; AC = TC/Q; MC = ΔTC/ΔQ; MC cuts AC at its minimum.
- TR = P × Q; profit = TR − TC; expand while MR > MC.

#### Practice exercises
1. TP rises from 36 to 44 when workers rise from 3 to 4. MP and AP at 4 workers?
2. FC = ₦500, VC at Q = 10 is ₦1,500. TC and AC?
3. TC is ₦2,000 at Q = 10 and ₦2,150 at Q = 11. MC of the 11th unit?
4. Price ₦200, quantity 30, TC ₦4,500. TR and profit?
5. Why does AFC fall as output rises?

**Answers:** 1. MP = 8; AP = 44/4 = 11. 2. TC = ₦2,000; AC = ₦200. 3. ₦150. 4. TR = ₦6,000; profit = ₦1,500. 5. Fixed cost is spread over more units: AFC = FC/Q falls as Q rises.'),
(4, 'Market structures', '["4", "Market structures", "Production / Markets"]'::jsonb, '### Week 4 — Market structures
- Subtopics: perfect competition, monopoly, monopolistic competition, oligopoly; features, examples, advantages/disadvantages.', '**TOPIC:** How competition (or its absence) shapes price and output.
*Brief recap:* A market is any arrangement bringing buyers and sellers together; structure describes the competitive conditions.

#### The four structures

| Feature | Perfect competition | Monopolistic competition | Oligopoly | Monopoly |
|---|---|---|---|---|
| Number of firms | Very many | Many | Few large | One |
| Product | Homogeneous | Differentiated | Homogeneous or differentiated | Unique, no close substitute |
| Price control | None (price taker) | Some (brand loyalty) | Considerable, interdependent | Price maker |
| Entry | Free | Relatively free | Barriers exist | Blocked |
| Examples (illustrative) | Some agricultural produce markets | Restaurants, hairdressing, clothing brands | Telecoms, cement, banking (few dominant firms) | Public utility in a locality, patented product |

**Perfect competition** is a theoretical benchmark: identical products, perfect information, free entry/exit; each firm accepts the market price (horizontal demand curve for the firm). **Monopoly:** single seller protected by barriers — legal (patent, licence), control of raw material, economies of scale (natural monopoly), heavy capital requirement. Monopolist sets price but is constrained by demand: higher price, lower quantity sold. **Monopolistic competition** competes by differentiation, branding and advertising rather than price alone. **Oligopoly** firms watch each other: price cuts may be matched, so competition often takes non-price forms (advertising, quality, service); collusion to fix prices harms consumers and is restricted by competition law in many jurisdictions.

```text
COMPETITION SPECTRUM
Perfect        Monopolistic      Oligopoly        Monopoly
competition    competition
many firms --> many, differentiated --> few large --> one firm
price taker ------------------------------> price maker
```

#### Price and output determination (foundation)
Every firm expands output while marginal revenue exceeds marginal cost and settles where **MR = MC**. The **perfect competitor** faces a horizontal demand curve at the market price, so price = AR = MR; it chooses quantity where MC = price, earning normal profit in the long run as free entry competes away supernormal profit. The **monopolist** faces the downward-sloping market demand curve (AR), with MR below AR; it produces where MR = MC, then charges the highest price buyers will pay for that quantity from the demand curve — typically a higher price and lower output than under competition, with possible long-run supernormal profit protected by entry barriers.

```text
FIRM EQUILIBRIUM (MR = MC)
 Price/cost
   ^        MC
   |       /    D=AR=MR (perfect competitor, horizontal)
   |------/----------------  market price
   |     /|
   |    / |  output where MC = MR
   +----------------------> Output
   Monopolist: AR slopes down, MR below AR, price read off AR
```

#### Advantages and disadvantages (balanced answers)
Monopoly advantages: economies of scale can lower unit cost, profits can fund research, single network avoids wasteful duplication (natural monopoly). Disadvantages: higher price/lower output than competitive outcome, less choice, weak incentive to innovate or serve well, possible exploitation. Perfect competition advantages: low price, allocative efficiency in theory, consumer sovereignty; disadvantages: little scope for large-scale research, homogeneous products limit variety, may not exist in pure form. Examination answers must give both sides and a judgement tied to the question.

#### Summary points
- Structures differ by number of firms, product type, price control and entry barriers.
- Perfect competitor is a price taker; monopolist is a price maker constrained by demand.
- Oligopolists are interdependent; monopolistic competitors differentiate.

#### Practice exercises
1. Classify: (a) many sellers of identical tomatoes in a large market; (b) one water corporation supplying a town; (c) four dominant telecom firms; (d) many branded restaurants.
2. List three barriers to entry creating monopoly.
3. Why can a monopolist not charge any price it likes and sell the same quantity?
4. Give two non-price competition methods in oligopoly.

**Answers:** 1. (a) Approaching perfect competition. (b) Monopoly (natural). (c) Oligopoly. (d) Monopolistic competition. 2. Patent/licence, control of essential raw material, huge capital/economies of scale (also legal franchise). 3. Demand slopes down: higher price reduces quantity demanded; it chooses a price–quantity combination on the demand curve. 4. Advertising/branding, quality/service improvements, product features, after-sales support.'),
(5, 'Price controls, taxes and subsidies', '["5", "Price controls, taxes and subsidies", "Price Theory / Policy"]'::jsonb, '### Week 5 — Price controls, taxes, subsidies
- Subtopics: maximum/minimum price, indirect tax and subsidy incidence in outline, effects with diagrams.', '**TOPIC:** Government intervention in markets and its side effects.
*Brief recap:* Week 1 equilibrium is the free-market outcome. Intervention deliberately moves price or cost away from it.

#### Maximum and minimum price
A **maximum price** (price ceiling) set **below** equilibrium to protect consumers (e.g. rent control, essential goods in emergencies) creates quantity demanded greater than quantity supplied: **shortage**, queues, rationing, possible black market. Set above equilibrium it has no effect.
A **minimum price** (price floor) set **above** equilibrium to protect producers/incomes (e.g. minimum wage in labour markets, agricultural support prices) creates **surplus**; government may buy/store surplus or restrict output. Set below equilibrium it has no effect.

```text
MAXIMUM PRICE (ceiling below equilibrium; schematic)
 Price
   ^  D \             / S
   |     \           /
Pe |...... \---E---/ ....  equilibrium E
   |        /     \
Pmax|------S-------D-----  ceiling: Qs < Qd
   |      /         \      shortage = Qd - Qs
   +--------------------------> Quantity
          Qs        Qd
```

#### Indirect taxes and subsidies
An **indirect tax** (e.g. excise duty, VAT in outline) raises sellers'' costs: supply shifts up/left, equilibrium price rises and quantity falls. The burden is shared between buyers and sellers depending on elasticities: the more inelastic side bears more of the tax. With inelastic demand (necessities), consumers bear most of the burden — a distributional concern.
A **subsidy** lowers cost: supply shifts down/right, price falls, quantity rises. Government pays per unit; total cost = subsidy per unit × quantity. Subsidies can encourage production/consumption of merit goods (education, healthcare, fertiliser for farmers) but strain public funds and may be poorly targeted.
**Worked reasoning:** Demand Qd = 100 − 2P, supply Qs = 20 + 2P (Week 1, equilibrium P = 20, Q = 60). A tax that shifts supply to Qs = 20 + 2(P − 5) = 10 + 2P (sellers keep P − 5): equilibrium 100 − 2P = 10 + 2P → 90 = 4P → P = ₦22.50, Q = 100 − 45 = 55. Price rises by ₦2.50 (half the ₦5 tax, shared equally here because slopes are equal in magnitude) and quantity falls to 55. The diagram shows supply shifting left, new equilibrium up and to the left.

#### Summary points
- Ceiling below equilibrium → shortage; floor above equilibrium → surplus.
- Indirect tax shifts supply left: price up, quantity down; inelastic side bears more burden.
- Subsidy shifts supply right: price down, quantity up; government bears the cost.

#### Practice exercises
1. Government fixes maximum price above equilibrium. Effect? Why?
2. Minimum wage set above equilibrium wage: effect on labour market quantities?
3. Using Week 1 equations, a subsidy shifts supply to Qs = 40 + 2P. Find new equilibrium.
4. Why do consumers bear most of a tax on an inelastic necessity?

**Answers:** 1. No effect — market already trades below the ceiling. 2. Quantity of labour supplied exceeds quantity demanded: surplus labour/unemployment pressure, unless productivity/demand adjusts. 3. 100 − 2P = 40 + 2P → 60 = 4P → P = ₦15, Q = 70. 4. They cannot easily reduce quantity when price rises, so sellers pass most of the tax into price.'),
(6, 'National income: concepts and measurement', '["6", "National income: concepts and measurement", "Macroeconomics"]'::jsonb, '### Week 6 — National income
- Subtopics: GDP, GNP, NNP, national income, per capita income; output, income and expenditure methods; uses and limitations.', '**TOPIC:** Measuring the value of a country''s production and income.
*Brief recap:* Microeconomics studied individual markets; macroeconomics aggregates the whole economy.

#### Concepts
**Gross Domestic Product (GDP):** total market value of final goods and services produced **within a country''s borders** in a year, whoever owns the factors. **Gross National Product (GNP):** GDP plus net factor income from abroad (income residents earn abroad minus income foreigners earn domestically). **Net National Product (NNP):** GNP minus depreciation (capital consumption). **National income** is NNP at factor cost: NNP at market prices minus indirect taxes plus subsidies. **Per capita income = national income ÷ population** — an average, hiding distribution.
**Worked example (illustrative, ₦ billion):** GDP = 880; net factor income from abroad = −30 (foreigners earn more domestically than residents abroad); depreciation = 40. GNP = 880 − 30 = **850**. NNP at market prices = 850 − 40 = **810**. Assuming net indirect taxes (indirect taxes minus subsidies) are zero in this illustration, national income (NNP at factor cost) is also ₦810 billion. If population is 100 million, per capita income = (810 × 10⁹) ÷ (100 × 10⁶) = **₦8,100** in these illustrative units.

#### Measurement methods
All three should give the same total in principle (production creates income which is spent):
1. **Output/value-added method:** sum value added at each production stage to avoid double counting. Farmer sells wheat ₦40, miller sells flour ₦70 (value added 30), baker sells bread ₦120 (value added 50). GDP contribution = 40 + 30 + 50 = **₦120**, the final value — not 40 + 70 + 120.
2. **Income method:** sum factor incomes: wages + rent + interest + profit (plus adjustments for taxes/subsidies and depreciation depending on the aggregate).
3. **Expenditure method:** GDP = C + I + G + (X − M): household consumption + investment + government spending + net exports. Example: C = 500, I = 150, G = 200, X = 120, M = 90 → GDP = 500 + 150 + 200 + 30 = **880** ✓ (matches the worked example above).

```text
CIRCULAR FLOW (simplified)
   Households ---- factor services ----> Firms
   Households <------ incomes --------- Firms
   Households ---- spending (C) ------> Firms
   Firms ------- goods/services ------> Households
   + Government (G, taxes) + Foreign sector (X - M) + Investment (I)
```

#### Uses and limitations
Uses: measuring economic growth, comparing living standards over time/between countries, planning and policy, assessing sector contributions. Limitations: excludes unpaid work (household labour), informal/unrecorded activity is underestimated, says nothing about income distribution or welfare quality, environmental damage may raise GDP while reducing welfare, price changes require distinguishing nominal from real GDP (adjusted for inflation), and population differences require per capita comparison.

#### Summary points
- GDP within borders; GNP = GDP + net factor income from abroad; NNP = GNP − depreciation.
- Value added avoids double counting; expenditure: GDP = C + I + G + (X − M).
- Per capita income is an average; GDP is not a complete welfare measure.

#### Practice exercises
1. GDP = 1,000, net factor income from abroad = +50, depreciation = 60. Find GNP and NNP.
2. C = 600, I = 200, G = 250, X = 180, M = 230. GDP by expenditure?
3. Cotton ₦30 → cloth ₦80 → shirt ₦150. Total value added?
4. Give three limitations of GDP as a welfare measure.

**Answers:** 1. GNP = 1,050; NNP = 990. 2. 600 + 200 + 250 + (180 − 230) = 1,000. 3. 30 + 50 + 70 = ₦150. 4. Any three: unpaid/informal work excluded, distribution ignored, environmental harm, quality/leisure ignored, nominal vs real confusion.'),
(7, 'Money, banking and inflation', '["7", "Money, banking and inflation", "Macroeconomics"]'::jsonb, '### Week 7 — Money, banking, inflation
- Subtopics: functions and types of money, central and commercial banks, credit creation in outline, inflation causes/effects/control.', '**TOPIC:** What money does, who creates and regulates it, and what happens when its value falls.
*Brief recap:* Barter requires double coincidence of wants; money removes that barrier.

#### Money
**Functions:** medium of exchange, measure/unit of account, store of value, standard of deferred payment. **Qualities of good money:** acceptability, durability, portability, divisibility, uniformity, limited supply, stability of value. **Types/forms:** commodity money, paper/fiat money (value by law and trust), coins, bank deposits, electronic/mobile money. **Liquidity** is ease of converting to cash without loss; cash is most liquid.
Money supply measures (outline): narrow money (cash + demand deposits) and broad money (adding savings/time deposits). Exact definitions vary by central bank and period — teach the principle, confirm current labels before examination.

#### Banking
**Central bank** (in Nigeria, the Central Bank of Nigeria): issues currency, banker to government and to commercial banks, regulates/supervises banks, manages monetary policy (interest rates, reserve requirements, open market operations), manages foreign reserves and exchange-rate policy in outline, lender of last resort.
**Commercial banks:** accept deposits, grant loans/advances, operate payment systems, keep valuables, offer cards/electronic banking, finance trade. **Credit creation (outline):** banks keep a fraction of deposits as reserves and lend the rest; loans return as deposits elsewhere, expanding total deposits. With a 20% reserve ratio, the simple deposit multiplier is 1/0.20 = **5**: an initial ₦100 of new reserves can support up to ₦500 of deposits in the textbook model. Real creation is limited by cash withdrawals, loan demand, regulation and banks'' caution — state the model as an upper-bound illustration.
**Other institutions (outline):** microfinance banks, development banks, insurance companies, pension funds, stock exchange/capital market.

```text
BANKING SYSTEM
        Central Bank (regulates, issues currency, monetary policy)
              |                    |
     Commercial banks        Government accounts
      /          \
 Depositors    Borrowers (loans -> spending -> new deposits)
```

#### Inflation
**Inflation** is a sustained general rise in price level, reducing money''s purchasing power; measured by consumer price index changes. Example: index rises from 120 to 132 in a year → inflation = 12/120 × 100 = **10%**. **Causes:** demand-pull (spending grows faster than output), cost-push (wages/input prices rise), monetary expansion, imported inflation via exchange-rate depreciation, structural bottlenecks. **Effects:** hurts fixed-income earners and savers, distorts planning, may discourage saving, redistributes from lenders to borrowers, can worsen competitiveness. **Control:** monetary policy (raise interest rates, tighten credit), fiscal restraint, increasing production/supply, incomes policy in outline, exchange-rate and trade measures. **Deflation** (sustained price fall) can also harm by delaying spending and raising real debt burdens.

#### Summary points
- Money: exchange, measure, store, deferred payment; liquidity ranks assets.
- Central bank regulates and conducts monetary policy; commercial banks take deposits and lend.
- Inflation = sustained general price rise; causes demand-pull/cost-push; control via monetary/fiscal/supply measures.

#### Practice exercises
1. List four functions of money.
2. Distinguish central bank and commercial bank (three points each).
3. Price index rises from 200 to 230. Inflation rate?
4. Reserve ratio 10%: simple deposit multiplier? Initial reserves ₦50 million support up to how much in deposits (model)?
5. Who gains and who loses from unexpected inflation: lender or borrower?

**Answers:** 1. Medium of exchange, unit of account, store of value, standard of deferred payment. 2. Central: issues currency, regulates banks/monetary policy, banker to government/lender of last resort. Commercial: deposits, loans, payments for public. 3. 30/200 × 100 = 15%. 4. 1/0.10 = 10; up to ₦500 million. 5. Borrower gains (repays in cheaper money); lender/saver loses.'),
(8, 'Population, labour and unemployment', '["8", "Population, labour and unemployment", "Macroeconomics"]'::jsonb, '### Week 8 — Population, labour, unemployment
- Subtopics: population concepts, labour force, types/causes/effects of unemployment, remedies.', '**TOPIC:** People as producers and consumers; work and its absence.
*Brief recap:* Labour is human effort in production, rewarded by wages/salaries. Population size and structure shape both supply of labour and demand for goods.

#### Population concepts
**Population** is the total number of people in an area. **Birth rate** and **death rate** are births/deaths per 1,000 people per year; **natural increase** = birth rate − death rate; net migration adds immigration minus emigration. **Age structure** (dependency ratio: dependents relative to working-age population), **population density** (people per square kilometre), **optimum population** (size giving highest output per head with given resources/technology — a theoretical concept), over/under-population relative to resources. Census counts population; accuracy matters for planning schools, hospitals and representation. Effects of rapid population growth: pressure on jobs, housing, services and land, but also larger labour force and market if education/employment keep pace. Policy discussion must be factual and respectful: family planning education, girls'' education, healthcare and employment creation are standard textbook measures.

#### Labour force and unemployment
**Labour force** = employed + unemployed people willing and able to work (working-age definition varies; confirm the convention taught). **Unemployment** means willing and able to work at prevailing wages but without a job. Unemployment rate = unemployed ÷ labour force × 100. Example: labour force 50 million, unemployed 4 million → rate = **8%**.
**Types:** frictional (between jobs, short-term search), structural (skills/location mismatch as industries change), cyclical/demand-deficient (recession reduces demand for labour), seasonal (agriculture/tourism off-season), disguised/underemployment (working below capacity/qualification, common in informal settings), voluntary vs involuntary distinction.
**Causes:** insufficient job creation relative to labour-force growth, skills mismatch/education quality, rural–urban migration exceeding urban jobs, recession, technology displacing some tasks, minimum-wage or regulatory effects debated in theory, lack of capital/infrastructure. **Effects:** lost output and income, poverty, skill decay, social unrest, fiscal strain. **Remedies:** investment and infrastructure, education/vocational training aligned to employers, support for small businesses/agriculture value chains, public works in downturns, labour-market information, diversification beyond one sector.

```text
LABOUR FORCE
Population
  |-- below/above working age, students, retired, unable to work
  +-- Labour force
        |-- Employed
        +-- Unemployed (willing + able, no job)
   Unemployment rate = Unemployed / Labour force x 100
```

#### Summary points
- Natural increase = birth rate − death rate; migration also changes population.
- Unemployment rate uses labour force, not total population, as denominator.
- Match remedy to type: training for structural, demand/investment for cyclical.

#### Practice exercises
1. Birth rate 35 per 1,000, death rate 12 per 1,000. Natural increase rate?
2. Labour force 60 million, employed 54 million. Unemployed and rate?
3. Classify: (a) graduate searching two months after NYSC-type service; (b) farm worker idle in dry season; (c) factory closures in recession; (d) typist skills no longer demanded.
4. Give three effects and three remedies for unemployment.

**Answers:** 1. 23 per 1,000 (2.3% per year). 2. 6 million; 10%. 3. (a) Frictional. (b) Seasonal. (c) Cyclical. (d) Structural. 4. Effects: lost output/income, poverty, skill decay/unrest. Remedies: investment/infrastructure, relevant training, SME/agriculture support (or public works, diversification).'),
(9, 'Sectors of the Nigerian economy and international trade basics', '["9", "Sectors of the Nigerian economy and international trade basics", "Nigerian Economy"]'::jsonb, '### Week 9 — Nigerian economy and trade
- Subtopics: primary/secondary/tertiary sectors, agriculture, industry, services; international trade, comparative advantage, balance of trade/payments in outline.', '**TOPIC:** Where output and jobs come from, and why countries trade.
*Brief recap:* Week 6 measured total output; this week divides it by sector and opens the economy to the world.

#### Sectors
**Primary sector:** extraction/production from nature — agriculture, fishing, forestry, mining, crude oil extraction. **Secondary sector:** manufacturing, construction, processing, utilities. **Tertiary sector:** services — trade, transport, banking, education, health, telecommunications, hospitality. Development typically shifts employment/output shares from primary towards secondary and tertiary, though paths differ.
**Agriculture:** food supply, employment, raw materials for industry, export earnings, rural livelihoods. Problems (textbook outline): low mechanisation, poor storage/transport, limited credit, land tenure issues, climate/pests, price instability. Improvements: irrigation, improved seeds/extension services, credit, storage and processing, rural infrastructure, cooperative marketing.
**Industry/manufacturing:** adds value, creates jobs, substitutes imports, earns exports. Problems: power supply, finance cost, infrastructure, skills, competition from imports, policy inconsistency. **Services** grow with income, urbanisation and technology; digital services create new occupations but need connectivity and skills. **Oil/minerals** can earn large foreign exchange while employing relatively few directly — dependence risks revenue volatility when prices fall, strengthening the case for diversification. Teach current shares only from dated official data (see data flag); this source deliberately gives no current percentages.

```text
SECTORS OF THE ECONOMY
Primary    : agriculture, fishing, mining, oil extraction
Secondary  : manufacturing, construction, processing
Tertiary   : trade, transport, banking, education, telecoms
Each stage adds value; sum of value added = final value of output
```

#### International trade
Countries trade because of differences in resources, climate, skills, technology and costs, and to obtain goods they cannot produce efficiently. **Absolute advantage:** producing more with the same resources. **Comparative advantage:** producing at lower opportunity cost — the basis for mutually beneficial specialisation even if one country is better at everything.
**Worked example:** With the same resources, Country A produces 100 units of cloth or 50 of cocoa; Country B produces 60 cloth or 60 cocoa. Opportunity cost of cloth: A gives up 50/100 = 0.5 cocoa per cloth; B gives up 60/60 = 1 cocoa per cloth. A has comparative advantage in cloth. Opportunity cost of cocoa: A gives up 2 cloth per cocoa; B gives up 1 cloth per cocoa. B has comparative advantage in cocoa. Specialising accordingly and trading can raise total output/consumption for both.
**Balance of trade** = value of visible exports − visible imports (goods). **Balance of payments** records all transactions with the rest of the world (goods, services, income, transfers, capital/financial flows) in outline. **Terms of trade** = index of export prices ÷ index of import prices × 100. Tariffs protect infant industries/jobs and raise government revenue; quotas restrict quantity directly and create quota rents for licence holders (revenue only if licences are auctioned); both raise prices and can invite retaliation; free-trade arguments stress efficiency, choice and lower prices. Balanced answers weigh both.

#### Summary points
- Primary extracts, secondary manufactures/processes, tertiary provides services.
- Comparative advantage uses opportunity cost, not absolute output.
- Balance of trade covers goods; balance of payments covers all external transactions.

#### Practice exercises
1. Classify: cocoa farming, cement factory, bank, fishing, software support service.
2. A produces 80 rice or 40 maize; B produces 30 rice or 30 maize (same resources). Comparative advantage in each?
3. Exports of goods ₦900bn, imports of goods ₦1,100bn. Balance of trade?
4. Give two arguments for and two against tariffs.

**Answers:** 1. Primary; secondary; tertiary; primary; tertiary. 2. Rice opportunity cost: A = 40/80 = 0.5 maize, B = 30/30 = 1 maize → A in rice. Maize: A = 2 rice, B = 1 rice → B in maize. 3. 900 − 1,100 = −₦200bn, a deficit of ₦200bn. 4. For: protect infant industry/jobs, revenue, reduce import dependence. Against: higher consumer prices, inefficiency sheltered, retaliation, smuggling incentives.'),
(10, 'Revision and mock practice (original, WAEC/NECO style)', '["10", "Revision and mock practice (original, WAEC/NECO style)", "All strands"]'::jsonb, '### Week 10 — Revision and mock
- Subtopics: objective and theory practice with diagrams, answers, examination technique.', '**TOPIC:** Integrating the term under examination conditions.
*Brief recap:* Equilibrium, elasticity, costs, market structures, intervention, national income, money/banking/inflation, population/labour, sectors/trade.

#### Examination technique
Objective items: watch ceteris paribus, movement vs shift, and sign conventions in elasticity. Theory: define terms first, draw labelled diagrams where the question implies them (axes, curves, equilibrium, arrows for shifts), give Nigerian-context examples without inventing statistics, and structure advantages/disadvantages in balanced paragraphs ending with a judgement. In calculations, show formula, substitution, result and units. Distinguish clearly: demand vs quantity demanded, GDP vs GNP, balance of trade vs balance of payments, unemployment rate denominator.

#### Mock Section A — Objective
1. At equilibrium price, quantity demanded is (a) greater than supplied (b) equal to supplied (c) zero (d) less than supplied
2. A rise in consumers'' income shifts demand for a normal good (a) left (b) right (c) along the curve only (d) to zero
3. PED = −0.4 means demand is (a) elastic (b) unit elastic (c) inelastic (d) perfectly elastic
4. MC cuts AC at AC''s (a) maximum (b) minimum (c) start (d) never
5. One seller with blocked entry is (a) oligopoly (b) monopoly (c) perfect competition (d) monopolistic competition
6. Maximum price below equilibrium causes (a) surplus (b) shortage (c) no effect (d) higher supply
7. GNP equals GDP plus (a) depreciation (b) net factor income from abroad (c) imports (d) population
8. Which is a central bank function? (a) accepting public savings deposits (b) issuing currency (c) selling goods (d) setting shop prices
9. Unemployment rate denominator is (a) total population (b) labour force (c) employed only (d) working-age children
10. Comparative advantage is based on (a) absolute output (b) opportunity cost (c) population size (d) currency value

**Answers:** 1. (b). 2. (b). 3. (c). 4. (b). 5. (b). 6. (b). 7. (b). 8. (b). 9. (b). 10. (b).

#### Mock Section B — Theory
1. Qd = 120 − 3P, Qs = 30 + 2P. Find equilibrium price and quantity. If price is fixed at ₦10, calculate shortage/surplus.
2. With a labelled diagram, explain the effect of an indirect tax on price and quantity, and why burden depends on elasticity.
3. C = 800, I = 250, G = 300, X = 200, M = 350 (₦bn). Calculate GDP by expenditure. Define GNP and NNP.
4. Explain four causes of unemployment and suggest a remedy for each.

**Model answers:**
1. 120 − 3P = 30 + 2P → 90 = 5P → P = ₦18, Q = 120 − 54 = 66. At P = ₦10: Qd = 90, Qs = 50, shortage = 40 units.
2. Tax raises cost, supply shifts left/up; new equilibrium has higher price, lower quantity. Diagram: D downward, S upward, S shifting left, E to E′ up-left, axes labelled. Burden: inelastic side cannot adjust quantity much, so bears more; elastic side escapes by reducing quantity.
3. GDP = 800 + 250 + 300 + (200 − 350) = ₦1,200bn. GNP = GDP + net factor income from abroad. NNP = GNP − depreciation.
4. Example pairs: skills mismatch → relevant vocational training; recession/low demand → investment/public works and demand support; rural–urban migration outpacing urban jobs → rural infrastructure/agro-processing jobs; seasonal agriculture → irrigation, storage and off-season activities. (Accept other matched cause–remedy pairs.)

#### Revision checklist
- Movement vs shift; shortage/surplus; equilibrium algebra and diagram.
- PED/YED/XED/PES formulas, signs, revenue rule.
- TP/AP/MP, diminishing returns; FC/VC/TC/AC/MC; TR/AR/MR; profit.
- Four market structures by firms, product, price control, entry.
- Ceiling/floor effects; tax/subsidy shifts and burden.
- GDP/GNP/NNP/per capita; value added; C + I + G + (X − M); limitations.
- Money functions; central vs commercial banks; inflation causes/effects/control.
- Population rates; labour force; unemployment types, rate, remedies.
- Sectors; comparative advantage by opportunity cost; trade balances.

**End of SS1 Second Term Economics source.**')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'economics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'citizenship-heritage-studies', 'Citizenship and Heritage Studies', 'social', 5, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live official NERDC revised curriculum document in this run. The sequence follows the published revised-curriculum focal competences and commonly published SS1 Second Term schemes (Citizenship by Law, Rule of Law, Democratic Values, National Unity and Integration, Ethnic and Religious Heritage, Leadership and Followership, Corruption). Re-check against the official NERDC document and the school''s approved scheme/textbook before printing.\n> 2. Constitutional references are to the Constitution of the Federal Republic of Nigeria 1999 (as amended), Chapter III (sections 25–32, citizenship) and Chapter IV (sections 33–46, fundamental rights). Verify section numbers and any amendment in the current official text before printing; do not teach from memory of an older constitution.\n> 3. Whether and how this subject is examined by WAEC/NECO in a given year, and the paper pattern, must be confirmed with the examination bodies and the school. Practice here is WAEC-style (objective + structured essay), not a claim about a specific year''s paper.\n> 4. Ethnic, religious and traditional-institution content must be taught factually and respectfully. Examples are illustrative, not exhaustive; do not rank cultures or religions, and do not present one community''s practice as the Nigerian norm.\n> 5. Current-affairs examples (office holders, election dates, agency heads) change. Verify before teaching; the notes deliberately use offices and institutions, not named current office holders.\n> 6. Current national anthem is \"Nigeria, We Hail Thee\" (re-adopted 29 May 2024); older texts quoting \"Arise, O Compatriots\" are outdated. The 1999 Constitution has no foundling citizenship provision, and printed copies differ on the section 28(2) renunciation period — verify the official print. Published NERDC SS1 second-term mappings may place interpersonal-relations/social-harmony and law-and-order topics differently and may not slot Indigenous Governance/Elections as here; confirm the official allocation and record Weeks 6 and 8 as MOA adaptation if needed, checking interpersonal-relations coverage is not lost.\n> 7. Confirm the school''s position on community-service projects, voter-education activities and any visit to a traditional institution, including parental consent and safeguarding."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Citizenship by Law', '["1", "Citizenship by Law", "Explain constitutional routes to, and loss of, Nigerian citizenship", "Constitution extract reading", "Constitution, chart"]'::jsonb, '- **Week 1 — Citizenship by Law:** Chapter III; birth, registration, naturalisation; dual citizenship; renunciation/deprivation; rights vs privileges recap in one line only.', 'TOPIC: Legal provisions for Nigerian citizenship

Meaning: First Term defined citizenship and its origins in general terms. Citizenship by law is the legal membership of a person in a state, with the rights and duties the constitution and laws attach to it. In Nigeria the main provisions are in Chapter III of the 1999 Constitution (as amended), sections 25–32. A citizen is not merely a resident: a foreign resident may live and work in Nigeria lawfully without being a Nigerian citizen, and a Nigerian citizen living abroad remains a citizen unless citizenship is lawfully lost.

Routes to Nigerian citizenship:
1. By birth (section 25, in outline): (a) a person born in Nigeria before 1 October 1960 whose parent or grandparent belongs or belonged to a community indigenous to Nigeria (with the proviso in the text where neither parent nor grandparent was born in Nigeria); (b) a person born in Nigeria after independence whose parent or grandparent is a citizen of Nigeria; (c) a person born outside Nigeria either of whose parents is a citizen of Nigeria — note: parent only, no grandparent limb in (c). The 1999 Constitution makes no foundling provision for a child of unknown parents found in Nigeria, whatever older textbooks say. Teach the exact wording from the official text — small words decide examination answers.
2. By registration (section 26, in outline): (a) any woman who is or has been married to a citizen of Nigeria; (b) every person of full age and capacity born outside Nigeria any of whose grandparents is a citizen of Nigeria — grandparent only, since a citizen''s child born abroad is already a citizen by birth under section 25(1)(c). Conditions include good character, being domiciled in Nigeria, and oath of allegiance where required.
3. By naturalisation (section 27, in outline): a person of full age and capacity who is not otherwise entitled may apply after long lawful residence (section 27(2)(g): 15 years continuous residence immediately before application, or 12 months continuous plus an aggregate of 15 years during the preceding 20 years — verify in the official text), good character, being domiciled in Nigeria, ability to contribute, and oath of allegiance. The President''s approval and a certificate are involved.
4. Honorary citizenship, sometimes mentioned in textbooks, is an honour, not a fourth constitutional route to full citizenship rights. Do not list it beside birth, registration and naturalisation without that qualification.

```
                 NIGERIAN CITIZENSHIP (1999 Constitution, Ch. III)
                                  |
        +-------------------------+-------------------------+
        |                         |                         |
     BY BIRTH               BY REGISTRATION           BY NATURALISATION
     (s.25)                      (s.26)                    (s.27)
  born in/outside          application by            long residence +
  Nigeria in the           eligible persons          good character +
  terms of s.25            (e.g. spouse of           oath + certificate
                            a citizen)
```

Dual citizenship, loss and deprivation:
1. Dual citizenship (section 28): a citizen by birth may also hold another citizenship. A person who is not a citizen by birth forfeits Nigerian citizenship forthwith if he acquires or retains the citizenship of a country of which he is not a citizen by birth (28(1)); registration/naturalisation of a person who is a citizen of another country (but not by birth there) is conditional on effective renunciation within the period stated in the section (28(2) — printed copies differ on the period, five or twelve months; verify the official print).
2. Renunciation (section 29, in outline): a citizen of full age may renounce Nigerian citizenship by a formal declaration registered as the constitution provides; the President may withhold registration where the declaration is made during a war in which Nigeria is physically involved, or where the President considers it otherwise contrary to public policy (section 29(3)). Full age here means 18, and a married woman is deemed of full age (29(4)).
3. Deprivation (section 30, in outline): a naturalised citizen may be deprived if sentenced to imprisonment for not less than three years within seven years after naturalisation (30(1)); any non-birth citizen (registration or naturalisation) may be deprived for disloyalty by act or speech, or unlawful trading/communication with the enemy during war (30(2)). There is no fraud ground in section 30. Citizenship by birth is protected from deprivation in this way.
4. Evidence and documents: birth certificate, passport, national identity enrolment and voter registration are evidence or records; they do not by themselves create citizenship where the constitutional route is absent. This distinction matters in WAEC answers.

Rights, duties and the citizen (applied, not repeated):
1. Citizenship carries Chapter IV fundamental rights (life, dignity, liberty, fair hearing, privacy, thought/conscience/religion, expression, assembly/association, movement, freedom from discrimination, property — sections 33–46 in outline) and duties: obey the law, pay tax, defend the country when lawfully called, respect national symbols, vote responsibly, protect public property and the environment.
2. Some rights are qualified by law for public order, public morality or the rights of others; a right is not a licence to harm others. Courts decide disputes.
3. Statelessness — belonging to no state — leaves a person without a state''s protection; birth registration helps prevent it. This is why documenting every child''s birth is a citizenship issue, not mere paperwork.

Summary: Nigerian citizenship is acquired by birth, registration or naturalisation under Chapter III of the 1999 Constitution; dual citizenship and loss/deprivation are governed by the exact constitutional text. Documents evidence citizenship; they do not replace the legal route. Rights and duties go together.

Practice:
1. State the three constitutional routes to Nigerian citizenship with their section numbers.
2. Distinguish a citizen from a lawful resident, with one example each.
3. Why is honorary citizenship not a fourth route to full citizenship?
4. A child is born in Nigeria to two foreign parents who are lawful residents, with no Nigerian parent or grandparent. Is the child automatically a Nigerian citizen by birth under section 25? Explain carefully.
5. State two duties that accompany citizenship rights.

Answers:
1. Birth (s.25), registration (s.26), naturalisation (s.27).
2. Citizen: legal member of the state (e.g. Nigerian by birth living abroad). Resident: lawfully living/working in Nigeria without Nigerian citizenship (e.g. a foreign teacher on a work permit).
3. It is an honour/recognition; it does not by itself confer the full constitutional rights and status of citizenship.
4. No — not on those facts alone. For a post-independence birth in Nigeria, section 25(1)(b) requires a parent or grandparent who is a citizen of Nigeria; the indigenous-community limb is section 25(1)(a) for pre-independence births, and there is no foundling provision. Birth on Nigerian soil by itself is not enough. Verify exact wording in the official text.
5. Any two: obey laws, pay tax, vote responsibly, respect symbols, protect public property/environment, lawful national service/defence.'),
(2, 'Rule of Law', '["2", "Rule of Law", "Explain Dicey''s principles, safeguards and limits in Nigeria", "Case/scenario discussion", "Chart, scenario cards"]'::jsonb, '- **Week 2 — Rule of Law:** Meaning, Dicey, supremacy of law, equality, due process, judiciary, obstacles (immunity, military rule in history, disobedience of court orders).', 'TOPIC: Meaning, principles, safeguards and obstacles

Meaning: Rule of law means government and governed alike are subject to known, general laws applied by independent courts — power is exercised under law, not by personal whim. It is the opposite of rule by decree, rule by a strongman, or "might is right". A. V. Dicey, the British jurist whose formulation Nigerian textbooks commonly teach, gave three principles.

Dicey''s three principles:
1. Supremacy/absoluteness of regular law: no one is punished except for a distinct breach of law established before the ordinary courts; arbitrary power is excluded.
2. Equality before the law: every person, high or low, official or private citizen, is subject to the same law and the same courts. A minister who steals and a trader who steals face the same criminal law, though procedure and immunity rules may affect timing (see obstacles).
3. Predominance of legal spirit / rights from judicial decisions: rights are protected in practice because courts enforce them; a written list without independent courts is weak. In Nigeria this sits beside Chapter IV''s written rights — the constitution declares them, courts enforce them.

```
        RULE OF LAW
   +----------------+----------------+----------------+
   |                |                |                |
 Supremacy of    Equality        Independent courts
 regular law     before law      enforce rights
   |                |                |
 no arbitrary    official and    fair hearing,
 punishment      citizen alike   remedies, appeal
```

Safeguards in Nigeria:
1. Written supreme constitution: section 1 makes the constitution supreme; any law inconsistent with it is void to the extent of the inconsistency. Government action must trace authority to the constitution or a valid law.
2. Independent judiciary and fair hearing (section 36 in outline): courts interpret laws, review government action, protect fundamental rights, and give remedies such as declarations, injunctions and damages.
3. Separation of powers: legislature makes laws, executive implements, judiciary interprets; each checks the others (developed in Week 8).
4. Known, prospective, general laws: laws should be published, clear and not retroactively criminalise past conduct; secret or targeted "laws" offend rule-of-law values.
5. Legal aid, free press and civil society help citizens actually reach the courts; rights that only the rich can enforce are unequal in practice.

Obstacles and limits (teach honestly, without party politics):
1. Disobedience of court orders by officials or citizens undermines supremacy of law even where courts are independent on paper.
2. Immunity provisions (section 308) shield the President, Vice-President, Governor and Deputy Governor (308(3)) from civil and criminal proceedings while in office, subject to the exceptions in 308(2); this is a constitutional exception, debated by citizens, and does not make the office holder above the law for all time — proceedings may follow after office, within the law.
3. Military rule in Nigeria''s history suspended or modified constitutions and governed by decree; it is the standard Nigerian example of rule-of-law interruption. Dates and regimes belong to History/Government detail; here the lesson is institutional.
4. Corruption, delay in courts, cost of litigation, illiteracy and fear can deny access to justice. Rule of law is therefore a practice to build, not a slogan.
5. Emergency powers and qualified rights: even in emergencies, action should rest on law and remain reviewable; "security" does not automatically erase due process.

Summary: Rule of law subjects everyone, including government, to known laws enforced by independent courts. Dicey''s principles are supremacy of regular law, equality before the law, and court-enforced rights. Nigeria safeguards it through constitutional supremacy, Chapter IV rights and separation of powers; disobedience of orders, immunity debates, past military rule and access-to-justice problems are obstacles.

Practice:
1. Define rule of law in two sentences.
2. State Dicey''s three principles.
3. Give two Nigerian safeguards of rule of law with constitutional anchors.
4. Explain why immunity while in office is not the same as being permanently above the law.
5. A governor orders a market demolished without notice, hearing or court process, saying "I am the law." Identify three rule-of-law breaches.

Answers:
1. Government and citizens are governed by known general laws, not personal discretion; breaches are decided by independent courts.
2. Supremacy of regular law; equality before the law; rights enforced by courts/legal spirit.
3. E.g. constitutional supremacy (s.1); fair hearing/independent courts (s.36 and judiciary provisions); separation of powers. Any two explained.
4. It is a temporary constitutional shield during office for specified holders; it does not erase liability for all time or authorise unlawful acts.
5. Arbitrary power/no legal authority shown; no fair hearing/due process; unequal treatment and denial of court remedy/property rights. Any three.'),
(3, 'Democratic Values', '["3", "Democratic Values", "Distinguish democracy''s values, pillars and threats", "Debate; pillar matching", "Chart"]'::jsonb, '- **Week 3 — Democratic Values:** Freedom, participation, tolerance, accountability, majority rule/minority rights; pillars; democracy vs authoritarian rule.', 'TOPIC: Democracy, its values, pillars and threats

Meaning: Democracy is government by the people, exercised directly or through freely elected representatives, under a constitution that protects rights and limits power. Abraham Lincoln''s phrase — government of the people, by the people, for the people — is a useful memory aid, not a complete definition: a crowd voting to oppress a minority without rights or law is majoritarian, but not fully democratic.

Core democratic values:
1. Freedom: expression, association, religion, movement and political choice, qualified by others'' rights and public order.
2. Participation: voting, standing for office, community service, public consultation, peaceful advocacy. Citizenship is active, not only electoral.
3. Tolerance and pluralism: different ethnic, religious and political views coexist lawfully; opponents are competitors, not enemies to destroy.
4. Accountability and transparency: leaders explain decisions, publish budgets/accounts, accept audit, court review and electoral judgement.
5. Equality and inclusion: equal citizenship regardless of ethnicity, religion, sex or disability; deliberate inclusion where history or custom has excluded groups (for example women and persons with disabilities in public life).
6. Rule of law and constitutionalism (Week 2): majority rule operates inside constitutional limits; minority rights are protected.
7. Peaceful change: power changes by ballot and lawful process, not violence; losers accept verified results or challenge them in court, not by force.

Pillars/institutions that carry the values:
```
   DEMOCRACY
      |
  +---+-------+----------+-----------+------------+
  |           |          |           |            |
 Free &     Independent  Rule of   Free media   Civil society
 fair       judiciary    law &     & access to  & political
 elections               rights    information  parties
```
1. Free, fair, periodic elections with universal adult suffrage and secret ballot.
2. Independent judiciary, electoral body and audit institutions.
3. Political parties that organise choice and opposition; a loyal opposition is part of democracy, not treason.
4. Free media and access to information, with responsibility against incitement and falsehood.
5. Civil society — unions, professional bodies, faith and community associations, NGOs — that monitor power between elections.

Threats and false democracy:
1. Vote buying, rigging, violence, suppression and manipulated registers attack participation and equality.
2. Executive dominance over legislature/judiciary, disobeyed court orders and weakened audit attack accountability.
3. Ethnic/religious incitement, hate speech and intolerance attack pluralism.
4. Corruption converts public office into private gain (Week 9).
5. Apathy: citizens who never register, vote, attend consultations or follow budgets leave democracy to a few. Digital citizenship belongs here too: verify before sharing, do not spread incitement, respect privacy, and use online tools for lawful participation.

Summary: Democracy joins popular choice to constitutional rights, rule of law and accountable institutions. Its values are freedom, participation, tolerance, accountability, equality, constitutionalism and peaceful change. Elections alone do not make a democracy if courts, media, opposition and rights are suppressed.

Practice:
1. Define democracy beyond "majority rule".
2. State four democratic values and explain one with a Nigerian school/community example.
3. Why is an opposition party necessary in a democracy?
4. List three threats to democracy and the value each attacks.
5. State two rules of democratic digital citizenship.

Answers:
1. Government by the people through free choice, under a constitution protecting rights, rule of law and accountable institutions, with peaceful change.
2. Any four from the notes; example must show the value in action.
3. It offers alternative policies/leaders, scrutinises government, and makes peaceful change possible.
4. E.g. rigging—participation/equality; court-order disobedience—rule of law; incitement—tolerance/pluralism. Any three matched.
5. E.g. verify information before sharing; no incitement/hate speech; respect privacy; lawful online participation. Any two.'),
(4, 'National Unity and Integration', '["4", "National Unity and Integration", "Explain unity, integration policies and obstacles", "Policy timeline work", "Timeline chart"]'::jsonb, '- **Week 4 — Unity/Integration:** Meaning, federal character, NYSC, unity schools, language policy outline, obstacles (ethnic/religious tension, inequality).', 'TOPIC: Meaning, policies, benefits and obstacles

Meaning: National unity is the shared commitment of Nigeria''s peoples to one country and common citizenship despite diversity. National integration is the process and policies that bring different groups into shared institutions, opportunities and loyalty — unity is the goal and feeling; integration is the building work. Nigeria''s motto, "Unity and Faith, Peace and Progress", the National Pledge ("to defend her unity and uphold her honour and glory") and the current national anthem "Nigeria, We Hail Thee" (re-adopted 29 May 2024; "Though tribe and tongue may differ, in brotherhood we stand") express the aspiration. Note: "one nation bound in freedom, peace and unity" is from the former anthem "Arise, O Compatriots" (1978–2024), not the Pledge — older textbooks are outdated here. institutions must make it real.

Why unity matters:
1. Peace and security: integrated citizens settle disputes by law and politics, not communal violence.
2. Development: a large united market, shared infrastructure and pooled skills serve all regions better than fragmentation.
3. Equal citizenship: a Nigerian should be able to live, work, study and seek office lawfully anywhere in Nigeria without being treated as a stranger in their own country. The indigene/settler distinction in practice is therefore a unity problem to discuss honestly.
4. International strength: one Nigeria negotiates and defends itself better than divided fragments.

Integration policies and institutions (outline):
1. Federal system and federal character principle (section 14(3) in outline): federal appointments and resources should reflect Nigeria''s diversity so no section dominates; the Federal Character Commission monitors compliance in outline.
2. National Youth Service Corps (NYSC): graduates serve outside their home area, learning other cultures and contributing nationally. Its unity purpose is as important as its service purpose.
3. Federal Government Colleges (unity schools) and federal universities/polytechnics: deliberate mixing of learners from different states.
4. National symbols, anthem and pledge (First Term): shared identity above ethnic identity, without erasing cultures.
5. Common institutions: national elections, armed forces, federal civil service, national sports teams, and a shared official language (English) alongside indigenous languages.
6. State creation, revenue allocation and local government: intended in part to bring government closer and balance sections; teach purposes and debates, not party claims.

```
  DIVERSITY (ethnic, religious, linguistic, regional)
                    |
        INTEGRATION POLICIES
   federal character | NYSC | unity schools
   shared symbols    | common institutions
                    |
        UNITY: one citizenship, equal opportunity,
               disputes settled by law and politics
```

Obstacles and citizen responses:
1. Ethnic/religious prejudice, hate speech and communal violence; response: tolerance, law enforcement, interfaith/community dialogue.
2. Unequal development and perceived marginalisation; response: transparent allocation, federal character in practice, targeted development.
3. Corruption and elite manipulation of identity for votes or contracts; response: accountability (Weeks 8–9), issue-based voting.
4. Indigene/settler discrimination in jobs, admissions and land; response: constitutional equal citizenship, court protection, policy reform debate.
5. Insecurity and displacement; response: lawful security, humanitarian support, reintegration.

Summary: Unity is shared commitment to one Nigeria; integration is the policies — federal character, NYSC, unity schools, shared symbols and institutions — that build it. Obstacles include prejudice, inequality, corruption, indigene/settler discrimination and insecurity. Equal citizenship anywhere in Nigeria is the test.

Practice:
1. Distinguish national unity from national integration.
2. Explain two integration policies and how each builds unity.
3. State the purpose of the federal character principle.
4. Give three obstacles to unity with a citizen/institution response to each.
5. Why is indigene/settler discrimination a citizenship problem, not only a local custom?

Answers:
1. Unity: shared commitment/identity. Integration: processes/policies bringing groups into shared institutions and opportunities.
2. E.g. NYSC—cross-cultural service; unity schools—mixed learning; federal character—balanced appointments. Any two explained.
3. To ensure federal appointments/resources reflect diversity and prevent domination by a section/group.
4. Any three matched pairs from the notes.
5. It denies equal Nigerian citizenship and lawful opportunity based on ancestry/origin, contrary to constitutional equality and national unity.'),
(5, 'Ethnic and Religious Heritage', '["5", "Ethnic and Religious Heritage", "Describe diversity respectfully; explain plurality", "Heritage mapping", "Map, chart"]'::jsonb, '- **Week 5 — Ethnic/Religious Heritage:** Major groups and locations in outline, languages, festivals, dress, food, beliefs; plurality and respect; heritage preservation link.', 'TOPIC: Diversity, plurality and respect

Meaning: Heritage is what a people inherit and pass on — language, dress, food, music, festivals, architecture, crafts, beliefs, values and institutions. Nigeria is one of the world''s most diverse countries, with hundreds of ethnic groups and languages. Ethnic heritage concerns peoples and cultures; religious heritage concerns faith traditions and their institutions, festivals, ethics and art. Plurality means many groups coexist in one state; respect for plurality is a citizenship duty, not optional politeness.

Major groups in outline (illustrative, not a ranking):
1. Hausa and Fulani — distinct peoples, often written Hausa-Fulani — predominantly in the north-west and north-central, with Fulani communities across the north-east and beyond: Hausa language widely spoken across the north; emirate institutions; Islam predominant, with Christian and traditional minorities. Teach "predominant", never "all".
2. Yoruba, predominantly in the south-west: Yoruba language with rich oral literature (oriki, owe — proverbs); oba-in-council institutions; Islam, Christianity and traditional religion all present.
3. Igbo, predominantly in the south-east: Igbo language; village assemblies, age grades and titled societies in traditional governance; Christianity predominant, with traditional and Muslim minorities.
4. Other peoples who must not be treated as footnotes: Ijaw, Itsekiri, Urhobo, Edo, Efik, Ibibio, Tiv, Idoma, Igala, Ebira, Nupe, Kanuri, Gwari/Gbagyi, Berom, Jukun and hundreds more. A WAEC answer that mentions only three groups as if Nigeria had only three is incomplete.
5. Location statements are generalisations: every major city — Lagos, Abuja, Kano, Port Harcourt, Ibadan, Enugu, Kaduna — contains Nigerians of many origins. Migration is Nigerian heritage too.

Religious heritage:
1. Islam: centuries-old presence, especially through trans-Saharan trade and scholarship in the north and later the south-west; mosques, Qur''anic schools, Ramadan and Eid festivals, Islamic art and calligraphy, ethics of charity and brotherhood.
2. Christianity: spread especially from the nineteenth century through missions and Nigerian evangelists; churches, schools and hospitals, Christmas and Easter, hymnody and gospel music, ethics of love and service.
3. African traditional religions: diverse indigenous beliefs and practices, often centred on a supreme God, divinities/spirits, ancestors, festivals, shrines and moral codes. Teach factually; do not mock, and do not force learners to participate in any rite.
4. Constitutional position: section 10 bars the Federation or a State from adopting any religion as State Religion (the word "secular" is contested in Nigerian debate, so teach section 10 itself), while section 38 protects freedom of thought, conscience and religion. Government must neither impose a faith nor suppress lawful worship.
5. Shared values across traditions — honesty, hospitality, respect for elders, charity, family responsibility, dignity of work — are a unity resource. Differences in doctrine remain real; citizenship requires peaceful coexistence, not pretending differences do not exist.

Heritage in daily life and preservation:
1. Language: mother tongues carry proverbs, praise poetry and worldview; losing a language loses heritage. School language policy and home use both matter.
2. Dress, food, music and festivals (for example Durbar, Eyo, Osun-Osogbo, Argungu fishing festival, New Yam festivals, Calabar Carnival in its modern form): teach names, places and purposes accurately, and distinguish ancient rite, cultural festival and modern carnival.
3. Architecture and sites: Nok terracottas, Benin bronzes and walls, Kano city walls, Osun sacred grove, Sukur cultural landscape — heritage that needs documentation, protection from theft/looting, and honest teaching about colonial removal and restitution debates in outline.
4. Threats (First Term link): urbanisation, neglect, conflict, illicit trafficking, climate damage, and shame about indigenous culture. Preservation includes recording oral history, supporting crafts, museum education and lawful tourism.

Summary: Nigeria''s ethnic and religious heritage is vast and plural. Major groups must be taught alongside the hundreds of others, predominant religions without erasing minorities, and traditional religion without mockery. The constitution protects religious freedom and bars a state religion. Preservation is active citizenship.

Practice:
1. Define heritage and plurality.
2. Name six Nigerian ethnic groups beyond Hausa-Fulani, Yoruba and Igbo.
3. State the constitutional position on state religion and religious freedom with section anchors.
4. Give three shared values across Nigeria''s religious traditions.
5. State three ways learners can help preserve heritage without participating in a rite against their faith.

Answers:
1. Heritage: inherited culture/values/institutions passed on. Plurality: many groups coexisting in one state.
2. Any six, e.g. Ijaw, Tiv, Kanuri, Edo, Efik, Nupe, Igala, Ibibio.
3. No state religion (s.10); freedom of thought, conscience and religion (s.38).
4. E.g. honesty, hospitality, charity, respect for elders, family responsibility. Any three.
5. E.g. record oral history with consent, learn/document language and crafts, visit museums, protect sites, report trafficking. Any three.'),
(6, 'Indigenous Governance and Traditional Institutions', '["6", "Indigenous Governance and Traditional Institutions", "Compare traditional systems; state modern roles/limits", "Structure diagrams", "Charts"]'::jsonb, '- **Week 6 — Indigenous Governance:** Hausa/Fulani emirate, Yoruba oba-in-council, Igbo village assembly/age grades, Niger Delta and other systems in outline; colonial indirect rule outline; modern roles.', 'TOPIC: Traditional systems, colonial change and modern roles

Meaning: Indigenous governance is the system by which Nigerian peoples governed themselves before and alongside colonial and modern state structures — selecting leaders, making rules, settling disputes, organising defence, markets, land and welfare. Traditional institutions are those leadership structures that continue today, such as emirs, obas, obis, ezes and councils. Studying them is heritage and civics: learners should neither romanticise them as perfect nor dismiss them as backward.

Systems in outline:
1. Hausa states and Fulani emirates: a centralised system headed by an emir (sarki) with titled officials, Islamic law and courts in many areas, taxation and district/village heads. The Sokoto Caliphate linked emirates under the Sultan. Strength: clear hierarchy and administration. Limit to discuss: concentration of power and succession disputes.
2. Yoruba kingdoms: an oba (king) ruling with a council of chiefs; in old Oyo, the Oyo Mesi (seven chiefs led by the Bashorun) could reject the Alaafin, while the Ogboni society counterbalanced the Oyo Mesi/king in the classic account — a famous Nigerian example of institutional checks. Verify Ogboni wording in the approved text. Town, quarter and family heads handled local matters. Succession, kingmakers and checks varied by kingdom; do not teach one town''s system as all Yoruba practice.
3. Igbo village republics: many Igbo communities governed through village assemblies of adult men (with women''s groups and age grades exercising real influence), titled men (ozo/nze), and consensus more than a single king. "Igbo enwe eze" (the Igbo have no king) expresses this republican tradition, though Nri (priestly), Onitsha (kingship) and Arochukwu (oracle/priestly confederacy) had distinctive systems. Teach both the general pattern and the exceptions.
4. Niger Delta and other systems: Ijaw, Itsekiri (Olu), Urhobo, Edo (Oba of Benin with palace chiefs), Efik (Obong), Tiv (segmentary lineage system, later Tor Tiv), Kanuri (Shehu/Mai of Borno) and others show there was no single "traditional system". Benin and Borno were long-lived centralised states; Tiv society was famously segmentary.

```
   THREE CLASSIC PATTERNS (outline only — exceptions exist)
   +------------------+-------------------+------------------+
   | Emirate          | Oba-in-council    | Village assembly |
   | emir + officials | oba + chiefs      | assembly + age   |
   | hierarchy,       | checks on king    | grades, titled   |
   | districts        | (e.g. old Oyo)    | societies        |
   +------------------+-------------------+------------------+
        All: dispute settlement, land, markets, welfare,
             festivals, defence — with local variation
```

Colonial change and modern position:
1. Indirect rule: British colonial administration governed through recognised traditional rulers where convenient, strengthening some chiefs, creating "warrant chiefs" where kingship was weak (notably in parts of the south-east), and subordinating all to colonial officers. The Aba Women''s War (1929) is a standard example of resistance to warrant-chief and taxation abuses. Teach causes carefully from the approved text.
2. After independence, traditional rulers lost formal executive/judicial power in the modern state but retain cultural, advisory and community-mobilisation roles: preserving heritage, settling minor disputes by consent/mediation, supporting development, health and education campaigns, and advising government through councils of traditional rulers.
3. Limits: traditional rulers are not elected governments; they cannot lawfully tax, imprison or override the constitution and courts. Succession disputes and partisan involvement can damage their neutrality. Respect for the stool/office must coexist with citizens'' constitutional rights, including women''s and youth rights.
4. Heritage value: palaces, regalia, festivals, praise poetry, king lists and oral histories preserve identity and teach leadership, checks and accountability in indigenous form.

Summary: Pre-colonial Nigeria had varied governance — emirates, oba-in-council kingdoms with checks, village assemblies, and many others. Indirect rule reshaped these institutions, sometimes harmfully. Today traditional rulers are cultural and advisory leaders within, not above, the constitution.

Practice:
1. Define indigenous governance.
2. Compare emirate, oba-in-council and village-assembly systems in three points.
3. What direct check existed on the Alaafin in old Oyo in the classic account?
4. Explain indirect rule and one harmful effect.
5. State two lawful modern roles and two limits of traditional rulers.

Answers:
1. Self-governance by Nigerian peoples through their own institutions for leadership, rules, disputes, land, welfare and defence.
2. Hierarchy/emir-officials; king checked by council; assembly/age grades/consensus. Any three clear contrasts, noting exceptions.
3. The Oyo Mesi could reject the Alaafin; Ogboni counterbalanced the Oyo Mesi/king in the classic account.
4. Colonial rule through traditional rulers; harmful effects include warrant-chief abuse, strengthened unaccountable chiefs, taxation grievances. Any one explained.
5. Roles: heritage preservation, mediation by consent, development mobilisation, advice. Limits: no lawful taxation/imprisonment, subject to constitution/courts, unelected. Any two each.'),
(7, 'Leadership and Followership', '["7", "Leadership and Followership", "Assess leader/follower qualities and accountability", "Scenario assessment", "Scenario cards"]'::jsonb, '- **Week 7 — Leadership/Followership:** Types, qualities, followership duties, servant/accountable leadership, school/community application.', 'TOPIC: Qualities, types, accountability and citizen duties

Meaning: Leadership is influencing and organising people toward shared goals with responsibility for decisions. Followership is the active, thoughtful support citizens give leaders — obeying lawful authority, contributing, questioning respectfully and withdrawing support lawfully from failed or abusive leaders. Democracy needs both: leaders without accountability become rulers; followers without thought become a mob or a market for vote buyers.

Types and styles:
1. Traditional, religious, political, community, school and family leadership differ in source of authority — custom, faith, election, appointment, seniority — but all require trust.
2. Autocratic leadership commands without consultation; democratic/participative leadership consults and shares responsibility; laissez-faire leaves people unguided. Most effective public leadership is consultative within firm constitutional limits.
3. Servant leadership puts the people''s welfare before personal enrichment; transactional leadership exchanges benefits for support and easily decays into patronage and corruption.

Qualities of good leaders:
1. Integrity and honesty: keeps promises, declares interests, does not steal public funds or lie to citizens.
2. Competence and vision: understands problems, plans, chooses capable teams, delivers measurable results.
3. Accountability: accepts audit, court orders, legislative questioning, media scrutiny and electoral judgement.
4. Justice and inclusion: treats ethnic, religious, gender and disability groups fairly; protects minorities.
5. Courage and humility: takes hard decisions, admits error, listens, does not punish honest criticism.
6. Respect for law and institutions: builds systems that outlast personal rule; prepares succession peacefully.

Duties of good followers/citizens:
1. Obey lawful authority and pay tax; support good policies even from leaders one did not vote for.
2. Participate: register, vote, attend consultations, join community development, monitor budgets and projects.
3. Question lawfully: ask for accounts, use courts, media, petitions and elections; reject violence and incitement.
4. Refuse corrupt bargains: do not sell votes, offer bribes for contracts/admission, or praise theft because the thief is "our son/daughter". Ethnic defence of corruption destroys citizenship.
5. Develop oneself: education and skills make citizens harder to deceive and better able to lead in turn.

```
   GOOD LEADERSHIP                    GOOD FOLLOWERSHIP
   integrity, competence,      <-->   obey law, participate,
   accountability, justice            monitor, question lawfully,
   respect for institutions           refuse vote-selling/bribes
                    \                /
                     ACCOUNTABLE GOVERNANCE
```

School and community application: prefects and class captains who keep records, account for class funds, treat juniors fairly and accept correction are practising citizenship. A learner who reports a broken borehole through proper channels, joins sanitation, and refuses examination malpractice is practising followership. Leadership is not only Abuja and state capitals.

Summary: Leadership organises people toward shared goals; followership supports, monitors and lawfully corrects leaders. Good leaders show integrity, competence, accountability, justice and respect for institutions. Good followers obey law, participate, question lawfully and refuse corrupt bargains, including ethnic defence of theft.

Practice:
1. Define leadership and followership.
2. Distinguish autocratic from democratic/participative leadership.
3. State four qualities of a good leader with a brief explanation each.
4. State four duties of good followers.
5. A popular leader steals public money and builds a hall in his home town. Using this week''s notes, assess citizens who defend him.

Answers:
1. As in Meaning.
2. Autocratic: command without consultation. Participative: consultation/shared responsibility within limits.
3. Any four explained from the notes.
4. Any four from the notes.
5. Theft remains corruption; a local gift does not cleanse stolen public funds. Defending it by ethnicity/home-town loyalty violates integrity, accountability and equal citizenship; citizens should demand audit/court process.'),
(8, 'Elections, Civic Participation and Accountability', '["8", "Elections, Civic Participation and Accountability", "Trace voting steps; explain checks on power", "Mock process; flow chart", "Sample materials (specimen only)"]'::jsonb, '- **Week 8 — Elections/Accountability:** Purpose, INEC outline, voter registration, voting steps, malpractice, separation of powers/checks, civil society/media.', 'TOPIC: Voting, electoral integrity and checks on power

Meaning: An election is the lawful process by which citizens choose representatives and leaders by voting. Civic participation is wider: registration, voting, consultation, community service, peaceful advocacy, monitoring government and standing for office. Accountability is the obligation of power holders to explain, justify and accept consequences. Elections without accountability between polls become a four-year licence; accountability without elections lacks final citizen sanction.

The electoral process in outline:
1. Electoral law and body: elections are governed by the constitution and Electoral Act; the Independent National Electoral Commission (INEC) conducts federal and state elections in outline, while state electoral commissions handle local government elections. Verify current law and procedures before teaching operational detail.
2. Registration: eligible citizens (18 years and above, as the law provides) register and obtain voter credentials; continuous registration and display of registers allow correction. Registration is a citizenship duty, and registering in more than one place or for another person is an offence.
3. Parties, primaries and campaigns: parties select candidates, publish manifestos and campaign lawfully; citizens should compare policies and records, not only ethnicity, religion, gifts or slogans.
4. Voting day steps: accreditation/verification, secret ballot marking, casting, counting at the polling unit in public view, collation and declaration through the prescribed chain, with party agents and observers present. Technology (for example biometric accreditation and electronic transmission of results) changes by law and INEC procedure — teach the current official procedure only.
5. Disputes: election petitions go to tribunals/courts within strict timelines; violence and self-help are crimes, not remedies.

```
  REGISTER --> PARTIES/CAMPAIGNS --> VOTE (secret ballot)
      ^                                   |
      |                                   v
  CITIZEN MONITORS <--- ACCOUNTABILITY <- COUNT/COLLATE/DECLARE
  budgets, projects,    audit, courts,    disputes -> tribunals
  media, civil society  legislature       (not violence)
```

Malpractice and integrity:
1. Forms: vote buying/selling, ballot stuffing/snatching, rigging figures, under-age or multiple voting, intimidation, suppression, false results, misuse of state resources.
2. Effects: unrepresentative leaders, apathy, violence, policy failure and corruption to "recover" campaign spending.
3. Prevention: voter education, transparent counting, observers, prosecution, technology with audit trails, and citizens refusing money/gifts for votes. A sold vote cannot complain about bought governance.

Checks and accountability between elections:
1. Separation of powers: legislature makes laws and approves budgets, executive implements, judiciary interprets and reviews; impeachment, veto override, judicial review and budget control are checks in outline.
2. Audit and anti-corruption institutions: Auditor-General, Public Accounts Committees, Code of Conduct Bureau/Tribunal, EFCC and ICPC (Week 9) in outline.
3. Media, civil society and freedom of information: investigative reporting, budget tracking, community scorecards and lawful protest expose failure.
4. Recall of legislators (sections 69 and 110, by INEC-conducted referendum on a petition of more than half of registered voters in the constituency) and presidential/gubernatorial term limits (sections 137(2) and 180(2)) are constitutional checks; there is no general policy referendum in the 1999 Constitution. Verify in the current text.

Summary: Elections choose leaders; participation and accountability govern them between polls. Citizens register once, vote secretly and freely, reject vote buying, and take disputes to tribunals. Separation of powers, audit, courts, media and civil society check power daily.

Practice:
1. Define election, civic participation and accountability.
2. Trace five steps from registration to declaration of results. (Disputes afterwards go to tribunals — Week 8 notes.)
3. State four forms of electoral malpractice and one effect of each on citizenship.
4. Explain two checks on executive power between elections.
5. Why is refusing vote buying a citizenship duty, not merely personal morality?

Answers:
1. As in Meaning.
2. Registration; party primaries/campaigns; accreditation; secret voting and public counting at the polling unit; collation and declaration. Five steps in order.
3. Any four matched from the notes.
4. E.g. legislative budget approval/oversight; judicial review; audit; media/civil-society scrutiny. Any two explained.
5. It protects equal, free choice and representative government; sold votes produce unaccountable leaders and corrupt recovery of campaign costs.'),
(9, 'Corruption and Its Effects on Citizenship', '["9", "Corruption and Its Effects on Citizenship", "Explain forms, causes, effects, prevention, agencies", "Cause-effect mapping", "Chart"]'::jsonb, '- **Week 9 — Corruption:** Meaning, forms, causes, effects on citizenship/development, EFCC/ICPC/Code of Conduct outline, citizen prevention.', 'TOPIC: Meaning, forms, causes, effects and prevention

Meaning: Corruption is abuse of entrusted power or position for private gain. It includes public officials stealing or demanding bribes, and private persons offering bribes, falsifying records or using connections to obtain what merit and law deny. Corruption is therefore not only "government stealing"; examination malpractice, admission racketeering and bribery for contracts are citizenship failures too.

Forms:
1. Bribery and extortion: money/gifts to influence a decision, or officials demanding payment for a lawful service.
2. Embezzlement and diversion: stealing public funds, inflating contracts, ghost workers, diverting relief or school materials.
3. Nepotism, tribalism and favouritism: jobs, admissions and contracts by connection instead of merit and due process.
4. Fraud and falsification: forged certificates, manipulated accounts, false claims, examination malpractice.
5. Abuse of office and conflict of interest: using public assets, information or authority for private business or family advantage.
6. Electoral corruption (Week 8): vote buying and rigging to capture power for gain.

Causes:
1. Greed and materialism; weak moral/social sanctions; celebration of unexplained wealth.
2. Weak institutions: poor records, opaque procurement, delayed courts, low detection and punishment.
3. Poverty and poor pay can pressure petty corruption but do not explain grand theft; do not teach poverty as an excuse for stealing.
4. Patronage politics: leaders who bought office must repay sponsors; followers who demand personal gifts instead of public goods feed the cycle.
5. Opportunity: discretion without transparency — cash payments, manual processes and secret decisions invite abuse.

Effects on citizenship and development:
1. Public money meant for roads, hospitals, schools, water and security is lost; citizens pay twice — tax and bribes — for poor services.
2. Inequality and injustice: the connected advance, the honest poor are excluded; trust in law and elections collapses.
3. Insecurity and poor investment: stolen security/works funds and unpredictable bribery drive away honest business and jobs.
4. Moral damage: youths learn that honesty is foolish; examination malpractice produces unqualified professionals who endanger lives.
5. National image and unity: corruption by leaders of every group, defended ethnically, deepens division.

```
  CAUSES                    CORRUPTION                 EFFECTS
  greed, weak records,  ->  bribery, theft,      ->    poor services,
  patronage, opacity        nepotism, fraud            injustice, apathy,
                                                       insecurity, division
                    PREVENTION: transparency, audit, courts,
                    e-payments/records, asset declaration,
                    citizen monitoring, moral education
```

Prevention and institutions (outline):
1. EFCC (economic and financial crimes) and ICPC (corrupt practices) investigate/prosecute within their statutes; Code of Conduct Bureau/Tribunal handle asset declaration and public-officer conduct; Auditor-General and Public Accounts Committees audit public money; courts try cases. Verify current mandates before teaching detail.
2. Systems: open procurement, published budgets, electronic payments, asset declaration, whistle-blower protection where law provides, swift and fair courts.
3. Citizens: refuse bribes and vote selling, demand receipts, track community projects, report through lawful channels, honour honest officials, and teach children that unexplained wealth is shame, not success.
4. Due process applies to the accused too: anti-corruption must obey rule of law (Week 2), or it becomes another abuse of power.

Summary: Corruption is abuse of entrusted power for private gain, in public and private life. Its forms include bribery, embezzlement, nepotism, fraud and electoral corruption. It destroys services, equality, trust and unity. Prevention joins transparent systems, audit and courts with citizens who refuse corrupt bargains.

Practice:
1. Define corruption and give one public and one private example.
2. State four forms of corruption.
3. Explain three causes, distinguishing pressure from excuse.
4. State four effects of corruption on citizenship/development.
5. Name three anti-corruption/accountability institutions and their outline roles. Why must they obey rule of law?

Answers:
1. Abuse of entrusted power for private gain; e.g. official demanding bribe; candidate buying examination questions/admission.
2. Any four from the notes.
3. Any three; poverty/poor pay may pressure petty corruption but never justify theft, especially grand corruption.
4. Any four from the notes.
5. EFCC, ICPC, Code of Conduct Bureau/Tribunal, Auditor-General/PAC, courts. Any three; due process prevents anti-corruption becoming persecution or abuse.'),
(10, 'Revision', '["10", "Revision", "Answer WAEC-style questions across Weeks 1–9", "Timed practice; marking", "Practice paper"]'::jsonb, '- **Week 10 — Revision:** No new topic; mixed objective and essay practice with answers and examination technique.', 'TOPIC: Revision of Weeks 1–9 and WAEC-style practice

Meaning: No new topic. Revision joins the term into one argument: citizens by law (Week 1) live under rule of law (Week 2) and democratic values (Week 3); unity and heritage (Weeks 4–6) give that citizenship Nigerian content; leadership, elections and anti-corruption (Weeks 7–9) make it accountable in practice. Answer technique: define, explain with Nigerian examples, distinguish similar terms, and conclude. In objective questions, eliminate options that are absolute ("always", "never", "all members of X are...") unless the constitution itself is absolute, and watch for section-number traps.

Rapid revision map:
1. Citizenship: birth s.25, registration s.26, naturalisation s.27; documents evidence, not create; rights with duties.
2. Rule of law: Dicey — supremacy, equality, court-enforced rights; s.1 supremacy, s.36 fair hearing; immunity is temporary.
3. Democracy: choice + rights + institutions; freedom, participation, tolerance, accountability, equality, peaceful change.
4. Unity/integration: goal vs building policies; federal character, NYSC, unity schools; equal citizenship test.
5. Heritage: plurality, hundreds of groups, s.10 no state religion, s.38 religious freedom, preservation without forced participation.
6. Indigenous governance: emirate, oba-in-council with checks, village assembly; indirect rule; modern advisory role within constitution.
7. Leadership/followership: integrity/competence/accountability; obey, participate, monitor, refuse corrupt bargains.
8. Elections: register, campaign on issues, secret ballot, public count, tribunals; checks between elections.
9. Corruption: abuse of entrusted power; forms, causes, effects; EFCC/ICPC/Code of Conduct/audit/courts under rule of law.

Practice (timed — objective):
1. Nigerian citizenship by naturalisation is provided in section: A. 25 B. 26 C. 27 D. 38.
2. Dicey''s equality principle means: A. everyone earns the same B. officials and citizens are subject to the same law C. courts cannot try officials D. majority may ignore rights.
3. The constitutional bar on a state religion is in section: A. 10 B. 25 C. 36 D. 308.
4. NYSC mainly promotes national unity by: A. military training only B. party membership C. tax collection D. cross-cultural service.
5. In old Oyo, the Alaafin was checked by: A. INEC B. Oyo Mesi C. EFCC D. Federal Character Commission.
6. Vote buying attacks democracy chiefly by destroying: A. free and equal choice B. secret ballot paper C. party colours D. campaign songs.
7. Abuse of entrusted power for private gain is: A. federalism B. corruption C. pluralism D. naturalisation.
8. Election disputes should go to: A. mobs B. markets C. social media only D. tribunals/courts.

Practice (essay — choose two, 25 minutes each):
1. "Citizenship is rights without duties." Discuss with constitutional examples.
2. Explain rule of law and four obstacles to it in Nigeria.
3. Assess federal character, NYSC and unity schools as integration policies.
4. Compare indigenous governance systems and state the lawful modern role of traditional rulers.
5. Explain how corruption destroys citizenship and how citizens and institutions can prevent it.

Answers (objective): 1-C, 2-B, 3-A, 4-D, 5-B, 6-A, 7-B, 8-D.
Essay marking guide: definition/introduction (2), four to five explained points with Nigerian/constitutional examples (16), distinction or assessment where asked (4), conclusion (3). Reward accurate section references; penalise invented sections, ethnic/religious stereotyping, and lists without explanation. Confirm the school''s mark scheme before use.

Summary: The term''s citizen knows their legal status, lives under law, practises democratic values, honours plural heritage, respects traditional institutions within the constitution, chooses and monitors leaders, and refuses corruption. That is Citizenship and Heritage Studies in action.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'citizenship-heritage-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'biology', 'Biology', 'science', 6, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary Biology, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Biology.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical/alternative-to-practical requirements and permitted materials from the current syllabus. Week 10 teaches transferable technique, not predictions.\n- **Diagram standard:** all diagrams here are labelled monospace (ASCII/Unicode) teaching diagrams. In examinations students draw in pencil, large, with label lines ruled and labels written horizontally — never shading, never arrows on label lines.\n- **Human physiology ceiling:** structure/function, health and hygiene only; no diagnosis or treatment advice. Blood work is slides/charts/models only.\n- **Calculations** (magnification, surface-area-to-volume, percentage change in osmosis, energy values) are teaching examples with verified arithmetic; check units in every answer.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'The cell: structure and organisation', '["1", "The cell: structure and organisation", "Draw/label plant and animal cells; relate organelles to functions; calculate magnification", "Microscope work / prepared slides; cell diagrams", "Microscopes, slides, charts"]'::jsonb, '- **Week 1 — Cell:** Organelles, plant vs animal cell, levels of organisation, magnification. Activities: Microscope/diagrams. Resources: Slides, charts.', 'TOPIC: The cell

Meaning: The cell is the smallest structural and functional unit of a living organism. All living things are made of one cell (unicellular, e.g. Amoeba, Paramecium) or many cells (multicellular, e.g. humans, mango tree).

Cell structures and functions:
1. Cell surface membrane (plasma membrane) is a thin, partially permeable membrane surrounding every cell; it controls what enters and leaves the cell.
2. Cytoplasm is the jelly-like living material inside the membrane where most chemical reactions of the cell take place; it contains organelles.
3. Nucleus contains chromosomes made of DNA; it controls cell activities and carries hereditary information. The nucleolus inside makes ribosomes.
4. Mitochondria (singular mitochondrion) are the sites of aerobic respiration, releasing energy (as ATP) for cell activities; cells that need much energy, e.g. muscle and sperm cells, have many mitochondria.
5. Ribosomes are tiny structures where proteins are made (protein synthesis); some float free, others sit on endoplasmic reticulum.
6. Endoplasmic reticulum is a network of membranes: rough ER (with ribosomes) makes and transports proteins; smooth ER makes lipids. The Golgi apparatus modifies, packages and secretes substances in vesicles.
7. Vacuole stores substances. Plant cells have one large permanent central vacuole filled with cell sap that keeps the cell turgid; animal cells have small temporary vacuoles.
8. Chloroplasts (plant cells and algae only) contain the green pigment chlorophyll and are the site of photosynthesis.
9. Cell wall (plant cells, fungi and bacteria only) is a rigid layer outside the membrane — cellulose in plants — that gives shape, support and protection; it is fully permeable.
10. Lysosomes contain digestive enzymes that break down worn-out parts and engulfed material.

**Labelled diagram 1 — plant cell (draw and label):**
```text
        _____________________________  <- cell wall (cellulose, rigid)
       /  _________________________  \
      |  /  chloroplast  (((( ))    \  |
      | |   o  ((()))        ____    | |  <- cell surface membrane
      | |        __________ /    \   | |
      | |       |  large  | | NUC-|  | |  <- nucleus (DNA, controls cell)
      | |       | central | | LEUS|  | |
      | |       | vacuole |  \____/  | |  <- cytoplasm (reactions)
      | |       | (cell   |   ~~~    | |  <- mitochondrion (respiration)
      | |       |  sap)   |  ribo-   | |
      |  \      |_________|  somes  /  |
       \  \_________________________ / /
        \_____________________________/
```

**Labelled diagram 2 — animal cell (draw and label):**
```text
              .-~~~~~~~~~~~~-.
           /   cytoplasm       \   <- cell surface membrane
          |    ~~~ mitochondrion |
          |        ______        |
          |       /      \  o    |   o = small vacuole
          |      | NUCLEUS|      |
          |       \______/  *    |   * = ribosome (protein synthesis)
           \    (Golgi body)   /
              ''-~~~~~~~~~~~~-''
        (no cell wall, no chloroplast, no large vacuole)
```

Plant cell compared with animal cell, and levels of organisation:
1. Both have membrane, cytoplasm, nucleus, mitochondria and ribosomes.
2. Only plant cells have a cellulose cell wall, chloroplasts and a large central vacuole; animal cells have small vacuoles and lysosomes are more prominent.
3. Specialised cells are adapted for one job: red blood cells have no nucleus and contain haemoglobin to carry oxygen; root hair cells have a long projection to absorb water; palisade cells are packed with chloroplasts; sperm cells have a tail (flagellum) and many mitochondria; nerve cells are long to carry impulses.
4. Levels of organisation: cell → tissue (similar cells together, e.g. muscle tissue) → organ (different tissues, e.g. heart, leaf) → organ system (e.g. digestive system) → organism.
5. Magnification = size of image ÷ actual size of object. Worked example: a cell image measures 40 mm and the actual cell is 0.04 mm, magnification = 40 ÷ 0.04 = ×1000. Always convert to the same unit first: 0.04 mm = 40 µm, and 40 mm = 40,000 µm, 40,000 ÷ 40 = ×1000. Verified.

| Structure | Plant cell | Animal cell | Function |
|---|---|---|---|
| Cell wall | Present (cellulose) | Absent | Shape, support, protection |
| Chloroplast | Present | Absent | Photosynthesis |
| Vacuole | One large central | Small, temporary | Storage; turgidity in plants |
| Nucleus/membrane/cytoplasm/mitochondria | Present | Present | Control; entry/exit; reactions; respiration |

Summary: The cell is the unit of life; membrane, cytoplasm, nucleus, mitochondria and ribosomes occur in plant and animal cells, while wall, chloroplasts and large vacuole mark plant cells; cells are specialised and organised into tissues, organs and systems.

Practice:
1. State three structures found in a plant cell but not in an animal cell, with one function each.
2. Why do muscle cells contain many mitochondria?
3. An image of a cell is 30 mm long; the actual cell is 0.03 mm. Calculate the magnification.
4. Arrange in order: organ, cell, organism, tissue, system.

Answers:
1. Cell wall — support/shape; chloroplast — photosynthesis; large central vacuole — storage/turgidity.
2. Muscle contraction needs much energy; mitochondria release energy by aerobic respiration.
3. Magnification = 30 ÷ 0.03 = ×1000.
4. Cell → tissue → organ → system → organism.'),
(2, 'Movement of substances in and out of cells', '["2", "Movement of substances in and out of cells", "Explain diffusion, osmosis, active transport; interpret plasmolysis and % change", "Osmosis practical with potato/egg membrane", "Potato, salt/sugar solutions, balances"]'::jsonb, '- **Week 2 — Movement of substances:** Diffusion, osmosis, active transport, plasmolysis, surface area. Activities: Osmosis practical. Resources: Potato, solutions, balances.', 'TOPIC: Diffusion, osmosis and active transport

Meaning: Cells take in oxygen, water and food substances and remove wastes. Substances cross the partially permeable cell surface membrane by diffusion, osmosis or active transport.

Diffusion and osmosis:
1. Diffusion is the net movement of molecules from a region of higher concentration to a region of lower concentration, down a concentration gradient, until evenly spread. It needs no energy from the cell (passive). Examples: oxygen diffusing from alveoli into blood; carbon dioxide diffusing out of respiring cells; scent spreading in air.
2. Factors affecting diffusion rate: steeper concentration gradient, higher temperature, larger surface area and shorter diffusion distance all increase rate.
3. Osmosis is the net movement of water molecules from a region of higher water potential (dilute solution) to a region of lower water potential (concentrated solution) through a partially permeable membrane. It is a special case of diffusion of water only.
4. A plant cell in pure water gains water by osmosis, the vacuole swells and pushes cytoplasm against the wall — the cell is turgid; turgidity supports soft plant tissues. The wall prevents bursting.
5. A plant cell in concentrated salt/sugar solution loses water, the vacuole shrinks and the membrane pulls away from the wall — plasmolysis; the cell is plasmolysed and the tissue becomes flaccid (wilting).
6. An animal cell in pure water gains water, swells and may burst (haemolysis in red blood cells) because there is no wall. In concentrated solution it loses water and shrinks/crenates. In a solution of equal water potential (isotonic) there is no net movement.
7. Worked example (percentage change): a potato cylinder mass changes from 5.0 g to 5.5 g in water. Percentage increase = (0.5 ÷ 5.0) × 100 = 10%. Verified. In strong salt solution mass falls, e.g. 5.0 g to 4.5 g = (0.5 ÷ 5.0) × 100 = 10% decrease.

**Labelled diagram 1 — osmosis in plant cells:**
```text
  IN PURE WATER (turgid)        IN CONCENTRATED SOLUTION (plasmolysed)
   __________________            __________________
  | membrane pressed |          |   ____________   |
  | to wall; vacuole |          |  / shrunken   \  |  <- membrane pulled
  | large; cell firm |          | |  vacuole     | |     from wall
  |__________________|          |  \____________/  |
   water ENTERS by osmosis       water LEAVES by osmosis
```

**Labelled diagram 2 — diffusion down a gradient:**
```text
  high concentration          low concentration
  o o o o o o   membrane   o
  o o o o o  =============>  o o      net movement of molecules
  o o o o o o                o        until evenly spread
```

Active transport and surface area:
1. Active transport is movement of substances against a concentration gradient (low to high), using energy from respiration and carrier proteins in the membrane. Examples: root hair cells absorbing mineral ions from dilute soil water; cells in the gut absorbing glucose; kidney tubules reabsorbing glucose.
2. Diffusion and osmosis are passive (no energy); active transport needs energy, so it stops if respiration is prevented (e.g. no oxygen, or a respiratory poison).
3. Surface-area-to-volume ratio: small cells/organisms have a large ratio, so diffusion alone supplies them. Worked example: a cube of side 1 cm has surface area 6 cm² and volume 1 cm³, ratio 6:1. A cube of side 2 cm has surface area 24 cm² and volume 8 cm³, ratio 3:1. As size increases the ratio falls, so large organisms need transport systems and exchange surfaces. Animal exchange surfaces (lungs, gills, villi) have large area, thin walls, moist surfaces and good blood supply; root hairs have large area and thin walls in contact with soil water, linked to xylem (plants have no blood). Verified: 6×1²=6, 1³=1; 6×2²=24, 2³=8.

| Process | What moves | Direction | Energy? | Example |
|---|---|---|---|---|
| Diffusion | Molecules (gas/solute) | High → low concentration | No | O₂ alveolus → blood |
| Osmosis | Water only | High → low water potential | No | Water into root hair |
| Active transport | Ions/molecules | Low → high concentration | Yes (respiration) | Mineral ions into root hair |

Summary: Diffusion moves molecules down a gradient, osmosis moves water through a partially permeable membrane (turgid/plasmolysed plant cells), and active transport moves substances against a gradient using energy; exchange surfaces maximise surface area.

Practice:
1. Define osmosis.
2. A red blood cell is placed in concentrated salt solution. State and explain what happens.
3. Potato mass falls from 6.0 g to 5.4 g. Calculate percentage change.
4. Give two differences between diffusion and active transport.

Answers:
1. Net movement of water from higher to lower water potential through a partially permeable membrane.
2. Water leaves by osmosis; cell shrinks/crenates because solution has lower water potential than cell contents.
3. Change = 0.6 g; (0.6 ÷ 6.0) × 100 = 10% decrease.
4. Diffusion: down gradient, no energy. Active transport: against gradient, needs energy from respiration (carrier proteins).'),
(3, 'Nutrition in plants: photosynthesis', '["3", "Nutrition in plants: photosynthesis", "State equation, conditions, leaf adaptations; test leaf for starch", "Starch test; variegated-leaf discussion", "Leaves, iodine, ethanol (teacher), charts"]'::jsonb, '- **Week 3 — Photosynthesis:** Equation, conditions, leaf structure, starch test, limiting factors. Activities: Starch test. Resources: Leaves, iodine.', 'TOPIC: Photosynthesis and the leaf

Meaning: Nutrition is how an organism obtains food/energy. Green plants are autotrophs: they make their own food by photosynthesis using light energy. Animals are heterotrophs: they feed on other organisms.

Photosynthesis:
1. Photosynthesis is the process by which green plants make glucose from carbon dioxide and water using light energy trapped by chlorophyll, releasing oxygen.
2. Word equation: carbon dioxide + water —(light, chlorophyll)→ glucose + oxygen. Chemical equation: 6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂. Check atoms: left C6 H12 O18; right glucose C6H12O6 + 6O₂ = O12, total O18. Balanced. Verified.
3. Conditions needed: light, chlorophyll, carbon dioxide and water; a suitable temperature for enzymes. Experiments prove each: destarched plant (kept in dark 24–48 h to use up starch), variegated leaf (only green parts make starch), leaf with part covered (only lit part makes starch), plant without CO₂ (soda lime/potassium hydroxide, teacher only) makes no starch.
4. Testing a leaf for starch: boil leaf in water to kill cells/soften; boil in ethanol in a water bath (teacher only — ethanol is flammable, no naked flame) to remove chlorophyll; rinse in warm water; add iodine solution — blue-black colour shows starch present, brown/yellow shows absent.
5. Glucose made is used for respiration, converted to starch for storage, cellulose for cell walls, and combined with nitrates to make proteins. Oxygen is released through stomata.
6. Limiting factors: rate of photosynthesis rises with light intensity, CO₂ concentration and temperature until another factor limits it. Worked graph reading: if rate rises from 10 to 30 units as light doubles then levels off, beyond the levelling point light is no longer limiting — CO₂ or temperature is.

**Labelled diagram 1 — leaf cross-section:**
```text
   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~  upper epidermis (transparent, cuticle)
   |||||||||||||||||||||||||||||  palisade mesophyll (many chloroplasts)
   o  o    o   o    o    o   o    spongy mesophyll (air spaces)
   ~~~~~~~~\__/~~~~~~~~~~~~~~~   lower epidermis
              ^  stoma (guard cells) — gas exchange
        [xylem/phloem in vein: water in, food out]
```

**Labelled diagram 2 — photosynthesis inputs/outputs:**
```text
        sunlight
           \ | /
            \|/
   CO2 in --> [ LEAF: chlorophyll ] --> O2 out
   water up        | glucose -> starch (storage)
   from roots      v
              respiration / growth
```

Leaf adaptations and mineral nutrition:
1. Leaf adaptations: broad flat blade (large surface for light), thin (short diffusion distance), transparent upper epidermis and waxy cuticle (light in, water loss reduced), palisade cells packed with chloroplasts near top, spongy layer air spaces for gas diffusion, stomata mainly below for CO₂ in/O₂ out with less water loss, veins (xylem brings water, phloem removes food), network of veins supports blade.
2. Plants also need mineral ions: nitrates for proteins/growth (lack: stunted, yellow leaves), phosphates for roots/energy transfer, potassium for enzymes/flowering, magnesium for chlorophyll (lack: yellowing between veins).
3. Saprophytes (e.g. fungi, some bacteria) feed on dead matter by secreting enzymes and absorbing digested food — external digestion. Parasites (e.g. dodder, tapeworm) feed on a living host and harm it. Insectivorous plants (e.g. Venus flytrap) photosynthesise but trap insects for nitrates in poor soils.

| Factor | Effect of increase on rate | Note |
|---|---|---|
| Light intensity | Rises, then levels off | Another factor becomes limiting |
| Carbon dioxide | Rises, then levels off | Greenhouse growers add CO₂ |
| Temperature | Rises to optimum, then falls | Enzymes denature at high temperature |
| Chlorophyll/water | Absent = no/very slow photosynthesis | Variegated leaf test |

Summary: Photosynthesis (6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂) needs light, chlorophyll, CO₂ and water; the leaf is adapted for light capture and gas exchange; starch test uses ethanol decolourising and iodine blue-black.

Practice:
1. Write the balanced chemical equation for photosynthesis.
2. Why is a plant destarched before photosynthesis experiments?
3. State three leaf adaptations and how each helps photosynthesis.
4. A variegated leaf is tested for starch. Predict and explain the result.

Answers:
1. 6CO₂ + 6H₂O → C₆H₁₂O₆ + 6O₂ (light, chlorophyll).
2. To remove existing starch so any starch found was made during the experiment.
3. Any three from notes with explanation.
4. Only green parts turn blue-black with iodine; white parts have no chlorophyll, so no photosynthesis/starch.'),
(4, 'Nutrition in animals: food and digestion', '["4", "Nutrition in animals: food and digestion", "Classify nutrients; trace digestion in humans; name enzymes", "Food tests; alimentary canal diagram", "Food-test reagents, charts/models"]'::jsonb, '- **Week 4 — Animal nutrition/digestion:** Nutrients, balanced diet, alimentary canal, enzymes, absorption. Activities: Food tests. Resources: Reagents, charts.', 'TOPIC: Animal nutrition and digestion

Meaning: Animals are heterotrophs. Holozoic nutrition (humans) takes in solid food, digests it inside the body, absorbs soluble products, assimilates them into cells and egests undigested waste.

Food nutrients and balanced diet:
1. Carbohydrates (yam, rice, garri, bread) provide energy. Fats/oils (palm oil, groundnut) provide energy and insulation. Proteins (beans, fish, meat, egg, milk) build/repair body and make enzymes. Vitamins protect health: A eyes, C gums/immunity, D bones. Minerals: iron for haemoglobin, calcium for bones/teeth, iodine for thyroid. Water is solvent/medium for reactions and transport. Roughage/fibre aids gut movement and prevents constipation.
2. A balanced diet contains all nutrients in correct proportions for age, sex, activity and health. Deficiency diseases: kwashiorkor (protein lack — swollen belly, poor growth), marasmus (energy+protein lack — severe wasting), scurvy (vitamin C), rickets (vitamin D/calcium), anaemia (iron), goitre (iodine), night blindness (vitamin A).
3. Food tests: starch + iodine → blue-black. Reducing sugar + Benedict''s solution, heat → green/yellow/orange/red precipitate. Protein + Biuret solution → purple. Fats: rub on paper → translucent grease spot (or ethanol emulsion → milky). Worked energy example: if 10 g of a food gives 170 kJ, 50 g gives 170 × 5 = 850 kJ. Verified.
4. Feeding types: herbivores eat plants (goat, grasscutter — flat molars, long gut), carnivores eat flesh (lion, dog — sharp canines/carnassials, short gut), omnivores eat both (humans, pig). Dentition matches diet: incisors cut, canines tear, premolars/molars grind.

**Labelled diagram 1 — human alimentary canal:**
```text
   mouth (teeth, salivary amylase)
     |  oesophagus (peristalsis)
     v
   [ STOMACH ]-- liver (bile) / gall bladder
     |          pancreas (enzymes)
     v
   small intestine (duodenum -> ileum: digestion + absorption in villi)
     |
   large intestine (colon: water absorbed) -> rectum -> anus (egestion)
```

**Labelled diagram 2 — villus (absorption surface):**
```text
        /\/\  <- villi increase surface area
       /    \    thin wall (one cell thick)
      |  ~~  |   ~~ = blood capillary (glucose, amino acids)
      |  ||  |   || = lacteal (fatty acids, glycerol)
       \____/
```

Digestion, enzymes and absorption:
1. Digestion is breakdown of large insoluble food molecules into small soluble ones: mechanical (chewing, churning, bile emulsifying fats) and chemical (enzymes).
2. Enzymes are protein catalysts, specific to one substrate, work best at optimum temperature/pH, and are denatured by high temperature/extreme pH. Amylase: starch → maltose (mouth, small intestine). Protease/pepsin: protein → peptides (stomach, acidic); trypsin continues in small intestine (alkaline). Lipase: fats → fatty acids + glycerol. Maltase: maltose → glucose.
3. Route: mouth (chewing + salivary amylase) → oesophagus (peristalsis — wave of muscle contraction) → stomach (churning, hydrochloric acid kills germs and gives pepsin acidic optimum, mucus protects wall) → small intestine (bile from liver neutralises acid and emulsifies fat; pancreatic/intestinal enzymes complete digestion) → absorption in ileum villi → large intestine absorbs water/mineral salts → faeces stored in rectum, egested via anus.
4. Villi adaptations: huge number (large surface area), thin wall (short diffusion), rich blood supply (maintains gradient), lacteal for fats. Glucose/amino acids go by hepatic portal vein to liver; excess glucose stored as glycogen; amino acids used for proteins, excess deaminated to urea.
5. Assimilation is use of absorbed food in cells: glucose for respiration, amino acids for growth/enzymes, fats for membranes/energy store.

| Enzyme | Substrate → product | Where / pH |
|---|---|---|
| Amylase | Starch → maltose | Mouth, small intestine |
| Pepsin (protease) | Protein → peptides | Stomach, acidic |
| Lipase | Fats → fatty acids + glycerol | Small intestine, alkaline |
| Maltase | Maltose → glucose | Small intestine |

Summary: A balanced diet supplies carbohydrates, proteins, fats, vitamins, minerals, water and roughage; digestion by specific enzymes along the alimentary canal produces soluble products absorbed through villi into blood/lacteals.

Practice:
1. Name the deficiency disease for lack of (a) protein (b) vitamin C (c) iron.
2. State the reagents and positive results for starch and protein.
3. Explain three villus adaptations for absorption.
4. Why does bile help fat digestion although it contains no enzyme?

Answers:
1. (a) Kwashiorkor (b) scurvy (c) anaemia.
2. Starch: iodine → blue-black. Protein: Biuret → purple.
3. Large surface area (many villi/microvilli), thin wall, rich blood supply maintaining gradient (any three, explained).
4. Bile emulsifies fat into tiny droplets, increasing surface area for lipase; also neutralises stomach acid.'),
(5, 'Transport in plants', '["5", "Transport in plants", "Explain xylem/phloem, transpiration, factors affecting rate", "Potometer/leafy shoot observation", "Potted plants, potometer if available"]'::jsonb, '- **Week 5 — Transport in plants:** Xylem, phloem, transpiration stream, stomata, factors. Activities: Shoot observation. Resources: Potted plants.', 'TOPIC: Xylem, phloem and transpiration

Meaning: Transport in plants moves water and mineral salts from roots to leaves (xylem) and manufactured food from leaves to growing/storage parts (phloem, translocation).

Xylem, phloem and root uptake:
1. Xylem vessels are dead, hollow, lignified tubes with no end walls — continuous pipes for water/mineral salts upward; lignin strengthens against collapse. Tracheids also conduct in some plants.
2. Phloem sieve tubes are living cells with sieve plates, companion cells with many mitochondria supplying energy; they translocate sucrose/amino acids up and down (source to sink).
3. Root hair cells absorb water by osmosis (soil water higher water potential than cell sap) and mineral ions by active transport; large surface area from many root hairs. Water passes across root cortex to xylem.
4. Vascular bundles contain xylem and phloem: in stem they form a ring (dicotyledon) or scattered (monocotyledon); in root xylem is central cross-shaped with phloem between arms — arrangement gives support and conduction.

**Labelled diagram 1 — vascular bundle (stem, dicotyledon):**
```text
        ___________________
       /  cortex            \
      |   [phloem]           |   phloem: food (living sieve tubes)
      |   [cambium]          |
      |   [XYLEM o o]        |   xylem: water/salts (dead, lignified)
      |      pith            |
       \___________________/
```

**Labelled diagram 2 — transpiration stream:**
```text
   water vapour out through stomata ^ ^ ^
                                  [ LEAF ]
                                     ^  xylem (transpiration pull)
                                     |  cohesion of water column
   root hairs -> root xylem ---------+
   soil water (osmosis in)
```

Transpiration:
1. Transpiration is loss of water vapour from aerial parts, mainly through stomata. Evaporation from mesophyll cells lowers their water potential, water is pulled from xylem, and the continuous cohesive water column is drawn up from roots — transpiration pull, aided by root pressure and capillarity.
2. Stomata open in light (guard cells turgid, taking in water by osmosis after K⁺ uptake) for CO₂ entry; close in darkness/drought (guard cells flaccid) to save water. Kidney-shaped guard cells have thicker inner walls, so they bend and open the pore when turgid.
3. Factors increasing transpiration rate: higher temperature, lower humidity, wind/air movement, higher light intensity (stomata open). Worked example: a shoot loses 12 cm³ water in 30 minutes; rate = 12 ÷ 30 = 0.4 cm³/min. If wind raises loss to 18 cm³ in 30 min, rate = 0.6 cm³/min. Verified.
4. Importance: pulls water/minerals to leaves for photosynthesis, cools leaf, keeps cells turgid. Excess loss causes wilting; adaptations to reduce loss: waxy cuticle, stomata on lower surface/in pits, rolled leaves, hairs, small/thick leaves, shedding leaves in dry season.
5. A potometer measures rate of water uptake by a leafy shoot (air bubble movement along a capillary scale), used as an estimate of transpiration rate under different conditions (light, wind, humidity). Guttation is loss of liquid water droplets at leaf edges in humid conditions (root pressure); bleeding is sap exuding from cut stem. Both show root pressure but are minor beside transpiration pull.

| Tissue | Contents moved | Direction | Living/dead |
|---|---|---|---|
| Xylem | Water + mineral salts | Roots → leaves (up only) | Dead, lignified |
| Phloem | Sucrose, amino acids | Source → sink (up/down) | Living sieve tubes |

Summary: Xylem carries water/salts up under transpiration pull; phloem translocates food source-to-sink; stomatal opening and weather factors control transpiration rate, balancing photosynthesis against water loss.

Practice:
1. Distinguish xylem from phloem (contents, direction, living/dead).
2. Explain how water moves from soil to leaf.
3. A shoot loses 9 cm³ in 15 minutes. Calculate transpiration rate.
4. Give three adaptations that reduce water loss.

Answers:
1. As table above.
2. Osmosis into root hairs → across cortex → xylem → transpiration pull/cohesion up stem → leaf mesophyll → evaporation out of stomata.
3. 9 ÷ 15 = 0.6 cm³/min.
4. Waxy cuticle, lower-surface/pit stomata, rolled/hairy/small leaves (any three).'),
(6, 'Transport in animals', '["6", "Transport in animals", "Describe heart, blood vessels and blood components", "Heart model/chart; pulse rate", "Heart model, charts, stopwatch"]'::jsonb, '- **Week 6 — Transport in animals:** Heart, vessels, blood, circulation routes, pulse. Activities: Model/pulse. Resources: Heart model, stopwatch.', 'TOPIC: Circulatory system in humans

Meaning: Large animals need a transport system because diffusion is too slow. Humans have a double circulation: pulmonary (heart ↔ lungs) and systemic (heart ↔ body), pumped by the heart through blood vessels.

Heart and vessels:
1. Heart: four chambers — right/left atria (receive blood) and right/left ventricles (pump out). Left ventricle wall is thickest because it pumps blood round the whole body at high pressure. Valves prevent backflow: tricuspid (right), bicuspid/mitral (left), semilunar valves in aorta/pulmonary artery.
2. Route: deoxygenated blood from body → vena cava → right atrium → right ventricle → pulmonary artery → lungs (oxygenated) → pulmonary vein → left atrium → left ventricle → aorta → body. Pulmonary artery is the only artery carrying deoxygenated blood; pulmonary vein the only vein carrying oxygenated blood.
3. Arteries carry blood away from heart: thick muscular/elastic walls, narrow lumen, high pressure, pulse felt. Veins carry blood to heart: thinner walls, wider lumen, low pressure, valves prevent backflow, skeletal muscle squeezes them. Capillaries: one-cell-thick walls, tiny lumen, huge network for exchange of oxygen, glucose, wastes between blood and cells.
4. Heartbeat: atrial systole (atria contract), then ventricular systole (ventricles contract), then diastole (heart relaxes and fills). Pulse is the pressure wave in arteries. Worked example: 18 beats counted in 15 seconds → pulse rate = 18 × 4 = 72 beats/min. After exercise rate rises to supply muscles more oxygen/glucose and remove CO₂ faster. Verified.

**Labelled diagram 1 — heart (front view, schematic):**
```text
        aorta ^        ^ pulmonary artery
            \  ______  /
   pulmonary \ | RA | LA | / pulmonary vein
   vein ----> |____|____| <---- (oxygenated from lungs)
              | RV | LV |      LV wall thickest
              |____|____|
                    vena cava (from body) -> RA
   RA/RV = right side (deoxygenated)   LA/LV = left side (oxygenated)
```

**Labelled diagram 2 — double circulation:**
```text
                 LUNGS
                ^     |
   pulmonary    |     v pulmonary vein
   artery       |     |
            [ HEART ] ---- aorta ----> BODY tissues
                ^                         |
                +------ vena cava --------+
```

Blood components and functions:
1. Plasma (about 55%): straw-coloured liquid, mostly water; carries dissolved glucose, amino acids, hormones, urea, CO₂ (as hydrogencarbonate), plasma proteins and heat.
2. Red blood cells: biconcave discs, no nucleus, contain haemoglobin which binds oxygen in lungs (oxyhaemoglobin) and releases it in tissues. Made in bone marrow; iron needed.
3. White blood cells: have nucleus; phagocytes engulf germs (phagocytosis), lymphocytes make antibodies/antitoxins — defence against disease.
4. Platelets: cell fragments that help blood clotting at wounds (fibrin mesh traps cells, forms scab, prevents blood loss/germ entry).
5. Blood functions: transport (oxygen, food, hormones, urea, heat), defence, clotting, temperature regulation. Blood groups A, B, AB, O (O universal donor, AB universal recipient in school-level treatment) matter for transfusion compatibility — transfusion is hospital work only.
6. Lymphatic system drains tissue fluid back to blood and carries fats from gut; lymph nodes filter germs. Tissue fluid bathes cells; exchange is blood capillary ↔ tissue fluid ↔ cells.

| Vessel | Direction | Wall/lumen | Valves/pressure |
|---|---|---|---|
| Artery | Away from heart | Thick wall, narrow lumen | No valves (except at heart exit); high pressure, pulse |
| Vein | Towards heart | Thin wall, wide lumen | Valves present; low pressure |
| Capillary | Through tissues | One cell thick | Exchange surface |

Summary: The four-chambered heart drives double circulation; arteries, veins and capillaries suit pressure/flow/exchange; plasma, red/white cells and platelets transport, defend and clot.

Practice:
1. Trace a red blood cell from vena cava to aorta.
2. Why is the left ventricle wall thicker than the right?
3. Pulse counted 20 beats in 15 s. Calculate beats per minute.
4. State functions of red cells, white cells and platelets.

Answers:
1. Vena cava → right atrium → right ventricle → pulmonary artery → lungs → pulmonary vein → left atrium → left ventricle → aorta.
2. It pumps blood round the whole body against higher pressure/resistance.
3. 20 × 4 = 80 beats/min.
4. Red: carry oxygen (haemoglobin). White: defence (phagocytosis/antibodies). Platelets: clotting.'),
(7, 'Respiration and gaseous exchange', '["7", "Respiration and gaseous exchange", "Compare aerobic/anaerobic respiration; describe breathing mechanism", "Limewater test; breathing model", "Limewater, bell-jar model"]'::jsonb, '- **Week 7 — Respiration:** Aerobic/anaerobic, gaseous exchange surfaces, breathing. Activities: Limewater/model. Resources: Limewater, bell jar.', 'TOPIC: Respiration

Meaning: Respiration is the chemical release of energy from food (glucose) in living cells. It is not breathing: breathing (ventilation) moves air in/out of lungs; respiration happens in cells/mitochondria.

Aerobic and anaerobic respiration:
1. Aerobic respiration uses oxygen: glucose + oxygen → carbon dioxide + water + energy. Chemical: C₆H₁₂O₆ + 6O₂ → 6CO₂ + 6H₂O + energy. Atoms balance as in Week 3 reversed. It releases much energy and occurs in mitochondria.
2. Anaerobic respiration releases energy without oxygen and yields far less energy. In yeast (fermentation): glucose → ethanol + carbon dioxide + energy. In human muscle during vigorous exercise: glucose → lactic acid + energy; lactic acid build-up causes fatigue/cramps and an oxygen debt repaid by deep breathing after exercise.
3. Energy from respiration is used for movement, growth, active transport, maintaining body temperature, synthesis of substances and cell division.
4. Evidence: germinating seeds/organisms release CO₂ (turns limewater milky/cloudy), absorb O₂, release heat (thermometer rises in insulated flask of germinating seeds vs boiled-seed control). Worked example: temperature rises from 28 °C to 33 °C in germinating seeds = 5 °C rise from respiration heat; control stays 28 °C. Verified.

**Labelled diagram 1 — breathing mechanism:**
```text
   INSPIRATION                    EXPIRATION
   diaphragm contracts/flattens   diaphragm relaxes/domes up
   ribs up and out                ribs down and in
   chest volume increases         chest volume decreases
   pressure falls, air IN         pressure rises, air OUT
        ^ ribs                        v ribs
   [ lungs expand ]              [ lungs recoil ]
```

**Labelled diagram 2 — alveolus exchange:**
```text
        air in/out (bronchiole)
              |
          .--'' ''--.     alveolus wall: one cell thick, moist
         /  O2 -->  \   capillary network around alveolus
        |  <-- CO2   |  O2 diffuses into blood, CO2 out
         \__________/   huge number = large surface area
```

Gaseous exchange surfaces and breathing:
1. Exchange surfaces share: large surface area, thin wall (short diffusion), moist surface (gases dissolve), good blood/ventilation supply maintaining gradient. Examples: alveoli (humans), gills (fish), stomata/spongy mesophyll (leaves), moist skin (earthworm, frog), tracheae (insects).
2. Human route: nose (filters, warms, moistens air) → trachea (C-shaped cartilage rings keep it open, ciliated cells + mucus trap dust/germs) → bronchi → bronchioles → alveoli.
3. Breathing: inspiration — external intercostal muscles contract, ribs move up/out, diaphragm contracts/flattens, chest volume increases, pressure falls, air enters. Expiration — muscles relax, ribs down/in, diaphragm domes, volume decreases, pressure rises, air leaves. Exhaled air has more CO₂, more water vapour, less O₂, and is warmer than inhaled air.
4. Harmful effects: smoking damages cilia/alveoli (bronchitis, emphysema, lung cancer risk); dust/pollution irritate airways. Regular exercise strengthens breathing/heart muscles.

| Feature | Aerobic | Anaerobic (muscle) | Anaerobic (yeast) |
|---|---|---|---|
| Oxygen needed | Yes | No | No |
| Products | CO₂ + water | Lactic acid | Ethanol + CO₂ |
| Energy released | Much | Little | Little |

Summary: Respiration releases energy from glucose — aerobically to CO₂/water in mitochondria, anaerobically to lactic acid (muscle) or ethanol/CO₂ (yeast); alveoli and breathing movements maintain efficient gaseous exchange.

Practice:
1. Write word and chemical equations for aerobic respiration.
2. Distinguish breathing from respiration.
3. Why does breathing rate stay high after a sprint?
4. State three alveolus adaptations.

Answers:
1. Glucose + oxygen → carbon dioxide + water + energy; C₆H₁₂O₆ + 6O₂ → 6CO₂ + 6H₂O + energy.
2. Breathing is mechanical ventilation of lungs; respiration is chemical energy release in cells.
3. Oxygen debt: extra oxygen needed to break down lactic acid built up during anaerobic respiration.
4. Large total surface area (many alveoli), thin moist walls, rich capillary supply (any three).'),
(8, 'Excretion and homeostasis', '["8", "Excretion and homeostasis", "Describe kidney, skin, liver roles; explain water/salt balance", "Kidney diagram; urine formation flow", "Charts/models"]'::jsonb, '- **Week 8 — Excretion/homeostasis:** Kidney/nephron, skin, liver, osmoregulation. Activities: Diagrams/flow. Resources: Charts.', 'TOPIC: Excretion in humans

Meaning: Excretion is removal of metabolic waste products (urea, excess water/salts, carbon dioxide) from the body. Homeostasis keeps internal conditions (water, salts, temperature, glucose) constant despite changes outside.

Kidney and urine formation:
1. Main excretory organs: kidneys (urea, excess water/salts as urine), lungs (CO₂ and water vapour), skin (sweat: water, salts, a little urea), liver (breaks down excess amino acids to urea — deamination — and detoxifies substances, e.g. alcohol, drugs).
2. Urinary system: two kidneys (bean-shaped, at back of abdomen) → ureters → bladder (stores urine) → urethra. Renal artery brings blood with urea to kidney; renal vein returns cleaned blood.
3. Each kidney contains about a million nephrons (kidney tubules). Nephron parts: Bowman''s capsule enclosing glomerulus (ball of capillaries), proximal convoluted tubule, loop of Henle, distal tubule, collecting duct.
4. Urine formation: (a) Ultrafiltration — high pressure in glomerulus forces water, glucose, amino acids, urea and salts into Bowman''s capsule; blood cells and plasma proteins stay in blood (too large). (b) Selective reabsorption — all glucose/amino acids, most water and needed salts are reabsorbed into blood along tubule (active transport for glucose); excess water/salts and urea remain. (c) Urine (urea, excess water/salts) passes to collecting duct → pelvis → ureter → bladder.
5. Osmoregulation: ADH (antidiuretic hormone, made in the hypothalamus and released by the posterior pituitary gland) controls water reabsorption. Little water in body → more ADH → collecting duct more permeable → more water reabsorbed → small volume of concentrated urine. Much water → less ADH → large volume of dilute urine. Worked example: if 180 dm³ filtrate forms daily and about 1.5 dm³ urine is passed, reabsorbed volume ≈ 178.5 dm³, i.e. about 99% reabsorbed (178.5 ÷ 180 × 100 = 99.2%). Teaching figures, verified arithmetic.

**Labelled diagram 1 — urinary system:**
```text
        renal artery -> [KIDNEY] <- renal vein
                           | ureter
        renal artery -> [KIDNEY]   |
                           | ureter
                           v
                        [BLADDER] -> urethra (urine out)
```

**Labelled diagram 2 — nephron:**
```text
   glomerulus (capillary ball)
      ((()))  <- Bowman''s capsule (ultrafiltration)
         | proximal tubule (glucose/amino acids reabsorbed)
         |   ___
         |  /   \  loop of Henle (water/salt balance)
         |  \___/
         | distal tubule -> collecting duct -> urine to pelvis
   capillaries around tubule take back useful substances
```

Skin, temperature and other homeostasis:
1. Skin structure: epidermis (outer, protective; Malpighian layer makes new cells; melanin pigment protects from sunlight) and dermis (sweat glands, hair follicles, sebaceous/oil glands, blood vessels, nerve endings, fat layer beneath for insulation).
2. Temperature regulation: hot — sweat evaporates cooling skin, blood vessels dilate (vasodilation) losing heat, hairs lie flat. Cold — vessels constrict (vasoconstriction), shivering (muscle contraction releases heat), hairs erect trapping air, less sweat.
3. Skin functions: protection, temperature regulation, excretion in sweat, sensation (touch, pain, temperature), vitamin D formation in sunlight.
4. Blood glucose control (outline): pancreas insulin lowers blood glucose (liver stores glycogen); glucagon raises it. Failure of insulin control causes diabetes — health education only, treatment is medical.
5. Plants excrete wastes into vacuoles, old leaves/bark shed, oxygen through stomata, and store some wastes as crystals/resins; excess water leaves by transpiration/guttation.

| Organ | Waste removed | How |
|---|---|---|
| Kidney | Urea, excess water/salts | Urine |
| Lungs | Carbon dioxide, water vapour | Exhaled air |
| Skin | Water, salts, little urea | Sweat |
| Liver | Makes urea; detoxifies | Deamination; breakdown |

Summary: Kidneys filter blood and selectively reabsorb useful substances under ADH control; lungs, skin and liver also excrete/regulate; homeostasis holds water, salts, temperature and glucose steady.

Practice:
1. Define excretion and homeostasis.
2. State what is filtered at the glomerulus and what stays in blood, with reason.
3. Explain urine changes on a hot day with little drinking water.
4. Give three skin functions.

Answers:
1. Excretion: removal of metabolic wastes. Homeostasis: keeping internal conditions constant.
2. Filtered: water, glucose, amino acids, urea, salts (small). Stay: blood cells, plasma proteins (too large for filter).
3. More ADH, more water reabsorbed, small volume concentrated urine; also water lost in sweat.
4. Protection, temperature regulation, excretion (sweat), sensation, vitamin D formation (any three).'),
(9, 'Growth and cell division', '["9", "Growth and cell division", "Explain growth measurement, mitosis and meiosis in outline", "Growth curves; division stage diagrams", "Graph paper, charts"]'::jsonb, '- **Week 9 — Growth/division:** Growth curves, mitosis, meiosis outline, differentiation. Activities: Graphs/diagrams. Resources: Graph paper.', 'TOPIC: Growth, mitosis and meiosis

Meaning: Growth is a permanent increase in size/mass of an organism, involving cell division, cell enlargement and differentiation (cells specialising). Development is growth plus differentiation into tissues/organs.

Growth measurement and patterns:
1. Growth is measured by height/length, mass, volume or dry mass. Dry mass is most reliable (water content varies) but kills the organism, so height/mass are used for living humans/plants.
2. Human growth curve is sigmoid (S-shaped): fast in infancy, slower in childhood, adolescent spurt, then levels off in adulthood. Plant growth in a season also follows sigmoid pattern; insects show step-wise growth with moulting (ecdysis) because exoskeleton does not stretch.
3. Worked example: a seedling grows from 4 cm to 10 cm in 6 days; average growth rate = (10 − 4) ÷ 6 = 1 cm/day. Verified. Plotting height against time gives a curve whose steepness shows rate.
4. Factors affecting growth: food/nutrients, water, light (plants), temperature, hormones (growth hormone, auxins in plants), disease, heredity.

**Labelled diagram 1 — sigmoid growth curve:**
```text
  size |                    ____________ adult plateau
       |                 __/
       |               _/  adolescent spurt
       |            __/
       |        ___/  childhood (slow)
       |     __/ infancy (fast)
       |____/________________________ age
```

**Labelled diagram 2 — mitosis stages (outline):**
```text
  interphase -> prophase -> metaphase -> anaphase -> telophase
  DNA copied    chromosomes  chromosomes  chromatids  two nuclei
                condense     line up at   pulled to   form; cell
                             equator      poles       divides
  Result: 2 daughter cells, same chromosome number as parent
```

Mitosis and meiosis:
1. Chromosomes carry genes (DNA). Human body cells have 46 chromosomes (diploid, 2n); gametes (sperm/egg) have 23 (haploid, n). Worked example: a cell with 8 chromosomes dividing by mitosis gives daughter cells with 8 each; by meiosis gametes have 4 each. Verified halving.
2. Mitosis: one division, two genetically identical daughter cells with same chromosome number. Occurs in growth, repair/replacement and asexual reproduction. Stages in outline: prophase (chromosomes condense, nuclear membrane breaks), metaphase (chromosomes line up at equator), anaphase (chromatids pulled to opposite poles), telophase (two nuclei form), cytokinesis (cytoplasm divides; cell plate in plants).
3. Meiosis: two divisions, four daughter cells with half chromosome number, genetically varied. In animals it occurs in reproductive organs to make gametes; in plants it produces spores in anthers/ovules (gametes then form by mitosis). It restores diploid number at fertilisation (23 + 23 = 46 in humans) and creates variation for evolution/adaptation.
4. Differentiation: daughter cells specialise (muscle, nerve, xylem) by switching genes on/off; meristems (root/shoot tips) keep dividing for plant growth; cambium thickens stems.
5. Asexual reproduction (binary fission in Amoeba/bacteria, budding in yeast/Hydra, vegetative propagation in yam/stem cuttings) produces identical offspring quickly; sexual reproduction combines gametes from two parents, giving variation but slower.

| Feature | Mitosis | Meiosis |
|---|---|---|
| Divisions | One | Two |
| Daughter cells | 2, identical | 4, varied |
| Chromosome number | Same as parent (2n→2n) | Halved (2n→n) |
| Where/purpose | Growth, repair, asexual | Gamete formation |

Summary: Growth is permanent increase in size/mass with sigmoid patterns; mitosis gives identical diploid cells for growth/repair, meiosis gives varied haploid gametes for sexual reproduction.

Practice:
1. Distinguish growth from development.
2. A plant grows 15 cm to 27 cm in 4 days. Calculate average rate.
3. Compare mitosis and meiosis (divisions, cells, chromosome number).
4. Why must gametes be haploid?

Answers:
1. Growth: permanent increase in size/mass. Development: growth + differentiation/specialisation.
2. (27 − 15) ÷ 4 = 3 cm/day.
3. As table above.
4. So fertilisation restores diploid number (23 + 23 = 46) instead of doubling each generation.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/diagram questions under timed conditions", "Timed mock and review", "Mock paper, graph paper"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory/diagram paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — cell, nutrition, transport, respiration, excretion, growth

Meaning: Revision week. No new topic. Students revise diagrams, definitions, equations and calculations from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Cell (Week 1): labelled plant/animal cells, organelle functions, magnification. Diagram drill: draw large, pencil, ruled label lines, labels horizontal, title.
2. Movement of substances (Week 2): diffusion/osmosis/active transport table, turgid/plasmolysed, percentage change, surface-area ratio.
3. Photosynthesis/digestion (Weeks 3–4): equation, starch test steps, leaf adaptations; nutrients, deficiency diseases, enzymes, villi.
4. Transport (Weeks 5–6): xylem/phloem, transpiration factors/rate; heart route, vessels, blood components, pulse.
5. Respiration/excretion/growth (Weeks 7–9): aerobic/anaerobic equations, breathing mechanism, alveoli; nephron/ADH/skin; growth curves, mitosis vs meiosis.
6. Exam technique: read question fully, note command words (state, explain, distinguish, calculate), show working with units, allocate time by marks, attempt all sections, label diagrams fully — unlabelled diagrams earn little.

**Labelled diagram 1 — revision concept map:**
```text
                    [ CELL ]
                   /   |    \
          diffusion  osmosis  active transport
              |        |           |
        [NUTRITION] [TRANSPORT] [RESPIRATION]
              \        |           /
               [EXCRETION]--[GROWTH/DIVISION]
```

**Labelled diagram 2 — answer layout for theory:**
```text
  Q3(a) Definition ................ (2 marks)
  Q3(b) Diagram (large, labelled) . (5 marks)
  Q3(c) Explanation, point by point (6 marks)
  Q3(d) Calculation: formula -> substitution -> answer + unit
```

Mock examination (original, past-question-style; 1 hour):
Objective (choose one):
1. Which organelle releases energy? A. Nucleus B. Mitochondrion C. Ribosome D. Vacuole
2. Plasmolysis occurs when a plant cell is placed in: A. pure water B. isotonic solution C. concentrated solution D. oil
3. The end product of starch digestion is: A. maltose B. glucose C. glycerol D. amino acid
4. Which vessel carries oxygenated blood to the heart? A. Aorta B. Vena cava C. Pulmonary artery D. Pulmonary vein
5. Anaerobic respiration in yeast produces: A. lactic acid B. ethanol and CO₂ C. glucose D. oxygen
Theory:
6. (a) Draw and label a plant cell (5 marks). (b) State functions of chloroplast, cell wall and vacuole (3 marks).
7. (a) Write the equation for photosynthesis (2 marks). (b) Describe the starch test (5 marks).
8. (a) Distinguish arteries from veins (4 marks). (b) Pulse is 22 beats in 15 s; calculate rate (2 marks).
9. Explain urine formation and ADH control (8 marks).

Answers/marking guide:
1. B. 2. C. 3. B. 4. D. 5. B.
6. Diagram with wall, membrane, cytoplasm, nucleus, chloroplast, large vacuole, mitochondria labelled; functions as Week 1.
7. 6CO₂ + 6H₂O —(light, chlorophyll)→ C₆H₁₂O₆ + 6O₂; boil in water, decolourise in ethanol (water bath), rinse, iodine blue-black = starch.
8. Wall/lumen/valves/pressure/direction; 22 × 4 = 88 beats/min.
9. Ultrafiltration, selective reabsorption, ADH/osmoregulation as Week 8.

| Week | Must-know diagram | Must-know calculation/equation |
|---|---|---|
| 1–2 | Plant/animal cell; osmosis | Magnification; % change; SA:V |
| 3–4 | Leaf section; villus | Photosynthesis equation |
| 5–6 | Transpiration stream; heart | Transpiration rate; pulse rate |
| 7–9 | Alveolus; nephron; growth curve | Respiration equations; growth rate |

Summary: Weeks 1–9 build from cell to systems; success in WAEC/NECO Biology rests on accurate labelled diagrams, precise definitions/equations and shown calculations with units.

Practice: Complete the mock above under timed conditions, then mark strictly with the guide and redo every diagram that lost label marks.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'biology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'physics', 'Physics', 'science', 7, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary Physics, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Physics.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical/alternative-to-practical requirements, constants and permitted materials from the current syllabus.\n- **Units/sign conventions:** SI throughout; temperatures for gas laws in kelvin (K = °C + 273); lens/mirror sign convention must match the school''s taught convention — state it before Week 7.\n- **Calculations verified** in this source; students must show formula → substitution → answer with unit. Graphs: title, labelled axes with units, suitable scale, plotted points, best-fit line, gradient with units where required.\n- **Safety ceiling:** student circuits low-voltage only; heating/steam teacher-directed; no mains experiments.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Work, energy and power', '["1", "Work, energy and power", "Calculate work, KE, PE, power; apply conservation of energy", "Calculations; energy-change diagrams", "Calculators, charts"]'::jsonb, '- **Week 1 — Work/energy/power:** W = Fs, KE = ½mv², PE = mgh, P = W/t, conservation. Activities: Calculations. Resources: Calculators.', 'TOPIC: Work, energy and power

Meaning: Work is done when a force moves its point of application in the direction of the force. Energy is the ability to do work. Power is the rate of doing work.

Work and forms of energy:
1. Work done W = force F × distance moved in direction of force s. Unit: joule (J); 1 J = 1 N·m. If force and movement are perpendicular (e.g. carrying a load horizontally, centripetal force), no work is done by that force. Worked example: force 50 N moves a box 4 m; W = 50 × 4 = 200 J. Verified.
2. Forms of energy: kinetic (motion), gravitational potential (height), elastic potential (stretched/compressed), chemical, electrical, heat (thermal), light, sound, nuclear. Energy changes form but total is conserved.
3. Kinetic energy KE = ½mv² (m in kg, v in m/s, KE in J). Worked example: mass 2 kg at 10 m/s; KE = ½ × 2 × 10² = 100 J. Verified.
4. Gravitational potential energy PE = mgh (g = 10 m/s²). Worked example: 5 kg raised 3 m; PE = 5 × 10 × 3 = 150 J. Verified.
5. Principle of conservation of energy: energy cannot be created or destroyed, only changed from one form to another; total energy remains constant. A falling ball: PE → KE; at ground (no air resistance) KE gained = PE lost. Worked example: 1 kg falls 5 m, PE lost = 1 × 10 × 5 = 50 J, so KE at ground = 50 J, speed from ½v² = 50 → v² = 100 → v = 10 m/s. Verified.
6. Work–energy: work done by resultant force = change in KE. Friction wastes energy as heat/sound, so machines/engines are never 100% efficient.

**Labelled diagram 1 — work done:**
```text
        F = 50 N
   [ BOX ] ------------>  moves s = 4 m
   ================= ground
   W = F x s = 50 x 4 = 200 J
```

**Labelled diagram 2 — energy change (falling ball / pendulum):**
```text
   PE max (top)        KE max (bottom)       PE max (top)
      o                      o                    o
       \                    / \                  /
        \______ swing _____/   \______ swing ___/
   PE -> KE as it falls; KE -> PE as it rises; total constant
```

Power and efficiency:
1. Power P = work done ÷ time taken = energy transferred ÷ time. Unit: watt (W); 1 W = 1 J/s. Also P = F × v for steady motion. Worked example: 600 J in 20 s; P = 600 ÷ 20 = 30 W. A machine lifting 100 kg through 5 m in 10 s: work = 100 × 10 × 5 = 5000 J, power = 5000 ÷ 10 = 500 W. Verified.
2. Efficiency = (useful energy output ÷ total energy input) × 100%. Worked example: input 1000 J, useful 700 J; efficiency = 70%, wasted 300 J as heat/sound. Verified.
3. Human power is roughly 50–100 W sustained; a car engine is tens of kilowatts (1 kW = 1000 W); electrical energy is also measured in kilowatt-hours (kWh) for billing (Week 9).

| Quantity | Formula | SI unit |
|---|---|---|
| Work | W = Fs | joule (J) |
| Kinetic energy | KE = ½mv² | joule (J) |
| Potential energy | PE = mgh | joule (J) |
| Power | P = W/t = Fv | watt (W) |

Summary: W = Fs, KE = ½mv², PE = mgh, P = W/t; energy is conserved through changes of form, with friction wasting some as heat.

Practice:
1. Force 80 N moves a trolley 5 m. Calculate work done.
2. Mass 4 kg moves at 5 m/s. Calculate KE.
3. A 2 kg stone is 10 m high (g = 10). Calculate PE and its speed just before hitting ground (ignore air).
4. Machine does 2400 J in 40 s. Calculate power.

Answers:
1. 80 × 5 = 400 J.
2. ½ × 4 × 25 = 50 J.
3. PE = 2 × 10 × 10 = 200 J; ½ × 2 × v² = 200 → v² = 200 → v ≈ 14.1 m/s.
4. 2400 ÷ 40 = 60 W.'),
(2, 'Simple machines', '["2", "Simple machines", "Calculate MA, VR, efficiency for lever/pulley/inclined plane/screw", "Lever/pulley practical", "Levers, pulleys, loads, rulers"]'::jsonb, '- **Week 2 — Machines:** MA, VR, efficiency, lever, pulley, inclined plane, screw, wheel/axle. Activities: Practical. Resources: Pulleys, loads.', 'TOPIC: Simple machines — MA, VR and efficiency

Meaning: A machine makes work easier by changing the size or direction of a force. Effort is the force applied; load is the force overcome.

MA, VR and efficiency:
1. Mechanical advantage MA = load ÷ effort (no unit). MA > 1 means load larger than effort.
2. Velocity ratio VR = distance moved by effort ÷ distance moved by load (no unit). VR is fixed by machine geometry.
3. Efficiency = (MA ÷ VR) × 100% = (useful work output ÷ work input) × 100%. Efficiency is always below 100% because friction wastes work. Worked example: load 400 N, effort 100 N, MA = 4. If VR = 5, efficiency = 4/5 × 100 = 80%. Verified.
4. Work input = effort × effort distance; work output = load × load distance. Ideal machine (no friction): MA = VR, efficiency 100% — never achieved in practice.

**Labelled diagram 1 — lever (classes):**
```text
  Class 1:  LOAD v     ^ FULCRUM     v EFFORT   (see-saw, crowbar)
            --------^----------------
  Class 2:  ^ FULCRUM   LOAD v     EFFORT ^     (wheelbarrow)
            ^------------------------
  Class 3:  ^ FULCRUM   EFFORT ^   LOAD v       (fishing rod, tweezers)
            ^------------------------
  Moment: effort x effort arm = load x load arm (balanced)
```

**Labelled diagram 2 — pulley systems:**
```text
   single fixed pulley      block and tackle (4 ropes)
      ___                      ___  ___
     /   \  effort down       /   \/   \   VR = number of ropes
    |  O  |  load up         |  [LOAD] |  supporting load
     \___/                    \_______/   effort = load/VR (ideal)
     VR = 1, MA ~ 1           VR = 4
```

Types of simple machines:
1. Lever: rigid bar turning about fulcrum. Principle of moments: effort × effort arm = load × load arm when balanced. Worked example: load 300 N at 0.5 m from fulcrum, effort at 1.5 m; effort = 300 × 0.5 ÷ 1.5 = 100 N. MA = 300 ÷ 100 = 3, VR = 1.5 ÷ 0.5 = 3 (ideal). Verified.
2. Pulley: single fixed pulley changes direction, VR = 1. Single movable pulley VR = 2. Block and tackle VR = number of rope sections supporting the movable block/load.
3. Inclined plane (ramp): VR = length of slope ÷ vertical height. Worked example: slope 5 m, height 1 m, VR = 5; ideal effort for 500 N load = 500 ÷ 5 = 100 N. With friction effort is larger, MA < VR. Verified.
4. Screw: VR = circumference turned by effort (2π × handle radius) ÷ pitch (distance between threads). Wheel and axle: VR = radius of wheel ÷ radius of axle. Wedge is a moving inclined plane (knife, axe).
5. Uses and care: lubricate moving parts to reduce friction and raise efficiency; machines do not multiply energy — smaller effort moves through larger distance.

| Machine | VR formula | Example |
|---|---|---|
| Lever | Effort arm ÷ load arm | Crowbar, wheelbarrow |
| Pulley system | Ropes supporting load | Block and tackle |
| Inclined plane | Slope length ÷ height | Ramp, screw thread |
| Wheel and axle | Wheel radius ÷ axle radius | Door knob, steering wheel |

Summary: MA = load/effort, VR = effort distance/load distance, efficiency = MA/VR × 100% (<100% due to friction); levers, pulleys, ramps, screws and wheel-and-axle trade force for distance.

Practice:
1. Load 600 N, effort 150 N, VR = 5. Calculate MA and efficiency.
2. Lever: load 200 N at 0.4 m, effort arm 1.6 m. Find effort (ideal).
3. Ramp 6 m long, 1.5 m high. Find VR and ideal effort for 800 N load.
4. Why can efficiency never reach 100%?

Answers:
1. MA = 600 ÷ 150 = 4; efficiency = 4/5 × 100 = 80%.
2. Effort = 200 × 0.4 ÷ 1.6 = 50 N.
3. VR = 6 ÷ 1.5 = 4; effort = 800 ÷ 4 = 200 N.
4. Friction (and weight of moving parts) wastes work as heat/sound.'),
(3, 'Temperature and thermal expansion', '["3", "Temperature and thermal expansion", "Convert °C/K; explain thermometers and expansion effects", "Thermometer reading; expansion demos", "Thermometers, bimetallic strip"]'::jsonb, '- **Week 3 — Temperature/expansion:** Scales, thermometers, linear/superficial/cubical expansion, anomalous expansion of water. Activities: Demos. Resources: Thermometers.', 'TOPIC: Heat I — temperature and expansion

Meaning: Temperature measures how hot a body is (average kinetic energy of its particles). Heat is thermal energy transferred from hotter to colder body. They are not the same: a bath of warm water has more heat energy than a cup of boiling water, but lower temperature.

Temperature scales and thermometers:
1. Celsius scale: 0 °C melting ice, 100 °C boiling water at standard pressure. Kelvin (SI): K = °C + 273; 0 K (−273 °C, more precisely −273.15 °C; use 273 unless a paper states 273.15) is absolute zero, where particle motion is minimum. Worked examples: 27 °C = 300 K; 373 K = 100 °C. Verified.
2. Liquid-in-glass thermometer uses expansion of mercury/alcohol in a capillary. Clinical thermometer has a constriction keeping the reading; range about 35–42 °C. Thermocouple and resistance thermometers measure wide ranges electrically.
3. Fixed points calibrate a thermometer. Worked example: a thermometer reads 5 units in melting ice and 105 units in steam; a liquid reads 45 units. Temperature = (45 − 5) ÷ (105 − 5) × 100 = 40 °C. Verified.
4. Heat transfer reminder: conduction (solids, particle vibration/free electrons), convection (fluids, density currents), radiation (electromagnetic waves, no medium; dull black surfaces absorb/emit best, shiny surfaces reflect). Vacuum flask reduces all three.

**Labelled diagram 1 — liquid-in-glass thermometer:**
```text
        | |  capillary tube (narrow bore)
        |-|  <- liquid thread rises with temperature
        | |
       /   \  glass stem with scale (deg C)
      (  O  ) bulb (mercury/alcohol) — thin glass, quick response
```

**Labelled diagram 2 — bimetallic strip:**
```text
   straight at room temperature:
   brass =========================
   iron  =========================
   heated: brass expands more, strip bends towards iron
            .-~~~~~~~~~~~
         .-''   (brass outside of curve)
   used in thermostat/fire alarm (switches circuit)
```

Thermal expansion:
1. Solids, liquids and gases expand on heating (particles vibrate/move more, average separation increases) and contract on cooling. Gases expand most, solids least, for the same temperature rise.
2. Linear expansivity α: change in length ΔL = α × L × Δθ. Worked example: steel rod 2 m, α = 12 × 10⁻⁶ /°C, heated 50 °C; ΔL = 12×10⁻⁶ × 2 × 50 = 0.0012 m = 1.2 mm. Verified. Superficial expansivity ≈ 2α, cubical ≈ 3α for solids.
3. Applications/problems: gaps in railway lines/bridges (expansion joints), sagging/loosely strung electric cables, bimetallic thermostat, shrink-fitting metal rims, glass cracking with sudden hot water (uneven expansion), mercury thermometer.
4. Anomalous expansion of water: water contracts from 0 °C to 4 °C, then expands above 4 °C; maximum density at 4 °C. Ice (less dense) floats, insulating pond life below in cold climates; burst pipes when water freezes and expands.

| Quantity | Symbol/unit | Note |
|---|---|---|
| Temperature | θ, °C or K | K = °C + 273 |
| Heat energy | Q, joule | Transferred hot → cold |
| Linear expansivity | α, /°C | ΔL = αLΔθ |

Summary: Temperature (K = °C + 273) differs from heat energy; thermometers use expansion or electrical properties; expansion is allowed for in rails/cables, used in thermostats, and water is anomalous with maximum density at 4 °C.

Practice:
1. Convert (a) 0 °C (b) 100 °C (c) −273 °C to kelvin.
2. Thermometer reads 10 in ice, 110 in steam, 60 in a liquid. Find liquid temperature.
3. Copper rod 1 m, α = 17 × 10⁻⁶ /°C, heated 100 °C. Find expansion.
4. Why are gaps left between railway rails?

Answers:
1. (a) 273 K (b) 373 K (c) 0 K.
2. (60 − 10) ÷ (110 − 10) × 100 = 50 °C.
3. ΔL = 17×10⁻⁶ × 1 × 100 = 0.0017 m = 1.7 mm.
4. To allow expansion on hot days without buckling.'),
(4, 'Quantity of heat: specific and latent heat', '["4", "Quantity of heat: specific and latent heat", "Use Q = mcΔθ and Q = mL; solve calorimetry mixtures", "Calorimetry practical", "Calorimeters, balances, heaters"]'::jsonb, '- **Week 4 — Heat quantity:** Specific heat capacity, latent heat, calorimetry, heating/cooling curves. Activities: Calorimetry. Resources: Calorimeters.', 'TOPIC: Heat II — Q = mcΔθ and Q = mL

Meaning: The quantity of heat needed to raise temperature depends on mass, substance and temperature change. During melting/boiling, heat changes state at constant temperature (latent heat).

Specific heat capacity:
1. Specific heat capacity c is heat needed to raise 1 kg of a substance by 1 °C (1 K). Unit J/(kg·°C). Water c = 4200 J/(kg·°C) — high, so water is good for cooling/heating and moderates climate. Metals have low c (aluminium ≈ 900, iron ≈ 450).
2. Heat gained/lost Q = m × c × Δθ (Δθ = temperature change). Worked example: 2 kg water heated 20 °C to 70 °C, Δθ = 50; Q = 2 × 4200 × 50 = 420,000 J = 420 kJ. Verified.
3. Calorimetry (method of mixtures): heat lost by hot body = heat gained by cold body + calorimeter (ignore losses). Worked example: 0.5 kg water at 80 °C mixed with 0.5 kg at 20 °C (same c): final θ satisfies 0.5(80 − θ) = 0.5(θ − 20) → θ = 50 °C. Verified.
4. Electrical method: energy supplied VIt = mcΔθ (+ losses). Worked example: heater 100 W for 420 s supplies 42,000 J; heating 0.5 kg water: Δθ = 42,000 ÷ (0.5 × 4200) = 20 °C (ideal, no losses). Verified.

**Labelled diagram 1 — heating curve of water:**
```text
  temp |                    ______ steam (100 C, latent)
       |                   /
       |            ______/  boiling at 100 C (Q = mL)
       |           /
       |     _____/  warming water (Q = mc dTheta)
       |    / melting at 0 C (Q = mL)
       |___/________________________ time / heat supplied
         ice warming
```

**Labelled diagram 2 — calorimeter:**
```text
        thermometer   stirrer
            |           |
         ___|___________|___
        |  water + metal    |  lagged copper calorimeter
        |  (insulated lid)  |  heat lost = heat gained
         \_________________/
```

Latent heat and change of state:
1. Specific latent heat L is heat needed to change state of 1 kg at constant temperature. Q = mL. Latent heat of fusion (melting) ice ≈ 336,000 J/kg; vaporisation (boiling) water ≈ 2,260,000 J/kg.
2. Worked example: melt 0.5 kg ice at 0 °C: Q = 0.5 × 336,000 = 168,000 J. Then warm the water to 20 °C: Q = 0.5 × 4200 × 20 = 42,000 J. Total = 210,000 J. Verified.
3. During melting/boiling temperature stays constant because heat breaks bonds/separates particles (potential energy rises) instead of increasing particle kinetic energy. Cooling curves show flat sections at freezing/condensing points; supercooling may occur.
4. Applications: sweating cools by evaporation (latent heat taken from skin), steam burns are severe (large latent heat released on condensing), ice keeps drinks/food cold while melting, pressure cooker raises boiling point.

| Formula | Meaning | Water value |
|---|---|---|
| Q = mcΔθ | Heating without state change | c = 4200 J/(kg·°C) |
| Q = mL (fusion) | Melting/freezing | L ≈ 336,000 J/kg |
| Q = mL (vaporisation) | Boiling/condensing | L ≈ 2,260,000 J/kg |

Summary: Q = mcΔθ for temperature change and Q = mL for change of state at constant temperature; calorimetry balances heat lost against heat gained.

Practice:
1. Heat needed to warm 3 kg water by 10 °C? (c = 4200)
2. 1 kg aluminium (c = 900) heated 20 °C to 120 °C. Find Q.
3. Heat to melt 2 kg ice at 0 °C? (L = 336,000 J/kg)
4. Why does temperature stay constant while ice melts?

Answers:
1. 3 × 4200 × 10 = 126,000 J.
2. Δθ = 100; Q = 1 × 900 × 100 = 90,000 J.
3. 2 × 336,000 = 672,000 J.
4. Heat breaks bonds between particles (latent heat) instead of raising kinetic energy/temperature.'),
(5, 'Gas laws', '["5", "Gas laws", "Apply Boyle, Charles, pressure law and combined gas equation", "Calculations; P–V and V–T graphs", "Graph paper, syringes (teacher)"]'::jsonb, '- **Week 5 — Gas laws:** Boyle, Charles, pressure law, combined equation, absolute zero. Activities: Graphs/calculations. Resources: Graph paper.', 'TOPIC: Boyle''s, Charles''s and pressure laws

Meaning: Gas pressure comes from molecules colliding with container walls. For a fixed mass of gas, pressure, volume and absolute temperature are linked by the gas laws. Temperatures must be in kelvin.

The three laws:
1. Boyle''s law: at constant temperature, pressure is inversely proportional to volume: P₁V₁ = P₂V₂. Worked example: gas 200 cm³ at 100 kPa compressed to 50 cm³ at same temperature; P₂ = 100 × 200 ÷ 50 = 400 kPa. Verified. Graph P against V is a curve; P against 1/V is a straight line through origin.
2. Charles''s law: at constant pressure, volume is directly proportional to absolute temperature: V₁/T₁ = V₂/T₂. Worked example: 300 cm³ at 27 °C (300 K) heated to 127 °C (400 K) at constant pressure; V₂ = 300 × 400 ÷ 300 = 400 cm³. Verified.
3. Pressure law: at constant volume, pressure is directly proportional to absolute temperature: P₁/T₁ = P₂/T₂. Worked example: tyre air 200 kPa at 300 K heated to 330 K; P₂ = 200 × 330 ÷ 300 = 220 kPa. Verified.
4. Combined gas equation: P₁V₁/T₁ = P₂V₂/T₂ (fixed mass). Worked example: 100 kPa, 600 cm³, 300 K changed to 200 kPa, 400 K; V₂ = P₁V₁T₂ ÷ (T₁P₂) = 100 × 600 × 400 ÷ (300 × 200) = 400 cm³. Verified.
5. Absolute zero (−273 °C, 0 K) is found by extrapolating V–T or P–T graphs to zero volume/pressure. Real gases liquefy before reaching it.

**Labelled diagram 1 — Boyle''s law graph:**
```text
  P |*
    | *
    |  *
    |   **          P inversely proportional to V
    |     ****      (constant temperature)
    |______________ V
  P against 1/V: straight line through origin
```

**Labelled diagram 2 — Charles''s law / absolute zero:**
```text
  V |              /
    |            /
    |          /    V proportional to T (kelvin)
    |        /
    |______/________________ T
        -273 C   0 C     extrapolation meets -273 C = 0 K
```

Kinetic theory explanation and applications:
1. Heating a gas makes molecules move faster: at constant volume they hit walls harder/more often, pressure rises; at constant pressure gas expands. Compressing at constant temperature crowds molecules, collisions more frequent, pressure rises.
2. Applications: bicycle pump (compression raises pressure), aerosol cans must not be heated (pressure law — explosion risk), hot-air balloon (heated air expands, density falls, rises), breathing (chest expansion lowers pressure, air enters), syringe/vacuum effects.
3. Pressure units: pascal Pa = N/m²; 1 kPa = 1000 Pa; atmospheric pressure ≈ 101 kPa. Volume: 1 m³ = 1000 dm³ = 1,000,000 cm³. Keep consistent units in ratios.

| Law | Constant | Relation |
|---|---|---|
| Boyle | Temperature | P₁V₁ = P₂V₂ |
| Charles | Pressure | V₁/T₁ = V₂/T₂ |
| Pressure | Volume | P₁/T₁ = P₂/T₂ |
| Combined | Mass | P₁V₁/T₁ = P₂V₂/T₂ |

Summary: For fixed mass, P₁V₁/T₁ = P₂V₂/T₂ with T in kelvin; Boyle, Charles and pressure laws are its special cases, explained by molecular collisions.

Practice:
1. Gas 500 cm³ at 80 kPa compressed to 200 cm³ (constant T). Find pressure.
2. 240 cm³ at 0 °C heated to 91 °C at constant pressure. Find volume. (273 K → 364 K)
3. Pressure 150 kPa at 300 K, volume constant, heated to 360 K. Find pressure.
4. Why must temperature be in kelvin in gas laws?

Answers:
1. P₂ = 80 × 500 ÷ 200 = 200 kPa.
2. V₂ = 240 × 364 ÷ 273 = 320 cm³. Verified: 364/273 = 4/3.
3. P₂ = 150 × 360 ÷ 300 = 180 kPa.
4. Proportionality holds only from absolute zero; Celsius zero is arbitrary.'),
(6, 'Waves and sound', '["6", "Waves and sound", "Use v = fλ; explain echo, resonance, sound properties", "Slinky/ripple observations; echo sums", "Slinky, tuning forks"]'::jsonb, '- **Week 6 — Waves/sound:** Wave terms, v = fλ, reflection/echo, speed of sound, resonance. Activities: Observations/sums. Resources: Slinky, forks.', 'TOPIC: Wave motion and sound

Meaning: A wave transfers energy without transferring matter. Mechanical waves (sound, water) need a medium; electromagnetic waves (light, radio) travel through vacuum.

Wave terms and equation:
1. Transverse waves: vibration perpendicular to travel (light, water surface, rope). Longitudinal waves: vibration parallel to travel, with compressions and rarefactions (sound).
2. Terms: amplitude A (maximum displacement, relates to loudness/brightness), wavelength λ (distance between successive crests/compressions), frequency f (waves per second, hertz Hz), period T = 1/f, speed v = fλ. Worked example: f = 50 Hz, λ = 6 m; v = 50 × 6 = 300 m/s. Sound in air ≈ 340 m/s: a 170 Hz note has λ = 340 ÷ 170 = 2 m. Verified.
3. Wave behaviours: reflection (echo, mirror), refraction (speed/direction change), diffraction (spreading through gaps/round obstacles — more when gap ≈ λ), interference (constructive/destructive superposition).
4. Electromagnetic spectrum in order: radio, microwave, infrared, visible light, ultraviolet, X-rays, gamma rays — all travel at 3 × 10⁸ m/s in vacuum, frequency increases along the list.

**Labelled diagram 1 — transverse wave:**
```text
        crest       crest
         /\          /\
        /  \        /  \
  -----/----\------/----\----- equilibrium
            \    /
             \__/ trough
        |<-- wavelength lambda -->|
        amplitude = crest height above equilibrium
```

**Labelled diagram 2 — longitudinal wave (sound):**
```text
  compression   rarefaction   compression
  ||||||        .  .  .       ||||||
  ||||||        .  .  .       ||||||   ---> direction of travel
  |<------ wavelength ------>|
  particles vibrate parallel to travel
```

Sound properties:
1. Sound is produced by vibrating objects, needs a material medium (no sound in vacuum), travels fastest in solids, then liquids, slowest in gases. Speed in air ≈ 340 m/s, increases with temperature.
2. Pitch depends on frequency (higher f, higher pitch); loudness on amplitude (and distance); quality/timbre on waveform/harmonics. Human hearing range about 20 Hz–20,000 Hz; ultrasound above 20 kHz (medical scans, SONAR), infrasound below 20 Hz.
3. Echo is reflected sound. Worked example: shout returns from a cliff after 2 s; distance = (340 × 2) ÷ 2 = 340 m (sound travels there and back). Verified. SONAR/echo-sounding measures sea depth the same way.
4. Resonance: an object vibrates with large amplitude when driven at its natural frequency (tuning fork on resonance box, swing pushed in time). Musical instruments: strings (pitch raised by shorter, tighter, thinner string), air columns in pipes/flutes, membranes in drums.
5. Noise pollution damages hearing; ear protection, distance and barriers reduce it. Reverberation in halls is controlled by soft absorbent materials.

| Property | Depends on | Unit/note |
|---|---|---|
| Pitch | Frequency | Hz; 20–20,000 Hz audible |
| Loudness | Amplitude | Decibel scale for intensity level |
| Wave speed | v = fλ | Sound in air ≈ 340 m/s |

Summary: v = fλ links speed, frequency and wavelength; sound is longitudinal, needs a medium, reflects as echo, and pitch/loudness follow frequency/amplitude.

Practice:
1. Wave f = 200 Hz, λ = 1.7 m. Find speed.
2. Sound echo returns in 3 s (v = 340 m/s). Find distance to wall.
3. Distinguish transverse from longitudinal waves with examples.
4. A note of 680 Hz in air (340 m/s): find wavelength.

Answers:
1. 200 × 1.7 = 340 m/s.
2. (340 × 3) ÷ 2 = 510 m.
3. Transverse: vibration ⊥ travel (light). Longitudinal: vibration ∥ travel (sound).
4. λ = 340 ÷ 680 = 0.5 m.'),
(7, 'Reflection of light: plane and curved mirrors', '["7", "Reflection of light: plane and curved mirrors", "Apply laws of reflection; draw mirror ray diagrams; use mirror formula", "Ray-box practical", "Ray box, mirrors, protractors"]'::jsonb, '- **Week 7 — Reflection/mirrors:** Laws, plane mirror image, concave/convex mirrors, mirror formula. Activities: Ray diagrams. Resources: Ray box, mirrors.', 'TOPIC: Reflection and mirrors

Meaning: Light travels in straight lines (rectilinear propagation) at 3 × 10⁸ m/s in vacuum, forming shadows and images. Reflection is bouncing of light off a surface.

Laws of reflection and plane mirrors:
1. Laws: angle of incidence = angle of reflection; incident ray, reflected ray and normal all lie in the same plane. Angles are measured from the normal, not the surface.
2. Plane mirror image: virtual (cannot be caught on screen), erect, same size as object, laterally inverted (left–right reversed), as far behind mirror as object is in front. Worked example: object 30 cm in front, image 30 cm behind; object–image distance = 60 cm. Verified.
3. Uses: looking glass, periscope (two plane mirrors at 45°), kaleidoscope, mirror scales to avoid parallax error. Regular reflection (smooth surface) gives clear image; diffuse reflection (rough surface) scatters light — we see objects by diffuse reflection.
4. Pinhole camera: inverted image, smaller pinhole gives sharper but dimmer image; image size grows with screen distance. Magnification = image size ÷ object size = image distance ÷ object distance.

**Labelled diagram 1 — laws of reflection:**
```text
   incident ray \   | normal   / reflected ray
                 \  |        /
                  \ | i = r /
                   \|_____/________ mirror surface
        angle of incidence i = angle of reflection r
```

**Labelled diagram 2 — concave mirror ray diagram:**
```text
     object
       ^  ray parallel to axis -> reflects through F
       | \________________
       |  \               \
  -----+---F-------C-------( concave mirror
       |  /   image (real, inverted)
       v /    ray through C reflects back on itself
  F = principal focus, C = centre of curvature, f = focal length
```

Curved mirrors:
1. Concave (converging) mirror: parallel rays reflect through principal focus F; focal length f = radius of curvature ÷ 2. Image depends on object position: beyond C — real, inverted, diminished (telescope); between C and F — real, inverted, magnified (projector); inside F — virtual, erect, magnified (shaving/make-up mirror, dentist).
2. Convex (diverging) mirror: parallel rays appear to diverge from F behind mirror; image always virtual, erect, diminished with wide field of view — vehicle driving mirrors, shop security mirrors.
3. Mirror formula (real-is-positive convention — confirm school convention): 1/f = 1/v + 1/u; magnification m = v/u = image height/object height. Worked example: concave mirror f = 10 cm, object u = 30 cm; 1/v = 1/10 − 1/30 = 2/30, v = 15 cm, m = 15/30 = 0.5 (real, inverted, half size). Verified.
4. Ray rules: parallel ray → through F (concave) or as if from F (convex); ray through F → parallel after reflection; ray through C → back on itself; ray to pole reflects with i = r.

| Mirror | Image (typical) | Use |
|---|---|---|
| Plane | Virtual, erect, same size | Looking glass, periscope |
| Concave | Real inverted or virtual magnified (inside F) | Shaving mirror, headlamp reflector, telescope |
| Convex | Virtual, erect, diminished, wide view | Driving/security mirror |

Summary: i = r from the normal; plane mirrors give virtual same-size images; concave mirrors converge to F and convex diverge, with 1/f = 1/v + 1/u and m = v/u.

Practice:
1. Ray strikes mirror at 35° to normal. State angle of reflection and angle between incident and reflected rays.
2. Object 20 cm before plane mirror: image position and nature?
3. Concave mirror f = 15 cm, object 30 cm away. Find image distance and magnification.
4. Why is a convex mirror used as a driving mirror?

Answers:
1. r = 35°; between rays = 70°.
2. 20 cm behind mirror; virtual, erect, same size, laterally inverted.
3. 1/v = 1/15 − 1/30 = 1/30, v = 30 cm; m = 30/30 = 1 (real, inverted, same size, at C).
4. Wide field of view; erect diminished image of large area.'),
(8, 'Refraction and lenses', '["8", "Refraction and lenses", "Use Snell''s law, lens formula, magnification; describe eye/camera", "Lens practical; ray diagrams", "Lenses, screens, ray box"]'::jsonb, '- **Week 8 — Refraction/lenses:** Snell, refractive index, total internal reflection, lens formula, eye. Activities: Lens practical. Resources: Lenses, screens.', 'TOPIC: Refraction, total internal reflection and lenses

Meaning: Refraction is bending of light when it passes between media of different optical density because its speed changes. Lenses refract light to form images.

Refraction and refractive index:
1. Light entering a denser medium (air → glass/water) slows and bends towards the normal; leaving to a rarer medium it speeds up and bends away from the normal. Angle in denser medium is smaller.
2. Snell''s law: sin i ÷ sin r = constant = refractive index n (for light from vacuum/air into medium). Also n = speed of light in vacuum ÷ speed in medium; n = real depth ÷ apparent depth. Worked example: i = 45°, r = 30°; n = sin45 ÷ sin30 = 0.707 ÷ 0.500 = 1.41. Verified. Glass n ≈ 1.5, water n ≈ 1.33.
3. Apparent depth: pool bottom looks raised. Worked example: real depth 2.0 m, n = 1.33; apparent depth = 2.0 ÷ 1.33 ≈ 1.5 m. Verified (1.50 m).
4. Total internal reflection: light in denser medium hitting boundary beyond critical angle c reflects completely inside. sin c = 1/n. For glass n = 1.5, sin c = 0.667, c ≈ 42°. Uses: optical fibres (communications, endoscopes), prism binoculars/periscopes, diamond sparkle, mirages (hot air layers).

**Labelled diagram 1 — refraction at a surface:**
```text
   air (rarer)      \  | normal
   incident ray      \ | i
   -------------------+---------------- surface
   glass (denser)     \| r   bends TOWARDS normal (r < i)
                       \
   sin i / sin r = n
```

**Labelled diagram 2 — converging lens ray diagram:**
```text
   object ^   ray parallel -> through F (far side)
          | \__________________
          |  \                 \
  --------+---F-------( lens )--F''---- screen: real inverted image
          |  /   ray through centre: straight on
          v /    ray through F -> parallel after lens
```

Lenses and optical instruments:
1. Converging (convex) lens: thick centre, brings parallel rays to principal focus F; focal length f, power P = 1/f (f in metres, P in dioptres D). Worked example: f = 0.25 m, P = 1 ÷ 0.25 = 4 D. Verified. Diverging (concave) lens: thin centre, spreads rays as if from F; power negative.
2. Lens formula (real-is-positive): 1/f = 1/v + 1/u; magnification m = v/u. Worked example: convex lens f = 10 cm, object u = 30 cm; 1/v = 1/10 − 1/30 = 2/30, v = 15 cm, m = 0.5 — real, inverted, diminished (camera). Object between F and lens gives virtual, erect, magnified image (magnifying glass). Verified.
3. Human eye: cornea + lens focus image on retina; ciliary muscles change lens shape (accommodation); iris controls pupil/light; defects — short sight (myopia, image before retina, corrected by diverging lens), long sight (hypermetropia, image behind retina, converging lens).
4. Instruments: camera (convex lens, real diminished image on film/sensor), projector (object between F and 2F, real magnified image on screen), magnifying glass, microscope and telescope (two convex lenses) in outline. Dispersion: prism splits white light into spectrum (red least bent, violet most) because n varies with colour; rainbow is dispersion in raindrops.

| Lens | Shape | Image uses |
|---|---|---|
| Converging (convex) | Thick centre | Camera, projector, magnifier, long-sight correction |
| Diverging (concave) | Thin centre | Short-sight correction, peephole |

Summary: Snell''s law sin i/sin r = n governs refraction; beyond critical angle total internal reflection occurs; lenses obey 1/f = 1/v + 1/u with power 1/f dioptres.

Practice:
1. Light i = 60°, r = 35° entering glass. Estimate n (sin60 = 0.866, sin35 = 0.574).
2. Real depth 3 m, apparent depth 2.25 m. Find n.
3. Convex lens f = 20 cm, object 30 cm away. Find v and m.
4. State critical angle condition and one use of total internal reflection.

Answers:
1. n = 0.866 ÷ 0.574 ≈ 1.51.
2. n = 3 ÷ 2.25 = 1.33.
3. 1/v = 1/20 − 1/30 = 1/60, v = 60 cm; m = 60/30 = 2 (real, inverted, magnified).
4. Light in denser medium, incidence angle greater than critical angle; optical fibres (or prisms/endoscope).'),
(9, 'Electric charge, current and circuits', '["9", "Electric charge, current and circuits", "Use Q = It, V = IR, series/parallel rules, electrical power", "Low-voltage circuit practical", "Cells, resistors, ammeters/voltmeters"]'::jsonb, '- **Week 9 — Circuits:** Charge, current, p.d., resistance, Ohm, series/parallel, power/energy. Activities: Circuit practical. Resources: Cells, meters.', 'TOPIC: Current electricity I

Meaning: Electric current is rate of flow of charge. A circuit needs a source (cell/battery), conducting path and component; switches and fuses control/protect it. Student practicals use cells/low-voltage DC supply only — never mains electricity.

Charge, current, potential difference and resistance:
1. Charge Q (coulomb C), current I = Q/t (ampere A = C/s). Worked example: 12 C flows in 4 s; I = 3 A. A current of 2 A for 60 s transfers Q = It = 120 C. Verified.
2. Potential difference (voltage) V is energy transferred per unit charge: V = W/Q (volt = J/C). A 6 V battery gives 6 J to each coulomb. Electromotive force (e.m.f.) is energy supplied per coulomb by source.
3. Resistance R opposes current: R = V/I (ohm Ω). Ohm''s law: current through a metallic conductor is proportional to p.d. across it at constant temperature — V = IR, straight-line V–I graph through origin. Worked example: 12 V across 4 Ω; I = 12 ÷ 4 = 3 A. Verified.
4. Resistance depends on length (longer, more), cross-sectional area (thicker, less), material (resistivity) and temperature (metals: hotter, more). Resistors in series: R = R₁ + R₂ (same current, voltages add). In parallel: 1/R = 1/R₁ + 1/R₂ (same voltage, currents add). Worked example: 6 Ω and 3 Ω in parallel: 1/R = 1/6 + 1/3 = 1/2, R = 2 Ω. In series R = 9 Ω. Verified.

**Labelled diagram 1 — simple circuit:**
```text
      + ----[ switch ]----[ lamp ]----+
      |                               |
   [ cell ]                        ( A ) ammeter in series
      |                               |
      - ------------------------------+
      voltmeter ( V ) connected ACROSS lamp (parallel)
```

**Labelled diagram 2 — series vs parallel:**
```text
   SERIES:  --[R1]--[R2]--   same current; R = R1 + R2
   PARALLEL: --+--[R1]--+--  same voltage; 1/R = 1/R1 + 1/R2
               +--[R2]--+
```

Electrical power, energy and safety:
1. Electrical power P = VI = I²R = V²/R (watt). Energy E = Pt = VIt (joule); billing unit kilowatt-hour: 1 kWh = 1000 W × 3600 s = 3.6 × 10⁶ J. Worked example: 60 W lamp for 5 h uses 60 × 5 = 300 Wh = 0.3 kWh. A 2 kW heater for 3 h uses 6 kWh. Verified.
2. Worked circuit: 12 V battery, 6 Ω and 3 Ω in parallel (R = 2 Ω above): total current I = 12 ÷ 2 = 6 A; branch currents 12÷6 = 2 A and 12÷3 = 4 A (sum 6 A). Power = VI = 12 × 6 = 72 W. Verified.
3. Ammeter: low resistance, connected in series. Voltmeter: high resistance, connected in parallel across component. Cells in series add e.m.f.; identical cells in parallel keep e.m.f., supply current longer.
4. Safety: fuse melts/breaks circuit if current too large; earth wire and insulation protect users; never overload sockets, touch mains with wet hands, or use damaged cables. Heating effect of current is used in heaters, kettles, fuses and filament lamps; chemical effect in electrolysis/electroplating; magnetic effect in motors/bells (outline).

| Quantity | Formula | Unit |
|---|---|---|
| Current | I = Q/t | ampere (A) |
| Resistance | R = V/I | ohm (Ω) |
| Power | P = VI | watt (W) |
| Energy | E = VIt | joule (J); kWh for billing |

Summary: I = Q/t, V = IR, series resistances add, parallel reciprocals add, P = VI and E = VIt; meters connect series (ammeter) and parallel (voltmeter), fuses protect circuits.

Practice:
1. Charge 30 C in 10 s: find current.
2. 9 V across 3 Ω resistor: find current and power.
3. Resistors 4 Ω and 4 Ω: find combined R in (a) series (b) parallel.
4. 100 W bulb used 10 h: energy in kWh?

Answers:
1. 30 ÷ 10 = 3 A.
2. I = 9 ÷ 3 = 3 A; P = 9 × 3 = 27 W.
3. (a) 8 Ω (b) 1/R = 1/4 + 1/4 = 1/2, R = 2 Ω.
4. 0.1 kW × 10 h = 1 kWh.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/calculation/graph questions timed", "Timed mock and review", "Mock paper, graph paper"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — mechanics, heat, waves, optics, circuits

Meaning: Revision week. No new topic. Students revise formulas, diagrams, graphs and calculations from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Mechanics (Weeks 1–2): W = Fs, KE = ½mv², PE = mgh, P = W/t; MA/VR/efficiency, lever moments, pulley/ramp VR.
2. Heat (Weeks 3–4): K = °C + 273, expansion, Q = mcΔθ, Q = mL, calorimetry, heating curves.
3. Gas laws/waves (Weeks 5–6): P₁V₁/T₁ = P₂V₂/T₂ (kelvin), v = fλ, echo distance = vt/2.
4. Optics (Weeks 7–8): i = r, mirror/lens formula 1/f = 1/v + 1/u, m = v/u, Snell sin i/sin r = n, critical angle.
5. Circuits (Week 9): I = Q/t, V = IR, series/parallel R, P = VI, E = VIt/kWh, meter connections.
6. Exam technique: list given data with units, choose formula, substitute, calculate, answer with unit and sensible significant figures; graphs titled with labelled axes/units and best-fit line; ray diagrams with ruler, labelled F/C, arrows on rays.

**Labelled diagram 1 — formula map:**
```text
  [MECHANICS] W=Fs KE=1/2mv2 PE=mgh P=W/t  MA/VR/efficiency
  [HEAT]      Q=mc dTheta  Q=mL  K = C + 273
  [GAS/WAVE]  P1V1/T1=P2V2/T2   v=f lambda   echo vt/2
  [OPTICS]    1/f=1/v+1/u  m=v/u  sin i/sin r=n
  [CIRCUITS]  I=Q/t  V=IR  P=VI  E=VIt
```

**Labelled diagram 2 — graph standard:**
```text
  y (unit) |            /  best-fit straight line
           |         x /
           |       x  /   points plotted as x
           |     x   /
           |______________ x (unit)
     title above; gradient = rise/run with unit
```

Mock examination (original, past-question-style; 1 hour; g = 10 m/s²):
Objective (choose one):
1. Work done by 20 N through 3 m is: A. 6.7 J B. 23 J C. 60 J D. 180 J
2. Machine MA = 3, VR = 4: efficiency is: A. 25% B. 75% C. 100% D. 133%
3. 0 °C equals: A. 0 K B. 100 K C. 273 K D. 373 K
4. Wave speed 340 m/s, frequency 170 Hz: wavelength is: A. 0.5 m B. 2 m C. 170 m D. 57800 m
5. Resistors 2 Ω and 2 Ω in parallel give: A. 0.5 Ω B. 1 Ω C. 2 Ω D. 4 Ω
Theory:
6. (a) 3 kg mass raised 4 m: PE? (2 marks) (b) If dropped, speed at ground ignoring air (3 marks).
7. Gas 400 cm³ at 100 kPa, 300 K compressed to 200 kPa at 300 K: new volume? (4 marks)
8. Convex lens f = 12 cm, object 24 cm away: image distance, magnification, nature (5 marks). Draw ray diagram.
9. (a) 12 V across parallel 4 Ω and 6 Ω: total resistance and current (5 marks). (b) Energy used by 50 W lamp in 2 h in kWh (2 marks).

Answers/marking guide:
1. C (60 J). 2. B (3/4 × 100 = 75%). 3. C. 4. B (340 ÷ 170 = 2 m). 5. B (1/R = 1/2 + 1/2 = 1, R = 1 Ω).
6. PE = 3 × 10 × 4 = 120 J; ½ × 3 × v² = 120, v² = 80, v ≈ 8.9 m/s.
7. V₂ = 100 × 400 ÷ 200 = 200 cm³ (Boyle, T constant).
8. 1/v = 1/12 − 1/24 = 1/24, v = 24 cm, m = 1, real inverted same size.
9. 1/R = 1/4 + 1/6 = 5/12, R = 2.4 Ω; I = 12 ÷ 2.4 = 5 A. Energy = 0.05 × 2 = 0.1 kWh.

| Week | Must-know diagram | Must-know formula |
|---|---|---|
| 1–2 | Lever/pulley | W = Fs; efficiency = MA/VR |
| 3–4 | Heating curve; calorimeter | Q = mcΔθ; Q = mL |
| 5–6 | Gas graphs; wave | P₁V₁/T₁ = P₂V₂/T₂; v = fλ |
| 7–9 | Mirror/lens rays; circuit | 1/f = 1/v + 1/u; V = IR; P = VI |

Summary: Weeks 1–9 link mechanics, heat, gases, waves, optics and circuits through a small set of formulas, ray/circuit diagrams and unit-checked calculations.

Practice: Complete the mock above under timed conditions, then mark strictly and redo any calculation missing formula, substitution or unit.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'physics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'chemistry', 'Chemistry', 'science', 8, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary Chemistry, current WAEC/NECO syllabus, state scheme and timetable before printing.\n- **Textbook named only: Essential Chemistry.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical/alternative-to-practical requirements, periodic table/atomic mass data provided and permitted materials from the current syllabus.\n- **Safety ceiling:** dilute reagents for student work; concentrated acid/alkali, gas preparation with toxic gases and flame tests follow school risk assessment and teacher direction. No tasting, no mouth pipetting.\n- **Calculations verified** with the atomic masses stated above; students show formula → substitution → answer with unit (g, mol, mol/dm³).\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Particulate nature of matter and separation techniques', '["1", "Particulate nature of matter and separation techniques", "Explain states/changes; choose separation method for mixtures", "Separation practicals", "Filters, evaporating dishes, magnets"]'::jsonb, '- **Week 1 — Particles/separation:** States, diffusion, changes of state, filtration, evaporation, distillation, chromatography, magnets, sublimation. Activities: Practicals. Resources: Filters, dishes.', 'TOPIC: Matter, states and separation of mixtures

Meaning: Matter is anything that has mass and occupies space. All matter is made of tiny particles (atoms, molecules, ions) in constant motion. A pure substance has fixed composition/properties; a mixture contains substances not chemically combined and can be separated by physical methods.

States of matter and changes:
1. Solid: particles closely packed in regular arrangement, vibrate about fixed positions; definite shape/volume, incompressible, high density. Liquid: particles close but disordered, slide over each other; definite volume, takes container shape. Gas: particles far apart, move rapidly/randomly; no definite shape/volume, compressible, low density.
2. Changes of state: melting (solid → liquid), freezing, boiling/evaporation (liquid → gas), condensation, sublimation (solid → gas directly, e.g. iodine, ammonium chloride, dry ice). Temperature stays constant during melting/boiling (latent heat breaks particle bonds).
3. Diffusion is spreading of particles from high to low concentration (perfume in air, potassium manganate(VII) colour in water); faster in gases, slower in liquids, negligible in solids; faster at higher temperature — evidence particles move.
4. Element: pure substance of one type of atom (oxygen, iron, sulphur). Compound: two/more elements chemically combined in fixed ratio (water H₂O, sodium chloride NaCl) with new properties. Mixture: variable ratio, properties retained, separated physically (air, seawater, crude oil).

**Labelled diagram 1 — particle arrangements:**
```text
   SOLID          LIQUID           GAS
   o o o o        o  o   o         o           o
   o o o o         o   o  o            o
   o o o o        o o    o      o          o
   regular,       close,         far apart,
   vibrate        slide          move freely
```

**Labelled diagram 2 — filtration:**
```text
        mixture
           \  funnel + filter paper
            \/
         --------  residue (insoluble solid) stays on paper
            |
            v
         [ flask ]  filtrate (clear liquid) passes through
```

Separation techniques:
1. Filtration separates insoluble solid from liquid (sand/water). Evaporation/crystallisation separates soluble solid from solution (salt from seawater; crystallisation gives purer crystals, e.g. copper(II) sulphate). Decantation pours liquid off settled solid.
2. Distillation separates liquid from solution (pure water from seawater) or liquids with different boiling points by fractional distillation (crude oil, air, ethanol/water). Condenser cools vapour to liquid.
3. Chromatography separates dissolved coloured substances (inks, food dyes, leaf pigments) by different solubility/movement on paper; Rf = distance moved by substance ÷ distance moved by solvent front. Worked example: spot moves 4 cm, solvent front 10 cm, Rf = 0.4. Verified.
4. Magnetic separation removes magnetic material (iron filings from sulphur/sand). Sublimation separates subliming solid from non-subliming (iodine/sand, ammonium chloride/sodium chloride). Separating funnel separates immiscible liquids (oil/water). Centrifuging spins dense particles out (blood cells, cream).
5. Purity tests: pure substance melts/boils at sharp fixed temperature; impurities lower melting point and raise boiling point, melting/boiling over a range.

| Mixture | Method | Principle |
|---|---|---|
| Sand + water | Filtration | Insoluble solid retained |
| Salt solution | Evaporation/crystallisation | Water evaporates, salt remains |
| Seawater → pure water | Simple distillation | Boiling/condensing |
| Ink dyes | Paper chromatography | Different movement/Rf |
| Iron + sulphur | Magnet | Iron magnetic |
| Oil + water | Separating funnel | Immiscible, different density |

Summary: Particles explain states, diffusion and changes of state; mixtures are separated physically by filtration, evaporation, distillation, chromatography, magnet, sublimation or separating funnel according to properties.

Practice:
1. Choose a separation method: (a) chalk + water (b) salt solution to get salt (c) iron filings + sand (d) oil + water.
2. Spot moves 6 cm, solvent front 12 cm. Calculate Rf.
3. Distinguish element, compound and mixture with examples.
4. Why does temperature stay constant while ice melts?

Answers:
1. (a) Filtration (b) evaporation/crystallisation (c) magnet (d) separating funnel.
2. Rf = 6 ÷ 12 = 0.5.
3. Element one atom type (Fe); compound chemically combined fixed ratio (H₂O); mixture not combined, variable (air).
4. Heat breaks particle bonds (latent heat) instead of raising particle kinetic energy.'),
(2, 'Atomic structure and isotopes', '["2", "Atomic structure and isotopes", "State protons/neutrons/electrons; write electronic configurations", "Atom diagrams; isotope sums", "Periodic table, charts"]'::jsonb, '- **Week 2 — Atom:** Protons/neutrons/electrons, mass/atomic numbers, isotopes, shells 2,8,8. Activities: Diagrams/sums. Resources: Periodic table.', 'TOPIC: Structure of the atom

Meaning: An atom has a tiny dense nucleus (protons + neutrons) with electrons moving in shells around it. Most of the atom is empty space.

Subatomic particles and numbers:
1. Proton: relative mass 1, charge +1, in nucleus. Neutron: mass 1, charge 0, in nucleus. Electron: mass about 1/1840 (≈ 0), charge −1, in shells.
2. Atomic (proton) number Z = number of protons = number of electrons in neutral atom; it defines the element. Mass (nucleon) number A = protons + neutrons. Neutrons = A − Z. Worked example: sodium Na, Z = 11, A = 23; protons 11, electrons 11, neutrons = 23 − 11 = 12. Verified.
3. Electronic configuration: shells fill 2, 8, 8 (school level for first 20 elements). Examples: carbon (6) = 2,4; oxygen (8) = 2,6; sodium (11) = 2,8,1; chlorine (17) = 2,8,7; calcium (20) = 2,8,8,2. Outer-shell electrons determine chemical properties/valency.
4. Ions form by electron loss/gain: metals lose outer electrons → positive cations (Na → Na⁺ + e⁻, configuration 2,8); non-metals gain → negative anions (Cl + e⁻ → Cl⁻, 2,8,8). Noble-gas configuration is stable.

**Labelled diagram 1 — sodium atom (2,8,1):**
```text
              e-  (outer shell: 1 electron)
           . - - - - .
        /   e- e- e-   \   second shell: 8 electrons
       |   . - - - .    |
       |  / e- e-   \   |  first shell: 2 electrons
       | |  [11p 12n] | |
        \ \ nucleus  / /
           '' - - - - ''
   Z = 11 protons, A = 23, neutrons = 12
```

**Labelled diagram 2 — ion formation:**
```text
   Na (2,8,1)  -- loses 1 e- -->  Na+ (2,8)   cation
   Cl (2,8,7)  -- gains 1 e- -->  Cl- (2,8,8) anion
   opposite charges attract: ionic bond in NaCl
```

Isotopes and relative atomic mass:
1. Isotopes are atoms of same element (same protons) with different neutrons/mass numbers, e.g. carbon-12 and carbon-14; chlorine-35 and chlorine-37. Chemical properties are identical (same electrons); physical properties (density, diffusion rate) differ slightly.
2. Relative atomic mass Ar is weighted average of isotope masses. Worked example: chlorine 75% Cl-35, 25% Cl-37; Ar = (75 × 35 + 25 × 37) ÷ 100 = (2625 + 925) ÷ 100 = 35.5. Verified.
3. Uses of radioisotopes (awareness): carbon-14 dating, cobalt-60 radiotherapy/sterilisation, iodine-131 thyroid treatment/tracing, tracers in leaks/plant uptake. Radiation is hazardous — handled only by trained specialists with shielding; students do not handle radioactive sources.
4. Relative molecular/formula mass Mr is sum of Ar in formula: H₂O = 2(1) + 16 = 18; CO₂ = 12 + 2(16) = 44; CaCO₃ = 40 + 12 + 3(16) = 100. Verified.

| Particle | Relative mass | Charge | Position |
|---|---|---|---|
| Proton | 1 | +1 | Nucleus |
| Neutron | 1 | 0 | Nucleus |
| Electron | ~0 (1/1840) | −1 | Shells |

Summary: Z = protons, A = protons + neutrons, electrons fill shells 2,8,8 and govern chemistry; isotopes differ in neutrons and Ar is their weighted average.

Practice:
1. Atom Z = 17, A = 35: protons, neutrons, electrons, configuration?
2. Write configurations: Mg (12), S (16), K (19).
3. Copper isotopes: 70% Cu-63, 30% Cu-65. Calculate Ar.
4. Calculate Mr of H₂SO₄ and NaOH.

Answers:
1. Protons 17, neutrons 18, electrons 17; 2,8,7 (chlorine).
2. Mg 2,8,2; S 2,8,6; K 2,8,8,1.
3. (70 × 63 + 30 × 65) ÷ 100 = (4410 + 1950) ÷ 100 = 63.6.
4. H₂SO₄ = 2 + 32 + 64 = 98. NaOH = 23 + 16 + 1 = 40.'),
(3, 'Periodic table and trends', '["3", "Periodic table and trends", "Relate group/period to configuration; describe trends", "Periodic table exercises", "Periodic table wall chart"]'::jsonb, '- **Week 3 — Periodic table:** Groups/periods, alkali metals, halogens, noble gases, trends. Activities: Exercises. Resources: Wall chart.', 'TOPIC: Periodic table

Meaning: The periodic table arranges elements by increasing atomic number in periods (rows) and groups (columns) with similar properties. Group number (main groups) equals outer-shell electrons; period number equals number of occupied shells.

Groups and periods:
1. Sodium (2,8,1): Group 1, Period 3. Chlorine (2,8,7): Group 7, Period 3. Calcium (2,8,8,2): Group 2, Period 4. Worked check: shells occupied = period; outer electrons = group.
2. Group 1 alkali metals (Li, Na, K): soft, low density, react vigorously with water giving alkaline hydroxide + hydrogen, reactivity increases down group (outer electron lost more easily, further from nucleus/more shielding). Stored under oil. 2Na + 2H₂O → 2NaOH + H₂.
3. Group 7 halogens (F, Cl, Br, I): coloured non-metals, form −1 ions/salts, reactivity decreases down group (electron gained less easily); more reactive halogen displaces less reactive from its salt: Cl₂ + 2KBr → 2KCl + Br₂.
4. Group 0 noble gases (He, Ne, Ar): full outer shells, unreactive/inert, monatomic gases; uses — helium balloons, neon signs, argon in lamps/welding.
5. Transition metals (centre block, e.g. Fe, Cu, Zn): hard, high melting points, coloured compounds, variable valency, good catalysts (iron in Haber process, vanadium(V) oxide in Contact process — outline).

**Labelled diagram 1 — periodic table outline:**
```text
  Group: 1    2        transition metals        3  4  5  6  7   0
         H                                            He
         Li   Be                                      B  C  N  O  F   Ne
         Na   Mg                                      Al Si P  S  Cl  Ar
         K    Ca        Fe   Cu   Zn                  ...    Br  Kr
  Period = row = shells occupied; Group = outer electrons
```

**Labelled diagram 2 — reactivity trends:**
```text
  Group 1 down: reactivity INCREASES  Li < Na < K
     (outer e- further from nucleus, easier to lose)
  Group 7 down: reactivity DECREASES  F > Cl > Br > I
     (outer shell further, harder to gain e-)
```

Trends across a period and down a group:
1. Across Period 3 (Na → Ar): metallic character decreases, oxides change basic (Na₂O, MgO) → amphoteric (Al₂O₃) → acidic (SO₂, Cl₂O₇ outline); atomic size generally decreases (more protons pull shells in); ionisation energy generally increases.
2. Down a group: atomic size increases (extra shell), metallic character increases, melting point falls for Group 1 and rises for Group 7 (school-level trend).
3. Metals: left/bottom of table, lose electrons, basic oxides, conduct heat/electricity, malleable/ductile, sonorous. Non-metals: right/top, gain/share electrons, acidic oxides, poor conductors (except graphite), brittle solids/dull.
4. Predicting properties: element below chlorine (bromine) is Group 7, forms Br⁻, displaced by chlorine; element in Group 2 forms 2+ ions, valency 2 (e.g. MgCl₂, CaO).

| Group | Name | Outer e⁻ | Ion | Reactivity trend |
|---|---|---|---|---|
| 1 | Alkali metals | 1 | 1+ | Increases down |
| 2 | Alkaline earth | 2 | 2+ | Increases down |
| 7 | Halogens | 7 | 1− | Decreases down |
| 0 | Noble gases | 8 (He 2) | None | Inert |

Summary: Group = outer electrons, period = shells; alkali-metal reactivity rises and halogen reactivity falls down groups; noble gases are inert with full shells.

Practice:
1. Element configuration 2,8,6: group, period, metal/non-metal, likely ion?
2. Write equation for potassium + water.
3. Predict reaction: bromine water + potassium iodide solution.
4. Why are noble gases unreactive?

Answers:
1. Group 6, Period 3, non-metal (sulphur), gains 2 e⁻ → 2− ion.
2. 2K + 2H₂O → 2KOH + H₂.
3. Bromine displaces iodine: Br₂ + 2KI → 2KBr + I₂ (brown iodine colour).
4. Full outer electron shell; no tendency to lose/gain/share electrons.'),
(4, 'Chemical bonding', '["4", "Chemical bonding", "Explain ionic, covalent, metallic bonding and properties", "Dot-cross diagrams; models", "Ball-and-stick models/charts"]'::jsonb, '- **Week 4 — Bonding:** Ionic transfer, covalent sharing, metallic, structures/properties. Activities: Dot-cross/models. Resources: Models.', 'TOPIC: Ionic, covalent and metallic bonding

Meaning: Atoms bond to achieve stable noble-gas electron configurations. Metals transfer electrons to non-metals (ionic), non-metals share electrons (covalent), and metal atoms share a sea of delocalised electrons (metallic).

Ionic bonding:
1. Ionic bond is electrostatic attraction between oppositely charged ions formed by electron transfer. Example NaCl: Na (2,8,1) loses 1 e⁻ → Na⁺ (2,8); Cl (2,8,7) gains 1 e⁻ → Cl⁻ (2,8,8). MgO: Mg (2,8,2) → Mg²⁺, O (2,6) → O²⁻. CaCl₂ needs two Cl⁻ for one Ca²⁺.
2. Ionic compounds form giant lattice structures: high melting/boiling points (strong attractions), conduct electricity when molten/dissolved (ions free to move) but not solid (ions fixed), often soluble in water, brittle.
3. Electrolysis outline: molten/dissolved ionic compound conducts and decomposes at electrodes — positive ions to cathode (−), negative ions to anode (+). Detail belongs to later terms; here recognise ion movement.

**Labelled diagram 1 — ionic bonding (NaCl dot-cross):**
```text
   Na (2,8,1)        Cl (2,8,7)
      [Na]•     +     •[Cl]  (7 outer e-)
          \ electron transfer /
   [Na]+ (2,8)       [Cl]- (2,8,8)
   giant lattice:  Na+ Cl- Na+ Cl-
                   Cl- Na+ Cl- Na+   strong attraction all directions
```

**Labelled diagram 2 — covalent molecules:**
```text
   H2:   H:H        one shared pair (single bond)
   O2:   O::O       two shared pairs (double bond)
   H2O:    H
            \       O shares with each H; bent molecule
             O-H
   CH4: carbon shares 4 pairs with 4 H (tetrahedral)
```

Covalent and metallic bonding; structures and properties:
1. Covalent bond is a shared pair of electrons. H₂ single, O₂ double, N₂ triple bond. Molecules: H₂O, CO₂ (O=C=O), CH₄, NH₃, HCl. Simple molecular substances: low melting/boiling points (weak forces between molecules), do not conduct electricity (no ions/free electrons); many are insoluble in water, though polar ones such as HCl and NH₃ dissolve readily (and then ionise).
2. Giant covalent structures: diamond (each C bonded to 4 others, tetrahedral — very hard, high melting point, no conduction), graphite (layers of C bonded to 3 others, delocalised electron per atom — conducts electricity, layers slide, lubricant/pencil), silicon(IV) oxide/sand (giant, high melting point).
3. Metallic bonding: lattice of positive metal ions in sea of delocalised electrons; strong attraction gives high melting points, malleability/ductility (layers slide, electrons still attract), good heat/electrical conduction (mobile electrons).
4. Comparing properties predicts bonding: high melting point + conducts when molten = ionic; low melting point + no conduction = simple covalent; conducts as solid + malleable = metallic; very hard + high melting point + no conduction = giant covalent (diamond).

| Bonding | Particles | Melting point | Conducts? |
|---|---|---|---|
| Ionic | Ions in lattice | High | Molten/solution only |
| Simple covalent | Molecules | Low | No |
| Giant covalent | Atom network | Very high | No (graphite yes) |
| Metallic | Ions + electron sea | High | Yes, solid and liquid |

Summary: Electron transfer gives ionic lattices, sharing gives covalent molecules/networks, delocalised electrons give metallic properties; structure explains melting point and conduction.

Practice:
1. Draw/describe bonding in MgCl₂ (ions and configurations).
2. Why does solid NaCl not conduct but molten NaCl does?
3. Compare diamond and graphite (bonding, hardness, conduction).
4. Substance melts at −100 °C and does not conduct. Suggest bonding type.

Answers:
1. Mg (2,8,2) loses 2 e⁻ → Mg²⁺ (2,8); each Cl (2,8,7) gains 1 e⁻ → Cl⁻ (2,8,8); two Cl⁻ needed; ionic attraction.
2. Solid ions fixed in lattice; molten ions free to move to electrodes.
3. Diamond: C bonded to 4, rigid network, very hard, no free electrons/no conduction. Graphite: C bonded to 3 in layers, delocalised electrons conduct, layers slide (soft/lubricant).
4. Simple covalent (molecular).'),
(5, 'Formulae and chemical equations', '["5", "Formulae and chemical equations", "Write formulae from valency; balance equations; state symbols", "Formula/equation drills", "Valency chart"]'::jsonb, '- **Week 5 — Formulae/equations:** Valency, radicals, balancing, state symbols, types of reaction. Activities: Drills. Resources: Valency chart.', 'TOPIC: Writing formulae and balancing equations

Meaning: A chemical formula shows elements and numbers of atoms/ions in a substance. A balanced equation shows reactants → products with equal atoms of each element on both sides (conservation of mass).

Valency and formulae:
1. Valency is combining power: Group 1 = 1, Group 2 = 2, Group 3 = 3, Group 6 = 2, Group 7 = 1, Group 4 carbon/silicon = 4. Common ions: Na⁺, K⁺, Ag⁺, Ca²⁺, Mg²⁺, Zn²⁺, Cu²⁺, Fe²⁺/Fe³⁺, Al³⁺, NH₄⁺; Cl⁻, Br⁻, OH⁻, NO₃⁻, O²⁻, S²⁻, SO₄²⁻, CO₃²⁻.
2. Crossover method: write ions with charges, cross numbers (without signs) as subscripts, simplify. Ca²⁺ + Cl⁻ → CaCl₂. Al³⁺ + O²⁻ → Al₂O₃. NH₄⁺ + SO₄²⁻ → (NH₄)₂SO₄. Fe³⁺ + OH⁻ → Fe(OH)₃. Brackets keep polyatomic ions together.
3. Covalent formulae from prefixes/names: carbon dioxide CO₂, carbon monoxide CO, sulphur dioxide SO₂, nitrogen dioxide NO₂, methane CH₄, ammonia NH₃, hydrogen chloride HCl.
4. Mr calculations: Ca(OH)₂ = 40 + 2(16 + 1) = 74. (NH₄)₂SO₄ = 2(14 + 4) + 32 + 4(16) = 36 + 32 + 64 = 132. Verified.

**Labelled diagram 1 — crossover method:**
```text
      Al3+    O2-
        \    /
         \  /     cross charges as subscripts
          \/
        Al2O3     check charges: 2(+3) + 3(-2) = 0
```

**Labelled diagram 2 — balancing equation:**
```text
   CH4 + O2 -> CO2 + H2O        (unbalanced)
   count: C1=1, H4 vs 2, O2 vs 3
   CH4 + 2O2 -> CO2 + 2H2O      balanced: C1 H4 O4 both sides
   never change subscripts; only add coefficients in front
```

Equations, state symbols and reaction types:
1. Word equation → symbol equation → balance → state symbols: (s) solid, (l) liquid, (g) gas, (aq) aqueous solution. Example: Zn(s) + 2HCl(aq) → ZnCl₂(aq) + H₂(g). Check: Zn1, H2, Cl2 both sides.
2. More verified examples: 2Mg + O₂ → 2MgO. CaCO₃ → CaO + CO₂ (thermal decomposition). HCl + NaOH → NaCl + H₂O (neutralisation). CuSO₄ + Fe → FeSO₄ + Cu (displacement). 2H₂ + O₂ → 2H₂O.
3. Reaction types: synthesis/combination (A + B → AB), decomposition (AB → A + B), displacement (more reactive replaces less), double decomposition/precipitation (ions swap, insoluble salt forms), neutralisation (acid + base → salt + water), combustion (fuel + O₂ → CO₂ + H₂O).
4. Ionic equations show only reacting ions: Ag⁺(aq) + Cl⁻(aq) → AgCl(s) white precipitate; H⁺(aq) + OH⁻(aq) → H₂O(l). Spectator ions are omitted.

| Ion | Charge | Ion | Charge |
|---|---|---|---|
| Na⁺, K⁺, NH₄⁺ | 1+ | Cl⁻, OH⁻, NO₃⁻ | 1− |
| Ca²⁺, Mg²⁺, Zn²⁺, Cu²⁺ | 2+ | O²⁻, SO₄²⁻, CO₃²⁻ | 2− |
| Al³⁺, Fe³⁺ | 3+ | PO₄³⁻ | 3− |

Summary: Formulae balance charges by crossover; equations balance atoms with coefficients and state symbols, conserving mass.

Practice:
1. Write formulae: magnesium chloride, aluminium sulphate, calcium hydroxide, ammonium nitrate.
2. Balance: (a) H₂ + Cl₂ → HCl (b) Fe + O₂ → Fe₂O₃ (c) C₃H₈ + O₂ → CO₂ + H₂O.
3. Write symbol equation with state symbols: calcium carbonate heated gives calcium oxide and carbon dioxide.
4. Calculate Mr of CuSO₄·5H₂O (outline: add 5 waters).

Answers:
1. MgCl₂; Al₂(SO₄)₃; Ca(OH)₂; NH₄NO₃.
2. (a) H₂ + Cl₂ → 2HCl. (b) 4Fe + 3O₂ → 2Fe₂O₃. (c) C₃H₈ + 5O₂ → 3CO₂ + 4H₂O. Check (c): C3, H8, O10 both sides.
3. CaCO₃(s) → CaO(s) + CO₂(g).
4. CuSO₄ = 64 + 32 + 64 = 160; 5H₂O = 5 × 18 = 90; total 250.'),
(6, 'Mole concept I', '["6", "Mole concept I", "Calculate molar mass, moles, particles, gas volumes", "Mole calculations", "Calculators"]'::jsonb, '- **Week 6 — Mole:** Molar mass, n = m/M, Avogadro, molar gas volume 24 dm³. Activities: Calculations. Resources: Calculators.', 'TOPIC: Moles, mass, particles and gas volumes

Meaning: The mole is the chemist''s counting unit. One mole of any substance contains Avogadro''s number of particles, 6.02 × 10²³ (use 6.0 × 10²³ if instructed), and has mass equal to its Mr in grams (molar mass).

Mole calculations:
1. Moles n = mass (g) ÷ molar mass (g/mol): n = m/M. Mass m = n × M. Worked examples: 44 g CO₂ (M = 44) = 1 mol. 8 g oxygen gas O₂ (M = 32): n = 8 ÷ 32 = 0.25 mol. 0.5 mol NaCl (M = 23 + 35.5 = 58.5): mass = 0.5 × 58.5 = 29.25 g. Verified.
2. Particles = moles × 6.02 × 10²³. Worked example: 0.5 mol water contains 0.5 × 6.02 × 10²³ = 3.01 × 10²³ molecules. 1.204 × 10²⁴ atoms = 1.204×10²⁴ ÷ 6.02×10²³ = 2 mol. Verified.
3. Molar gas volume: 1 mol of any gas occupies 24 dm³ at room temperature and pressure (r.t.p.), 22.4 dm³ at s.t.p. (state which the question uses). Volume = n × 24 dm³ (r.t.p.). Worked example: 0.25 mol CO₂ at r.t.p. = 0.25 × 24 = 6 dm³. 12 dm³ hydrogen at r.t.p. = 12 ÷ 24 = 0.5 mol, mass = 0.5 × 2 = 1 g. Verified.
4. Empirical formula is simplest whole-number ratio; molecular formula is actual numbers, a multiple of empirical. Worked example: compound 40% C, 6.7% H, 53.3% O. Moles in 100 g: C 40/12 = 3.33, H 6.7/1 = 6.7, O 53.3/16 = 3.33. Divide by 3.33: C1 H2 O1, empirical CH₂O (Mr 30). If Mr = 60, molecular formula = C₂H₄O₂. Verified.

**Labelled diagram 1 — mole triangle:**
```text
            mass (g)
           /        \
     moles x molar mass
   n = m/M ; m = nM ; M = m/n
```

**Labelled diagram 2 — mole conversions:**
```text
   mass (g) <--x M / divide M--> MOLES <--x 6.02x10^23--> particles
                                   |
                                   +-- x 24 dm3 (r.t.p.) --> gas volume
```

Stoichiometry from equations:
1. Coefficients in balanced equations give mole ratios. Worked example: CaCO₃ → CaO + CO₂. 100 g CaCO₃ (M = 100) = 1 mol, gives 1 mol CO₂ = 44 g = 24 dm³ at r.t.p., and 1 mol CaO = 56 g. Mass check: 56 + 44 = 100 g. Verified.
2. Worked example: 2Mg + O₂ → 2MgO. 24 g Mg (M = 24) = 1 mol, needs 0.5 mol O₂ = 16 g, forms 1 mol MgO = 40 g. Mass check: 24 + 16 = 40 g. Verified.
3. Limiting reactant (outline): the reactant used up first limits product amount; excess reactant remains. Always convert masses to moles before using ratios.
4. Percentage yield = (actual yield ÷ theoretical yield) × 100%. Worked example: theoretical 40 g, actual 32 g, yield = 80%. Verified.

| Conversion | Formula |
|---|---|
| Moles from mass | n = m/M |
| Particles | n × 6.02 × 10²³ |
| Gas volume (r.t.p.) | n × 24 dm³ |
| Empirical formula | % ÷ Ar, divide by smallest |

Summary: n = m/M links mass, particles (6.02 × 10²³ per mole) and gas volume (24 dm³/mol at r.t.p.); equation coefficients give mole ratios for stoichiometry.

Practice:
1. Moles in 16 g methane CH₄ (M = 16)? Mass of 2 mol CaCO₃?
2. Particles in 0.25 mol oxygen molecules?
3. Volume at r.t.p. of 0.5 mol nitrogen? Moles in 48 dm³ CO₂ at r.t.p.?
4. Zn + 2HCl → ZnCl₂ + H₂. 13 g Zn (Ar 65) reacts fully: moles Zn, moles/volume H₂ at r.t.p.?

Answers:
1. 16 ÷ 16 = 1 mol. 2 × 100 = 200 g.
2. 0.25 × 6.02 × 10²³ = 1.505 × 10²³ molecules.
3. 0.5 × 24 = 12 dm³. 48 ÷ 24 = 2 mol.
4. Zn moles = 13 ÷ 65 = 0.2 mol; H₂ = 0.2 mol; volume = 0.2 × 24 = 4.8 dm³.'),
(7, 'Acids, bases, salts and pH', '["7", "Acids, bases, salts and pH", "Classify acids/bases; describe salt preparation and indicators", "Indicator/pH practical (dilute)", "Indicators, pH paper, dilute reagents"]'::jsonb, '- **Week 7 — Acids/bases/salts:** Properties, pH, indicators, neutralisation, salt preparation/solubility. Activities: Indicator practical. Resources: Dilute reagents.', 'TOPIC: Acids, bases and salts

Meaning: An acid produces hydrogen ions H⁺ in aqueous solution; a base neutralises acid, and a soluble base is an alkali producing hydroxide ions OH⁻. Neutralisation: H⁺ + OH⁻ → H₂O.

Properties and pH:
1. Common acids: hydrochloric HCl, sulphuric H₂SO₄, nitric HNO₃ (strong, fully ionised); ethanoic (acetic) acid in vinegar, citric acid in citrus (weak, partly ionised). Acid properties: sour taste (never taste in lab), turn blue litmus red, react with metals (→ salt + H₂), carbonates (→ salt + H₂O + CO₂), bases (→ salt + water).
2. Bases: metal oxides/hydroxides (CaO, NaOH, Ca(OH)₂ limewater), ammonia solution. Alkalis turn red litmus blue, feel soapy (do not touch), neutralise acids. Limewater turns milky with CO₂: Ca(OH)₂ + CO₂ → CaCO₃ + H₂O.
3. pH scale 0–14 in school work (very concentrated acids/alkalis can fall outside 0–14): pH < 7 acidic, pH = 7 neutral, pH > 7 alkaline. Universal indicator colours: red (strong acid) → orange/yellow (weak acid) → green (neutral) → blue/purple (alkali). Worked reading: pH 2 is strongly acidic, pH 6 weakly acidic, pH 11 alkaline. Each pH unit is ×10 in H⁺ concentration (outline).
4. Neutralisation equations: HCl + NaOH → NaCl + H₂O. H₂SO₄ + 2NaOH → Na₂SO₄ + 2H₂O. 2HCl + CaCO₃ → CaCl₂ + H₂O + CO₂. Zn + H₂SO₄ → ZnSO₄ + H₂. Check atoms each time.

**Labelled diagram 1 — pH scale:**
```text
  0    2    4    6    7    8    10   12   14
  |----|----|----|----|----|----|----|----|
  strong  weak     neutral  weak    strong
  acid    acid              alkali  alkali
  red  orange yellow green  blue   purple (universal indicator)
```

**Labelled diagram 2 — salt preparation by titration (outline):**
```text
      burette (acid, measured volume)
          |
          v  drops
      [ flask: alkali + indicator ]
      colour change = end point; repeat without indicator,
      evaporate/crystallise to obtain pure salt
```

Salts and preparation:
1. Salt is formed when H⁺ of acid is replaced by metal/ammonium ion: HCl → chlorides, H₂SO₄ → sulphates, HNO₃ → nitrates. Solubility: all nitrates soluble; most chlorides soluble except AgCl, PbCl₂; most sulphates soluble except BaSO₄, PbSO₄ (CaSO₄ slightly); most carbonates/hydroxides insoluble except Na/K/NH₄ compounds.
2. Soluble salt from insoluble base/carbonate + acid: add excess solid to warm dilute acid, filter off excess, evaporate/crystallise filtrate (e.g. CuSO₄ from CuO + H₂SO₄). Soluble salt from alkali + acid: titration with indicator to find exact volumes, repeat without indicator, crystallise (e.g. NaCl, KNO₃).
3. Insoluble salt by precipitation: mix two soluble salt solutions, filter, wash with distilled water, dry (e.g. BaCl₂ + Na₂SO₄ → BaSO₄(s) + 2NaCl). Ionic equation: Ba²⁺ + SO₄²⁻ → BaSO₄(s).
4. Uses: neutralising acidic soil with lime (CaO/Ca(OH)₂), antacids for excess stomach acid (health awareness only), fertilisers (ammonium nitrate/sulphate), washing soda, baking powder (sodium hydrogencarbonate).

| Acid | Salt family | Example neutralisation |
|---|---|---|
| Hydrochloric HCl | Chlorides | HCl + NaOH → NaCl + H₂O |
| Sulphuric H₂SO₄ | Sulphates | H₂SO₄ + CuO → CuSO₄ + H₂O |
| Nitric HNO₃ | Nitrates | HNO₃ + KOH → KNO₃ + H₂O |

Summary: Acids give H⁺, alkalis give OH⁻, pH measures acidity, neutralisation makes salt + water, and salt preparation follows solubility rules (titration, excess insoluble base, or precipitation).

Practice:
1. State pH nature: pH 1, pH 7, pH 13.
2. Write equations: (a) Mg + 2HCl (b) HNO₃ + NaOH (c) H₂SO₄ + CaCO₃.
3. How is pure copper(II) sulphate crystals prepared from copper(II) oxide and dilute sulphuric acid?
4. Name an insoluble sulphate and a soluble nitrate.

Answers:
1. Strongly acidic; neutral; strongly alkaline.
2. (a) Mg + 2HCl → MgCl₂ + H₂. (b) HNO₃ + NaOH → NaNO₃ + H₂O. (c) H₂SO₄ + CaCO₃ → CaSO₄ + H₂O + CO₂.
3. Add excess CuO to warm dilute H₂SO₄, filter, evaporate filtrate to crystallisation point, cool, filter crystals, dry between filter papers.
4. BaSO₄ (or PbSO₄); any nitrate e.g. KNO₃ (all nitrates soluble).'),
(8, 'Oxidation and reduction (redox)', '["8", "Oxidation and reduction (redox)", "Assign oxidation numbers; identify oxidising/reducing agents", "Redox equations; rusting discussion", "Charts"]'::jsonb, '- **Week 8 — Redox:** Oxidation numbers, electron transfer, rusting, oxidising/reducing agents. Activities: Equations. Resources: Charts.', 'TOPIC: Redox reactions

Meaning: Oxidation is loss of electrons (or gain of oxygen/loss of hydrogen); reduction is gain of electrons (or loss of oxygen/gain of hydrogen). OIL RIG: Oxidation Is Loss, Reduction Is Gain (of electrons). Both occur together.

Oxidation numbers and agents:
1. Oxidation number rules: element = 0; simple ion = its charge; oxygen usually −2, hydrogen usually +1; sum in compound = 0, in ion = ion charge. Examples: in CO₂, C + 2(−2) = 0, C = +4. In H₂SO₄, 2(+1) + S + 4(−2) = 0, S = +6. In MnO₄⁻, Mn + 4(−2) = −1, Mn = +7. Verified.
2. Oxidation number increase = oxidation; decrease = reduction. Zn + CuSO₄ → ZnSO₄ + Cu: Zn 0 → +2 (oxidised, reducing agent), Cu²⁺ +2 → 0 (reduced, oxidising agent). Half equations: Zn → Zn²⁺ + 2e⁻; Cu²⁺ + 2e⁻ → Cu.
3. Oxidising agents accept electrons/are reduced: oxygen, chlorine, concentrated nitric/sulphuric acids (teacher awareness), potassium manganate(VII) (purple → colourless in acid), potassium dichromate(VI) (orange → green). Reducing agents donate electrons/are oxidised: carbon, carbon monoxide, hydrogen, reactive metals, sulphur dioxide.
4. Displacement follows reactivity: more reactive metal reduces ions of less reactive metal. Reactivity series (outline): K > Na > Ca > Mg > Al > Zn > Fe > Pb > H > Cu > Ag > Au. Carbon reduces oxides of metals below aluminium in extraction (e.g. Fe₂O₃ + 3CO → 2Fe + 3CO₂ in blast furnace outline).

**Labelled diagram 1 — electron transfer:**
```text
   Zn  -------- loses 2e- -------->  Zn2+   OXIDATION
   Cu2+ <------- gains 2e- ---------  Cu     REDUCTION
   OIL RIG: Oxidation Is Loss, Reduction Is Gain
```

**Labelled diagram 2 — rusting conditions:**
```text
   iron nail in:  dry air      boiled water+oil     water + air
                  no rust      no rust             RUSTS
   rusting needs BOTH oxygen (air) and water
   prevention: paint, oil/grease, galvanising (zinc), alloying
```

Rusting and everyday redox:
1. Rusting is slow oxidation of iron to hydrated iron(III) oxide in presence of oxygen and water; salt/acid speed it. Prevention: painting, oiling, galvanising with zinc (sacrificial protection — zinc oxidises first), tin-plating, stainless steel alloy, sacrificial anode (magnesium/zinc blocks on ships/pipelines).
2. Combustion is oxidation (fuel + O₂). Respiration/photosynthesis are redox pair in outline. Bleaching by chlorine is oxidation. Food browning/rancidity is oxidation slowed by antioxidants/refrigeration.
3. Test for oxidising/reducing agents (outline): acidified KMnO₄ decolourised by reducing agent; acidified K₂Cr₂O₇ orange → green with reducing agent. Practical work follows teacher direction with dilute reagents.
4. Corrosion costs money/weakens structures; choosing resistant materials and coatings is applied chemistry in building, transport and farming tools.

| Term | Electrons | Oxidation number | Oxygen |
|---|---|---|---|
| Oxidation | Loss | Increases | Gain |
| Reduction | Gain | Decreases | Loss |
| Oxidising agent | Gains (is reduced) | Decreases | Supplies O |
| Reducing agent | Loses (is oxidised) | Increases | Removes O |

Summary: Redox is electron transfer tracked by oxidation numbers; oxidising agents are reduced, reducing agents oxidised; rusting needs oxygen + water and is prevented by coatings/galvanising.

Practice:
1. Oxidation number of S in SO₂ and Fe in Fe₂O₃?
2. In Mg + 2HCl → MgCl₂ + H₂, what is oxidised/reduced? Half equations?
3. Why does galvanising protect iron even when scratched?
4. State two conditions for rusting and two prevention methods.

Answers:
1. SO₂: S + 2(−2) = 0, S = +4. Fe₂O₃: 2Fe + 3(−2) = 0, Fe = +3.
2. Mg 0 → +2 oxidised (Mg → Mg²⁺ + 2e⁻); H⁺ +1 → 0 reduced (2H⁺ + 2e⁻ → H₂).
3. Zinc is more reactive, oxidises sacrificially instead of iron.
4. Oxygen/air and water; paint/oil/galvanise/alloy (any two).'),
(9, 'Quantitative chemistry: concentration and titration', '["9", "Quantitative chemistry: concentration and titration", "Use mol/dm³, C₁V₁ = C₂V₂ in titration calculations", "Titration practical (dilute, teacher-directed)", "Burettes, pipettes, indicators"]'::jsonb, '- **Week 9 — Concentration/titration:** mol/dm³, g/dm³, dilution, titration calculations. Activities: Titration. Resources: Burettes, pipettes.', 'TOPIC: Concentration and volumetric analysis

Meaning: Concentration measures amount of solute in a given volume of solution. Titration finds unknown concentration by reacting measured volumes of solutions of known/unknown concentration.

Concentration calculations:
1. Concentration in mol/dm³: c = n/V, where n = moles, V = volume in dm³ (1000 cm³ = 1 dm³). Worked example: 0.5 mol in 250 cm³ (0.25 dm³): c = 0.5 ÷ 0.25 = 2 mol/dm³. Verified.
2. Concentration in g/dm³ = mol/dm³ × molar mass. Worked example: 0.1 mol/dm³ NaOH (M = 40) = 0.1 × 40 = 4 g/dm³. 8 g NaOH in 500 cm³: g/dm³ = 8 ÷ 0.5 = 16 g/dm³; mol/dm³ = 16 ÷ 40 = 0.4 mol/dm³. Verified.
3. Moles in solution: n = c × V(dm³). Worked example: 25 cm³ of 0.2 mol/dm³ HCl: n = 0.2 × 0.025 = 0.005 mol. Verified.
4. Dilution: moles unchanged, C₁V₁ = C₂V₂. Worked example: 50 cm³ of 2 mol/dm³ diluted to 500 cm³: C₂ = 2 × 50 ÷ 500 = 0.2 mol/dm³. Verified. Dilution of concentrated reagents is teacher work; students use prepared dilute solutions.

**Labelled diagram 1 — titration apparatus:**
```text
        burette (known/unknown solution, tap)
          |  read meniscus at eye level
          v
      [ conical flask: pipetted volume + indicator ]
      swirl; end point = permanent colour change
      white tile underneath to see colour clearly
```

**Labelled diagram 2 — concentration conversions:**
```text
   g/dm3  <-- divide/multiply by M -->  mol/dm3
     |                                      |
     +-- mass(g) = conc(g/dm3) x V(dm3)   moles = conc(mol/dm3) x V(dm3)
```

Titration calculations and technique:
1. Technique: pipette fixed volume (e.g. 25 cm³) with filler into conical flask, add 2–3 drops indicator, titrate from burette swirling until end-point colour change, record titre, repeat until concordant titres (within 0.1 cm³), average concordant values. Rinse burette with solution it will contain, pipette with solution it will measure, flask with distilled water only.
2. Indicators: methyl orange (red in acid, yellow in alkali), phenolphthalein (colourless in acid, pink in alkali), litmus, universal indicator for pH (not precise titration end point).
3. Worked titration: 25 cm³ of 0.1 mol/dm³ NaOH neutralised by 20 cm³ HCl. Equation HCl + NaOH → NaCl + H₂O (1:1). Moles NaOH = 0.1 × 0.025 = 0.0025 mol = moles HCl in 20 cm³. Concentration HCl = 0.0025 ÷ 0.020 = 0.125 mol/dm³. Verified.
4. Worked titration with ratio: 25 cm³ of 0.1 mol/dm³ Na₂CO₃ reacts with 25 cm³ HCl: Na₂CO₃ + 2HCl → 2NaCl + H₂O + CO₂. Moles carbonate = 0.1 × 0.025 = 0.0025; moles HCl = 2 × 0.0025 = 0.005; concentration = 0.005 ÷ 0.025 = 0.2 mol/dm³. Verified. Always use equation ratio.
5. Errors: parallax reading burette, overshooting end point, air bubble in burette tip, rinsing flask with alkali (adds extra moles). Concordant titres and careful dropwise addition near end point reduce error.

| Formula | Use |
|---|---|
| c = n/V(dm³) | Concentration mol/dm³ |
| n = cV | Moles in measured volume |
| g/dm³ = mol/dm³ × M | Mass concentration |
| C₁V₁ = C₂V₂ | Dilution |

Summary: c = n/V with V in dm³, titration uses equation ratios and concordant titres to find unknown concentration; technique and indicator choice determine accuracy.

Practice:
1. Concentration of 0.2 mol in 500 cm³?
2. Moles in 50 cm³ of 0.4 mol/dm³ solution?
3. 25 cm³ of 0.2 mol/dm³ KOH neutralised by 25 cm³ HNO₃ (1:1). Find HNO₃ concentration.
4. Convert 0.5 mol/dm³ HCl (M = 36.5) to g/dm³.

Answers:
1. V = 0.5 dm³; c = 0.2 ÷ 0.5 = 0.4 mol/dm³.
2. n = 0.4 × 0.05 = 0.02 mol.
3. Moles KOH = 0.2 × 0.025 = 0.005 = moles HNO₃; c = 0.005 ÷ 0.025 = 0.2 mol/dm³.
4. 0.5 × 36.5 = 18.25 g/dm³.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/calculation questions timed", "Timed mock and review", "Mock paper, periodic table"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — particles, atoms, bonding, mole, acids, redox, titration

Meaning: Revision week. No new topic. Students revise definitions, diagrams, equations and calculations from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Particles/separation (Week 1): states, diffusion, method choice, Rf, purity.
2. Atom/periodic table/bonding (Weeks 2–4): Z/A/neutrons, configurations, isotopes/Ar, group trends, ionic/covalent/metallic properties, dot-cross diagrams.
3. Formulae/equations/mole (Weeks 5–6): crossover formulae, balancing, Mr, n = m/M, particles, gas volume, empirical formula, stoichiometry.
4. Acids/redox/titration (Weeks 7–9): pH/indicators, salt preparation/solubility, oxidation numbers/OIL RIG/rusting, c = n/V and titration ratios.
5. Exam technique: show working, units in every calculation, balance every equation, state symbols where asked, draw dot-cross/lattice diagrams clearly, convert cm³ to dm³ (÷1000) in concentration work.

**Labelled diagram 1 — revision concept map:**
```text
   PARTICLES -> ATOM (Z,A,shells) -> PERIODIC TABLE (groups)
        |              |                     |
   SEPARATION      BONDING (ionic/covalent/metallic)
        |              |                     |
   FORMULAE/EQUATIONS -> MOLE -> CONCENTRATION/TITRATION
   ACIDS/SALTS + REDOX throughout
```

**Labelled diagram 2 — calculation layout:**
```text
   Given: mass = 8 g, M(O2) = 32 g/mol
   Formula: n = m/M
   Substitution: n = 8/32
   Answer: n = 0.25 mol   (unit stated)
```

Mock examination (original, past-question-style; 1 hour; Ar: H1 C12 O16 Na23 Cl35.5 Ca40):
Objective (choose one):
1. Separation of ink dyes uses: A. filtration B. chromatography C. magnet D. distillation
2. Atom Z = 12, A = 24 has neutrons: A. 6 B. 12 C. 24 D. 36
3. Group 7 elements form ions of charge: A. 1+ B. 2+ C. 1− D. 2−
4. Moles in 22 g CO₂ (M = 44): A. 0.25 B. 0.5 C. 1 D. 2
5. pH 3 solution is: A. alkaline B. neutral C. acidic D. pure water
Theory:
6. (a) Describe ionic bonding in NaCl with configurations (5 marks). (b) Why does molten NaCl conduct? (2 marks)
7. Balance and state reaction type: (a) Mg + HCl → MgCl₂ + H₂ (b) CaCO₃ → CaO + CO₂ (4 marks).
8. (a) Mass of 0.5 mol CaCO₃ (M = 100) (2 marks). (b) Volume of 0.5 mol CO₂ at r.t.p. (2 marks).
9. 25 cm³ of 0.1 mol/dm³ NaOH neutralised by 12.5 cm³ H₂SO₄ (H₂SO₄ + 2NaOH → Na₂SO₄ + 2H₂O). Calculate H₂SO₄ concentration (5 marks).

Answers/marking guide:
1. B. 2. B (24 − 12). 3. C. 4. B (22 ÷ 44). 5. C.
6. Na 2,8,1 loses e⁻ → Na⁺ 2,8; Cl 2,8,7 gains e⁻ → Cl⁻ 2,8,8; attraction/lattice; molten ions free to move.
7. (a) Mg + 2HCl → MgCl₂ + H₂, displacement. (b) Already balanced, decomposition.
8. (a) 0.5 × 100 = 50 g. (b) 0.5 × 24 = 12 dm³.
9. Moles NaOH = 0.1 × 0.025 = 0.0025; moles H₂SO₄ = 0.00125; c = 0.00125 ÷ 0.0125 = 0.1 mol/dm³.

| Week | Must-know diagram | Must-know calculation |
|---|---|---|
| 1–2 | Particles; atom shells | Neutrons = A − Z; Ar average |
| 3–4 | Periodic outline; dot-cross | Group/period from configuration |
| 5–6 | Crossover; mole conversions | Mr; n = m/M; gas volume |
| 7–9 | pH scale; titration | Oxidation numbers; c = n/V |

Summary: Weeks 1–9 build chemical language from particles to quantitative titration; success rests on balanced equations, correct formulae and unit-checked mole/concentration calculations.

Practice: Complete the mock above under timed conditions, then mark strictly and redo any unbalanced equation or missing unit.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'chemistry' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'literature-in-english', 'Literature in English', 'english', 9, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Verify the prescribed list, spellings of names/titles and the examination years against WAEC''s official harmonised list (2026–2030) and the school''s adopted texts before printing. If the school''s candidates will sit outside 2026–2030, the list may differ. NECO may use the same or a different list — confirm separately.\n> 2. No prescribed text or poem is reproduced here. Plot/theme summaries are study scaffolds in original words; verify every character, event and theme in the actual text/edition the school uses. Where a summary and the book differ, the book wins.\n> 3. Confirm WAEC paper structure, number of questions to answer, and which texts are compulsory/optional in the candidates'' year from the current WAEC syllabus. Do not teach paper details from memory or from websites alone.\n> 4. Some texts treat war, racism, sexual violence, death and political oppression. Teach factually and sensitively, follow school policy, and never require learners to disclose personal experiences.\n> 5. Shakespeare and Chaucer language needs glossing from the school edition; do not invent quotations. Short, accurately checked quotations for class discussion must come from the edition in hand.\n> 6. Known misreading checks (Hermes review): Bendu Lewis is not a returnee; Anansewa has no other lover and the test is mock death; \"The Telephone Call\" prize is only the experience; \"The Stone\" is quarry death/grief; \"The Breast of the Sea\" is history/Sierra Leone, not a coastal nature poem. WAEC PDF name typos include \"J. D. Priestley\" for J. B. Priestley and Gibson/Gipson spelling variation — check the anthology. Pacing: Weeks 4, 6–9 carry two texts/six poems each; assign pre-reading and close-read two or three poems per class week, or split poetry weeks — do not pretend six poems close-read in one week.\n> 7. Author biographies are outline only. Verify dates/nationalities in a reliable reference before printing a biography handout."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Literary appreciation: genres, devices, unseen passages', '["1", "Literary appreciation: genres, devices, unseen passages", "Identify genre/device and explain effect", "Unseen prose/poem drills", "Unseen extracts (school-provided)"]'::jsonb, '- **Week 1 — Appreciation:** Prose/drama/poetry; plot, character, setting, theme, point of view; imagery, metaphor, simile, personification, irony, satire, symbolism, diction, tone, mood; unseen method.', 'TOPIC: How to read and answer on any literary text

Meaning: Literature is imaginative writing that uses language artistically to explore human experience. WAEC tests three genres — prose (novels/short stories), drama (plays for stage) and poetry (verse) — plus unseen passages where no memorised summary can help. Appreciation means showing how a writer creates meaning and effect, not merely saying what happened or that a poem is "nice".

The three genres:
1. Prose: continuous narrative. Study plot (sequence of events), character, setting (time/place/social world), theme (central idea), point of view/narration (first person "I", third person, omniscient/limited), conflict, climax and resolution, style/diction.
2. Drama: story told through dialogue and stage directions for performance. Study acts/scenes, character through speech/action, conflict, dramatic irony (audience knows more than a character), soliloquy/asides, stagecraft, and audience effect. A play read silently must still be imagined on stage.
3. Poetry: condensed language in lines/stanzas. Study speaker/persona (not always the poet), imagery, sound (rhyme, rhythm, alliteration, assonance), form (sonnet, ballad, free verse, ode, elegy), diction, tone and mood.

Devices — identify, quote/paraphrase evidence, explain effect:
1. Simile: comparison with "like/as". Metaphor: direct identification. Personification: human qualities to non-human things. Hyperbole: deliberate exaggeration.
2. Imagery: language appealing to sight, sound, smell, taste, touch or movement. Symbolism: an object/action standing for a larger idea (a path, an elephant, a stone, digging).
3. Irony: outcome/meaning opposite to expectation; dramatic irony in plays. Satire (separate device): ridicule of folly/vice to expose or reform.
4. Alliteration/assonance/onomatopoeia: sound patterning. Repetition/refrain: emphasis and structure. Rhetorical question: effect, not information.
5. Foreshadowing: hints of later events. Flashback: return to earlier time. Contrast/juxtaposition: placing opposites together to sharpen meaning.
6. Diction: word choice (formal, colloquial, archaic, pidgin, technical). Tone: writer/speaker attitude. Mood/atmosphere: feeling created in reader/audience.

```
   UNSEEN PASSAGE METHOD
   1 READ whole passage  ->  2 WHO/WHAT/WHERE? speaker, situation
          |                              |
          v                              v
   4 ANSWER exact question  <-  3 MARK devices/images + effect
   evidence + explanation        theme in one sentence
```

Unseen and essay method:
1. Read the whole passage/poem twice before answering; note speaker, situation, shift/turn, and ending.
2. Underline images and striking diction; beside each write its effect, not only its name. "Metaphor" alone earns little; "the metaphor presents X as Y, suggesting..." earns marks.
3. Structure essays: introduction answering the question with a thesis; body paragraphs each with point, evidence, explanation, link; conclusion returning to the question. One paragraph, one main point.
4. Compare only when asked; when comparing, use the same criteria for both texts (theme, character, technique) in each paragraph.
5. Never invent quotations, characters or events. Paraphrased accurate evidence beats a false "quotation".

Summary: Prose, drama and poetry are studied through plot/character/setting/theme/technique, dialogue/stagecraft, and speaker/image/form/sound respectively. Devices must be explained for effect. Unseen success is method: read, identify situation, mark evidence, answer exactly.

Practice:
1. Distinguish plot from theme, with an example.
2. Distinguish dramatic irony from ordinary irony.
3. A poem calls grief "a stone in the chest". Name two devices and explain the effect.
4. State the four unseen-passage steps.
5. Write a thesis sentence for: "Discuss the theme of conscience in a prescribed prose text you have studied." (Name the text.)

Answers:
1. Plot: what happens in sequence. Theme: central idea explored (e.g. plot— a girl leaves home; theme— identity between home and abroad).
2. Dramatic irony: audience knows what a character does not. Ordinary/situational irony: outcome opposite to expectation.
3. Metaphor (grief as stone) and tactile imagery; suggests heaviness, pressure, immobility and pain carried inside.
4. Read whole; identify speaker/situation; mark devices/evidence and effect; answer exact question with evidence and explanation.
5. Example: "In To Kill a Mockingbird, conscience is shown through Atticus''s defence of Tom Robinson despite public hostility, teaching Scout that integrity must act even when it cannot win." Accept any precise thesis naming a studied text.'),
(2, 'African prose I: So the Path Does Not Die', '["2", "African prose I: So the Path Does Not Die", "Analyse character, migration/identity themes, technique", "Guided reading; character map", "Prescribed text"]'::jsonb, '- **Week 2 — Hollist:** Guided reading plan, character map, home/migration/identity, narrative technique, essay practice.', 'TOPIC: Character, home, migration and identity

Meaning: Pede Hollist is a Sierra Leonean writer; So the Path Does Not Die is studied here as African prose about home, departure, migration and the search for identity and belonging. The title itself is a symbol to track: a path survives only if people walk it, remember it and pass it on — culture, family and memory likewise. Teach this week from the novel itself, chapter by chapter; the notes give the study frame, not a substitute summary. Verify names, places and events in the school edition.

Guided reading frame:
1. Before reading: map the worlds of the novel as the text presents them — home community, wider Sierra Leone, and abroad/diaspora where the narrative takes the protagonist. Note what each place values and demands.
2. Character map: protagonist, family members, friends/lovers, elders and figures representing tradition or modernity. For each: desire, obstacle, change. Update the map after each reading section; WAEC character questions reward change and evidence, not static lists.
3. Plot line: mark departure, trials, encounters, turning points, return or resolution as the text gives them. Distinguish external journey (movement between places) from internal journey (identity, memory, obligation).

```
   HOME / ROOTS  ---- departure ---->  ABROAD / NEW WORLD
        ^                                   |
        |        memory, duty, identity     v
        +----------- return / reckoning ----+
   Track: what is kept, what is lost, what is remade?
```

Themes to test against the text:
1. Identity and belonging: Who am I when home and abroad both claim and judge me? Code-switching of language, dress, name and behaviour.
2. Tradition and change: respect for elders/customs against education, urban life and foreign values; neither side should be caricatured.
3. Family obligation and individual desire: duty to parents/community against personal ambition, love and freedom.
4. Memory and cultural survival: storytelling, proverbs, rituals and names as the "path" that must not die.
5. Gender and initiation: Fina''s aborted circumcision/initiation, her family''s expulsion from Talaba, grandmother Baramusu, the return to war-torn Sierra Leone and work with war-traumatised children/Mawaf (verify names/episodes in edition) — what the community demands of women and men, and how characters obey, negotiate or resist.

Technique:
1. Narration and point of view: whose eyes filter events, what the narrator knows or withholds, and how sympathy is created.
2. Setting as meaning: village/town/abroad are moral and cultural spaces, not only backgrounds.
3. Symbolism and proverbial language: path, home, return, names and oral forms. Note Sierra Leonean/Krio or indigenous expressions in the edition and their effect.
4. Structure: linear journey, flashback or framed telling — identify from the text and explain why the order matters.

Summary: Study So the Path Does Not Die through character change, the home–abroad–return journey, identity/belonging, tradition/change, family duty and cultural memory. The path symbol must be explained from events, not guessed from the title alone.

Practice:
1. Explain the title''s symbolism using one event from your reading.
2. Choose one character: state desire, obstacle and change, with evidence.
3. Discuss tradition versus change in the novel with two contrasting moments.
4. How does setting abroad differ in values from home, as the text presents them?
5. Write a paragraph: point, evidence, explanation, link — on identity in the novel.

Answers (marking guide — evidence must match the school edition):
1. Path as culture/memory/identity kept alive by use and transmission, tied to a named event.
2. Accurate character, three elements, textual evidence.
3. Two genuine contrasts explained, not one-sided praise/blame.
4. Values contrast grounded in scenes, not stereotypes about countries.
5. Clear point, accurate evidence, explanation of effect/meaning, link to identity theme.'),
(3, 'African prose II: Redemption Road', '["3", "African prose II: Redemption Road", "Analyse war aftermath, justice/healing, lost daughter", "Guided reading; timeline", "Prescribed text"]'::jsonb, '- **Week 3 — Shaw:** Bendu Lewis in post-war Monrovia, justice vs revenge, healing, lost daughter, structure, comparison with Week 2.', 'TOPIC: War''s aftermath, justice, healing and the lost daughter

Meaning: Elma Shaw is a Liberian writer; Redemption Road: The Quest for Peace and Justice in Liberia (2008) follows Bendu Lewis, a Liberian war survivor and counsellor living in post-war Monrovia under Charles Taylor — she is not a returning exile; her parents return from abroad for Granny May''s memorial. The title joins a real Monrovia road associated with the 1980 coup executions with moral meaning: personal and national redemption through truth, justice and recovery of what was lost, including Bendu''s lost daughter. Teach from the text; verify characters and events in the school edition, and handle war/sexual-violence content sensitively under school policy.

Guided reading frame:
1. Timeline: before the war (memory), war years (as recalled/reported), return and present struggle. Mark what is shown directly and what is remembered — the gap between memory and present reality drives much of the novel''s pain.
2. Character map: Bendu Lewis (survivor/counsellor), family including her returning parents, friends, former combatants or officials, helpers and obstructors as the text presents them. Track trust: who earns it, who betrays it, who rebuilds it.
3. Place study: Monrovia/Liberian settings, ruined and rebuilding spaces, road/journey imagery. Setting shows national condition.

Themes to test against the text:
1. Trauma and healing: nightmares, avoidance, grief and gradual recovery; healing as process, not a single event. Do not diagnose characters clinically beyond what the text shows.
2. Justice, revenge and forgiveness: courts, truth-telling, punishment, amnesty and personal forgiveness are different things. WAEC essays should distinguish them.
3. Return to the past: Bendu must return in memory and investigation to traumatic truth and her lost daughter; those who stayed, those who fled and those who returned judge one another.
4. Women, war and agency: how women survive, lead, rebuild and demand accountability, as the text presents it.
5. Corruption and reconstruction: aid, power and money after war; who benefits from rebuilding.

Comparison with Week 2:
| Criterion | So the Path Does Not Die | Redemption Road |
|---|---|---|
| Journey | Home–abroad–identity reckoning | Confronting war''s aftermath; quest for justice and lost daughter |
| Central wound | Displacement of identity/culture | War trauma and national ruin |
| Path/road symbol | Cultural continuity | Moral/national recovery |
| Ending question | What must be kept? | What must be faced/healed? |
Use the table only after verifying both novels in class; comparison essays must cite events from both.

Technique: first-person or close narration and memory/flashback (verify in edition), juxtaposition of past/present, road symbolism, dialogue that reveals power and trust, and pacing between public events and private pain.

Summary: Redemption Road studies a survivor/counsellor confronting civil war''s aftermath: trauma, justice versus revenge, forgiveness, belonging and reconstruction. Its road symbol joins place to moral recovery. Comparison with Hollist sharpens both novels: cultural path versus redemptive road.

Practice:
1. Explain the title''s double meaning with textual evidence.
2. Distinguish justice, revenge and forgiveness as the novel presents them.
3. How does flashback/memory shape the reader''s understanding? Give one example.
4. Discuss Bendu''s position: why is she both insider and estranged in post-war Monrovia?
5. Compare the road/path symbol in Shaw and Hollist in one paragraph.

Answers (marking guide):
1. Place resonance plus moral recovery, evidenced.
2. Justice: lawful accountability/truth. Revenge: personal retaliation. Forgiveness: release of claim to retaliate, not denial of wrong. Tied to text.
3. Past explains present behaviour/fear; example accurate.
4. Liberian survivor and counsellor at home, yet estranged by trauma, lost daughter and a changed, Taylor-era country; parents'' return sharpens the contrast.
5. Same-criterion comparison with evidence from both texts.'),
(4, 'Non-African prose: To Kill a Mockingbird; Path of Lucas (intro)', '["4", "Non-African prose: To Kill a Mockingbird; Path of Lucas (intro)", "Analyse narration, conscience, prejudice, endurance", "Narrator/character study", "Prescribed texts"]'::jsonb, '- **Week 4 — Lee/Bellefeuille:** Child narrator, conscience and prejudice; endurance/journey narrative; comparison of narrative voice.', 'TOPIC: Narration, conscience, prejudice and endurance

Meaning: Harper Lee''s To Kill a Mockingbird (1960) is narrated by Scout Finch looking back on childhood in Maycomb, Alabama, in the 1930s, where her father Atticus defends Tom Robinson, a Black man falsely accused of raping a white woman, Mayella Ewell. Susanne Bellefeuille''s Path of Lucas: The Journey He Endured (2015) is a Canadian life-story/endurance narrative (Eastern Ontario): daughter Lucy, in a coma after a car crash, is the framing narrator; Lucas Clarkson recounts his life from 1956 — farm/mechanic work, marriage to Isabelle, five children and losses — to her. Verify details in the school edition. Together they train two prose skills: child narration and the long journey of endurance.

To Kill a Mockingbird — study frame:
1. Narration: adult Scout recalls child Scout. The double view creates innocence, humour and moral learning; the reader often understands more than child Scout. Note where the narrator judges, forgives or still wonders.
2. Characters: Scout (growth), Jem (loss of innocence), Atticus (conscience, courage, parenting), Calpurnia (bridge between worlds), Boo Radley (prejudice against the unknown; quiet heroism), Tom Robinson and Mayella/Bob Ewell (racism, poverty, false accusation), Aunt Alexandra and Maycomb society (class, gender, respectability).
3. Plot spine: Boo Radley mystery and childhood games; Atticus takes Tom''s case; trial and unjust verdict; Bob Ewell''s revenge attack; Boo saves the children; Scout learns to see from another''s porch — empathy as the novel''s final lesson.
4. Themes: racial prejudice and injustice; conscience and moral courage (doing right without guarantee of winning); innocence and experience; empathy ("walk in another''s skin" in paraphrase — check exact wording in edition before quoting); class and gender expectations; the mockingbird symbol — harmless beings harmed by evil (Tom, Boo).
5. Technique: symbolism (mockingbird, mad dog, tree gifts), foreshadowing, courtroom drama inside prose, Southern dialect and diction, humour beside tragedy.

Path of Lucas — study frame (verify in edition):
1. Life-story frame: Lucy''s coma frame and Lucas''s recounting from 1956. Map external life events and internal endurance separately; there is no simple departure–arrival route.
2. Endurance theme: patience, faith/hope, family, work and survival under pressure; distinguish endurance from passivity — what does Lucas actively choose?
3. Narration and voice: who tells Lucas''s story, distance or closeness to him, and how sympathy is built.
4. Historical/social setting: Eastern Ontario, farm/mechanic labour and family conditions exactly as the edition gives them; do not import another Lucas story from the internet.

```
   SCOUT: child eyes + adult memory  -> prejudice exposed, empathy learnt
   LUCAS: journey + endurance        -> survival, identity, arrival
   Both: narrator choice controls sympathy and moral judgement
```

Summary: Lee uses child narration, the trial and the mockingbird symbol to expose prejudice and teach conscience and empathy. Bellefeuille''s Lucas narrative is studied for journey structure and endurance. In both, narrator and symbol carry theme.

Practice:
1. How does Scout''s double narration (child/adult) affect the reader?
2. Explain the mockingbird symbol with reference to Tom and Boo.
3. "Atticus is courageous although he loses." Discuss with evidence.
4. Map Lucas''s life story: three hardships, three choices, one change, and Lucy''s framing role (from your edition).
5. Compare conscience in Lee with endurance in Bellefeuille in one paragraph.

Answers (marking guide):
1. Innocence plus retrospective judgement; humour, suspense, moral growth.
2. Harmless beings destroyed/threatened by evil; Tom killed by injustice, Boo threatened by exposure/prejudice.
3. Courage as moral action without assured success; trial, threats, parenting evidence.
4. Accurate to edition; choices distinguished from mere suffering.
5. Same-criterion comparison, evidence from both.'),
(5, 'Shakespeare: Antony and Cleopatra', '["5", "Shakespeare: Antony and Cleopatra", "Follow plot, character, language, tragedy", "Scene study; character map", "Prescribed text"]'::jsonb, '- **Week 5 — Shakespeare:** Roman/Egyptian worlds, Antony/Cleopatra/Octavius, love vs duty, language and tragedy.', 'TOPIC: Love, duty, empire and tragedy

Meaning: Antony and Cleopatra is Shakespeare''s tragedy of Mark Antony, Roman triumvir, and Cleopatra, queen of Egypt, whose love collides with Roman politics, war and Octavius Caesar''s rise to sole power. It moves between Rome (duty, discipline, empire) and Egypt (pleasure, magnificence, love) — but Shakespeare complicates both: Rome can be cold and calculating, Egypt can be regal and politically shrewd. Teach scene by scene from the school edition with glosses; summaries here are a map, not the territory.

Plot spine (outline):
1. Antony, neglecting Roman duties in Egypt with Cleopatra, is recalled by crisis: his wife Fulvia dies, Pompey threatens, and the triumvirs (Antony, Octavius, Lepidus) must act. Antony marries Octavius''s sister Octavia for alliance, then returns to Cleopatra.
2. Alliance breaks into war. At Actium, Cleopatra''s fleet retreats and Antony follows her, losing the battle and Roman honour. Octavius advances; Antony oscillates between despair, defiance and love.
3. False report of Cleopatra''s death drives Antony to fall on his sword; dying, he is raised to her monument and dies. Cleopatra, refusing to be paraded in Octavius''s triumph, dies by asp bite with her attendants. Octavius orders honourable burial — empire wins, but the lovers'' grandeur haunts the victory.

Characters:
1. Antony: great soldier and lover, divided self; generosity and charisma against impulsiveness and neglect of duty. His tragedy is not simple weakness — he chooses Egypt knowing Rome''s price.
2. Cleopatra: queen, lover, performer and politician; wit, theatricality and pride; neither mere temptress nor simple heroine. Her final death reclaims dignity and authorship of her story.
3. Octavius Caesar: disciplined, patient, politically ruthless; the future Augustus. He represents order and empire, but also cold calculation.
4. Enobarbus: Antony''s follower whose loyalty, desertion and remorse measure Antony''s fall. Octavia: political marriage and injured dignity. Charmian/Iras: loyalty in death.

```
        ROME                         EGYPT
   duty, discipline, empire  <-->  love, pleasure, magnificence
        Octavius                     Cleopatra
                    \               /
                     ANTONY divided
              Actium -> defeat -> double death
        Empire survives; love achieves tragic grandeur
```

Themes and technique:
1. Love versus duty/public versus private self; East–West/Rome–Egypt contrast; honour and reputation; fate, fortune and character; power and gender (Cleopatra judged as woman and queen).
2. Language: verse for most of the play, prose for some comic/ordinary moments (verify scenes; soldiers are not consistently prose speakers); imagery of sea, earth, fire, serpent, empire and cosmos; hyperbole that makes love world-sized. Gloss archaic words from the edition; never invent quotations.
3. Structure: many short scenes, rapid place changes, messengers and reports — cinema-like movement across an empire. Dramatic irony in false death reports and Octavius''s plans for Cleopatra.
4. Tragedy: noble figures, fatal choices, recognition and death that evokes pity and admiration rather than simple moral condemnation.

Summary: Antony divided between Rome and Egypt, Cleopatra as queen-lover-politician, and Octavius as disciplined empire frame a tragedy of love, duty, honour and power. Scene study with glosses, imagery tracking and character change are the WAEC skills.

Practice:
1. Contrast Rome and Egypt as Shakespeare presents them, noting one complication to the contrast.
2. "Antony''s tragedy is choice, not only weakness." Discuss.
3. How does Cleopatra reclaim dignity in death?
4. Explain Enobarbus''s function in the play.
5. Track one image pattern (sea/serpent/empire) across two scenes and explain its effect.

Answers (marking guide):
1. Duty/discipline versus love/magnificence, with Rome cold or Egypt politically shrewd as complication.
2. Evidence of knowing choice, greatness and impulsiveness balanced.
3. Refuses triumph parade, stages royal death, joins Antony in legend.
4. Loyal follower, desertion, remorse — chorus-like measure of Antony.
5. Accurate scene evidence, pattern explained.'),
(6, 'African drama: Once Upon an Elephant; The Marriage of Anansewa', '["6", "African drama: Once Upon an Elephant; The Marriage of Anansewa", "Analyse drama technique, satire, folklore", "Staged reading; scene analysis", "Prescribed texts"]'::jsonb, '- **Week 6 — African drama:** Elephant symbolism/power satire outline; Anansewa folklore/trickster/marriage customs; stage technique.', 'TOPIC: Satire, folklore, power and marriage customs

Meaning: African drama in this list joins modern satire and folkloric theatre. Bosede Ademilua-Afolayan''s Once Upon an Elephant (2015): Ajanaku (Olaniyonu) takes "Ajanaku"/"Elephant" as a praise name — strength, pride and tyrannical power, the folk elephant who believes he cannot fall. Plot spine: King Akinjobi is ill; Serubawon manipulates the succession; Ajanaku is crowned and becomes a tyrant; Iya Agba exposes palace corruption; Desola is victim of the Ijedodo ritual; Odekunle''s red-cloth charm brings Ajanaku down; Serubawon is exposed and kills himself (verify names/episodes in edition). Efua Sutherland''s The Marriage of Anansewa (Ghana) reworks Ananse spider-trickster folklore: Ananse promises his daughter Anansewa to four chiefs/suitors to gain wealth, then stages her mock death to test them; Chief-Who-Is-Chief alone accepts full funeral responsibility and marries her. There is no separate lover. Verify names and episodes in the edition.

Once Upon an Elephant — study frame:
1. Symbol first: elephant/Ajanaku as strength, pride and tyrannical power that believes it cannot fall. Test the symbol against scenes of coronation, tyranny and downfall.
2. Leadership and community: who claims authority, who bears cost, who speaks truth, who stays silent. Link to satire: what folly or abuse is ridiculed?
3. Structure and stagecraft: scenes, songs/proverbs/oral forms if present in edition, audience address, humour beside seriousness.
4. Character map from the text: desire, power, change. WAEC drama answers need named characters and moments, not general "the leaders are corrupt" claims without evidence.

The Marriage of Anansewa — study frame:
1. Plot spine (outline): Ananse, poor but cunning, encourages four wealthy chiefs to believe Anansewa will marry them, receiving gifts; Anansewa at first objects to being married off, then comes to prefer Chief-Who-Is-Chief; Ananse stages her mock death to test the suitors and choose the best, and their reactions expose true character — Chief-Who-Is-Chief alone accepts full funeral responsibility and marries her. Confirm episode order in the edition before teaching.
2. Folklore technique: Ananse trickster tradition, storytelling, music, dance, proverbs and audience participation elements; Sutherland turns oral tale into modern stagecraft.
3. Themes: greed and parental exploitation, marriage customs and bridewealth, women''s choice, wealth versus love, trickery and its limits, community judgement.
4. Comedy with moral edge: laughter exposes greed and pretence; the ending restores order but leaves questions about Ananse''s methods.

```
   ANANSE''S TRAP: one daughter promised to many suitors
        gifts received -> crisis staged -> suitors exposed
        comedy + music + proverbs = folklore on modern stage
   ELEPHANT: symbol of power/burden -> satire of leadership
```

Drama technique common to both: dialogue reveals character, conflict drives scenes, dramatic irony lets audience enjoy traps characters cannot see, songs/proverbs carry theme, and endings judge the folly exposed. Stage directions are evidence — quote/paraphrase them accurately from the edition.

Summary: Ademilua-Afolayan''s elephant symbol satirises power and leadership; Sutherland turns Ananse folklore into musical comedy about greed, marriage and choice. Both reward scene evidence, symbol tracking and stagecraft analysis.

Practice:
1. Explain the elephant symbol with two scene evidences from your edition.
2. How does the mock-death test expose each suitor''s character?
3. Discuss marriage customs and women''s choice in The Marriage of Anansewa.
4. Give two folkloric/oral techniques in Sutherland and their stage effect.
5. Compare satire/comedy as moral correction in the two plays.

Answers (marking guide):
1. Symbol meanings tested against named scenes.
2. Suitors distinguished by reaction to mock death/funeral responsibility; Chief-Who-Is-Chief alone accepts in full.
3. Bridewealth/custom versus Anansewa''s choice, balanced evidence.
4. Storytelling, music, proverbs, audience elements — effect explained.
5. Same-criterion comparison with evidence from both.'),
(7, 'Non-African drama: An Inspector Calls; A Man for All Seasons', '["7", "Non-African drama: An Inspector Calls; A Man for All Seasons", "Analyse responsibility, conscience, dramatic structure", "Scene study; debate", "Prescribed texts"]'::jsonb, '- **Week 7 — Non-African drama:** Inspector''s interrogation/responsibility; More''s conscience/law; structure and audience effect.', 'TOPIC: Responsibility, conscience and dramatic structure

Meaning: J. B. Priestley''s An Inspector Calls (written 1945, set 1912) brings Inspector Goole to the prosperous Birling family''s dinner to investigate the suicide of Eva Smith/Daisy Renton, exposing each family member''s part in her ruin. Robert Bolt''s A Man for All Seasons dramatises Thomas More, Henry VIII''s chancellor, who refuses to endorse the king''s divorce/remarriage and supremacy over the Church, and is executed for conscience. One play asks, "Are we responsible for each other?"; the other, "What must conscience refuse, even at death?"

An Inspector Calls — study frame:
1. Structure: one room, one evening, interrogation in sequence — Arthur Birling (sacked Eva), Sheila (had her dismissed), Gerald (kept/abandoned her), Eric (pregnancy and stolen money), Sybil (refused charity). Each revelation tightens the net. Verify details in edition.
2. Inspector Goole: policeman, prophet and dramatic device; "Goole/ghoul" wordplay, final speech on collective responsibility (paraphrase unless quoting checked text), and the twist — was he real? — followed by a police inspector''s telephone call, whose caller the ending does not confirm as "real" rather than Goole. The family learns nothing or something: Arthur/Sybil/Gerald relapse, Sheila/Eric change.
3. Themes: collective versus individual responsibility, class, gender, generational conflict, capitalism and social conscience, dramatic irony (1912 confidence before two world wars, known to 1945 audience).
4. Technique: well-made play, entrances/exits, lighting change, photograph shown selectively, cliffhanger act endings.

A Man for All Seasons — study frame:
1. Plot spine: More rises as chancellor, resists pressure over Henry''s marriage and Act of Supremacy, resigns, stays silent to avoid treason, is trapped by perjury (Rich) and executed. Silence as legal/moral strategy is central.
2. Characters: More (conscience, wit, family love), Henry (charm and tyranny), Cromwell (pragmatic power), Rich (ambition and betrayal), Margaret/Alice (family cost), Common Man (chorus-like link to audience, verify staging in edition).
3. Themes: conscience versus state power, law as protection and weapon, integrity and selfhood, corruption of ambition.
4. Technique: historical drama, direct address/Common Man, contrast of More''s stillness with court movement, trial scene climax.

Comparison: Priestley''s inspector forces confession of social sin; Bolt''s More refuses confession against conscience. Birlings evade responsibility to society; More accepts death rather than evade responsibility to conscience/God. Both use a confined dramatic pressure — dining room, court — to test character.

Summary: An Inspector Calls exposes collective responsibility through sequential interrogation and dramatic irony. A Man for All Seasons tests conscience against state power through More''s silence and death. Structure and audience effect are as examinable as theme.

Practice:
1. Trace how two Birling family members contributed to Eva''s ruin.
2. What is Inspector Goole''s dramatic function beyond policeman?
3. Why does More rely on silence, and how is he finally trapped?
4. Compare responsibility in Priestley with conscience in Bolt.
5. Explain one dramatic-irony moment in either play and its audience effect.

Answers (marking guide):
1. Accurate sequence and evidence.
2. Moral prophet/device, forces self-knowledge, embodies collective responsibility.
3. Silence avoids treasonous words; perjured testimony/changed law traps him — verify in edition.
4. Social responsibility versus inward conscience, both evidenced.
5. Audience knowledge versus character ignorance, effect explained.'),
(8, 'African poetry (six prescribed poems)', '["8", "African poetry (six prescribed poems)", "Close-read image, voice, theme", "Poetry annotation", "WAEC poem list/anthology"]'::jsonb, '- **Week 8 — African poetry:** Okara, Kamara, Soyinka, Osundare, Afriyie-Vidza, Cheney-Coker — voice, image, theme, form.', 'TOPIC: Voice, image, theme and form in African poetry

Meaning: The six African poems are studied by close reading from the WAEC list/anthology — titles and poets named here, poems not reproduced. For each poem learners need: speaker and situation, central image, diction and sound, form/structure, theme, and one comparison link. A poem summary without image analysis will not earn poetry marks.

The six poems — study frames:
1. Gabriel Okara, "Once Upon a Time": a father/speaker contrasts past sincere laughter and handshake with present artificial, "ice-block" social manners (paraphrase — verify images in text), longing to relearn innocence through his son. Themes: hypocrisy, lost sincerity, colonial/modern change, innocence. Track laughter/handshake imagery and repetition.
2. Elizabeth L. A. Kamara, "New Tongue": new language and dances, minds reshaped, old songs treated as disregarded dreams (theme outline from title/text). Themes: cultural displacement, language and identity, colonial education. Track tongue/dance/song imagery.
3. Wole Soyinka, "Night": night as mysterious, protective and threatening presence; sensory imagery, personification and the speaker''s surrender/fear (verify in text). Themes: nature''s power, mystery, human vulnerability. Track darkness, sound and movement images.
4. Niyi Osundare, "Not My Business": speaker ignores others'' suffering — neighbours taken by oppressors — until danger reaches his own door. Themes: apathy, complicity, tyranny, collective responsibility. Track refrain/repetition and the turn at the end. Link to An Inspector Calls.
5. S. O. H. Afriyie-Vidza, "Hearty Garlands": a sincere panegyric for an 85-year-old elder; praise is sincere/communal, not ironic. Themes: ageing, wisdom, achievement, mentorship, legacy, contentment, and envy versus felicitation. Study garland imagery in the text.
6. Syl Cheney-Coker, "The Breast of the Sea": historical/global, not a coastal nature poem. The sea is a wounded mother/witness to Noah, the Middle Passage, Darwin, the Titanic and the coelacanth, and is polluted; Sierra Leone is imaged as a raped woman; the poem asks whether the sea has balm to heal her children. Themes: history, slavery, war, environmental destruction, suffering and possible healing.

```
   POETRY CLOSE READING
   Speaker? -> Situation? -> Central image? -> Sound/form?
        \           |              |               /
         --------> THEME + EFFECT <---------------
   Evidence: word, image, line break, refrain, turn
```

Technique across the six: oral resonance and repetition (Osundare, Okara), personification of night/sea, symbol (tongue, garland, breast), irony (social smiles, "not my business"), free verse and line-break emphasis. African poetry here is not one style: Nigerian, Sierra Leonean and Ghanaian voices, private lyric and public satire, sit side by side.

Summary: Okara mourns lost sincerity, Kamara cultural/language displacement, Soyinka night''s mystery, Osundare apathy under tyranny; Afriyie-Vidza and Cheney-Coker are studied through garland and sea imagery in the text. Speaker, image, sound, form and theme must be linked in every answer.

Practice:
1. In Okara, contrast past and present laughter/handshake with image evidence.
2. How does Osundare''s refrain create irony? What changes at the end?
3. Analyse personification in Soyinka''s "Night" with two images.
4. State speaker, central image and theme for Kamara''s "New Tongue".
5. Choose Afriyie-Vidza or Cheney-Coker: explain title imagery from the poem''s actual lines (paraphrase accurately).

Answers (marking guide):
1. Sincere versus artificial social behaviour, images explained.
2. Repetition shows selfish detachment; final turn shows danger reaches speaker — complicity punished.
3. Night given human/divine agency; fear/awe effect.
4. Speaker displaced by new language/culture; tongue/dance/song images; identity loss.
5. Accurate to anthology text; no invented lines.'),
(9, 'Non-African poetry (six) + unseen poetry', '["9", "Non-African poetry (six) + unseen poetry", "Compare voice/form; answer unseen questions", "Annotation; timed unseen", "Anthology; unseen poems"]'::jsonb, '- **Week 9 — Non-African poetry:** Byron, Chaucer, Heaney, Angelou, Adcock, Gibson; unseen method and comparison.', 'TOPIC: Form, voice and comparison

Meaning: The six non-African poems span Chaucer to Angelou — narrative tale, lyric praise, work and identity, resilience, modern consumer irony and a grief monologue. Comparison with Week 8 is the skill: same criteria, different voices. Poems are read in the anthology; none is reproduced here.

The six poems — study frames:
1. Lord Byron, "She Walks in Beauty": lyric praise of a woman''s harmonious beauty, light/dark balance, calm mind reflected in face. Form: three sestets, ABABAB rhyme, iambic tetrameter. Themes: beauty, harmony, inner grace. Track night/star imagery.
2. Geoffrey Chaucer, "The Nun''s Priest''s Tale" (shortened): beast fable of Chanticleer the cock, Pertelote, dream warning and fox flattery; mock-heroic style — grand epic manner for farmyard events. Themes: pride, flattery, dreams/fate, moral in fable. Gloss Middle English from edition.
3. Seamus Heaney, "Digging": speaker watches father dig, remembers grandfather, chooses pen over spade — digging with writing. Themes: work, inheritance, identity, vocation. Track spade/pen, earth, sound imagery.
4. Maya Angelou, "Still I Rise": speaker rises against oppression, racism and sexism through refrain, simile and natural imagery (dust, air, tides, suns/moons) and confident address. Themes: resilience, dignity, defiance. Track repetition and rising imagery.
5. Fleur Adcock, "The Telephone Call": "Universal Lotteries" calls the speaker claiming she has won the multi-million-pound "Ultra-super Global Special"; asked for the cheque, the callers reveal they deal only in "experiences" — the prize is the experience of the call. Themes: consumerism, false hope, emotional manipulation, irony. Track telephone/official diction.
6. Wilfrid Wilson Gibson, "The Stone": narrative/dramatic monologue — a young quarry worker is killed by a splintered rock; his lover, numbed into silence ("turned to stone"), asks the stonemason narrator to cut his gravestone and watches night after night; when it is finished she breathes his name and leaves, and the stonemason then cuts her name too. Themes: sudden death, paralysing grief, silent mourning, memory/love; stone as gravestone and frozen grief. (WAEC list spelling varies: Wilfred/Wilfrid, Gipson/Gibson — check anthology; date 1914/1917 varies, do not print a date unverified.)

Unseen poetry method (timed):
1. Title first: prediction, then correction after reading.
2. Speaker/situation in one sentence; mark turn/shift ("but", "yet", stanza break, final line).
3. Three images with effects; sound/form observation; theme sentence.
4. Answer structure: point–evidence–explanation, ending with overall effect. Do not retell line by line.

Comparison links: Angelou''s rising with Osundare''s warning (resistance versus apathy); Heaney''s pen with Okara''s lost sincerity (inheritance and change); Byron''s harmony with Soyinka''s night (beauty versus mystery); Chaucer''s flattery fable with Ananse trickery. Each link must cite both poems'' images.

Summary: Byron praises harmonious beauty, Chaucer fables pride/flattery, Heaney digs with a pen, Angelou rises, Adcock ironises a prize call whose prize is only the experience, Gibson mourns through a gravestone. Unseen method and same-criterion comparison complete poetry preparation.

Practice:
1. Analyse light/dark imagery in Byron.
2. Why is Chaucer''s tale mock-heroic? Give two examples.
3. Explain Heaney''s pen/spade metaphor and identity theme.
4. How does Angelou''s refrain build resilience?
5. Timed unseen: teacher supplies a poem; write speaker, three images with effects, theme sentence in 15 minutes.

Answers (marking guide):
1. Balanced beauty, outer/inner harmony.
2. Epic grandeur applied to cock/fox farmyard; learned references, heroic diction.
3. Writing as inherited labour; family work transformed, not rejected.
4. Repetition as defiance, rising images accumulate, address challenges oppressor.
5. Method marks: accurate speaker, evidenced images, explained effects, theme.'),
(10, 'Revision and essay method', '["10", "Revision and essay method", "Plan/write WAEC-style essays; objective practice", "Timed essays; marking", "Practice questions"]'::jsonb, '- **Week 10 — Revision:** Essay planning, objective drills, timed practice, marking guide.', 'TOPIC: Revision of Weeks 1–9, objective and essay practice

Meaning: No new text. Revision organises the prescribed list into answerable knowledge: for every prose/drama text, five characters with change, three themes with evidence, two techniques; for every poem, speaker, image, form, theme. Learners who can produce that grid from memory, then write point–evidence–explanation paragraphs, are ready for WAEC-style questions. Confirm current WAEC paper structure and compulsory/optional rules from the official syllabus before mock examinations.

Revision grid (complete in class from texts):
| Category | Texts | Must know |
|---|---|---|
| Shakespeare | Antony and Cleopatra | Antony/Cleopatra/Octavius, Rome/Egypt, Actium, deaths, imagery |
| African prose | Hollist; Shaw | Journey/return, identity/trauma, path/road symbols |
| Non-African prose | Lee; Bellefeuille | Scout/Atticus/mockingbird; Lucas life-story/endurance, Lucy frame |
| African drama | Ademilua-Afolayan; Sutherland | Elephant symbol; Ananse trap, folklore stagecraft |
| Non-African drama | Priestley; Bolt | Eva/Birlings/Goole; More conscience/silence |
| Poetry | 6 African + 6 non-African | Speaker, image, form, theme, comparison link each |

Essay method:
1. Decode the question: command word (discuss, analyse, compare, assess), focus (theme/character/technique), text scope. Underline all three.
2. Plan five points with evidence before writing; introduction thesis, body paragraphs point–evidence–explanation–link, conclusion answering the question.
3. Character questions: desire, action, change, judgement — evidenced. Theme questions: definition, three moments, technique, conclusion. Poetry: speaker, image, sound/form, theme, effect.
4. Time discipline: plan briefly, write steadily, leave minutes to check names, titles and question focus. Invented quotations/events destroy credibility.

Practice (objective):
1. Scout Finch narrates: A. Redemption Road B. To Kill a Mockingbird C. Antony and Cleopatra D. An Inspector Calls.
2. The elephant in Ademilua-Afolayan''s title is best studied as: A. symbol B. rhyme C. soliloquy D. stanza.
3. "Not My Business" chiefly attacks: A. apathy under oppression B. farming C. sea travel D. marriage customs.
4. Enobarbus belongs to: A. The Marriage of Anansewa B. A Man for All Seasons C. Antony and Cleopatra D. Path of Lucas.
5. Heaney''s "Digging" contrasts spade with: A. sword B. pen C. telephone D. garland.
6. Inspector Goole investigates the death of: A. Cleopatra B. Eva Smith C. Tom Robinson D. Anansewa.
7. Dramatic irony means: A. audience knows more than character B. poem rhymes C. narrator is a child D. play is comic.
8. Thomas More''s central conflict is conscience versus: A. sea voyage B. state power C. marriage customs D. night.

Practice (essay — choose two, 30 minutes each):
1. Discuss identity and belonging in So the Path Does Not Die or Redemption Road.
2. "Conscience must act even when it cannot win." Discuss with reference to Atticus Finch or Thomas More.
3. Compare collective responsibility in An Inspector Calls and "Not My Business".
4. Analyse love and duty in Antony and Cleopatra.
5. Compare two prescribed poems on resilience, work or cultural change.

Answers (objective): 1-B, 2-A, 3-A, 4-C, 5-B, 6-B, 7-A, 8-B.
Essay marking guide: thesis/introduction (3), four to five evidenced points with explanation (16), technique/comparison where asked (4), conclusion and expression (2) — total 25, adjusted to school/WAEC scheme in force. Penalise plot retelling without analysis, invented evidence, and answering a different question from the one set.

Summary: SS1 Literature Second Term builds the full prescribed-text map — prose, drama, Shakespeare and twelve poems — on one method: evidence plus explanation, answering the exact question. Reading the actual texts remains non-negotiable.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'literature-in-english' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'government', 'Government', 'social', 10, true, '["Week", "Topic", "Key content", "WAEC foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing. Some schemes place constitution, rule of law, human rights, elections and parties in Second Term instead of parts of this sequence; move whole weeks to match, and use displaced weeks as WAEC foundation.\n2. **Constitutional facts change by amendment.** Nigerian examples use the 1999 Constitution as amended in outline (federal structure, presidential system, National Assembly, derivation principle). Confirm current provisions, numbers of states/local governments and office-holders'' titles before printing; no current political claim is made here.\n3. **Resource control** is treated at WAEC awareness level (who controls/benefits from resources under each system, derivation in outline). Confirm the current constitutional position before teaching figures.\n4. **Examples of other countries** are standard textbook illustrations (United Kingdom, United States, France, Ghana and similar); their arrangements also evolve — teach the principle, verify the example.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: revision with a timed mock in WAEC style, answers and technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Unitary government', '["1", "Unitary government", "Meaning, features, advantages/disadvantages, conditions for success, resource control", "System identification and evaluation"]'::jsonb, '- **Week 1 — Unitary government:** Meaning; concentration of powers in central government; local units as agents; advantages, disadvantages; factors for success (small size, homogeneity, efficient communication); resource control under unitary rule.', 'TOPIC: Meaning, features, merits, demerits and resource control

Meaning: **Unitary government** is a system in which all governmental powers are concentrated in a single central government. Local or regional units exist only as agents created by the centre; their powers can be increased, reduced or abolished by the centre at will, because they have no constitutional guarantee of existence. Examples commonly cited: United Kingdom (with devolved administrations — verify current arrangements), France, Ghana. Nigeria was made formally unitary briefly in 1966 (Unification Decree No. 34, quickly reversed); military rule thereafter was highly centralised in practice although states remained. Unitary government is not Nigeria''s normal constitutional system.

Features: (1) concentration of powers at the centre; (2) single constitution and single citizenship; (3) local units derive powers from central legislation; (4) uniform laws and policies throughout the country; (5) central government controls armed forces, foreign affairs and national finance. **Resource control** under unitary rule: resources and revenue are controlled centrally and distributed by the centre; producing areas have no constitutionally guaranteed share — a frequent source of grievance in diverse states.

```text
UNITARY GOVERNMENT — ORGANOGRAM
              +---------------------------+
              |     CENTRAL GOVERNMENT    |
              |  all powers concentrated  |
              +-------------+-------------+
                            | delegates powers
              +-------------+-------------+
              |                           |
     +--------v--------+         +--------v--------+
     | Local councils  |         | Regional offices|
     | (agents of the  |         | (agents of the  |
     |  centre; powers |         |  centre; can be |
     |  delegated)     |         |  altered/ended) |
     +-----------------+         +-----------------+
  One constitution, one citizenship, uniform laws.
```

Advantages: strong, decisive central government; uniformity of laws and policies; cheaper to run (one level of full government); quick decisions in emergencies; promotes national unity in homogeneous states; less duplication and fewer inter-governmental disputes. Disadvantages: centre may be overloaded and distant from local needs; local initiative and participation discouraged; risk of authoritarianism from concentrated power; unsuitable for large, diverse countries; local units may be starved of funds and powers. Factors for success: small geographical size, homogeneous population/language/culture, efficient communication and transport, loyal and efficient civil service, and a politically mature citizenry.

Summary: Unitary government concentrates power at the centre; local units are its agents. It is cheap, uniform and decisive but can overload the centre, neglect local needs and concentrate power dangerously — best suited to small, homogeneous states.

Practice:
1. Define unitary government and state four features.
2. Give four advantages and four disadvantages.
3. State four factors that make unitary government succeed.
4. Explain resource control under a unitary system.

Answers:
1. All powers concentrated in one central government; local units are its agents. Features: concentration of powers, single constitution/citizenship, local powers delegated and revocable, uniform laws (any four).
2. Advantages: decisive centre, uniformity, cheaper, quick emergency decisions, unity. Disadvantages: overloaded/distant centre, weak local initiative, authoritarian risk, unsuitable for large diverse states (any four each).
3. Small size, homogeneity, good communication/transport, efficient civil service, political maturity (any four).
4. Centre controls resources/revenue and distributes as it decides; no guaranteed share for producing areas.'),
(2, 'Federal government', '["2", "Federal government", "Federation, reasons for federating, features, merits/demerits, resource control", "Federalism questions"]'::jsonb, '- **Week 2 — Federal government:** Meaning of federation; reasons for federating; division of powers, written/rigid constitution, supremacy of constitution, independent judiciary; merits and demerits; resource control and derivation in outline; Nigeria as example.', 'TOPIC: Federation — reasons, features, merits, demerits, resource control

Meaning: A **federation** is a union of formerly independent or autonomous states/regions that agree to form one country, surrendering some powers to a central (federal) government while retaining others, with the division of powers guaranteed by a written constitution. Neither level is the agent of the other; both derive authority from the constitution. Examples: Nigeria, United States, Germany, India, Canada. Note: not every federation was a voluntary union of sovereign states — Nigeria''s federation developed from colonial amalgamation (1914) and constitutional reforms (federal features from 1954), i.e. it was largely created from above.

Reasons for federating: common defence and security; larger market and economic advantages; common currency and foreign policy; geographical nearness; similar political institutions and history; desire for unity while preserving diversity/identity; stronger bargaining power internationally; sharing resources and development.

Features: (1) division of powers between federal and state governments (in Nigeria: Exclusive List for the federation, Concurrent List shared, residual matters to states — confirm current lists); (2) written and rigid constitution; (3) supremacy of the constitution; (4) independent judiciary to settle disputes between levels; (5) bicameral legislature with states represented in the upper house; (6) dual citizenship in some federations (state and national — varies). **Resource control:** the most contested federal question — who owns/controls natural resources and how revenue is shared. Nigeria''s constitution provides for derivation — not less than 13% of revenue accruing to the Federation Account directly from natural resources is reflected for producing states (a constitutional minimum, not a fixed rate; confirm current position before printing) — alongside other allocation principles named in the constitution such as population, equality of states, internal revenue generation, land mass, terrain and population density (awareness level).

```text
FEDERAL GOVERNMENT — ORGANOGRAM (Nigeria in outline)
                 +---------------------------+
                 |    WRITTEN CONSTITUTION   |  supreme; divides powers
                 +-------------+-------------+
                +--------------+--------------+
                |                             |
     +----------v-----------+      +----------v-----------+
     |  FEDERAL GOVERNMENT  |      |   STATE GOVERNMENTS  |
     |  Exclusive List:     |      |  residual matters    |
     |  defence, currency,  |      |                      |
     |  foreign affairs...  |      |                      |
     +----------+-----------+      +----------+-----------+
                |                             |
                +--- CONCURRENT LIST ---------+
                    federal + state; federal
                    law prevails on conflict
                                              |
                                   +----------v-----------+
                                   |   LOCAL GOVERNMENTS  |
                                   | created under state  |
                                   | law; grassroots svcs |
                                   +----------------------+
  Federation Account allocation reaches local governments
  through states (financial link, not federal creation).
  Independent judiciary settles disputes between levels.
```

Merits: unity in diversity — diverse groups keep identity within one country; prevents concentration of power; brings government closer to people; states as laboratories for policy; large market and strong defence; protects minority interests. Demerits: expensive (multiple governments); duplication and rivalry between levels; disputes over powers and revenue/resource control; slower decisions; risk of secessionist pressures; uneven development between states.

Summary: Federation divides constitutionally guaranteed powers between centre and states under a supreme written constitution with an independent judiciary. It unites diverse peoples and checks power, at the cost of expense, duplication and revenue disputes.

Practice:
1. Define federation and state four reasons for federating.
2. State five features of a federal system.
3. Give four merits and four demerits of federalism.
4. Explain resource control and derivation in a federation.

Answers:
1. Union dividing constitutionally guaranteed powers between federal and state governments. Reasons: common defence, larger market, common currency/foreign policy, unity in diversity, bargaining power (any four).
2. Division of powers, written/rigid constitution, constitutional supremacy, independent judiciary, bicameral legislature representing states (any five).
3. Merits: unity in diversity, checks power, government closer to people, policy laboratories. Demerits: expense, duplication/rivalry, revenue disputes, slow decisions, secession pressure (any four each).
4. Contest over ownership/control of resources and revenue sharing; derivation returns a constitutionally provided share to producing areas, balanced against other allocation principles (confirm figures current).'),
(3, 'Presidential system', '["3", "Presidential system", "Features, merits/demerits, Nigeria''s experience in outline", "Presidential vs parliamentary"]'::jsonb, '- **Week 3 — Presidential system:** Separation of executive and legislature; president as head of state and government; fixed tenure; cabinet appointed by president; merits/demerits; Nigeria 1979–83 and from 1999 in outline.', 'TOPIC: Features, merits and demerits

Meaning: The **presidential system** is a system in which the president is both head of state and head of government, elected separately from the legislature for a fixed term, with a clear **separation of powers** between executive, legislature and judiciary. Nigeria practised it in the Second Republic (1979–1983) and again in the Fourth Republic from 29 May 1999; the United States is the classic example.

Features: (1) president is head of state and head of government; (2) separation of powers — ministers are appointed by the president and need not be legislators; (3) fixed tenure for president and legislature; neither can easily remove the other (impeachment only for grave offences, by special procedure); (4) president is commander-in-chief and chief executive; (5) cabinet members are responsible to the president, not collectively to the legislature; (6) checks and balances between organs (Week 9). In Nigeria, election as president requires the highest number of votes and at least 25% of votes cast in each of at least two-thirds of the states and the Federal Capital Territory (awareness level; confirm current constitutional text). Resource control follows the federal/unitary structure within which presidentialism operates — in Nigeria, the federal provisions of Week 2.

```text
PRESIDENTIAL SYSTEM — SEPARATION OF POWERS
     +----------------+      +----------------+      +----------------+
     |   PRESIDENT    |      |  LEGISLATURE   |      |   JUDICIARY    |
     | head of state  |      | makes laws,    |      | interprets     |
     | and government |      | approves budget|      | laws, settles  |
     | fixed term     |      | fixed term     |      | disputes       |
     +--------+-------+      +--------+-------+      +--------+-------+
              |                       |                       |
        appoints cabinet     checks executive:       judicial review
              |              budget, oversight,        of both organs
              v              impeachment, override
     +----------------+
     |    CABINET     |
     | responsible to |
     | the president  |
     +----------------+
  President''s check on legislature: veto (assent withheld).
```

Merits: stable government (fixed tenure); clear separation prevents concentration of power; president can choose capable ministers from outside politics; decisive executive leadership; national unity symbol in one elected head. Demerits: expensive to run; conflict/deadlock between president and legislature can stall governance; president may become authoritarian with weak checks; rigid tenure makes removing a failing president difficult; ministers not answerable directly to legislature may reduce accountability.

Summary: Presidentialism unites head of state and government in an elected president with fixed tenure, separated from the legislature. Stability and checks are its strengths; cost, deadlock and authoritarian risk are its weaknesses.

Practice:
1. Define presidential system and state five features.
2. Give four merits and four demerits.
3. Why can a president not simply dissolve the legislature?
4. State Nigeria''s periods of presidential government.

Answers:
1. President is head of state and government, separately elected, fixed term, separation of powers. Features: combined headship, separation, fixed tenure, cabinet appointed by president, checks and balances (any five).
2. Merits: stability, checks on power, capable ministers from outside legislature, decisive leadership. Demerits: cost, deadlock with legislature, authoritarian risk, rigid tenure (any four each).
3. Fixed tenure and separation of powers: legislature derives mandate from election and constitution, not from president; removal only by constitutional processes.
4. Second Republic 1979–1983; Fourth Republic from 29 May 1999.'),
(4, 'Parliamentary/cabinet system', '["4", "Parliamentary/cabinet system", "Features, merits/demerits, differences from presidential", "Comparison tables"]'::jsonb, '- **Week 4 — Parliamentary system:** Fusion of executive and legislature; prime minister and cabinet from parliament; collective responsibility; head of state separate from head of government; merits/demerits; Nigeria 1960–66 in outline; full comparison with presidential.', 'TOPIC: Features, merits, demerits and comparison with presidential

Meaning: The **parliamentary system** is one in which the executive (prime minister and cabinet) is drawn from and responsible to the legislature (parliament), with **fusion of powers** between executive and legislature. The head of state (monarch or ceremonial president) is separate from the head of government (prime minister). Nigeria practised it in 1960–1966: at independence in 1960 the Queen was head of state represented by a Governor-General (constitutional monarchy in form), and on 1 October 1963 Nigeria became a republic with a ceremonial President, still under a parliamentary system — hence ''parliamentary 1960–66'' and ''republic since 1963'' are both correct; the United Kingdom is the classic example.

Features: (1) fusion of powers — ministers are members of parliament; (2) prime minister is head of government, chosen as leader of majority party/coalition; (3) **collective responsibility** — cabinet stands/falls together and publicly defends decisions; (4) government can fall on a vote of no confidence; parliament can be dissolved for fresh elections; (5) head of state is ceremonial; (6) strong party discipline and official opposition.

```text
PARLIAMENTARY SYSTEM — FUSION OF POWERS
   +----------------+        +---------------------------+
   | HEAD OF STATE  |        |        PARLIAMENT         |
   | ceremonial:    |        |  majority + OFFICIAL      |
   | monarch or     |        |  OPPOSITION               |
   | president      |        +-------------+-------------+
   +--------+-------+                      | provides
            | appoints/invites leader      v
            | who commands majority  (see below)
                             +---------------------------+
                             | PRIME MINISTER + CABINET  |
                             | head of government;       |
                             | collectively responsible  |
                             | to parliament             |
                             +---------------------------+
   Vote of no confidence -> government falls / election.
   PM advises dissolution -> head of state dissolves parliament.
```

Merits: government accountable daily to parliament (questions, debates); flexible — failing government removed without waiting for fixed term; harmonious executive–legislature relations when majority is stable; ministers are experienced legislators; ceremonial head of state above party politics. Demerits: unstable where no party has majority (frequent coalition collapse); prime minister/cabinet may dominate parliament (fusion weakens checks); collective responsibility can hide individual failures; frequent elections costly; head of government lacks direct national mandate.

Comparison (learn as paired points):
| Point | Presidential | Parliamentary |
|---|---|---|
| Head of state/government | Same person: president | Separate: ceremonial head; prime minister governs |
| Executive–legislature | Separation of powers | Fusion of powers |
| Tenure | Fixed | Depends on parliamentary confidence |
| Ministers | Appointed by president, may be non-legislators | Drawn from parliament |
| Removal | Impeachment (difficult) | Vote of no confidence |
| Accountability | To constitution/electorate at elections | Daily to parliament |
| Example | Nigeria from 1999; USA | Nigeria 1960–66; UK |

Summary: Parliamentary government fuses executive and legislature under collective responsibility, with a ceremonial head of state. Accountability and flexibility are strengths; instability and executive dominance are risks.

Practice:
1. Define parliamentary system and state five features.
2. Explain collective responsibility.
3. Distinguish presidential from parliamentary systems in five paired points.
4. Give three merits and three demerits of parliamentary government.

Answers:
1. Executive drawn from and responsible to parliament, fusion of powers, ceremonial head of state. Features: fusion, prime minister from majority, collective responsibility, fall on no-confidence, official opposition (any five).
2. Cabinet collectively defends decisions and stands/falls together; a minister who cannot support a decision must resign.
3. Paired points: combined vs separate headship; separation vs fusion; fixed tenure vs confidence; appointed ministers vs ministers from parliament; impeachment vs no-confidence (any five pairs).
4. Merits: daily accountability, flexibility, harmonious executive–legislature relations. Demerits: instability without majority, executive dominance, frequent elections (any three each).'),
(5, 'Confederal government', '["5", "Confederal government", "Meaning, features, merits/demerits, confederation vs federation", "Confederation questions"]'::jsonb, '- **Week 5 — Confederal government:** Sovereign states in loose union; central authority weak and dependent; features, merits, demerits; comparison with federation; historical/modern illustrations in outline.', 'TOPIC: Meaning, features, merits, demerits; confederation vs federation

Meaning: A **confederation** is a loose union of sovereign states that retain their independence and delegate only limited powers (typically defence and foreign affairs) to a weak central authority, which depends on member states for funds, forces and enforcement. Member states keep their own constitutions, citizenship and right to withdraw. Historical illustrations: the United States under the Articles of Confederation (1781–1789), Senegambia Confederation (1982–1989) in outline; some regional bodies show confederal features without being full confederations — teach the principle and verify examples.

Features: (1) member states remain sovereign; (2) central authority weak, with limited delegated powers; (3) decisions often require unanimity and are implemented by member states; (4) no direct central taxation or standing central army of its own; (5) members retain separate constitutions/citizenship and may secede. **Resource control:** resources remain under member states; the centre has only what members contribute.

```text
CONFEDERATION — LOOSE UNION OF SOVEREIGN STATES
   +--------------+   +--------------+   +--------------+
   | SOVEREIGN    |   | SOVEREIGN    |   | SOVEREIGN    |
   | STATE A      |   | STATE B      |   | STATE C      |
   | own const.,  |   | own const.,  |   | own const.,  |
   | resources,   |   | resources,   |   | resources,   |
   | citizenship  |   | citizenship  |   | citizenship  |
   +------+-------+   +------+-------+   +------+-------+
          |                  |                  |
          +------------------+------------------+
                             |
              delegate limited powers only
                             v
                     +-------------------+
                     | WEAK CENTRE       |
                     | defence/foreign   |
                     | affairs; depends  |
                     | on members        |
                     +-------------------+
```

Merits: preserves sovereignty and identity of members; co-operation on defence/trade without surrendering independence; suitable where states distrust strong centre; flexible membership. Demerits: weak centre cannot enforce decisions or raise revenue; slow, unanimity-bound decision-making; members may ignore or leave; poor co-ordination in emergencies; tends either to collapse or evolve into federation.

Confederation vs federation: in a **federation** the constitution is supreme, centre and states both govern citizens directly, centre has own revenue/forces, and secession is not a constitutional right. In a **confederation** member states are supreme, the centre acts through members, depends on their contributions, and withdrawal remains possible.

Summary: Confederation is a loose union of sovereign states with a weak, dependent centre. It protects sovereignty but struggles to act; federation is the stronger, constitutionally integrated union.

Practice:
1. Define confederation and state four features.
2. Give three merits and three demerits.
3. Distinguish confederation from federation in four paired points.
4. Why do confederations often collapse or become federations?

Answers:
1. Loose union of sovereign states delegating limited powers to a weak centre. Features: members sovereign, centre weak/dependent, unanimity, no direct central tax/army, withdrawal possible (any four).
2. Merits: preserves sovereignty/identity, co-operation without surrendering independence, flexibility. Demerits: weak enforcement/revenue, slow decisions, members may ignore/leave (any three each).
3. Constitution supreme vs members supreme; centre governs citizens directly vs through members; own revenue/forces vs contributions; no secession right vs withdrawal possible (four pairs).
4. Weak centre cannot tax, enforce or respond to crises; members pursue separate interests; pressure grows either to strengthen centre (federation) or break up.'),
(6, 'Monarchy and republicanism', '["6", "Monarchy and republicanism", "Absolute/constitutional monarchy, republic, differences, merits/demerits", "Forms of government"]'::jsonb, '- **Week 6 — Monarchy and republicanism:** Meaning and forms of monarchy (absolute, constitutional); features, merits, demerits; republicanism — elected head of state, popular sovereignty; differences.', 'TOPIC: Forms of monarchy; republic; differences

Meaning: **Monarchy** is government headed by a monarch (king/queen/emperor) who usually holds office by hereditary succession, traditionally for life. Forms: **absolute monarchy** — monarch holds unrestricted power, ruling by decree (historical absolute monarchies; few modern approximations — verify examples); **constitutional monarchy** — monarch is ceremonial head of state while elected government rules under a constitution (United Kingdom in outline). Features: hereditary succession, life tenure, monarch as symbol of state unity/continuity; in constitutional form, real power lies with prime minister/cabinet and parliament.

Merits of monarchy: continuity and stability of headship; national unity symbol above party politics (constitutional form); experienced, trained head of state; smooth succession where rules are clear. Demerits: hereditary office is undemocratic and may produce incapable rulers; absolute form concentrates power without accountability; cost of maintaining royalty; succession disputes can cause crises; subjects are citizens by grace rather than by right in absolute form.

**Republicanism** is the principle/system in which the head of state is elected (directly or indirectly) for a fixed term, sovereignty belongs to the people, and public office is held in trust under a constitution. Nigeria has been a republic since 1963; Ghana and many African states are republics. Features: elected president as head of state; fixed tenure; popular sovereignty; constitutional limits; citizenship rights guaranteed (in principle).

```text
MONARCHY vs REPUBLIC — HEAD OF STATE
  MONARCHY                          REPUBLIC
  +------------------+              +------------------+
  | MONARCH          |              | PRESIDENT        |
  | hereditary,      |              | elected, fixed   |
  | usually for life |              | term             |
  +--------+---------+              +--------+---------+
           |                                 |
  Absolute: rules by decree        Sovereignty of the people;
  Constitutional: ceremonial,      constitution supreme;
  elected govt rules               office held in trust
```

Differences: source of office (heredity vs election), tenure (life vs fixed term), sovereignty (monarch vs people), accountability (none/limited vs constitutional/electoral), and status of people (subjects vs citizens — in constitutional monarchies citizens retain full rights, so teach the distinction carefully). **Resource control** depends on whether the monarchy/republic is unitary or federal, not on monarchy itself.

Summary: Monarchy is hereditary headship — absolute where the monarch truly rules, constitutional where he reigns ceremonially. Republicanism rests on elected headship and popular sovereignty. Nigeria is a federal republic with a presidential system.

Practice:
1. Define monarchy and distinguish absolute from constitutional monarchy.
2. State three merits and three demerits of monarchy.
3. Define republicanism and state four features.
4. Distinguish monarchy from republic in four paired points.

Answers:
1. Hereditary headship, usually for life. Absolute: monarch rules with unrestricted power. Constitutional: monarch ceremonial, elected government rules under constitution.
2. Merits: continuity, unity symbol, experienced head. Demerits: undemocratic heredity, possible incapable ruler, cost, succession disputes (any three each).
3. Elected head of state, fixed term, popular sovereignty, constitutional limits (any four).
4. Heredity vs election; life tenure vs fixed term; monarch''s sovereignty vs people''s; limited accountability vs constitutional/electoral accountability (four pairs).'),
(7, 'Constitution and constitutionalism', '["7", "Constitution and constitutionalism", "Meaning, sources, types, functions, amendment, constitutionalism, rule of law in outline", "Constitution questions"]'::jsonb, '- **Week 7 — Constitution and constitutionalism:** Meaning, sources (written documents, conventions, judicial decisions, customs), types (written/unwritten, rigid/flexible, unitary/federal), functions, amendment; constitutionalism — government limited by constitution; rule of law in outline.', 'TOPIC: Meaning, sources, types, functions; rule of law in outline

Meaning: A **constitution** is the body of fundamental rules — written and unwritten — that establishes the organs of government, distributes powers among them, regulates relations between government and citizens, and protects citizens'' rights. **Constitutionalism** is the principle that government must operate within constitutional limits: power is not arbitrary, rulers are bound by the constitution, and citizens'' rights are protected in practice, not only on paper. A state can have a constitution without constitutionalism (if rulers ignore it).

Sources of constitution: (1) written constitutional document(s); (2) Acts of parliament/statutes; (3) conventions and customs (unwritten practices); (4) judicial decisions/precedents interpreting the constitution; (5) writings of jurists (persuasive only); (6) international treaties incorporated into law. Types:
| Classification | Types | Meaning |
|---|---|---|
| Form | Written / Unwritten | Mainly in one document / scattered in statutes, conventions, precedents (UK) |
| Amendment | Rigid / Flexible | Special difficult procedure / amended like ordinary law |
| Structure | Unitary / Federal | Powers concentrated / powers divided with guaranteed state sphere |

Functions of a constitution: establishes organs and offices; distributes and limits powers; guarantees fundamental human rights; provides amendment procedure; defines citizenship; settles succession and emergencies; expresses national ideals and unity. Amendment of a rigid constitution typically needs special majorities in the legislature and, in federations, approval by a proportion of states (confirm Nigeria''s current procedure before printing).

**Rule of law** (outline, full treatment in later terms) — Dicey''s three points: (i) supremacy of law: no arbitrary power, no punishment except for a proven breach of law; (ii) equality of all before the law; (iii) rights of citizens secured through the ordinary courts, with an independent judiciary. Conditions/limitations in practice include emergency powers, immunity provisions, poverty/ignorance limiting access to courts, and executive disobedience to court orders — discuss honestly with examples only where verified.

```text
CONSTITUTION — WHAT IT DOES
  +------------------- CONSTITUTION -------------------+
  | establishes organs | distributes and limits powers   |
  | guarantees rights  | defines citizenship           |
  | amendment rules    | succession + emergencies      |
  +-------------------------+--------------------------+
                            |
                            v
  CONSTITUTIONALISM = government actually obeying those
  limits in practice. Paper constitution alone is not enough.
```

Summary: A constitution is the fundamental rule-book of the state — written or unwritten, rigid or flexible, unitary or federal. Constitutionalism means rulers genuinely obey it; rule of law means law, not arbitrary will, governs everyone equally.

Practice:
1. Define constitution and constitutionalism; explain how a state may have one without the other.
2. State five sources and four functions of a constitution.
3. Distinguish written from unwritten, and rigid from flexible constitutions.
4. Explain rule of law in three points.

Answers:
1. Constitution: fundamental rules establishing organs, distributing/limiting powers, protecting rights. Constitutionalism: government actually obeying those limits — a ruler who ignores the constitution gives a constitution without constitutionalism.
2. Sources: written document, statutes, conventions, judicial decisions, jurists'' writings, treaties (any five). Functions: establish organs, distribute/limit powers, guarantee rights, amendment procedure, citizenship, succession (any four).
3. Written: mainly one document; unwritten: scattered statutes/conventions/precedents. Rigid: special amendment procedure; flexible: amended like ordinary law.
4. Dicey: supremacy of law/no arbitrary power; equality before the law; rights secured through ordinary courts.'),
(8, 'The executive', '["8", "The executive", "Composition (presidential/parliamentary), functions, control, honesty/integrity", "Organs of government"]'::jsonb, '- **Week 8 — The executive:** Meaning and composition in presidential and parliamentary systems; political and permanent (civil service) executive in outline; functions; control of the executive; honesty and integrity.', 'TOPIC: Composition, functions, control, honesty and integrity

Meaning: The **executive** is the organ of government that implements laws and policies and runs day-to-day administration. Composition differs by system: in a **presidential system**, president, vice-president, ministers/commissioners and advisers appointed by the president; in a **parliamentary system**, prime minister and cabinet drawn from parliament under a ceremonial head of state. The **political executive** (president/prime minister, ministers) makes policy and is accountable politically; the **permanent executive** (civil service) implements policy neutrally and continues across governments (outline).

Functions of the executive: implementing laws and policies; initiating policy and proposing legislation/budgets; conducting foreign affairs and defence; appointing senior officials (subject to confirmation where required); maintaining law and order through security agencies; granting pardon/prerogative of mercy where constitution provides; representing the state ceremonially (head of state); emergency action within constitutional limits.

```text
THE EXECUTIVE — COMPOSITION BY SYSTEM
  PRESIDENTIAL                    PARLIAMENTARY
  +------------------+            +------------------+
  | PRESIDENT        |            | HEAD OF STATE    |
  | head of state +  |            | ceremonial       |
  | government       |            +--------+---------+
  +--------+---------+                     |
           | appoints                      v
  +--------v---------+            +------------------+
  | VICE-PRESIDENT,  |            | PRIME MINISTER + |
  | MINISTERS        |            | CABINET (from    |
  | responsible to   |            | parliament,      |
  | president        |            | collectively     |
  +--------+---------+            | responsible)     |
           |                      +--------+---------+
           +--------------+---------------+
                implemented by / serves both
                          v
                +-------------------+
                | CIVIL SERVICE     |
                | permanent, neutral|
                | implementation    |
                +-------------------+
```

Control of the executive: constitution and courts (judicial review); legislature (budget approval, oversight, impeachment/no-confidence); elections and public opinion; press and civil society; audit and anti-corruption institutions (awareness level — confirm current bodies). **Honesty and integrity** in the executive mean truthfulness, refusal of bribes, declaration/management of conflicts of interest, stewardship of public funds and obedience to law — WAEC expects the point that constitutional checks fail without integrity, and integrity without checks is fragile.

Summary: The executive implements law and policy — president-led in presidential systems, prime-minister-led in parliamentary systems, served by a permanent civil service. Constitution, legislature, courts, elections and integrity together control it.

Practice:
1. Define the executive and distinguish political from permanent executive.
2. State five functions of the executive.
3. State four ways the executive is controlled.
4. Why are honesty and integrity important in the executive?

Answers:
1. Organ implementing laws/policies and running administration. Political executive (president/PM, ministers) makes policy; permanent executive (civil service) implements neutrally across governments.
2. Implement laws/policies, initiate policy/budgets, foreign affairs/defence, senior appointments, law and order, pardon, ceremonial representation (any five).
3. Constitution/courts, legislature (budget/oversight/removal), elections/public opinion, press/civil society, audit/anti-corruption bodies (any four).
4. Public funds and power are held in trust; dishonesty wastes resources, destroys trust and evades constitutional checks.'),
(9, 'Legislature and judiciary', '["9", "Legislature and judiciary", "Functions, unicameral/bicameral, bill stages, judiciary and independence, separation of powers/checks", "Law-making and organs"]'::jsonb, '- **Week 9 — Legislature and judiciary:** Functions of legislature; unicameral/bicameral; stages of passing a bill; judiciary — functions and independence; separation of powers and checks and balances; honesty/integrity in legislature.', 'TOPIC: Law-making, courts, checks and balances

Meaning: The **legislature** is the organ that makes laws. It is **unicameral** (one chamber) or **bicameral** (two chambers — in Nigeria, Senate and House of Representatives forming the National Assembly; confirm composition/numbers current before printing: textbook position is 109 senators and 360 representatives). Bicameralism gives second consideration to bills and represents states/regions in the upper house; unicameralism is cheaper and faster. Functions of legislature: law-making; representation of constituents; approving budgets/taxation (control of public finance); oversight of executive (questions, committees, investigations); constitutional amendment; impeachment/removal processes; approving appointments/treaties where required.

Stages of passing a bill (outline; details vary by chamber/constitution): first reading (introduction/title), second reading (general principles debated), committee stage (detailed scrutiny, public hearing), report stage, third reading (final debate/vote), same process in second chamber where bicameral, then **assent** by the president, who must signify assent or withholding within 30 days; if assent is withheld and each House passes the bill again by two-thirds majority, it becomes law without assent (Nigerian position in outline — confirm current text). Money bills (appropriation and tax bills) and constitutional amendments follow special procedures.

The **judiciary** interprets laws, settles disputes, protects rights and reviews constitutionality of government action. **Judicial independence** — security of tenure, adequate remuneration, appointment/removal protected from executive whim, freedom from interference — is essential for rule of law. **Separation of powers** divides legislative, executive and judicial functions among distinct organs to prevent tyranny; **checks and balances** let each organ restrain the others (veto, override, judicial review, impeachment, budget control). Complete separation is impossible in practice (executive proposes budgets, legislature tries impeachments, courts make procedural rules) — the aim is balance, not isolation.

```text
LAW-MAKING FLOWCHART (bicameral outline)
  BILL -> 1st reading -> 2nd reading (principles)
       -> committee stage (detail, hearings)
       -> report stage -> 3rd reading (vote)
       -> second chamber: same stages
       -> PRESIDENTIAL ASSENT -> ACT OF PARLIAMENT
              | veto
              v
       legislature may override by special majority
       (where constitution provides)

CHECKS AND BALANCES
  LEGISLATURE --budget, oversight, impeachment--> EXECUTIVE
  EXECUTIVE   --veto, appointments-------------> LEGISLATURE
  JUDICIARY   --judicial review----------------> BOTH
  EXECUTIVE/LEGISLATURE --appointments, funding-> JUDICIARY
       (independence of judiciary must still be protected)
```

Honesty and integrity in the legislature: declaring interests, refusing bribes for votes, faithful representation, transparent use of constituency/public funds, and respect for rules and court orders. Without integrity, oversight becomes bargaining and law-making serves private interests.

Summary: Legislature makes laws through defined bill stages and controls finance and oversight; judiciary interprets law and guards rights independently. Separation of powers with checks and balances prevents any organ becoming absolute.

Practice:
1. Distinguish unicameral from bicameral legislature; give two merits of bicameralism.
2. State five functions of the legislature.
3. Outline the stages of passing a bill into law.
4. Explain judicial independence and why it matters.
5. Explain separation of powers and give two checks each organ has on others.

Answers:
1. Unicameral: one chamber. Bicameral: two chambers. Merits: second consideration of bills, representation of states/regions, check on hasty legislation (any two).
2. Law-making, representation, budget/tax approval, executive oversight, constitutional amendment, impeachment, approving appointments (any five).
3. First reading, second reading, committee, report, third reading, second chamber, presidential assent (veto/override) — as flowchart.
4. Judges secure in tenure/remuneration and free from interference, so they can decide against government and protect rights.
5. Legislative/executive/judicial functions in distinct organs to prevent tyranny. Checks: veto, override, judicial review, budget control, impeachment (any two explained).'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper, answers, technique", "WAEC rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision, timed original mock, full answers and examination technique.', 'TOPIC: Whole-term integration — no new topic

Revision map — expand each line from memory before looking back:
| Week | Must be able to do unaided |
|---|---|
| 1 | Define unitary government; features, merits, demerits, success factors |
| 2 | Define federation; reasons, features, resource control/derivation |
| 3 | Presidential features, merits, demerits; Nigerian periods |
| 4 | Parliamentary features; collective responsibility; paired comparison |
| 5 | Confederation vs federation in paired points |
| 6 | Absolute vs constitutional monarchy; republicanism |
| 7 | Constitution sources/types/functions; constitutionalism; rule of law |
| 8 | Executive composition by system, functions, controls, honesty/integrity |
| 9 | Legislature functions, bill stages, judiciary, checks and balances, integrity |

Timed term mock (original questions, WAEC Section-A style — Elements of Government; this is a class mock, not the full WAEC paper, which also examines Nigerian/West African constitutional development). 90 minutes, 60 marks: answer all four questions, 15 marks each — (a) 4, (b) 6, (c) 5 unless stated.
**Q1.** (a) Define federal government. (b) State four reasons for federating. (c) Give three merits and three demerits of federalism.
**Q2.** Distinguish presidential from parliamentary systems in five paired points, with one example of each.
**Q3.** (a) Define constitution and constitutionalism. (b) State four sources and four functions of a constitution. (c) Distinguish rigid from flexible constitutions.
**Q4.** (a) State five functions of the legislature. (b) Outline stages of passing a bill. (c) Explain separation of powers with two checks, and state why honesty/integrity matters in the legislature and executive.

Mock answers:
**Q1.** (a) Union dividing constitutionally guaranteed powers between federal and state governments under supreme written constitution. (b) Defence, larger market, common currency/foreign policy, unity in diversity, bargaining power, shared resources (any four). (c) Merits: unity in diversity, checks power, closeness to people, policy laboratories (any three). Demerits: cost, duplication/rivalry, revenue disputes, slow decisions, secession pressure (any three).
**Q2.** Headship: president is head of state+government vs ceremonial head separate from prime minister. Powers: separation vs fusion. Tenure: fixed vs confidence-dependent. Ministers: appointed by president (may be non-legislators) vs drawn from parliament. Removal: impeachment vs vote of no confidence. Examples: Nigeria from 1999/USA; Nigeria 1960–66/UK.
**Q3.** (a) Fundamental rules establishing organs, distributing/limiting powers, protecting rights; constitutionalism = government actually obeying those limits. (b) Document, statutes, conventions, judicial decisions, jurists, treaties (any four); establish organs, distribute/limit power, guarantee rights, amendment, citizenship, succession (any four). (c) Rigid needs special procedure; flexible amended like ordinary law.
**Q4.** (a) Law-making, representation, finance/budget approval, oversight, amendment, impeachment, approvals (any five). (b) First/second reading, committee, report, third reading, second chamber, assent (veto/override). (c) Distinct organs for legislative/executive/judicial functions to prevent tyranny; checks e.g. veto, judicial review, budget control, impeachment (any two explained). Integrity: without it oversight and law-making serve private interests and constitutional checks are evaded.

Examination technique: (1) "Distinguish" requires paired contrasts in the same order for both sides. (2) Define first, then features, then merits/demerits — do not mix evaluation into definition. (3) Draw organograms/flowcharts where structure is asked; label every box. (4) Use Nigerian examples accurately and date them; do not invent current office-holders or statistics. (5) Each point needs brief development: point + explanation/example. (6) Attempt every question.

End of SS1 Second Term Government source. Teacher verification flags are at the head of this file; re-check pacing, constitutional facts and ceilings against the approved state scheme before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'government' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 11, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching**\n> 1. Topic titles, scope and ceilings were not verified document-by-document against the live official NERDC revised curriculum or the current WAEC Islamic Studies syllabus in this run. The sequence follows the published revised-curriculum SS1 progression (First Term: Al-Mursalat/Al-Insan introduction, Hadith introduction and An-Nawawi selections, nikah; Second Term: talaq, iddah, ukhuwwah, financial management, tazkiyah). Re-check against official documents and the school''s approved textbook before printing.\n> 2. Qur''an references are by surah/verse with paraphrased meaning, not a substitute for the mushaf. Verify every Arabic term, transliteration and verse reference with a qualified Islamic Studies/Arabic teacher. Memorisation and recitation must be checked from the mushaf with correct tajwid taught orally.\n> 3. Hadith are summarised by theme with source named in outline; verify exact wording, narrator, numbering (especially An-Nawawi selections) and grading in the approved textbook. Never present a paraphrase as the Prophet''s ﷺ exact words.\n> 4. Fiqh of nikah, talaq and iddah is sensitive and schools of fiqh differ in details (for example some iddah, talaq-counting and maintenance questions). Teach the school community''s approved position, state that valid differences exist, and do not issue fatwas or personal rulings in class. Learners with family cases must be referred privately to qualified scholars/guardians, never discussed publicly.\n> 5. Financial content (zakah rates/nisab, riba, contracts) is outline for school study, not personal financial or zakah advice. Verify figures in the approved textbook; nisab values change with gold/silver prices.\n> 6. Confirm WAEC paper structure and prescribed Qur''an/Hadith portions for the candidates'' year from the current WAEC syllabus. Alignment check: Tawhid and Islamic History are named themes but have no dedicated week this term (only the Madinah brotherhood reference in Week 5) — verify this matches the approved second-term scope. State which school''s quru'' interpretation (menstruation vs purity) the approved textbook follows. Al-Insan classification: majority Madinan, 31 verses, with some reports differing — keep the verify flag."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Qur''an Study: Surah Al-Insan (76) — gratitude and feeding', '["1", "Qur''an Study: Surah Al-Insan (76) — gratitude and feeding", "Explain themes of 76:1–31 in outline; apply gratitude", "Recitation; theme mapping", "Mushaf, chart"]'::jsonb, '- **Week 1 — Qur''an:** Al-Insan themes: creation, gratitude/ingratitude, feeding the poor/orphan/captive, Paradise, patience, night prayer. Recitation from mushaf.', 'TOPIC: Gratitude, feeding others and patience (76:1–31 in outline)

Meaning: Building on the First Term introduction, Surah Al-Insan (الإنسان, "The Human", also called Ad-Dahr) is a Madinan surah of 31 verses in the standard mushaf count — verify classification/count in the school mushaf. It reminds the human being of humble origin, guidance and choice, praises the righteous who feed the needy purely for Allah, describes Paradise, and commands patience and night worship. Meanings here are paraphrase; recite and memorise from the mushaf.

Themes in outline:
1. Human origin and guidance (76:1–3, paraphrase): there was a time when the human was nothing mentioned; Allah created the human, gave hearing and sight, and showed the way — grateful or ungrateful. Knowledge begins with humility: we were created, we did not create ourselves.
2. Accountability (76:4, paraphrase): chains, shackles and blaze prepared for rejecters — choices have consequences. Teach with balance: warning beside the surah''s long mercy and reward.
3. The righteous and feeding (76:5–10, paraphrase): the righteous drink from a cup mixed with kafur, fulfil vows, fear a Day of widespread evil, and feed food — despite love for it — to the poor (miskin), orphan (yatim) and captive (asir), seeking Allah''s Face only, wanting no reward or thanks. This is the surah''s centre: worship proved by feeding others sincerely.
4. Reward and Paradise (76:11–22, paraphrase): Allah protects them, gives radiance and joy, gardens, silk, shade, vessels, springs (Salsabil), immortal youths and garments — reward for patience. Description motivates gratitude; do not turn it into speculation beyond the text.
5. Patience and worship (76:23–31, paraphrase): the Qur''an sent down gradually; be patient with Allah''s judgement, remember His Name morning and evening, prostrate at night, leave those who love the fleeting world; Allah admits whom He wills into mercy.

```
   AL-INSAN (76) FLOW
   Created/guided (1-3) -> Choice: grateful/ingrate
          |                        |
          v                        v
   Righteous feed poor/      Rejecters warned (4)
   orphan/captive (5-10)           |
          |                        |
          v                        |
   Paradise for patience (11-22)   |
          |                        |
          +--> Patience, dhikr, night prayer (23-31)
```

Lessons and application:
1. Gratitude (shukr) is action: feeding, fulfilling vows, patience — not words alone. Link to First Term Al-Mursalat warnings against denial.
2. Sincerity (ikhlas): giving without demanding thanks protects charity from showing off (riya).
3. Social duty: poor, orphan and captive name the vulnerable; school application includes feeding programmes, orphan support and visiting the sick/prisoners'' families through lawful channels.
4. Night prayer and morning/evening remembrance build patience for examinations, family difficulty and temptation.

Summary: Al-Insan moves from creation and guidance to sincere feeding of the vulnerable, Paradise for the patient, and commands of patience, remembrance and night worship. Gratitude is proved by action.

Practice:
1. State the surah''s number, name meaning and verse count as in the mushaf.
2. Whom do the righteous feed in 76:8 (paraphrase), and with what intention?
3. Explain gratitude as action from this surah with two examples.
4. Why does the surah join Paradise description to patience?
5. State two commands in 76:23–31 and one school-life application each.

Answers:
1. 76, Al-Insan (The Human), 31 verses — verify in mushaf.
2. Poor, orphan and captive; seeking Allah''s Face, wanting no reward/thanks.
3. Feeding despite love of food; fulfilling vows; patience/night worship. Any two.
4. Reward is presented as recompense for patient obedience; hope sustains patience.
5. Patience — e.g. steady revision without cheating when results are slow; morning/evening dhikr — e.g. adhkar before school and after Maghrib; night prostration — e.g. two rak''ahs before Fajr as able. Any two commands with concrete applications.'),
(2, 'Hadith Study: selected An-Nawawi themes', '["2", "Hadith Study: selected An-Nawawi themes", "Explain intention, sincerity, brotherhood hadith themes", "Hadith analysis", "Approved hadith text"]'::jsonb, '- **Week 2 — Hadith:** Science of hadith recap in one line; An-Nawawi themes: intention, Islam/iman/ihsan outline, loving for brother, leaving what does not concern one — verify numbers/wording.', 'TOPIC: Intention, excellence and brotherhood in hadith

Meaning: Hadith are the Prophet''s ﷺ sayings, actions and approvals, preserved with chains of narration (isnad) and text (matn). Imam An-Nawawi''s Forty Hadith collection gathers foundational hadith on Islam''s principles. First Term introduced hadith science and selections; this week deepens themes. Verify every hadith number, narrator and wording in the approved textbook — numbering varies by edition/translation.

Selected themes (summaries, not exact quotations):
1. Intention (niyyah): actions are by intentions, and each person shall have only what they intended (reported in Bukhari and Muslim, as commonly cited). Study, prayer, charity and family duty gain reward by sincere intention; showing off corrupts action. Application: renew intention before study and worship; examine motive before posting charity online.
2. Islam, iman and ihsan (Hadith Jibril outline): Islam as outward pillars, iman as belief in Allah, angels, books, messengers, Last Day and divine decree, ihsan as worshipping Allah as though you see Him, knowing He sees you (reported in Muslim, as commonly cited). Religion is practice, belief and excellence together.
3. Loving for one''s brother: none truly believes until he loves for his brother what he loves for himself (reported in Bukhari and Muslim, as commonly cited). This hadith founds Weeks 5–6: envy (hasad) is faith''s enemy; wanting good for others is faith''s proof.
4. Leaving what does not concern one: part of excellence of a person''s Islam is leaving what does not concern him (reported in Tirmidhi and others, as commonly cited — verify grading in textbook). Application: avoid gossip, prying, idle scrolling and disputes that are not one''s duty, while still enjoining good where one has responsibility.
5. Purity and good character themes as in the school selection: cleanliness, gentle speech, removing harm and controlling anger connect hadith to daily akhlaq. Use only selections the school has prescribed for examination.

```
   HADITH STUDY METHOD
   Narrator/source -> Theme summary -> Meaning
          |                              |
          v                              v
   Verify wording/grading        Application today
   in approved textbook          (school, home, online)
```

Hadith and Qur''an together: Qur''an commands prayer, zakah, brotherhood and sincerity; hadith shows the Prophet''s ﷺ practice and explanation. Rejecting hadith wholesale or accepting every report without verification are both errors; hadith science exists to distinguish authentic from weak/fabricated reports.

Summary: An-Nawawi selections teach intention, Islam/iman/ihsan, loving good for one''s brother and leaving idle matters. Hadith explains and embodies Qur''an; wording and grading must be verified in approved texts.

Practice:
1. Define hadith, isnad and matn.
2. Explain intention with one worship and one study example.
3. Distinguish Islam, iman and ihsan in outline.
4. How does loving for one''s brother oppose envy?
5. Give two modern applications of leaving what does not concern one, noting one limit (duty to enjoin good).

Answers:
1. Prophet''s ﷺ sayings/actions/approvals; chain of narrators; text/content.
2. Sincere motive for Allah; e.g. prayer not for show, study to benefit family/community.
3. Outward pillars; inward beliefs; excellence/awareness of Allah.
4. It requires wanting others'' good; envy resents it.
5. Avoid gossip/prying/idle disputes; limit: responsible correction of wrong remains a duty.'),
(3, 'Fiqh: Talaq — meaning, types, procedure, safeguards', '["3", "Fiqh: Talaq — meaning, types, procedure, safeguards", "Distinguish talaq types; state Qur''anic safeguards", "Flow-chart work", "Fiqh chart"]'::jsonb, '- **Week 3 — Talaq:** Meaning, last-resort principle, arbitration, raj''i/ba''in outline, procedure and safeguards, children''s rights.', 'TOPIC: Meaning, last-resort principle, types and safeguards

Meaning: Talaq (طلاق) is dissolution of the marriage contract by the husband''s pronouncement (khul'' and court faskh are distinct routes, below): final immediately for ba''in; for raj''i the bond subsists during iddah and becomes final only if iddah ends without return. Islam permits talaq as a last resort when marriage has broken down beyond repair, while surrounding it with arbitration, waiting, maintenance and kindness so it is not used in anger, jest or oppression. This is school outline, not a fatwa; family cases go to qualified scholars and lawful courts.

Principles before talaq:
1. Marriage is a solemn covenant (mithaq ghaliz, Qur''an 4:21 in paraphrase) built on tranquillity, love and mercy (30:21). Spouses must live in kindness (ma''ruf, 4:19).
2. Reconciliation first: advice, separation in bed and, where breach is feared, arbiters from both families (4:34–35 in outline) — teach these verses carefully, in full context, from the approved textbook, without justifying violence. Beating, cruelty and humiliation are oppression (zulm), not Islamic marriage.
3. Talaq in anger, intoxication, jest or by message raises fiqh questions on validity/counting where schools differ. The lesson for learners: never pronounce or joke with talaq words; seek scholars immediately if such words are ever uttered in a family.

Types and procedure in outline:
1. Talaq raj''i (revocable): after a first or second talaq pronounced in a period of purity without intercourse, as fiqh specifies, the husband may take the wife back during iddah without a new contract; if iddah ends without return, separation becomes final (ba''in sughra) and remarriage needs a new contract.
2. Talaq ba''in (irrevocable): includes separation after iddah expiry, khul'' (wife-initiated separation for compensation/agreement in outline), court dissolution (faskh — judicial annulment, distinct from the husband''s talaq) for harm/non-maintenance in outline, and third talaq (ba''in kubra) after which remarriage to the same spouse is barred unless a genuine intervening marriage and its end occur (2:230 in paraphrase) — teach only in outline, with abhorrence for any arranged "halala" abuse.
3. Qur''anic safeguards (2:229–237; 65:1–7 in outline): talaq counted and timed properly, witnesses (65:2 concerns retention/parting at iddah''s end; schools differ on whether witnessing talaq itself is required — verify), iddah observed, housing/maintenance during iddah (clear for raj''i and the pregnant divorcee, 65:1/65:6; maintenance for an irrevocably divorced non-pregnant wife is a school-difference point), no expulsion from home, retention in kindness or release in kindness, children''s maintenance and nursing arrangements, no harm or retaliation, mahr rights protected.
4. Khul'' and faskh protect wives trapped in harm: Islam does not command a woman to endure cruelty without remedy. Procedures and grounds differ by school/law; qualified scholars/courts decide.

```
   MARRIAGE IN DIFFICULTY
   kindness/counselling -> family arbitration (4:35)
              |                         |
        reconciled                 breakdown persists
              v                         v
        continue in ma''ruf     talaq/khul''/faskh by due process
                                        |
                                  iddah + maintenance
                                        |
                          return (raj''i) OR release in kindness
```

Children and conduct: children are not weapons; custody (hadanah), maintenance, visitation and kind speech continue after separation. Backbiting an ex-spouse, withholding children or property, and family incitement violate akhlaq even where talaq itself was lawful.

Summary: Talaq is a last-resort, safeguarded dissolution after reconciliation fails. Raj''i allows return during iddah; ba''in ends the bond, with third talaq barring remarriage except under strict Qur''anic conditions. Kindness, maintenance, witnesses and children''s rights govern the process.

Practice:
1. Define talaq and state why it is a last resort.
2. State two reconciliation steps before talaq with Qur''an references.
3. Distinguish raj''i from ba''in.
4. List four Qur''anic safeguards around talaq/iddah.
5. Why must learners never joke with talaq words or give family rulings?

Answers:
1. Dissolution of marriage contract; covenant of love/mercy must first be repaired.
2. Admonition and bed separation in the terms of 4:34 (taught in full context, never as licence for violence); family arbiters (4:35). Two steps with references.
3. Raj''i: return during iddah without new contract. Ba''in: final separation, new contract or bar as applicable.
4. Proper timing/counting, witnesses, iddah, housing/maintenance, release in kindness, children''s rights. Any four.
5. Validity/counting are serious fiqh matters with differences; rulings need qualified scholars/courts and full facts.'),
(4, 'Fiqh: Iddah — meaning, types, wisdom, rights', '["4", "Fiqh: Iddah — meaning, types, wisdom, rights", "State iddah categories in outline and purposes", "Table completion", "Fiqh chart"]'::jsonb, '- **Week 4 — Iddah:** Meaning, divorce/widowhood/pregnancy categories outline, wisdom, maintenance/housing, reconciliation window.', 'TOPIC: Meaning, categories, wisdom and rights

Meaning: Iddah (عدة) is the waiting period a woman observes after divorce or husband''s death before she may remarry, during which specified rights and restrictions apply. Iddah protects lineage clarity, allows reconciliation after revocable divorce, honours the marriage bond and the deceased, and gives emotional/legal order to transition. Durations below are the commonly taught outline; verify in approved textbook and note school differences in details.

Categories in outline:
1. Divorced woman who menstruates: three menstrual cycles (quru'', 2:228 in paraphrase — schools interpret quru'' as menstruations or purity periods; teach the school position and note difference).
2. Divorced woman who does not menstruate (young or menopausal): three months (65:4).
3. Pregnant woman: until she gives birth (65:4), whether after divorce or widowhood in the majority teaching — verify.
4. Widow not pregnant: four months and ten days (2:234).
5. Divorce before consummation: no iddah (33:49 in paraphrase), though mahr rules apply. School difference: some schools require iddah after seclusion (khalwa) without consummation, and a widow whose husband dies before consummation still observes the death iddah — verify in textbook.
6. Khul''/faskh iddah and other cases follow fiqh details in the approved textbook; do not improvise.

Wisdom and rights:
1. Lineage (nasab) clarity: certainty about pregnancy and child''s father.
2. Reconciliation window: in raj''i talaq, iddah keeps return possible without new contract; husband must not expel wife from home, and housing/maintenance are due (65:1, 65:6 in outline).
3. Honour and mourning: widow''s iddah with ihdad (avoiding adornment/perfume and explicit marriage proposal/contract in outline; indirect proposal, kinaya, is permitted — 2:235) honours the deceased and family grief; teach sensitively, without burdening widows beyond the text.
4. Emotional and legal transition: time to settle mahr, property, custody and maintenance before new marriage.
5. Proposal rules: indirect proposal during widow''s iddah and explicit proposal rules differ by case (2:235 in outline); teach only as textbook gives.

| Case | Iddah outline | Reference |
|---|---|---|
| Divorced, menstruating | Three quru'' | 2:228 |
| Divorced, not menstruating | Three months | 65:4 |
| Pregnant | Until delivery | 65:4 |
| Widow, not pregnant | Four months, ten days | 2:234 |
| Divorced before consummation | No iddah | 33:49 |

Summary: Iddah is a Qur''anic waiting period after divorce or widowhood, varying by menstruation, pregnancy, widowhood and consummation. It protects lineage, reconciliation, honour and rights to housing/maintenance. Details and differences belong to qualified teaching.

Practice:
1. Define iddah and state three wisdoms.
2. Complete the table from memory: five cases with durations and references.
3. Why is there no iddah after divorce before consummation?
4. State two rights of a woman in raj''i iddah.
5. A widow is pressured to remarry immediately by family. Advise using this week''s notes, without giving a personal fatwa.

Answers:
1. Waiting period before remarriage; lineage, reconciliation, honour/transition. Any three.
2. As table.
3. No possibility of pregnancy from that marriage and no consummated bond to honour in that way; mahr rules still apply.
4. Housing, maintenance, not being expelled, possible return in kindness. Any two.
5. Explain iddah obligation/wisdom, family support, refer to qualified scholar/guardians; no personal ruling.'),
(5, 'Ukhuwwah Islamiyyah — Islamic brotherhood', '["5", "Ukhuwwah Islamiyyah — Islamic brotherhood", "Explain rights of Muslim brotherhood", "Scenario discussion", "Chart"]'::jsonb, '- **Week 5 — Islamic brotherhood:** Qur''an 49:10, rights, reconciliation, backbiting/suspicion prohibitions (49:11–12 outline).', 'TOPIC: Rights, reconciliation and protection of honour

Meaning: Ukhuwwah islamiyyah (الأخوة الإسلامية) is the bond of faith joining Muslims as brothers and sisters beyond tribe, race, wealth and nationality: "The believers are but brothers" (Qur''an 49:10, paraphrase). It is not mere greeting; it creates rights — love, help, reconciliation, protection of honour and property, and refusal to oppress or abandon one another.

Foundations:
1. Faith bond above blood: Muhajirun and Ansar brotherhood in Madinah joined Makkan emigrants and Madinan helpers in shared homes, wealth and defence — the historical model. Verify details in seerah textbook.
2. Love for brother (Week 2 hadith): wanting for others what one wants for oneself; envy, hatred and boycott corrode brotherhood.
3. Body/building images in hadith themes: believers as one body in mutual love/mercy, and as a building whose parts support each other (reported in Bukhari and Muslim, as commonly cited — verify wording). Pain in one part is felt by all.

Rights of brotherhood:
1. Greet with salam, return greeting, visit the sick, attend funerals, accept invitations, advise sincerely (nasihah), help in need, conceal faults where appropriate, and pray for one another in absence. Hadith lists vary; teach the approved selection.
2. Reconcile disputing believers justly (49:9–10 in outline): make peace, oppose the transgressing party until it returns to Allah''s command, then reconcile with justice. Neutrality that protects oppression is not brotherhood.
3. Protect honour: no mockery, insulting nicknames, suspicion, spying or backbiting (ghibah) (49:11–12 in outline). Backbiting is likened to eating a dead brother''s flesh — a shocking image against casual gossip, including group-chat gossip.
4. Economic brotherhood: zakah, sadaqah, interest-free loans (qard hasan), employment fairness and not exploiting a brother''s desperation.
5. Unity without uniformity: differences in fiqh school, tribe and opinion are managed with adab; takfir (declaring Muslims unbelievers) is a grave matter for qualified scholars, never a schoolyard weapon.

```
   UKHUWWAH ISLAMIYYAH
   faith bond (49:10) -> love/help/reconcile
          |                      |
          v                      v
   protect honour/property   oppose oppression justly
   no ghibah/suspicion       no abandonment of the wronged
```

Summary: Islamic brotherhood joins believers beyond tribe and wealth, with rights of love, help, reconciliation and protection of honour. Mockery, suspicion, spying and backbiting destroy it. Justice, including against a transgressing brother, is part of brotherhood.

Practice:
1. Define ukhuwwah islamiyyah with Qur''an 49:10.
2. How did Muhajirun–Ansar brotherhood model it?
3. State four rights of brotherhood.
4. Explain 49:11–12 prohibitions with one online example each for two of them.
5. Two Muslim groups fight; one clearly transgresses. What does brotherhood require?

Answers:
1. Faith bond of believers as brothers/sisters.
2. Shared homes/wealth/defence across origin lines.
3. Any four from notes.
4. Mockery, nicknames, suspicion, spying, backbiting; online examples concrete.
5. Reconcile, oppose transgression until it stops, then just settlement; not protect oppression.'),
(6, 'Ukhuwwah Insaniyyah — human brotherhood', '["6", "Ukhuwwah Insaniyyah — human brotherhood", "Explain dignity/justice toward all people", "Scenario discussion", "Chart"]'::jsonb, '- **Week 6 — Human brotherhood:** Common origin (49:13), dignity (17:70 outline), justice, neighbour and non-Muslim rights in outline, environment.', 'TOPIC: Common origin, dignity, justice and neighbour rights

Meaning: Ukhuwwah insaniyyah (الأخوة الإنسانية) is the brotherhood of humanity: all people share origin from Adam (AS) and Eve, possess God-given dignity, and are owed justice, kindness and protection of life and property regardless of faith, race or nationality. Islamic brotherhood (Week 5) is the inner bond of faith; human brotherhood is the wider duty to every person. Neither cancels the other.

Foundations:
1. Common origin and diversity: mankind created from male and female and made peoples and tribes to know one another; noblest is most God-conscious (49:13, paraphrase). Diversity is for knowledge (ta''aruf), not contempt; racism and tribal arrogance are jahiliyyah.
2. Human dignity: Allah honoured the children of Adam (17:70 in paraphrase). Life, property and honour are sacred; murder of one innocent is likened in gravity to killing mankind (5:32 in paraphrase, with its context).
3. Justice even against self/kin and toward opponents: stand firm for justice (4:135), and let not hatred of a people prevent justice (5:8) — paraphrases; verify references in textbook.
4. Kindness to peaceful non-Muslims: Allah does not forbid kindness and justice toward those who do not fight Muslims for religion or expel them (60:8 in paraphrase). Neighbours, classmates, colleagues and citizens of other faiths are owed good treatment, honesty and protection.
5. Mercy to creation: kindness to animals, planting, removing harm and protecting environment are rewarded; cruelty to animals is condemned in hadith themes. Human brotherhood extends to stewardship (khalifah) of earth.

```
        HUMANITY (Adam AS)
   dignity + justice + kindness to all
          /                    \
  Muslim brotherhood      Neighbours/citizens
  inner faith bond        of other faiths:
  (Week 5 rights)         honesty, protection,
                          no oppression
```

Application in Nigeria:
1. School/workplace: fair dealing, no religious mockery, help in emergency, honest trade, respect for worship times/places.
2. Citizenship: obey just laws, pay tax, protect public property, reject ethnic/religious violence and hate speech, including online.
3. Conflict: verify news before sharing, refuse incitement, support lawful mediation, protect minorities in one''s area.
4. Charity: feeding the hungry and relieving disaster need not check faith first; zakah categories are specified in fiqh, while general sadaqah and humanitarian help are wider — teach distinction from textbook.

Summary: Human brotherhood rests on common origin, God-given dignity, justice without hatred, kindness to peaceful people of other faiths, and mercy to creation. It makes the Muslim a trustworthy neighbour and citizen.

Practice:
1. Distinguish ukhuwwah islamiyyah from ukhuwwah insaniyyah.
2. Explain 49:13 on diversity and nobility.
3. State two Qur''anic justice commands with references.
4. Give three duties toward non-Muslim neighbours/classmates.
5. A viral message incites attack on another faith''s worship place. Respond as a Muslim citizen using this week''s notes.

Answers:
1. Faith bond among Muslims; wider human bond/duties to all.
2. Peoples/tribes for mutual knowledge; nobility by God-consciousness, not race.
3. 4:135 justice against self/kin; 5:8 hatred must not prevent justice. Verify references.
4. Honesty, kindness, protection, no mockery/oppression, emergency help. Any three.
5. Refuse incitement, verify/report, protect life/property, support lawful authorities/mediation.'),
(7, 'Financial Management I: halal earning, budgeting, debt', '["7", "Financial Management I: halal earning, budgeting, debt", "Plan halal budget; explain debt ethics", "Budget exercise", "Worksheet"]'::jsonb, '- **Week 7 — Finance I:** Halal earning, needs/wants, budgeting, saving, debt recording/repayment, extravagance prohibition.', 'TOPIC: Earning, needs, saving and debt ethics

Meaning: Financial management in Islam is stewardship (amanah) of wealth Allah entrusts: earn halal, spend without extravagance or miserliness, save for needs, give zakah/sadaqah, avoid riba and debt traps, and record obligations honestly. Wealth is a test, not proof of Allah''s love; poverty is not proof of His anger.

Halal earning:
1. Work and trade are honoured; the Prophet ﷺ and Companions traded, farmed and worked. Begging while able to work is discouraged; dignity of labour applies to every lawful job.
2. Halal income excludes riba (Week 8), gambling (maysir), theft, fraud, bribery, cheating in measure/quality, selling prohibited goods, and wages for haram work. Doubtful income requires scholar guidance, not self-justification.
3. Contracts must be clear: price, quantity, quality, delivery and payment time recorded; the longest verse of the Qur''an (2:282, in outline) commands writing debts. Clarity prevents disputes.

Budgeting and spending:
1. Needs before wants: food, housing, health, education, transport, family maintenance; then savings; then lawful enjoyment. The Qur''an forbids extravagance (israf, 7:31; squandering 17:26–27) and miserliness (17:29, hand chained to the neck) alike — paraphrases — balance (wasat).
2. Simple budget rule for learners (example, not revelation): income divided into needs, savings, giving and personal wants by percentages the family chooses; track spending for one month before judging.
3. Saving and planning: emergency fund, school fees, tools for trade, old age; cooperative saving (ajo/esusu) must be transparent and riba-free to be acceptable — verify local practice with scholars.
4. Family maintenance (nafaqah) is a duty according to means; children''s education and parents'' care precede luxury display and social-media show.

Debt ethics:
1. Debt is permitted for need with intention to repay; the Prophet ﷺ sought refuge from burdensome debt in hadith themes. Borrowing for show, ceremonies beyond means or gambling is blameworthy.
2. Record debt, witnesses where appropriate, repay on time; delay by one able to pay is injustice (hadith theme, verify source). Creditor should grant respite to one in hardship (2:280 in paraphrase); debtor must not hide or lie.
3. Interest-bearing loans are riba (Week 8); alternatives include saving first, family qard hasan, cooperative funds, lawful trade partnerships and negotiating instalments without interest penalties — scholar guidance for contracts.

```
   HALAL INCOME
      |
  +---+---------+----------+-----------+
  |             |          |           |
 NEEDS       SAVINGS     ZAKAH/     LAWFUL WANTS
 family,     emergency,  SADAQAH    no israf,
 health,     fees, tools            no show
 education
      Debt: only for need, recorded, repaid; no riba
```

Summary: Islamic financial management earns halal, budgets needs before wants, saves, gives, records contracts/debts and repays promptly without riba or extravagance. Wealth is a trust and test.

Practice:
1. Define financial stewardship and state three haram income sources.
2. Distinguish need, want, israf and miserliness with examples.
3. Why does Qur''an 2:282 command writing debts?
4. State three debt ethics for debtor and two for creditor.
5. Draft a one-month learner budget outline from a stated allowance: needs, savings, giving, wants.

Answers:
1. Amanah management of wealth; riba, gambling, fraud/bribery/theft. Any three.
2. Examples must be concrete and balanced.
3. Clarity, memory, dispute prevention, justice.
4. Debtor: need only, record, intend/repay, honesty. Creditor: respite in hardship, no riba/oppression.
5. Percentages/amounts sum correctly; needs first, giving included.'),
(8, 'Financial Management II: zakah, sadaqah, riba, trade ethics', '["8", "Financial Management II: zakah, sadaqah, riba, trade ethics", "Distinguish zakah/sadaqah; explain riba prohibition", "Calculation outline; scenarios", "Chart"]'::jsonb, '- **Week 8 — Finance II:** Zakah purpose/outline, sadaqah, riba, honest trade, workers'' rights, inheritance principles outline only.', 'TOPIC: Purification of wealth and honest markets

Meaning: Zakah (زكاة) is obligatory charity on specified wealth, purifying wealth and supporting entitled categories. Sadaqah is voluntary charity in money, goods, service or kind word. Riba (ربا) is prohibited increase, classically interest on loans and specified unequal exchanges. Trade ethics join worship to market: honest measure, clear defects, fair wages and no exploitation.

Zakah in outline:
1. Purpose: purification (tazkiyah of wealth), gratitude, poverty relief, social solidarity; zakah is worship and a known right of the beggar and deprived in wealth (51:19 in paraphrase, of the righteous generally — confirm the approved textbook''s use for zakah), not favour.
2. Conditions in outline: Muslim owner, full ownership, nisab threshold reached, one lunar year (hawl) for money/trade goods, growth potential; rates commonly taught include 2.5% on money/trade goods and specified rates for livestock/agriculture — verify all figures, nisab and categories in approved textbook. Do not calculate personal zakah in class as advice.
3. Recipients: eight categories in Qur''an 9:60 (poor, needy, zakah administrators, hearts to reconcile, freeing captives, debtors, in Allah''s cause, stranded traveller — paraphrase). Teach categories from text; application to modern institutions needs scholars.
4. Zakat al-fitr before Eid al-Fitr purifies fasting and feeds the poor; amount/food staple per local scholarly guidance.

Sadaqah, riba and trade:
1. Sadaqah includes money, food, removing harm, smiling, helping carry load and every good deed in hadith themes; secret charity protects sincerity, public charity may encourage others.
2. Riba prohibition: Allah permitted trade and forbade riba (2:275, paraphrase); riba exploits need and grows wealth without productive risk/work. Modern interest, late-payment interest and some financial products require scholar analysis; learners must not label every bank service without knowledge, nor excuse clear interest.
3. Honest trade: full measure/weight (83:1–3 warning against defrauding), disclose defects, no false oath, no hoarding essentials to force prices (ihtikar outline), no selling what one does not own/possess in prohibited forms — details in textbook.
4. Workers'' rights: agreed wage, prompt payment (hadith theme: pay worker before sweat dries — reported in Ibn Majah as commonly cited; verify wording and grading), safe conditions, no humiliation. Employers'' rights: honest work, care of tools, keeping time.
5. Inheritance (mirath) principles outline only: shares fixed by Qur''an (4:11–12, 4:176 in outline) protect women, children and parents; wills (wasiyyah) limited and debts/funeral costs settled first. No share calculations unless textbook requires them.

|  | Zakah | Sadaqah |
|---|---|---|
| Status | Obligatory when conditions met | Voluntary |
| Wealth | Specified, nisab/hawl | Any amount/deed |
| Recipients | Eight categories (9:60) | Wider, including general good |
| Purpose | Purify wealth, right of poor | Reward, mercy, solidarity |

Summary: Zakah purifies specified wealth for Qur''anic categories; sadaqah widens giving to every good; riba is forbidden exploitation; honest trade and prompt wages complete Islamic finance.

Practice:
1. Define zakah, sadaqah and riba.
2. State four zakah conditions in outline and why figures need textbook verification.
3. List the eight zakah categories from 9:60 in paraphrase.
4. Distinguish trade profit from riba.
5. Give three trade-ethics rules and two workers'' rights.

Answers:
1. As Meaning.
2. Ownership, nisab, hawl, specified wealth; rates/nisab values and modern application need verified sources/scholars.
3. As notes.
4. Profit from lawful sale/risk/work; riba guaranteed increase on loan/exchange without lawful counter-value.
5. Full measure, disclose defects, no false oath/hoarding; agreed/prompt wage, safety/dignity.'),
(9, 'Tazkiyah — spiritual development and akhlaq', '["9", "Tazkiyah — spiritual development and akhlaq", "Explain purification of heart and daily practices", "Self-audit (private)", "Chart"]'::jsonb, '- **Week 9 — Tazkiyah:** Heart diseases/cures, salah, Qur''an, dhikr, fasting, charity, company, digital akhlaq.', 'TOPIC: Purification of the heart and daily discipline

Meaning: Tazkiyah (تزكية) is purification and growth of the soul: removing diseases of the heart and adorning it with faith, sincerity, patience, gratitude and good character (akhlaq). Qur''an links success to purifying the soul (91:9–10 in paraphrase). Tazkiyah is not withdrawal from school, family or work; it is worship and character inside daily life.

Diseases and cures:
1. Pride (kibr) and showing off (riya): cure by remembering origin/death, secret good deeds, accepting correction, serving others.
2. Envy (hasad): cure by gratitude, praying for the envied person, remembering Allah''s distribution of provision.
3. Anger (ghadab): cure by silence, wudu and changing position (Abu Dawud, as commonly cited — verify grading), remembering the hadith theme on strength as self-control (verify source/grading).
4. Greed and love of world (hubb al-dunya): cure by charity, visiting graves/sick, contentment (qana''ah), lawful earning without worshipping wealth.
5. Heedlessness (ghaflah): cure by Qur''an, dhikr, prayer on time, good company, accounting oneself (muhasabah) nightly in private.

Daily tazkiyah programme:
1. Salah on time with presence (khushu''), congregation where possible, nawafil as able; fasting Ramadan and voluntary fasts as health/scholar guidance allows.
2. Qur''an daily reading with meaning, memorisation checked from mushaf, morning/evening adhkar from approved sources.
3. Dhikr, dua, istighfar (seeking forgiveness), salawat upon the Prophet ﷺ; repentance (tawbah) with stopping sin, remorse, resolve and restoring rights.
4. Good company and teachers; avoiding gatherings/content that normalise sin, mockery and waste of time. Digital akhlaq: no pornography, gossip, fraud, plagiarism or incitement; verify before sharing; guard prayer times from phones.
5. Service: parents, neighbours, poor, school community; akhlaq at home is the first test — gentleness to family outweighs public piety display.

```
   TAZKIYAH
   Remove: pride, riya, envy, anger, greed, heedlessness
      |  salah, Qur''an, dhikr, fasting, charity, company
   Grow: sincerity, patience, gratitude, humility, mercy
      -> akhlaq at home, school, market, online
```

Summary: Tazkiyah purifies the heart from pride, envy, anger, greed and heedlessness through salah, Qur''an, dhikr, fasting, charity, repentance and good company. Its fruit is akhlaq, first at home and online as well as in public.

Practice:
1. Define tazkiyah with Qur''an 91:9–10 in paraphrase.
2. Match three heart diseases to cures.
3. State four conditions/elements of sincere tawbah including restoring rights.
4. Design a realistic daily tazkiyah routine for an SS1 learner.
5. Give three digital-akhlaq rules linked to tazkiyah.

Answers:
1. Purification/growth of soul; success for who purifies it.
2. Any three accurate matches.
3. Stop sin, remorse, resolve not to return, restore rights/seek pardon.
4. Prayer, Qur''an, dhikr, study, family service, sleep; realistic times.
5. No gossip/incitement/fraud/immoral content; verify; guard time/prayer. Any three.'),
(10, 'Revision', '["10", "Revision", "Answer WAEC-style questions Weeks 1–9", "Timed practice", "Practice paper"]'::jsonb, '- **Week 10 — Revision:** Mixed objective/essay practice with answers.', 'TOPIC: Revision of Weeks 1–9 and WAEC-style practice

Meaning: No new topic. The term''s argument: Qur''an and Hadith (Weeks 1–2) govern family breakdown with justice (Weeks 3–4), bind Muslims and humanity in brotherhood (Weeks 5–6), purify wealth (Weeks 7–8) and purify the heart (Week 9). WAEC answers define Arabic terms, cite Qur''an/Hadith by reference, explain and apply. Confirm current WAEC syllabus/paper pattern before mocks.

Rapid revision map:
1. Al-Insan: creation, feeding poor/orphan/captive sincerely, Paradise, patience/night worship.
2. Hadith: intention, Islam/iman/ihsan, love for brother, leave idle matters; verify wording/grading.
3. Talaq: last resort, arbitration, raj''i/ba''in, safeguards, children.
4. Iddah: three quru'', three months, pregnancy till birth, widow four months ten days, none before consummation.
5. Islamic brotherhood: 49:10, reconcile justly, no mockery/suspicion/ghibah (49:11–12).
6. Human brotherhood: 49:13 diversity, 17:70 dignity, justice 4:135/5:8, kindness 60:8.
7. Finance I: halal earning, budget, no israf, record/repay debt.
8. Finance II: zakah conditions/categories 9:60, sadaqah, riba forbidden, honest trade/wages.
9. Tazkiyah: heart diseases/cures, salah/Qur''an/dhikr/tawbah, akhlaq at home/online.

Practice (objective):
1. Surah Al-Insan is chapter: A. 49 B. 65 C. 76 D. 91.
2. In Al-Insan the righteous feed poor, orphan and: A. captive B. king C. merchant D. traveller only.
3. Revocable divorce is: A. ba''in kubra B. raj''i C. khul'' only D. faskh only.
4. Widow''s iddah (not pregnant) is: A. three cycles B. three months C. four months ten days D. one year.
5. "Believers are but brothers" is Qur''an: A. 49:10 B. 2:282 C. 65:4 D. 91:9.
6. Zakah recipients are listed in: A. 9:60 B. 30:21 C. 49:13 D. 76:8.
7. Riba means: A. honest profit B. prohibited increase/interest C. voluntary charity D. budget.
8. Tazkiyah means: A. waiting period B. purification of soul C. arbitration D. naturalisation.

Practice (essay class drill — choose two, 25 minutes each; this is not the WAEC paper format, confirm current WAEC structure — commonly six essays, compulsory plus optionals — before mocks):
1. Discuss gratitude and feeding others in Surah Al-Insan.
2. Explain talaq safeguards and iddah wisdom in Islam.
3. Compare ukhuwwah islamiyyah and ukhuwwah insaniyyah.
4. Explain how zakah, sadaqah and riba prohibition purify wealth and society.
5. Discuss tazkiyah as daily discipline for a senior secondary learner.

Answers (objective): 1-C, 2-A, 3-B, 4-C, 5-A, 6-A, 7-B, 8-B.
Essay marking guide: definition/introduction (2), Qur''an/Hadith evidence by reference (5), four explained points (12), application/distinction (4), conclusion (2) — total 25 per essay in this drill; confirm the current WAEC mark scheme before mocks. Penalise invented hadith wording, personal fatwas, and fiqh detail contradicting the approved textbook without noting differences.

Summary: SS1 Islamic Studies Second Term joins Qur''an/Hadith foundations to family justice, brotherhood, purified wealth and purified heart. Knowledge must become worship, character and trustworthy citizenship.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'financial-accounting', 'Financial Accounting', 'business', 12, true, '["Week", "Topic", "Key content", "WAEC foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing; do not label this \"the NERDC scheme\" until seen. Some schemes give the three-column cash book two full weeks and place bank reconciliation, errors/suspense or ratios in Third Term — Weeks 2, 6 and 9 then serve as WAEC foundation. Move whole weeks, not parts, to match a state scheme.\n2. **Terminology:** WAEC papers still use trading account, profit and loss account and balance sheet, and stock/debtors/creditors; modern texts may say income statement, statement of financial position, inventory, receivables and payables. Both sets are given so students recognise either.\n3. **Money figures are teaching figures**, chosen round for SS1 arithmetic. They are not prices, bank charges, tax rates or fees and must not be quoted as current. Tables marked ₦''000 are in thousands of naira.\n4. **Adjustments ceiling:** Week 9 covers accruals, prepayments, straight-line depreciation and provision for doubtful debts in outline. If the state ceiling stops at unadjusted final accounts, teach Week 9 as extension and examine only Weeks 1–8.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: it is revision with a timed mock in WAEC style, full answers and examination technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Three-column cash book', '["1", "Three-column cash book", "Discount allowed/received, contra entries, balancing, posting discounts", "Cash book preparation and balances"]'::jsonb, '- **Week 1 — Three-column cash book:** Cash, bank and discount columns on both sides; trade discount versus cash discount; discount allowed (debit side) and discount received (credit side); contra entries (cash paid into bank, cash withdrawn for office use); balancing cash and bank columns; totalling — never balancing — discount columns; posting discount totals to the ledger.', 'TOPIC: Cash, bank and discount columns; contra entries; balancing

Meaning: The cash book is both a subsidiary book (book of prime entry) and a ledger account for cash and bank. The three-column cash book adds a **discount column** on each side. Two kinds of discount must never be confused. **Trade discount** is a reduction in the list price given at the point of sale (for bulk buying or to a fellow trader); it is deducted on the invoice and **never entered in the books** — only the net amount is recorded. **Cash discount** is a reduction given for prompt payment of a debt. **Discount allowed** is cash discount we give to a debtor who pays us promptly — an expense, entered in the discount column on the **debit (receipts) side** of the cash book. **Discount received** is cash discount a creditor gives us when we pay promptly — income, entered in the discount column on the **credit (payments) side**.

Rules that earn WAEC marks:
1. Cash and bank columns are **balanced**; discount columns are only **totalled** — they never carry a balance.
2. The discount allowed total is posted to the **debit** of the Discount Allowed account; the discount received total to the **credit** of the Discount Received account.
3. In each personal account, cash/bank **and** discount are entered, so the debt is fully cleared: a debtor owing ₦50,000 who pays ₦47,000 by cheque with ₦3,000 discount allowed is credited with ₦47,000 (bank) and ₦3,000 (discount allowed).
4. A **contra entry** moves money between cash and bank within the same cash book: cash paid into bank is credited in the cash column and debited in the bank column; cash withdrawn from bank for office use is the reverse. Mark both lines "C" in the folio column. Contra entries are not posted to any other ledger account.
5. A bank column credit balance is an **overdraft** — money owed to the bank.

Worked example — Adaeze Stores, January (all figures ₦):
Opening balances 1 Jan: cash ₦20,000, bank ₦150,000. 2 Jan cash sales ₦45,000. 3 Jan paid supplier Bello, who was owed ₦40,000, by cheque ₦38,000, discount received ₦2,000. 4 Jan debtor Ade paid by cheque ₦47,000, discount allowed ₦3,000. 5 Jan paid cash into bank ₦30,000. 6 Jan withdrew cash from bank for office use ₦10,000. 7 Jan paid rent by cheque ₦25,000. 8 Jan cash purchases ₦12,000.

| Date | Details | Folio | Discount allowed ₦ | Cash ₦ | Bank ₦ | Date | Details | Folio | Discount received ₦ | Cash ₦ | Bank ₦ |
|---|---|---|---:|---:|---:|---|---|---|---:|---:|---:|
| Jan 1 | Balance b/d | | | 20,000 | 150,000 | Jan 3 | Bello (supplier) | | 2,000 | | 38,000 |
| Jan 2 | Sales | | | 45,000 | | Jan 5 | Bank (contra) | C | | 30,000 | |
| Jan 4 | Ade (debtor) | | 3,000 | | 47,000 | Jan 6 | Cash (contra) | C | | | 10,000 |
| Jan 5 | Cash (contra) | C | | | 30,000 | Jan 7 | Rent | | | | 25,000 |
| Jan 6 | Bank (contra) | C | | 10,000 | | Jan 8 | Purchases | | | 12,000 | |
| | | | | | | Jan 31 | Balance c/d | | | 33,000 | 154,000 |
| | **Total** | | **3,000** | **75,000** | **227,000** | | **Total** | | **2,000** | **75,000** | **227,000** |
| Feb 1 | Balance b/d | | | 33,000 | 154,000 | | | | | | |

Check the arithmetic aloud: cash receipts 20,000 + 45,000 + 10,000 = 75,000; cash payments 30,000 + 12,000 = 42,000; balance 75,000 − 42,000 = **₦33,000**. Bank receipts 150,000 + 47,000 + 30,000 = 227,000; bank payments 38,000 + 10,000 + 25,000 = 73,000; balance 227,000 − 73,000 = **₦154,000**. Both columns agree side-to-side once the balance c/d is added. Posting: Dr Discount Allowed ₦3,000; Cr Discount Received ₦2,000; Cr Ade ₦47,000 and ₦3,000; Dr Bello ₦38,000 and ₦2,000.

Summary: Trade discount is never recorded; cash discount is. Discount allowed sits on the debit side and is an expense; discount received sits on the credit side and is income. Contra entries move money between the cash and bank columns. Balance cash and bank; total discounts only.

Practice:
1. Distinguish trade discount from cash discount, giving one example of each.
2. Prepare a three-column cash book for February: opening cash ₦10,000, bank ₦80,000; cash sales ₦28,000; debtor Musa paid cheque ₦36,000, discount allowed ₦4,000; paid cash into bank ₦20,000; paid supplier Ngozi cheque ₦30,000, discount received ₦2,000; withdrew cash for office ₦5,000; paid wages in cash ₦9,000; paid electricity by cheque ₦18,000. Balance the book.
3. State how the two discount totals in Question 2 are posted, and what is entered in Musa''s and Ngozi''s personal accounts.
4. What does a credit balance in the bank column mean?

Answers:
1. Trade discount: reduction of list price at sale (e.g. 10% off for buying 100 cartons) — not entered. Cash discount: reduction for prompt payment (e.g. 5% if paid within 7 days) — entered as discount allowed/received.
2. Cash receipts 10,000 + 28,000 + 5,000 = 43,000; payments 20,000 + 9,000 = 29,000; **cash balance ₦14,000**. Bank receipts 80,000 + 36,000 + 20,000 = 136,000; payments 30,000 + 5,000 + 18,000 = 53,000; **bank balance ₦83,000**. Discount allowed total ₦4,000; discount received total ₦2,000.
3. Dr Discount Allowed ₦4,000; Cr Discount Received ₦2,000. Musa credited ₦36,000 + ₦4,000 = ₦40,000 (debt cleared). Ngozi debited ₦30,000 + ₦2,000 = ₦32,000.
4. A bank overdraft — the business owes the bank.'),
(2, 'Bank reconciliation', '["2", "Bank reconciliation", "Adjusted cash book, unpresented cheques, uncredited lodgements, statement", "Reconciliation statement"]'::jsonb, '- **Week 2 — Bank reconciliation:** Why cash book and bank statement differ; bank charges, standing orders/direct debits, credit transfers and dishonoured cheques (cash-book adjustments); unpresented cheques and uncredited lodgements (timing differences); adjusted cash book first, then reconciliation statement.', 'TOPIC: Adjusted cash book and reconciliation statement

Meaning: The bank column of the cash book and the bank statement should show the same balance, but at any month-end they usually differ. A bank reconciliation statement explains the difference and proves both records. Causes fall into two groups, and separating them is the whole skill:

| Group | Items | Treatment |
|---|---|---|
| In the statement, not yet in the cash book | Bank charges and interest; standing orders (customer''s instruction to bank) and direct debits (drawn by creditor); credit transfers/direct lodgements by customers; dishonoured cheques; dividends/interest credited | **Adjust the cash book first** — these are real entries the business had not recorded |
| In the cash book, not yet in the statement (timing differences) | Unpresented cheques (issued, not yet presented for payment); uncredited lodgements (paid in, not yet credited by the bank) | **Reconciliation statement only** — do not touch the cash book |
| Errors in the bank statement (made by the bank) | Wrong amounts or another customer''s entries in the statement | **Reconciliation statement only** (or have the bank amend it) — do not touch the cash book |

Method (WAEC order): (1) Update/adjust the cash book with statement-only items to get the **adjusted (corrected) cash book balance**. (2) Prepare the reconciliation statement starting from either the adjusted cash book balance or the bank statement balance, adding/subtracting timing differences to reach the other. State clearly which balance you start from. Sign care: an unpresented cheque has already reduced the cash book but not the statement, so the statement is higher by that amount; an uncredited lodgement has increased the cash book but not the statement, so the statement is lower by that amount.

Worked example: On 31 March the cash book bank column showed a debit balance of ₦86,500. The bank statement showed ₦96,500. Investigation found: bank charges ₦1,500 and a direct debit for insurance ₦8,000 not in the cash book; a credit transfer of ₦12,000 from a customer not in the cash book; an unpresented cheque of ₦22,500; an uncredited lodgement of ₦15,000.

Step 1 — Adjusted cash book (bank column only):

| Date | Details | ₦ | Date | Details | ₦ |
|---|---|---:|---|---|---:|
| Mar 31 | Balance b/d | 86,500 | Mar 31 | Bank charges | 1,500 |
| Mar 31 | Credit transfer (customer) | 12,000 | Mar 31 | Insurance (direct debit) | 8,000 |
| | | | Mar 31 | Balance c/d | 89,000 |
| | **Total** | **98,500** | | **Total** | **98,500** |
| Apr 1 | Balance b/d | 89,000 | | | |

Adjusted balance: 86,500 + 12,000 − 1,500 − 8,000 = **₦89,000 debit**.

Step 2 — Bank reconciliation statement at 31 March:

| Item | ₦ |
|---|---:|
| Balance per bank statement | 96,500 |
| Add: Uncredited lodgement | 15,000 |
| | 111,500 |
| Less: Unpresented cheque | (22,500) |
| **Balance per adjusted cash book** | **89,000** |

The two records now agree: 96,500 + 15,000 − 22,500 = 89,000. Benefits of reconciling monthly: errors and fraud are detected early, dishonoured cheques are noticed, and the true bank balance is known before spending. A dishonoured cheque is reversed in the cash book (credit bank, debit the debtor again) — the debt revives.

Summary: Adjust the cash book for charges, direct debits, credit transfers and dishonoured cheques. Reconcile only for unpresented cheques, uncredited lodgements and errors in the bank statement. Always show which balance you start from and arrive at the other.

Practice:
1. List four causes of difference between the cash book bank balance and the bank statement, stating the treatment of each.
2. Cash book bank balance ₦54,000 debit; statement balance ₦56,000. Bank charges ₦1,000 and a dishonoured cheque ₦6,000 are in the statement only; unpresented cheques ₦14,000; uncredited lodgement ₦5,000. Prepare the adjusted cash book balance and the reconciliation statement.
3. Why should a business reconcile its bank account every month? Give three reasons.

Answers:
1. Any four from the table above, correctly grouped.
2. Adjusted cash book: 54,000 − 1,000 − 6,000 = **₦47,000 debit**. Reconciliation: statement 56,000 + uncredited 5,000 − unpresented 14,000 = **₦47,000**, agreeing with the adjusted cash book.
3. Detects errors/fraud early; reveals dishonoured cheques and charges; shows the true balance available for payments.'),
(3, 'Petty cash book and imprest', '["3", "Petty cash book and imprest", "Imprest system, analytical columns, reimbursement, vouchers", "Petty cash preparation"]'::jsonb, '- **Week 3 — Petty cash book:** Meaning and need; imprest system and float; petty cash vouchers; analytical (analysis) columns; balancing and reimbursement to restore the imprest; posting column totals.', 'TOPIC: Imprest, analytical columns and reimbursement

Meaning: Small payments — transport fares, postage, stationery, refreshments, minor repairs — would clutter the main cash book, so they are recorded in a **petty cash book** kept by a petty cashier. Under the **imprest system** the petty cashier is given a fixed float (the imprest, e.g. ₦30,000). As money is spent against numbered **petty cash vouchers** (each supported by a receipt where possible and approved by a senior officer), the balance falls. At the end of the period the chief cashier reimburses exactly the amount spent, restoring the float to ₦30,000. The reimbursement therefore equals total petty expenditure — a built-in control: the float can never quietly grow or shrink, and every naira is vouched.

The petty cash book is usually **analytical**: beside the total payments column there are analysis columns (transport, stationery, postage, etc.). Each payment is entered once in the total column and again in its analysis column. At period-end the analysis column totals are posted to the debit of the respective expense accounts; the petty cash account itself is debited only with the original float and each reimbursement is a transfer from bank/cash (Dr Petty Cash, Cr Bank in the main cash book). Advantages: relieves the main cash book, controls small spending, provides analysed expense totals, and limits cash at risk to the float.

Worked example — imprest ₦30,000 for March:

| Date | Details | Voucher | Receipts ₦ | Total payments ₦ | Transport ₦ | Stationery ₦ | Postage ₦ | Refreshment ₦ | Repairs ₦ | Sundry ₦ |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|
| Mar 1 | Balance b/d (imprest) | | 30,000 | | | | | | | |
| Mar 3 | Taxi fare | 1 | | 4,200 | 4,200 | | | | | |
| Mar 6 | Paper and ink | 2 | | 3,500 | | 3,500 | | | | |
| Mar 9 | Stamps | 3 | | 1,800 | | | 1,800 | | | |
| Mar 13 | Tea for visitors | 4 | | 2,400 | | | | 2,400 | | |
| Mar 18 | Repair of fan | 5 | | 5,600 | | | | | 5,600 | |
| Mar 24 | Cleaning materials | 6 | | 1,500 | | | | | | 1,500 |
| Mar 31 | Balance c/d | | | 11,000 | | | | | | |
| | **Total** | | **30,000** | **30,000** | **4,200** | **3,500** | **1,800** | **2,400** | **5,600** | **1,500** |
| Apr 1 | Balance b/d (next period) | | 11,000 | | | | | | | |
| Apr 1 | Bank (reimbursement, next period) | | 19,000 | | | | | | | |

Check: payments 4,200 + 3,500 + 1,800 + 2,400 + 5,600 + 1,500 = **₦19,000**; balance 30,000 − 19,000 = **₦11,000**; reimbursement ₦19,000 restores the imprest to ₦30,000 (entered in the main cash book: Cr Bank ₦19,000, Dr Petty Cash ₦19,000; the two April rows open the next period and are not part of March''s ₦30,000 total). The analysis columns also total ₦19,000 — they must, or an entry has been analysed wrongly. Posting: Dr Transport ₦4,200, Dr Stationery ₦3,500, Dr Postage ₦1,800, Dr Refreshment ₦2,400, Dr Repairs ₦5,600, Dr Sundry Expenses ₦1,500.

Summary: Imprest = fixed float; spend against vouchers; reimbursement equals amount spent and restores the float. Analysis column totals must equal total payments and are posted to expense accounts.

Practice:
1. Explain the imprest system and state three advantages.
2. Imprest ₦20,000. Payments: transport ₦3,800, stationery ₦2,600, postage ₦1,200, repairs ₦4,500, refreshment ₦1,600. Find total payments, closing balance and reimbursement.
3. Why must every petty payment have a voucher?

Answers:
1. Fixed float, vouched spending, reimbursement of amount spent restoring the float. Advantages: control of small cash, main cash book relieved, analysed totals, limited cash at risk (any three).
2. Total 3,800 + 2,600 + 1,200 + 4,500 + 1,600 = **₦13,700**; balance 20,000 − 13,700 = **₦6,300**; reimbursement **₦13,700**.
3. The voucher is evidence and authorisation; without it spending cannot be verified and fraud is easy.'),
(4, 'Journals, subsidiary books and ledger posting', '["4", "Journals, subsidiary books and ledger posting", "Day books, general journal, personal/nominal/real accounts, balancing ledgers", "Posting and ledger accounts"]'::jsonb, '- **Week 4 — Journals and posting:** Sales, purchases, returns inwards and returns outwards day books; general journal for non-routine entries; classification of accounts (personal, real, nominal); posting day-book totals and personal entries; balancing a ledger account.', 'TOPIC: Day books, general journal and classification of accounts

Meaning: Credit transactions are first recorded in **subsidiary books** (books of prime entry) from source documents, then **posted** to the ledger. Cash transactions go through the cash book (Weeks 1–3); the remaining routine books are:

| Subsidiary book | Source document | Records | Posting |
|---|---|---|---|
| Sales day book | Invoice issued | Credit sales only | Dr each debtor; Cr Sales account with the total |
| Purchases day book | Invoice received | Credit purchases of goods for resale | Cr each creditor; Dr Purchases account with the total |
| Returns inwards day book | Credit note issued | Goods returned by customers | Cr each debtor; Dr Returns Inwards with the total |
| Returns outwards day book | Credit note received | Goods returned to suppliers | Dr each creditor; Cr Returns Outwards with the total |
| General journal | Various (memos, agreements) | Non-routine entries: opening entries, asset purchases on credit, bad debts written off, corrections, transfers | Dr and Cr as stated in the journal narration |
| Cash book / petty cash book | Receipts, cheque stubs, vouchers | Cash/bank receipts and payments; small payments | As Weeks 1–3 |

Cash sales and cash purchases never enter the day books — they are already in the cash book. The **general journal** is ruled with Date, Particulars, Folio, Debit and Credit columns; the account debited is written first at the margin, the account credited indented below it, followed by a short narration in brackets explaining the entry.

**Classification of accounts:** *Personal* accounts are for persons and firms (debtors, creditors, capital, drawings) — rule: debit the receiver, credit the giver. *Real* accounts are for assets (equipment, stock, cash, bank) — debit what comes in, credit what goes out. *Nominal* accounts are for expenses, losses, incomes and gains (rent, salaries, sales, discount received) — debit expenses and losses, credit incomes and gains. Classification decides both the double entry and where a balance falls in the trial balance and final accounts.

Worked example — one week at Bello Enterprises (₦''000):
Credit sales: Ade 60, Bello 45, Chidi 30. Credit purchases: Musa 80, Ngozi 50. Returns inwards from Ade 8. Returns outwards to Musa 6. Equipment bought on credit from TechSupplies 120. Bad debt written off (Chidi) 5.

Sales day book:

| Date | Customer | Invoice | ₦''000 |
|---|---|---|---:|
| Week 4 | Ade | 101 | 60 |
| Week 4 | Bello | 102 | 45 |
| Week 4 | Chidi | 103 | 30 |
| | **Total — Cr Sales account** | | **135** |

Purchases day book:

| Date | Supplier | Invoice | ₦''000 |
|---|---|---|---:|
| Week 4 | Musa | 55 | 80 |
| Week 4 | Ngozi | 56 | 50 |
| | **Total — Dr Purchases account** | | **130** |

General journal:

| Date | Particulars | Folio | Debit ₦''000 | Credit ₦''000 |
|---|---|---|---:|---:|
| Week 4 | Equipment account | | 120 | |
| | &nbsp;&nbsp;&nbsp;&nbsp;TechSupplies account | | | 120 |
| | *(Equipment bought on credit)* | | | |
| Week 4 | Bad Debts account | | 5 | |
| | &nbsp;&nbsp;&nbsp;&nbsp;Chidi account | | | 5 |
| | *(Bad debt written off)* | | | |

Ledger posting (extracts, ₦''000). Sales account:

| Date | Details | ₦''000 | Date | Details | ₦''000 |
|---|---|---:|---|---|---:|
| | Balance c/d | 135 | | Sales day book total | 135 |
| | | **135** | | | **135** |
| | | | | Balance b/d | 135 |

Ade account (debtor):

| Date | Details | ₦''000 | Date | Details | ₦''000 |
|---|---|---:|---|---|---:|
| | Sales | 60 | | Returns inwards | 8 |
| | | | | Balance c/d | 52 |
| | | **60** | | | **60** |
| | Balance b/d | 52 | | | |

Musa account (creditor):

| Date | Details | ₦''000 | Date | Details | ₦''000 |
|---|---|---:|---|---|---:|
| | Returns outwards | 6 | | Purchases | 80 |
| | Balance c/d | 74 | | | |
| | | **80** | | | **80** |
| | | | | Balance b/d | 74 |

Chidi account: Dr Sales 30; Cr Bad debts 5; balance c/d 25 (Dr). Bello owes 45 (Dr). Ngozi is owed 50 (Cr). Purchases account Dr 130; Returns Inwards Dr 8; Returns Outwards Cr 6; Equipment Dr 120; TechSupplies Cr 120; Bad Debts Dr 5. Every debit has its credit: day-book and journal debits 135 + 130 + 8 + 6 + 120 + 5 = 404; credits likewise 404.

Balancing an account: total both sides, enter the difference on the smaller side as Balance c/d, total again so both sides agree, then bring the balance down (b/d) on the opposite side below the totals. A debit balance b/d is an asset or expense; a credit balance b/d is a liability or income.

Summary: Day books record routine credit transactions from invoices and credit notes; totals go to nominal accounts and individual entries to personal accounts. The journal handles everything non-routine, with a narration. Personal, real and nominal rules decide debit and credit.

Practice:
1. Name the subsidiary book and source document for: (a) credit sale, (b) goods returned to a supplier, (c) van bought on credit, (d) cash sale.
2. Credit sales: Efe 40, Funmi 25. Credit purchases: Garba 55. Returns inwards from Efe 4. Journalise a bad debt of 3 written off from Funmi. State the day-book totals and each personal balance.
3. Classify: rent, creditor, equipment, sales, drawings, discount received.

Answers:
1. (a) Sales day book, invoice issued. (b) Returns outwards day book, credit note received. (c) General journal, agreement/invoice. (d) Cash book, receipt — not a day book.
2. Sales day book total **65** (Cr Sales); purchases total **55** (Dr Purchases); returns inwards **4** (Dr Returns Inwards). Journal: Dr Bad Debts 3, Cr Funmi 3. Balances: Efe Dr 40 − 4 = **36**; Funmi Dr 25 − 3 = **22**; Garba Cr **55**.
3. Rent nominal (expense); creditor personal; equipment real; sales nominal (income); drawings personal; discount received nominal (income).'),
(5, 'Trial balance and errors not affecting it', '["5", "Trial balance and errors not affecting it", "Extraction rules, uses/limitations, six error types", "Trial balance extraction"]'::jsonb, '- **Week 5 — Trial balance:** Meaning, purpose and rules for extraction (assets/expenses/drawings debit; capital/liabilities/income credit); preparation from ledger balances; uses and limitations; errors that do not affect agreement.', 'TOPIC: Extraction, uses, limitations and error types

Meaning: A **trial balance** is a list of all ledger balances at a date, debit balances in one column and credit balances in another. If double entry has been kept correctly, the totals agree. It is extracted **before** final accounts are prepared and is not itself a final account. Rules for extraction:

| Debit column | Credit column |
|---|---|
| Assets (equipment, stock, debtors, cash, bank) | Capital |
| Expenses and losses (purchases, rent, salaries, discount allowed, returns inwards, bad debts) | Liabilities (creditors, loans, bank overdraft) |
| Drawings | Incomes and gains (sales, discount received, returns outwards) |

Worked example — trial balance of Adaeze Stores at 31 December (₦''000), the same business carried into Weeks 7–9:

| Account | Debit ₦''000 | Credit ₦''000 |
|---|---:|---:|
| Capital | | 490 |
| Drawings | 50 | |
| Equipment | 300 | |
| Opening stock | 60 | |
| Purchases | 340 | |
| Sales | | 480 |
| Returns inwards | 12 | |
| Returns outwards | | 10 |
| Rent | 40 | |
| Salaries | 70 | |
| Discount allowed | 6 | |
| Discount received | | 8 |
| Debtors | 80 | |
| Creditors | | 60 |
| Cash | 20 | |
| Bank | 110 | |
| Loan | | 40 |
| **Total** | **1,088** | **1,088** |

Re-add on the board: debits 50 + 300 + 60 + 340 + 12 + 40 + 70 + 6 + 80 + 20 + 110 = 1,088; credits 490 + 480 + 10 + 8 + 60 + 40 = 1,088. The trial balance agrees.

Uses: it checks arithmetical accuracy of double entry, summarises all balances in one place, and provides the figures for final accounts. Limitations: agreement is **not proof of complete accuracy**, because these errors do **not** disturb the totals:
1. **Error of omission** — a transaction completely left out (both sides missing).
2. **Error of commission** — right amount, wrong personal account (debited Ade instead of Bello).
3. **Error of principle** — wrong class of account (equipment debited to purchases: capital expenditure treated as revenue).
4. **Error of original entry** — wrong amount in the book of prime entry, posted faithfully both sides (invoice ₦54,000 entered as ₦45,000 everywhere).
5. **Complete reversal of entries** — debit and credit swapped (Dr Sales, Cr Debtor for a credit sale).
6. **Compensating errors** — two unrelated errors of equal amount cancelling each other.

Summary: Debit assets, expenses and drawings; credit capital, liabilities and income. Agreement proves arithmetic, not truth — six error types hide inside an agreeing trial balance.

Practice:
1. State three uses and two limitations of a trial balance.
2. Extract a trial balance: capital 400 Cr, equipment 250 Dr, purchases 200 Dr, sales 350 Cr, rent 30 Dr, debtors 70 Dr, creditors 45 Cr, cash 15 Dr, bank 60 Dr, drawings 25 Dr, loan 55 Cr, salaries 50 Dr, discount received 5 Cr, opening stock 40 Dr. (All ₦''000; find the totals, state whether it agrees and, if not, the suspense entry.)
3. Name the error: (a) a credit sale to Musa debited to Garba; (b) repairs to a van debited to Motor Vehicles account; (c) a cash purchase never recorded at all.

Answers:
1. Uses: arithmetic check, summary of balances, basis for final accounts. Limitations: errors of omission/principle/commission etc. do not show; agreement does not prove transactions were genuine or correctly classified.
2. Debits: 250 + 200 + 30 + 70 + 15 + 60 + 25 + 50 + 40 = **740**. Credits: 400 + 350 + 45 + 55 + 5 = **855**. The trial balance does **not** agree — difference 115. *(This is deliberate practice for Week 6: a suspense account of ₦115,000 **debit** would be opened (debit side is short by 115). In an examination extraction question, first re-check every balance and column before concluding.)*
3. (a) Commission. (b) Principle. (c) Omission.'),
(6, 'Accounting concepts; errors affecting the trial balance', '["6", "Accounting concepts; errors affecting the trial balance", "Concepts/conventions; suspense account and correction journals", "Theory questions; error correction"]'::jsonb, '- **Week 6 — Concepts and suspense:** Entity, going concern, accruals/matching, consistency, prudence, materiality, realisation, historical cost, money measurement, dual aspect; errors affecting agreement; opening a suspense account; journal corrections that clear it.', 'TOPIC: Concepts and conventions; correction through suspense account

Meaning: **Accounting concepts** are the basic rules and assumptions underlying the preparation of accounts. WAEC theory questions ask for meaning, application and sometimes criticism of each:

| Concept | Meaning in one line | Where you see it this term |
|---|---|---|
| Business entity | The business is separate from its owner | Drawings account; capital is a liability of the business to the owner |
| Going concern | The business will continue for the foreseeable future | Assets shown at cost less depreciation, not forced-sale value |
| Accruals / matching | Income and expenses belong to the period they relate to, not when cash moves | Accrued/prepaid adjustments (Week 9) |
| Consistency | Same methods period to period | Same depreciation method and stock valuation each year |
| Prudence | Anticipate losses, never anticipate profits | Provision for doubtful debts; closing stock at lower of cost and net realisable value |
| Materiality | Small items need not follow strict rules if they cannot affect decisions | Petty cash items expensed at once |
| Realisation | Profit is recognised when goods are sold, not produced | Sales recorded on invoice, not on manufacture |
| Historical cost | Assets recorded at original cost | Equipment at purchase price in the balance sheet |
| Money measurement | Only items measurable in money are recorded | Staff skill and reputation excluded |
| Dual aspect | Every transaction has two aspects | Double entry itself; Assets = Capital + Liabilities |

Errors that **do** affect trial-balance agreement include: one-sided omission (only one entry made), entries of unequal amounts, posting to the wrong side, and arithmetical errors in casting (adding) a day book or balancing an account. When the trial balance disagrees and final accounts cannot wait, the difference is placed in a **suspense account** so the trial balance can be made to agree temporarily; each error found is corrected by journal, with the suspense account as one side, until suspense is cleared to zero. Suspense is a temporary parking place, never a permanent account, and a remaining suspense balance in a balance sheet signals uncorrected errors.

Worked example: A trial balance shows debit total exceeding credit total by ₦14,000, so a suspense account is opened with a **credit** balance of ₦14,000. Investigation finds: (1) discount received of ₦5,000 was entered in the cash book but never credited to Discount Received account; (2) a sales invoice of ₦13,000 was debited correctly to the debtor but credited to Sales as ₦4,000; (3) equipment costing ₦60,000 bought by cheque was debited to Purchases account (error of principle — does not affect agreement, no suspense).

General journal corrections:

| No. | Particulars | Debit ₦ | Credit ₦ |
|---|---|---:|---:|
| 1 | Suspense account | 5,000 | |
| | &nbsp;&nbsp;&nbsp;&nbsp;Discount Received account | | 5,000 |
| | *(Discount received omitted from ledger, now recorded)* | | |
| 2 | Suspense account | 9,000 | |
| | &nbsp;&nbsp;&nbsp;&nbsp;Sales account | | 9,000 |
| | *(Sales under-credited by ₦9,000: 13,000 − 4,000)* | | |
| 3 | Equipment account | 60,000 | |
| | &nbsp;&nbsp;&nbsp;&nbsp;Purchases account | | 60,000 |
| | *(Correction of error of principle; no suspense)* | | |

Suspense account:

| Date | Details | ₦ | Date | Details | ₦ |
|---|---|---:|---|---|---:|
| | Discount Received | 5,000 | | Balance b/d (trial balance difference) | 14,000 |
| | Sales | 9,000 | | | |
| | | **14,000** | | | **14,000** |

Suspense is cleared: debits 5,000 + 9,000 = 14,000 = opening credit. Note the discipline: correct the account that is wrong, use suspense only for the missing/incorrect side that caused the disagreement, and never use suspense for errors that did not affect agreement. Quick checks when totals differ: re-add both columns; check the difference is not a single balance omitted or placed in the wrong column (a wrong-column balance makes the difference twice the amount); check day-book castings and account balances.

Summary: Concepts explain *why* accounts are prepared as they are — learn one-line meanings with examples. Suspense holds the trial-balance difference; journal corrections clear it error by error; principle/commission/omission errors are corrected without suspense.

Practice:
1. Explain entity, prudence and accruals, with one example each.
2. A trial balance credit total exceeds debit total by ₦7,500 (suspense debit ₦7,500). Errors found: (a) rent paid ₦9,000 debited to Rent as ₦1,200, cash book correct; (b) returns inwards day book total ₦12,000 posted to Returns Inwards as ₦12,300. Journalise the corrections and show suspense clearing.
3. Why is a suspense account only temporary?

Answers:
1. Entity: business separate from owner (drawings recorded). Prudence: provide for doubtful debts, do not anticipate profit. Accruals: charge rent for the period used, including amounts unpaid at year-end.
2. Rent under-debited by 9,000 − 1,200 = 7,800: Dr Rent ₦7,800, Cr Suspense ₦7,800. Returns inwards overcast: Dr Suspense ₦300, Cr Returns Inwards ₦300. Suspense: opening Dr 7,500 + Dr 300 = 7,800; Cr 7,800 — cleared.
3. It exists only until errors are found and corrected; a permanent balance means the books still contain errors and final accounts are unreliable.'),
(7, 'Final accounts I: trading and profit & loss accounts', '["7", "Final accounts I: trading and profit & loss accounts", "Cost of goods sold, gross profit, net profit", "Sole-trader final accounts"]'::jsonb, '- **Week 7 — Trading and profit & loss accounts:** Format with ruled workings; net sales, cost of goods sold, gross profit; other income; expenses; net profit or net loss; transfer to capital account.', 'TOPIC: Gross profit and net profit of a sole trader

Meaning: At the end of the accounting period the **final accounts** measure performance and position. The **trading account** finds **gross profit** from buying and selling goods; the **profit and loss account** then deducts running expenses (and adds other income) to find **net profit**. Together they are the income statement. Only revenue items enter: purchases and sales of goods, carriage inwards, wages of workers who make/handle goods (trading account); rent, salaries, insurance, discount allowed, depreciation (profit and loss account). Capital items — equipment, drawings, loans — never enter either account. **Closing stock** (goods unsold at period-end, counted and valued at the lower of cost and net realisable value) is credited in the trading account and shown as a current asset in the balance sheet; next period it becomes opening stock.

Formulae to memorise:
- Net sales = Sales − Returns inwards
- Net purchases = Purchases − Returns outwards
- Cost of goods sold = Opening stock + Net purchases + Carriage inwards − Closing stock
- Gross profit = Net sales − Cost of goods sold
- Net profit = Gross profit + Other income − Expenses

Worked example — Adaeze Stores, year ended 31 December, from the Week 5 trial balance (₦''000). Closing stock counted at ₦75,000.

Trading and Profit & Loss Account for the year ended 31 December:

| Item | ₦''000 | ₦''000 |
|---|---:|---:|
| Sales | 480 | |
| Less: Returns inwards | (12) | |
| **Net sales** | | **468** |
| Opening stock | 60 | |
| Add: Purchases | 340 | |
| Less: Returns outwards | (10) | |
| Cost of goods available for sale | 390 | |
| Less: Closing stock | (75) | |
| **Cost of goods sold** | | **(315)** |
| **Gross profit** | | **153** |
| Add: Discount received | | 8 |
| | | 161 |
| Less expenses: | | |
| Rent | 40 | |
| Salaries | 70 | |
| Discount allowed | 6 | |
| **Total expenses** | | **(116)** |
| **Net profit** | | **45** |

Check each line: net sales 480 − 12 = 468. Net purchases 340 − 10 = 330; goods available 60 + 330 = 390; cost of goods sold 390 − 75 = 315. Gross profit 468 − 315 = 153. Net profit 153 + 8 − (40 + 70 + 6) = 153 + 8 − 116 = **₦45,000**. Common WAEC losses of marks: putting returns inwards on the wrong side, forgetting closing stock, including drawings or equipment as expenses, and failing to show workings. In T-account format the same figures appear with cost of goods sold items on the debit side and net sales plus closing stock on the credit side; the balance is gross profit carried to the profit and loss account. If expenses exceed gross profit plus other income, the result is a **net loss**, deducted from capital.

Summary: Trading account → gross profit (net sales − cost of goods sold). Profit and loss account → net profit (gross profit + other income − expenses). Closing stock is credited in trading and carried to the balance sheet.

Practice:
1. Sales 260, returns inwards 10, opening stock 20, purchases 150, returns outwards 5, closing stock 35 (all ₦''000). Calculate net sales, cost of goods sold and gross profit.
2. From Question 1, expenses are rent 30, salaries 45, discount allowed 5, and discount received is 4. Calculate net profit.
3. State where each belongs — trading, profit & loss, or neither: carriage inwards, drawings, discount received, new equipment, closing stock.

Answers:
1. Net sales 250. Cost of goods sold 20 + (150 − 5) − 35 = 130. Gross profit 250 − 130 = **120**.
2. Net profit 120 + 4 − (30 + 45 + 5) = **44**.
3. Carriage inwards — trading. Drawings — neither (capital account/balance sheet). Discount received — profit & loss (income). New equipment — neither (balance sheet asset). Closing stock — trading (credit) and balance sheet (current asset).'),
(8, 'Final accounts II: balance sheet', '["8", "Final accounts II: balance sheet", "Assets, liabilities, capital, working capital, accounting equation", "Balance sheet that balances"]'::jsonb, '- **Week 8 — Balance sheet:** Fixed and current assets; current and long-term liabilities; working capital; capital plus net profit less drawings; proving Assets = Capital + Liabilities.', 'TOPIC: Assets, liabilities, capital and working capital

Meaning: The **balance sheet** (statement of financial position) shows what the business owns and owes at a date. **Fixed (non-current) assets** are held for long-term use (land, buildings, equipment, vehicles). **Current assets** turn into cash within a year (stock, debtors, bank, cash, prepayments). **Current liabilities** fall due within a year (creditors, overdraft, accruals). **Long-term liabilities** fall due after more than a year (loans, debentures). **Working capital = Current assets − Current liabilities**; it is the cushion that pays day-to-day bills. The sheet must satisfy the accounting equation: **Assets = Capital + Liabilities**, or in vertical form, **Net assets = Capital employed**.

Worked example — Adaeze Stores balance sheet at 31 December (₦''000), continuing Weeks 5 and 7 (net profit 45, drawings 50):

| Item | ₦''000 | ₦''000 |
|---|---:|---:|
| **Fixed assets** | | |
| Equipment | | 300 |
| **Current assets** | | |
| Closing stock | 75 | |
| Debtors | 80 | |
| Bank | 110 | |
| Cash | 20 | |
| | 285 | |
| **Current liabilities** | | |
| Creditors | 60 | |
| **Working capital** (285 − 60) | | 225 |
| **Total assets less current liabilities** (300 + 225) | | 525 |
| Less: Long-term liabilities — Loan | | (40) |
| **Net assets** | | **485** |
| **Financed by:** | | |
| Capital | 490 | |
| Add: Net profit | 45 | |
| | 535 | |
| Less: Drawings | (50) | |
| **Capital employed** | | **485** |

Proof in one chain: 300 + 285 − 60 − 40 = 485. Current assets 75 + 80 + 110 + 20 = 285; working capital 285 − 60 = 225; fixed assets plus working capital 300 + 225 = 525; less loan 40 gives net assets **485**. Capital 490 + net profit 45 − drawings 50 = **485**. The balance sheet balances. If it does not balance in an examination, the error is in your figures — recheck that every trial-balance item has been used exactly once: trading/profit-and-loss items in Week 7, the rest here, closing stock in both. Order of liquidity (least liquid first: fixed assets, stock, debtors, bank, cash) is the usual Nigerian presentation; some texts reverse it — follow the school''s format consistently.

Summary: Fixed assets + working capital − long-term liabilities = net assets = capital + net profit − drawings. Working capital measures short-term health; a negative figure is a danger sign even in a profitable business.

Practice:
1. Current assets: stock 35, debtors 40, bank 25, cash 5. Current liabilities: creditors 30. Calculate working capital. (₦''000)
2. Equipment 180, working capital from Question 1, loan 20, capital 200, net profit 44, drawings 9. Prepare the net-assets and capital sections and prove they agree. (₦''000)
3. Distinguish fixed assets from current assets with two examples each.

Answers:
1. Current assets 105; working capital 105 − 30 = **75**.
2. Net assets 180 + 75 − 20 = **235**. Capital employed 200 + 44 − 9 = **235**. The balance sheet balances. *(Checking lesson: never force a balance sheet to balance by inventing a figure; if it disagrees, find the error item by item.)*
3. Fixed: equipment, buildings — held for use over years. Current: stock, debtors — converted to cash within a year.'),
(9, 'Adjustments and simple ratios', '["9", "Adjustments and simple ratios", "Accruals, prepayments, depreciation, doubtful debts; margins and liquidity", "Adjusted final accounts; interpretation"]'::jsonb, '- **Week 9 — Adjustments and ratios:** Accrued and prepaid expenses; depreciation (straight line); bad debts and provision for doubtful debts; gross/net margin, current and acid-test ratios, stock turnover, return on capital employed — calculation and plain interpretation.', 'TOPIC: Accruals, prepayments, depreciation, doubtful debts; interpretation

Meaning: The accruals concept requires charging each period with the expenses and income that belong to it, whether or not cash has moved. Four standard adjustments:
1. **Accrued expense** (used but unpaid at year-end): add to the expense in profit & loss; show as a current liability. Dr Expense, Cr Accruals.
2. **Prepaid expense** (paid in advance): deduct from the expense; show as a current asset. Dr Prepayments, Cr Expense.
3. **Depreciation**: spreading the cost of a fixed asset over its useful life. Straight-line: annual charge = (Cost − Residual value) ÷ Useful life, or a stated percentage of cost. Dr Profit & Loss, Cr Provision for Depreciation (deducted from the asset in the balance sheet). Depreciation is not a cash payment and not a fund for replacement.
4. **Bad debts and provision for doubtful debts**: a debt known to be irrecoverable is written off (Dr Bad Debts, Cr Debtor). A **provision** (allowance) for doubtful debts is prudence applied to debts that may not be paid: a percentage of debtors, charged to profit & loss when created/increased; a decrease in the provision is credited to profit & loss (or deducted from the charge); in the balance sheet the provision is deducted from debtors.

Worked example — Adaeze Stores with adjustments (₦''000): salaries accrued 5; rent prepaid 6 (rent paid 40 covers next period by 6); depreciation on equipment 10% of cost 300 = 30; provision for doubtful debts 5% of debtors 80 = 4 (new provision).

Adjusted profit: unadjusted net profit 45 − accrued salaries 5 + prepaid rent 6 − depreciation 30 − provision 4 = **₦12,000 net profit**. (Rent charged becomes 40 − 6 = 34; salaries charged 70 + 5 = 75.)

Adjusted balance sheet extracts (₦''000):

| Item | ₦''000 | ₦''000 |
|---|---:|---:|
| Equipment at cost | 300 | |
| Less: Provision for depreciation | (30) | |
| **Net book value** | | **270** |
| Current assets: Stock | 75 | |
| Debtors (80 − 4 provision) | 76 | |
| Bank | 110 | |
| Cash | 20 | |
| Prepaid rent | 6 | |
| **Total current assets** | **287** | |
| Current liabilities: Creditors | 60 | |
| Accrued salaries | 5 | |
| **Total current liabilities** | **65** | |
| **Working capital** | | **222** |
| Net assets: 270 + 222 − Loan 40 | | **452** |
| Capital employed: 490 + Adjusted net profit 12 − Drawings 50 | | **452** |

The adjusted sheet still balances: 452 = 452. Every adjustment touches both final accounts — that is the check.

Simple ratios (from Weeks 7–9 figures; net sales 468, gross profit 153, adjusted net profit 12, cost of goods sold 315, average stock (60 + 75) ÷ 2 = 67.5):

| Ratio | Formula | Calculation | Result | Plain meaning |
|---|---|---|---|---|
| Gross margin | Gross profit ÷ Net sales × 100 | 153 ÷ 468 × 100 | 32.69% | About ₦33 gross profit in every ₦100 of sales |
| Net margin | Net profit ÷ Net sales × 100 | 12 ÷ 468 × 100 | 2.56% | Expenses consume most of the gross profit |
| Current ratio | Current assets ÷ Current liabilities | 287 ÷ 65 | 4.42 : 1 | Short-term debts well covered |
| Acid-test ratio | (Current assets − Stock) ÷ Current liabilities | 212 ÷ 65 | 3.26 : 1 | Liquid even without selling stock |
| Stock turnover | Cost of goods sold ÷ Average stock | 315 ÷ 67.5 | 4.67 times | Stock sold and replaced about 4–5 times a year |
| Return on capital employed | Net profit ÷ (Net assets + Long-term loan) × 100 | 12 ÷ 492 × 100 | 2.44% | Low return; state the definition used, as texts vary; where loan interest exists, operating profit before loan interest is the better numerator |

Ratios mean little alone: compare with previous years, similar businesses and the purpose of the user (a bank watches liquidity; the owner watches return). A high current ratio can also mean idle cash or excessive stock.

Summary: Accruals add expense and liability; prepayments reduce expense and add an asset; depreciation spreads asset cost; provisions apply prudence to debtors. Each adjustment hits profit and position together. Ratios turn final accounts into judgements — always interpret, never just calculate.

Practice:
1. Insurance paid ₦48,000 for the year; ₦12,000 relates to next year. Rent owing at year-end ₦7,000. State the profit & loss charges and balance-sheet entries.
2. Equipment cost ₦500,000, residual value ₦50,000, life 9 years. Straight-line annual depreciation?
3. Debtors ₦120,000; provision for doubtful debts to be 5%. Existing provision ₦4,000. What is charged to profit & loss, and what debtors figure appears in the balance sheet?
4. Current assets ₦105,000 including stock ₦35,000; current liabilities ₦30,000. Current and acid-test ratios?

Answers:
1. Insurance charged 48,000 − 12,000 = **₦36,000**; prepaid insurance current asset ₦12,000. Rent charge increased by ₦7,000; accrued rent current liability ₦7,000.
2. (500,000 − 50,000) ÷ 9 = **₦50,000 per year**.
3. Required provision 5% × 120,000 = ₦6,000; increase charged to profit & loss 6,000 − 4,000 = **₦2,000**; balance-sheet debtors 120,000 − 6,000 = **₦114,000**.
4. Current ratio 105,000 ÷ 30,000 = **3.5 : 1**; acid-test (105,000 − 35,000) ÷ 30,000 = **2.33 : 1**.'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper, answers, technique", "WAEC rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision of Weeks 1–9, a timed original mock paper, full worked answers and WAEC examination technique.', 'TOPIC: Whole-term integration — no new topic

Revision map — one line per week, to be expanded from memory before looking back:
| Week | Must be able to do unaided |
|---|---|
| 1 | Prepare and balance a three-column cash book; post discount totals |
| 2 | Adjust a cash book, then reconcile to the bank statement |
| 3 | Run an imprest petty cash book with analysis columns |
| 4 | Post day books and journal entries to ledger accounts |
| 5 | Extract a trial balance; name errors that do not affect it |
| 6 | Explain concepts; clear a suspense account by journal |
| 7 | Prepare trading and profit & loss accounts |
| 8 | Prepare a balance sheet that balances |
| 9 | Apply accruals, prepayments, depreciation, provisions; compute and interpret ratios |

Timed mock (original questions, WAEC style; 90 minutes, 80 marks — Q1 20, Q2 15, Q3 25, Q4 10, Q5 10). Answer all questions. Show workings; ruled tables earn presentation marks.

**Q1 (Cash book).** Opening cash ₦15,000, bank ₦95,000. Cash sales ₦32,000. Debtor Efe paid cheque ₦28,500, discount allowed ₦1,500. Paid supplier Garba cheque ₦41,000, discount received ₦2,000. Paid cash into bank ₦25,000. Withdrew cash for office ₦8,000. Paid rent by cheque ₦20,000. Cash purchases ₦11,000. Prepare the three-column cash book and balance it.
**Q2 (Trial balance and errors).** (a) Extract a trial balance from: capital 300 Cr, equipment 210 Dr, opening stock 45 Dr, purchases 260 Dr, sales 390 Cr, returns inwards 9 Dr, returns outwards 7 Cr, rent 36 Dr, salaries 54 Dr, discount allowed 4 Dr, discount received 6 Cr, debtors 65 Dr, creditors 52 Cr, cash 12 Dr, bank 78 Dr, drawings 30 Dr, loan 48 Cr (all ₦''000). (b) Name two errors that would not affect its agreement.
**Q3 (Final accounts).** Using Q2 with closing stock ₦58,000: prepare the trading and profit & loss account and the balance sheet.
**Q4 (Theory).** (a) Explain prudence and going concern. (b) State three causes of difference between cash book and bank statement and their treatment. (c) Explain the imprest system.
**Q5 (Adjustments and ratios).** A business has unadjusted net profit ₦60,000, equipment at cost ₦400,000, debtors ₦90,000, current assets ₦180,000 and current liabilities ₦60,000. Adjust for: depreciation 10% of equipment cost; rent accrued ₦5,000; provision for doubtful debts 5% of debtors (new). Calculate adjusted net profit and the current ratio.

Mock answers:
**Q1.** Cash receipts 15,000 + 32,000 + 8,000 = 55,000; payments 25,000 + 11,000 = 36,000; **cash balance ₦19,000**. Bank receipts 95,000 + 28,500 + 25,000 = 148,500; payments 41,000 + 8,000 + 20,000 = 69,000; **bank balance ₦79,500**. Discount allowed total ₦1,500 (Dr Discount Allowed); discount received total ₦2,000 (Cr Discount Received).
**Q2.** (a) Debits: 210 + 45 + 260 + 9 + 36 + 54 + 4 + 65 + 12 + 78 + 30 = **803**. Credits: 300 + 390 + 7 + 6 + 52 + 48 = **803**. Agrees at ₦803,000. (b) Any two: omission, commission, principle, original entry, complete reversal, compensating errors.
**Q3.** Net sales 390 − 9 = 381. Cost of goods sold 45 + (260 − 7) − 58 = 240. Gross profit 381 − 240 = **141**. Net profit 141 + 6 − (36 + 54 + 4) = 141 + 6 − 94 = **53**. Balance sheet: equipment 210; current assets stock 58 + debtors 65 + bank 78 + cash 12 = 213; current liabilities creditors 52; working capital 161; net assets 210 + 161 − loan 48 = **323**. Capital employed 300 + 53 − 30 = **323**. Balances.
**Q4.** (a) Prudence: anticipate losses, not profits (e.g. provision for doubtful debts). Going concern: business assumed to continue, assets at cost less depreciation. (b) Any three, correctly treated (Week 2 table). (c) Fixed float, vouched spending, reimbursement of amount spent restoring the float.
**Q5.** Depreciation 10% × 400,000 = 40,000; provision 5% × 90,000 = 4,500. Adjusted net profit 60,000 − 40,000 − 5,000 − 4,500 = **₦10,500**. Current ratio: adjusted current assets 180,000 − 4,500 = 175,500; adjusted current liabilities 60,000 + 5,000 = 65,000; ratio 175,500 ÷ 65,000 = **2.7 : 1**.

Examination technique: (1) Read the whole question and underline adjustments before writing. (2) Rule tables and label ₦ or ₦''000 once, consistently. (3) Show workings beside final accounts — method marks survive an arithmetic slip. (4) If a balance sheet does not balance, recheck item-by-item; never insert a balancing figure. (5) In theory answers, define, then give an example; one developed point beats three bare phrases. (6) Attempt every question: an unfinished correct method earns more than a blank page.

End of SS1 Second Term Financial Accounting source. Teacher verification flags are at the head of this file; re-check pacing and ceilings against the approved state scheme before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'financial-accounting' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'commerce', 'Commerce', 'business', 13, true, '["Week", "Topic", "Key content", "WAEC foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing. Some schemes place sole proprietorship/partnership, money and banking, or co-operatives in Second Term instead of parts of foreign trade; move whole weeks to match, and use displaced weeks as WAEC foundation.\n2. **Institutions change names and functions.** Nigeria Customs Service, Nigerian Export Promotion Council (NEPC), Nigerian Ports Authority (NPA) and Federal Airports Authority of Nigeria (FAAN) are described at WAEC awareness level; confirm current names, mandates and any figures before printing. No duty rate, fee or statistic here is current law.\n3. **Money figures are teaching figures**, chosen round for SS1 arithmetic, not market prices or official rates.\n4. **Terminology:** older texts say Customs and Excise Authority / Nigerian Airports Authority; current names are given with the older form noted so students recognise either in past questions.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: revision with a timed mock in WAEC style, answers and technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Large-scale retailing', '["1", "Large-scale retailing", "Supermarkets, department stores, chain/multiple shops, mail order, modern trends", "Types and features of large retailers"]'::jsonb, '- **Week 1 — Large-scale retailing:** Meaning of retail trade; supermarkets, department stores, chain (multiple) shops, mail-order/e-commerce retailing, hypermarkets and shopping malls in outline; modern trends — self-service, branding, barcoding/POS, online ordering and delivery.', 'TOPIC: Types of large-scale retailers and modern trends

Meaning: **Retail trade** is selling goods in small quantities to the final consumer. **Large-scale retailing** does this with large premises, large stocks, many employees and a wide variety of goods, buying in bulk directly from manufacturers or importers. The main types:

| Type | How it works | Key features |
|---|---|---|
| Supermarket | Large self-service store selling mainly food and household goods | Wide aisles, trolleys, checkout tills/POS, own brands, car park |
| Department store | One large building divided into departments (clothing, electronics, furniture), each managed separately | Wide variety under one roof; central management, advertising and accounts |
| Chain / multiple shops | Many similar shops owned by one firm in different places | Central buying and warehousing; uniform prices, layout and branding |
| Mail-order / online retailing | Goods advertised in catalogue or online, ordered remotely, delivered to the buyer | No shop visit; payment by transfer/card or on delivery; delivery and returns system essential |
| Hypermarket (incl. large anchor stores in malls) | Very large store combining supermarket and department-store ranges, or units in a shopping mall | One-stop shopping; leisure and food courts attract footfall |

Modern trends in retailing: **self-service** (customers pick goods themselves, reducing staff cost but requiring clear pricing and security); **branding** (manufacturer and own-label brands build trust and repeat buying); **barcoding and point-of-sale systems** (fast checkout and automatic stock records); **electronic payment** (cards, transfers, POS terminals); **online ordering with home delivery**; **extended opening hours**; and **consumer services** such as warranties, installation and loyalty schemes. Each trend lowers cost or raises convenience, but each needs capital, power, connectivity and trained staff — which is why trends spread unevenly between cities and rural areas.

```text
LARGE-SCALE RETAILING — TYPES
                +---------------------------+
                |  LARGE-SCALE RETAILER     |
                |  bulk buying, big stock,  |
                |  many staff, wide range   |
                +-------------+-------------+
        +-----------+---------+----------------+-------------+
        |           |         |                |             |
 +------v-----+ +---v------+ +v--------+ +-----v-----+ +-----v-----+
 | SUPERMARKET| |DEPARTMENT| | CHAIN / | | MAIL ORDER| |HYPERMARKET|
 | self-      | | STORE    | | MULTIPLE| | / ONLINE  | | / MALL    |
 | service,   | | depts    | | SHOPS   | | catalogue | | one-stop  |
 | food +     | | under    | | central | | or app,   | | shopping  |
 | household  | | one roof | | buying  | | delivery  | |           |
 +------------+ +----------+ +---------+ +-----------+ +-----------+
```

Summary: Large retailers sell small quantities to consumers but buy and operate at large scale. Supermarkets, department stores, chain shops and mail-order/online firms differ in layout and reach; self-service, branding, POS and online delivery are the modern trends WAEC asks about.

Practice:
1. Define retail trade and large-scale retailing.
2. Distinguish a supermarket from a department store (four points).
3. State four modern trends in retailing and one advantage of each.
4. Why does a chain store sell some goods more cheaply than a single small shop?

Answers:
1. Retail: selling in small quantities to final consumers. Large-scale retailing: doing so with large premises, stock, staff and bulk buying.
2. Supermarket: mainly food/household, self-service, trolleys and checkouts. Department store: many departments including clothing/furniture, sales assistants in departments, one building under central management (any four contrasts).
3. Self-service (lower staff cost), branding (trust/repeat sales), barcoding/POS (speed and stock control), online ordering/delivery (convenience, wider market), electronic payment (safety/speed) — any four with advantages.
4. Central bulk buying earns trade discounts, shared warehousing/advertising spreads fixed costs, and standardised operations cut waste — economies of scale (Week 2).'),
(2, 'Home trade: large vs small scale', '["2", "Home trade: large vs small scale", "Characteristics, advantages/disadvantages of scale in retailing", "Comparison questions"]'::jsonb, '- **Week 2 — Home trade and scale:** Home (internal) trade; characteristics of small-scale and large-scale trade; advantages and disadvantages of large-scale retailing; economies of scale in buying, selling and finance.', 'TOPIC: Characteristics, advantages and disadvantages of scale

Meaning: **Home trade** (internal/domestic trade) is buying and selling within one country; it consists of wholesale and retail trade. Within it, businesses operate at **small scale** (sole trader''s shop, market stall, kiosk) or **large scale** (supermarket chain, large wholesaler). Scale is judged by capital employed, volume of sales, number of employees and size of premises — not by profit alone.

| Feature | Small-scale trade | Large-scale trade |
|---|---|---|
| Capital | Small, mainly owner''s savings | Large, from owners, banks, shareholders |
| Stock and variety | Narrow range, small quantities | Wide range, bulk stock |
| Buying | From wholesalers, small lots, little discount | Direct from manufacturers/importers, bulk discounts |
| Management | Owner manages everything | Specialists: buyers, accountants, managers |
| Customers | Local, personal service, informal credit | Wide area, standard prices, formal systems |
| Risk | Concentrated on one person/shop | Spread across branches/products |

Advantages of large-scale retailing: bulk-buying discounts and lower prices; wide variety and one-stop shopping; specialist staff and better service systems; large advertising spread over many sales; easier access to finance; ability to offer own brands, warranties and delivery. Disadvantages: high overheads (rent, wages, power); impersonal service and queues; slow decisions through layers of management; heavy losses if demand falls or stock becomes obsolete; difficulty supervising many branches (theft, waste). Small-scale trade survives because of personal service, convenient locations, informal credit to known customers, low overheads, flexibility and long/opening hours suited to the neighbourhood.

```text
ECONOMIES OF SCALE IN LARGE RETAILING
  Bulk buying --------> trade discount ------+
  Central warehouse --> lower unit storage --+--> LOWER COST PER UNIT
  Shared advertising -> cost per sale falls -+
  Specialist staff ---> less waste/error ----+
                                             v
                              lower prices and/or higher margin
  BUT: rent + wages + power + supervision also rise with size.
  Scale helps only while unit-cost savings exceed extra overheads.
```

Worked example: A chain buys 10,000 cartons at ₦4,700 each; a small shop buys 100 cartons at ₦5,200 each. Saving per carton = 5,200 − 4,700 = ₦500. On 10,000 cartons the chain''s buying advantage is 500 × 10,000 = ₦5,000,000 before its extra overheads. (Teaching figures only.) The lesson: compare total profit after overheads, not buying price alone.

Summary: Home trade is wholesale plus retail within a country. Large scale brings buying, selling and financial economies but heavy overheads and impersonal service; small scale survives on service, convenience and low costs.

Practice:
1. Define home trade and state its two branches.
2. Give four characteristics each of small-scale and large-scale trade.
3. State four advantages and three disadvantages of large-scale retailing.
4. Why do small retailers survive beside supermarkets? Give four reasons.

Answers:
1. Buying/selling within one country; wholesale and retail.
2. From the table (any four each side).
3. Advantages/disadvantages as listed (any four/three).
4. Personal service, convenient location, informal credit, low overheads, flexibility, suitable hours (any four).'),
(3, 'Retail failure, wholesale trade, channels of distribution', '["3", "Retail failure, wholesale trade, channels of distribution", "Why retailers fail; wholesaler functions; channels and middlemen", "Channel diagrams and functions"]'::jsonb, '- **Week 3 — Retail failure, wholesale and channels:** Reasons retail businesses fail; meaning and functions of the wholesaler; channels of distribution from producer to consumer; when middlemen can be cut out and when they cannot.', 'TOPIC: Why retailers fail; the wholesaler; channels

Reasons retail businesses fail: insufficient capital and poor cash-flow control; wrong location; overstocking slow-moving goods; selling too much on credit and bad debts; high rent and overheads; poor record-keeping and mixing business/personal money; inexperience and poor buying; theft and waste; strong competition; failure to adapt to changing tastes. Most causes are management failures, not bad luck — WAEC answers should group them (capital, location, stock, credit, records, competition) rather than list randomly.

Meaning: The **wholesaler** buys goods in large quantities from manufacturers/importers and sells in smaller quantities to retailers (and sometimes to large institutional buyers), but normally not to final consumers. Functions of the wholesaler:
1. **Bulk breaking** — splitting bulk into retailer-sized lots.
2. **Warehousing/storage** — holding stock so retailers need not tie up capital (Week 4).
3. **Finance/credit** — giving retailers trade credit and paying manufacturers promptly.
4. **Transport and distribution** — moving goods to retailers.
5. **Risk bearing** — price falls, damage, obsolescence while stock is held.
6. **Information and advice** — passing market information to manufacturers and retailers; grading, packaging and branding in some trades.
7. **Stabilising prices** — releasing stock steadily rather than flooding the market.

A **channel of distribution** is the route goods take from producer to consumer. Middlemen (wholesalers, agents, retailers) each add a margin, but each also performs functions — storage, transport, credit, information — that someone must perform and pay for. Cutting out a middleman saves his margin only if his functions are done more cheaply another way.

```text
CHANNELS OF DISTRIBUTION
 (a) Direct:        PRODUCER --------------------------> CONSUMER
                    (farm-gate sales, factory shop, online direct)

 (b) Short:         PRODUCER ------------> RETAILER ---> CONSUMER
                    (supermarkets buying direct from manufacturers)

 (c) Traditional:   PRODUCER -> WHOLESALER -> RETAILER -> CONSUMER
                    (small shops supplied through wholesalers)

 (d) With agent:    PRODUCER -> AGENT -> WHOLESALER -> RETAILER
                                                       -> CONSUMER
                    (imported goods; agent represents foreign maker)
```

Choice of channel depends on perishability (short channels for fresh food), bulk/value, number and spread of buyers, need for after-sales service, and the producer''s capital. Direct selling suits few large buyers; the traditional channel suits many small retailers spread over a wide area.

Summary: Retailers fail mainly through capital, location, stock, credit and record failures. Wholesalers break bulk, store, finance, transport and bear risk. Channels lengthen as buyers become smaller and more scattered; every middleman must earn his margin by a function.

Practice:
1. State six reasons why retail businesses fail.
2. Define a wholesaler and state five functions.
3. Draw and label two channels of distribution, one direct and one traditional.
4. A manufacturer considers selling direct to consumers online. Give two advantages and two problems.

Answers:
1. Any six grouped causes above.
2. Definition plus any five functions.
3. As in the diagram (a) and (c).
4. Advantages: keeps wholesaler/retailer margins, direct customer information/control of price and presentation. Problems: must finance storage, delivery, returns and customer service; may lose retailer goodwill/shelf space; reaching scattered consumers is costly (any two each).'),
(4, 'Agents and warehousing', '["4", "Agents and warehousing", "Types of agents; types and functions of warehouses, bonded warehouses", "Warehousing and agents"]'::jsonb, '- **Week 4 — Agents and warehousing:** Agents — brokers, factors, commission agents, del credere agents, auctioneers; warehousing — meaning, functions, types (private, public, bonded, state/Queen''s, manufacturer''s, co-operative), importance and problems.', 'TOPIC: Types of agents; types and functions of warehouses

Meaning: An **agent** is a middleman who brings buyer and seller together or acts for a principal, usually without owning the goods, and is paid **commission**. Types:
| Agent | What he does | Owns goods? |
|---|---|---|
| Broker | Brings buyer and seller together, negotiates, does not handle goods | No |
| Factor | Sells goods in his possession for the principal; may advance money | Possesses, does not own |
| Commission agent | Buys/sells for principal for a percentage commission | No |
| Del credere agent | Guarantees buyers will pay, for extra commission; bears bad-debt risk | No |
| Auctioneer | Sells by public bidding to the highest bidder | No |
| Forwarding/shipping agent | Arranges transport, customs clearing and documents for importers/exporters | No |

Agents are useful where the principal is distant (foreign manufacturer), lacks market knowledge, or cannot afford branches. The principal must control agents by clear terms, targets and audit, since the agent may favour his own interest.

**Warehousing** is storing goods until they are needed for sale or use. Functions of warehouses: storage and preservation (including cold storage for perishables); bulk breaking and assembling; grading, sorting, packaging and branding; financing — goods in store can secure loans, and warehouse warrants/receipts may be pledged; price stabilisation by steady release; risk bearing and insurance arrangement; information on stock levels. Types:
| Type | Owner/user | Notes |
|---|---|---|
| Private warehouse | One firm for its own goods | Control, but capital tied up |
| Public warehouse | Open to any trader for a fee | Flexible; small traders avoid building |
| Bonded warehouse | Licensed, under customs control | Imported goods stored without paying duty until removed for home use; duty not paid if re-exported |
| State / Queen''s warehouse | Government/customs | Goods seized or awaiting duty/clearance |
| Manufacturer''s warehouse | Producer near markets | Fast supply to wholesalers/retailers |
| Co-operative warehouse | Members of a co-operative society | Shared cost for farmers/traders |

A good warehouse is dry, ventilated, secure, insured, accessible to transport, and run with stock records (bin cards/stock ledger) so goods are issued oldest-first where perishable. Problems: cost of building/rent, theft and damage, obsolescence, and capital locked in stock.

```text
WAREHOUSE IN THE CHAIN OF DISTRIBUTION
  MANUFACTURER / IMPORTER
          |
          v
  +------------------+     stock records, insurance,
  |    WAREHOUSE     |     grading, packaging,
  |  bulk in, lots   |     oldest stock out first
  |  out, credit     |
  +--------+---------+
           |
     +-----+------+
     v            v
 WHOLESALER    RETAILER (direct, large buyers)
     |            |
     v            v
  RETAILER --> CONSUMER
  Bonded warehouse: duty unpaid while goods remain inside;
  duty is paid on removal for home consumption.
```

Summary: Agents earn commission without (usually) owning goods; del credere agents also guarantee payment. Warehouses store, preserve, break bulk, finance and stabilise supply; bonded warehouses defer customs duty until goods enter home use.

Practice:
1. Distinguish a broker from a factor.
2. What is a del credere agent, and why is he paid extra commission?
3. State five functions of warehouses.
4. Explain a bonded warehouse and give two advantages to an importer.

Answers:
1. Broker only introduces/negotiates and never possesses goods; factor possesses and sells goods for the principal and may advance money.
2. An agent who guarantees buyers'' payment; extra commission compensates the bad-debt risk he bears.
3. Any five functions above.
4. Licensed store under customs control where imports wait duty-free; advantages: duty deferred until sale/removal improves cash flow; no duty if goods are re-exported; time to find buyers (any two).'),
(5, 'Foreign trade I', '["5", "Foreign trade I", "Meaning, types (import, export, entrepôt), reasons, advantages/disadvantages, barriers", "Foreign vs home trade"]'::jsonb, '- **Week 5 — Foreign trade I:** Meaning; import, export and entrepôt (re-export) trade; bilateral and multilateral trade; reasons countries trade; advantages, disadvantages and barriers to foreign trade.', 'TOPIC: Meaning, types, reasons, advantages, disadvantages and barriers

Meaning: **Foreign trade** (international/external trade) is buying and selling between countries. Its divisions: **import trade** (buying from abroad), **export trade** (selling abroad) and **entrepôt trade** (importing goods and re-exporting them, often after sorting/repackaging, without consuming them at home). Trade between two countries under an agreement is **bilateral**; trade among many countries is **multilateral**. Foreign trade differs from home trade in currency (foreign exchange), distance and transport cost, customs duties and documentation, language/law differences, and greater risk.

Reasons for foreign trade: no country produces everything it needs; differences in climate, soil and mineral resources; differences in technology and skills; economies of large-scale production for a world market; differences in tastes; seasonal differences between hemispheres; and the need to earn foreign exchange to pay for imports.

Advantages: wider variety and choice; cheaper goods where production is more efficient; larger markets and economies of scale; foreign-exchange earnings; transfer of technology and skills; employment in ports, transport and export industries; friendly relations between nations. Disadvantages/problems: dependence on foreign suppliers and prices; foreign-exchange drain from heavy imports; harm to infant home industries from cheap imports; dumping of substandard goods; smuggling; imported inflation; cultural and economic domination by stronger partners. **Barriers** governments erect include tariffs, quotas, embargoes, import licensing, exchange control and health/quality standards (Week 7) — each protects something and costs something.

```text
FOREIGN TRADE — DIVISIONS AND FLOWS
                 +----------------------+
   EXPORTS       |       NIGERIA        |      IMPORTS
  goods/services |                      |   goods/services
  sold abroad    |  home production     |   bought abroad
  ===============|  home consumption    |===============
   foreign       |                      |   foreign
   exchange IN   +----------+-----------+   exchange OUT
                            |
                    ENTREPÔT TRADE
              import -> store/sort/repack -> re-export
              (goods not consumed at home)
```

Nigerian illustration (awareness level): crude oil and agricultural produce dominate exports; machinery, vehicles, electronics and some food items are major imports — hence the recurring policy aim of diversifying exports and producing more at home. Do not memorise values; they change yearly.

Summary: Foreign trade is import, export and entrepôt trade across borders, driven by resource, climate, technology and scale differences. It widens choice and earns foreign exchange but creates dependence and risks that barriers try — at a cost — to control.

Practice:
1. Define foreign trade and its three divisions.
2. State five reasons why countries trade with each other.
3. Give four advantages and four disadvantages of foreign trade.
4. Distinguish bilateral from multilateral trade, and foreign trade from home trade (four points).

Answers:
1. Definitions as above.
2. Any five reasons above.
3. Any four each.
4. Bilateral: two countries by agreement; multilateral: many countries. Foreign vs home: currency, customs/documents, distance/cost, law/language, risk (any four).'),
(6, 'Foreign trade II', '["6", "Foreign trade II", "Import/export procedure; balance of trade, balance of payments, terms of trade", "Calculations and interpretation"]'::jsonb, '- **Week 6 — Foreign trade II:** Steps in importing and exporting; visible and invisible trade; balance of trade; balance of payments in outline; terms of trade; correcting a deficit.', 'TOPIC: Import/export steps; balance of trade and payments; terms of trade

Procedure for importing (outline): make enquiries and obtain quotations; place an order/indent through an agent or directly; arrange payment, often by letter of credit through a bank; exporter ships goods and sends documents (bill of lading, invoice, insurance certificate — Week 7); importer clears goods through customs, paying duty; goods are transported to warehouse and sold. Exporting mirrors this: receive order, prepare and inspect goods, obtain export documents and any required permits, ship through a forwarding agent, present documents to the bank for payment.

**Visible trade** is trade in goods; **invisible trade** is trade in services (shipping, insurance, banking, tourism and similar; remittances are often bundled here in WAEC shorthand but are strictly unilateral transfers, not services). Key balances:
- **Balance of trade** = value of visible exports − value of visible imports. Positive = favourable/surplus; negative = unfavourable/deficit.
- **Balance of payments** = record of all economic transactions between a country and the rest of the world over a period (visible + invisible + capital movements in outline). A current-account deficit must be financed from reserves or borrowing.
- **Terms of trade** = (index of export prices ÷ index of import prices) × 100. Above 100 is favourable (export prices have risen relative to import prices since the base year); below 100 is unfavourable.

Worked example (teaching figures, ₦ billion): visible exports 850, visible imports 920; invisible receipts 180, invisible payments 140.
1. Balance of trade = 850 − 920 = **−70** (deficit of ₦70bn).
2. Invisible balance = 180 − 140 = **+40** (surplus).
3. Current balance (visible + invisible) = −70 + 40 = **−30** (deficit of ₦30bn to finance).
Terms of trade: export price index 120, import price index 100 → 120 ÷ 100 × 100 = **120**, favourable: a unit of exports buys more imports than in the base year.

Correcting a deficit: promote exports (quality, diversification, export incentives — Week 8), restrict non-essential imports (tariffs/quotas), produce import substitutes at home, attract tourism and remittances, and borrow or draw reserves only as a short-term bridge. Devaluation (making exports cheaper abroad, imports dearer) is sometimes used, with inflation as a side effect — awareness level only.

```text
FROM TRADE TO BALANCES
  Visible exports  - Visible imports   = BALANCE OF TRADE
  Invisible receipts - Invisible payments = INVISIBLE BALANCE
  Balance of trade + Invisible balance = CURRENT BALANCE
  Current balance + Capital movements  = BALANCE OF PAYMENTS
                                         (overall, outline)
  Deficit -> finance from reserves / borrowing, or correct by
             export promotion + import substitution/restriction
```

Summary: Visible trade is goods, invisible trade is services. Balance of trade covers goods only; balance of payments covers everything. Terms of trade compare export and import prices. Deficits are corrected by earning more abroad and importing less, not by borrowing forever.

Practice:
1. Distinguish visible from invisible trade with two examples each.
2. Visible exports ₦640bn, visible imports ₦590bn, invisible receipts ₦95bn, invisible payments ₦150bn. Calculate balance of trade, invisible balance and current balance, stating surplus/deficit.
3. Export price index 90, import price index 110. Calculate terms of trade and comment.
4. State four ways of correcting a balance-of-payments deficit.

Answers:
1. Goods (oil, cocoa; machinery, vehicles) vs services (shipping, insurance; tourism, banking).
2. Balance of trade 640 − 590 = **+50 surplus**. Invisible 95 − 150 = **−55 deficit**. Current 50 − 55 = **−5 deficit** (₦bn).
3. 90 ÷ 110 × 100 = **81.8**, unfavourable: export prices have fallen relative to import prices.
4. Any four correction methods above.'),
(7, 'Tariffs, documents and payment', '["7", "Tariffs, documents and payment", "Tariffs and restrictions, export promotion, trade documents, price quotations, payment methods", "Documents and terms (FOB, CIF)"]'::jsonb, '- **Week 7 — Tariffs, documents and payment:** Tariffs and other restrictions (quotas, embargo, exchange control, licensing); export promotion; documents (indent, bill of lading, certificate of origin, consular invoice, insurance certificate); price quotations (loco, FAS, FOB, CIF, franco); payment (letter of credit, bill of exchange, bank draft, telegraphic transfer in outline).', 'TOPIC: Restricting and promoting trade; documents and terms

A **tariff** is a tax (customs duty) on imported (sometimes exported) goods. Reasons for tariffs: raise government revenue; protect infant home industries; discourage import of harmful/luxury goods; correct balance-of-payments deficits; retaliate against another country''s restrictions; conserve foreign exchange. Other restrictions: **quotas** (quantity limits), **embargo** (total ban), **import licensing**, **exchange control** (limiting foreign currency for imports), and health/quality **standards**. Export promotion works the other way: export incentives and duty drawback (refund of duty on imported inputs used in exports), trade fairs and missions, quality control, export finance and information services (Week 8).

Worked example: Goods with a CIF value of ₦2,000,000 attract duty at an illustrative 10%: duty = 10% × 2,000,000 = ₦200,000; landed cost before other charges = 2,000,000 + 200,000 = ₦2,200,000. (Teaching rate only — never quote as current duty.)

Documents used in foreign trade:
| Document | Issued by | Purpose |
|---|---|---|
| Indent / order | Importer or his agent | Formal order specifying goods, quantity, price, delivery |
| Bill of lading | Shipping company | Receipt for goods shipped, contract of carriage, document of title — goods released against it |
| Certificate of origin | Chamber of commerce/exporter | Proves country where goods were made; may affect duty |
| Consular invoice | Consulate of importing country | Certified invoice details to prevent under-valuation for duty |
| Insurance certificate/policy | Insurance company | Proves goods insured against marine risks |
| Commercial invoice | Exporter | Price, quantity, terms of sale |
| Certificate of inspection/quality | Inspection agency | Confirms quantity/quality shipped |
| Dock warrant / delivery order | Port/warehouse authority | Authority to collect goods from dock/warehouse |

Price quotations state who pays which costs and where risk passes: **loco** (price at seller''s premises/warehouse), **FAS** — free alongside ship (seller delivers to quay), **FOB** — free on board (seller loads on ship; buyer pays freight and insurance), **CIF** — cost, insurance and freight (seller pays to destination port; buyer pays duty and inland transport), **franco** (seller delivers to buyer''s premises, all costs paid). The further the term goes, the higher the quoted price for the same goods: loco < FAS < FOB < CIF < franco.

Methods of payment: **letter of credit** (importer''s bank guarantees payment to exporter against correct documents — safest for both, but costly); **bill of exchange** (written order to pay a stated sum at sight/on demand or at a future date — usance; can be discounted); **bank draft**; **telegraphic/electronic transfer**; **open account** (goods sent, paid later — trust-based, risky for exporter); **cash with order** (risky for importer). Choice balances trust, cost and speed.

```text
PRICE QUOTATIONS — WHO PAYS WHAT (seller -> buyer)
  LOCO   : goods at seller''s warehouse. Buyer pays all carriage.
  FAS    : seller delivers alongside ship at port of loading.
  FOB    : seller loads goods ON BOARD. Buyer pays freight+insurance.
  CIF    : seller pays Cost + Insurance + Freight to buyer''s port.
           Buyer pays duty + transport from port.
  FRANCO : seller delivers to buyer''s premises, all charges paid.
  Price rises:  LOCO < FAS < FOB < CIF < FRANCO  (same goods)
```

Summary: Tariffs raise revenue and protect industry; quotas, embargoes, licensing and exchange control restrict by quantity, ban, permission and currency. Documents prove shipment, origin, value and insurance. Quotation terms allocate cost and risk from loco to franco; letters of credit protect both parties best.

Practice:
1. State five reasons for imposing tariffs.
2. Explain bill of lading, certificate of origin and consular invoice.
3. A seller quotes FOB ₦5,000,000 and CIF ₦5,650,000 for the same goods. What does the ₦650,000 represent, and who pays duty under CIF?
4. Why is a letter of credit safer for an exporter than open account?

Answers:
1. Any five reasons above.
2. As in the table.
3. Insurance and freight to the destination port. Under CIF the buyer/importer pays customs duty (and inland transport).
4. The importer''s bank guarantees payment against correct shipping documents; on open account the exporter ships first and depends entirely on the importer''s honesty and solvency.'),
(8, 'Trade institutions', '["8", "Trade institutions", "Customs, NEPC, NPA, FAAN — functions", "Institutional functions"]'::jsonb, '- **Week 8 — Trade institutions:** Nigeria Customs Service; Nigerian Export Promotion Council; Nigerian Ports Authority; Federal Airports Authority of Nigeria — functions of each in trade.', 'TOPIC: Customs, export promotion, ports and airports authorities

Four institutions recur in WAEC questions. Learn each one''s **core function in one sentence**, then supporting functions.

**Nigeria Customs Service** (older texts: Customs and Excise Authority): collects customs and excise duties; prevents smuggling; enforces import/export prohibitions and restrictions; examines and clears goods at ports, airports and borders; compiles trade statistics; protects home industries by enforcing tariffs. **Excise duty** is tax on goods produced at home (e.g. certain manufactured goods); **customs duty** is tax on imports (and occasionally exports). **Drawback** is refund of duty paid on imported materials used to produce exports.

**Nigerian Export Promotion Council (NEPC):** promotes non-oil exports; provides export information and market research; organises trade fairs and missions; advises exporters on documentation, quality and incentives; works to diversify exports and earn foreign exchange.

**Nigerian Ports Authority (NPA):** owns and manages seaports as landlord (terminal operations are largely concessioned to private operators — confirm current arrangements before printing); provides and maintains berths, channels and navigation aids; ensures safe berthing, loading and discharge; collects port charges. A good seaport needs deep water, shelter, warehousing, cranes/equipment, good road/rail links and efficient customs.

**Federal Airports Authority of Nigeria (FAAN)** (older texts: Nigerian Airports Authority): manages federal airports; provides runways, terminals and facilities for passengers and cargo; ensures safety and orderly air transport operations in co-ordination with aviation regulators. Air cargo suits light, valuable, urgent and perishable goods; sea transport suits bulk.

```text
TRADE INSTITUTIONS — WHO DOES WHAT
  +-----------------------------+   collects duty, stops smuggling,
  | NIGERIA CUSTOMS SERVICE     |   clears goods, enforces bans
  +-----------------------------+
  +-----------------------------+   promotes non-oil exports,
  | NIGERIAN EXPORT PROMOTION   |   market information, trade fairs
  | COUNCIL (NEPC)              |
  +-----------------------------+
  +-----------------------------+   seaports: berths, channels,
  | NIGERIAN PORTS AUTHORITY    |   loading/discharge facilities
  | (NPA)                       |
  +-----------------------------+
  +-----------------------------+   federal airports: runways,
  | FEDERAL AIRPORTS AUTHORITY  |   terminals, cargo facilities
  | OF NIGERIA (FAAN)           |
  +-----------------------------+
   Goods flow:  exporter -> NEPC guidance -> port/airport (NPA/FAAN)
                -> customs clearance (NCS) -> ship/aircraft abroad
```

Summary: Customs collects duty and polices borders; NEPC promotes exports; NPA runs seaports; FAAN runs federal airports. Excise taxes home production, customs duty taxes imports, drawback refunds duty on export inputs.

Practice:
1. State four functions of the Nigeria Customs Service.
2. Distinguish customs duty, excise duty and drawback.
3. State three functions each of NEPC and NPA.
4. List five facilities of a good seaport.

Answers:
1. Collects customs/excise duties; prevents smuggling; examines/clears goods; enforces import/export restrictions; compiles trade statistics (any four).
2. Customs duty: tax on imported (occasionally exported) goods at the border. Excise duty: tax on goods produced/manufactured at home. Drawback: refund of duty paid on imported inputs used in producing exports.
3. NEPC: promotes non-oil exports, export information/market research, trade fairs/missions, exporter advice. NPA: owns/manages seaports as landlord, provides/maintains berths, channels and navigation aids, collects port charges (any three each; confirm current arrangements).
4. Deep water/shelter, berths and cranes/equipment, warehousing, road/rail links, efficient customs, navigation aids (any five).'),
(9, 'Commodity exchange', '["9", "Commodity exchange", "Commodities, grading, spot/forward/futures, requirements for trading", "Commodity vs stock exchange"]'::jsonb, '- **Week 9 — Commodity exchange:** Meaning of commodity and commodity exchange; tradable commodities; grading, standardisation, warehousing and clearing; spot, forward and futures markets; open outcry and electronic trading; commodity exchange versus stock exchange.', 'TOPIC: Organised markets for primary commodities

Meaning: A **commodity** is a primary product traded in bulk — agricultural produce (cocoa, groundnuts, cotton, grains), solid minerals, oil and gas. A **commodity exchange** is an organised market where standardised commodities are bought and sold under set rules, by **open outcry** (traders calling bids/offers on a floor) or **electronic trading**. It is not a stock exchange: a stock exchange trades shares and securities (ownership claims), a commodity exchange trades physical produce and contracts based on it.

Requirements for commodity trading: **grading** (sorting produce into defined quality grades so buyers need not inspect every lot); **standardisation** (uniform weights, measures and contract sizes); **warehousing** (approved stores where produce is held, with warehouse receipts evidencing deposit); a **clearing system** (settling payments and delivery between buyers and sellers and guaranteeing performance); reliable price information; and rules for resolving disputes. Without grading and standardisation, every lot must be inspected — slow and costly.

Types of market: **spot market** — immediate delivery and payment at current price. **Forward market** — agreement now to deliver at a future date at an agreed price, tailored between the parties. **Futures market** — standardised contracts for future delivery traded on the exchange; farmers and processors use futures to **hedge** (lock in a price and reduce risk), while speculators take the risk hoping for profit.

```text
COMMODITY EXCHANGE — HOW A TRADE FLOWS
  FARMER / PRODUCER
        |  delivers produce
        v
  APPROVED WAREHOUSE ---- grading + weighing + warehouse receipt
        |
        v
  +-------------------+   spot: deliver now
  | COMMODITY EXCHANGE|   forward: deliver later, agreed price
  | bids and offers,  |   futures: standard contract, hedge risk
  | open outcry or    |
  | electronic        |
  +---------+---------+
            |
            v
  CLEARING: payment settled, delivery guaranteed by rules
            |
            v
  BUYER: processor / exporter / trader collects from warehouse
```

Advantages of a commodity exchange: fair, public prices; ready market for farmers; quality improvement through grading; price-risk management through hedging; easier finance against warehouse receipts; export promotion. Problems: price fluctuations and speculation; need for trustworthy grading, storage and enforcement; small farmers may lack transport, information or minimum lots.

Summary: Commodity exchanges trade graded, standardised primary produce — spot for now, forward/futures for later and for hedging. Grading, warehousing, clearing and standard contracts make bulk trading without inspecting every lot possible. Do not confuse with the stock exchange.

Practice:
1. Define commodity and commodity exchange; distinguish from a stock exchange.
2. State four requirements for successful commodity trading.
3. Distinguish spot, forward and futures markets.
4. How does a farmer use a futures contract to reduce risk? Give a simple example.

Answers:
1. Definitions above; shares/securities vs physical commodities/contracts.
2. Grading, standardisation, warehousing, clearing, price information, dispute rules (any four).
3. Immediate delivery; tailored future delivery; standardised exchange-traded future contracts.
4. He sells futures at today''s agreed price for harvest delivery; if the harvest spot price falls, the futures gain offsets the lower sale price, locking in approximately the agreed price (and vice versa if prices rise).'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper, answers, technique", "WAEC rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision, timed original mock, full answers and examination technique.', 'TOPIC: Whole-term integration — no new topic

Revision map — expand each line from memory before looking back:
| Week | Must be able to do unaided |
|---|---|
| 1 | Distinguish supermarket, department store, chain shop, mail order; list modern trends |
| 2 | Compare small- and large-scale trade; advantages/disadvantages of scale |
| 3 | Explain retail failure, wholesaler functions, draw channels of distribution |
| 4 | Distinguish agents; types/functions of warehouses, bonded warehouse |
| 5 | Define foreign trade divisions, reasons, advantages, barriers |
| 6 | Calculate balance of trade, invisible balance, current balance and terms of trade |
| 7 | Explain tariffs, documents, FOB/CIF, letter of credit |
| 8 | State functions of Customs, NEPC, NPA, FAAN |
| 9 | Explain commodity exchange, grading, spot/forward/futures |

Timed mock (original questions, WAEC style; class-timed 60 minutes — not WAEC''s own paper timing). Answer all questions.
**Q1.** (a) Distinguish a supermarket from a chain store. (b) State four modern trends in retailing. (c) Give four reasons small retailers survive.
**Q2.** (a) Draw the traditional channel of distribution and label each middleman. (b) State five functions of a wholesaler. (c) Explain a bonded warehouse.
**Q3.** Visible exports ₦720bn, visible imports ₦800bn, invisible receipts ₦210bn, invisible payments ₦160bn. (a) Calculate balance of trade, invisible balance and current balance. (b) State three ways to correct a current-account deficit. (c) Distinguish FOB from CIF.
**Q4.** (a) State four functions of the Nigeria Customs Service. (b) Distinguish a commodity exchange from a stock exchange. (c) Explain grading and clearing in commodity trading.

Mock answers:
**Q1.** (a) Supermarket: one large self-service store, mainly food/household. Chain: many similar shops under one ownership with central buying. (b) Self-service, branding, barcoding/POS, online ordering/delivery, electronic payment (any four). (c) Personal service, convenience, informal credit, low overheads, flexibility (any four).
**Q2.** (a) Producer → Wholesaler → Retailer → Consumer. (b) Bulk breaking, warehousing, credit/finance, transport, risk bearing, information, price stabilisation (any five). (c) Licensed store under customs control; duty deferred until removal for home use, none if re-exported.
**Q3.** (a) Balance of trade 720 − 800 = **−80 deficit**; invisible 210 − 160 = **+50 surplus**; current −80 + 50 = **−30 deficit** (₦bn). (b) Export promotion/diversification, import restriction/substitution, tourism/remittance earnings (any three). (c) FOB: seller loads on board, buyer pays freight/insurance. CIF: seller pays cost, insurance and freight to destination port; buyer pays duty.
**Q4.** (a) Duty collection, anti-smuggling, clearance/examination, enforcing restrictions, trade statistics (any four). (b) Commodities/contracts vs shares/securities. (c) Grading sorts into defined qualities so lots need not be inspected; clearing settles payment/delivery and guarantees performance.

Examination technique: (1) Answer the command word — "distinguish" needs paired contrasts, "state" needs points, "explain" needs point plus development. (2) Draw channels/organograms neatly and label every box; a correct diagram earns marks a paragraph may miss. (3) In calculations show formula, substitution, result and surplus/deficit comment. (4) Use Nigerian examples where asked, but do not invent statistics. (5) Attempt every question; structured points beat long stories.

End of SS1 Second Term Commerce source. Teacher verification flags are at the head of this file; re-check pacing, institution names and ceilings against the approved state scheme before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'commerce' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'geography', 'Geography', 'science', 14, true, '["Week", "Topic", "Key content", "WAEC foundation"]', '["**Flags — read before printing:**\n1. **Pacing is an MOA scaffold, not a verified NERDC/state topic list.** Re-check titles, order and ceilings against the live NERDC portal and the school''s approved state scheme before printing. Some schemes place Nigeria''s location/relief/drainage, population and settlement, or latitudes/longitudes in Second Term instead of parts of this sequence; move whole weeks to match, and use displaced weeks as WAEC foundation. Nigerian examples are woven through so either scheme is partly served.\n2. **Facts that change:** population figures, administrative counts and climate normals must be confirmed from current official sources before printing; none is asserted here as current. Heights/areas given are standard textbook approximations for teaching.\n3. **Diagrams are labelled ASCII sketches in monospace blocks**, not surveyed maps. They teach shape, labelling and relationships; students must still practise with a real atlas and topographic maps for WAEC mapwork.\n4. **Mapwork ceiling:** Week 9 covers types of map, scale and conversion, distance, direction, bearing and simple grid references. Contour interpretation, gradient and cross-sections are introduced in outline only; full treatment belongs to later terms unless the state scheme requires it now.\n5. Term assumption: 10 teaching weeks; midterm and examination weeks sit outside these 10. Week 10 introduces no new topic: revision with a timed mock in WAEC style, answers and technique."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Mountains', '["1", "Mountains", "Types by formation (fold, block, volcanic, residual), characteristics, uses, disadvantages", "Landform formation diagrams"]'::jsonb, '- **Week 1 — Mountains:** Meaning; fold, block (fault), volcanic and residual mountains — formation with labelled cross-sections; characteristics; advantages/uses and disadvantages to man; Nigerian/West African examples.', 'TOPIC: Types, formation, uses and disadvantages of mountains

Meaning: A **mountain** is a landform rising steeply well above its surroundings, commonly over about 600 m above sea level with a distinct peak (definitions vary; relief and steepness matter as much as height). A **range** is a line of mountains; a **massif** is a compact group. Mountains are classified by formation:

1. **Fold mountains** — formed when horizontal layers of sedimentary rock are compressed by earth movements and buckle into upfolds (**anticlines**) and downfolds (**synclines**). Young fold mountains are high and rugged (Atlas Mountains in North Africa; Himalayas, Alps, Andes worldwide).
2. **Block (fault) mountains** — formed when faulting (fracturing) lifts a block of land between faults (**horst**) or drops surrounding land; the dropped block is a **rift valley (graben)**. Steep fault scarps are characteristic (East African Rift system; Rhine valley in outline).
3. **Volcanic mountains** — built by eruptions of lava and ash accumulating around a vent into a cone (Mount Cameroon in West Africa; Kilimanjaro, Kenya in East Africa).
4. **Residual (relict) mountains** — remnants of old highlands worn down by erosion, where hard rock resists and stands above softer surroundings (inselbergs and residual hills in parts of Nigeria).

```text
FOLD MOUNTAINS (compression)          BLOCK MOUNTAIN AND RIFT VALLEY
        anticline   anticline
           /\          /\               dropped    HORST     dropped
          /  \ syncline/  \              block    ^^^^^^^    block
   ______/    \______/    \______     _______  /       \  _______
   sedimentary layers buckled up      graben  /  lifted  \ graben
   arrows:  -->  compression  <--    (rift    |   block   | (rift
                                      valley) |           | valley)
                                              fault     fault

VOLCANIC MOUNTAIN                      RESIDUAL MOUNTAIN
          crater                            hard rock
           \  /                              ______
          __\/__  lava + ash layers         /      \  worn-down
         /______\ built around vent   _____/        \_____ plain
        /________\                          erosion leaves remnant
```

Nigerian note: Nigeria has no young fold mountains and no active volcanoes, but it has old volcanic highlands (Biu Plateau basalts, Mandara Mountains, Jos basalts); its highlands are mainly plateaux and residual hills (Week 2), with the highest ground around Chappal Waddi in the Mambilla area (about 2,419 m in standard references — confirm before printing) and the Mandara and Shebshi highlands in the east/north-east.

Uses/advantages of mountains: orographic (relief) rainfall and water catchment for rivers and hydroelectric power; cooler climate for some crops, livestock and tourism; minerals exposed by uplift and erosion; defence and refuge historically; scenery for tourism; forest resources. Disadvantages: steep slopes hinder farming (thin soils, erosion), transport (costly roads, passes, tunnels) and settlement; landslides and avalanches in some regions; cold and thin air limit habitation; isolation slows services and trade.

Summary: Fold mountains buckle under compression, block mountains are fault-lifted, volcanic mountains accumulate erupted material, residual mountains are erosion remnants. Mountains give water, power, minerals and tourism but obstruct farming, transport and settlement.

Practice:
1. Define mountain, range and massif.
2. With labelled diagrams, explain the formation of fold and block mountains.
3. State four uses and four disadvantages of mountains to man.
4. Why are fold mountains often associated with earthquakes and volcanoes in some regions? (Outline.)

Answers:
1. Definitions above.
2. Compression → anticlines/synclines; faulting → horst and rift valley; diagrams labelled as in the notes.
3. Any four each from the lists.
4. They form at plate boundaries where crust is still moving; movement releases energy as earthquakes and may allow magma to rise. (Awareness level.)'),
(2, 'Plateaux', '["2", "Plateaux", "Types, formation, characteristics, uses, disadvantages; Nigerian examples", "Relief description"]'::jsonb, '- **Week 2 — Plateaux:** Meaning; tectonic, volcanic (lava) and dissected plateaux; formation; characteristics; uses and disadvantages; Jos, Mambilla, Obudu and Udi plateaux in outline.', 'TOPIC: Types, formation, characteristics, uses and disadvantages

Meaning: A **plateau** (plural plateaux) is an elevated area of relatively flat or gently undulating land, bounded by steep slopes or escarpments on at least one side — a "tableland". Types by formation: **tectonic plateaux** uplifted by earth movements; **volcanic/lava plateaux** built by successive lava flows spreading over a wide area (Biu Plateau in Borno is the Nigerian example; Deccan in India); **dissected plateaux** — originally flatter uplands cut into by rivers into hills and valleys (parts of the Udi Plateau, south-east Nigeria). The Jos Plateau is uplifted basement with volcanic (basalt) capping and much dissection, so schemes variously label it tectonic or dissected — describe the landform, not only the label.

```text
PLATEAU CROSS-SECTION (labelled)
                    flat / gently undulating top
              __________________________________
             /   settlements, farms, roads     \
   escarpment/                                  \ escarpment
  (steep slope)                                  (steep slope)
  ____________                                    ____________
      lowland                  plateau               lowland
  Rivers cut valleys into the edges -> dissected plateau.
  Cooler than surrounding lowland at same latitude (altitude).
```

Characteristics: elevated flat top; steep edges/escarpments; rivers often fall from the edge as waterfalls/rapids; cooler climate than nearby lowlands (temperature falls roughly 6.5°C per 1,000 m — the environmental lapse rate, used in Week 7); soils and vegetation vary with rock and rainfall. Nigerian examples: **Jos Plateau** (mining historically, cooler climate, farming), **Mambilla Plateau** (high grassland, livestock, tea/coffee in outline), **Obudu Plateau** in Cross River (tourism, Obudu Cattle Ranch in outline), **Udi Plateau** (coal-bearing area near Enugu in outline). Confirm current activities before printing; do not memorise production figures.

Uses: farming and livestock (cooler, well-drained land); mining where minerals occur; settlement and towns on flat tops; tourism and recreation; water catchment and hydroelectric potential at escarpment falls; defence historically. Disadvantages: escarpments hinder transport and raise road costs; thin or leached soils in places; water scarcity on some plateau tops despite rain at edges; erosion and gullying where vegetation is cleared; isolation of plateau communities.

Summary: A plateau is elevated flat land with steep edges. Tectonic, lava and dissected types form differently but share cooler climate, escarpment problems and farming/mining/settlement uses. Jos, Mambilla, Obudu and Udi are the Nigerian names to know.

Practice:
1. Define plateau and draw a labelled cross-section.
2. Distinguish tectonic, volcanic and dissected plateaux.
3. State four uses and three disadvantages of plateaux, with one Nigerian example.
4. A plateau town at 1,200 m has a lowland neighbour at sea level with mean temperature 30°C. Estimate the plateau temperature using 6.5°C per 1,000 m.

Answers:
1. Definition and diagram as in notes.
2. Uplift; lava accumulation; river dissection of an upland.
3. Any four/three; Jos/Mambilla/Obudu/Udi as example.
4. Fall = 6.5 × 1.2 = 7.8°C; estimated temperature 30 − 7.8 = **22.2°C** (estimate only; other factors also act).'),
(3, 'Lowlands I: plains and valleys', '["3", "Lowlands I: plains and valleys", "Types of plains, valley forms, characteristics, uses", "Lowland landforms"]'::jsonb, '- **Week 3 — Lowlands I:** Meaning; structural, depositional (alluvial, flood, deltaic) and erosional plains; valleys — V-shaped, U-shaped, gorges, rift valleys in outline; characteristics and uses.', 'TOPIC: Types and characteristics of plains; valley forms

Meaning: **Lowlands** are areas of low elevation, generally below about 200 m, with gentle relief — plains, valleys and coastal lowlands. A **plain** is an extensive area of flat or gently undulating land. Types by formation:
- **Structural plains** — formed by uplift of flat-lying rock or sea floor with little disturbance.
- **Depositional plains** — built by material deposited by rivers, wind or sea: **alluvial plains** and **flood plains** (river deposits, fertile), **deltaic plains** (deposits at river mouths), coastal plains (Week 4).
- **Erosional plains** — old land surfaces worn down almost flat by long erosion (peneplains).

A **valley** is elongated low ground between hills, usually occupied by a river. Young river valleys are **V-shaped** with steep sides and interlocking spurs; waterfalls, rapids and gorges occur where hard rock crosses the course. **U-shaped valleys** are widened and deepened by glaciers (not a Nigerian form — know for comparison). **Rift valleys** are fault-dropped troughs, often with lakes (East Africa). Wide, flat-floored valleys with flood plains and meanders belong to mature/old rivers.

```text
VALLEY FORMS (cross-sections)
  V-SHAPED (young river)        U-SHAPED (glacier)       RIFT VALLEY (faults)
 \                /            \                  /      |                |
  \              /              \                /       |   flat floor   |
   \            /                \______________/        |________________|
    \___river__/                  wide, flat floor      steep fault sides
  steep sides, narrow floor       truncated spurs       lakes often present
```

Characteristics and uses of plains: flat land eases farming (mechanisation, irrigation), settlement, road/rail construction and urban growth; alluvial soils are fertile; rivers provide water and transport. Problems: flooding on flood plains and deltas; poor drainage and waterlogging; in dry regions, desertification and dust; dense settlement brings land pressure and pollution. Nigerian lowland examples in outline: Sokoto plains in the north-west, Chad Basin in the north-east (an internally drained basin, not simply a plain), Niger–Benue trough in the middle belt, and the coastal lowlands of the south (Week 4).

Summary: Plains are structural, depositional or erosional; alluvial/flood plains are fertile but flood-prone. Valleys are V-shaped (rivers), U-shaped (glaciers) or rifted (faults). Lowlands attract farming, settlement and transport — and flood risk.

Practice:
1. Define lowland and plain; name three types of plain by formation with an example process for each.
2. Draw labelled cross-sections of V-shaped and rift valleys.
3. State four uses and three problems of flood plains.
4. Why are alluvial plains often densely settled?

Answers:
1. Definitions; structural (uplift), depositional (river/sea deposits), erosional (worn down).
2. Diagrams as in notes.
3. Farming, settlement, transport, water supply/irrigation; flooding, waterlogging, disease vectors in standing water, land pressure (any).
4. Fertile soils, flat land, water availability and easy transport support farming and towns.'),
(4, 'Lowlands II: coastal plains and relief summary', '["4", "Lowlands II: coastal plains and relief summary", "Coastal lowlands, Niger Delta in outline; highlands vs lowlands compared", "Nigeria relief in outline"]'::jsonb, '- **Week 4 — Lowlands II:** Coastal plains and deltas; the Niger Delta and coastal lowlands of Nigeria in outline; comparison table of mountains, plateaux and lowlands; relief and human activities (settlement, farming, transport).', 'TOPIC: Coastal lowlands, Niger Delta in outline, highlands vs lowlands

Meaning: **Coastal plains** are low, flat lands bordering the sea, formed by deposition (river and marine deposits) or by emergence/uplift (emergent sea floor, raised beaches). Where a river enters a calm sea carrying heavy sediment, it builds a **delta** — a fan-shaped deposit cut by distributaries. Nigeria''s **Niger Delta** is the classic West African example: low, swampy, creek-cut land built by Niger (and Benue) sediments, with mangrove swamp near the coast and freshwater swamp/rainforest inland. Advantages: fertile alluvium, fishing, water transport by creeks, oil and gas resources in outline. Problems: flooding, poor drainage, difficult road building on soft ground, coastal erosion, salt-water intrusion, and pollution risks — describe, do not invent current statistics.

```text
NIGERIA RELIEF IN OUTLINE (schematic map, not to scale)
                         N
                         ^
        +----------------+----------------+
        | Sokoto plains  | Chad Basin     |   <- northern lowlands
        |      Jos Plateau (high)  Mandara|
        |  Niger R.  \   |  /  Benue R.   |
        |             \  | /   Mambilla   |   <- middle trough,
        |  western      Lokoja (confluence)     eastern highlands
        |  lowlands     |  Udi Plateau    |
        |        coastal lowlands         |
        |     ~ ~ NIGER DELTA ~ ~         |   <- southern coast
        +-------- Atlantic Ocean ---------+
  Highlands: Jos, Mambilla, Obudu, Udi, Mandara, Shebshi (east).
  Lowlands: Sokoto, Chad Basin, Niger-Benue trough, coast/delta.
```

Relief summary for examination comparison:
| Feature | Mountains | Plateaux | Lowlands/plains |
|---|---|---|---|
| Height/relief | High, steep, peaks | Elevated, flat top, steep edges | Low, flat/gentle |
| Formation | Folding, faulting, volcanoes, residuals | Uplift, lava, dissection | Deposition, erosion, structure |
| Climate effect | Cool, orographic rain | Cooler than lowland | Hotter; coastal humidity |
| Farming | Difficult, terraces/pasture | Often good, livestock | Best: fertile, mechanisable; flood risk |
| Transport | Costly, passes/tunnels | Escarpment problem | Easiest roads/rail |
| Settlement | Sparse | Moderate, plateau towns | Densest |

Relief influences settlement (flat, watered lowlands densest), farming (plains and plateau tops), transport routes (valleys and lowland corridors; escarpments avoided or climbed by engineered roads), and climate (altitude cooling, orographic rainfall on windward slopes).

Summary: Coastal plains and deltas are depositional lowlands — fertile, fish-rich and resource-bearing but flood- and erosion-prone. Relief as a whole explains where people farm, settle and build routes; compare highlands and lowlands in paired points.

Practice:
1. Define coastal plain and delta; explain how a delta forms.
2. State three advantages and three problems of the Niger Delta environment.
3. Compare plateaux and plains under relief, farming and transport.
4. Using the schematic map, describe Nigeria''s relief pattern in five sentences.

Answers:
1. Definitions; sediment deposited where river velocity falls on entering calm sea, distributaries build fan-shaped land.
2. Fertile soil, fishing/water transport, oil/gas in outline; flooding, soft ground/road difficulty, erosion, salt intrusion, pollution risk (any three each).
3. From the table, paired contrasts.
4. Northern lowlands, central Jos Plateau, Niger–Benue trough and confluence at Lokoja, eastern highlands, southern coastal lowlands and delta (any five accurate sentences).'),
(5, 'The environment', '["5", "The environment", "Meaning, types, components, ecosystem interdependence, human impact and care", "Environment and ecosystem"]'::jsonb, '- **Week 5 — The environment:** Meaning; physical and human (social) environment; components; ecosystem — producers, consumers, decomposers, food chains; interdependence; human impact and environmental care/conservation in outline.', 'TOPIC: Meaning, types, ecosystem interdependence and care

Meaning: The **environment** is everything surrounding man that affects his life and activities. The **physical (natural) environment** comprises landforms, climate, water, soil, vegetation and animals. The **human (social/cultural) environment** comprises settlements, farms, industries, transport, institutions and other products of human activity. The two interact constantly: people depend on the physical environment and modify it, for better or worse.

An **ecosystem** is a community of living organisms interacting with each other and with their non-living surroundings. Components: **producers** (green plants making food by photosynthesis), **consumers** (herbivores eating plants, carnivores eating herbivores, omnivores eating both), **decomposers** (bacteria and fungi breaking down dead matter and returning nutrients to soil), and non-living factors (sunlight, air, water, soil, temperature). A **food chain** shows energy flow: grass → grasshopper → frog → snake → hawk. Interdependence means disturbing one part affects others: clearing forest reduces rainfall recycling, exposes soil to erosion, silts rivers and removes habitats.

```text
ECOSYSTEM — COMPONENTS AND ENERGY FLOW
        SUNLIGHT
           |
           v
  PRODUCERS (green plants) ---- eaten by ----> HERBIVORES
           ^                                      |
           | nutrients                            v eaten by
  DECOMPOSERS <---- dead matter ----        CARNIVORES
  (bacteria, fungi)                         (top consumers)
  Non-living: air, water, soil, temperature, light.
  Food chain: grass -> grasshopper -> frog -> snake -> hawk
```

Human impact: deforestation, overgrazing and desertification, soil erosion and gullying, water and air pollution, flooding worsened by blocked drainage, loss of biodiversity, and climate change from greenhouse-gas emissions (awareness level). Care/conservation: afforestation and re-afforestation, controlled grazing, terracing and cover crops, proper waste disposal and recycling, protecting wetlands and reserves, environmental education and enforcement of environmental laws. Importance of the environment: provides food, water, raw materials, energy, climate regulation and cultural/recreational value — it is the basis of all economic activity.

Summary: Environment = physical + human surroundings. Ecosystems link producers, consumers and decomposers through food chains; interdependence means damage spreads. Conservation protects the resource base on which farming, industry and settlement depend.

Practice:
1. Define environment and distinguish physical from human environment with examples.
2. Draw a labelled food chain of five organisms and identify producer, herbivore and carnivore.
3. State four ways human activities damage the environment and four conservation measures.
4. Why is interdependence important in an ecosystem?

Answers:
1. Definitions and examples as above.
2. E.g. grass → grasshopper → frog → snake → hawk.
3. Any four each from the lists.
4. Each organism/factor affects others; removing producers or decomposers collapses food and nutrient cycles.'),
(6, 'Weather and climate I', '["6", "Weather and climate I", "Elements and instruments, weather vs climate, recording", "Instruments table"]'::jsonb, '- **Week 6 — Weather and climate I:** Weather versus climate; elements (temperature, rainfall, humidity, pressure, wind, sunshine, cloud) and instruments; simple weather recording and charts.', 'TOPIC: Weather vs climate; measuring the elements

Meaning: **Weather** is the condition of the atmosphere at a place over a short period (hours/days) — today''s rain, this afternoon''s heat. **Climate** is the average weather condition of a place over a long period (conventionally about 30 years), including seasonal patterns. Weather changes daily; climate is what you expect. A place has a hot, wet climate but may have a cool, dry day.

Elements of weather and climate and their instruments:
| Element | Meaning | Instrument | Unit |
|---|---|---|---|
| Temperature | Degree of hotness | Thermometer; maximum/minimum thermometer | °C |
| Rainfall | Water falling as rain | Rain gauge | mm |
| Humidity | Water vapour in air | Hygrometer (wet- and dry-bulb) | % relative humidity |
| Atmospheric pressure | Weight of air above | Barometer | hPa (millibars) |
| Wind direction | Direction air comes from | Wind vane | Compass points/degrees |
| Wind speed | Rate of air movement | Anemometer | km/h or knots |
| Sunshine | Duration of bright sunshine | Sunshine recorder (Campbell–Stokes) | Hours |
| Cloud cover | Fraction of sky covered | Observation (oktas) | Eighths of sky |

Simple recording: a school weather station records maximum/minimum temperature, rainfall and observations daily at fixed times; results are tabulated and drawn as bar charts (rainfall) and line graphs (temperature). Worked chart — rainfall for a fictional station (teaching data, mm): Jan 5, Feb 15, Mar 60, Apr 120, May 180, Jun 240, Jul 210, Aug 190, Sep 220, Oct 150, Nov 40, Dec 10. Annual total = 5+15+60+120+180+240+210+190+220+150+40+10 = **1,440 mm**. Wettest month June (240 mm); driest January (5 mm); one long wet season, April–October, with two maxima (June 240 mm and September 220 mm) and a short August break (190 mm) — the southern-Nigeria double-maxima (bimodal) regime in outline. A northern station would show a single maximum and a longer dry season.

```text
RAINFALL BAR CHART (fictional station, mm; each # = approx 20 mm, rounded;
months below 20 mm drawn as one # minimum block — take exact values from data above)
Jan   5 |#
Feb  15 |#
Mar  60 |###
Apr 120 |######
May 180 |#########
Jun 240 |############
Jul 210 |###########
Aug 190 |##########
Sep 220 |###########
Oct 150 |########
Nov  40 |##
Dec  10 |#
        +----------------------------
         Wet season Apr-Oct; dry season Nov-Mar.
```

Summary: Weather is short-term, climate is the long-term average. Each element has an instrument and unit — learn the table. Rainfall bars plus temperature line describe a station''s climate regime.

Practice:
1. Distinguish weather from climate.
2. Name the instrument and unit for rainfall, pressure, wind speed and humidity.
3. From the chart data, state the annual rainfall, wettest and driest months, and length of wet season.
4. Why are weather observations taken at fixed times each day?

Answers:
1. Short-term condition vs long-term average pattern.
2. Rain gauge/mm; barometer/hPa; anemometer/km/h; hygrometer/% relative humidity.
3. 1,440 mm; June; January; about April–October (7 months).
4. So readings are comparable day to day and place to place; temperature and humidity vary through the day.'),
(7, 'Weather and climate II', '["7", "Weather and climate II", "Factors affecting climate, Nigerian climate pattern, effects on human activities", "Climate explanation"]'::jsonb, '- **Week 7 — Weather and climate II:** Factors affecting climate (latitude, altitude, distance from sea/continentality, ocean currents, winds, relief, vegetation); Nigeria''s north–south climate pattern and harmattan; effects of weather/climate on farming, transport, health and settlement.', 'TOPIC: What controls climate; effects on human activities

Factors affecting climate:
1. **Latitude** — near the equator the sun''s rays are more direct: hotter. Temperature generally falls toward the poles.
2. **Altitude** — higher is cooler (about 6.5°C per 1,000 m); Jos/Mambilla/Obudu are cooler than surrounding lowlands.
3. **Distance from the sea (continentality)** — coasts have moderated temperatures and more rain; interiors have hotter days, cooler nights and less rain.
4. **Ocean currents** — warm currents warm and moisten coasts; cold currents cool and dry them.
5. **Prevailing winds** — moist onshore winds bring rain; dry offshore winds (harmattan from the Sahara) bring dry, dusty conditions.
6. **Relief** — windward slopes force air up: cooling, condensation, orographic rainfall; leeward slopes lie in rain shadow.
7. **Vegetation and human activity** — forests recycle moisture and cool surroundings; cities create heat islands; deforestation dries and warms locally.

Nigerian pattern in outline: the south (coast) is hot and humid with heavy rainfall and a long wet season; rainfall and wet-season length decrease northward; the far north is hotter by day, drier, with a long dry season and strong harmattan (roughly November–February) when dry north-easterly winds bring dust and low humidity. The seasonal shift of the Inter-Tropical Discontinuity (where moist south-westerlies meet dry north-easterlies) controls the advance and retreat of rains. Confirm seasonal details with current references; teach the pattern, not memorised station values.

```text
NIGERIA CLIMATE PATTERN (schematic, north to south)
  NORTH   long dry season, harmattan dust, high day temperatures,
          short wet season, savanna/sahel vegetation
            v  rainfall and wet-season length increase southward (N -> S)
  MIDDLE  intermediate rainfall, guinea savanna
            |
  SOUTH   long wet season, heavy rainfall, high humidity,
          rainforest and mangrove swamp at coast
  Moist SW winds (rain)  <-->  Dry NE harmattan winds (dry season)
```

Effects of weather and climate: farming (crop choice, planting dates, irrigation need, pests/diseases); water supply and hydroelectric generation; transport (flooded roads, harmattan visibility, rough seas); health (heat stress, malaria in wet areas, respiratory problems in dust); settlement and building design (roofing, drainage, ventilation); clothing and energy demand. Climate is therefore an economic factor, not only a physical one.

Summary: Latitude, altitude, continentality, currents, winds, relief and vegetation control climate. Nigeria gets wetter southward; harmattan marks the northern dry season. Climate shapes farming, water, transport, health and building.

Practice:
1. Explain how latitude, altitude and distance from the sea affect climate.
2. Describe Nigeria''s climate pattern from south to north in five sentences.
3. What is harmattan, when does it occur, and what are its effects?
4. State four effects of climate on human activities.

Answers:
1. Direct rays at equator; lapse-rate cooling with height; maritime moderation vs continental extremes.
2. Humid heavy-rain south → intermediate middle → dry north with long dry season; wet season shortens northward.
3. Dry dusty north-easterly wind from the Sahara, roughly November–February; low humidity, dust, poor visibility, cooler nights, dry skin/crops.
4. Any four from farming, water/power, transport, health, settlement/building.'),
(8, 'Geographic Information Systems', '["8", "Geographic Information Systems", "Components: hardware, software, data, people, procedures; uses", "GIS components and uses"]'::jsonb, '- **Week 8 — GIS:** Meaning; five components — hardware, software, data, people, procedures; data layers; uses in planning, disaster management, agriculture, transport and environment.', 'TOPIC: Components and uses of GIS

Meaning: A **Geographic Information System** is a computer-based system for capturing, storing, analysing and displaying data that is linked to places on the earth''s surface. Its power is the **layer** idea: roads, rivers, settlements, soils, rainfall and boundaries are stored as separate digital layers over the same area and combined to answer questions ("which villages are within 2 km of a river but outside flood zones?").

Five components:
| Component | Meaning | Examples |
|---|---|---|
| Hardware | Physical equipment | Computers, GPS receivers, scanners, printers/plotters, drones in outline |
| Software | Programs for storage, analysis, mapping | GIS software for layering, querying, map production |
| Data | Geographically referenced information | Maps, satellite images, census figures, field surveys |
| People | Those who collect, manage, analyse and use | Surveyors, planners, geographers, decision-makers |
| Procedures | Methods and rules of operation | Data standards, updating routines, quality checks |

Uses: urban and regional planning (siting schools, hospitals, roads); disaster management (flood/erosion risk maps); agriculture (soil/crop suitability); transport and utilities management; environmental monitoring (deforestation, pollution); elections and administration (constituency and boundary work); business location analysis. Advantages over paper maps: rapid updating, combining many layers, searching/querying, accurate measurement and easy reproduction. Limitations: cost of equipment/data, need for trained personnel and electricity/connectivity, and errors if source data are outdated or inaccurate — GIS output is only as good as its data.

```text
GIS LAYERS OVER ONE AREA
  +----------------+   settlements (points)
  +----------------+   roads (lines)
  +----------------+   rivers (lines)
  +----------------+   soils / land use (areas)
  +----------------+   boundaries (areas)
           |
           v  overlay + query + analysis
  +----------------+
  |  ANSWER MAP    |  e.g. best site for a new school:
  |                |  near settlements + roads, away
  +----------------+  from flood-prone river land
  Components: hardware + software + data + people + procedures
```

Summary: GIS = hardware, software, data, people and procedures working with map layers. It answers "where" questions for planning, disasters, agriculture and environment, provided data are current and staff are trained.

Practice:
1. Define GIS and list its five components with one example each.
2. Explain the layer idea with an example question GIS can answer.
3. State four uses of GIS.
4. Give two limitations of GIS in a developing-country school/local government.

Answers:
1. Definition and table.
2. Separate digital layers over same area combined/queried; example as in notes or similar.
3. Any four uses.
4. Cost, trained staff, power/connectivity, outdated data (any two).'),
(9, 'Map reading', '["9", "Map reading", "Types of map, scale and conversion, distance, direction, bearing, grid reference", "Mapwork calculations"]'::jsonb, '- **Week 9 — Map reading:** Meaning and types of map (topographic, atlas, sketch, thematic, cadastral in outline); scale — statement, representative fraction, linear scale; conversion; measuring straight and curved distance; direction (cardinal points), bearing, grid references.', 'TOPIC: Introduction to mapwork

Meaning: A **map** is a representation of part or all of the earth''s surface, drawn to scale on a flat surface, using symbols and colours explained in a **key/legend**, with a title, scale and north arrow. Types: **topographic maps** (detailed relief, drainage, settlement, roads — the WAEC mapwork map); **atlas maps** (small-scale country/world maps); **sketch maps** (rough, not strictly to scale, for illustration); **thematic maps** (one theme: rainfall, population density, vegetation); **cadastral maps** (land ownership boundaries, outline only).

**Scale** is the ratio between map distance and ground distance. Forms: (1) **statement scale** — "1 cm represents 0.5 km"; (2) **representative fraction (RF)** — 1:50,000 (1 unit on map = 50,000 same units on ground); (3) **linear scale** — a divided line bar. Conversion: ground distance = map distance × scale denominator, then convert units (100,000 cm = 1 km). Worked example: on a 1:50,000 map two towns are 4 cm apart. Ground distance = 4 × 50,000 = 200,000 cm = **2 km**. Area: a 2 cm × 2 cm square on the same map represents 1 km × 1 km = **1 km²** on the ground (each side: 2 × 50,000 cm = 1 km). Curved distances (roads, rivers) are measured with thread/string laid along the curve, then straightened against the scale, or with dividers in small steps.

**Direction** uses cardinal points (N, S, E, W) and intermediate points (NE, SE, SW, NW). **Bearing** is direction measured clockwise from north in degrees (0°–360°): north 000°, east 090°, south 180°, west 270°. Worked example: a school lies north-east of a market; its bearing from the market is about **045°**; the back bearing (market from school) is 045° + 180° = **225°**. **Grid references** locate places by eastings (vertical lines, read first) then northings (horizontal lines): "along the corridor, then up the stairs". Four-figure references identify a grid square; six-figure references pinpoint within it (outline).

```text
MAP ESSENTIALS AND BEARINGS
        N (000 deg)
        ^
        |
  W ----+---- E        Bearing measured CLOCKWISE from north:
 (270)  |   (090)      NE = 045, SE = 135, SW = 225, NW = 315.
        |
        S (180 deg)    Back bearing = bearing +/- 180 degrees.

  Scale 1:50,000 :  1 cm on map = 50,000 cm = 0.5 km on ground
                    4 cm on map = 2 km on ground
  Grid reference: EASTINGS first (across), then NORTHINGS (up).
```

**Contours in outline:** contour lines join places of equal height; close contours mean steep slope, wide spacing gentle slope; contour Vs point upstream in valleys. Full contour interpretation comes in later terms.
Worked grid example: a school in grid square eastings 23, northings 45 has four-figure reference **2345**; if it lies 4/10 across and 6/10 up that square, its six-figure reference is **234456** (eastings 234, northings 456).
Gradient in outline (for later mapwork): gradient = vertical rise ÷ horizontal distance. A rise of 200 m over 2,000 m gives 200 ÷ 2,000 = 1 in 10 (1:10) — steep. Population density in outline: population ÷ area; 45,000 people over 150 km² = **300 persons per km²**.

Summary: Maps are scaled, symbolised representations with key, title, scale and north point. Convert scale carefully with units; measure curves with thread; bearings run clockwise from north; grid references read eastings before northings.

Practice:
1. Define map and scale; name three types of map.
2. On a 1:25,000 map a road measures 6 cm. What is the ground distance in km?
3. State the bearings of NE, SE, SW and NW; give the back bearing of 070°.
4. A town of 60,000 people covers 200 km². Calculate population density.
5. How do you measure the length of a winding river on a map?
6. A clinic is 2/10 across and 8/10 up grid square eastings 31, northings 27. Give its four-figure and six-figure grid references. A road rises 150 m over 3,000 m: calculate the gradient.

Answers:
1. Definitions; topographic, atlas, sketch, thematic, cadastral (any three).
2. 6 × 25,000 = 150,000 cm = **1.5 km**.
3. 045°, 135°, 225°, 315°; back bearing 070° + 180° = **250°**.
4. 60,000 ÷ 200 = **300 persons per km²**.
5. Lay thread along the river''s course, mark ends, straighten against linear scale/RF conversion; or step dividers along it.
6. Four-figure **3127**; six-figure **312278** (eastings 312, northings 278). Gradient 150 ÷ 3,000 = **1 in 20**.'),
(10, 'Revision and mock examination', '["10", "Revision and mock examination", "Whole-term integration, timed paper, answers, technique", "WAEC rehearsal"]'::jsonb, '- **Week 10 — Revision:** No new topic. Linked revision, timed original mock, full answers and examination technique.', 'TOPIC: Whole-term integration — no new topic

Revision map — expand each line from memory before looking back:
| Week | Must be able to do unaided |
|---|---|
| 1 | Explain fold/block/volcanic/residual mountains with labelled diagrams |
| 2 | Define plateau types; Nigerian examples; altitude-temperature estimate |
| 3 | Classify plains; draw V-shaped and rift valley sections |
| 4 | Explain delta formation; compare mountains/plateaux/lowlands |
| 5 | Define environment/ecosystem; food chain; impact and conservation |
| 6 | Weather vs climate; elements-instruments-units table; rainfall chart |
| 7 | Climate factors; Nigeria south–north pattern; harmattan |
| 8 | GIS definition, five components, layers, uses |
| 9 | Scale conversion, distance, bearing/back bearing, grid reference, gradient in outline |

Timed mock (original questions, WAEC style; 60 minutes, 100 marks — 25 marks and about 15 minutes per question). Answer all questions. Label every diagram.
**Q1.** (a) With labelled diagrams, explain the formation of fold mountains and block mountains. (b) State four uses of mountains.
**Q2.** (a) Define plateau and name three Nigerian plateaux. (b) Explain how a delta forms. (c) State three problems of coastal lowlands.
**Q3.** (a) Distinguish weather from climate. (b) Complete: rainfall — rain gauge — mm; pressure — ? — ?; wind speed — ? — ?. (c) Explain two factors affecting climate. (d) Describe harmattan and two effects.
**Q4.** (a) Define GIS and list its five components. (b) On a 1:50,000 map, a straight road measures 7 cm: ground distance? (c) Bearing of a village from a town is 130°: back bearing? (d) Define ecosystem and give a food chain. (e) Give the six-figure reference of a point 4/10 across and 6/10 up grid square 2345.

Mock answers:
**Q1.** (a) Compression buckling sedimentary layers into anticlines/synclines; faulting lifting a horst between faults with rift valleys beside — labelled sections as Week 1. (b) Water catchment/hydroelectric power, orographic rainfall, minerals, tourism, cooler-climate farming/livestock, defence (any four).
**Q2.** (a) Elevated flat land with steep edges; Jos, Mambilla, Obudu, Udi (any three). (b) River velocity falls entering calm sea; sediment deposited; distributaries build fan-shaped land. (c) Flooding, poor drainage/waterlogging, soft ground for roads, coastal erosion, salt intrusion (any three).
**Q3.** (a) Short-term atmospheric condition vs long-term average pattern. (b) Barometer — hPa; anemometer — km/h. (c) Any two factors explained (latitude, altitude, continentality, currents, winds, relief). (d) Dry dusty NE wind from Sahara in dry season; poor visibility, low humidity, health/crop effects (any two).
**Q4.** (a) Computer system for place-linked data; hardware, software, data, people, procedures. (b) 7 × 50,000 = 350,000 cm = **3.5 km**. (c) 130° + 180° = **310°**. (d) Organisms interacting with non-living surroundings; e.g. grass → grasshopper → frog → snake. (e) **234456**.

Examination technique: (1) Label diagrams fully — title, labels, north arrow where a map. (2) In mapwork show scale working with units at every step. (3) "Explain formation" needs process in sequence, not only a diagram. (4) Use Nigerian examples where the question allows; do not invent statistics. (5) Paired comparisons (highland/lowland, weather/climate) earn more than one-sided lists. (6) Attempt every question.

End of SS1 Second Term Geography source. Teacher verification flags are at the head of this file; re-check pacing, facts and ceilings against the approved state scheme before printing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'geography' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'agricultural-science', 'Agricultural Science', 'agriculture', 15, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary Agricultural Science, current WAEC/NECO syllabus, state scheme, timetable and school-farm season before printing. Planting practicals must follow local rainy-season timing.\n- **Textbook named only: Essential Agricultural Science.** No textbook text copied. Verify title, edition, year and approval before purchase/page references.\n- **WAEC/NECO format:** confirm paper structure, practical/alternative-to-practical requirements (specimen identification is common) and permitted materials from the current syllabus.\n- **Chemical/animal ceiling:** pesticide/fertilizer application, drug doses, injections and slaughter are adult/veterinary work; students learn recognition, safety, label reading, calculation and reporting.\n- **Prices/yields/rates** are teaching examples — check current local recommendations (extension service) and prices before farm decisions. Calculations verified in this source.\n- **Aquaculture/apiculture/snailery** are covered in the Livestock Farming source this term; confirm against the official scheme whether Agricultural Science expects them in Term 1, 2 or 3 before treating the Week 10 mock as full coverage.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Soil: formation, profile, types and properties', '["1", "Soil: formation, profile, types and properties", "Describe soil profile horizons, texture, structure, pH and water holding", "Soil pit/profile observation; texture by feel", "Soil samples, spade (adult), pH kit"]'::jsonb, '- **Week 1 — Soil:** Weathering, profile horizons, sand/silt/clay/loam, structure, pH, water. Activities: Profile/texture. Resources: Soil samples.', 'TOPIC: Soil science I

Meaning: Soil is the loose upper layer of the earth in which plants grow, made of mineral particles, organic matter (humus), water, air and living organisms. It anchors plants and supplies water and nutrients.

Soil formation and profile:
1. Soil forms by weathering of parent rock: physical (temperature change, water, roots splitting rock), chemical (water, acids, oxidation dissolving minerals) and biological (roots, earthworms, microbes, humus formation). Factors: parent material, climate, organisms, relief/topography, time.
2. Soil profile horizons: O (organic litter), A (topsoil — dark, humus-rich, most roots/microbes, most fertile), B (subsoil — minerals leached from A accumulate, fewer roots), C (weathered parent material), R (bedrock). Topsoil loss by erosion destroys fertility fastest.
3. Soil constituents by volume (typical loam): about 45% mineral matter, 5% organic matter, 25% water, 25% air. Worked check: 45 + 5 + 25 + 25 = 100%. Verified teaching proportions.
4. Living soil: earthworms aerate/mix and make casts; bacteria/fungi decompose matter, fix/release nitrogen; termites/ants mix soil. Pesticide overuse and burning harm soil life.

**Labelled diagram 1 — soil profile:**
```text
   plants ^  ^  ^
   ============  O: litter/organic layer
   ------------  A: TOPSOIL (dark, humus, roots) — most fertile
   ------------  B: SUBSOIL (leached minerals collect)
   ------------  C: weathered parent material
   ############  R: bedrock
```

**Labelled diagram 2 — soil texture triangle (outline):**
```text
                 CLAY (fine, sticky)
                    /\
                   /  \
                  /LOAM\   loam = balanced sand+silt+clay
                 /______\
          SAND (coarse)   SILT (medium)
   texture by feel: sand gritty, silt smooth, clay sticky/ribbon
```

Soil types and properties:
1. Texture is proportion of sand (large particles, gritty, drains freely, low water/nutrient holding), silt (medium, smooth) and clay (tiny, sticky, holds water/nutrients, poor drainage/aeration, cracks when dry). Loam (balanced mixture) is best for most crops.
2. Structure is arrangement into crumbs/aggregates; good crumb structure allows air, water and roots. Destroyed by working wet clay, compaction by trampling/machinery, loss of humus. Improved by organic matter, cover crops, minimum tillage.
3. Soil water: gravitational water drains away, capillary water is held for plants (available water), hygroscopic water is held too tightly for roots. Field capacity is water held after drainage; wilting point is where plants cannot extract more.
4. Soil pH measures acidity: pH < 7 acidic, 7 neutral, > 7 alkaline. Most crops grow best pH 5.5–7.0. Acid soil corrected with lime (CaO/CaCO₃, adult application by recommendation); alkaline/sodic soil needs specialist advice, gypsum/organic matter in some cases.
5. Soil colour indicates organic matter (dark = humus-rich) and drainage (red iron oxides = free drainage, yellow = imperfect drainage, grey/blue = waterlogged). Soil temperature affects germination/microbes; mulch moderates it.

| Soil | Particle/drainage | Water holding | Farming note |
|---|---|---|---|
| Sandy | Large, fast drainage | Low | Warm, easy work, needs organic matter/irrigation |
| Clay | Tiny, slow drainage | High | Fertile but sticky, waterlogs, cracks |
| Loam | Balanced | Medium, available | Best for most crops |
| Laterite (tropical) | Iron-rich, hardens on exposure | Low-medium | Protect topsoil, add humus |

Summary: Weathering and organisms form soil horizons A–R; texture (sand/silt/clay), structure, water and pH decide crop suitability, with loam and humus-rich topsoil most fertile.

Practice:
1. Name profile horizons and state which is most fertile with reason.
2. Compare sandy and clay soils (drainage, water holding, workability).
3. Soil pH 4.5: nature, effect and correction?
4. Why is topsoil erosion serious?

Answers:
1. O, A topsoil, B subsoil, C weathered material, R bedrock; A most fertile — humus, nutrients, microbes, roots.
2. Sandy: fast drainage, low holding, easy to work. Clay: slow drainage, high holding, sticky/hard to work.
3. Strongly acidic; nutrients locked/toxicity, poor growth; apply lime by soil-test recommendation (adult).
4. Loses humus/nutrients/seeds, exposes infertile subsoil, reduces yield and water holding.'),
(2, 'Soil fertility: manures, fertilizers and nutrient cycles', '["2", "Soil fertility: manures, fertilizers and nutrient cycles", "Compare organic/inorganic manures; calculate fertilizer needs", "Fertilizer calculation; compost observation", "Fertilizer bags/labels, calculators"]'::jsonb, '- **Week 2 — Fertility:** NPK roles, manures vs fertilizers, compost, cycles, fertilizer sums. Activities: Calculations/compost. Resources: Labels, calculators.', 'TOPIC: Soil fertility

Meaning: Soil fertility is the ability of soil to supply plant nutrients in right amounts. Plants need macronutrients in large amounts (nitrogen N, phosphorus P, potassium K, plus Ca, Mg, S) and micronutrients in small amounts (Fe, Zn, Mn, Cu, B, Mo).

Nutrient roles and deficiency signs:
1. Nitrogen: leaf/stem growth, green colour (chlorophyll/protein). Deficiency: stunted, pale/yellow older leaves. Excess: lush soft growth, delayed maturity, lodging.
2. Phosphorus: roots, flowering, seed/fruit, energy transfer. Deficiency: stunted, dark/purple leaves, poor roots. Potassium: disease resistance, water regulation, fruit quality. Deficiency: yellow/brown leaf edges (scorch), weak stems.
3. Calcium: cell walls, root tips. Magnesium: centre of chlorophyll (deficiency yellowing between veins). Sulphur: proteins. Deficiency diagnosis needs soil/leaf testing — signs overlap with disease/drought.
4. Nutrient cycles: nitrogen cycle — fixation (legume root-nodule bacteria Rhizobium, lightning, fertilizer manufacture), plant uptake, animal feeding, decomposition, nitrification (ammonium → nitrite → nitrate by bacteria), denitrification (nitrate → N₂ gas in waterlogged soil), leaching of nitrate. Carbon cycle: photosynthesis, respiration, decomposition, burning. Crop rotation with legumes restores nitrogen.

**Labelled diagram 1 — nitrogen cycle (outline):**
```text
   air N2 --fixation (legume bacteria/lightning)--> soil nitrates
      ^                                                  |
      | denitrification                                  v plant uptake
      |                                            crops -> animals
      +---- decomposition/nitrification <--- manure/dead matter
   leaching: nitrate washed below roots (loss)
```

**Labelled diagram 2 — compost heap layers:**
```text
   ____________________  soil/ash thin layer
   ~~~~~~~~~~~~~~~~~~~~  green material (N-rich: leaves, manure)
   ====================  dry material (C-rich: straw, husks)
   ~~~~~~~~~~~~~~~~~~~~  green material
   ====================  dry material (base)
   keep moist, turn heap, cover; ready when dark/crumbly, no smell
```

Manures, fertilizers and calculations:
1. Organic manures: farmyard manure (dung + bedding), compost, green manure (legume ploughed in), poultry manure, bone meal, wood ash (potassium). Advantages: improve structure/water holding/soil life, slow nutrient release, cheap/local. Disadvantages: bulky, low/variable nutrient content, may carry weed seeds/pathogens if not composted, slow acting.
2. Inorganic fertilizers: straight (urea 46% N, single superphosphate, muriate of potash) and compound NPK (e.g. NPK 15-15-15 = 15% N, 15% P₂O₅, 15% K₂O by weight). Advantages: concentrated, fast, known analysis, easy transport. Disadvantages: cost, can acidify/scorch, leach/pollute water, no humus/structure benefit.
3. Worked fertilizer calculation: NPK 15-15-15 applied at 200 kg/ha supplies N = 15% × 200 = 30 kg N/ha (similarly 30 kg P₂O₅, 30 kg K₂O). Urea 46% N: to supply 46 kg N/ha need 46 ÷ 0.46 = 100 kg urea/ha. Verified.
4. Worked field calculation: plot 50 m × 20 m = 1000 m² = 0.1 ha (1 ha = 10,000 m²). At 200 kg/ha, fertilizer needed = 200 × 0.1 = 20 kg. Verified. Application timing/method follows extension recommendation; students calculate and record, adults apply.
5. Maintaining fertility: crop rotation, legumes, cover crops, mulching, returning residues/manure, contour ploughing/terraces against erosion, bush fallowing (traditional, needs land/time), correct fertilizer use — right source, rate, time, place.

| Input | Nutrient release | Soil structure | Cost/handling |
|---|---|---|---|
| Farmyard manure/compost | Slow, low analysis | Improves humus | Cheap, bulky |
| Urea (46% N) | Fast, N only | No improvement | Concentrated, can leach/volatilise |
| NPK 15-15-15 | Fast, balanced | No improvement | Easy rate calculation |

Summary: N, P and K drive growth, roots/fruit and resistance; organic manures build soil while inorganic fertilizers supply concentrated nutrients — rates calculated from percentage analysis and area.

Practice:
1. State deficiency signs for N, P and K.
2. NPK 20-10-10 at 300 kg/ha: kg N/ha supplied?
3. Plot 100 m × 50 m at 150 kg/ha: fertilizer needed?
4. Give two advantages each of organic manure and inorganic fertilizer.

Answers:
1. N pale/stunted; P stunted/purple, poor roots; K leaf-edge scorch, weak stems.
2. 20% × 300 = 60 kg N/ha.
3. Area = 5000 m² = 0.5 ha; 150 × 0.5 = 75 kg.
4. Organic: improves structure/humus, cheap/local. Inorganic: concentrated/known analysis, fast acting.'),
(3, 'Crop propagation, nursery and planting', '["3", "Crop propagation, nursery and planting", "Explain seed/vegetative propagation; calculate seed rate and plant population", "Nursery bed/seed viability practical", "Seeds, nursery materials"]'::jsonb, '- **Week 3 — Propagation/planting:** Seed vs vegetative, nursery, viability, seed rate, population, spacing. Activities: Nursery/viability. Resources: Seeds.', 'TOPIC: Propagation and planting

Meaning: Propagation is production of new plants. Sexual propagation uses seeds; vegetative (asexual) propagation uses plant parts (stem, root, leaf, sucker) and gives offspring identical to parent.

Seed and vegetative propagation:
1. Seed propagation: maize, rice, beans, tomato, pepper. Advantages: many offspring, easy storage/transport, variation. Disadvantages: slower, offspring vary, some seeds lose viability, dormancy in some.
2. Vegetative: stem cuttings (cassava, sugarcane setts), tubers (yam, Irish potato), rhizomes (ginger, turmeric), suckers (banana, pineapple), grafting/budding (mango, citrus, cocoa — joins scion to rootstock), layering, tissue culture (outline). Advantages: true-to-type, faster maturity, seedless varieties kept. Disadvantages: disease carried over, bulky planting material, no variation.
3. Good seed qualities: viable (germinates), pure variety, clean, undamaged, treated/certified where available (treated seed is poisonous — never eat it or feed it to livestock, wash hands after handling), correct moisture. Germination needs water, oxygen and suitable temperature (light for some seeds). Viability test: germinate 100 seeds on moist cloth/paper; worked example 85 germinate, viability = 85%. Verified.
4. Nursery: raised beds, shade, fine tilth, watering, protection from pests/rain splash. Seedlings transplanted at correct stage (e.g. tomato/pepper 4–6 weeks, sturdy), hardened off (reduced shade/water) before field, transplanted in cool hours with soil ball, watered in.

**Labelled diagram 1 — seed germination stages:**
```text
   seed absorbs water -> radicle (root) emerges -> plumule (shoot)
      (o)                (o)  |                    \ | /
                                v root down        shoot up, leaves open
   needs: water + oxygen + suitable temperature
```

**Labelled diagram 2 — spacing/plant population:**
```text
   row spacing 1.0 m
   o------o------o------o   within-row spacing 0.5 m
   |      |      |      |
   o------o------o------o   area per plant = 1.0 x 0.5 = 0.5 m2
   population/ha = 10,000 / 0.5 = 20,000 plants/ha
```

Planting calculations and methods:
1. Plant population per hectare = 10,000 m² ÷ (row spacing m × within-row spacing m). Worked example above: 1.0 × 0.5 m gives 20,000 plants/ha. Maize at 75 cm × 25 cm: area per plant = 0.75 × 0.25 = 0.1875 m², population = 10,000 ÷ 0.1875 ≈ 53,333 plants/ha. Verified.
2. Seed rate depends on population, seeds per hole, seed size and viability. Worked example: 20,000 holes/ha, 2 seeds/hole, viability 80%: seeds needed = 20,000 × 2 ÷ 0.8 = 50,000 seeds. If 1000 seeds weigh 250 g (maize teaching example), mass = 50 × 250 g = 12.5 kg/ha. Verified arithmetic; real rates follow variety/extension advice.
3. Planting methods: broadcasting (small seeds, pasture), drilling in rows (mechanised), dibbling in holes (maize, beans), transplanting seedlings (tomato, pepper, rice), planting setts/cuttings at angle/depth by crop. Depth: about 2–3 times seed diameter; too deep delays emergence, too shallow dries/bird damage.
4. Planting time follows rains/soil moisture; early planting (with established rains) usually yields best. Mixed cropping/intercropping (maize + beans), sole cropping, relay cropping and crop rotation systems suit land/labour/market.

| Method | Crops | Note |
|---|---|---|
| Seed | Maize, beans, tomato | Variation, storage easy |
| Stem cutting/sett | Cassava, sugarcane | True-to-type |
| Tuber/rhizome/sucker | Yam, ginger, banana | Bulky, disease carry-over |
| Grafting/budding | Mango, citrus, cocoa | Scion + rootstock |

Summary: Seeds give variation and numbers, vegetative parts give true-to-type speed; population = 10,000/(row × within-row spacing) and seed rate allows for viability.

Practice:
1. Spacing 80 cm × 40 cm: population per hectare?
2. Viability test: 72 of 80 seeds germinate. Percentage?
3. Give two advantages/disadvantages of vegetative propagation.
4. Why harden off seedlings before transplanting?

Answers:
1. Area/plant = 0.8 × 0.4 = 0.32 m²; population = 10,000 ÷ 0.32 = 31,250 plants/ha.
2. 72 ÷ 80 × 100 = 90%.
3. Advantages true-to-type, faster; disadvantages disease carry-over, bulky/no variation.
4. To acclimatise to sun/wind/less water so transplant shock is reduced.'),
(4, 'Cultural practices: tillage, weeding, mulching, irrigation', '["4", "Cultural practices: tillage, weeding, mulching, irrigation", "Describe land preparation and crop husbandry operations", "School-farm husbandry practical", "Hoes, mulch, watering cans"]'::jsonb, '- **Week 4 — Cultural practices:** Tillage, planting, thinning, weeding, mulching, irrigation/drainage, staking, pruning. Activities: Farm practical. Resources: Tools, mulch.', 'TOPIC: Crop husbandry practices

Meaning: Cultural practices are operations from land preparation to harvest that give crops best conditions and suppress weeds/pests: tillage, planting, thinning, supplying vacancies, weeding, mulching, fertilizer application (adult), irrigation/drainage, staking, pruning and earthing up.

Land preparation and early husbandry:
1. Land clearing, stumping, ploughing (turns soil, buries weeds/residues), harrowing (breaks clods, levels), ridging/mounding (yam, cassava, sweet potato — drainage, root room), bed making (vegetables). Minimum/zero tillage disturbs soil less, conserves moisture/structure, relies on mulch/cover.
2. Thinning removes excess seedlings to correct spacing (strongest kept); supplying fills gaps/vacancies soon after emergence. Both done early, soil moist, seedlings not damaged.
3. Weeding removes weeds competing for light, water, nutrients and harbouring pests. Methods: hand pulling, hoeing, cutlass, mulching, cover crops, correct spacing, herbicides (adult application only, label/safety). Weed early — first 4–6 weeks critical for many crops; weed before weeds seed.
4. Mulching covers soil with straw, leaves, plastic: conserves moisture, suppresses weeds, moderates temperature, adds humus (organic mulch), prevents erosion/splash. Keep mulch from touching stems of some crops to reduce rot/pests.

**Labelled diagram 1 — ridges and beds:**
```text
   ridge crop (yam/cassava):   /\    /\    /\
                              /  \  /  \  /  \   furrows drain water
   vegetable bed:  [================]  raised, fine tilth
                   [================]  paths between beds
```

**Labelled diagram 2 — irrigation methods:**
```text
   furrow:  water --> ~~~ furrow ~~~ ridge crop
   sprinkler:   \ | /  spray over crop (even, costly)
   drip:  pipe --o--o--o--  drops at root zone (saves water)
   watering can: vegetables/nursery (labour intensive)
```

Water management, staking and pruning:
1. Irrigation supplies water when rain insufficient: furrow, basin, sprinkler, drip (most efficient), watering can. Over-irrigation wastes water, leaches nutrients, waterlogs roots. Drainage removes excess water (channels, ridges, raised beds) preventing root rot/anaerobic soil.
2. Staking supports climbing/weak crops (yam vines, tomato, cucumber, beans) for light, air, clean fruit, easier harvest. Pruning removes excess/dead/diseased branches (tomato suckers, cocoa, citrus) improving light/air/fruit size; tools cleaned between diseased plants (adult-directed).
3. Earthing up heaps soil around base (maize, groundnut pegging, Irish potato) for support/tuber cover. Roguing removes diseased/off-type plants to protect crop/seed purity.
4. Soil conservation: contour ploughing/planting across slope, strip cropping, cover crops, grass strips, terraces, windbreaks, avoiding bush burning (destroys humus/soil life, erosion).

| Practice | Purpose | Timing note |
|---|---|---|
| Thinning/supplying | Correct population | Early, moist soil |
| Weeding | Remove competition | First weeks critical |
| Mulching | Moisture, weed suppression | After planting/rain |
| Staking/pruning | Support, light/air | Before vines sprawl; dry weather |
| Irrigation/drainage | Water balance | Critical growth stages |

Summary: Tillage, thinning, weeding, mulching, water management, staking and pruning keep crops competitive and healthy while conserving soil and moisture.

Practice:
1. Distinguish thinning from supplying.
2. Give four benefits of mulching.
3. Compare drip and furrow irrigation.
4. Why weed early in crop life?

Answers:
1. Thinning removes excess seedlings; supplying fills gaps with new seedlings/seed.
2. Moisture conservation, weed suppression, temperature moderation, humus/erosion control (any four).
3. Drip: water at roots, efficient, costly setup/clogging. Furrow: simpler/cheaper, more water loss, needs level land.
4. Young crops compete poorly; early weed competition causes lasting yield loss; prevents weed seeding.'),
(5, 'Crop pests, diseases and weeds: control (IPM)', '["5", "Crop pests, diseases and weeds: control (IPM)", "Identify damage types; explain cultural/biological/chemical control safely", "Field scouting/identification", "Specimens/pictures, charts"]'::jsonb, '- **Week 5 — Pests/diseases/weeds:** Damage, life cycles outline, IPM, safe chemical awareness. Activities: Scouting/ID. Resources: Specimens/pictures.', 'TOPIC: Crop protection

Meaning: Pests are animals damaging crops, diseases are disorders caused by fungi, bacteria, viruses or nematodes (or nutrient/environment problems), and weeds are unwanted plants competing with crops. Integrated pest management (IPM) combines methods, using chemicals last and safely.

Pests and damage:
1. Insect pests: stem borers (maize/sorghum — dead heart, tunnels), aphids (sap sucking, virus spread), whiteflies, armyworms/caterpillars (defoliation), pod borers (cowpea), fruit flies, weevils (storage), termites. Rodents, birds (quelea on cereals), monkeys and nematodes (root knots) also damage crops.
2. Damage types: chewing leaves/fruit, sucking sap (wilting, yellowing, sooty mould), boring stems/fruit, transmitting viruses, contaminating stored produce. Scouting/monitoring counts pests/damage before deciding control — economic threshold idea.
3. Diseases: fungal (maize rust, groundnut rosette is viral, cassava mosaic virus, bacterial wilt, damping-off in nursery, smuts, mildews). Signs: spots, mould, wilting, mosaic/yellowing, rot, stunting. Spread by wind, water splash, insects, infected seed/cuttings, soil, tools.
4. Weeds: grasses, broadleaf weeds, sedges; parasitic weeds (Striga on cereals). Harm by competition, harbouring pests/diseases, contaminating harvest, poisoning livestock (some). Spread by seed, rhizomes, wind, animals, manure, machinery.

**Labelled diagram 1 — pest damage types:**
```text
   chewing: leaf with holes   sucking: curled yellow leaf + aphids
      _  _                        ~~~~  o o o aphids under leaf
     / \/ \  holes               stem borer: tunnel + dead heart
   boring: stem [=== tunnel ===]  storage: holed grain + weevil
```

**Labelled diagram 2 — IPM pyramid:**
```text
              / chemical (last resort, adult) \
             / biological (natural enemies)   \
            / cultural (rotation, spacing,    \
           /  resistant varieties, sanitation) \
          /______________________________________\
   prevention first; monitor; act at threshold
```

Control methods and safety:
1. Cultural control: crop rotation, resistant/tolerant varieties, clean seed/cuttings, correct spacing/planting time, field sanitation (remove/burn diseased material as directed, never compost diseased plants), weeding, fallowing, intercropping, trap crops, pruning for air flow.
2. Mechanical/physical: hand picking, traps (pheromone/light), nets/bird scaring, barriers, heat/solar drying of stored grain, hermetic storage bags.
3. Biological control: natural enemies — ladybirds eat aphids, parasitoid wasps, Bacillus thuringiensis (Bt) preparations, neem extracts (traditional botanical). Protects beneficial insects/pollinators.
4. Chemical control: insecticides, fungicides, herbicides, nematicides — only by trained adults following label: correct product/dose, protective clothing, no spraying in wind/near water/bees, pre-harvest interval observed, store locked away from food/children, never reuse containers for food/water. Students read labels, recognise hazard symbols and report — they do not mix/apply.
5. Quarantine and seed certification prevent new pests/diseases entering; extension officers advise on outbreaks. Record pest, date, crop stage, action and result.

| Method | Examples | Advantage/limit |
|---|---|---|
| Cultural | Rotation, resistant variety, sanitation | Cheap, preventive; needs planning |
| Biological | Ladybirds, Bt, neem | Safe to beneficials; slower |
| Mechanical | Traps, hand picking, nets | No chemicals; labour |
| Chemical | Insecticide/fungicide (adult) | Fast; cost, resistance, safety/environment |

Summary: IPM prevents first through culture/resistance/sanitation, monitors pests, uses biological/mechanical methods and reserves chemicals for trained adults under label safety.

Practice:
1. Distinguish pest, disease and weed with examples.
2. Give four cultural control methods.
3. Why is chemical control last resort in IPM?
4. State four pesticide safety rules (adult application).

Answers:
1. Pest animal (aphid), disease pathogen disorder (cassava mosaic), weed unwanted plant (Striga).
2. Rotation, resistant varieties, clean seed, sanitation, spacing, weeding (any four).
3. Cost, resistance, harm to beneficials/environment/health, residues.
4. Follow label/dose, protective clothing, avoid wind/water/bees, observe harvest interval, locked storage (any four).'),
(6, 'Harvesting, processing, storage and marketing of crops', '["6", "Harvesting, processing, storage and marketing of crops", "Describe maturity indices, drying, storage pests and marketing", "Storage observation; yield calculation", "Store samples/pictures, scales"]'::jsonb, '- **Week 6 — Harvest/storage/marketing:** Maturity, harvesting, drying, processing, storage, marketing channels. Activities: Yield sums. Resources: Scales, samples.', 'TOPIC: Harvest and post-harvest handling

Meaning: Harvesting gathers mature crop; processing prepares it for storage/use/sale; storage keeps it safe from pests, moisture and decay; marketing moves it to buyers at fair price.

Harvesting and processing:
1. Maturity indices: maize husks dry, grains hard; rice panicles golden, grains firm; cassava 9–18 months by variety (roots bulge, leaves yellow); yam vines yellow/dry; tomato colour break/full colour by market distance; banana fingers full/rounded, green for transport. Harvest too early: low yield/quality; too late: shattering, rot, pest damage.
2. Harvest methods: hand picking/cutting, digging tubers carefully to avoid wounds, threshing cereals, winnowing (wind separates chaff), shelling maize/groundnut, drying to safe moisture (grains about 12–13% moisture for storage — teaching figure), sorting/grading by size/quality, packaging.
3. Processing examples: cassava → garri/fufu/flour (peeling, grating, fermenting, pressing, roasting — cyanide reduced by proper processing, adult-supervised), oil palm fruit → palm oil, groundnut → oil/cake, cocoa fermentation/drying, rice milling/parboiling, fruit drying/juice. Processing adds value and shelf life.
4. Worked yield calculation: plot 0.5 ha yields 1500 kg maize; yield per hectare = 1500 ÷ 0.5 = 3000 kg/ha = 3 t/ha. If 10% storage loss occurs, remaining = 1500 × 0.9 = 1350 kg. Verified.

**Labelled diagram 1 — post-harvest chain:**
```text
   harvest -> sort/grade -> dry -> process -> package -> store
      |          |           |         |          |         |
   maturity   remove      safe     value     label    cool, dry,
   indices    damaged     moisture added     weight   pest-proof
              -> transport -> market -> consumer
```

**Labelled diagram 2 — improved grain store:**
```text
        / roof (rain proof, overhang) \
       /________________________________\
      |  bags on pallets (off floor)    |
      |  [bag] [bag]   ventilation     |
      |  rodent guards, clean, dry     |
      |________________________________|
   inspect regularly; first in, first out (FIFO)
```

Storage, losses and marketing:
1. Storage pests: weevils, larger grain borer, rodents, fungi/moulds (aflatoxin danger in groundnut/maize stored damp — never eat mouldy grain). Control: dry well, clean store, hermetic bags/drums, ash/neem traditional protectants where advised, fumigation only by trained adults, regular inspection, FIFO.
2. Perishables (tomato, leafy vegetables, milk, fish) need rapid sale, shade, cooling/cold chain, careful packing to avoid bruising. Roots/tubers stored in barns/pits/clamps with ventilation; seed stored separately, labelled, dry and cool.
3. Marketing channels: farm gate → local market → wholesaler → retailer → consumer; cooperatives bulk produce, bargain, share transport/storage and market information (phone/radio prices). Grading, honest weights, packaging and timing (avoid glut) improve price.
4. Worked marketing calculation: 20 bags sold at ₦30,000/bag = ₦600,000 revenue. Costs ₦450,000. Profit = 600,000 − 450,000 = ₦150,000. Teaching prices only — check current market. Verified arithmetic.

| Stage | Loss cause | Prevention |
|---|---|---|
| Harvest | Immature/overmature, wounds | Maturity indices, careful handling |
| Drying | Mould, aflatoxin | Dry to safe moisture, clean surface |
| Storage | Weevils, rodents, damp | Hermetic, pallets, inspection, FIFO |
| Marketing | Bruising, glut, poor grading | Packing, grading, cooperatives, price info |

Summary: Harvest at correct maturity, dry/process/grade carefully, store dry and pest-proof with FIFO, and market through informed channels/cooperatives to cut post-harvest losses.

Practice:
1. Give maturity indices for maize and tomato.
2. Plot 0.25 ha yields 600 kg. Yield per hectare? After 5% loss, remaining?
3. Why dry grain before storage?
4. How do cooperatives help marketing?

Answers:
1. Maize husks dry/grains hard; tomato colour break to full colour by distance.
2. 600 ÷ 0.25 = 2400 kg/ha. Remaining = 600 × 0.95 = 570 kg.
3. Prevents mould/aflatoxin, insect breeding and germination; safe storage moisture.
4. Bulking, bargaining power, shared transport/storage, price information, credit access.'),
(7, 'Livestock: types, breeds, housing and management systems', '["7", "Livestock: types, breeds, housing and management systems", "Classify farm animals; describe housing and extensive/intensive systems", "Housing plan drawing", "Charts, farm visit/pictures"]'::jsonb, '- **Week 7 — Livestock systems:** Ruminants/non-ruminants, breeds, housing, systems, welfare. Activities: Housing plan. Resources: Charts/pictures.', 'TOPIC: Animal production I

Meaning: Livestock are farm animals kept for meat, milk, eggs, work, manure, income and savings. Ruminants (cattle, sheep, goats) digest fibre in a four-compartment stomach; non-ruminants/monogastrics (pigs, poultry, rabbits) have simple stomachs.

Types, breeds and products:
1. Cattle: beef breeds (e.g. White Fulani, Sokoto Gudali — indigenous, hardy), dairy types (Friesian crosses — higher milk, need better feed/care). Sheep/goats: West African Dwarf (hardy, trypanotolerant, small), Red Sokoto goat, Yankasa sheep. Pigs: Large White, Landrace crosses; indigenous pigs hardy. Poultry: layers (eggs), broilers (meat), indigenous chickens (hardy, slow). Rabbits, grasscutters, snails, bees and fish are also livestock enterprises.
2. Products: meat, milk, eggs, hides/skins, wool/hair, manure, draught power, honey, breeding stock. By-products and manure link livestock to crop fertility (mixed farming).
3. Management systems: extensive (free range/grazing, low input, low output, disease/predator risk), semi-intensive (housing + grazing/scavenging, balanced), intensive (confined, controlled feed/housing, high output/cost, waste/disease pressure). Nomadic pastoralism moves herds to pasture/water; ranching keeps cattle on enclosed pasture.
4. Selection/breeding basics: choose healthy, productive, adapted breeding stock; avoid inbreeding (mating close relatives); crossbreeding combines hardiness with productivity; keep breeding records. Artificial insemination is veterinary/technician work.

**Labelled diagram 1 — ruminant stomach:**
```text
   mouth -> rumen (fermentation) -> reticulum -> omasum -> abomasum
              ^ cud chewing            (true stomach, enzymes)
              | regurgitated cud
   microbes digest cellulose; animal digests microbes later
```

**Labelled diagram 2 — poultry house plan:**
```text
   ________________________________________
  |  drinkers   feeders      nest boxes    |
  |                                        |  wire mesh sides
  |  litter floor (dry)     perches        |  (ventilation)
  |____ door ______________ footbath ______|
   raised/drained site, shade, predator-proof, away from house/well
```

Housing and welfare:
1. Housing needs: dry, ventilated, shade, protection from rain/predators/theft, enough space, clean water/feed troughs, easy cleaning, drainage away from wells/homes, separation for sick/young/new animals (quarantine/isolation pen).
2. Poultry house: litter or slatted/battery systems (welfare debate), nest boxes for layers, perches, light for laying. Ruminant housing: kraal/pen with shade, feed rack, water trough, milking area. Pig sty: concrete floor, wallow/cooling, farrowing pen. Rabbit hutch: raised wire floor, nest box, shade.
3. Welfare (five freedoms outline): freedom from hunger/thirst, discomfort, pain/injury/disease, fear/distress, and freedom to express normal behaviour. Humane handling, calm movement, no beating, transport with space/water/shade (adult-managed).
4. Worked space calculation (teaching example): 100 broilers near slaughter weight (about 2 kg) at a teaching allowance of 0.1 m²/bird need 100 × 0.1 = 10 m² floor area minimum by that allowance, with ventilation/temperature controlled; real allowances follow breed/extension guidance and ventilation. Verified arithmetic.

| System | Input/control | Output | Risk |
|---|---|---|---|
| Extensive | Low, free range | Low | Disease, predators, slow growth |
| Semi-intensive | Housing + grazing | Medium | Daily management needed |
| Intensive | High, confined | High | Cost, waste, disease pressure |

Summary: Ruminants ferment fibre, monogastrics need concentrated feeds; systems range extensive to intensive, and housing must give dryness, ventilation, space, water and welfare.

Practice:
1. Distinguish ruminants from non-ruminants with examples.
2. Compare extensive and intensive systems.
3. State five housing requirements.
4. Teaching allowance 0.2 m²/layer: area for 250 layers?

Answers:
1. Ruminants four-compartment stomach, cud chewing (goat, cattle); non-ruminants simple stomach (pig, poultry).
2. Extensive low input/output, free range; intensive confined, high input/output/cost.
3. Dry, ventilated, shaded, spacious, predator-proof, clean water/feed, drainage, isolation (any five).
4. 250 × 0.2 = 50 m² (teaching allowance).'),
(8, 'Animal nutrition: feeds and ration formulation', '["8", "Animal nutrition: feeds and ration formulation", "Classify feeds; formulate ration by Pearson square; cost feed", "Ration calculation", "Feed samples (sealed), calculators"]'::jsonb, '- **Week 8 — Animal nutrition:** Feed classes, nutrients, Pearson square, feed cost/FCR. Activities: Ration sums. Resources: Sealed samples, calculators.', 'TOPIC: Animal nutrition

Meaning: Animal nutrition supplies nutrients for maintenance, growth, reproduction, milk/egg production and work. A ration is the feed given in 24 hours; a balanced ration supplies energy, protein, minerals, vitamins and water in correct proportions.

Feed classes and nutrients:
1. Roughages: high fibre, low energy — pasture, hay, silage, crop residues (maize stover, groundnut haulms). Suitable mainly for ruminants. Concentrates: high energy/protein, low fibre — maize, sorghum, wheat offal, groundnut cake, soybean meal, fish meal, palm kernel cake.
2. Nutrients: carbohydrates/fats for energy, protein for growth/milk/eggs (amino acids), minerals (calcium/phosphorus for bone/eggshell, salt), vitamins, water (most critical — clean water always available). Young/growing, pregnant, lactating and laying animals need more protein/minerals.
3. Feedstuff cautions: mouldy feed (aflatoxin) rejected, cassava products properly processed (cyanide), cottonseed cake limits (gossypol), sudden feed changes avoided, feed stored dry/pest-proof, never taste feed or use feed containers for food.
4. Pasture management: rotational grazing (move animals, rest pasture), avoid overgrazing/erosion, legume-grass mixtures (centrosema, stylo with grasses), hay (dried grass) and silage (fermented green fodder in airtight pit/silo, adult-made) conserve dry-season feed.

**Labelled diagram 1 — Pearson square:**
```text
   Feed A 20% protein \          / parts of B
                        \ 16%   /
                        / target\
   Feed B 8% protein  /          \ parts of A
   parts A = |16 - 8| = 8 ; parts B = |20 - 16| = 4
   ratio A:B = 8:4 = 2:1  (check: (2x20 + 1x8)/3 = 16%)
```

**Labelled diagram 2 — feed classes:**
```text
   ROUGHAGES (fibre)          CONCENTRATES (energy/protein)
   pasture, hay, silage       maize, sorghum (energy)
   crop residues              groundnut/soybean cake (protein)
        |                              |
   ruminants mainly           poultry, pigs, dairy supplement
```

Ration formulation and feed calculations:
1. Pearson square method mixes two feeds to target protein. Worked example in diagram: 20% and 8% feeds to make 16% ration gives ratio 2:1. For 90 kg ration: A = 60 kg, B = 30 kg. Check protein: 60 × 0.20 + 30 × 0.08 = 12 + 2.4 = 14.4 kg; 14.4 ÷ 90 = 16%. Verified.
2. Worked example 2: maize 9% protein, groundnut cake 45%, target 18% (poultry grower teaching example). Parts maize = |18 − 45| = 27, parts cake = |9 − 18| = 9, ratio maize:cake = 27:9 = 3:1. For 100 kg: 75 kg maize + 25 kg cake (before minerals/premix — real rations follow nutritionist formulation). Check: 75 × 0.09 + 25 × 0.45 = 6.75 + 11.25 = 18 kg protein = 18%. Verified.
3. Feed conversion ratio FCR = feed eaten ÷ liveweight gain. Worked example: broiler eats 3.6 kg, gains 1.8 kg, FCR = 2.0. Lower is better. Laying percentage = eggs/day ÷ hens × 100: 400 eggs/500 hens = 80%. Verified.
4. Feed cost: ration cost per kg from ingredient prices; worked example 75 kg maize at ₦600/kg = ₦45,000 and 25 kg cake at ₦900/kg = ₦22,500, total ₦67,500 per 100 kg = ₦675/kg. Teaching prices only. Verified arithmetic.

| Feed | Type | Main nutrient |
|---|---|---|
| Maize/sorghum | Concentrate | Energy |
| Groundnut/soybean cake | Concentrate | Protein |
| Hay/pasture/stover | Roughage | Fibre (ruminant energy) |
| Bone meal/oyster shell | Mineral | Calcium/phosphorus |
| Salt lick/premix | Mineral/vitamin | Micronutrients |

Summary: Roughages suit ruminants, concentrates supply energy/protein; Pearson square balances protein, FCR and laying percentage measure performance, and ration cost follows ingredient proportions/prices.

Practice:
1. Pearson square: feeds 24% and 12% protein, target 16%. Ratio? Amounts in 60 kg?
2. Broiler eats 4.5 kg, gains 2.25 kg. FCR?
3. 350 eggs from 500 hens: laying percentage?
4. Distinguish roughages from concentrates.

Answers:
1. Parts high = |16 − 12| = 4, parts low = |24 − 16| = 8, ratio high:low = 1:2. In 60 kg: 20 kg high + 40 kg low. Check: 20×0.24 + 40×0.12 = 4.8 + 4.8 = 9.6; 9.6/60 = 16%.
2. 4.5 ÷ 2.25 = 2.0.
3. 350 ÷ 500 × 100 = 70%.
4. Roughages high fibre/low energy; concentrates low fibre, high energy/protein.'),
(9, 'Animal health, parasites, records and farm economics', '["9", "Animal health, parasites, records and farm economics", "Describe disease prevention, parasite control, records, profit/loss", "Record-book and profit calculations", "Record books, calculators"]'::jsonb, '- **Week 9 — Health/records/economics:** Parasites/diseases prevention, vaccination awareness, records, profit. Activities: Records/profit sums. Resources: Record books.', 'TOPIC: Animal health and farm management

Meaning: Healthy animals grow, reproduce and produce profitably. Prevention (hygiene, vaccination, quarantine, good feeding/housing) is cheaper and kinder than cure. Farm records and economics show whether the enterprise makes profit.

Parasites and diseases:
1. External parasites (ectoparasites): ticks, lice, mites, fleas, tsetse fly (trypanosomiasis in cattle). Harm: blood loss, irritation, disease spread, hide damage. Control: housing hygiene, pasture rotation, dipping/spraying by trained adults, resistant breeds.
2. Internal parasites (endoparasites): roundworms, tapeworms, liver fluke (snail intermediate host, wet grazing), coccidia in poultry. Signs: poor growth, diarrhoea, pot belly, anaemia, drop in egg/milk. Control: rotational grazing, clean water/feed troughs, deworming programme by veterinary worker, avoid overcrowding/wet litter.
3. Diseases (recognition/reporting only): Newcastle disease and fowl pox (poultry), foot-and-mouth disease (cattle), African swine fever (pigs), peste des petits ruminants PPR (goats/sheep), anthrax and rabies (zoonotic — dangerous to humans, report at once, never touch carcasses), mastitis (udder), bloat in ruminants. Vaccination, quarantine of new/sick animals, biosecurity (footbath, visitor control, all-in/all-out poultry) prevent spread. No student drug doses/injections.
4. Signs of health: alert, good appetite, smooth coat/feathers, normal droppings, steady growth/production. Signs of sickness: isolation, dullness, loss of appetite, diarrhoea, coughing, discharge, drop in milk/eggs — isolate as directed and report to teacher/veterinary worker.

**Labelled diagram 1 — disease prevention triangle:**
```text
              ANIMAL (resistant, well fed)
                   /        \
                  /          \
        PATHOGEN ------------- ENVIRONMENT
        (virus/bacteria/      (housing, hygiene,
         parasite)             climate, crowding)
   disease occurs when susceptible animal + pathogen + poor
   environment meet; break any side to prevent disease
```

**Labelled diagram 2 — farm record page:**
```text
   Date | Stock | Feed (kg) | Eggs/milk | Deaths | Sales | Expenses
   -----|-------|-----------|-----------|--------|-------|---------
   Mon  |  500  |    55     |   400     |   1    |  ...  |  ...
   daily records -> performance, health alerts, profit calculation
```

Records and farm economics:
1. Farm records: inventory (stock, equipment), production (eggs, milk, weight), feeding, breeding (mating, birth, litter size), health (vaccination, treatment by adults, deaths), financial (income, expenses, receipts). Records aid decisions, loans, tax and detecting theft/disease early.
2. Profit = total revenue − total cost. Worked example: poultry revenue ₦800,000, costs (chicks, feed, drugs by vet, labour, transport) ₦650,000, profit = ₦150,000. If costs exceed revenue, loss. Teaching figures. Verified.
3. Depreciation is fall in value of assets (equipment, buildings) over time. Worked example: machine ₦500,000, life 5 years, scrap value ₦50,000; annual depreciation (straight line) = (500,000 − 50,000) ÷ 5 = ₦90,000/year. Verified.
4. Factors of production: land, labour, capital, management/entrepreneurship. Farm planning: choose enterprise by market, capital, skill, land/water, risk; cooperative societies, agricultural credit/insurance awareness (terms checked carefully, no borrowing without written terms and repayment plan).
5. Marketing livestock/products: liveweight/grading, hygienic milk/egg handling, cold chain awareness, price information, contracts/cooperatives. Never sell sick animals/products; meat/milk inspection by authorised officers.

| Record | Contents | Use |
|---|---|---|
| Production | Eggs/milk/weight daily | Performance, feeding decisions |
| Health | Vaccination, deaths, treatments | Disease control, withdrawal awareness |
| Breeding | Mating, birth, litter | Selection, avoid inbreeding |
| Financial | Income, expenses, receipts | Profit/loss, loans, planning |

Summary: Parasite/disease prevention through hygiene, vaccination awareness, quarantine and biosecurity, plus daily records and profit/depreciation calculations, make livestock farming manageable and profitable.

Practice:
1. Distinguish ectoparasites from endoparasites with examples.
2. Revenue ₦1,200,000, costs ₦950,000. Profit?
3. Equipment ₦300,000, scrap ₦30,000, life 6 years. Annual depreciation?
4. Give four biosecurity measures.

Answers:
1. Ecto on body surface (ticks, lice); endo inside body (roundworms, liver fluke).
2. 1,200,000 − 950,000 = ₦250,000 profit.
3. (300,000 − 30,000) ÷ 6 = ₦45,000/year.
4. Quarantine new stock, footbath/dedicated boots, visitor control, all-in/all-out, clean housing/water, isolate sick (any four).'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/calculation questions timed", "Timed mock and review", "Mock paper, calculators"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory paper, marking guide, techniques. No new topic.', 'TOPIC: Revision — soil, crops, livestock, records

Meaning: Revision week. No new topic. Students revise diagrams, definitions and calculations from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Soil/fertility (Weeks 1–2): profile, texture, pH, NPK signs, manures vs fertilizers, fertilizer/area calculations, nitrogen cycle.
2. Crops (Weeks 3–6): propagation, population/seed rate, cultural practices, IPM, harvest/storage/marketing, yield/profit sums.
3. Livestock (Weeks 7–9): ruminant/non-ruminant, systems/housing, feeds/Pearson square/FCR, parasites/diseases prevention, records/profit/depreciation.
4. Specimen identification drill: seeds, feeds, tools, pests/damage, soil types — name, use/feature, one management point each.
5. Exam technique: calculations show formula/substitution/unit (kg/ha, plants/ha, %, ₦); diagrams labelled; distinguish questions need paired points; state safety limits for chemicals/drugs.

**Labelled diagram 1 — farm system:**
```text
   SOIL -> CROPS -> feed/residues -> LIVESTOCK
     ^        |                          |
     +-- manure/compost <----------------+
   records + market + labour/capital manage whole system
```

**Labelled diagram 2 — calculation checklist:**
```text
   area: m x m -> m2 -> divide 10,000 -> hectares
   population: 10,000 / (row x within-row)
   fertilizer: % x rate ;  Pearson square check protein %
   profit: revenue - cost ; FCR: feed / gain
```

Mock examination (original, past-question-style; 1 hour):
Objective (choose one):
1. Most fertile soil horizon is: A. A B. B C. C D. R
2. NPK 15-15-15 at 200 kg/ha supplies N: A. 15 kg B. 30 kg C. 45 kg D. 200 kg
3. Spacing 1 m × 0.5 m gives population/ha: A. 2,000 B. 10,000 C. 20,000 D. 50,000
4. Which is a ruminant? A. Pig B. Goat C. Chicken D. Rabbit
5. FCR when feed 6 kg, gain 3 kg: A. 0.5 B. 2 C. 3 D. 18
Theory:
6. (a) Draw/label soil profile (5 marks). (b) Compare sandy and clay soil (4 marks).
7. (a) Pearson square: 40% and 10% feeds, target 20%. Ratio and amounts in 90 kg (6 marks). (b) Check protein (2 marks).
8. Explain IPM and pesticide safety (8 marks).
9. Enterprise revenue ₦900,000, costs ₦720,000: profit and profit margin on revenue % (4 marks).

Answers/marking guide:
1. A. 2. B (15% × 200). 3. C (10,000 ÷ 0.5). 4. B. 5. B (6 ÷ 3).
6. O/A/B/C/R labelled; drainage/water holding/workability compared.
7. Parts high = |20 − 10| = 10, parts low = |40 − 20| = 20, ratio 1:2; 30 kg + 60 kg. Check: 30×0.4 + 60×0.1 = 12 + 6 = 18; 18/90 = 20%.
8. Cultural/biological/mechanical first, chemical last by adults, label/PPE/interval/storage.
9. Profit = 180,000; margin = 180,000 ÷ 900,000 × 100 = 20%.

| Week | Must-know diagram | Must-know calculation |
|---|---|---|
| 1–2 | Soil profile; N cycle | Fertilizer kg/ha; area ha |
| 3–4 | Spacing; ridges/irrigation | Population; seed rate/viability |
| 5–6 | IPM pyramid; store | Yield/ha; storage loss; profit |
| 7–9 | Ruminant stomach; Pearson square | FCR; laying %; depreciation |

Summary: Weeks 1–9 link soil, crops and livestock in one managed system; success rests on labelled diagrams, specimen knowledge and unit-checked farm calculations.

Practice: Complete the mock above under timed conditions, then mark strictly and redo any calculation missing units.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'agricultural-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'livestock-farming', 'Livestock Farming', 'agriculture', 16, true, '["Week", "Topic", "Students will be able to", "Main activity", "Resources"]', '["## Alignment and Flags — Read Before Printing\n- **Topic sequence is an MOA scaffold, not a verified official list.** Confirm against NERDC senior secondary trade subjects, current WAEC/NECO syllabus, state scheme, timetable and available farm facilities/partner farms before printing. Confirm Livestock Farming is the offered trade subject.\n- **No textbook named** for this subject in this source. Verify approved texts separately; no text copied.\n- **Examination format varies.** Confirm objective/theory/practical balance, timing and permitted materials. Week 10 teaches transferable technique, not predictions.\n- **Health/breeding/slaughter ceiling:** recognition, hygiene, prevention, planning, calculation and reporting only. No doses, injection technique, chemical mixing, home treatment, breeding handling or slaughter instructions for students; treatment, vaccination, dipping, artificial insemination and slaughter are for veterinary/trained adults.\n- **Zoonosis/hygiene:** rabies, anthrax, brucellosis, avian influenza, salmonella awareness; handwashing, safe milk/meat/egg handling, reporting sick/dead animals and never eating them are non-negotiable.\n- **Cultural/religious sensitivity:** pig/slaughter content is knowledge; practical involvement follows school policy/family faith, with observation/recording alternatives. Bee/pond safety: hives adult-only in protective clothing, allergy plans followed, no student enters ponds.\n- **Welfare/environment/prices:** humane handling, space, water, shade, clean housing; manure/waste water must not pollute wells/streams/neighbours. Prices/rates are teaching examples — check current local prices and extension/veterinary guidance.\n- Week 10 is revision and an original mock — no new topic."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Livestock systems, site, housing and biosecurity', '["1", "Livestock systems, site, housing and biosecurity", "Compare systems; plan site/housing; audit biosecurity/welfare", "Farm layout plan", "Charts, graph paper"]'::jsonb, '- **Week 1 — Systems/housing:** Extensive/semi-intensive/intensive, site, housing, welfare, biosecurity. Activities: Layout plan. Resources: Graph paper.', 'TOPIC: Production systems and housing

Meaning: A livestock production system is how animals are housed, fed, bred and managed for products. Good site, housing, welfare and biosecurity decide health and profit before feeding begins.

Systems and site selection:
1. Extensive: free grazing/scavenging, low input/cost, slow growth, weak disease/records control. Semi-intensive: housing/feeding part-day plus grazing/scavenging — balanced for many smallholders. Intensive: confined, controlled feed/housing, high output per animal/land, high cost/waste/disease pressure. Mixed farming links crops/livestock: residues feed animals, manure fertilises crops.
2. Site selection: accessible road/market, reliable clean water, electricity where needed, well-drained raised land (not flood/waterlogged), away from homes/wells (odour, flies, pollution) yet secure from theft/predators, room for expansion, prevailing wind carrying odour away from dwellings, soil suitable for building/ponds.
3. Layout: separate houses/pens by species/age, quarantine/isolation pen, feed store (dry, rodent-proof, locked), manure pit/compost away from water, office/record point, footbath/disinfection point at entrance, drainage channels, shade trees, fencing/gate.
4. Worked area calculation (teaching allowances only): 200 layers at 0.2 m²/bird need 40 m² house floor; add runs/feed store. 20 goats at 1.5 m²/goat in night pen need 30 m². Real allowances follow breed/extension guidance. Verified arithmetic.

**Labelled diagram 1 — farm layout plan:**
```text
   GATE -> footbath -> [feed store]   [poultry house]
                      [goat pen]     [isolation pen]
                      [water tank]   [manure compost]
   fence around; drainage away from well/houses; shade trees
   prevailing wind: odour away from dwellings --->
```

**Labelled diagram 2 — animal house cross-section:**
```text
          / roof (overhang, rain proof) \
         /________________________________\
        | wire mesh (ventilation)        |
        |  feeders   drinkers   dry floor/litter
        |________________________________|
        raised/drained floor; droppings pit where designed
```

Housing, welfare and biosecurity:
1. Housing requirements: dry floor/litter, ventilation without draught on young stock, shade/temperature control, space to move/rest/feed, clean water, feed troughs reducing waste, predator/theft proof, easy cleaning/disinfection (adult), separation of sick/young/breeding males.
2. Welfare five freedoms outline: freedom from hunger/thirst, discomfort, pain/injury/disease, fear/distress, freedom to express normal behaviour. Calm handling, no beating, escape route, adult present; never stand behind cattle/horses, approach from side.
3. Biosecurity: fence/gate, visitor control/log, dedicated boots/clothing, footbath (adult-maintained), quarantine new animals (separate observation period by veterinary advice), all-in/all-out poultry batches, rodent/wild-bird proofing, clean water/feed storage, prompt reporting/isolation of sick animals, dead animals disposed by adults through approved routes — never eat/sell.
4. Environment: manure composted/stored covered away from wells/streams; waste water drained to soakaway/manure system, not neighbour land/water; dead stock, chemicals and sharps never dumped in bush/water.

| System | Control/input | Strength | Risk |
|---|---|---|---|
| Extensive | Low | Low cost | Disease, predators, slow growth |
| Semi-intensive | Medium | Balanced | Daily management |
| Intensive | High | High output | Cost, waste, disease pressure |
| Mixed farming | Crops + livestock | Recycling, spread income | Planning complexity |

Summary: Systems trade cost against control; drained accessible site, dry ventilated housing, welfare and strict biosecurity/quarantine protect health and profit.

Practice:
1. Compare extensive, semi-intensive and intensive systems.
2. State five site-selection factors.
3. Teaching allowance 0.1 m²/broiler (deep-litter broilers near slaughter weight; layers/breeders need more): floor area for 500 broilers?
4. Give four biosecurity measures.

Answers:
1. As table above.
2. Water, drainage, road/market, distance from homes/wells, security, expansion, wind (any five).
3. 500 × 0.1 = 50 m² (teaching allowance).
4. Fence/gate, footbath/dedicated boots, quarantine, visitor control, all-in/all-out, rodent proofing (any four).'),
(2, 'Poultry: breeds, broiler and layer management', '["2", "Poultry: breeds, broiler and layer management", "Manage brooding/laying outline; calculate FCR, laying/mortality %", "Flock record calculations", "Record books, calculators"]'::jsonb, '- **Week 2 — Poultry:** Breeds, brooding, layers/broilers, FCR/laying/mortality/cost. Activities: Record sums. Resources: Calculators.', 'TOPIC: Poultry production

Meaning: Poultry (chickens mainly, also ducks, turkeys, guinea fowl) are kept for eggs (layers) and meat (broilers). Performance is measured by feed conversion, laying percentage, mortality and unit cost from daily records.

Breeds, brooding and management:
1. Types: layers (light breeds/hybrids, e.g. ISA Brown type — many eggs, small body), broilers (heavy hybrids — fast growth, meat in about 6–8 weeks teaching outline), dual-purpose/indigenous chickens (hardy, scavenging, fewer eggs/slower growth), breeders (produce hatching eggs). Ducks hardy/water-loving, turkeys large/sensitive as poults, guinea fowl hardy/noisy.
2. Brooding (first weeks): warm brooder (heat source adult-managed, fire safety), chick guard, dry litter, clean water with electrolytes only as advised, starter feed, space increasing with age, vaccination programme by veterinary worker. Chicks huddling = cold, panting/spreading = hot, evenly spread = comfortable.
3. Layers: grower then layer feed (calcium for shells), nest boxes, perches, light programme (about 16 h light for laying outline), frequent gentle egg collection, clean trays, cracked/dirty eggs separated, store cool pointed-end down as directed. Broilers: starter/finisher feeds, litter dryness, ventilation, sample weighing, uniform growth.
4. Systems: deep litter, battery cage (welfare debate, efficient egg collection), free range (welfare/market premium, predator/disease risk). Stocking density, feeder/drinker space follow breed guidance — overcrowding cuts growth/lay and spreads disease.

**Labelled diagram 1 — brooder arrangement:**
```text
        heat source (adult-managed, guarded)
              \  |  /
           . - - - - - .
          /  chicks evenly \   chick guard circle
         |  spread = OK     |  drinkers/feeders around
          \  litter dry    /
           '' - - - - - ''
   huddling under heat = cold; panting at edge = hot
```

**Labelled diagram 2 — layer house (deep litter):**
```text
   ________________________________________
  | nest boxes   perches      feeders     |
  |                                        |
  | dry litter floor        drinkers      |
  |____ door __________ footbath _________|
   collect eggs frequently; keep litter dry; ventilate
```

Performance calculations and records:
1. FCR = feed eaten ÷ liveweight gain. Worked: 3.6 kg feed, 1.8 kg gain, FCR = 2.0. Laying % = eggs/day ÷ hens × 100: 400/500 = 80%. Mortality % = deaths ÷ started × 100: 20/1000 = 2%. Cost per egg = total cost ÷ eggs: ₦180,000 ÷ 6,000 = ₦30/egg (state included costs). All verified teaching examples.
2. Daily records: birds present, deaths/culls + reasons, feed/water, eggs collected/broken, vaccinations/treatments (adults), sales/expenses. Sudden feed/water drop, deaths or egg drop reported immediately — early disease warning.
3. Egg quality: shell strength (calcium, vitamin D, age), size, cleanliness, freshness; grading/packing in trays, labelled date/farm, cool storage, first in first out.
4. Culling unproductive/sick birds and carcass disposal are trained-adult humane/legal work; students never kill birds or handle dead birds.

| Measure | Formula | Teaching example |
|---|---|---|
| FCR | Feed ÷ gain | 3.6 ÷ 1.8 = 2.0 |
| Laying % | Eggs/day ÷ hens × 100 | 400 ÷ 500 × 100 = 80% |
| Mortality % | Deaths ÷ started × 100 | 20 ÷ 1,000 × 100 = 2% |
| Cost/egg | Total cost ÷ eggs | ₦180,000 ÷ 6,000 = ₦30 |

Summary: Layers, broilers and indigenous birds need brooding warmth, correct feeds, housing and daily records; FCR, laying/mortality percentages and unit cost measure success.

Practice:
1. FCR: feed 4.5 kg, gain 2.25 kg?
2. Laying %: 450 eggs, 600 hens?
3. Mortality: 45 deaths, 1500 started?
4. Cost per egg: ₦240,000 total, 8000 eggs?

Answers:
1. 2.0. 2. 450 ÷ 600 × 100 = 75%. 3. 45 ÷ 1500 × 100 = 3%. 4. ₦30/egg (teaching figures).'),
(3, 'Ruminants: cattle, goats and sheep', '["3", "Ruminants: cattle, goats and sheep", "Describe breeds, feeding, housing, dairy/meat records", "Feed-budget calculations", "Charts, calculators"]'::jsonb, '- **Week 3 — Ruminants:** Cattle/goats/sheep, pasture/hay/silage, DM budgets, growth/milk records. Activities: Budget sums. Resources: Charts.', 'TOPIC: Ruminant production

Meaning: Ruminants (cattle, goats, sheep) ferment fibrous feeds with microbes in the rumen, chew cud, and convert pasture/crop residues humans cannot eat into meat, milk, hides and manure.

Breeds, feeding and housing:
1. Cattle: White Fulani/Sokoto Gudali (indigenous beef/draught, hardy), Friesian crosses (dairy, need quality feed/care), N''Dama (trypanotolerant, small). Goats: West African Dwarf (hardy, trypanotolerant), Red Sokoto (meat/skin), Sahel types. Sheep: Yankasa, Uda, West African Dwarf. Choose adapted breeds for climate/disease/feed available.
2. Feeding: pasture (rotational grazing), hay (dried), silage (fermented, adult-made), crop residues, browse (goats prefer browsing shrubs), concentrates for dairy/fattening/young stock, mineral salt lick, clean water always. Dry-matter (DM) basis compares feeds: fresh grass mostly water.
3. Worked DM budget (teaching estimate): animal eats about 3% liveweight as DM daily. 40 kg goat: 40 × 0.03 = 1.2 kg DM/day. Twenty goats, 30 days: 1.2 × 20 × 30 = 720 kg DM before wastage allowance. Verified. Real feeding follows veterinary/nutritionist guidance.
4. Housing: kraal/pen with shade, dry lying area, feed rack, water trough, milking crush/area, calf/kid/lamb pen, isolation pen, fencing. Zero grazing (cut-and-carry) suits small land/dairy; ranching/extensive grazing suits large pasture.

**Labelled diagram 1 — ruminant digestive tract:**
```text
   mouth -> oesophagus -> RUMEN (fermentation) -> reticulum
      ^ cud                      |
      |                          v
   chew cud again           omasum -> abomasum -> intestine
   microbes digest cellulose; volatile fatty acids absorbed
```

**Labelled diagram 2 — rotational grazing:**
```text
   [paddock 1: grazing] [paddock 2: resting/regrowing]
   [paddock 3: resting] [paddock 4: resting]
   move herd before pasture grazed too low; rest breaks
   parasite cycle and lets grass recover; water/shade each paddock
```

Growth, dairy and health records:
1. Average daily gain = (final − initial weight) ÷ days. Worked: goat 12 kg → 18 kg in 60 days, gain = 6 ÷ 60 = 0.1 kg/day. Verified. Weighing by scale/girth tape (adult handling, calm, escape route).
2. Dairy: milk yield/animal/day, lactation curve (rises, peaks, declines), clean milking hygiene (wash hands/udder, clean utensils, rapid cooling, never sell milk from sick/treated animals except as veterinary guidance directs), mastitis signs reported (swollen/hot udder, abnormal milk).
3. Fattening: buy/store animals, feed energy-rich ration, health programme, sell at target weight/market; profit = sale − (purchase + feed + health + labour + transport + mortality loss).
4. Health: vaccination/deworming/dipping programmes by veterinary workers; tick control, foot care, bloat awareness (sudden diet change/lush legume — report emergency), trypanosomiasis risk areas/breeds. Students observe/record only.

| Item | Teaching example | Formula |
|---|---|---|
| Daily DM need | 40 kg goat → 1.2 kg/day | Liveweight × 3% |
| Monthly herd DM | 20 goats → 720 kg/30 days | Daily × animals × days |
| Daily gain | 6 kg/60 days → 0.1 kg/day | Gain ÷ days |

Summary: Adapted ruminant breeds convert pasture/residues to meat/milk; DM budgets, rotational grazing, growth/milk records and veterinary health programmes drive performance.

Practice:
1. DM need/day for 300 kg cow at 3% liveweight?
2. Ten 30 kg goats, 20 days: DM needed before wastage?
3. Sheep 20 kg → 29 kg in 90 days: daily gain?
4. Benefits of rotational grazing (three)?

Answers:
1. 300 × 0.03 = 9 kg DM/day (teaching estimate).
2. Each 0.9 kg/day; total 0.9 × 10 × 20 = 180 kg DM.
3. 9 ÷ 90 = 0.1 kg/day.
4. Pasture recovery, parasite break, even manure, erosion control (any three).'),
(4, 'Pigs, rabbits, grasscutters and snails', '["4", "Pigs, rabbits, grasscutters and snails", "Describe housing, feeding, breeding outline for small stock", "Enterprise comparison table", "Charts/pictures"]'::jsonb, '- **Week 4 — Small stock:** Pigs, rabbits, grasscutters, snails housing/feeding/breeding. Activities: Comparison. Resources: Pictures.', 'TOPIC: Small stock and micro-livestock

Meaning: Small stock suit small land/capital and fast turnover: pigs (fast growth, many piglets), rabbits (prolific, lean meat), grasscutters (valued meat, herbivore), snails (low input, slow growth). Each needs species-correct housing/feeding and hygiene.

Pigs and rabbits:
1. Pigs: Large White/Landrace crosses (fast, prolific), indigenous pigs (hardy, slower). Housing: concrete sty, shade/ventilation, wallow/cooling (pigs sweat poorly), farrowing pen with creep area for piglets, separate boar/sow/grower pens, drainage/manure handling. Feeding: concentrates (energy/protein), kitchen/agro by-products only if safe/cooked as advised — never swill that may spread disease except under veterinary/regulatory guidance; clean water. Cultural/religious sensitivity respected; knowledge with observation alternatives.
2. Pig performance teaching example: sow farrows 10 piglets, 9 weaned; weaning rate = 9 ÷ 10 × 100 = 90%. Grower FCR teaching example 3.0 (3 kg feed per 1 kg gain — poorer than broiler, better than ruminant on concentrates). Verified arithmetic.
3. Rabbits: hutches raised, wire floor, nest box for kindling, shade/ventilation, protection from dogs/heat. Feeding: grasses/legume leaves, hay, concentrates/pellets, clean water; coprophagy (eating soft faeces) is normal nutrient recycling. Does kindle litters (about 6–8 kits teaching outline) after about 31 days gestation; handle gently, support body, never lift by ears.
4. Rabbit/grasscutter health: coccidiosis (wet/dirty housing), ear mange, heat stress; hygiene, dry housing, quarantine, veterinary advice. Grasscutters (cane rats): strong pens (gnawing/escape), grasses (elephant grass, sugarcane), concentrates supplement, family groups, slow breeding, valued meat — source breeding stock legally/ethically, never wild-caught without authority.

**Labelled diagram 1 — rabbit hutch:**
```text
    ______________________________  roof/shade
   | nest box |  living area     |
   |__________|  feeder/drinker  |
   | wire floor (droppings fall) |
   |_____________________________|  raised legs, predator-proof
```

**Labelled diagram 2 — snail pen (snailery):**
```text
   ________________________________
  | moist soil, leaf litter, shade |
  | hiding pots/boards   feed: leaves, fruits, calcium source
  | mesh cover (escape/predator proof, ventilated)
  |________________________________|
   keep moist not waterlogged; collect eggs gently as directed
```

Snails and enterprise comparison:
1. Giant African land snails: pen/trench/cage with moist soil, shade, leaf litter, hiding places; feed leaves, fruits, vegetables, calcium (oyster shell/crushed eggshell as advised) for shell; lay eggs in soil; growth slow, aestivation in dry conditions (sealed shell, reduced activity). Hygiene: wash hands, cook snail meat thoroughly (adult food preparation), never eat raw snails (parasite risk).
2. Enterprise choice factors: land, capital, feed availability/cost, market/price, skill, disease risk, cultural acceptance, time to sale. Pigs/broilers fast but feed-costly; rabbits moderate; snails/grasscutters low feed cost but slow.
3. Worked comparison: rabbit doe 4 litters/year × 6 kits weaned = 24 young/year (teaching example). Sow 2 litters/year × 9 weaned = 18 piglets/year, each much larger. Numbers alone do not equal profit — feed, mortality, price and labour decide. Verified multiplication.
4. Records per enterprise: breeding dates, births/kindling/farrowing, litter size, deaths, feed, sales/expenses (Week 9).

| Animal | Gestation (approx.) | Litter | Feed base |
|---|---|---|---|
| Pig | 114 days | 8–12 piglets | Concentrates |
| Rabbit | 31 days | 6–8 kits | Forage + concentrate |
| Goat/sheep | ~150 days | 1–2 | Pasture/browse |
| Snail | Eggs hatch weeks | Many eggs | Leaves/fruit/calcium |

Summary: Pigs, rabbits, grasscutters and snails fit small farms with correct housing/feeding/hygiene; turnover, feed cost, market and cultural factors decide enterprise choice.

Practice:
1. Sow farrows 12, weans 10: weaning percentage?
2. Rabbit doe 5 litters × 6 kits: young per year (teaching example)?
3. Housing needs for pigs (four) and rabbits (four)?
4. Why cook snail meat thoroughly and wash hands after handling?

Answers:
1. 10 ÷ 12 × 100 ≈ 83.3%.
2. 30 young/year.
3. Pig: shade/cooling, concrete/drainage, farrowing creep, water/feed troughs. Rabbit: raised hutch, nest box, shade/ventilation, predator-proof (any four each).
4. Parasite/disease risk from raw snails/contamination; hygiene prevents zoonosis.'),
(5, 'Fish farming: ponds, stocking, feeding, water quality', '["5", "Fish farming: ponds, stocking, feeding, water quality", "Calculate stocking/feeding rate/survival; test water awareness", "Pond calculations", "Pond diagrams, calculators"]'::jsonb, '- **Week 5 — Fish:** Pond types, species, stocking, feeding rate, water quality, harvest. Activities: Pond sums. Resources: Diagrams.', 'TOPIC: Aquaculture

Meaning: Fish farming (aquaculture) rears fish in ponds, tanks or cages for food/income. Catfish (Clarias) and tilapia are common Nigerian species: catfish hardy/fast, tilapia prolific/herbivorous-leaning.

Pond types, construction and stocking:
1. Pond types: earthen pond (cheap, natural food, seepage/predator control), concrete/tarpaulin tank (control, cost, water exchange), cage in lake/river (flow, theft/pollution risk, permissions). Site: reliable clean water, clay soil for earthen pond (holds water), gentle slope for drainage, away from pollution/flood, accessible market/feed.
2. Pond preparation (adult-directed): drain/dry, repair dikes/screens, lime/fertilise only by recommendation, fill, screen inlets/outlets against predators/wild fish escape. Students never enter ponds; work from bank with adult present.
3. Stocking: fingerlings/juveniles of uniform size, acclimatised (temperature equalised), stocked at recommended density. Worked example (teaching density): pond 20 m × 10 m = 200 m²; at 5 fish/m², stock = 1000 fish. Verified. Overstocking causes oxygen stress, slow growth, disease.
4. Species notes: catfish tolerate low oxygen (accessory breathing), need protein-rich feed, cannibalism if sizes mixed — grade/sort. Tilapia breed readily in ponds (overpopulation/stunting) — monosex/management by specialist advice.

**Labelled diagram 1 — earthen pond cross-section:**
```text
   inlet (screened) -> ~~~~~~~~~~~~~~~~~ water surface
   dike /\                              /\ dike
        \____ pond bottom (gentle slope) ____/
                     outlet/monk (screened, drain)
   freeboard above water; grass on dikes against erosion
```

**Labelled diagram 2 — water quality balance:**
```text
   oxygen IN: photosynthesis (algae), aeration, fresh water
   oxygen OUT: fish respiration, decomposition of waste/feed
   dawn = lowest oxygen; fish gasping at surface = emergency,
   report at once; stop feeding, aerate/exchange water (adult)
```

Feeding, water quality and harvest:
1. Feeding rate teaching example: fish biomass = number × average weight. 1000 fish × 0.2 kg = 200 kg biomass. At 3% body weight/day, feed = 200 × 0.03 = 6 kg/day, split into meals, adjusted by sampling/temperature/appetite. Verified. Overfeeding wastes money and pollutes water (ammonia, oxygen crash).
2. Water quality (teaching reference ranges, confirm by species/extension guidance): dissolved oxygen at least about 5 mg/L, temperature about 26–30 °C for warm-water fish, pH about 6.5–8.5, unionised ammonia below about 0.05 mg/L, plus nitrite from waste and turbidity. Signs of trouble: gasping at dawn, refusal to feed, deaths, foul smell, thick algal bloom. Test kits used as directed; records kept.
3. Survival percentage = harvested ÷ stocked × 100. Worked: stocked 1000, harvested 850, survival = 85%. FCR fish teaching example: feed 1200 kg, fish gain 800 kg, FCR = 1.5. Verified.
4. Harvest: partial (seine net, adult) or total drain; grade by size, hygienic handling, ice/cold chain, smoking/drying processing (adult), market live/fresh/smoked. Pond drained, dried and prepared before next cycle.

| Calculation | Formula | Teaching example |
|---|---|---|
| Pond area | Length × width | 20 × 10 = 200 m² |
| Stocking | Area × density | 200 × 5 = 1000 fish |
| Biomass | Number × avg weight | 1000 × 0.2 = 200 kg |
| Daily feed | Biomass × % rate | 200 × 3% = 6 kg/day |
| Survival % | Harvested ÷ stocked × 100 | 850 ÷ 1000 = 85% |

Summary: Pond/tank fish farming succeeds on site/water, correct stocking density, biomass-based feeding, oxygen/water-quality monitoring and hygienic harvest; survival and FCR measure performance.

Practice:
1. Pond 25 m × 20 m at 4 fish/m²: stocking?
2. Biomass 800 fish × 0.25 kg; feed at 4%/day?
3. Stocked 2000, harvested 1700: survival %?
4. Signs of low oxygen and immediate actions?

Answers:
1. Area 500 m²; stock 2000 fish (teaching density).
2. Biomass 200 kg; feed 8 kg/day.
3. 85%.
4. Gasping at surface/dawn, feed refusal, deaths; report, stop feeding, aerate/exchange water under adult direction.'),
(6, 'Beekeeping: hive, colony, honey hygiene', '["6", "Beekeeping: hive, colony, honey hygiene", "Describe colony castes, hive types, safe honey handling", "Hive diagram/labelling", "Hive model/pictures (no live opening)"]'::jsonb, '- **Week 6 — Bees:** Colony, hive types, siting, honey harvest hygiene (adult), products. Activities: Hive labelling. Resources: Model/pictures.', 'TOPIC: Apiculture

Meaning: Beekeeping (apiculture) rears honey bees for honey, beeswax and pollination of crops. A colony is a social unit of queen, workers and drones living in a hive.

Colony castes and life cycle:
1. Queen: one per colony normally, lays eggs (up to about 1500/day in peak teaching outline), produces pheromones uniting colony, lives several years, fed royal jelly. Workers: females, thousands — forage nectar/pollen, build comb, feed larvae/queen, guard, clean, fan to cool hive; live weeks in busy season. Drones: males, mate with queen, expelled when food scarce.
2. Development: egg → larva (fed by workers) → pupa (capped cell) → adult. Approximate days: queen 16, worker 21, drone 24 (teaching figures). Comb cells: worker, drone and queen cells (larger, hanging).
3. Communication/foraging: scout bees dance to indicate nectar/pollen direction/distance (waggle dance outline); bees pollinate crops/trees, raising yields — never spray pesticides on flowering crops/bees; spraying, if ever needed, is adult/extension decision away from bloom/bees.
4. Colony behaviour: swarming (colony divides, old queen leaves with workers — natural reproduction, managed by beekeeper), absconding (whole colony leaves due to disturbance/pests/hunger), defensive stinging — allergy risk, keep distance, no student hive opening.

**Labelled diagram 1 — bee castes:**
```text
   QUEEN: long abdomen, one per colony, lays eggs
   WORKER: medium, pollen baskets on hind legs, sting
   DRONE: large eyes/body, no sting, mates with queen
   egg -> larva -> pupa (capped) -> adult
```

**Labelled diagram 2 — modern frame hive (Langstroth type):**
```text
        __________ roof __________
       | honey super (frames)     |  surplus honey above
       |__________________________|
       | brood box (queen/larvae) |  queen excluder between
       |__________________________|
       | floor + entrance -> bees |
       hive on stand, shade, water nearby, away from paths
```

Hives, siting, harvest and products:
1. Hive types: traditional log/pot/basket hive (cheap, destructive harvest, low yield/quality), top-bar hive (Kenya top-bar — bars with comb, inspectable, moderate cost), Langstroth frame hive (movable frames, extractor, highest management/yield, costly). Baiting/colonisation uses beeswax/attractants as advised; capturing swarms is trained-adult work in protective clothing.
2. Apiary siting: shade, water source, flowering plants within flight range, away from homes/paths/livestock disturbance, dry raised stands against ants/termites/flood, protection from theft/fire/pesticide drift. Records: hive number, inspection dates (adult), honey harvest, colony strength/problems.
3. Honey harvest/hygiene (trained adults in veil/gloves/suit, smoker): harvest capped ripe honey combs, leave enough stores for bees, extract/press/strain with clean food-grade equipment, settle/filter, pack in clean labelled jars (farm, date, net weight), store cool/dark. Never add water/sugar, never heat excessively, never sell fermented/contaminated honey. Students observe from safe distance only; allergy plan followed, sting first aid/reporting by adults.
4. Products: honey (food/medicine awareness — no medical claims), beeswax (candles, polish, cosmetics), propolis, royal jelly, pollen, pollination services. Worked yield teaching example: 10 hives × 12 kg honey/hive/year = 120 kg; at ₦5,000/kg teaching price revenue = ₦600,000 before costs. Verified arithmetic; real yields/prices vary.

| Caste | Number | Main role |
|---|---|---|
| Queen | One | Egg laying, colony unity |
| Workers | Thousands | Forage, build, feed, guard |
| Drones | Hundreds in season | Mate with queen |

Summary: Queen/workers/drones form a colony in traditional, top-bar or frame hives; adult-only inspection/harvest, hygienic honey handling and pollination value make beekeeping profitable.

Practice:
1. Roles of queen, workers and drones?
2. Compare traditional and Langstroth hives.
3. Apiary siting factors (five)?
4. Teaching yield 15 kg/hive, 8 hives, price ₦4,000/kg: revenue before costs?

Answers:
1. As table above.
2. Traditional cheap/destructive/low yield; Langstroth costly/inspectable/high yield/quality.
3. Shade, water, flowers, away from paths/homes, dry stands, theft/fire protection (any five).
4. 8 × 15 = 120 kg; 120 × 4,000 = ₦480,000 teaching revenue.'),
(7, 'Feeds and ration formulation', '["7", "Feeds and ration formulation", "Classify feeds; Pearson square; cost rations; store feed safely", "Ration formulation practical (paper)", "Sealed feed samples, calculators"]'::jsonb, '- **Week 7 — Feeds/rations:** Roughage/concentrate, Pearson square, ration cost, storage. Activities: Formulation. Resources: Sealed samples.', 'TOPIC: Feed resources and ration formulation

Meaning: Feed is the largest cost in most livestock enterprises. A balanced ration supplies energy, protein, fibre (ruminants), minerals, vitamins and water for maintenance plus production, at least cost from safe available ingredients.

Feed classes and storage:
1. Roughages: pasture, hay, silage, browse, crop residues — high fibre for ruminants/rabbits/horses. Concentrates: energy feeds (maize, sorghum, cassava products properly processed, wheat offal, palm kernel cake) and protein feeds (groundnut cake, soybean meal, fish meal, blood meal where permitted/safe). Minerals/premix: bone meal, oyster shell, salt, vitamin-mineral premix by formulation.
2. Alternative/local feeds: brewers'' grains, cassava peels (processed), palm kernel cake, Moringa/legume leaves, insect meal (emerging, quality/safety checked). Judge by nutrient content, safety (mould/aflatoxin, cyanide, gossypol), availability, price per nutrient — not price per bag alone.
3. Feed storage: dry, ventilated, rodent/insect-proof store, bags on pallets, labelled by type/date, first in first out, separate chemicals/pesticides locked away, reject mouldy/caked/foul feed, never taste feed. Storage loss calculation: stored 1000 kg, usable 920 kg, loss = 80 kg = 8%. Verified.
4. Feeding management: clean troughs/drinkers, correct particle size, gradual feed changes, feed by age/production stage (starter/grower/layer/finisher, lactating/dry), avoid waste (trough design, measured feeding), clean water always.

**Labelled diagram 1 — Pearson square:**
```text
   maize 9% protein \            / parts groundnut cake
                      \  18%    /
                      / target  \
   cake 45% protein /            \ parts maize
   parts maize = |18-45| = 27 ; parts cake = |9-18| = 9
   ratio maize:cake = 3:1 (75 kg + 25 kg per 100 kg, before premix)
```

**Labelled diagram 2 — feed store:**
```text
   ________________________________________
  | bags on pallets  labelled by date     |
  | [maize] [cake] [premix locked]        |
  | dry, ventilated, rodent-proof, FIFO   |
  |____ door _____________________________|
   chemicals never stored with feed/food
```

Formulation and costing calculations:
1. Pearson square worked example (diagram): check protein 75 × 0.09 + 25 × 0.45 = 6.75 + 11.25 = 18 kg per 100 kg = 18%. Verified. Real rations add minerals/premix and balance energy/amino acids by nutritionist — Pearson square balances one nutrient only.
2. Worked example 2: feeds 20% and 8%, target 14%. Parts high = |14 − 8| = 6, parts low = |20 − 14| = 6, ratio 1:1. In 80 kg: 40 kg each. Check: 40×0.20 + 40×0.08 = 8 + 3.2 = 11.2; 11.2 ÷ 80 = 14%. Verified.
3. Ration cost: ingredient kg × price/kg summed. Teaching example: 75 kg maize at ₦600 = ₦45,000; 25 kg cake at ₦900 = ₦22,500; total ₦67,500/100 kg = ₦675/kg. Add premix, milling, transport, wastage for true cost. Verified arithmetic.
4. Feed budget: animals × daily intake × days. Teaching example: 500 broilers averaging 0.1 kg feed/day over 42 days: 500 × 0.1 × 42 = 2100 kg feed. Verified. Plan purchase/storage before birds arrive; feed shortage mid-cycle destroys performance.

| Feed | Main nutrient | Caution |
|---|---|---|
| Maize/sorghum | Energy | Mould/aflatoxin if damp |
| Groundnut/soybean cake | Protein | Aflatoxin; balance amino acids |
| Pasture/hay/silage | Fibre | Quality varies; dry-season shortage |
| Bone meal/oyster shell | Calcium/phosphorus | Correct ratio; source hygiene |
| Cassava products | Energy | Process to reduce cyanide |

Summary: Safe roughages/concentrates/minerals are combined by Pearson square and costed per kg; dry FIFO storage, stage feeding and feed budgets prevent waste and shortages.

Practice:
1. Pearson: 30% and 10% feeds, target 18%. Ratio/amounts in 100 kg?
2. Stored 2000 kg, usable 1900 kg: loss kg and %?
3. Feed budget: 200 layers × 0.12 kg/day × 30 days?
4. Ration 60 kg at ₦500/kg + 40 kg at ₦800/kg: cost per 100 kg and per kg?

Answers:
1. Parts high = 8, parts low = 12, ratio 2:3; 40 kg + 60 kg. Check 12 + 6 = 18%.
2. Loss 100 kg; 100 ÷ 2000 × 100 = 5%.
3. 200 × 0.12 × 30 = 720 kg.
4. 30,000 + 32,000 = ₦62,000 per 100 kg = ₦620/kg teaching cost.'),
(8, 'Breeding and reproduction', '["8", "Breeding and reproduction", "State gestation/incubation periods; explain selection, heat signs, records", "Breeding calendar calculations", "Charts, calendars"]'::jsonb, '- **Week 8 — Breeding:** Selection, oestrus signs, gestation/incubation, young care, records. Activities: Calendar sums. Resources: Charts.', 'TOPIC: Animal breeding

Meaning: Breeding produces the next generation with desired traits (growth, milk, eggs, hardiness). Selection chooses parents, mating system decides how they are combined, and records prove performance.

Selection, mating systems and heat detection:
1. Selection criteria: health, conformation, growth rate, milk/egg records, litter size/mothering, temperament, adaptation to climate/disease/feed. Cull persistently unproductive/diseased stock humanely by adults. Keep breeding records — memory is not a record.
2. Mating systems: inbreeding (close relatives — fixes traits but risks defects/poor fertility, avoided in farm practice), line breeding, crossbreeding (different breeds — hybrid vigour/heterosis, combines traits), upgrading (repeated mating to improved breed), artificial insemination (semen from superior male, technician/veterinary work, disease control, records essential).
3. Oestrus (heat) signs: restlessness, mounting/standing to be mounted, bellowing, vulval swelling/discharge, reduced appetite/milk, seeking male. Heat cycles teaching outline: cow about 21 days, sow 21, ewe 17, doe goat 21. Correct mating timing and pregnancy diagnosis are adult/veterinary work; students learn signs, dates and records.
4. Breeding calendar calculation: cow served 1 March, gestation about 283 days (teaching figure), expected calving about 9 December same year (283 days after 1 March). Sow served day 0, farrowing about day 114. Doe rabbit kindling about day 31. Always add gestation to service date and prepare housing/feed before birth. Date arithmetic checked by day count in teaching example.

**Labelled diagram 1 — gestation/incubation chart:**
```text
   cow ~283 days    sow 114 days    ewe/doe ~150 days
   rabbit 31 days   chicken egg incubation 21 days
   duck egg ~28 days   guinea fowl ~28 days (teaching figures)
   service date + gestation = expected birth/hatch date
```

**Labelled diagram 2 — egg incubation (outline):**
```text
   fertile egg -> incubator/broody hen (warm, humid, turned)
   day 7: embryo/blood vessels (candling, adult)
   day 18: chick formed, stop turning (teaching outline)
   day 21: hatch; dry, warm brooder, water/feed
   temperature/humidity/ventilation by equipment instructions
```

Gestation, birth, incubation and young care:
1. Gestation periods (approximate teaching figures): cow 283 days, sow 114, ewe 147, doe goat 150, rabbit 31. Incubation: chicken 21 days, duck 28, turkey 28, guinea fowl 28. Variation by breed/individual — prepare early.
2. Birth care (adult-led): clean dry maternity pen, watch without disturbing, newborn breathing/drying, navel hygiene as advised, colostrum (first milk, antibodies) within first hours — critical for calf/kid/lamb/piglet immunity. Students observe/record from safe distance; difficult births are veterinary emergencies.
3. Weaning: gradual separation at species/age/weight (piglets, kids/lambs, calves by system), creep feed for young, clean water, watch growth/health. Early weaning needs quality feed/management.
4. Poultry breeding: breeder flock mating ratio, fertile egg collection/storage (cool, pointed end down, set within days), candling to remove infertile/dead eggs (adult), hatchability % = chicks hatched ÷ fertile eggs set × 100. Worked: 850 hatched from 1000 fertile eggs = 85% hatchability. Verified.

| Animal | Gestation/incubation | Young |
|---|---|---|
| Cow | ~283 days | Calf (usually one) |
| Sow | 114 days | Piglets (litter) |
| Ewe/doe | ~147–150 days | Lamb/kid (1–2) |
| Rabbit doe | 31 days | Kits (litter) |
| Hen (egg) | 21 days incubation | Chick |

Summary: Selection, crossbreeding/AI awareness, heat-sign recording, gestation/incubation calendars, colostrum and careful weaning produce healthy replacements with proven records.

Practice:
1. Sow served 1 January (day 0): expected farrowing about which date (114 days)?
2. Hatchability: 720 chicks from 900 fertile eggs?
3. Distinguish inbreeding from crossbreeding.
4. Why is colostrum vital?

Answers:
1. About 25 April (114 days after 1 Jan in non-leap year: Jan 30 remaining + Feb 28 + Mar 31 = 89, +25 Apr = 114). Teaching date.
2. 720 ÷ 900 × 100 = 80%.
3. Inbreeding mates close relatives (defect risk); crossbreeding mates different breeds (hybrid vigour).
4. Rich in antibodies/energy; protects newborn against disease before own immunity develops.'),
(9, 'Health, records, marketing and enterprise economics', '["9", "Health, records, marketing and enterprise economics", "Plan prevention/biosecurity; calculate profit, margin, unit cost", "Enterprise analysis", "Record books, calculators"]'::jsonb, '- **Week 9 — Health/economics:** Parasites/diseases prevention, records, marketing, profit/margin. Activities: Enterprise analysis. Resources: Record books.', 'TOPIC: Health management and agribusiness

Meaning: Profit comes from healthy animals, accurate records, cost control and good marketing. Prevention and biosecurity cost less than disease outbreaks.

Health management:
1. Parasites: external (ticks, lice, mites — blood loss, disease spread) and internal (worms, fluke, coccidia — poor growth, diarrhoea, anaemia). Control by housing/pasture hygiene, rotation, quarantine, veterinary deworming/dipping programmes (adults only).
2. Diseases recognition/reporting: Newcastle/avian influenza (poultry sudden deaths), foot-and-mouth (cattle mouth/foot sores, drooling), African swine fever (pig deaths), PPR (goats/sheep), anthrax/rabies (zoonotic emergency — never touch carcass, report authorities/veterinary worker), mastitis, bloat. Vaccination cold chain (fridge storage, adult administration), records of batch/date.
3. Biosecurity audit: fence/gate, footbath, dedicated clothing, visitor log, quarantine new stock, isolate sick, all-in/all-out, rodent/wild-bird proofing, clean water/feed, manure/carcass disposal by approved adult routes, handwashing.
4. Antimicrobial resistance awareness: antibiotics only on veterinary prescription, correct dose/duration by adults, withdrawal periods before milk/meat sale observed, never use human medicines or leftover drugs on animals.

**Labelled diagram 1 — biosecurity zones:**
```text
   OUTSIDE -> gate/footbath/visitor log -> CLEAN ZONE (houses)
                     | quarantine pen (new/sick separate)
                     | manure/carcass route away from houses/well
   movement: clean -> dirty, never dirty -> clean without washing
```

**Labelled diagram 2 — value chain:**
```text
   inputs (chicks/feed) -> production -> grading/packing
        -> transport (cold chain) -> wholesaler/retailer
        -> consumer ; records/market information at every step
   cooperative: bulk, bargain, share transport/cold storage
```

Records, marketing and economics:
1. Records: stock, breeding, feeding, production (eggs/milk/weight), health, deaths, sales/expenses, inventory. Analyse weekly: FCR, laying %, mortality %, cost/unit, profit. Records support loans, insurance and decisions.
2. Profit = revenue − total cost. Gross margin = revenue − variable costs. Worked teaching example: broiler revenue ₦1,500,000, total cost ₦1,200,000, profit ₦300,000; margin on revenue = 300,000 ÷ 1,500,000 × 100 = 20%. Break-even price per bird: total cost ÷ birds sold; ₦1,200,000 ÷ 1000 birds = ₦1,200/bird before profit. Verified.
3. Marketing: grading, honest weights, packaging/labelling (farm/date/weight), price information, timing, cooperatives, contracts, cold chain for milk/meat/eggs, hygienic handling, never sell sick animals/products. Value addition: smoked fish, packaged eggs, yoghurt/cheese (food-safety regulated), manure compost sale.
4. Credit/insurance awareness: compare written terms, interest, repayment dates against production cycle, insure where available/affordable, keep receipts. No borrowing on verbal promises; no fee/ID/bank details to unverified agents.

| Measure | Formula | Teaching example |
|---|---|---|
| Profit | Revenue − total cost | 1,500,000 − 1,200,000 = ₦300,000 |
| Margin % | Profit ÷ revenue × 100 | 300,000 ÷ 1,500,000 = 20% |
| Break-even/bird | Total cost ÷ birds sold | 1,200,000 ÷ 1000 = ₦1,200 |
| Cost/egg | Total cost ÷ eggs | ₦180,000 ÷ 6,000 = ₦30 |

Summary: Veterinary-led prevention, biosecurity, daily records, grading/marketing and profit/margin/break-even calculations turn livestock keeping into a managed enterprise.

Practice:
1. Revenue ₦2,000,000, cost ₦1,600,000: profit and margin %?
2. Break-even per crate: cost ₦900,000, 300 crates sold?
3. Four biosecurity audit points?
4. Why observe drug withdrawal periods?

Answers:
1. Profit ₦400,000; margin 20%.
2. 900,000 ÷ 300 = ₦3,000/crate teaching break-even.
3. Gate/footbath, quarantine, visitor control, all-in/all-out, rodent proofing (any four).
4. To ensure drug residues clear from milk/meat before human consumption; food safety/law.'),
(10, 'Revision and mock WAEC/NECO-style examination', '["10", "Revision and mock WAEC/NECO-style examination", "Answer objective/theory/calculation questions timed", "Timed mock and review", "Mock paper, calculators"]'::jsonb, '- **Week 10 — Mock examination:** Original objective/theory/practical-style paper, marking guide. No new topic.', 'TOPIC: Revision — poultry, ruminants, small stock, fish, bees, feeds, breeding, health

Meaning: Revision week. No new topic. Students revise diagrams, definitions and calculations from Weeks 1–9 and sit an original mock under timed conditions.

Revision map:
1. Systems/housing/poultry/ruminants (Weeks 1–3): system comparison, layout, FCR/laying/mortality, DM budget, daily gain.
2. Small stock/fish/bees (Weeks 4–6): pig/rabbit/snail housing, pond stocking/biomass/feeding/survival, bee castes/hive/honey hygiene.
3. Feeds/breeding (Weeks 7–8): Pearson square/cost/feed budget, gestation/incubation, hatchability, colostrum.
4. Health/economics (Week 9): parasites/diseases prevention, biosecurity, records, profit/margin/break-even.
5. Exam technique: calculations show formula/substitution/unit; diagrams labelled (hive, pond, house, stomach); safety ceilings stated for drugs/chemicals/slaughter/hives/ponds.

**Labelled diagram 1 — enterprise map:**
```text
   HOUSING/BIOSECURITY -> FEEDING -> BREEDING -> HEALTH
          |                  |           |          |
          +---------- RECORDS / ECONOMICS ----------+
          poultry ruminants pigs rabbits fish bees snails
```

**Labelled diagram 2 — calculation checklist:**
```text
   FCR feed/gain ; laying % eggs/hens ; mortality % deaths/started
   DM liveweight x 3% ; pond stock area x density ; feed biomass x %
   Pearson check protein % ; profit revenue-cost ; margin profit/revenue
```

Mock examination (original, past-question-style; 1 hour):
Objective (choose one):
1. FCR feed 6 kg gain 3 kg: A. 0.5 B. 2 C. 3 D. 18
2. Sow gestation about: A. 31 days B. 114 days C. 150 days D. 283 days
3. Pond 200 m² at 5 fish/m² stocks: A. 40 B. 200 C. 1000 D. 5000
4. Queen bee role: A. forage B. guard C. lay eggs D. mate only
5. Profit revenue ₦500,000 cost ₦400,000: A. ₦100,000 B. ₦400,000 C. ₦500,000 D. ₦900,000
Theory:
6. (a) Draw/label frame hive (5 marks). (b) Honey hygiene rules (4 marks).
7. Pearson square 36% and 12% feeds target 20%: ratio, amounts in 120 kg, check (7 marks).
8. (a) 600 hens lay 480 eggs/day: laying % (2 marks). (b) Mortality 30/2000 (2 marks). (c) Biosecurity measures (4 marks).
9. Fish biomass 500 kg, feeding 3%/day: daily feed; survival 900/1000 stocked (4 marks).

Answers/marking guide:
1. B. 2. B. 3. C. 4. C. 5. A.
6. Roof, honey super, brood box, floor/entrance labelled; adult harvest, clean equipment, capped honey, labelled jars, no adulteration.
7. Parts high = 8, parts low = 16, ratio 1:2; 40 kg + 80 kg. Check 40×0.36 + 80×0.12 = 14.4 + 9.6 = 24; 24/120 = 20%.
8. 480 ÷ 600 × 100 = 80%. Mortality 30 ÷ 2000 × 100 = 1.5%. Biosecurity any four.
9. Feed 500 × 0.03 = 15 kg/day. Survival = 900 ÷ 1000 × 100 = 90%.

| Week | Must-know diagram | Must-know calculation |
|---|---|---|
| 1–3 | Layout; brooder; ruminant stomach | FCR; laying/mortality %; DM budget |
| 4–6 | Hutch; pond; hive | Weaning %; stocking/biomass/survival |
| 7–9 | Pearson square; biosecurity zones | Ration cost; hatchability; profit/margin |

Summary: Weeks 1–9 cover enterprise livestock from housing/feeding/breeding to health/records/marketing; success rests on labelled diagrams, safety limits and unit-checked performance calculations.

Practice: Complete the mock above under timed conditions, then mark strictly and redo any calculation missing formula or unit.

Answers: See marking guide above.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'livestock-farming' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('ss1-general', 'yoruba-language', 'Yoruba Language', 'yoruba', 17, true, '["Week", "Topic", "Learners will be able to", "Main activity", "Resources"]', '["> **FLAGS — read before printing/teaching (Yoruba orthography)**\n> 1. Yoruba tone marks and underdots in this file must be verified word by word by a qualified Yoruba teacher against the school''s approved textbook/dictionary before printing. Mid tone is normally unmarked; high tone takes an acute accent (á), low tone a grave accent (à); underdots distinguish ẹ, ọ, ṣ from e, o, s. A missing tone or underdot can change meaning. Where this file gives an English gloss, the gloss does not replace correct Yoruba spelling.\n> 2. Topic titles, scope and ceilings were not verified document-by-document against the live official NERDC curriculum or current WAEC Yoruba syllabus in this run. Confirm strands, paper structure (Paper 1 objective: language/literature/culture; Paper 2 essay) and prescribed texts/years against WAEC''s official syllabus for the candidates'' year. Written-literature set books for 2026–2030 must be confirmed from the official list — do not teach titles from websites alone.\n> 3. Dialect variation is real: standard written Yoruba (èdè àjùmọ̀lò / standard orthography as taught in school) is the examination target. Respect learners'' home dialects; do not mock dialect forms while teaching the standard.\n> 4. Àṣà content on naming, child care, beliefs and festivals must be taught factually and respectfully. Learners must never be required to participate in a rite against their faith. Health content is general education, not medical advice.\n> 5. Proverbs, oríkì and àlọ́ examples here are short, commonly taught forms in original explanation; verify exact wording, tones and meanings in approved texts before printing. Do not reproduce prescribed literature texts.\n> 6. All author/reference names, prescribed-text titles and àmútọ̀runwá name lists must be tone-marked and checked against the official WAEC 2026–2030 list and approved àṣà text, including genre labels and naming-day convention. Grammar/literature terms (ẹ̀yán, atọ́kùn, abstract-noun and riddle terms, appreciation vocabulary) must be confirmed against the school glossary. Confirm WAEC paper structure, any oral component, and language of the objective paper before teaching the outline here.\n> 7. Translation exercises must use passages the school provides or original teacher-made passages; do not lift WAEC past-paper passages without checking copyright/examination rules."]', '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Èdè: Àkàyé (comprehension)', '["1", "Èdè: Àkàyé (comprehension)", "Answer literal/inferential/vocabulary questions", "Timed passage work", "School passages"]'::jsonb, '- **Week 1 — Àkàyé:** Reading strategies, question types, vocabulary in context, summary.', 'TOPIC: Reading for meaning and answering questions

Meaning: Àkàyé is comprehension — reading a Yoruba passage and answering questions that prove understanding, not memorisation. WAEC language paper includes comprehension passages with literal, inferential, vocabulary and sometimes summary/grammar questions. The passage may be narrative, descriptive, expository or dialogue, often carrying àṣà or moral content.

Reading method:
1. Read the title and questions first to know what to hunt for, then read the whole passage for gist: who, where, what happened, what changed.
2. Read again slowly, marking names, time/place words, connectors (nígbà tí — when; ṣùgbọ́n — but; nítorí náà — therefore; lẹ́yìn náà — after that) and tone/underdot words that change meaning.
3. Answer in your own Yoruba where required; lifting a whole sentence that does not answer the question earns no mark. Short, accurate answers beat long copying.
4. Vocabulary in context: infer meaning from surrounding words, word formation and proverb context before guessing. State meaning as used in the passage, not every dictionary meaning.
5. Inference: what the passage implies about character, motive or lesson. Support inference with a detail from the text.

Question types:
| Type | Signal | Method |
|---|---|---|
| Literal | Ta ni...? Níbo...? Nígbà wo...? (Who/where/when) | Locate detail, answer briefly |
| Inferential | Kí ni ó fihàn pé...? (What shows that...) | Detail + conclusion |
| Vocabulary | Kí ni ìtumọ̀ ... nínú àkàyé yìí? | Meaning in context |
| Proverb/idiom | Ṣàlàyé òwe... | Literal image, then application |
| Summary | Ṣe àkótán... | Main points only, own words, set length |

```
   ÀKÀYÉ FLOW
   Title/questions -> gist -> slow read + mark connectors
          -> answer own words -> check tone/underdot/names
```

Common errors: answering from general knowledge instead of passage; copying irrelevant lines; ignoring negation (kò, kì í, má ṣe); confusing similar names; writing English where Yoruba is required. Tone care: ọ̀rọ̀ (word/matter) is not oró (poison/pain in some contexts — verify in dictionary); ìyá (mother) differs from iyà (suffering). Examples must be checked in class dictionary.

Summary: Àkàyé tests gist, detail, inference, vocabulary and proverb understanding. Read twice, mark connectors, answer briefly in own words from the passage.

Practice (teacher supplies a short original passage; questions here train method):
1. State the five àkàyé steps in order.
2. Distinguish literal from inferential questions with Yoruba signal phrases.
3. Why must vocabulary be explained "nínú àkàyé yìí" (in this passage)?
4. A learner copies three lines that do not answer the question. Why no mark?
5. Translate the connectors: ṣùgbọ́n, nítorí náà, lẹ́yìn náà, nígbà tí.

Answers:
1. Title/questions, gist, slow read/mark, own-word answers, check orthography.
2. Literal locates detail (Ta ni/Níbo); inferential concludes from detail (Kí ni ó fihàn pé).
3. Words have context meanings; dictionary list may miss passage sense.
4. Comprehension rewards understanding answering the question, not copying.
5. But; therefore; after that; when. Verify tones in dictionary.'),
(2, 'Èdè: Ààyàn Ògbufọ̀ (translation)', '["2", "Èdè: Ààyàn Ògbufọ̀ (translation)", "Translate Yoruba↔English preserving meaning/register", "Sentence/passage translation", "Worksheet"]'::jsonb, '- **Week 2 — Ògbufọ̀:** Meaning over word-for-word, idiom/proverb translation, register, common traps.', 'TOPIC: Translating meaning between Yoruba and English

Meaning: Ògbufọ̀ is translation; ààyàn ògbufọ̀ is the translation exercise. WAEC tests translation both ways in outline: Yoruba to English and English to Yoruba. Good translation carries meaning, tone/register and cultural sense across languages. Word-for-word translation that destroys idiom is failure, however many dictionary words it uses.

Principles:
1. Read the whole sentence/passage first; translate idea units, not isolated words. Yoruba sentence order, serial verbs and proverbs rarely map word-for-word into English.
2. Proverbs/idioms: give sense, with literal image only if helpful. Example for class verification: "Ìwà l''ẹwà" — character is beauty (good character is true beauty). Verify tones/spelling before printing. Do not invent an English proverb that changes the moral.
3. Register: respectful speech to elders (ẹ̀yin plural/respect forms, greetings), formal letter language and casual dialogue must sound different in translation.
4. Names, titles and cultural terms: keep oríkì, òwe, àṣà, ọba, ìyá and similar terms with brief gloss where English has no exact equivalent, rather than false equivalents.
5. Tone/underdot accuracy in Yoruba output: translation into Yoruba is also orthography examination. Check ẹ/ọ/ṣ and high/low tones on every content word.

Traps:
1. False friends and polysemy: ọ̀rọ̀ (word/matter) against ọrọ̀ (wealth) — tone distinguishes them, ìwà (character/behaviour), ara (body/self), ojú (eye/face/front in compounds). Context decides.
2. Negation and aspect: kò, kì í ṣe, má, ti, ń, yóò — mistranslating aspect changes time and truth. Teach markers from approved grammar.
3. Pronouns/respect: ó (he/she), wọ́n (they/respectful singular in context), ẹ (you plural/respect). English "you" hides distinctions Yoruba marks.
4. Numbers, dates, money and measures: translate exactly; do not round or convert unless asked.

```
   TRANSLATION
   Read whole -> idea units -> idiom sense -> register
          -> draft -> check names/negation/aspect/tone
   Yoruba -> English: natural English, faithful sense
   English -> Yoruba: standard orthography, respectful forms
```

Summary: Ògbufọ̀ translates meaning, idiom and register, not isolated words. Context, aspect, respect forms and tone/underdot accuracy decide marks.

Practice:
1. Translate into English, explaining idiom: "Ìwà l''ẹwà." (Verify spelling/tones in class.)
2. Why is word-for-word translation of a proverb often wrong?
3. State three checks before submitting English-to-Yoruba translation.
4. How should a translator handle oríkì or ọba in English output?
5. Give two Yoruba words whose meaning changes with tone/underdot and explain.

Answers:
1. Character is beauty / good character is true beauty; moral sense explained.
2. Proverb meaning is figurative/cultural; literal words mislead.
3. Negation/aspect, respect pronouns, tone/underdot, names/numbers. Any three.
4. Keep term with brief gloss; avoid false equivalent.
5. Checked examples only, e.g. ìyá/iyà type pairs verified in dictionary; explanation of contrast.'),
(3, 'Èdè: Àròkọ Oníròyìn (narrative composition)', '["3", "Èdè: Àròkọ Oníròyìn (narrative composition)", "Plan/write narrative with proverb/idiom use", "Drafting; peer review", "Model outline"]'::jsonb, '- **Week 3 — Àròkọ oníròyìn:** Title, introduction, body, conclusion; plot, dialogue, proverb use, tone accuracy.', 'TOPIC: Planning and writing a story essay

Meaning: Àròkọ is composition/essay; àròkọ oníròyìn is narrative composition — telling a story with beginning, development, climax and ending. WAEC composition also includes descriptive, argumentative, expository, dialogue/debate and letter writing in outline; this week masters narrative, the foundation of vivid Yoruba writing.

Structure:
1. Àkọlé (title) and ìfáàrà (introduction): hook with scene, proverb or striking moment; introduce narrator, place, time and problem. Do not begin every story with waking up and brushing teeth unless the story needs it.
2. Àárín (body): events in order, rising tension, dialogue that reveals character, description through senses, connectors for time/cause/contrast. Each paragraph advances the story or deepens character.
3. Òpin/ìparí (conclusion): climax resolved, lesson shown through outcome, final proverb or reflective line earned by events. Avoid preaching a moral the story did not demonstrate.
4. Length and paragraphs: follow examination instruction; plan five to seven paragraphs for school practice unless directed otherwise.

```
   ÀRÒKỌ ONÍRÒYÌN
   Ìfáàrà: scene + problem
        |
   Àárín: events -> tension -> dialogue -> climax
        |
   Ìparí: resolution + earned lesson/proverb
   Throughout: standard orthography, varied sentences
```

Language craft:
1. Òwe (proverbs) and àkànlò èdè (idioms): one or two apt proverbs, correctly spelt and applied, enrich narrative; stuffing proverbs into every paragraph destroys flow and risks errors.
2. Dialogue: punctuate speech, use greetings/respect forms accurately, let characters sound different (elder, child, trader, teacher).
3. Description: place, dress, food, weather, market/school/farm sounds; specific detail beats general adjectives.
4. Sentence variety: short sentences for shock/speed, longer for description; avoid repeating "lẹ́yìn náà" at every paragraph head.
5. Editing: reread for tone/underdot, pronoun consistency, tense/aspect, paragraphing and title relevance. WAEC markers reward accuracy with ideas.

Summary: Narrative àròkọ needs planned structure, rising tension, dialogue, specific description, apt proverb use and edited standard orthography. Lesson must grow from events.

Practice:
1. Outline a narrative on "Ọjọ́ tí mo rántí" (A day I remember — verify title tones) in five paragraphs.
2. Write an introduction of four sentences with scene and problem, no waking-up cliché.
3. Insert one apt proverb into a paragraph and explain its application. Verify proverb in approved text.
4. Rewrite three choppy sentences into varied narrative sentences.
5. List five editing checks before submission.

Answers (marking guide):
1. Introduction, development, tension, climax, resolution clear.
2. Scene, narrator, problem present; orthography accurate.
3. Proverb correct, relevant, explained by events.
4. Meaning preserved, sentence variety improved.
5. Tone/underdot, aspect, pronouns, paragraphs, title/length.'),
(4, 'Èdè: Ìsọ̀rí Ọ̀rọ̀ I — ọ̀rọ̀ orúkọ, ọ̀rọ̀ arọ́pò orúkọ', '["4", "Èdè: Ìsọ̀rí Ọ̀rọ̀ I — ọ̀rọ̀ orúkọ, ọ̀rọ̀ arọ́pò orúkọ", "Identify/use nouns and pronouns", "Sentence analysis", "Chart"]'::jsonb, '- **Week 4 — Ọ̀rọ̀ orúkọ/arọ́pò:** Noun types, functions; pronouns and possessives.', 'TOPIC: Nouns and pronouns

Meaning: Ìsọ̀rí ọ̀rọ̀ are word classes (parts of speech), classified by function in the sentence (gbólóhùn). Ọ̀rọ̀ orúkọ (noun) names person, place, thing or idea and can stand as subject (olùwà), object (àbọ̀) or complement. Ọ̀rọ̀ arọ́pò orúkọ (pronoun) stands in place of a noun. Terminology follows approved Yoruba grammar; verify terms/spellings in textbook.

Ọ̀rọ̀ orúkọ — types in outline:
1. Orúkọ ènìyàn (person): Ayọ̀, Títí, olùkọ́ (teacher), ọba (king). Orúkọ ohun (thing): ìwé (book), ilé (house), omi (water), ọjà (market).
2. Abstract and concrete distinctions as textbook gives (abstract-noun term commonly orúkọ àfojúrí — verify in approved glossary; àìṣeeyàn means non-human, not abstract): ìfẹ́ (love), ìwà (character), òtítọ́ (truth) against countable objects.
3. Proper/common, animate/inanimate, countable/uncountable classifications where syllabus requires; always test by function, not English translation alone.
4. Noun formation: prefixation and compounding create nouns (for example ì- + verb forms, olù- agent forms) — teach patterns from approved grammar with checked examples.

Functions in gbólóhùn:
1. Olùwà (subject): "Olùkọ́ wá." (The teacher came — verify tones.) Noun before verb phrase.
2. Àbọ̀ (object): "Mo ra ìwé." (I bought a book.) Noun receiving action.
3. Complement and possessive structures (ẹ̀yán is the qualifier, Week 5 — do not confuse): noun qualified by another noun/adjective, ownership with ti/mi/rẹ̀ forms as grammar gives.

Ọ̀rọ̀ arọ́pò orúkọ:
1. Subject pronouns/clitics in outline: mo (I), o (you singular), ó (he/she), a (we), ẹ (you plural/respect — subject clitic, distinct from emphatic/independent ẹ̀yin), wọ́n (they). Object/possessive forms (mi, rẹ, rẹ̀, wa, yín, wọn in outline) must be taught with tones from textbook — small tone changes alter person/possession.
2. Respect: ẹ/wọ́n forms honour elders; using singular familiar forms to elders in composition/dialogue is a cultural as well as grammar error.
3. Agreement/consistency: pronoun must match its noun in person/number/respect through the paragraph.

| Class | Function | Example frame |
|---|---|---|
| Ọ̀rọ̀ orúkọ | Names person/thing/idea | olùkọ́, ìwé, ìfẹ́ |
| Ọ̀rọ̀ arọ́pò orúkọ | Replaces noun | mo, ó, wọ́n |
| Olùwà | Subject | Olùkọ́ wá |
| Àbọ̀ | Object | Mo ra ìwé |

Summary: Nouns name and function as subject/object/complement; pronouns replace nouns with person/number/respect distinctions. Function in gbólóhùn, tone accuracy and respect forms are examinable.

Practice:
1. Identify nouns and pronouns in five teacher-supplied sentences.
2. Classify: olùkọ́, ìfẹ́, ọjà, òtítọ́, omi — with reasons.
3. Write sentences using a noun as olùwà and as àbọ̀.
4. Why are ẹ/wọ́n important beyond grammar?
5. Correct pronoun inconsistency in a teacher-supplied paragraph.

Answers (marking guide): identification by function; classification justified; sentences grammatical with tones; respect explained; corrections consistent.'),
(5, 'Èdè: Ìsọ̀rí Ọ̀rọ̀ II — ọ̀rọ̀ ìṣe, àpèjúwe, àsopọ̀, atọ́kùn', '["5", "Èdè: Ìsọ̀rí Ọ̀rọ̀ II — ọ̀rọ̀ ìṣe, àpèjúwe, àsopọ̀, atọ́kùn", "Identify/use verbs, adjectives, conjunctions, prepositions", "Sentence building", "Chart"]'::jsonb, '- **Week 5 — Ọ̀rọ̀ ìṣe etc.:** Verbs, adjectives/qualifiers, conjunctions, prepositions, sentence structure.', 'TOPIC: Verbs, qualifiers, conjunctions and prepositions

Meaning: Ọ̀rọ̀ ìṣe (verb) expresses action, occurrence or state and carries aspect markers. Ọ̀rọ̀ àpèjúwe/ẹ̀yán (adjective/qualifier) describes nouns. Ọ̀rọ̀ àsopọ̀ (conjunction) joins words/clauses. Ọ̀rọ̀ atọ́kùn (preposition/locative noun in Yoruba analysis) shows relation/place. Yoruba grammar analysis differs from English; teach approved Yoruba categories, not English labels forced onto Yoruba.

Ọ̀rọ̀ ìṣe and aspect:
1. Action verbs: lọ (go), wá (come), jẹ (eat) against jẹ́ (be/agree) — tone distinguishes them; verify pair in dictionary, kà (read/count by context/tone), kọ (write/learn by tone/context). Tone/underdot minimal pairs must be drilled from dictionary.
2. Aspect markers in outline: ń (ongoing), ti (completed), yóò (future), máa ń (habitual), kò/kì í (negation). Position and tone from approved grammar.
3. Serial verb constructions: Yoruba chains verbs (take-go, come-see patterns) where English uses conjunctions/adverbs; translation must unpack meaning.
4. Transitive/intransitive and verb-object collocations: some verbs select particular objects; idiomatic verb phrases belong to àkànlò èdè.

Àpèjúwe, àsopọ̀, atọ́kùn:
1. Qualifiers follow nouns in many Yoruba structures (ilé ńlá — big house, verify tones) and include size, colour, number and demonstratives (yìí — this, yẹn — that in outline).
2. Conjunctions: àti (and), ṣùgbọ́n (but), tàbí (or), nítorí (because), kí (so that/in order), bí (if/as) — verify tones/functions in textbook.
3. Locative/relational words: ní (at/in), sí (to), láti (from), lórí (on), nínú (inside), lábẹ́ (under), lẹ́gbẹ̀ẹ́ (beside) in outline. Yoruba often analyses these through noun origins; follow school grammar.

Sentence structure:
```
   GBÓLÓHÙN (simple)
   Olùwà (subject) + ọ̀rọ̀ ìṣe (verb phrase) + àbọ̀ (object)
   Olùkọ́           kà ìwé?  -> check aspect/tone in class
   Compound: clause + àsopọ̀ + clause
   Complex: main clause + subordinate clause (nígbà tí...)
```

Summary: Verbs carry action/aspect, qualifiers describe nouns, conjunctions join, locatives relate. Yoruba categories and serial verbs must be learned on Yoruba terms with tone accuracy.

Practice:
1. Identify verb, qualifier, conjunction and locative in five teacher sentences.
2. Add aspect markers (ongoing/completed/future) to a base sentence; explain changes.
3. Translate a serial-verb sentence into natural English, explaining unpacking.
4. Build compound and complex sentences with ṣùgbọ́n and nígbà tí.
5. Drill five tone/underdot verb pairs from dictionary; use each in a sentence.

Answers (marking guide): function-based identification; aspect meaning correct; translation natural; conjunctions logical; minimal pairs accurate.'),
(6, 'Èdè: Fònọ́lọ́jì — ìró, ohùn, àkọtọ́', '["6", "Èdè: Fònọ́lọ́jì — ìró, ohùn, àkọtọ́", "Distinguish tones/underdots; spell standard Yoruba", "Minimal-pair drills", "Sound chart"]'::jsonb, '- **Week 6 — Fònọ́lọ́jì:** Vowels (oral/nasal), consonants, syllabic nasal, tones, underdots, elision/assimilation outline.', 'TOPIC: Sound system, tones and standard orthography

Meaning: Fònọ́lọ́jì is phonology — the sound system of Yoruba. Àkọtọ́ is orthography, standard spelling. Yoruba is a tonal language: pitch (ohùn) distinguishes words and grammar. Underdots distinguish vowel/consonant quality. SS1 learners must move from "spelling by English ear" to standard Yoruba sound-spelling rules.

Sounds in outline:
1. Fáwẹ́lì (vowels): oral vowels a, e, ẹ, i, o, ọ, u; nasalised vowels written with n after vowel in standard orthography (an, ẹn, in, on, ọn, un in outline — verify scope in textbook) where pronunciation is nasal. Vowel harmony and elision affect combinations — teach rules from approved phonology text.
2. Kọ́nsónáǹtì (consonants): b, d, f, g, gb, h, j, k, kp, l, m, n, p, r, s, ṣ, t, w, y in outline. Gb and kp, ṣ, and syllabic nasal (ǹ/ń/m as syllable, e.g. in ńlá-type forms) need oral drill.
3. Sílẹ́bù (syllable): Yoruba syllables are open (consonant+vowel) or vowel/nasal alone; no consonant clusters as in English "street". This explains Yoruba pronunciation of loanwords.
4. Sound processes outline: elision (vowel dropping in fast/compound speech), assimilation, vowel harmony, tone assimilation/contour in compounds. Examination scope per syllabus/textbook.

Tones and underdots:
1. Ohùn òkè (high tone): acute accent á, é, ẹ́, í, ó, ọ́, ú. Ohùn àárín (mid tone): unmarked a, e, ẹ, i, o, ọ, u. Ohùn ìsàlẹ̀ (low tone): grave à, è, ẹ̀, ì, ò, ọ̀, ù.
2. Underdot vowels ẹ/ọ are open counterparts of e/o; ṣ is distinct from s. Omitting underdot is misspelling, not optional decoration.
3. Minimal sets for drill (verify every item in dictionary before printing): ìyá (mother) / iyà (suffering); ọ̀rọ̀ (word/matter) / oró (poison); ilé (house) / ìlẹ̀ (ground/land in some usage — verify); ọ̀rọ̀ (word) / ọrọ̀ (wealth); òwe (proverb) with low–mid pattern (ò low, we mid/unmarked). Teacher must confirm glosses.
4. Tone in grammar: pronouns, negation, aspect and question forms carry tone contrasts; àkàyé and àròkọ marking penalises tone errors that change meaning.

```
   OHÙN (TONE)
   High  á  (acute)      ẹ́ ọ́ ṣ underdot = different sound
   Mid   a  (unmarked)   e/o/s without dot = different sound
   Low   à  (grave)
   Spelling = sound + tone + underdot, all three
```

Orthography rules in outline: write standard forms as dictionary/textbook gives; join/separate words by standard convention (compounds, pronouns, negation, aspect markers); capitalise sentence starts/proper names; punctuate dialogue/questions. Dialect pronunciation does not change standard spelling in examinations.

Summary: Yoruba spelling encodes vowel quality, underdots and tone. Open syllables, nasal vowels, syllabic nasal and sound processes explain pronunciation. Tone/underdot accuracy is meaning accuracy.

Practice:
1. Mark high/mid/low tones in ten teacher-supplied words; explain unmarked vowels.
2. Distinguish e/ẹ, o/ọ, s/ṣ with checked word pairs.
3. Divide five Yoruba words into syllables; state syllable rule.
4. Correct orthography in a teacher paragraph with tone/underdot errors.
5. Explain why English spelling habits fail in Yoruba.

Answers (marking guide): tones/underdots exact per dictionary; syllables open/nasal; corrections justified; tonal-language explanation clear.'),
(7, 'Àṣà: Ìsọmọlórúkọ (naming ceremony)', '["7", "Àṣà: Ìsọmọlórúkọ (naming ceremony)", "Explain naming types, orúkọ àmútọ̀runwá, oríkì, ìnagijẹ", "Naming chart", "Chart"]'::jsonb, '- **Week 7 — Ìsọmọlórúkọ:** Timing, names by birth circumstance, family/religious/occupational names, oríkì/ìnagijẹ.', 'TOPIC: Names, birth circumstances, oríkì and ìnagijẹ

Meaning: Ìsọmọlórúkọ is the naming of a child, traditionally in the first days of life — widely taught as the seventh day for girls and ninth for boys, with eighth-day practice also reported; variation by family, faith and circumstance. State the approved àṣà text''s convention and teach local practice factually; do not print one day as universal. A Yoruba name is not a label only; it carries circumstance, family history, faith, occupation, hope and praise. Oríkì is praise poetry/name epithets; ìnagijẹ is a nickname/pet name. Verify terms, tones and customs in approved àṣà text.

Types of names:
1. Orúkọ àmútọ̀runwá (names brought from heaven/birth-circumstance names): Táíwò (first twin), Kẹ́hìndé (second twin), Ìdòwú (child after twins), Àlàbá (after Ìdòwú), Dàda (child with curly/dreadlocked hair in tradition), Òjó (boy born with cord around neck in tradition), Àìná (girl similarly in tradition), Ìgè (breech birth), Ọ̀kẹ́ (child born with caul, in tradition) and similar circumstance names. Every example, spelling, tone and circumstance must be verified — lists vary and errors offend.
2. Family/lineage names: names showing royal, chieftaincy, warrior, hunter, farmer, trader or priestly lineage; oríkì orílẹ̀ (lineage praise) preserves history.
3. Religious names: Muslim names (for example Mùsùlùmí family use of Arabic-origin names adapted to Yoruba phonology), Christian names, and traditional theophoric names incorporating Òrìṣà/Ifá/Ọ̀ṣun-type elements in outline. Teach respectfully; no learner is compelled to adopt or perform another faith''s naming rite.
4. Circumstantial/hope names: names marking gratitude, wealth, return, death in family, war/peace, or parental prayer. Àbíkú-related names and beliefs are sensitive; teach factually from textbook without mockery or fear.
5. Oríkì and ìnagijẹ: oríkì praises person/lineage with epithets and history; ìnagijẹ is affectionate nickname. Both preserve identity and social memory.

Ceremony and values:
1. Family gathering, prayers/blessings according to faith, presentation of names, gifts, food and rejoicing; items used symbolically in some traditional ceremonies (water, honey, salt, kola, bitter kola, pepper, oil in outline) carry wishes for life, sweetness, preservation and fruitfulness — teach meanings only as approved text gives, without requiring participation.
2. Values: gratitude for child, community welcome, identity, responsibility of parents/extended family, hope for character (ìwà ọmọlúàbí, Week 8).
3. Modern practice: hospital birth, registration/birth certificate, religious naming (Muslim ʿaqīqah, Christian dedication/baptism in outline), and traditional ceremony may combine. Legal birth registration protects citizenship and schooling rights.

```
   ÌSỌMỌLÓRÚKỌ
   Child welcomed -> names given (circumstance/family/faith/hope)
          |                    |
          v                    v
   oríkì (praise/history)   ìnagijẹ (affectionate nickname)
          -> identity + responsibility + gratitude
```

Summary: Yoruba naming encodes birth circumstance, lineage, faith and hope; oríkì preserves praise/history and ìnagijẹ affection. Ceremony welcomes the child into family/community; legal registration protects rights.

Practice:
1. Define ìsọmọlórúkọ, orúkọ àmútọ̀runwá, oríkì and ìnagijẹ.
2. Give four birth-circumstance names with verified circumstances.
3. Distinguish family, religious and hope names with examples.
4. State three values of naming ceremony.
5. Why is birth registration important beside ceremony?

Answers:
1. As Meaning, tones verified.
2. Checked examples only from textbook.
3. Examples classified with reasons.
4. Gratitude, identity, community welcome, responsibility. Any three.
5. Legal identity, citizenship, schooling/health access.'),
(8, 'Àṣà: Ìtọ́jú Ọmọ àti Ara; Ìwà Ọmọlúàbí', '["8", "Àṣà: Ìtọ́jú Ọmọ àti Ara; Ìwà Ọmọlúàbí", "Explain child/body care and good character", "Discussion; scenarios", "Chart"]'::jsonb, '- **Week 8 — Ìtọ́jú/Ọmọlúàbí:** Feeding, hygiene, immunisation outline, body care, character values.', 'TOPIC: Child care, body care and good character

Meaning: Ìtọ́jú ọmọ is care of the child; ìtọ́jú ara is care of the body. Ìwà ọmọlúàbí is the character of a well-bred, responsible person — the moral goal of Yoruba home training (ẹ̀kọ́ ilé). Àṣà examines customs as lived values: feeding, hygiene, respect, honesty, diligence and community responsibility. Health points are general education; follow qualified health guidance.

Ìtọ́jú ọmọ:
1. Feeding: breastfeeding and nutritious weaning foods as health workers advise; clean water, balanced local foods, regular meals. Traditional foods are valued, but harmful feeding practices must not be defended as culture.
2. Hygiene and health: bathing, clean clothes/bedding, handwashing, immunisation according to schedule, prompt clinic care for fever/illness, safe sleeping and protection from smoke/contaminated water.
3. Emotional/social care: carrying, talking, playing, storytelling (àlọ́), praise and correction without cruelty; extended family support; schooling for girls and boys alike.
4. Protection: no child labour that harms schooling/health, no abuse/neglect, safe discipline, protection from exploitation. Culture never justifies harming a child.

Ìtọ́jú ara:
1. Daily bathing, oral hygiene, clean clothes, hair/nail care, exercise, sleep and balanced diet.
2. Puberty hygiene for girls and boys taught factually and modestly under school policy; menstrual hygiene with dignity, no shame.
3. Appearance (oge ṣíṣe — adornment in outline): dress, hairstyles, beads, caps/gèlè and cosmetics as identity and occasion, balanced with modesty, cost and health. Skin-bleaching harm and unsafe products must be warned against.
4. Environment: clean compound, waste disposal, mosquito control, safe water storage — body care includes surroundings.

Ìwà ọmọlúàbí:
1. Respect (ìbọ̀wọ̀): greetings, listening, honouring elders without obeying harmful instructions.
2. Honesty (òtítọ́), diligence (ìsapá/iṣẹ́), patience (sùúrù), humility, hospitality, gratitude and keeping promises.
3. Community responsibility: helping neighbours, protecting public property, truthful speech, refusing theft/examination malpractice.
4. Proverb link: "Ìwà l''ẹwà" (character is beauty — verify) joins Weeks 2 and 8: adornment without character is empty.

Summary: Child/body care joins feeding, hygiene, immunisation, protection and dignified appearance. Ìwà ọmọlúàbí — respect, honesty, diligence, patience and responsibility — is the character goal of home training.

Practice:
1. State four child-care practices across feeding, hygiene, health and protection.
2. Give four body-care practices, including environment.
3. Define ìwà ọmọlúàbí with five qualities.
4. Distinguish adornment as identity from harmful appearance practices.
5. Scenario: a learner is offered examination answers by a friend. Respond as ọmọlúàbí.

Answers:
1. Any four, health-accurate.
2. Bathing, oral hygiene, sleep/exercise/diet, clean environment. Any four.
3. Well-bred responsible character; qualities listed.
4. Dress/hairstyle/occasion identity versus bleaching/unsafe products/shame.
5. Refuse, advise friend, prepare honestly, report if school policy requires.'),
(9, 'Lítíréṣọ̀: Òwe, Oríkì, Àlọ́ and written-literature analysis', '["9", "Lítíréṣọ̀: Òwe, Oríkì, Àlọ́ and written-literature analysis", "Analyse oral forms; apply appreciation to set texts", "Performance/analysis", "Prescribed texts"]'::jsonb, '- **Week 9 — Lítíréṣọ̀:** Òwe, oríkì, àlọ́ Ìjàpá outline; written prose/drama/poetry analysis method.', 'TOPIC: Oral forms and appreciation of set texts

Meaning: Lítíréṣọ̀ Yorùbá includes oral literature (lítíréṣọ̀ alóhùn — proverbs, praise poetry, folktales, songs, riddles, incantatory and festival poetry) and written literature (lítíréṣọ̀ kíkọ — prose, drama, poetry books). WAEC tests principles of literary appreciation, oral set texts and written set texts in outline. This week teaches forms and analysis method; prescribed books are read in class, not reproduced here.

Oral forms:
1. Òwe (proverb): short, wise saying using image to teach, warn, praise or settle argument. Analysis: literal image, figurative meaning, situation of use, effect. Example for verification: "Ìwà l''ẹwà" — character is beauty. Another commonly taught form must be checked in approved text before use; never invent a proverb and attribute it to tradition.
2. Oríkì (praise poetry): epithets praising person, lineage, town, deity or profession; oríkì orílẹ̀ preserves genealogy/history, oríkì ẹni praises individual qualities. Features: repetition, metaphor, hyperbole, name-calling, musical delivery. Ojúlówó Oríkì Ifá (named in flags) requires specialist respectful teaching from the set text.
3. Àlọ́ (folktale): narrative with human/animal characters, often Ìjàpá (tortoise) as trickster in Àkójọpọ̀ Àlọ́ Ìjàpá (named in flags). Structure: opening formula, problem, trickery, reversal, moral/song. Analysis: character, trick, consequence, moral, audience participation, language humour.
4. Other forms in outline: riddles (àlọ́ àpamọ̀/àròfọ̀ — verify textbook term), orin (songs), ẹ̀sà/egúngún poetry, ìjálá hunters'' poetry, rárà, ẹ̀kún ìyàwó bridal chant — teach only syllabus forms with verified terms/examples.

Written literature analysis:
1. Prose (ìtàn àròsọ): plot, character, setting, theme, narration, proverb/idiom use, symbolism.
2. Drama (eré oníṣe): dialogue, conflict, stage directions, songs, audience effect, satire/moral. Ẹ̀gún Aláré (named in flags) is studied from the set text for character, festival/masquerade context and theme exactly as written.
3. Poetry (ewì): speaker, imagery, repetition, tone, form, theme. Written ewì may borrow oral oríkì/òwe resources.
4. Appreciation vocabulary: ìtàn (story/plot), ẹ̀dá ìtàn (characters — verify term), àyíká (setting), kókó ọ̀rọ̀ (theme — verify), àwòrán èdè (imagery — verify), ìfọ̀rọ̀wérọ̀ (dialogue). All terms checked against textbook glossary.

```
   LÍTÍRÉṢỌ̀ ANALYSIS
   Form? (òwe/oríkì/àlọ́/prose/drama/ewì)
      -> Character/speaker -> Image/language
      -> Theme/moral -> Effect on audience/reader
   Evidence from text/performance, never invented summary
```

Summary: Òwe teaches by image, oríkì praises and preserves history, àlọ́ narrates trickery and moral. Written prose/drama/poetry analysis uses plot/character/setting/theme/technique with textual evidence.

Practice:
1. Analyse a verified proverb: image, meaning, use situation.
2. Distinguish oríkì orílẹ̀ from oríkì ẹni.
3. Outline àlọ́ structure and Ìjàpá''s trickster role.
4. State analysis points for prose, drama and ewì.
5. Why must set-text answers cite scenes/lines accurately rather than general moral claims?

Answers:
1. Checked proverb, three-part analysis.
2. Lineage praise/history versus individual praise.
3. Opening, problem, trick, reversal, moral/song; tortoise cunning and consequence.
4. Genre-appropriate points from notes.
5. WAEC rewards textual evidence and appreciation, not memorised generalities.'),
(10, 'Revision', '["10", "Revision", "Answer WAEC-style Èdè/Lítíréṣọ̀/Àṣà questions", "Timed practice", "Practice paper"]'::jsonb, '- **Week 10 — Revision:** Mixed WAEC-style practice with answers.', 'TOPIC: Revision of Weeks 1–9 and WAEC-style practice

Meaning: No new topic. Revision joins Èdè accuracy (àkàyé, ògbufọ̀, àròkọ, ìsọ̀rí ọ̀rọ̀, fònọ́lọ́jì), Àṣà knowledge (ìsọmọlórúkọ, ìtọ́jú, ọmọlúàbí) and Lítíréṣọ̀ appreciation (òwe, oríkì, àlọ́, set texts). Confirm WAEC paper structure and set texts for candidates'' year before mocks. Tone/underdot checking is part of every answer.

Rapid revision map:
1. Àkàyé: gist, detail, inference, vocabulary in context, own words.
2. Ògbufọ̀: meaning/idiom/register, aspect/negation/respect, orthography.
3. Àròkọ oníròyìn: ìfáàrà–àárín–ìparí, dialogue, apt òwe, editing.
4. Ọ̀rọ̀ orúkọ/arọ́pò: function, olùwà/àbọ̀, respect pronouns.
5. Ọ̀rọ̀ ìṣe/àpèjúwe/àsopọ̀/atọ́kùn: aspect, serial verbs, sentence structure.
6. Fònọ́lọ́jì: vowels/nasal, consonants, open syllables, tones/underdots.
7. Ìsọmọlórúkọ: àmútọ̀runwá, family/faith/hope names, oríkì/ìnagijẹ.
8. Ìtọ́jú/ọmọlúàbí: child/body care, protection, character.
9. Lítíréṣọ̀: òwe/oríkì/àlọ́ forms, prose/drama/ewì evidence.

Practice (objective class drill in English; WAEC Yoruba objective is in Yoruba — teacher must provide tone-marked Yoruba versions with Yoruba options before mock use, and audit every item):
1. Àkàyé tests chiefly: A. memorised summary B. comprehension C. handwriting D. translation only.
2. Ògbufọ̀ means: A. proverb B. translation C. naming D. praise poetry.
3. In àròkọ, ìfáàrà is: A. conclusion B. introduction C. title only D. dialogue.
4. Ọ̀rọ̀ orúkọ is: A. verb B. noun C. conjunction D. tone.
5. High tone is marked with: A. grave B. acute C. underdot only D. capital.
6. Táíwò/Kẹ́hìndé names relate to: A. twins B. occupation C. war D. illness only. (Verify tones.)
7. Ìwà ọmọlúàbí means: A. fine dress B. good character C. wealth D. nickname.
8. Ìjàpá in àlọ́ is commonly: A. king B. trickster tortoise C. hunter D. priest.

Practice (essay — choose two):
1. Write àròkọ oníròyìn on a memorable school/community event (length as directed).
2. Ṣàlàyé ìsọmọlórúkọ ní ilẹ̀ Yorùbá: types of names, oríkì, values. (Explain naming in Yorubaland.)
3. Analyse a verified òwe and an oríkì extract from class texts: image, meaning, effect.
4. Discuss ìtọ́jú ọmọ àti ìwà ọmọlúàbí as foundations of àṣà.
5. Translate a teacher-supplied passage both ways and explain two idiom/register decisions.

Answers (objective): 1-B, 2-B, 3-B, 4-B, 5-B, 6-A, 7-B, 8-B.
Essay marking guide: content/evidence, organisation, Yoruba accuracy (tone/underdot, sentence structure, vocabulary/proverb use) and relevance to question, weighted to school/WAEC scheme in force. Penalise invented proverbs/set-text events, dialect mockery, and àṣà stereotypes.

Summary: SS1 Yoruba Second Term builds comprehension, translation, narrative writing, grammar, phonology, naming/child-care culture and oral/written literature analysis — all in standard orthography with tones and underdots checked.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'ss1-general' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;

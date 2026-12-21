-- Teaching Compass content seed: 6 classes, 60 subject packages, 600 week rows, Second Term.
insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name) values
('primary3', 'Primary 3', 'Primary 4 Curriculum', 4, '2nd Term'),
('primary4', 'Primary 4', 'Primary 5 Curriculum', 5, '2nd Term'),
('primary5', 'Primary 5', 'Primary 6 Curriculum', 6, '2nd Term'),
('nursery2', 'Nursery 2', 'Primary 1 Curriculum', 1, '2nd Term'),
('primary1', 'Primary 1', 'Primary 2 Curriculum', 2, '2nd Term'),
('primary2', 'Primary 2', 'Primary 3 Curriculum', 3, '2nd Term')
on conflict (class_key) do update set display_name = excluded.display_name, curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'basic-digital-literacy', 'Basic Digital Literacy', 'digital-literacy', 11, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'The computer: hardware and software', '["1", "The computer: hardware and software", "Name computer parts; separate hardware from software", "Labelling real/picture computer; sorting cards", "Computer or picture chart, sorting cards"]', '- **Week 1 — The computer: hardware and software:** Computer meaning, main parts, hardware (touchable) and software (programs), uses of computers. Activities: Labelling real/picture computer; sorting cards. Resources: Computer or picture chart, sorting cards.', 'TOPIC: The computer: hardware and software

Meaning: A computer is an electronic machine that takes in information, processes it, stores it and gives out results. Digital literacy means using computers and digital devices wisely and safely.

Hardware — parts we can touch:
1. Monitor/screen: shows pictures and words.
2. Keyboard: types letters, numbers and symbols.
3. Mouse: moves pointer and selects items.
4. System unit/CPU box: contains the brain (processor) and storage.
5. Printer, speaker, headset are also hardware.

Software — programs we cannot touch:
1. Operating system: controls the computer (e.g. Windows).
2. Applications/apps: word processor, drawing app, browser, games.
3. Software tells hardware what to do.

Uses of computers:
1. Learning, typing documents, drawing, calculations.
2. Communication, banking, hospital and office work.
3. Handle computers gently; keep food and drink away.'),
(2, 'Input, output and storage devices', '["2", "Input, output and storage devices", "Classify devices as input, output or storage", "Device sorting game", "Device picture cards, real devices if available"]', '- **Week 2 — Input, output and storage devices:** Input devices, output devices, storage devices and examples. Activities: Device sorting game. Resources: Device picture cards, real devices if available.', 'TOPIC: Input, output and storage devices

Meaning: Devices help us put information into the computer, get results out, and keep information for later.

Input devices — put information in:
1. Keyboard, mouse, microphone, camera, scanner, touchscreen.

Output devices — bring results out:
1. Monitor/screen, printer, speaker, headset, projector.

Storage devices — keep information:
1. Hard drive/SSD inside the computer.
2. Flash drive (USB), memory card, CD/DVD.
3. Save work often so it is not lost.
4. Keep flash drives safe; scan unknown drives with adult help.'),
(3, 'Keyboard and mouse skills', '["3", "Keyboard and mouse skills", "Use mouse correctly; type with home-row awareness", "Mouse practice; typing games or paper keyboard", "Computers or paper keyboards"]', '- **Week 3 — Keyboard and mouse skills:** Mouse actions (point, click, double-click, drag), keyboard parts, typing posture. Activities: Mouse practice; typing games or paper keyboard. Resources: Computers or paper keyboards.', 'TOPIC: Keyboard and mouse skills

Meaning: The mouse and keyboard are our main tools for controlling the computer and typing.

Mouse skills:
1. Point: move pointer to an item.
2. Click: press left button once to select.
3. Double-click: press twice quickly to open.
4. Drag: hold button and move to carry an item.
5. Right-click opens a menu of choices.

Keyboard parts:
1. Letter keys, number keys, space bar, Enter key.
2. Shift key makes capital letters; Caps Lock locks capitals.
3. Backspace deletes backwards; Delete removes forwards.
4. Arrow keys move the cursor.

Good posture:
1. Sit straight, feet flat, screen at eye level.
2. Rest eyes by looking away from screen from time to time.
3. Wash hands before using shared computers.'),
(4, 'Files and folders: saving and finding work', '["4", "Files and folders: saving and finding work", "Create folders; save, name and reopen files", "Saving practice with class folder", "Computers or file/folder picture cards"]', '- **Week 4 — Files and folders: saving and finding work:** File, folder, naming, saving, opening, deleting carefully. Activities: Saving practice with class folder. Resources: Computers or file/folder picture cards.', 'TOPIC: Files and folders: saving and finding work

Meaning: A file is one piece of work saved on the computer. A folder keeps related files together, like a bag for books.

Files and folders:
1. A document, picture or song saved is a file.
2. Folders can contain files and other folders.
3. Give files clear names, e.g. ''Ade-Story'' not ''aaaa''.

Saving and opening:
1. Save with Ctrl+S or the Save button; choose the folder.
2. Open by double-clicking the file or using Open.
3. Save often while working.
4. Ask before deleting; deleted work may be lost.

Care:
1. Do not rename or delete other people''s files.
2. Keep your folder tidy like your school bag.'),
(5, 'Word processing: typing and formatting', '["5", "Word processing: typing and formatting", "Type, edit and format a short document", "Typing a short passage; formatting practice", "Computers with word processor or paper mock-up"]', '- **Week 5 — Word processing: typing and formatting:** Typing, selecting text, bold/italic/underline, font size/colour, alignment, printing awareness. Activities: Typing a short passage; formatting practice. Resources: Computers with word processor or paper mock-up.', 'TOPIC: Word processing: typing and formatting

Meaning: Word processing means using a computer program to type, edit and print documents like letters and stories.

Typing and editing:
1. Type sentences with spaces after full stops.
2. Use Backspace to correct mistakes.
3. Select text by dragging over it before formatting.

Formatting:
1. Bold makes text thick; italic slants it; underline draws a line below.
2. Change font size for headings and body text.
3. Align text left, centre or right; centre is good for titles.
4. Use colour carefully so text stays easy to read.

Finishing work:
1. Read through and correct spelling before printing.
2. Save the final copy with a clear name.
3. Print only when needed; save paper.'),
(6, 'Drawing and presenting with the computer', '["6", "Drawing and presenting with the computer", "Draw with digital tools; make a simple presentation slide", "Drawing app practice; one-slide presentation", "Computers with drawing/presentation app or paper design"]', '- **Week 6 — Drawing and presenting with the computer:** Drawing tools (pencil, brush, shapes, fill), presentation slides with title/text/picture. Activities: Drawing app practice; one-slide presentation. Resources: Computers with drawing/presentation app or paper design.', 'TOPIC: Drawing and presenting with the computer

Meaning: Computers help us draw pictures and present ideas to others clearly.

Drawing tools:
1. Pencil/brush for free drawing; shapes for circles, squares, lines.
2. Fill tool colours inside shapes.
3. Eraser removes mistakes; Undo reverses last action.
4. Choose colours that contrast well.

Presentation slides:
1. A slide has a title, short points and a picture.
2. Use few words on each slide; speak the rest.
3. Big letters are easier for the class to read.
4. Check slides before presenting.

Respecting work:
1. Do not copy others'' pictures and claim them as yours.
2. Ask permission before using someone''s photo.'),
(7, 'The internet and searching for information', '["7", "The internet and searching for information", "Explain internet/browser; search with keywords safely", "Guided searching with adult; keyword practice", "Internet device or browser picture cards"]', '- **Week 7 — The internet and searching for information:** Internet, browser, website, search engine, keywords, checking information. Activities: Guided searching with adult; keyword practice. Resources: Internet device or browser picture cards.', 'TOPIC: The internet and searching for information

Meaning: The internet connects computers all over the world so people can share information and communicate. A browser is the app we use to visit websites.

Key words:
1. Website: pages on the internet, e.g. a school or news site.
2. Browser: app for opening websites (e.g. Chrome, Edge, Firefox).
3. Search engine: helps us find websites by keywords.
4. Link: clickable words/picture that opens another page.

Searching well:
1. Use short keywords, e.g. ''Nigeria capital city'' not a full story.
2. Read more than one result; check if they agree.
3. Ask a teacher/parent if information looks strange.
4. Use the internet with adult guidance at school/home.

Safety:
1. Do not click strange pop-ups or download unknown files.
2. Tell an adult about worrying messages or pictures.'),
(8, 'Online safety, passwords and digital manners', '["8", "Online safety, passwords and digital manners", "Keep personal information private; make strong passwords; behave kindly online", "Password-strength sorting (practice examples only)", "Scenario cards"]', '- **Week 8 — Online safety, passwords and digital manners:** Personal information, passwords, strangers online, kindness, screen time balance. Activities: Password-strength sorting (practice examples only). Resources: Scenario cards.', 'TOPIC: Online safety, passwords and digital manners

Meaning: Being safe online means protecting ourselves and others while using the internet and digital devices.

Private information:
1. Keep private: full name with address, school name with location, phone number, passwords, family photos.
2. Share personal information only with parent/guardian permission.
3. Strangers online may not be who they claim; tell a trusted adult.

Passwords:
1. Strong passwords mix letters, numbers and symbols and are not your name or birth date.
2. Never share passwords with friends.
3. Use different passwords for important accounts with adult help.

Digital manners and balance:
1. Be kind in messages; do not bully or spread rumours.
2. Ask before posting photos of others.
3. Balance screen time with play, reading, sleep and family time.'),
(9, 'Coding basics: instructions and algorithms', '["9", "Coding basics: instructions and algorithms", "Give clear step-by-step instructions; spot and fix errors", "Unplugged coding: directing a partner; sequencing cards", "Sequencing cards, floor grid"]', '- **Week 9 — Coding basics: instructions and algorithms:** Algorithm, sequence, debugging, loops awareness, coding as instructions for computers. Activities: Unplugged coding: directing a partner; sequencing cards. Resources: Sequencing cards, floor grid.', 'TOPIC: Coding basics: instructions and algorithms

Meaning: Coding means writing instructions a computer can follow. An algorithm is a clear list of steps to finish a task.

Algorithms in daily life:
1. Brushing teeth: take brush, add paste, brush, rinse.
2. Making tea or pap follows steps in order.
3. Wrong order gives wrong results.

Giving instructions:
1. Instructions must be clear and in order: forward, turn left, forward.
2. A loop repeats steps, e.g. ''clap 4 times''.
3. Computers follow instructions exactly; they do not guess.

Debugging:
1. A bug is a mistake in instructions.
2. Debugging means finding and fixing the mistake.
3. Test, find error, fix, test again — programmers do this often.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term digital skills", "Practical stations; safety quiz game", "All term resources"]', '- **Week 10 — Revision and challenge:** Revision of Weeks 1–9. No new topic. Activities: Practical stations; safety quiz game. Resources: All term resources.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember computer parts, skills, safety and coding basics.

What we learned:
1. Hardware, software, input/output/storage devices.
2. Keyboard/mouse, files/folders, word processing, drawing/presenting.
3. Internet searching, online safety and passwords.
4. Algorithms, sequencing and debugging.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'basic-digital-literacy' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'basic-digital-literacy', 'Basic Digital Literacy', 'digital-literacy', 11, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Computer systems: types of computers and the operating system', '["1", "Computer systems: types of computers and the operating system", "Identify types of computers and explain the operating system''s job", "Identifying devices around school/home; exploring desktop/start menu", "Computers/tablets if available, device picture cards"]', '- **Week 1 — Computer systems: types of computers and the operating system:** A computer system is hardware (parts we can touch) and software (programs) working together. The operating system is the main software that controls the computer and lets other programs run. Coverage: Types of computers; The operating system. Activities: Identifying devices around school/home; exploring desktop/start menu. Resources: Computers/tablets if available, device picture cards.', 'TOPIC: Computer systems: types of computers and the operating system

Meaning: A computer system is hardware (parts we can touch) and software (programs) working together. The operating system is the main software that controls the computer and lets other programs run.

Types of computers:
1. Desktop computers stay in one place; laptops fold and run on batteries.
2. Tablets and smartphones are small computers with touch screens.
3. Servers are powerful computers that provide files/services to other computers over a network.
4. Embedded computers are inside other machines, e.g. washing machines, cars and ATMs.

The operating system:
1. Examples: Windows, macOS, Linux, Android and iOS.
2. It starts up the computer, manages files, memory and devices, and shows the desktop/home screen.
3. Icons, windows, menus and settings are part of its user interface.
4. Keep the operating system and apps updated for security and fixes.'),
(2, 'Files, storage and backup: organising digital work', '["2", "Files, storage and backup: organising digital work", "Organise files in folders; save, rename, copy and back up work", "Creating folder trees; saving/renaming/copying class files", "Computers, flash drives (school-managed)"]', '- **Week 2 — Files, storage and backup: organising digital work:** A file is a saved piece of work, such as a document, picture or song. A folder holds files and other folders so work is easy to find. Coverage: Files and folders; Storage and backup. Activities: Creating folder trees; saving/renaming/copying class files. Resources: Computers, flash drives (school-managed).', 'TOPIC: Files, storage and backup: organising digital work

Meaning: A file is a saved piece of work, such as a document, picture or song. A folder holds files and other folders so work is easy to find.

Files and folders:
1. File names should be clear, e.g. Adaeze-Science-Week3, not Document1.
2. File extensions show type:.docx document,.jpg picture,.mp3 sound,.pdf document for sharing.
3. Organise with folders by subject/term; search by name when a file is lost.
4. Copy, move, rename and delete carefully; check before deleting.

Storage and backup:
1. Storage places: internal drive, flash drive, memory card and cloud storage on the internet.
2. Units of storage: kilobyte (KB), megabyte (MB), gigabyte (GB), terabyte (TB); 1 GB is about 1,000 MB (1,024 MB in computer counting).
3. Backup means keeping an extra copy in another place in case a device is lost or spoils.
4. Save work often; eject flash drives safely before removing.'),
(3, 'Word processing: tables, headers and page layout', '["3", "Word processing: tables, headers and page layout", "Format documents with tables, headers/footers, page numbers and layout", "Making a class timetable in a table; adding header and page numbers", "Computers with word processor, sample documents"]', '- **Week 3 — Word processing: tables, headers and page layout:** Word processing is creating and formatting documents on a computer. Good layout makes a document clear and easy to read. Coverage: Formatting and layout; Tables, headers and footers. Activities: Making a class timetable in a table; adding header and page numbers. Resources: Computers with word processor, sample documents.', 'TOPIC: Word processing: tables, headers and page layout

Meaning: Word processing is creating and formatting documents on a computer. Good layout makes a document clear and easy to read.

Formatting and layout:
1. Headings, bold, italics, underline, font size/colour and alignment organise text.
2. Bullets and numbering list points neatly.
3. Margins, line spacing and page orientation (portrait/landscape) control page layout.
4. Check spelling, read through, and print-preview before printing.

Tables, headers and footers:
1. Tables organise information in rows and columns, e.g. timetables and scores.
2. Insert/delete rows and columns; merge cells for titles; shade heading rows.
3. Headers (top) and footers (bottom) repeat titles, dates and page numbers on every page.
4. Save documents with clear names in the correct folder.'),
(4, 'Spreadsheets: cells, simple formulas and charts', '["4", "Spreadsheets: cells, simple formulas and charts", "Enter data in cells and use SUM/AVERAGE formulas and charts", "Class scores spreadsheet; making a bar chart from data", "Computers with spreadsheet software"]', '- **Week 4 — Spreadsheets: cells, simple formulas and charts:** A spreadsheet is a program of rows and columns used for numbers, calculations and charts. Each box is a cell, named by column letter and row number, e.g. B3. Coverage: Cells and formulas; Charts from data. Activities: Class scores spreadsheet; making a bar chart from data. Resources: Computers with spreadsheet software.', 'TOPIC: Spreadsheets: cells, simple formulas and charts

Meaning: A spreadsheet is a program of rows and columns used for numbers, calculations and charts. Each box is a cell, named by column letter and row number, e.g. B3.

Cells and formulas:
1. Type labels in cells, numbers for calculation; format numbers as currency/percentages where needed.
2. Formulas begin with =, e.g. =SUM(B2:B6) adds cells, =AVERAGE(B2:B6) finds the mean.
3. MAX finds the highest value, MIN the lowest, COUNT counts numbers.
4. Changing a number updates formula answers automatically.

Charts from data:
1. Select data and insert a bar/column chart to compare values, or a pie chart to show parts of a whole.
2. Give charts a title and label axes so readers understand them.
3. Check data before charting; wrong data gives a wrong chart.
4. Spreadsheets help with scores, budgets, stock and survey results.'),
(5, 'Presentations and multimedia', '["5", "Presentations and multimedia", "Create a short presentation with text, images and sound/video", "Making 4–5 slide presentations on a class topic", "Computers, projector if available, image files"]', '- **Week 5 — Presentations and multimedia:** A presentation shows ideas on slides to an audience. Multimedia combines text, pictures, sound, video and animation. Coverage: Making slides; Presenting and media care. Activities: Making 4–5 slide presentations on a class topic. Resources: Computers, projector if available, image files.', 'TOPIC: Presentations and multimedia

Meaning: A presentation shows ideas on slides to an audience. Multimedia combines text, pictures, sound, video and animation.

Making slides:
1. One main idea per slide; use short phrases, not long paragraphs.
2. Use large readable fonts, contrasting colours and relevant pictures.
3. Use bullets, titles and slide numbers; check spelling.
4. Animations/transitions should help, not distract; too many make slides confusing.

Presenting and media care:
1. Face the audience, speak clearly, and explain slides rather than reading every word.
2. Use only pictures/music you have permission to use; credit sources.
3. Keep files backed up and test the presentation before the day.
4. Ask permission before recording/photographing people.'),
(6, 'The internet: browsers, searching and judging information; email', '["6", "The internet: browsers, searching and judging information; email", "Search the web, judge sources and use email safely", "Guided searches; comparing two sources; drafting emails", "Computers/internet if available, browser, sample web pages"]', '- **Week 6 — The internet: browsers, searching and judging information; email:** The internet is a worldwide network of connected computers. The World Wide Web is the websites and web pages we open through a browser, such as Chrome, Edge or Firefox. Coverage: Searching and judging information; Email. Activities: Guided searches; comparing two sources; drafting emails. Resources: Computers/internet if available, browser, sample web pages.', 'TOPIC: The internet: browsers, searching and judging information; email

Meaning: The internet is a worldwide network of connected computers. The World Wide Web is the websites and web pages we open through a browser, such as Chrome, Edge or Firefox.

Searching and judging information:
1. Use keywords, not full sentences; put phrases in quotation marks for exact matches.
2. Check who made a page, when, and whether other trusted sources agree.
3. Websites ending.gov or.edu (in Nigeria.gov.ng,.edu.ng) are often official/educational; anyone can publish a blog or video.
4. Never copy work and claim it as yours; write in your own words and name sources.

Email:
1. An email address has the form name@example.com; subject lines should be clear.
2. Write politely, check recipients/attachments before sending, and do not open suspicious attachments/links.
3. Spam is unwanted email; phishing tries to steal passwords/money — delete and tell an adult.
4. Only email people you know or for school work approved by adults.'),
(7, 'Online safety: privacy, digital footprint and cyberbullying', '["7", "Online safety: privacy, digital footprint and cyberbullying", "Protect personal information; respond to cyberbullying and unsafe contact", "Privacy-settings exploration (teacher-led); scenario responses", "Safety scenario cards, computers if available"]', '- **Week 7 — Online safety: privacy, digital footprint and cyberbullying:** Privacy is controlling who sees your personal information. Your digital footprint is everything you post, share or do online, which can remain for a long time. Coverage: Protecting yourself; Cyberbullying and unsafe contact. Activities: Privacy-settings exploration (teacher-led); scenario responses. Resources: Safety scenario cards, computers if available.', 'TOPIC: Online safety: privacy, digital footprint and cyberbullying

Meaning: Privacy is controlling who sees your personal information. Your digital footprint is everything you post, share or do online, which can remain for a long time.

Protecting yourself:
1. Never share full name, address, school, phone number, passwords or location with strangers online.
2. Use strong passwords (long phrases with numbers/symbols), different for important accounts; never share them.
3. Think before posting photos/messages: would it be safe if everyone saw it?
4. Log out on shared computers and keep devices locked.
5. Accept friend/follow requests or game invites only from people you know in real life; many apps/accounts are for age 13+ — check age rules and ask an adult first.
6. If anything online upsets or scares you, tell a trusted adult at once; never meet someone from online without a parent or trusted adult.

Cyberbullying and unsafe contact:
1. Cyberbullying is hurtful messages/posts online, especially when repeated; it is wrong and must be reported.
2. Do not reply in anger; save evidence, block/report, and tell a trusted adult.
3. If a stranger asks for photos, secrets or to meet, stop, block and tell an adult at once.
4. Be kind online; do not forward embarrassing pictures or rumours.'),
(8, 'Coding: loops, conditions and variables', '["8", "Coding: loops, conditions and variables", "Write programs using sequence, loops, conditions and variables", "Block coding (Scratch or similar) or unplugged algorithm games", "Computers with Scratch if available, coding cards"]', '- **Week 8 — Coding: loops, conditions and variables:** Coding is writing instructions (a program) for a computer. An algorithm is a step-by-step plan to solve a problem. Coverage: Coding building blocks; Debugging and projects. Activities: Block coding (Scratch or similar) or unplugged algorithm games. Resources: Computers with Scratch if available, coding cards.', 'TOPIC: Coding: loops, conditions and variables

Meaning: Coding is writing instructions (a program) for a computer. An algorithm is a step-by-step plan to solve a problem.

Coding building blocks:
1. Sequence: instructions run in order, one after another.
2. Loop: repeats instructions, e.g. repeat 4 times to draw a square.
3. Condition: if … then …, e.g. if touching the edge, turn around.
4. Variable: a named store for a value that can change, e.g. score = 0, then score increases by 1.

Debugging and projects:
1. Debugging is finding and fixing errors in a program.
2. Test small parts, read error clues, and change one thing at a time.
3. Projects: a quiz game with score variable, a drawing with loops, an animation with conditions.
4. Save versions of work and back up projects.'),
(9, 'Emerging technology: artificial intelligence and robots used responsibly', '["9", "Emerging technology: artificial intelligence and robots used responsibly", "Explain AI/robots simply and use them honestly and safely", "Discussing AI examples; robot sensor demonstrations/videos", "Videos/picture cards, simple robot toy if available"]', '- **Week 9 — Emerging technology: artificial intelligence and robots used responsibly:** Artificial intelligence (AI) is software that can learn patterns from data to do tasks such as recognising speech/pictures or answering questions. A robot is a machine that senses, decides and acts. Coverage: AI and robots; Using technology responsibly. Activities: Discussing AI examples; robot sensor demonstrations/videos. Resources: Videos/picture cards, simple robot toy if available.', 'TOPIC: Emerging technology: artificial intelligence and robots used responsibly

Meaning: Artificial intelligence (AI) is software that can learn patterns from data to do tasks such as recognising speech/pictures or answering questions. A robot is a machine that senses, decides and acts.

AI and robots:
1. Examples: voice assistants, translation apps, recommendation systems, chatbots.
2. Robots use sensors (eyes/ears), a controller (brain) and motors (muscles).
3. Robots help in factories, hospitals, farming and exploring dangerous places.
4. AI can make mistakes and can repeat unfair patterns in its data; always check important answers with an adult, a book or a trusted website.

Using technology responsibly:
1. Do not present AI-written work as your own; school work must show your learning.
2. Never give personal information, passwords or photos to chatbots/AI apps.
3. Ask adults before downloading apps or making accounts; check age rules.
4. Technology should help people; think about safety, kindness and the environment (e-waste).'),
(10, 'Revision and project challenge', '["10", "Revision and project challenge", "Show term learning in a digital project", "Project: document, spreadsheet/chart, presentation or coding task", "All term resources"]', '- **Week 10 — Revision and project challenge:** Revision helps us remember and use what we learned in Basic Digital Literacy this term. Coverage: What we learned. Activities: Project: document, spreadsheet/chart, presentation or coding task. Resources: All term resources.', 'TOPIC: Revision and project challenge

Meaning: Revision helps us remember and use what we learned in Basic Digital Literacy this term.

What we learned:
1. Computer systems, files/storage/backup and word processing.
2. Spreadsheets, presentations, internet/email and online safety.
3. Coding with loops/conditions/variables and responsible use of AI/robots.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'basic-digital-literacy' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'basic-digital-literacy', 'Basic Digital Literacy', 'digital-literacy', 11, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Computer systems: hardware, software, operating system and storage', '["1", "Computer systems: hardware, software, operating system and storage", "Distinguish hardware/software; explain OS and storage units simply", "Device labelling; file-size sorting", "Computers/tablets if available, charts"]', '- **Week 1 — Computer systems: hardware, software, operating system and storage:** Input/output/storage/processing; OS, applications; bit/byte/KB/MB/GB awareness. Activities: Device labelling; file-size sorting. Resources: Computers/tablets if available, charts.', 'TOPIC: Computer systems: hardware, software, operating system and storage

Meaning: A computer system is hardware (parts you can touch) and software (programs/instructions) working together.

Hardware and software:
1. Input devices send data in: keyboard, mouse, scanner, microphone, camera.
2. Output devices show results: monitor, printer, speakers, projector.
3. The CPU processes data; RAM holds work in use; storage (SSD/HDD/USB/cloud) keeps files.
4. System software (operating system such as Windows/Android) manages the device; application software does tasks (word processor, browser, games).

Storage:
1. A bit is the smallest unit (0 or 1); 8 bits make 1 byte.
2. Files have sizes: byte, kilobyte (KB), megabyte (MB), gigabyte (GB). 1 KB = 1,024 bytes (about 1,000); each step is about 1,000 times bigger.
3. Save work with clear names in the right folder; back up important work.
4. Cloud storage keeps files on remote servers reached through the internet; protect the account.'),
(2, 'Word processing: formatting, tables and documents', '["2", "Word processing: formatting, tables and documents", "Create a formatted document with headings, lists, tables and images", "Document production", "Computers/tablets, word processor"]', '- **Week 2 — Word processing: formatting, tables and documents:** Typing, editing, fonts, alignment, bullets/numbering, tables, insert image, print preview. Activities: Document production. Resources: Computers/tablets, word processor.', 'TOPIC: Word processing: formatting, tables and documents

Meaning: Word processing is creating, editing, formatting and printing text documents with a computer.

Formatting:
1. Use headings for titles, bold/italic/underline sparingly, and consistent font sizes.
2. Align left for body text; centre titles; justify only when it looks neat.
3. Bullets list unordered items; numbering shows order/steps.
4. Check spelling, then use print preview before printing to save paper.

Tables and images:
1. Tables organise information in rows and columns, e.g. a class timetable.
2. Insert images that belong in the document; resize without stretching.
3. Save early and often; name files clearly, e.g. ''Adaeze_Composition_Week2''.'),
(3, 'Spreadsheets: cells, formulas and charts', '["3", "Spreadsheets: cells, formulas and charts", "Enter data in cells; use SUM/AVERAGE; draw a bar chart", "Class data spreadsheet", "Computers/tablets, spreadsheet app"]', '- **Week 3 — Spreadsheets: cells, formulas and charts:** Rows, columns, cell addresses, formulas, charts. Activities: Class data spreadsheet. Resources: Computers/tablets, spreadsheet app.', 'TOPIC: Spreadsheets: cells, formulas and charts

Meaning: A spreadsheet is a program of rows and columns used to organise numbers, calculate and draw charts.

Cells and formulas:
1. A cell is where a row and column meet, named by address such as B3.
2. Formulas start with =, e.g. =SUM(B2:B6) adds cells B2 to B6.
3. =AVERAGE(B2:B6) finds the mean; =MAX and =MIN find highest/lowest.
4. Changing a number updates formula results automatically.

Charts:
1. Select data and insert a bar/column chart to compare values.
2. Give the chart a title and label axes.
3. A chart must match its data — check before presenting.'),
(4, 'Presentations: slides that communicate', '["4", "Presentations: slides that communicate", "Plan and create a short presentation with text, images and speaker notes", "Slide production; presenting", "Computers/tablets, presentation app"]', '- **Week 4 — Presentations: slides that communicate:** Slides, layouts, themes, images, transitions awareness, presenting. Activities: Slide production; presenting. Resources: Computers/tablets, presentation app.', 'TOPIC: Presentations: slides that communicate

Meaning: A presentation uses slides to support a talk; the speaker explains, the slides highlight key points.

Good slides:
1. One main idea per slide; few words, large readable text.
2. Use pictures/diagrams that explain, not decorate only.
3. Keep colours contrasting and consistent; avoid too many animations.

Presenting:
1. Face the audience, speak clearly and slowly, do not read every word.
2. Practise timing; be ready for questions.
3. Credit sources of images/information used.'),
(5, 'Internet research: searching, evaluating and citing sources', '["5", "Internet research: searching, evaluating and citing sources", "Search with keywords; judge reliability; cite sources; avoid plagiarism", "Supervised research task", "Internet access if available, library books"]', '- **Week 5 — Internet research: searching, evaluating and citing sources:** Search engines, keywords, websites, reliability checks, citations, plagiarism. Activities: Supervised research task. Resources: Internet access if available, library books.', 'TOPIC: Internet research: searching, evaluating and citing sources

Meaning: The internet is a worldwide network of connected computers. A search engine helps find information on the web.

Searching well:
1. Use keywords, not full questions: ''Nigeria independence 1960'' works better than a long sentence.
2. Try different keywords if results are poor; use trusted sites (government, school, encyclopaedia).
3. Check who wrote it, when, and whether other sources agree.

Using information honestly:
1. Plagiarism is copying others'' work as your own — it is wrong.
2. Summarise in your own words and cite the source (author/site and date accessed).
3. Not everything online is true; verify surprising claims.'),
(6, 'Digital communication: email, messaging and digital footprint', '["6", "Digital communication: email, messaging and digital footprint", "Write a polite email; explain digital footprint and respectful messaging", "Email drafting (school account/demo)", "Computers/tablets, demo mailbox"]', '- **Week 6 — Digital communication: email, messaging and digital footprint:** Email parts, subject lines, attachments, Cc awareness, footprint, etiquette. Activities: Email drafting (school account/demo). Resources: Computers/tablets, demo mailbox.', 'TOPIC: Digital communication: email, messaging and digital footprint

Meaning: Digital communication is sending messages and files through devices and networks, such as email and messaging apps.

Email:
1. Parts: recipient address, subject, greeting, body, closing, name. Cc sends a copy to other people who should also see the message.
2. Subject lines are short and clear: ''Homework — Primary 5 Mathematics''.
3. Attach files only when needed; check the recipient before sending.
4. Never open attachments/links from unknown senders.

Footprint and manners:
1. Your digital footprint is the trail you leave online; posts can be copied and kept.
2. Be polite; do not send messages in anger; no insulting or excluding others.
3. Think before you post: would you say it face to face, in front of a teacher?'),
(7, 'Online safety: privacy, passwords and cyberbullying', '["7", "Online safety: privacy, passwords and cyberbullying", "Protect personal information; create strong passwords; respond to cyberbullying", "Scenario sorting; password strength game (no real passwords)", "Scenario cards"]', '- **Week 7 — Online safety: privacy, passwords and cyberbullying:** Personal data, strong passwords, two-step verification awareness, privacy settings, reporting. Activities: Scenario sorting; password strength game (no real passwords). Resources: Scenario cards.', 'TOPIC: Online safety: privacy, passwords and cyberbullying

Meaning: Online safety means protecting yourself, your information and your devices while using the internet.

Privacy and passwords:
1. Never share full name, address, school, phone, photos or location with strangers online.
2. Strong passwords are long, mix letters/numbers/symbols, and are not shared — even with friends.
3. Use two-step verification where an adult sets it up; log out on shared devices.
4. With an adult, set privacy settings so only friends can see your profile and posts.
5. Ask a parent/teacher before downloading apps or joining platforms; obey age limits.

Cyberbullying:
1. Cyberbullying is repeated hurtful behaviour through devices/messages.
2. Do not reply in anger; block, report, save evidence and tell a trusted adult.
3. Support the person targeted; do not forward hurtful content.'),
(8, 'Coding: algorithms, loops, conditionals and debugging', '["8", "Coding: algorithms, loops, conditionals and debugging", "Write algorithms with sequence, loops and if-then; debug simple programs", "Unplugged coding; block coding if available", "Instruction cards, block-coding app if available"]', '- **Week 8 — Coding: algorithms, loops, conditionals and debugging:** Algorithm, sequence, loop/repeat, conditional, variable awareness, debugging. Activities: Unplugged coding; block coding if available. Resources: Instruction cards, block-coding app if available.', 'TOPIC: Coding: algorithms, loops, conditionals and debugging

Meaning: Coding is writing instructions a computer can follow. An algorithm is a step-by-step plan to solve a problem.

Building blocks:
1. Sequence: instructions in order, e.g. move, turn, move.
2. Loop/repeat: do steps many times, e.g. repeat 4: move, turn — draws a square.
3. Conditional: if-then choices, e.g. if touching wall, then turn.
4. A variable stores a value that can change, such as score.

Debugging:
1. A bug is an error in a program; debugging is finding and fixing it.
2. Test small parts, change one thing at a time, test again.
3. Clear instructions prevent most bugs — computers do exactly what we say.'),
(9, 'Emerging technology and responsible use, including AI awareness', '["9", "Emerging technology and responsible use, including AI awareness", "Describe helpful uses/limits of new technology and AI; use responsibly", "Discussion; fact-checking task", "Charts, supervised demo if available"]', '- **Week 9 — Emerging technology and responsible use, including AI awareness:** AI assistants, automation, verification, honesty, screen-time balance. Activities: Discussion; fact-checking task. Resources: Charts, supervised demo if available.', 'TOPIC: Emerging technology and responsible use, including AI awareness

Meaning: Artificial intelligence (AI) is software that can recognise patterns and generate answers, text or images from data it was trained on.

Uses and limits:
1. AI can help explain, draft and practise, but it can be wrong or make things up.
2. Always verify important answers with books, teachers or trusted sites.
3. Do not put personal/private information into AI tools.
4. Presenting AI work as your own without permission is dishonest; follow school rules.

Balanced use:
1. Technology should serve learning, family and rest — not replace sleep, play and reading.
2. Take screen breaks; sit well; keep devices away at bedtime as parents direct.'),
(10, 'Revision and digital project', '["10", "Revision and digital project", "Combine document, spreadsheet/presentation and safety skills in a project", "Project production and showcase", "All term tools"]', '- **Week 10 — Revision and digital project:** Revision of Weeks 1–9 through a project. No new topic. Activities: Project production and showcase. Resources: All term tools.', 'TOPIC: Revision and digital project

Meaning: A digital project combines skills to produce something useful, such as a class newsletter or data presentation.

Project checklist:
1. Plan: topic, audience, tools needed.
2. Produce: document/slides/chart with correct formatting.
3. Check: spelling, data accuracy, sources cited, no personal information.
4. Present and explain choices; save a backup copy.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'basic-digital-literacy' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'basic-science', 'Basic Science', 'basic-science', 4, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Living and non-living things: sorting with reasons', '["1", "Living and non-living things: sorting with reasons", "Sort things and say why", "Sorting game with real objects/picture cards", "Leaves, stone, bottle top, toy, picture cards"]', '- **Week 1 — Living and non-living things: sorting with reasons:** Pupils will be able to: Sort things and say why. Main activity: Sorting game with real objects/picture cards. Resources: Leaves, stone, bottle top, toy, picture cards.', 'TOPIC: Living and Non-Living Things

Meaning: Living things are things that have life. Non-living things are things that do not have life.

Examples of Living Things:
1. People
2. Hen
3. Goat
4. Fish
5. Mango tree
6. Grass

Examples of Non-Living Things:
1. Stone
2. Chair
3. Cup
4. Shoe
5. Bottle top
6. Sand

Things Living Things Do:
1. Living things grow.
2. Living things need food.
3. Living things need water.
4. Living things need air. They breathe.
5. Living things can make babies or new plants.
6. Plants make their own food. Plants need water, air and sunlight.

Things Non-Living Things Do Not Do:
1. Non-living things do not grow.
2. Non-living things do not eat.
3. Non-living things do not breathe.
4. Non-living things do not make babies.

Note: A dry leaf is non-living now. It came from a living tree. A car moves, but a car is non-living because it does not grow or eat.

Care:
1. Do not break plants for fun.
2. Give animals food and water.
3. Wash your hands after touching soil or animals.'),
(2, 'Energy: sources', '["2", "Energy: sources", "Name where energy comes from", "Sun/food/fuel picture match", "Picture cards, torch (teacher only)"]', '- **Week 2 — Energy: sources:** Pupils will be able to: Name where energy comes from. Main activity: Sun/food/fuel picture match. Resources: Picture cards, torch (teacher only).', 'TOPIC: Sources of Energy

Meaning: Energy is what makes things work, move, shine or feel hot. A source of energy is where energy comes from.

Sources of Energy:
1. The sun
2. Food
3. Fuel, like petrol, firewood and kerosene
4. Electricity
5. Batteries

Examples:
1. The sun dries wet clothes.
2. Yam and rice give us strength to run and play.
3. Petrol moves a motorcycle and a car.
4. Firewood and kerosene cook food.
5. A battery lights a torch.
6. A generator makes electricity.
7. A lantern lights the room at night.

Note: The sun, food and fuel are the main sources of energy. Electricity carries energy. A battery stores energy.

Safety:
1. Do not look straight at the sun.
2. Do not open batteries.
3. Do not put batteries in your mouth.'),
(3, 'Energy: uses and safety', '["3", "Energy: uses and safety", "Say uses; follow safety rules", "Safe/unsafe sorting", "Picture cards"]', '- **Week 3 — Energy: uses and safety:** Pupils will be able to: Say uses; follow safety rules. Main activity: Safe/unsafe sorting. Resources: Picture cards.', 'TOPIC: Uses of Energy and Safety Rules

Meaning: Energy helps us to do many things at home and in school. Fire and electricity are useful, but they can burn or shock us.

Uses of Energy:
1. Fire cooks our food.
2. Light helps us to see and read at night.
3. A fan keeps us cool.
4. Petrol helps cars and motorcycles to move.
5. Electricity helps the television and the fridge to work.

Safety Rules:
1. Do not touch a socket.
2. Do not touch electric wires.
3. Do not play with matches.
4. Do not play with fire or go too near the cooking fire.
5. Only adults handle fire and electricity.
6. Tell an adult if you see a bad wire or fire.

Importance of Safety Rules:
1. Safety rules keep us from burns.
2. Safety rules keep our home and school safe.'),
(4, 'Technology: meaning and products at home', '["4", "Technology: meaning and products at home", "Say technology helps us work; name home products", "Home corner show-and-tell", "Spoon, cup, broom, phone picture"]', '- **Week 4 — Technology: meaning and products at home:** Pupils will be able to: Say technology helps us work; name home products. Main activity: Home corner show-and-tell. Resources: Spoon, cup, broom, phone picture.', 'TOPIC: Meaning of Technology and Products at Home

Meaning: Technology is things people make to help us do work easily. A product is a thing people make.

Examples of Technology Products at Home:
1. Spoon
2. Cup
3. Broom
4. Bucket
5. Calabash
6. Mortar and pestle
7. Lamp
8. Phone

Uses of Products at Home:
1. A spoon helps us to eat.
2. A cup helps us to drink.
3. A broom helps us to sweep.
4. A bucket helps us to carry water.
5. A calabash helps us to drink water.
6. A mortar and pestle help us to pound yam.
7. A lamp helps us to see at night.
8. A phone helps us to talk to people far away.

Note: Technology is not only phones and computers. A spoon is technology too.

Safety:
1. A knife is sharp. Only adults use a knife.
2. Keep hot things away from small children.'),
(5, 'Technology products in school and community', '["5", "Technology products in school and community", "Name products and their jobs", "Picture hunt in class", "School objects, picture cards"]', '- **Week 5 — Technology products in school and community:** Pupils will be able to: Name products and their jobs. Main activity: Picture hunt in class. Resources: School objects, picture cards.', 'TOPIC: Technology Products in School and the Community

Meaning: Technology products are things people make to help us work. We use some products in school. We use some products in our community.

Examples of Products in School:
1. Book
2. Pencil
3. Ruler
4. Board
5. Bell
6. Chair and table

Uses of Products in School:
1. A book helps us to read.
2. A pencil helps us to write.
3. A ruler helps us to draw straight lines and measure.
4. A bell rings for lesson time.
5. A board helps the teacher to write for the class.

Examples of Products in the Community:
1. Car
2. Motorcycle
3. Keke
4. Wheelbarrow
5. Grinding machine
6. Sewing machine
7. Phone

Uses of Products in the Community:
1. A car, motorcycle and keke carry people.
2. A wheelbarrow carries loads.
3. A grinding machine grinds pepper and beans.
4. A sewing machine sews clothes.
5. A phone helps people to talk.

Note: A tailor is a person. A sewing machine is a product.

Safety:
1. Keep away from the moving parts of machines.
2. Keep away from hot engines.
3. Do not play on the road.'),
(6, 'Care and safe use of technology products', '["6", "Care and safe use of technology products", "Handle products with care", "Care demonstration and practice", "Scissors (teacher), ruler, book, tablet picture"]', '- **Week 6 — Care and safe use of technology products:** Pupils will be able to: Handle products with care. Main activity: Care demonstration and practice. Resources: Scissors (teacher), ruler, book, tablet picture.', 'TOPIC: Care and Safe Use of Technology Products

Meaning: Care means looking after our things well so that they last long. Safe use means using things in a way that does not hurt us or others.

Ways to Care for Products:
1. Touch books with clean hands.
2. Keep water away from phones and books.
3. Put pencils back in the box after use.
4. Pack things away after use.
5. Do not throw products on the floor.
6. Do not use products to fight.

Safe Use Rules:
1. A ruler is for measuring and drawing lines.
2. Scissors are for cutting paper.
3. Carry scissors closed, with the points down.
4. Pass scissors handles first.
5. Do not run with scissors.
6. Ask an adult before using sharp or electric things.

Importance of Care:
1. Products last long when we care for them.
2. Care saves money.
3. Care keeps us safe.'),
(7, 'Measuring length', '["7", "Measuring length", "Compare long/short; measure with hand spans/sticks", "Measure desk and book", "Sticks, rope, ribbon, hand spans"]', '- **Week 7 — Measuring length:** Pupils will be able to: Compare long/short; measure with hand spans/sticks. Main activity: Measure desk and book. Resources: Sticks, rope, ribbon, hand spans.', 'TOPIC: Measuring Length

Meaning: Length tells us how long something is. Measuring means finding the size of something.

Words We Use for Length:
1. Long
2. Short
3. Longer
4. Shorter

Things We Use to Measure Length:
1. Hand spans — from thumb tip to little-finger tip, hand spread
2. Sticks
3. Rope
4. Ribbon
5. Ruler

How to Measure:
1. Start at the end of the thing.
2. Place the sticks or hand spans one after another, end to end, with no gaps or overlaps.
3. Count carefully.
4. Say the number. Example: The desk is 6 hand spans long.
5. With a ruler, start at the 0 mark.

Examples:
1. A long rope is longer than a short ribbon.
2. A pencil is usually shorter than a ruler.
3. A book is about 2 sticks long.

Note: Use the same stick for fair measuring. Big hands and small hands give different numbers.

Safety:
1. Do not point sticks at people.
2. Do not fight with sticks.'),
(8, 'Measuring weight', '["8", "Measuring weight", "Compare heavy/light", "Balance with hands / simple beam", "Stones, bottle tops, books, hanger balance"]', '- **Week 8 — Measuring weight:** Pupils will be able to: Compare heavy/light. Main activity: Balance with hands / simple beam. Resources: Stones, bottle tops, books, hanger balance.', 'TOPIC: Measuring Weight

Meaning: Weight tells us how heavy something is. A balance is a thing we use to compare weight.

Words We Use for Weight:
1. Heavy
2. Light
3. Heavier
4. Lighter

Examples:
1. A stone is heavier than a leaf.
2. A book is usually heavier than a pencil.
3. A full bottle of water is heavier than an empty bottle.

How a Balance Works:
1. Put one thing on each side of the balance.
2. The heavy side goes down.
3. The light side goes up.

Note: Big does not always mean heavy. A big balloon is light. A small stone can be heavier than a big balloon.

Safety:
1. Use small, light stones.
2. Do not swing the balance.
3. Wash your hands after touching stones and bottle tops.'),
(9, 'Time devices and simple time units', '["9", "Time devices and simple time units", "Name clock/watch; morning/afternoon/night; days", "Daily routine sequencing", "Toy clock, routine picture cards"]', '- **Week 9 — Time devices and simple time units:** Pupils will be able to: Name clock/watch; morning/afternoon/night; days. Main activity: Daily routine sequencing. Resources: Toy clock, routine picture cards.', 'TOPIC: Time Devices and Simple Time Units

Meaning: Time tells us when things happen. A time device is a thing that tells us the time.

Examples of Time Devices:
1. Clock
2. Watch
3. Phone

Parts of the Day:
1. Morning — we wake up, brush our teeth and come to school. The cock crows in the morning.
2. Afternoon — the sun is hot. We eat lunch and play.
3. Evening — the sun goes down. We do homework and eat dinner.
4. Night — we see the moon and stars. We sleep.

Days of the Week:
1. Monday
2. Tuesday
3. Wednesday
4. Thursday
5. Friday
6. Saturday
7. Sunday

Examples:
1. We come to school in the morning.
2. We sleep at night.
3. Tuesday comes after Monday.

Note: There are seven days in one week.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show what they remember", "Games circuit", "All term cards/objects"]', '- **Week 10 — Revision and challenge:** Pupils will be able to: Show what they remember. Main activity: Games circuit. Resources: All term cards/objects.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision means learning again what we have learned before, so that we remember it well.

Things We Learned This Term:
1. Living things grow, eat, drink and breathe. Non-living things do not grow or eat.
2. Energy comes from the sun, food, fuel, electricity and batteries.
3. Energy helps us cook, see, keep cool and move.
4. Do not touch sockets, wires, matches or fire. Only adults handle them.
5. Technology is things people make to help us work.
6. Spoon, broom, cup, book, pencil, car and sewing machine are technology products.
7. Care for products: clean hands, keep dry, pack away, ask an adult.
8. Length tells how long a thing is. We measure with hand spans, sticks and rulers.
9. Weight tells how heavy a thing is. On a balance, the heavy side goes down.
10. A clock and a watch tell us time. The days of the week are Monday to Sunday.

Safety Rules to Remember:
1. Wash your hands after touching soil, stones or animals.
2. Do not look straight at the sun.
3. Do not run with scissors.
4. Do not play on the road.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'basic-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'basic-science', 'Basic Science', 'basic-science', 4, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'The sense organs and caring for them', '["1", "The sense organs and caring for them", "Name the five sense organs and their jobs; say how to care for them", "Sense matching game: organ to sense", "Picture cards, objects to touch/smell (safe items only)"]', '- **Week 1 — Sense organs:** five senses and organs; caring for eyes, ears, nose, tongue and skin. Activities: matching game, safe touch/smell objects. Resources: picture cards.', 'TOPIC: The Sense Organs and Caring for Them

Meaning: The sense organs are parts of our body that help us to know things around us. We have five sense organs.

The Five Sense Organs and Their Jobs:
1. The eyes — for seeing.
2. The ears — for hearing.
3. The nose — for smelling.
4. The tongue — for tasting.
5. The skin — for feeling (touch).

Examples:
1. We see the board and our books with our eyes.
2. We hear the school bell with our ears.
3. We smell food and flowers with our nose.
4. We taste sweet mango and sour lemon with our tongue.
5. We feel hot, cold, rough and smooth things with our skin.

Caring for Our Sense Organs:
1. Do not rub your eyes with dirty hands.
2. Do not look straight at the sun.
3. Do not put sticks, seeds or other things in your ears or nose.
4. Do not listen to very loud sound close to your ears.
5. Blow your nose gently into a clean handkerchief or tissue.
6. Brush your teeth and clean your tongue gently.
7. Wash your skin with soap and clean water every day.
8. Tell an adult if your eyes, ears, nose, tongue or skin hurt.

Note: Some people cannot see or hear well. We must be kind to them and help them.'),
(2, 'Plants: needs and growth', '["2", "Plants: needs and growth", "Say what plants need to grow; name parts of a plant", "Plant beans in cups; observe growth", "Bean seeds, cups, soil, water"]', '- **Week 2 — Plants:** needs (water, air, sunlight, soil); parts (root, stem, leaf, flower, fruit, seed); growth from seed. Activities: planting beans, observing and drawing growth. Resources: seeds, cups, soil, water.', 'TOPIC: Plants: Needs and Growth

Meaning: A plant is a living thing. Most plants grow in soil, but some plants grow in water. Plants need some things to grow well.

Things Plants Need to Grow:
1. Water
2. Air
3. Sunlight
4. Soil — holds the roots and gives the plant nutrients.

Parts of a Plant:
1. Root — holds the plant in the soil and takes in water.
2. Stem — holds the plant up and carries water to the leaves.
3. Leaf — makes food for the plant using sunlight, air and water.
4. Flower — helps the plant to make seeds.
5. Fruit — holds the seeds.
6. Seed — grows into a new plant.

How a Bean Seed Grows:
1. The seed takes in water and swells.
2. A small root grows down into the soil.
3. A shoot grows up to the light.
4. Leaves open and the plant grows taller.
5. Later, the plant makes flowers, fruits and new seeds.

Care of Plants:
1. Water plants when the soil is dry.
2. Do not pull up or break plants for fun.
3. Keep weeds away from young plants.
4. Wash your hands after touching soil.

Note: A plant kept in a dark place without light grows weak and yellow. Plants need sunlight.'),
(3, 'Animals: needs, young ones and habitats', '["3", "Animals: needs, young ones and habitats", "Say what animals need; match animals to young ones and homes", "Animal–young–home matching cards", "Picture cards"]', '- **Week 3 — Animals:** needs (food, water, air, shelter); young ones (hen–chick, goat–kid, dog–puppy, cow–calf, cat–kitten); habitats (land, water, trees, homes we make). Activities: matching cards. Resources: picture cards.', 'TOPIC: Animals: Needs, Young Ones and Habitats

Meaning: An animal is a living thing. Most animals can move from place to place. A habitat is the home of an animal, where it lives and finds food.

Things Animals Need:
1. Food
2. Water
3. Air
4. A safe home (shelter)

Animals and Their Young Ones:
1. Hen — chick
2. Goat — kid
3. Dog — puppy
4. Cow — calf
5. Cat — kitten
6. Duck — duckling
7. Sheep — lamb

Examples of Animal Habitats:
1. Fish live in water (river, pond, sea).
2. Birds make nests in trees.
3. Goats, cows and hens live in pens and coops we make for them.
4. Ants live in holes in the soil.
5. Frogs live near water and on wet land.
6. Monkeys live in trees in the forest.

Care of Animals:
1. Give farm animals food and clean water.
2. Do not beat or hurt animals.
3. Do not touch wild animals. Watch them from far away.
4. Wash your hands after touching animals.'),
(4, 'Materials around us and their properties', '["4", "Materials around us and their properties", "Name materials; sort by hard/soft, rough/smooth, bendy/stiff", "Sorting real objects by property", "Wood, plastic, metal spoon, cloth, rubber, stone"]', '- **Week 4 — Materials:** wood, plastic, metal, cloth, rubber, glass, paper; properties hard/soft, rough/smooth, bendy/stiff, waterproof/not. Activities: sorting real objects. Resources: safe classroom objects (no broken glass).', 'TOPIC: Materials and Their Properties

Meaning: A material is what a thing is made of. A property tells us what a material is like, for example hard, soft, rough or smooth.

Examples of Materials:
1. Wood — chair, table, door
2. Plastic — bucket, bottle, chair
3. Metal — spoon, pot, nail
4. Cloth — shirt, dress, towel
5. Rubber — tyre, eraser, slippers
6. Glass — window, bottle, mirror
7. Paper — book, exercise book, carton

Properties of Materials:
1. Hard — stone, metal spoon, wood.
2. Soft — cloth, sponge, cotton wool.
3. Rough — sandpaper, tree bark, stone.
4. Smooth — glass, plastic bottle, polished wood.
5. Bendy — rubber band, thin plastic ruler.
6. Stiff — wooden ruler, metal spoon.
7. Waterproof — plastic and rubber do not let water pass through easily.
8. Not waterproof — paper and cloth soak up water.

Uses of Materials:
1. We use glass for windows because we can see through it.
2. We use cloth for clothes because it is soft on our skin.
3. We use metal for pots because it is strong and does not burn easily.
4. We use rubber for tyres because it is bendy and grips the road.

Safety:
1. Broken glass is sharp. Do not touch it. Tell an adult.
2. Do not put rusty nails or sharp metal in your mouth.'),
(5, 'Floating and sinking: testing objects', '["5", "Floating and sinking: testing objects", "Test objects in water and record float/sink", "Basin testing and recording chart", "Basin of water, bottle top, stone, leaf, spoon, wood"]', '- **Week 5 — Floating and sinking:** test, observe, record; heavy/light alone does not decide (big wood floats, small stone sinks). Activities: basin testing with recording chart. Resources: basin, test objects, towels.', 'TOPIC: Floating and Sinking

Meaning: Floating means staying on top of water. Sinking means going down to the bottom of water.

Examples of Things That Float:
1. Wood
2. Leaf
3. Plastic bottle top
4. Empty plastic bottle with its cover on
5. Feather
6. Paper boat (for a short time, before it soaks)

Examples of Things That Sink:
1. Stone
2. Metal spoon
3. Nail
4. Coin
5. Sand

Note:
1. Big does not always mean sink. A big piece of wood floats.
2. Small does not always mean float. A small stone sinks.
3. We must test an object in water to know if it floats or sinks.
4. We record each object as ''float'' or ''sink'' on our chart.

Safety:
1. Test objects only in a basin or bucket with an adult near.
2. Never lean over deep water, a well or a river to test objects.
3. Dry your hands and the floor after testing, so nobody slips.'),
(6, 'Water: uses, cleanliness and safety', '["6", "Water: uses, cleanliness and safety", "Say uses of water; keep water clean; follow water safety rules", "Clean/dirty water picture sorting", "Picture cards, covered water container"]', '- **Week 6 — Water:** uses; clean water for drinking; keeping water clean (cover containers, clean cup); safety near wells/rivers/flood water. Activities: picture sorting. Resources: picture cards.', 'TOPIC: Water: Uses, Cleanliness and Safety

Meaning: Water is a liquid we need every day for life. Clean water is water that is safe to drink. Dirty water can make us sick.

Uses of Water:
1. Drinking
2. Cooking food
3. Bathing and washing clothes
4. Watering plants and giving animals drink
5. Cleaning our homes and school
6. Putting out small fires with water (adults only; not oil or electrical fires)

Keeping Water Clean:
1. Cover buckets and containers of drinking water.
2. Use a clean cup to take water. Do not dip dirty hands in drinking water.
3. Do not throw rubbish, oil or dirty water into wells, rivers or streams.
4. Wash hands with soap after using the toilet and before eating.
5. Drink water that adults say is clean and safe. If you are not sure, ask an adult.

Safety Near Water:
1. Never swim alone or without an adult watching.
2. Do not play near wells, rivers or deep water.
3. Do not walk or play in flood water or dirty gutter water.
4. Tell an adult at once if a small child is near water.

Note: Dirty water can carry germs that cause sickness like diarrhoea and cholera.'),
(7, 'Air: uses and keeping air clean', '["7", "Air: uses and keeping air clean", "Say uses of air; say how to keep air clean", "Feel air with hand fan/paper; bubble or balloon demo by teacher", "Paper fans, balloons (teacher only)"]', '- **Week 7 — Air:** air is all around us; uses (breathing, drying clothes, moving kites/balloons, filling tyres); keeping air clean (no burning rubbish near homes, plant trees). Activities: paper fans. Resources: paper, picture cards.', 'TOPIC: Air: Uses and Keeping Air Clean

Meaning: Air is all around us, but we cannot see it. We can feel air when wind blows or when we fan ourselves. All living things need air to breathe.

Uses of Air:
1. People and animals breathe air to live.
2. Plants use air to make food and grow.
3. Wind dries wet clothes.
4. Air fills balloons, footballs and bicycle tyres.
5. Wind moves kites and sails boats.
6. Air helps fire to burn.

Keeping Air Clean:
1. Do not burn rubbish near homes and classrooms. Smoke makes air dirty.
2. Plant trees. Trees help to clean the air.
3. Keep our school and homes clean so dust and bad smells are less.
4. Cover your mouth and nose with your elbow or a tissue when you cough or sneeze.

Note: Dirty air and smoke can make us cough and hurt our lungs. If smoke is too much, move away and tell an adult.

Safety:
1. Do not breathe in smoke from fire or generators.
2. Generators must stay outside, far from rooms, and only adults handle them.'),
(8, 'Soil types and their uses', '["8", "Soil types and their uses", "Name sandy, clay and loamy soil; say uses of soil", "Feel and compare soil samples (wash hands after)", "Soil samples in containers, water"]', '- **Week 8 — Soil:** sandy, clay and loamy soil; feel and water test; uses (farming, building, pottery). Activities: comparing samples, handwashing after. Resources: soil samples, water, containers.', 'TOPIC: Soil Types and Their Uses

Meaning: Soil is the top part of the ground where plants grow. There are different types of soil.

Types of Soil:
1. Sandy soil — feels rough and gritty. Water passes through it quickly. It is found near rivers and the sea.
2. Clay soil — feels smooth and sticky when wet. It holds water for a long time. It can be moulded into pots.
3. Loamy soil — a mixture of sand, clay and decayed plants and animals. It holds some water and is the best soil for farming.

Uses of Soil:
1. Farming — plants grow in soil. Loamy soil is best for crops like maize, yam and vegetables.
2. Building — clay soil is used to make blocks and bricks.
3. Pottery — clay soil is moulded and baked to make clay pots.
4. Homes for animals — ants, earthworms and some other small animals live in soil.

Care of Soil:
1. Plant grass and trees to stop rain from washing soil away.
2. Do not throw rubbish, plastic or oil on the soil.
3. Wash your hands with soap after touching soil.

Note: Rain washing soil away is called erosion. Plants help to stop erosion because their roots hold the soil.'),
(9, 'Light and heat energy in daily life; simple machines applied', '["9", "Light and heat energy in daily life; simple machines applied", "Say uses of light/heat; name simple machines and their jobs", "Machine picture hunt; safe light/heat sorting", "Picture cards, torch (teacher only), wheelbarrow/seesaw pictures"]', '- **Week 9 — Light, heat and simple machines:** sun/lamp/torch light; heat for cooking/drying; safety with fire/electricity; lever (seesaw, bottle opener), wheel (wheelbarrow, bicycle), pulley awareness (well rope over a wheel). Activities: picture hunt. Resources: picture cards, torch (teacher only).', 'TOPIC: Light and Heat Energy in Daily Life; Simple Machines

Meaning: Light helps us to see. Heat makes things hot or warm. A simple machine is a simple tool that helps us do work more easily.

Sources of Light:
1. The sun
2. Electric bulb
3. Torch
4. Lantern and candle (adults only)

Uses of Light and Heat:
1. Light helps us to see, read and work.
2. Sunlight dries wet clothes and food like pepper and fish.
3. Heat from fire or a cooker cooks our food.
4. Heat keeps us warm on cold days.

Simple Machines and Their Uses:
1. Lever — a bar that turns on a fixed point. Examples: seesaw, bottle opener, crowbar. A lever helps us lift or open things.
2. Wheel — a round thing that turns. Examples: wheelbarrow wheel, bicycle wheel, car tyre. Wheels help us carry loads and move easily.
3. Pulley — a wheel with a rope over it. Example: the rope and wheel used to lift a bucket of water from a well. A pulley helps us lift heavy things up.

Safety:
1. Do not look straight at the sun or shine a torch into anybody''s eyes.
2. Do not touch fire, hot pots, sockets or electric wires. Only adults handle them.
3. Keep away from moving wheels and machines. Do not put fingers in moving parts.
4. Tell an adult if you see a bad wire or fire.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show what they remember", "Games circuit", "All term cards/objects"]', '- **Week 10 — Revision:** Weeks 1–9, no new topic. Activities: games circuit, mixed questions. Resources: all term materials.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision means learning again what we have learned before, so that we remember it well.

Things We Learned This Term:
1. We have five sense organs: eyes for seeing, ears for hearing, nose for smelling, tongue for tasting, skin for feeling.
2. Plants need water, air, sunlight and soil. Parts of a plant are root, stem, leaf, flower, fruit and seed.
3. Animals need food, water, air and a safe home. A habitat is the home of an animal.
4. Materials like wood, plastic, metal, cloth and rubber have properties: hard, soft, rough, smooth, bendy, stiff.
5. Wood and leaves float. Stones and metal spoons sink. We test objects in water to know.
6. Water is for drinking, cooking, bathing and watering plants. Cover drinking water and keep it clean.
7. Air is all around us. We breathe air. Smoke makes air dirty; trees help to clean air.
8. Sandy, clay and loamy soil are types of soil. Loamy soil is best for farming.
9. Light helps us see; heat cooks food and dries clothes. Levers, wheels and pulleys are simple machines.

Safety Rules to Remember:
1. Do not put things in your ears or nose. Do not look straight at the sun.
2. Never swim alone. Do not play near wells or in flood water.
3. Do not touch fire, hot pots, sockets or wires. Only adults handle them.
4. Wash your hands with soap after touching soil or animals, and before eating.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'basic-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'basic-science', 'Basic Science', 'basic-science', 4, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Bones and muscles: movement and care', '["1", "Bones and muscles: movement and care", "Say what bones and muscles do; name ways to care for them", "Feel arm muscle tighten; skeleton picture talk", "Skeleton/body picture chart"]', '- **Week 1 — Bones and muscles:** skeleton gives shape and protection; muscles move bones; joints bend; care through food, exercise, rest and safety. Activities: feel muscles, picture talk. Resources: body chart.', 'TOPIC: Bones and Muscles — Movement and Care

Meaning: Bones are the hard parts inside our body. All our bones together are called the skeleton. Muscles are the soft, strong parts that pull our bones so we can move.

Jobs of Bones:
1. Bones give our body its shape.
2. Bones support our body so we can stand.
3. Bones protect soft parts inside us. The skull protects the brain. The ribs protect the heart and lungs.
4. Bones work with muscles to help us move.

Jobs of Muscles:
1. Muscles pull bones to make movement.
2. Muscles help us walk, run, jump, write and smile.
3. The heart is a special muscle. It pumps blood around the body.

Examples:
1. When we bend our arm, muscles in the arm pull and become tight.
2. Joints are places where bones meet and bend, like the elbow and knee.
3. We can feel our ribs and skull, Pressing ribs hard can hurt.

Care of Bones and Muscles:
1. Eat good food, like milk, eggs, fish, beans and vegetables.
2. Play and exercise every day to keep muscles strong.
3. Rest and sleep well.
4. Sit and stand with a straight back.
5. Play safely. Tell an adult if a bone or muscle hurts after a fall.'),
(2, 'Parts of a plant and their functions; food from plants', '["2", "Parts of a plant and their functions; food from plants", "Say the job of root, stem, leaf, flower, fruit and seed; name foods from plants", "Observe a real plant; sort plant foods", "Real plant, food picture cards"]', '- **Week 2 — Plant parts and functions:** root, stem, leaf, flower, fruit, seed jobs; foods we get from plants. Activities: observe plant, sort foods. Resources: real plant, picture cards.', 'TOPIC: Functions of Plant Parts; Food from Plants

Meaning: Each part of a plant has a job. The jobs of the parts help the plant live, grow and make new plants. Many of our foods come from plants.

Functions of Plant Parts:
1. Root — holds the plant in the soil and takes in water and nutrients.
2. Stem — holds the plant up, carries water to the leaves and carries food from the leaves to other parts.
3. Leaf — makes food for the plant using sunlight, air and water.
4. Flower — helps the plant make seeds.
5. Fruit — holds and protects the seeds.
6. Seed — grows into a new plant.

Examples of Food from Plants:
1. Yam and cocoyam are tubers (underground stems); cassava is a root we eat.
2. Maize, rice and beans — seeds we eat.
3. Mango, orange, banana and pawpaw — fruits we eat.
4. Ugu (fluted pumpkin leaves), bitter leaf and cabbage — leaves we eat.
5. Tomato, pepper and okra — fruits we use in soup and stew.

Importance of Plants:
1. Plants give us food.
2. Plants give shade and clean the air.
3. Plants give wood, medicine and materials for baskets and mats.
4. Plants hold the soil and stop it washing away.

Care of Plants:
1. Water plants when the soil is dry.
2. Do not break branches or pull up plants for fun.
3. Keep weeds away from young plants.
4. Wash your hands after touching soil.
5. Use picture cards for sorting foods. Do not taste raw cassava or raw leaves — raw cassava can be poisonous.'),
(3, 'Groups of animals', '["3", "Groups of animals", "Sort animals into mammals, birds, fish, reptiles and insects; say one feature of each group", "Animal sorting game", "Animal picture cards"]', '- **Week 3 — Animal groups:** mammals, birds, fish, reptiles, insects and their features. Activities: sorting game. Resources: animal cards.', 'TOPIC: Groups of Animals

Meaning: Animals can be put into groups. Animals in one group have some features that are the same.

Groups of Animals and Their Features:
1. Mammals — have hair or fur. Mothers feed their young ones with milk. Examples: goat, cow, dog, cat, human being.
2. Birds — have feathers and wings. They lay eggs. Most birds can fly. Examples: hen, duck, eagle, pigeon.
3. Fish — live in water. They have fins and breathe with gills. Most fish have scales. Examples: tilapia, catfish, sardine.
4. Reptiles — have dry, scaly skin. They lay eggs on land. Examples: lizard, snake, tortoise, crocodile.
5. Insects — have six legs. Many have wings. Examples: ant, butterfly, bee, grasshopper, mosquito.

Examples:
1. A bat can fly, but it is a mammal because it has fur and feeds its young with milk.
2. A hen is a bird, even though it does not fly far.
3. A frog is not a fish. It is an amphibian — it lives both in water and on wet land.

Care and Safety:
1. Give farm animals food, clean water and a safe home.
2. Do not touch wild animals, snakes or strange insects. Watch from far away.
3. Wash your hands after touching animals.
4. Tell an adult about bees, snakes or dangerous animals near the school or home.'),
(4, 'Changes in materials: heating, cooling and dissolving', '["4", "Changes in materials: heating, cooling and dissolving", "Say what heating, cooling and dissolving do to materials", "Observe ice melting; dissolve salt/sugar in water (adult-supervised)", "Ice, cups, water, salt, sugar, spoon"]', '- **Week 4 — Changes in materials:** heating (ice melts, water boils — adult only), cooling (water freezes), dissolving (salt/sugar in water). Activities: observe melting and dissolving. Resources: ice, cups, water, salt, sugar.', 'TOPIC: Heating, Cooling and Dissolving

Meaning: Materials can change. Heating, cooling and dissolving are ways materials change.

What Heating Does:
1. Heat can melt solid things. Ice melts and becomes water.
2. Heat cooks food, like rice, yam and eggs.
3. Very hot water can turn to steam. Steam is invisible water vapour; the white cloud we see is tiny water drops.
4. Only adults handle fire, hot water and cookers.

What Cooling Does:
1. Cold can freeze water. Water in a freezer becomes ice.
2. Cooling keeps food fresh for longer in a fridge or freezer.
3. Ice feels cold and hard. It melts when it becomes warm again.

What Dissolving Does:
1. Dissolving is when a solid mixes into water and seems to disappear.
2. Salt dissolves in water.
3. Sugar dissolves in water or tea.
4. Sand does not dissolve in water. It settles at the bottom.
5. Stirring helps salt and sugar dissolve faster.

Safety:
1. Do not touch hot pots, steam or fire. Tell an adult.
2. Do not taste unknown powders or liquids.
3. Wash your hands after handling materials.'),
(5, 'Push and pull forces; magnets awareness', '["5", "Push and pull forces; magnets awareness", "Say push/pull move things; say magnets attract some metals", "Push/pull games; magnet testing (teacher-supervised)", "Ball, toy car, magnet, metal/non-metal objects"]', '- **Week 5 — Push, pull and magnets:** forces move, stop and change direction; magnets attract iron/steel objects. Activities: push/pull games, magnet testing. Resources: ball, magnet, test objects.', 'TOPIC: Push and Pull; Magnets Awareness

Meaning: A force is a push or a pull. Pushes and pulls can move things, stop things or change the way things move. A magnet is an object that can pull some metals towards itself.

Examples of Push:
1. Pushing a door open.
2. Kicking a football.
3. Pushing a wheelbarrow.
4. Pushing a toy car along the floor.

Examples of Pull:
1. Pulling a door shut.
2. Pulling a bucket of water from a well with a rope.
3. Pulling a bag along the ground.
4. Pulling a drawer open.

What Pushes and Pulls Can Do:
1. Start movement — a still ball moves when we kick it.
2. Stop movement — we catch a rolling ball to stop it.
3. Change direction — we hit a ball to send it another way.
4. Change shape — we squeeze soft clay or foam.

Magnets:
1. A magnet attracts (pulls) iron and steel objects, like nails, pins and bottle tops made of steel.
2. A magnet does not attract wood, plastic, cloth or paper. It also does not attract aluminium, copper or brass — not all metals are attracted.
3. Magnets are used in fridge doors, compasses and some toys and tools.

Safety:
1. Push and pull gently. Do not push other children.
2. Keep magnets away from phones, watches and small children who may put them in the mouth.
3. Tell an adult if a magnet is swallowed. It is dangerous. Strong magnets can pinch fingers.'),
(6, 'The water cycle (simple)', '["6", "The water cycle (simple)", "Name evaporation, condensation and rain in the water cycle", "Picture sequencing of the water cycle", "Water-cycle picture chart"]', '- **Week 6 — Water cycle:** sun heats water, evaporation, clouds, condensation, rain, collection. Activities: picture sequencing. Resources: chart.', 'TOPIC: The Water Cycle

Meaning: The water cycle is the way water moves again and again between the earth and the sky. The sun gives the heat that makes the cycle work.

Stages of the Water Cycle:
1. Evaporation — the sun heats water in rivers, lakes, seas and wet soil. The water rises into the air as vapour we cannot see.
2. Condensation — high in the sky, the vapour cools and changes into tiny drops. The drops form clouds.
3. Rain (precipitation) — when the drops become heavy, they fall as rain.
4. Collection — rain water collects in rivers, lakes, wells and the soil. Then the cycle starts again.

Examples:
1. Wet clothes dry in the sun because water evaporates from them.
2. Drops form on the outside of a cold bottle because vapour in the air condenses on it.
3. Rain fills our buckets, wells and rivers.

Importance of the Water Cycle:
1. It brings rain for farms and plants.
2. It fills rivers and wells with water we use.
3. It moves water all around the earth.

Care:
1. Keep water containers covered so the water stays clean.
2. Do not waste water. Turn off taps after use.
3. Do not throw rubbish into rivers, streams or wells.'),
(7, 'Weather and seasons in Nigeria', '["7", "Weather and seasons in Nigeria", "Name weather types and the rainy/dry seasons; say how weather affects us", "Weather observation and recording", "Weather chart, picture cards"]', '- **Week 7 — Weather and seasons:** sunny, rainy, cloudy, windy; rainy season and dry season (harmattan); effects on farming, clothes and health. Activities: weather recording. Resources: weather chart.', 'TOPIC: Weather and Seasons in Nigeria

Meaning: Weather is what the air outside is like each day — sunny, rainy, cloudy or windy. A season is a part of the year with a usual kind of weather. Nigeria has two main seasons: the rainy season and the dry season.

Types of Weather:
1. Sunny — the sun shines brightly and it is hot.
2. Rainy — rain falls from clouds.
3. Cloudy — clouds cover the sky.
4. Windy — air moves strongly and trees sway.
5. Stormy — heavy rain with thunder and lightning.

The Two Seasons:
1. Rainy season — rain falls often. Plants grow well. Rivers and wells fill with water.
2. Dry season — rain is little or none. The sun is hot and the ground is dry.
3. Harmattan is part of the dry season. Dry, dusty wind blows, mornings can be cold, and lips and skin become dry.

How Weather Affects Us:
1. Farmers plant many crops when the rains begin.
2. We wear light clothes on hot days and cover up in cold harmattan mornings.
3. Heavy rain can flood roads and homes.
4. Dusty harmattan air can make us cough.

Safety:
1. During thunder and lightning, stay indoors. Do not stand under a tall tree.
2. Do not play in flood water or dirty gutter water.
3. Drink clean water on hot days and rest in the shade.
4. Cover your nose and mouth in dusty wind if you can.'),
(8, 'Soil erosion and conservation', '["8", "Soil erosion and conservation", "Say what erosion is; name ways to stop soil washing away", "Compare covered and bare soil after pouring water", "Soil trays, water, grass/leaf cover"]', '- **Week 8 — Erosion and conservation:** rain/wind wash soil away; trees, grass, cover crops and drainage reduce erosion. Activities: soil-tray test. Resources: trays, soil, water.', 'TOPIC: Soil Erosion and Conservation

Meaning: Soil erosion is when rain water or wind washes or blows away the top soil. Conservation means protecting the soil so it stays good for plants.

Causes of Erosion:
1. Heavy rain washing bare soil away.
2. Cutting down trees and grass that hold the soil.
3. Water running fast down a slope.
4. Digging and leaving soil loose and uncovered.

Harm Done by Erosion:
1. Good top soil for farming is lost.
2. Crops grow poorly.
3. Gullies (deep channels) form in the ground.
4. Dirty soil enters rivers and wells.

Ways to Stop Erosion:
1. Plant trees and grass. Roots hold the soil.
2. Cover bare soil with grass or leaves.
3. Make small ridges and channels so water flows slowly and safely.
4. Do not cut down trees without planting new ones.
5. Keep drainage channels clear so water does not destroy roads and homes.

Care:
1. Do not throw rubbish, plastic or oil on the soil.
2. Wash your hands with soap after touching soil.
3. Tell an adult about deep gullies or dangerous washed-away places. Check soil for glass or sharp objects before touching it.'),
(9, 'Sound energy; simple machines — inclined plane, wedge and screw', '["9", "Sound energy; simple machines — inclined plane, wedge and screw", "Say how sound is made; name inclined plane, wedge and screw and their uses", "Sound-making with objects; machine picture hunt", "Shaker, drum, picture cards, ramp/board"]', '- **Week 9 — Sound and simple machines:** vibration makes sound; inclined plane (ramp), wedge (axe, knife — adult tools), screw (bottle cover, screw). Activities: sound making, picture hunt. Resources: shaker, drum, cards, ramp.', 'TOPIC: Sound; Inclined Plane, Wedge and Screw

Meaning: Sound is made when something vibrates (shakes very fast). A simple machine is a simple tool that helps us do work more easily.

How Sound Is Made:
1. A drum skin vibrates when we beat it, and we hear sound.
2. A shaker (shekere, a gourd shaker) makes sound when seeds inside hit the sides.
3. Our voice comes from vibrations in our throat.
4. Sound travels through air to our ears.

Uses of Sound:
1. Talking and listening.
2. Music and singing.
3. Warning sounds, like a bell, horn or whistle.
4. Hearing danger and moving to safety.

Simple Machines:
1. Inclined plane — a sloping surface, like a ramp. It helps us move heavy loads up or down easily. Examples: ramp for a wheelbarrow, slide.
2. Wedge — a tool with a sharp edge that cuts or splits. Examples: axe, knife, cutlass. These are adult tools.
3. Screw — a tool that twists into wood or holds things together. Examples: screw, bottle cover, jar lid.

Safety:
1. Do not listen to very loud sound close to your ears.
2. Do not touch axes, knives or cutlasses. They are for adults only and are shown in pictures only in class.
3. Use ramps carefully. Do not run on slippery slopes.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show what they remember", "Games circuit", "All term cards/objects"]', '- **Week 10 — Revision:** Weeks 1–9, no new topic. Activities: games circuit, mixed questions. Resources: all term materials.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision helps us remember and use what we learnt this term.

Things to Remember:
1. Bones give shape and protection; muscles pull bones so we can move.
2. Each plant part has a job; many foods come from plants.
3. Animals belong to groups: mammals, birds, fish, reptiles and insects.
4. Heating melts and cooks; cooling freezes; salt and sugar dissolve in water.
5. Push and pull are forces; magnets attract iron and steel.
6. The water cycle is evaporation, condensation, rain and collection.
7. Nigeria has a rainy season and a dry season, with harmattan in the dry season.
8. Erosion washes soil away; trees and grass help stop it.
9. Sound comes from vibration; ramp, wedge and screw are simple machines.

Care and Safety:
1. Eat good food, exercise, rest and play safely.
2. Keep water clean and do not waste it.
3. Stay away from fire, sharp tools, deep water and dangerous animals. Tell an adult.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'basic-science' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'basic-science-technology', 'Basic Science and Technology', 'basic-science', 4, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Classification of living things', '["1", "Classification of living things", "Group plants and animals by shared features", "Sorting picture cards into groups", "Picture cards of plants/animals"]', '- **Week 1 — Classification of living things:** Living/non-living revised; grouping animals (with backbone/without; mammals, birds, fish, reptiles, insects) and plants (flowering/non-flowering). Activities: Sorting picture cards into groups. Resources: Picture cards of plants/animals.', 'TOPIC: Classification of living things

Meaning: Classification means putting living things into groups by features they share. It helps us study them easily.

Animals with backbone (vertebrates):
1. Mammals: goat, cow, dog, human — hair/fur, feed young with milk.
2. Birds: hen, duck, pigeon — feathers, beak, lay eggs.
3. Fish: tilapia, catfish — live in water, breathe with gills, have fins.
4. Reptiles: lizard, snake, tortoise — dry scaly skin, mostly lay eggs.
5. Amphibians: frog, toad — young live in water; adults live on land and in water.

Animals without backbone (invertebrates):
1. Insects: ant, bee, butterfly, grasshopper — six legs, three body parts.
2. Spiders have eight legs; they are not insects.
3. Snails have soft bodies and shells; earthworms have long soft bodies.

Plants:
1. Flowering plants make flowers and seeds: mango, maize, hibiscus.
2. Non-flowering plants make no flowers: ferns, mosses.
3. We group by what we can observe: leaves, flowers, seeds, legs, feathers.'),
(2, 'The human body: food journey and breathing', '["2", "The human body: food journey and breathing", "Name main parts for eating/breathing and their jobs", "Body-chart labelling; breathing observation", "Body chart, mirror"]', '- **Week 2 — The human body: food journey and breathing:** Digestive parts (mouth, gullet, stomach, intestines) and breathing parts (nose, windpipe, lungs); care of the body. Activities: Body-chart labelling; breathing observation. Resources: Body chart, mirror.', 'TOPIC: The human body: food journey and breathing

Meaning: Our body is made of parts that work together. Food gives us energy; breathing takes in air our body needs.

Journey of food:
1. Mouth: teeth chew food; saliva wets it.
2. Gullet: carries food to the stomach.
3. Stomach: mixes and breaks food down.
4. Intestines: take useful parts into the body; waste leaves the body.

Breathing:
1. Air enters through the nose; hairs and mucus trap dust.
2. Air passes down the windpipe into the lungs.
3. We breathe in air rich in oxygen and breathe out air with more carbon dioxide.
4. Exercise makes us breathe faster because muscles need more air.

Care:
1. Chew food well; do not talk with food in the mouth.
2. Eat balanced food and drink clean water.
3. Avoid smoke and dusty air; cover nose in dust.
4. Tell an adult if breathing or stomach pain troubles you.'),
(3, 'Matter: solids, liquids and gases', '["3", "Matter: solids, liquids and gases", "State properties of solids/liquids/gases; observe changes", "Testing materials; ice melting observation", "Ice, water, balloon, stones, cups"]', '- **Week 3 — Matter: solids, liquids and gases:** Three states of matter, their properties, and changes by heating/cooling (melting, freezing, evaporation, condensation). Activities: Testing materials; ice melting observation. Resources: Ice, water, balloon, stones, cups.', 'TOPIC: Matter: solids, liquids and gases

Meaning: Matter is anything that has mass and takes up space. Matter can be solid, liquid or gas.

Properties:
1. Solid: keeps its shape — stone, wood, ice.
2. Liquid: flows and takes the shape of its container — water, oil, milk.
3. Gas: spreads to fill space — air, steam, cooking gas.

Changes of state:
1. Melting: ice (solid) becomes water (liquid) when heated.
2. Freezing: water becomes ice when made very cold.
3. Evaporation: water becomes vapour (gas) when heated, e.g. wet clothes drying.
4. Condensation: vapour becomes water drops on a cold surface, e.g. drops on a cold bottle.

Examples at home:
1. Candle wax melts near flame and hardens when cool.
2. Water boils and steam rises from the pot.
3. Keep away from hot pots and steam; they can burn.'),
(4, 'Forces: pushes, pulls, friction and magnets', '["4", "Forces: pushes, pulls, friction and magnets", "Explain push/pull; friction; magnetic attraction", "Push/pull games; magnet testing", "Magnets, paper clips, wood, cloth"]', '- **Week 4 — Forces: pushes, pulls, friction and magnets:** Force as push/pull; friction slows movement; magnets attract iron/steel; uses and safety. Activities: Push/pull games; magnet testing. Resources: Magnets, paper clips, wood, cloth.', 'TOPIC: Forces: pushes, pulls, friction and magnets

Meaning: A force is a push or a pull. Forces can start, stop, speed up, slow down or change the direction of movement.

Pushes and pulls:
1. Push: pushing a wheelbarrow, kicking a football.
2. Pull: pulling a rope, opening a drawer.
3. Heavier loads need bigger force.

Friction:
1. Friction is a force that slows things rubbing together.
2. Rough surfaces give more friction: sandpaper, tyre tread, shoe soles.
3. Smooth surfaces give less friction: polished floor, oil on hinges.
4. Friction helps us walk without slipping and helps brakes stop bicycles.

Magnets:
1. A magnet attracts iron and steel objects: nails, pins, paper clips.
2. A magnet does not attract wood, plastic, cloth or rubber.
3. Every magnet has two poles: north and south; like poles push apart, unlike poles pull together.
4. Keep magnets away from phones, cards and watches.'),
(5, 'Electricity: simple circuits and safety', '["5", "Electricity: simple circuits and safety", "Make a simple circuit; state electricity safety rules", "Building torch-bulb circuits (batteries only)", "Batteries, wires, small bulbs, switches"]', '- **Week 5 — Electricity: simple circuits and safety:** Circuit parts (battery, wire, bulb, switch), conductors/insulators, safety with mains electricity. Activities: Building torch-bulb circuits (batteries only). Resources: Batteries, wires, small bulbs, switches.', 'TOPIC: Electricity: simple circuits and safety

Meaning: Electricity is a form of energy. In a simple circuit, electricity flows from a battery through wires to light a bulb.

Parts of a simple circuit:
1. Battery: gives the electricity (power source).
2. Wire: carries electricity round the circuit.
3. Bulb: changes electricity to light.
4. Switch: opens or closes the circuit to turn the bulb off or on.
5. The circuit must be complete (closed) for the bulb to light.

Conductors and insulators:
1. Conductors let electricity pass: copper wire, iron nail, metal spoon.
2. Insulators do not let electricity pass easily: rubber, plastic, dry wood, cloth.
3. Electric wires are covered with plastic or rubber for safety.

Safety:
1. Never touch sockets, plugs or fallen wires; tell an adult.
2. Do not use electricity with wet hands.
3. Do not push objects into sockets.
4. Class circuits use batteries only, never mains electricity.'),
(6, 'Light and shadows', '["6", "Light and shadows", "Explain light sources, shadows and reflection simply", "Shadow play with torch; mirror activities", "Torch, mirror, objects, white card"]', '- **Week 6 — Light and shadows:** Light travels in straight lines; opaque/transparent materials; shadows change size; reflection in mirrors. Activities: Shadow play with torch; mirror activities. Resources: Torch, mirror, objects, white card.', 'TOPIC: Light and shadows

Meaning: Light helps us see. Light comes from sources like the sun, lamps and torches, and travels in straight lines.

Sources and materials:
1. Natural source: the sun. Artificial sources: torch, lamp, candle, bulb.
2. Transparent materials let light pass: clear glass, clean water.
3. Translucent materials let some light pass: frosted glass, thin cloth.
4. Opaque materials block light: wood, stone, metal, our bodies.

Shadows:
1. A shadow forms when an opaque object blocks light.
2. Shadow shape follows the object''s shape.
3. Moving the object nearer the light makes a bigger shadow.
4. The sun makes our shadows change during the day.

Reflection:
1. Reflection is light bouncing off a surface.
2. Mirrors reflect light well; we see our image in a mirror.
3. Still water can also reflect images.
4. Never look straight at the sun.'),
(7, 'Sound: vibration, pitch and volume', '["7", "Sound: vibration, pitch and volume", "Explain sound from vibration; high/low and loud/soft sounds", "Rubber-band and bottle instruments", "Rubber bands, bottles, ruler, drum"]', '- **Week 7 — Sound: vibration, pitch and volume:** Sound made by vibrating objects; pitch (high/low), volume (loud/soft); caring for ears. Activities: Rubber-band and bottle instruments. Resources: Rubber bands, bottles, ruler, drum.', 'TOPIC: Sound: vibration, pitch and volume

Meaning: Sound is made when something vibrates (moves quickly back and forth). Sound travels through air to our ears.

Making sound:
1. Drum skin vibrates when beaten.
2. Guitar or rubber-band strings vibrate when plucked.
3. Our voice box vibrates when we speak or sing.
4. Touch your throat while humming; you can feel vibration.

Pitch and volume:
1. Pitch is how high or low a sound is.
2. Short, tight strings give high sounds; long, loose strings give low sounds.
3. Volume is how loud or soft a sound is; hitting harder makes louder sound.
4. Whispering is soft; shouting is loud.

Care of ears:
1. Do not listen to very loud sound close to the ears.
2. Do not put sticks or sharp objects in the ears.
3. Tell an adult about ear pain or discharge.'),
(8, 'Earth: weather, seasons and the water cycle', '["8", "Earth: weather, seasons and the water cycle", "Describe weather instruments simply; explain water cycle", "Weather charting for a week; water-cycle drawing", "Weather chart, thermometer picture, kettle picture"]', '- **Week 8 — Earth: weather, seasons and the water cycle:** Weather elements (rain, wind, temperature, clouds), rainy/dry seasons in Nigeria, evaporation–condensation–rain cycle. Activities: Weather charting for a week; water-cycle drawing. Resources: Weather chart, thermometer picture, kettle picture.', 'TOPIC: Earth: weather, seasons and the water cycle

Meaning: Weather is the condition of the air at a place and time. The water cycle moves water between earth, air and sky again and again.

Weather and seasons:
1. Rainy season: frequent rain, green plants, full rivers.
2. Dry season: little rain, harmattan dust in many places, dry grass.
3. A thermometer measures how hot or cold the air is.
4. Farmers use weather knowledge to plan planting.

The water cycle:
1. Evaporation: sun heats water in rivers, lakes and seas; vapour rises.
2. Condensation: vapour cools high up and forms clouds.
3. Precipitation: water falls as rain.
4. Collection: rain fills rivers, wells and soil; the cycle starts again.

Staying safe:
1. Do not play in flood water or fast streams.
2. Take shelter from lightning storms; avoid tall trees and metal objects.
3. Store drinking water covered and clean.'),
(9, 'Technology: simple machines and building materials', '["9", "Technology: simple machines and building materials", "Name simple machines and uses; choose materials for building", "Machine picture hunt; bridge building with sticks", "Pictures, sticks, string, cardboard"]', '- **Week 9 — Technology: simple machines and building materials:** Lever, pulley, wheel and axle, inclined plane (ramp), wedge, screw; strong/suitable building materials. Activities: Machine picture hunt; bridge building with sticks. Resources: Pictures, sticks, string, cardboard.', 'TOPIC: Technology: simple machines and building materials

Meaning: Technology is using knowledge and tools to solve problems. Simple machines make work easier.

Simple machines:
1. Lever: seesaw, bottle opener, crowbar — lifts or moves loads.
2. Pulley: rope over a wheel at a well — lifts water.
3. Wheel and axle: wheelbarrow, bicycle, cart — moves loads easily.
4. Inclined plane (ramp): plank for rolling drums up — reduces effort.
5. Wedge: axe, knife, nail — cuts or splits. Screw: holds wood together.

Building materials:
1. Blocks and cement for strong walls; wood for roofs and doors.
2. Zinc/aluminium sheets for roofing; thatch in some villages.
3. Choose materials that are strong, safe and available.
4. Use tools carefully and only with adult guidance.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term learning", "Games circuit; practical stations", "All term materials"]', '- **Week 10 — Revision and challenge:** Revision of Weeks 1–9. No new topic. Activities: Games circuit; practical stations. Resources: All term materials.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember and use what we learned in Basic Science and Technology this term.

What we learned:
1. Classification of living things and the human body.
2. Matter and changes of state; forces, friction and magnets.
3. Electricity, light and sound.
4. Weather, water cycle, simple machines and materials.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'basic-science-technology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'basic-science-technology', 'Basic Science and Technology', 'basic-science', 4, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Ecosystems: habitats, food chains and adaptation', '["1", "Ecosystems: habitats, food chains and adaptation", "Explain habitats, food chains/webs and adaptations", "School-ground habitat survey; food-chain card sequencing", "Picture cards, hand lens, school compound"]', '- **Week 1 — Ecosystems: habitats, food chains and adaptation:** An ecosystem is all the living things in a place together with the non-living things around them, such as air, water, soil and sunlight. A habitat is the natural home of a plant or animal. Coverage: Habitats and adaptation; Food chains and food webs. Activities: School-ground habitat survey; food-chain card sequencing. Resources: Picture cards, hand lens, school compound.', 'TOPIC: Ecosystems: habitats, food chains and adaptation

Meaning: An ecosystem is all the living things in a place together with the non-living things around them, such as air, water, soil and sunlight. A habitat is the natural home of a plant or animal.

Habitats and adaptation:
1. Adaptation means a feature that helps a living thing survive in its habitat.
2. Fish have gills and fins for life in water; birds have feathers and wings for flight.
3. Cactus plants store water in thick stems for dry places; water lilies have broad leaves that float.
4. Camels store fat in the hump and can go long without drinking water.

Food chains and food webs:
1. A food chain shows who eats whom: grass → grasshopper → frog → snake → eagle.
2. Producers (green plants) make their own food; consumers eat plants or other animals.
3. Herbivores eat plants, carnivores eat animals, omnivores eat both.
4. A food web is many food chains joined together; removing one living thing affects others.'),
(2, 'The human body: heart, blood, bones and muscles', '["2", "The human body: heart, blood, bones and muscles", "Name parts of the circulatory and skeletal systems and their jobs", "Pulse counting before/after exercise; skeleton chart labelling", "Body/skeleton chart, stethoscope picture"]', '- **Week 2 — The human body: heart, blood, bones and muscles:** The heart pumps blood round the body. Bones support and protect the body, and muscles move the bones. Coverage: Heart and blood; Bones and muscles. Activities: Pulse counting before/after exercise; skeleton chart labelling. Resources: Body/skeleton chart, stethoscope picture.', 'TOPIC: The human body: heart, blood, bones and muscles

Meaning: The heart pumps blood round the body. Bones support and protect the body, and muscles move the bones.

Heart and blood:
1. The heart is a strong muscle in the chest; it beats faster during exercise.
2. Blood carries oxygen and food to body parts and carries waste away.
3. Arteries carry blood away from the heart; veins carry blood back to the heart.
4. Exercise, balanced food and rest keep the heart strong; smoking harms the heart and lungs.

Bones and muscles:
1. The skeleton supports the body and protects soft parts: skull protects brain, ribs protect heart and lungs.
2. Joints are places where bones meet; they allow movement.
3. Muscles pull bones to make movement; muscles work in pairs.
4. Calcium foods (milk, fish, leafy vegetables) and exercise keep bones and muscles strong.'),
(3, 'Plants: photosynthesis, flowers and reproduction', '["3", "Plants: photosynthesis, flowers and reproduction", "Explain photosynthesis and how flowering plants reproduce", "Leaf observation; flower dissection drawing (teacher-led); seed germination jars", "Leaves, flowers, seeds, jars, cotton wool"]', '- **Week 3 — Plants: photosynthesis, flowers and reproduction:** Photosynthesis is how green plants make food using sunlight, water and air (carbon dioxide), giving out oxygen. Flowers are the parts of plants that make seeds. Coverage: Photosynthesis; Flowers, pollination and seeds. Activities: Leaf observation; flower dissection drawing (teacher-led); seed germination jars. Resources: Leaves, flowers, seeds, jars, cotton wool.', 'TOPIC: Plants: photosynthesis, flowers and reproduction

Meaning: Photosynthesis is how green plants make food using sunlight, water and air (carbon dioxide), giving out oxygen. Flowers are the parts of plants that make seeds.

Photosynthesis:
1. Green leaves contain chlorophyll, which traps sunlight.
2. Plants take water through roots and carbon dioxide through leaves.
3. Photosynthesis makes food (sugar) for the plant and releases oxygen into the air.
4. Without light, plants grow pale and weak.

Flowers, pollination and seeds:
1. Parts of a flower: petals attract insects; stamens make pollen; the ovary holds ovules.
2. Pollination is pollen moving from stamen to stigma, by insects, wind or other animals.
3. After pollination and fertilisation, ovules become seeds and the ovary often becomes fruit.
4. Seeds are spread by wind, water, animals or bursting pods; seeds need water, air and warmth to germinate.'),
(4, 'Materials: properties, mixtures and separation; reversible and irreversible changes', '["4", "Materials: properties, mixtures and separation; reversible and irreversible changes", "Test material properties; separate mixtures; classify changes", "Sieving/filtering sand and water; dissolving and evaporating salt solution (teacher-led)", "Sand, salt, water, sieve, filter paper, magnets, iron filings"]', '- **Week 4 — Materials: properties, mixtures and separation; reversible and irreversible changes:** Materials have properties such as hardness, flexibility, and whether they conduct heat/electricity or dissolve in water. A mixture is two or more substances mixed together. Coverage: Separating mixtures; Reversible and irreversible changes. Activities: Sieving/filtering sand and water; dissolving and evaporating salt solution (teacher-led). Resources: Sand, salt, water, sieve, filter paper, magnets, iron filings.', 'TOPIC: Materials: properties, mixtures and separation; reversible and irreversible changes

Meaning: Materials have properties such as hardness, flexibility, and whether they conduct heat/electricity or dissolve in water. A mixture is two or more substances mixed together.

Separating mixtures:
1. Sieving separates big pieces from small ones, e.g. stones from sand.
2. Filtering separates insoluble solids from liquids, e.g. sand from water.
3. A magnet separates iron/steel filings from sand.
4. Evaporation gets dissolved salt back from salt solution; dissolving is reversible.

Reversible and irreversible changes:
1. Reversible changes can be undone: melting ice, freezing water, dissolving salt.
2. Irreversible changes make new substances and cannot easily be undone: burning wood, cooking egg, rusting iron.
3. Rusting needs air and water; painting or oiling iron slows rusting.
4. Burning needs fuel, heat and oxygen; removing one stops the fire.'),
(5, 'Energy: forms of energy and heat transfer', '["5", "Energy: forms of energy and heat transfer", "Name forms of energy and explain conduction, convection and radiation simply", "Feeling heat through a metal spoon in warm water (teacher-led); solar oven observation", "Metal/wooden spoons, warm water, dark/light containers"]', '- **Week 5 — Energy: forms of energy and heat transfer:** Energy makes things happen: movement, light, heat, sound and growth all need energy. Energy can change from one form to another. Coverage: Forms and changes of energy; Heat transfer. Activities: Feeling heat through a metal spoon in warm water (teacher-led); solar oven observation. Resources: Metal/wooden spoons, warm water, dark/light containers.', 'TOPIC: Energy: forms of energy and heat transfer

Meaning: Energy makes things happen: movement, light, heat, sound and growth all need energy. Energy can change from one form to another.

Forms and changes of energy:
1. Forms of energy: light, heat, sound, electrical, movement (kinetic), stored (potential) and chemical energy in food/fuel.
2. A torch changes chemical energy in batteries to electrical energy, then light and heat.
3. The sun is our main source of light and heat energy.
4. Fossil fuels (petrol, diesel, gas, coal) will finish one day; solar, wind and water energy are renewable.

Heat transfer:
1. Conduction: heat travels through solids, fastest in metals — metal spoon handles get hot.
2. Insulators such as wood, plastic and cloth slow heat down; pot handles are often plastic or wood.
3. Convection: hot air/liquid rises and cold air/liquid sinks, spreading heat in rooms and pots.
4. Radiation: heat travels from the sun to earth without touching; dark surfaces absorb more heat than shiny ones.'),
(6, 'Electricity: series and parallel circuits; electromagnets', '["6", "Electricity: series and parallel circuits; electromagnets", "Build series/parallel circuits; make and test an electromagnet", "Battery circuits with two bulbs; winding insulated wire on a nail to lift paper clips", "Batteries, wires, bulbs, switches, iron nail, paper clips"]', '- **Week 6 — Electricity: series and parallel circuits; electromagnets:** An electric circuit is a complete path for electricity. In a series circuit parts are in one loop; in a parallel circuit each part has its own branch. Coverage: Series and parallel circuits; Electromagnets. Activities: Battery circuits with two bulbs; winding insulated wire on a nail to lift paper clips. Resources: Batteries, wires, bulbs, switches, iron nail, paper clips.', 'TOPIC: Electricity: series and parallel circuits; electromagnets

Meaning: An electric circuit is a complete path for electricity. In a series circuit parts are in one loop; in a parallel circuit each part has its own branch.

Series and parallel circuits:
1. Series: two bulbs in one loop share the battery power and shine dimmer; if one bulb is removed, both go out.
2. Parallel: each bulb has its own branch and shines brighter; if one is removed, the other stays on.
3. Homes use parallel circuits so lights and sockets work independently.
4. Class circuits use batteries only; mains electricity can kill.

Electromagnets:
1. An electromagnet is made by winding insulated copper wire round an iron nail and connecting it to a battery.
2. It attracts iron/steel only while current flows; switching off turns the magnetism off.
3. More turns of wire or a stronger battery makes a stronger electromagnet.
4. Electromagnets are used in electric bells, scrap-yard cranes and some motors.'),
(7, 'Earth and space: the solar system, day and night, the moon', '["7", "Earth and space: the solar system, day and night, the moon", "Name planets in order; explain day/night and moon phases simply", "Torch-and-globe day/night model; moon-phase drawing sequence", "Globe/ball, torch, solar-system chart"]', '- **Week 7 — Earth and space: the solar system, day and night, the moon:** The solar system is the sun and everything that moves round it, including eight planets. Earth spins on its axis and also travels round the sun. Coverage: The solar system; The moon. Activities: Torch-and-globe day/night model; moon-phase drawing sequence. Resources: Globe/ball, torch, solar-system chart.', 'TOPIC: Earth and space: the solar system, day and night, the moon

Meaning: The solar system is the sun and everything that moves round it, including eight planets. Earth spins on its axis and also travels round the sun.

The solar system:
1. Planets in order from the sun: Mercury, Venus, Earth, Mars, Jupiter, Saturn, Uranus, Neptune.
2. Earth takes about 365¼ days to go round the sun (one year) and 24 hours to spin once (one day).
3. Day and night happen because earth spins: the side facing the sun has day, the other side has night.
4. The sun is a star; it gives light and heat to the planets.

The moon:
1. The moon moves round the earth in about 27–28 days and shines by reflecting sunlight.
2. Moon phases: new moon, crescent, half moon, gibbous and full moon; the full cycle of phases (new moon to new moon) takes about 29–30 days.
3. The moon''s gravity pulls on earth''s seas and helps cause tides.
4. Never look directly at the sun; it can damage the eyes permanently.'),
(8, 'Environment: pollution, conservation and climate care', '["8", "Environment: pollution, conservation and climate care", "Explain pollution, conservation and simple climate actions", "School environment audit; sorting waste for reuse/recycling", "Waste-sorting bins, gloves, charts"]', '- **Week 8 — Environment: pollution, conservation and climate care:** The environment is everything around us. Pollution is making air, water or land dirty and harmful. Conservation is protecting nature so it lasts. Coverage: Pollution and its effects; Conservation and climate care. Activities: School environment audit; sorting waste for reuse/recycling. Resources: Waste-sorting bins, gloves, charts.', 'TOPIC: Environment: pollution, conservation and climate care

Meaning: The environment is everything around us. Pollution is making air, water or land dirty and harmful. Conservation is protecting nature so it lasts.

Pollution and its effects:
1. Air pollution: smoke, dust and exhaust fumes harm lungs.
2. Water pollution: oil, chemicals and refuse in rivers harm fish and people who use the water.
3. Land pollution: dumped plastic and waste spoil soil and spread disease.
4. Noise pollution from very loud sound can damage hearing.

Conservation and climate care:
1. Plant and protect trees; trees clean air, give shade and hold soil.
2. Reduce, reuse and recycle: use less plastic, reuse containers, recycle paper/metal/glass.
3. Save water and electricity; switch off lights and fans not in use.
4. Burning fossil fuels adds gases that warm the earth (climate change); using solar energy and planting trees help.'),
(9, 'Technology: structures, design and making', '["9", "Technology: structures, design and making", "Design, make and test a strong structure; choose suitable materials", "Bridge/tower building with sticks, straws and string; load testing", "Sticks, straws, cardboard, string, glue, small weights"]', '- **Week 9 — Technology: structures, design and making:** Technology is using knowledge and tools to solve problems. A structure is something built to stand and carry loads, such as a bridge, tower or house. Coverage: Strong structures; Design and make. Activities: Bridge/tower building with sticks, straws and string; load testing. Resources: Sticks, straws, cardboard, string, glue, small weights.', 'TOPIC: Technology: structures, design and making

Meaning: Technology is using knowledge and tools to solve problems. A structure is something built to stand and carry loads, such as a bridge, tower or house.

Strong structures:
1. Triangles make structures strong and stiff; bridges and roof frames use triangles.
2. Wide bases make towers harder to topple.
3. Materials are chosen for strength, weight, cost and resistance to water/rust.
4. Beams, columns and arches carry loads in buildings and bridges.

Design and make:
1. Design steps: identify the problem, sketch ideas, choose materials, make, test, improve.
2. Measuring and joining carefully makes a product neat and strong.
3. Testing shows weak points; improving the design is part of technology.
4. Use tools safely and only as directed; tidy up after making.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term learning", "Games circuit; practical stations", "All term materials"]', '- **Week 10 — Revision and challenge:** Revision helps us remember and use what we learned in Basic Science and Technology this term. Coverage: What we learned. Activities: Games circuit; practical stations. Resources: All term materials.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember and use what we learned in Basic Science and Technology this term.

What we learned:
1. Ecosystems, the human body and plant reproduction.
2. Materials, mixtures, energy and heat transfer.
3. Electricity, earth and space, environment and structures.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'basic-science-technology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'basic-science-technology', 'Basic Science and Technology', 'basic-science', 4, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Living things: classification, habitats and food webs', '["1", "Living things: classification, habitats and food webs", "Classify living things; explain adaptation and food webs", "Sorting; food-web drawing", "Picture cards, charts"]', '- **Week 1 — Living things: classification, habitats and food webs:** Vertebrates/invertebrates, plants, habitats, adaptation, producers/consumers/decomposers. Activities: Sorting; food-web drawing. Resources: Picture cards, charts.', 'TOPIC: Living things: classification, habitats and food webs

Meaning: Classification is grouping living things by shared features. A habitat is where a living thing lives and finds what it needs.

Groups of living things:
1. Vertebrates have backbones: fish, amphibians, reptiles, birds and mammals.
2. Invertebrates have no backbones: insects, spiders, worms and snails.
3. Plants make their own food by photosynthesis; animals depend on plants or other animals.
4. Micro-organisms such as bacteria, yeasts and moulds are too small to see without a microscope (mushrooms are fungi you can see); some help, some cause disease.

Habitats, adaptation and food webs:
1. Adaptation is a feature that helps survival, e.g. a camel stores fat in its hump; a fish has gills and fins.
2. A food chain shows who eats whom: grass → grasshopper → frog → snake.
3. Many linked food chains form a food web.
4. Producers (plants) → consumers (animals) → decomposers (fungi/bacteria) return nutrients to soil.
5. If one species disappears, others in the web are affected.'),
(2, 'The human body: systems and healthy living', '["2", "The human body: systems and healthy living", "Name main body systems and how to keep them healthy", "Body chart work; discussion", "Body charts"]', '- **Week 2 — The human body: systems and healthy living:** Digestive, respiratory, circulatory, skeletal/muscular, nervous, senses. Activities: Body chart work; discussion. Resources: Body charts.', 'TOPIC: The human body: systems and healthy living

Meaning: A body system is a group of organs working together for one job, such as digesting food or pumping blood.

Main systems:
1. Digestive: mouth, gullet, stomach, intestines — breaks food down and absorbs nutrients.
2. Respiratory: nose, windpipe, lungs — takes in oxygen, removes carbon dioxide.
3. Circulatory: heart, blood vessels, blood — carries oxygen, food and waste.
4. Skeletal and muscular: bones support/protect; muscles move the body.
5. Nervous: brain, spinal cord, nerves — controls the body and senses.

Keeping systems healthy:
1. Eat a balanced diet and drink clean water.
2. Exercise regularly and rest/sleep enough.
3. Avoid smoking, alcohol and harmful drugs — they damage lungs, liver, heart and brain.
4. Wash hands, keep wounds clean, and visit a health worker when ill.'),
(3, 'Reproduction and life cycles in plants and animals', '["3", "Reproduction and life cycles in plants and animals", "Explain pollination, seed dispersal and animal life cycles", "Flower observation; cycle diagrams", "Flowers, charts"]', '- **Week 3 — Reproduction and life cycles in plants and animals:** Flower parts, pollination, fertilisation, seeds, dispersal, metamorphosis. Activities: Flower observation; cycle diagrams. Resources: Flowers, charts.', 'TOPIC: Reproduction and life cycles in plants and animals

Meaning: Reproduction is how living things produce young ones of their kind so life continues.

Plants:
1. Flower parts: petals attract insects; anther makes pollen; stigma receives pollen; ovary becomes fruit.
2. Pollination is transfer of pollen from anther to stigma, by insects, wind or other agents.
3. After fertilisation, ovules become seeds inside the fruit.
4. Seeds are dispersed by wind, water, animals or explosion, so seedlings do not crowd the parent.

Animals:
1. Mammals give birth to live young and feed them with milk; birds and reptiles lay eggs.
2. Complete metamorphosis: egg → larva → pupa → adult (butterfly).
3. Incomplete metamorphosis: egg → nymph → adult (grasshopper).
4. Frogs: egg → tadpole → froglet → adult frog.'),
(4, 'Matter: changes, mixtures and separation', '["4", "Matter: changes, mixtures and separation", "Distinguish physical/chemical changes; separate mixtures by suitable methods", "Dissolving/filtering practicals (supervised)", "Cups, filter paper, magnets, sieves"]', '- **Week 4 — Matter: changes, mixtures and separation:** States, melting/evaporation/condensation, dissolving, filtration, evaporation, sieving, magnetism, decanting. Activities: Dissolving/filtering practicals (supervised). Resources: Cups, filter paper, magnets, sieves.', 'TOPIC: Matter: changes, mixtures and separation

Meaning: Matter is anything that has mass and occupies space. A mixture is two or more substances mixed together but not chemically combined.

Changes in matter:
1. Physical change: no new substance — melting ice, dissolving salt, cutting paper. Often reversible.
2. Chemical change: new substance forms — burning wood, rusting iron, cooking egg. Usually irreversible.
3. Evaporation: liquid → gas. Condensation: gas → liquid. Melting: solid → liquid. Freezing: liquid → solid.

Separating mixtures:
1. Sieving separates by size (sand from gravel).
2. Filtration separates insoluble solid from liquid (sand from water).
3. Evaporation recovers dissolved solid (salt from salt water).
4. A magnet separates magnetic materials (iron filings from sand).
5. Decanting pours liquid off a settled solid.'),
(5, 'Energy: forms, heat transfer and renewable sources', '["5", "Energy: forms, heat transfer and renewable sources", "Identify energy forms and transfers; explain conduction/convection/radiation simply", "Energy hunt; heat experiments (supervised)", "Charts, thermometer if available"]', '- **Week 5 — Energy: forms, heat transfer and renewable sources:** Light, heat, sound, electrical, kinetic, potential, chemical; renewable/non-renewable. Activities: Energy hunt; heat experiments (supervised). Resources: Charts, thermometer if available.', 'TOPIC: Energy: forms, heat transfer and renewable sources

Meaning: Energy is the ability to do work or cause change. Energy can change form but is not destroyed.

Forms and changes:
1. A torch: chemical (battery) → electrical → light + heat.
2. Falling water turns a turbine: potential → kinetic → electrical energy.
3. Food stores chemical energy our bodies use for movement and warmth.

Heat transfer and sources:
1. Conduction: heat travels through solids, e.g. a metal spoon in hot soup.
2. Convection: heat travels in liquids/gases as warm fluid rises.
3. Radiation: heat travels without contact, e.g. from the Sun.
4. Renewable sources can be replaced: solar, wind, water, biomass. Non-renewable: coal, crude oil, natural gas — save them and reduce pollution.'),
(6, 'Electricity and magnetism', '["6", "Electricity and magnetism", "Build series/parallel circuits; test conductors/insulators; explain electromagnets simply", "Circuit building (low-voltage batteries only)", "Batteries, bulbs, wires, switches, magnets"]', '- **Week 6 — Electricity and magnetism:** Cells, bulbs, switches, series/parallel, conductors/insulators, safety, electromagnets. Activities: Circuit building (low-voltage batteries only). Resources: Batteries, bulbs, wires, switches, magnets.', 'TOPIC: Electricity and magnetism

Meaning: Electric current is the flow of electric charge through a circuit. A complete circuit is needed for a bulb to light.

Circuits:
1. A cell supplies current; a bulb lights when current flows through it; a switch opens or closes the circuit.
2. Series circuit: one path; removing one bulb breaks the circuit and all go out.
3. Parallel circuit: more than one path; other bulbs stay on if one is removed. Homes use parallel wiring.
4. Conductors allow current: copper, iron, aluminium. Insulators resist: plastic, rubber, dry wood, glass.
5. Safety: never touch sockets with wet hands; never overload sockets; report damaged wires to an adult.

Magnetism:
1. Magnets attract iron, steel, nickel and cobalt; like poles repel, unlike poles attract.
2. An electromagnet is a coil of wire around iron that becomes magnetic when current flows.
3. Electromagnets are used in electric bells, motors and scrap-yard cranes.
4. Switching current off switches the electromagnet off — that is its advantage.'),
(7, 'Forces and motion', '["7", "Forces and motion", "Explain gravity, friction and balanced/unbalanced forces; measure simple speed", "Friction tests; timing movement", "Ramps, toy cars, stopwatch"]', '- **Week 7 — Forces and motion:** Push/pull, gravity, friction, air/water resistance, speed = distance ÷ time (simple). Activities: Friction tests; timing movement. Resources: Ramps, toy cars, stopwatch.', 'TOPIC: Forces and motion

Meaning: A force is a push or a pull. Forces can start, stop, speed up, slow down or change the direction/shape of objects.

Forces around us:
1. Gravity pulls objects towards the Earth; it keeps us and the Moon in place.
2. Friction opposes motion between surfaces; it helps walking/braking but wears parts and wastes energy as heat.
3. Smooth/oiled surfaces reduce friction; rough surfaces increase it.
4. Balanced forces: no change in motion. Unbalanced forces: object speeds up, slows down or turns.
5. Air resistance (drag) slows moving objects — parachutes use it; water resistance slows swimmers and boats.

Speed:
1. Speed tells how fast something moves: speed = distance ÷ time.
2. A pupil walks 100 m in 50 seconds: speed = 2 metres per second.
3. Faster objects cover more distance in the same time.
4. Seat belts and helmets reduce injury when motion stops suddenly.'),
(8, 'Earth and space: solar system, seasons and soil', '["8", "Earth and space: solar system, seasons and soil", "Name planets in order; explain day/night and seasons simply; describe soil formation/erosion", "Solar-system model; globe demonstration", "Globe, charts, soil samples"]', '- **Week 8 — Earth and space: solar system, seasons and soil:** Sun, 8 planets, rotation/revolution, moon phases awareness, rocks/soil/erosion. Activities: Solar-system model; globe demonstration. Resources: Globe, charts, soil samples.', 'TOPIC: Earth and space: solar system, seasons and soil

Meaning: The solar system is the Sun and everything held by its gravity, including eight planets.

Earth in space:
1. Planets in order: Mercury, Venus, Earth, Mars, Jupiter, Saturn, Uranus, Neptune.
2. Earth rotates on its axis once in about 24 hours — this causes day and night.
3. Earth revolves around the Sun in about 365¼ days — one year; tilt + revolution cause seasons.
4. The Moon revolves around Earth in about 27–28 days; its changing lit shape is called phases.

Soil and erosion:
1. Soil forms from weathered rocks mixed with decayed plants/animals (humus).
2. Good soil has air, water, minerals and humus for plant growth.
3. Erosion is wearing away of soil by water/wind; overgrazing and deforestation make it worse.
4. Control erosion by planting trees/cover crops, terracing and not burning bush.'),
(9, 'Technology: design, materials and structures', '["9", "Technology: design, materials and structures", "Choose materials by properties; design, make and test a simple structure/product", "Design-make-test project", "Cardboard, sticks, glue, scissors (supervised)"]', '- **Week 9 — Technology: design, materials and structures:** Material properties, structures, bridges/towers, design process, evaluating. Activities: Design-make-test project. Resources: Cardboard, sticks, glue, scissors (supervised).', 'TOPIC: Technology: design, materials and structures

Meaning: Technology is using knowledge, tools and materials to solve problems and make useful products.

Materials and structures:
1. Choose materials by properties: strength, flexibility, waterproofness, cost and availability.
2. Triangles make structures rigid; wide bases make towers stable.
3. Bridges must carry loads safely; beams, arches and trusses spread the load.
4. Recycled/local materials can be strong, cheap and kind to the environment.

Design process:
1. Identify the problem and who it is for.
2. Sketch ideas and choose the best.
3. Make a model/product safely.
4. Test it, find weaknesses, improve it, and present what changed and why.'),
(10, 'Revision and JSS-readiness challenge', '["10", "Revision and JSS-readiness challenge", "Apply Weeks 1–9 in practical and written tasks", "Stations; project display; mixed questions", "All term resources"]', '- **Week 10 — Revision and JSS-readiness challenge:** Revision of living things, body, reproduction/life cycles, matter, energy, electricity, forces, Earth/space and design. No new topic. Activities: Stations; project display; mixed questions. Resources: All term resources.', 'TOPIC: Revision and JSS-readiness challenge

Meaning: Revision is going over learnt work to make it firm and ready to use.

Revision topics:
1. Classification, food webs, body systems and life cycles.
2. Matter changes, separation and energy.
3. Circuits, forces, solar system and design project.
4. Explain answers with ''because…'' — JSS science rewards reasoning.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'basic-science-technology' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 9, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Movement and Dance', '["1", "Movement and Dance", "Body movements; dance steps; moving to rhythm", "Pupils will be able to name simple body movements, move safely to a beat, and copy simple dance steps.", "Warm-up movements; clap-and-move to drum beat; copy-the-leader dance; freeze when music stops.", "Talking drum or hand drum, shaker, open space, music player"]', '- **Week 1 — Movement and Dance:** Subtopics: Body movements; dance steps; moving to rhythm. Objectives: Pupils will be able to name simple body movements, move safely to a beat, and copy simple dance steps. Activities: Warm-up movements; clap-and-move to drum beat; copy-the-leader dance; freeze when music stops. Resources: Talking drum or hand drum, shaker, open space, music player.', 'TOPIC: Movement and Dance

Meaning: Movement is moving our body. Dance is moving our body to music or to a drum beat.

Ways We Move Our Body:
1. Walk
2. Run
3. Jump
4. Hop
5. Turn round
6. Bend down
7. Stretch up tall
8. Clap our hands
9. Stamp our feet gently
10. Shake our shoulders

Dance Steps:
1. Step to one side, then step to the other side.
2. Clap, clap, turn round.
3. Jump small, small, then freeze.
4. Move our arms up and down like a bird.
5. Sway our body from side to side.

Moving to the Beat:
1. A beat is the sound we hear again and again, like dum, dum, dum.
2. We clap when we hear the beat.
3. We dance when the drum plays.
4. We stop and freeze when the music stops.

Safety in Dance:
1. Give your friend space.
2. Do not push.
3. Wear shoes that do not slip, or dance with bare feet on a clean floor if your teacher says so.
4. Stop if you feel tired or dizzy.'),
(2, 'Role Play and Drama', '["2", "Role Play and Drama", "Pretending; acting a part; using voice and face", "Pupils will be able to pretend to be a person or animal, use voice and face to show feelings, and act a short scene with others.", "Pretend to be a trader, farmer, teacher or animal; happy/sad face game; short group scene.", "Simple props (basket, cap, scarf), picture cards"]', '- **Week 2 — Role Play and Drama:** Subtopics: Pretending; acting a part; using voice and face. Objectives: Pupils will be able to pretend to be a person or animal, use voice and face to show feelings, and act a short scene with others. Activities: Pretend to be a trader, farmer, teacher or animal; happy/sad face game; short group scene. Resources: Simple props (basket, cap, scarf), picture cards.', 'TOPIC: Role Play and Drama

Meaning: Role play is pretending to be another person or an animal. Drama is acting a story or a scene for people to watch.

People We Can Pretend to Be:
1. A trader in the market
2. A farmer on the farm
3. A teacher in the class
4. A doctor helping a sick person
5. A driver driving a bus
6. A mother or father at home

Animals We Can Pretend to Be:
1. A hen pecking corn
2. A goat eating grass
3. A dog wagging its tail
4. A fish swimming
5. A bird flying
6. A tortoise walking slowly

Using Our Voice and Face:
1. A happy face smiles.
2. A sad face looks down.
3. A surprised face opens the eyes wide.
4. A loud voice can call far away.
5. A soft voice is quiet and gentle.

Examples of Short Scenes:
1. Buying oranges in the market.
2. Going to school in the morning.
3. Helping a friend who fell down.
4. The tortoise and the hare running a race.

Good Drama Manners:
1. Listen when your friend is acting.
2. Clap for your friends.
3. Do not laugh at a friend who makes a mistake.'),
(3, 'Storytelling', '["3", "Storytelling", "Listening to a story; telling a story; story parts", "Pupils will be able to listen to a short Nigerian story, name the people/animals in it, and retell the beginning, middle and end in their own words.", "Listen to a folktale; picture sequencing; retell with puppets or actions.", "Story picture cards, hand puppets, big book"]', '- **Week 3 — Storytelling:** Subtopics: Listening to a story; telling a story; story parts. Objectives: Pupils will be able to listen to a short Nigerian story, name the people/animals in it, and retell the beginning, middle and end in their own words. Activities: Listen to a folktale; picture sequencing; retell with puppets or actions. Resources: Story picture cards, hand puppets, big book.', 'TOPIC: Storytelling

Meaning: Storytelling is telling a story with words, voice and actions so that people enjoy it and learn from it.

Parts of a Story:
1. The beginning tells us who is in the story and where they are.
2. The middle tells us what happened.
3. The end tells us how the story finished.

Things in a Story:
1. People, like a king, a farmer or a child
2. Animals, like the tortoise, the hare or the hen
3. A place, like a village, a farm or a forest
4. A problem to solve

Examples of Stories:
1. A Nigerian tortoise story.
2. Why the tortoise has a cracked shell.
3. The clever hen and the fox.
4. Anansi the spider story (Akan/Ghanaian, West Africa).

Lessons Stories Teach Us:
1. Be honest.
2. Be kind to others.
3. Do not be greedy.
4. Hard work brings good things.
5. Listen to good advice.

Good Listening:
1. Sit quietly.
2. Look at the storyteller.
3. Listen to the words.
4. Ask questions after the story.'),
(4, 'Nigerian Dress', '["4", "Nigerian Dress", "Dress for men and women; dress from different parts of Nigeria; colours and patterns", "Pupils will be able to name common Nigerian clothes, say who wears them, and describe their colours and patterns.", "Look at real clothes/pictures; dress-up corner; colour and pattern spotting.", "Agbada, isiagu, buba and iro, gele, dansiki, pictures, dress-up clothes"]', '- **Week 4 — Nigerian Dress:** Subtopics: Dress for men and women; dress from different parts of Nigeria; colours and patterns. Objectives: Pupils will be able to name common Nigerian clothes, say who wears them, and describe their colours and patterns. Activities: Look at real clothes/pictures; dress-up corner; colour and pattern spotting. Resources: Agbada, isiagu, buba and iro, gele, dansiki, pictures, dress-up clothes.', 'TOPIC: Nigerian Dress

Meaning: Dress is the clothes we wear. Nigerian dress is the clothes people in Nigeria wear for everyday life and for special days.

Dress for Men and Boys:
1. Agbada — a big, flowing gown worn over other clothes, often for special days.
2. Dansiki — a loose top with wide sleeves, worn with trousers.
3. Isiagu — a fine top, often with a lion-head pattern, worn by Igbo men for special days.
4. Babanriga — a big flowing gown worn in the north.
5. Kaftan — a long top worn with trousers.
6. Cap — like a fila cap or a northern cap.

Dress for Women and Girls:
1. Buba — a loose blouse.
2. Iro — a wrapper tied round the waist.
3. Gele — a fine head tie.
4. Ipele — a cloth worn over the shoulder.
5. Wrapper and blouse — worn in many parts of Nigeria.
6. Hijab — a head covering worn by many Muslim women and girls.

Cloth, Colours and Patterns:
1. Ankara cloth has bright colours and bold patterns.
2. Aso-oke is a woven cloth worn for special days.
3. Adire is a dyed cloth with patterns.
4. Lace cloth has fine holes and designs.
5. Aso-oke and other woven cloths have stripes and bright colours.

When We Wear Special Dress:
1. Weddings
2. Festivals
3. Naming ceremonies
4. Birthdays
5. Cultural day at school

Note: People in different parts of Nigeria wear different dress. All our dress is beautiful. We respect how others dress.'),
(5, 'Nigerian Foods', '["5", "Nigerian Foods", "Foods we eat; foods from different parts of Nigeria; healthy eating", "Pupils will be able to name common Nigerian foods, say what they are made from where simple, and choose foods that help us grow.", "Food picture sorting; pretend cooking/market; taste-safe discussion (no tasting without permission).", "Food picture cards, play cooking set, empty clean food packs"]', '- **Week 5 — Nigerian Foods:** Subtopics: Foods we eat; foods from different parts of Nigeria; healthy eating. Objectives: Pupils will be able to name common Nigerian foods, say what they are made from where simple, and choose foods that help us grow. Activities: Food picture sorting; pretend cooking/market; taste-safe discussion (no tasting without permission). Resources: Food picture cards, play cooking set, empty clean food packs.', 'TOPIC: Nigerian Foods

Meaning: Food is what we eat to grow, play and stay strong. Nigerian foods are the foods people in Nigeria cook and eat.

Examples of Nigerian Foods:
1. Jollof rice — rice cooked in tomato and pepper sauce.
2. Amala and ewedu — soft amala with ewedu soup, often with gbegiri and stew.
3. Pounded yam — soft, smooth yam eaten with soup.
4. Tuwo — a soft food made from maize, rice or millet, eaten with soup in the north.
5. Akara — fried bean cakes.
6. Moi-moi — steamed bean pudding.
7. Egusi soup — soup made with melon seeds.
8. Okro soup — soup made with okro.
9. Fried plantain — ripe plantain fried in oil, also called dodo.
10. Suya — spicy grilled meat on a stick.

What Some Foods Are Made From:
1. Akara and moi-moi are made from beans.
2. Pounded yam is made from yam.
3. Jollof rice is made from rice, tomatoes and peppers.
4. Amala is made from yam flour or cassava flour.
5. Tuwo is made from maize, rice or millet flour.

Foods That Help Us Grow:
1. Beans, egg, fish and meat help us grow strong.
2. Fruits like mango, orange, banana and pawpaw keep us healthy.
3. Vegetables like ugu, ewedu and okro keep us healthy.
4. Rice, yam and plantain give us strength to play.

Good Food Manners:
1. Wash your hands before eating.
2. Eat slowly and chew well.
3. Do not waste food.
4. Say thank you for your food.

Note: People in different parts of Nigeria eat different foods. We respect the foods others eat.'),
(6, 'Festivals in Nigeria', '["6", "Festivals in Nigeria", "What a festival is; festivals we celebrate; respect at festivals", "Pupils will be able to name some Nigerian festivals, say one thing people do at each, and show respect for other people''s celebrations.", "Festival picture talk; festival greeting practice; draw a celebration.", "Festival picture cards, crayons, paper"]', '- **Week 6 — Festivals in Nigeria:** Subtopics: What a festival is; festivals we celebrate; respect at festivals. Objectives: Pupils will be able to name some Nigerian festivals, say one thing people do at each, and show respect for other people''s celebrations. Activities: Festival picture talk; festival greeting practice; draw a celebration. Resources: Festival picture cards, crayons, paper.', 'TOPIC: Festivals in Nigeria

Meaning: A festival is a special day or time when people celebrate together with joy, food, music, dress and prayer or thanksgiving.

Examples of Festivals:
1. Eid al-Fitr — Muslims celebrate after the Ramadan fast. People pray, wear fine clothes, share food and give to the poor.
2. Eid al-Adha — Muslims celebrate with prayer, sharing meat and giving to others.
3. Christmas — Christians celebrate the birth of Jesus. People go to church, sing carols, share food and give gifts.
4. Easter — Christians celebrate with church services, songs and family meals.
5. New Yam Festival — farmers thank God for the new yam harvest. People cook yam, dance and celebrate together, especially in Igbo land.
6. Durbar — a colourful horse parade with riders in fine dress, music and drumming, held in northern cities like Kano and Kaduna at Eid time.
7. Eyo Festival — a festival in Lagos where people in white dress and hats dance and parade in the streets.

Things People Do at Festivals:
1. Pray and give thanks.
2. Wear special dress.
3. Cook and share food.
4. Sing and dance.
5. Visit family and friends.
6. Give gifts and help the poor.

Festival Greetings:
1. Eid Mubarak — for Eid.
2. Merry Christmas — for Christmas.
3. Happy Easter — for Easter.
4. Happy New Yam Festival — for New Yam Festival.

Respect at Festivals:
1. Greet people kindly.
2. Respect other people''s celebrations, even if they are different from yours.
3. Do not mock another person''s festival, dress or food.
4. Keep celebration places clean and safe.'),
(7, 'Cultural Heritage and Values', '["7", "Cultural Heritage and Values", "Our heritage; good values; respect, honesty, kindness, greeting elders", "Pupils will be able to say what heritage means in simple words and name good values we show at home and school.", "Greeting practice; kindness role play; heritage object/picture talk.", "Pictures of drums, beads, woven cloth, calabash; value picture cards"]', '- **Week 7 — Cultural Heritage and Values:** Subtopics: Our heritage; good values; respect, honesty, kindness, greeting elders. Objectives: Pupils will be able to say what heritage means in simple words and name good values we show at home and school. Activities: Greeting practice; kindness role play; heritage object/picture talk. Resources: Pictures of drums, beads, woven cloth, calabash; value picture cards.', 'TOPIC: Cultural Heritage and Values

Meaning: Cultural heritage is the good things our people have handed down to us from long ago — our language, dress, food, music, stories and way of life. Values are good ways of behaving.

Examples of Our Heritage:
1. Our languages, like Yoruba, Igbo, Hausa and many others.
2. Our dress, like agbada, isiagu, buba and iro, and gele.
3. Our foods, like jollof rice, amala and ewedu, tuwo and akara.
4. Our music and drums, like the talking drum.
5. Our stories, like tortoise stories.
6. Our crafts, like woven cloth, beads and calabash carving.

Good Values:
1. Respect — greeting elders and listening to them.
2. Honesty — telling the truth.
3. Kindness — helping others.
4. Patience — waiting calmly for your turn.
5. Hard work — trying your best.
6. Sharing — giving some of what you have to others.
7. Cleanliness — keeping yourself and your place clean.

Showing Respect:
1. Greet elders when you see them.
2. Say please and thank you.
3. Listen when an elder is talking.
4. Help an older person carry a light load.

Note: Nigeria has many peoples and many languages. Our different heritage makes Nigeria rich and beautiful.'),
(8, 'Visual Arts Application', '["8", "Visual Arts Application", "Drawing, colouring, pattern and craft using Nigerian themes", "Pupils will be able to draw and colour a Nigerian dress, food or festival picture and make a simple repeating pattern.", "Draw and colour; pattern stamping/printing; bead or paper craft.", "Paper, crayons, safe paints, bottle-top stamps, coloured paper, glue"]', '- **Week 8 — Visual Arts Application:** Subtopics: Drawing, colouring, pattern and craft using Nigerian themes. Objectives: Pupils will be able to draw and colour a Nigerian dress, food or festival picture and make a simple repeating pattern. Activities: Draw and colour; pattern stamping/printing; bead or paper craft. Resources: Paper, crayons, safe paints, bottle-top stamps, coloured paper, glue.', 'TOPIC: Visual Arts Application — Drawing, Colouring and Pattern

Meaning: Visual arts are things we make to look at, like drawings, paintings and crafts. Application means using what we have learned to make something ourselves.

Things We Can Draw and Colour:
1. A person in agbada or isiagu.
2. A woman in buba, iro and gele.
3. A plate of jollof rice or akara.
4. A festival scene with people dancing.
5. A talking drum.
6. A market scene.

Colours We Use:
1. Red
2. Blue
3. Yellow
4. Green
5. Orange
6. Purple
7. Brown
8. Black and white

Making a Pattern:
1. A pattern is a design that repeats again and again.
2. Example: circle, triangle, circle, triangle.
3. Example: red, blue, red, blue.
4. Ankara cloth and woven cloth have patterns.
5. We can stamp a pattern with a bottle top dipped in paint.

Craft Ideas:
1. Paper beads from coloured paper.
2. A paper gele or cap.
3. A collage picture with torn coloured paper.
4. A calabash drawing with patterns.

Care of Art Materials:
1. Use crayons and paints gently.
2. Do not put paint or glue in your mouth.
3. Wash your hands after art work.
4. Pack materials away after use.'),
(9, 'Music and Movement Application', '["9", "Music and Movement Application", "Nigerian instruments; singing; dancing to music", "Pupils will be able to name some Nigerian musical instruments, sing a simple song together, and dance in time to the beat.", "Instrument picture/name game; group singing; dance circle.", "Talking drum, sekere/shaker, agogo/bell pictures or real instruments, music player"]', '- **Week 9 — Music and Movement Application:** Subtopics: Nigerian instruments; singing; dancing to music. Objectives: Pupils will be able to name some Nigerian musical instruments, sing a simple song together, and dance in time to the beat. Activities: Instrument picture/name game; group singing; dance circle. Resources: Talking drum, sekere/shaker, agogo/bell pictures or real instruments, music player.', 'TOPIC: Music and Movement Application — Instruments, Singing and Dance

Meaning: Music is sounds made with voices and instruments. Application means using what we have learned — singing, playing and dancing together.

Nigerian Musical Instruments:
1. Talking drum (dundun) — a drum squeezed under the arm; its sound can rise and fall like a voice.
2. Bata drum — a drum played with hands and a stick.
3. Sekere — a gourd covered with beads; we shake it.
4. Agogo — a metal bell hit with a stick.
5. Oja — a flute played by blowing.
6. Ekwe — a hollow wooden instrument hit with sticks.
7. Shaker — we shake it to the beat.
8. Hand clapping — our hands are instruments too.

Singing Together:
1. Sing with a clear voice.
2. Listen to others so we sing together.
3. Clap to the beat while singing.
4. Examples: simple school songs, festival songs and folk songs.

Dancing to Music:
1. Listen for the beat.
2. Move your feet and body to the beat.
3. Dance in a circle with your friends.
4. Freeze when the music stops.

Note: Different parts of Nigeria have different instruments, songs and dances. All of them are part of our heritage.

Care and Safety:
1. Handle instruments gently.
2. Do not hit instruments on people.
3. Give dancers space.
4. Stop and rest if you are tired.'),
(10, 'Revision and Practical', '["10", "Revision and Practical", "Revision of Weeks 1–9; practical show", "Pupils will be able to show what they remember by dancing, acting, telling, drawing and naming.", "Practical circuit: dance, role play, story retell, draw/colour, name dress/food/festival/instrument.", "All term picture cards, props, drums/shakers, art materials"]', '- **Week 10 — Revision and Practical:** Subtopics: Revision of Weeks 1–9; practical show. Objectives: Pupils will be able to show what they remember by dancing, acting, telling, drawing and naming. Activities: Practical circuit: dance, role play, story retell, draw/colour, name dress/food/festival/instrument. Resources: All term picture cards, props, drums/shakers, art materials.', 'TOPIC: Revision and Practical

Meaning: Revision means learning again what we have learned before, so that we remember it well. Practical means showing what we can do.

Things We Learned This Term:
1. Movement and dance: walk, jump, turn, clap, stamp and freeze to the beat.
2. Role play and drama: pretending to be a person or animal with voice and face.
3. Storytelling: beginning, middle and end; stories teach good lessons.
4. Nigerian dress: agbada, dansiki, isiagu, buba, iro, gele and wrapper.
5. Nigerian foods: jollof rice, amala and ewedu, pounded yam, tuwo, akara and moi-moi.
6. Festivals: Eid, Christmas, Easter, New Yam, Durbar and Eyo.
7. Heritage and values: language, dress, food, music and stories; respect, honesty and kindness.
8. Visual arts: drawing, colouring, patterns and craft.
9. Music: talking drum, sekere, agogo and other instruments; singing and dancing together.

Practical Things We Can Show:
1. Dance simple steps to a drum beat.
2. Act a short scene with a friend.
3. Retell a short story.
4. Name Nigerian dress, foods, festivals and instruments from pictures.
5. Draw and colour a Nigerian picture with a pattern.
6. Sing a simple song and clap to the beat.

Good Manners to Remember:
1. Respect other people''s dress, food and festivals.
2. Greet elders, say please and thank you.
3. Listen, take turns and clap for your friends.
4. Handle instruments and art materials with care.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 9, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["1. Practical safety: scissors, craft tools and local materials must be child-safe and adult-supervised; check allergies (clay, paints, seeds) and sharp edges on recycled materials.\n2. Songs, dances and festival examples: school to use approved, age-appropriate repertoire and localise examples."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Drawing from observation', '["1", "Drawing from observation", "Looking carefully; shape, size, parts; drawing real objects", "Draw an object by observing its shape and parts", "Observe-and-draw real objects; compare drawing with object", "Real objects (fruit, cup, leaf), paper, pencils"]', '- **Week 1 — Drawing from observation:** Subtopics: Looking carefully; shape, size, parts; drawing real objects. Objectives: Draw an object by observing its shape and parts. Activities: Observe-and-draw real objects; compare drawing with object. Resources: Real objects (fruit, cup, leaf), paper, pencils.', 'TOPIC: Drawing What We See

Meaning: Observation is looking carefully at something. Drawing from observation is drawing a real object by looking at it, not only from imagination.

Looking Carefully:
1. Look at the whole shape first. Is it round, long, square or oval?
2. Look at the parts. A cup has a body and a handle. A leaf has a stalk and veins.
3. Look at size. Which part is big? Which part is small?
4. Look at colour and lines.

Drawing Steps:
1. Draw the big shape lightly first.
2. Add the parts in the right places.
3. Add small details: lines, spots, veins, handle.
4. Colour carefully inside the lines.

Examples of Objects to Observe:
1. An orange — round shape, stalk on top; a mango — oval shape.
2. A cup — body, handle, opening at the top.
3. A leaf — shape, stalk, middle vein and side veins.
4. A shoe — sole, top part and laces.

Importance of Observational Drawing:
1. It trains our eyes to see details.
2. Our drawings look more like the real object.
3. It helps in other subjects, like science drawing.

Care:
1. Keep pencils sharp and paper clean.
2. Do not press too hard. Light lines are easy to correct.
3. Wash hands after handling leaves or fruit used for drawing. Do not eat drawing objects unless an adult says they are clean food.'),
(2, 'Colour mixing: primary colours', '["2", "Colour mixing: primary colours", "Primary colours; secondary colours made by mixing", "Name primary colours; mix them to make secondary colours", "Paint mixing practice; colour wheel colouring", "Paints/crayons, palettes, paper"]', '- **Week 2 — Colour mixing: primary colours:** Subtopics: Primary colours; secondary colours made by mixing. Objectives: Name primary colours; mix them to make secondary colours. Activities: Paint mixing practice; colour wheel colouring. Resources: Paints/crayons, palettes, paper.', 'TOPIC: Primary Colours and Mixing Colours

Meaning: Primary colours are the colours we cannot make by mixing other colours. Mixing means putting two colours together to make a new colour.

The Primary Colours:
1. Red
2. Blue
3. Yellow

Secondary Colours Made by Mixing:
1. Red + yellow = orange.
2. Blue + yellow = green.
3. Red + blue = purple (violet).

Other Useful Mixing:
1. Adding white makes a colour lighter. Red + white = pink.
2. Adding black makes a colour darker.
3. Mixing many colours together can make brown or grey.

Examples Around Us:
1. Green leaves — blue and yellow make green.
2. Orange fruit — red and yellow make orange.
3. Purple flowers — red and blue make purple.

Importance of Colour Mixing:
1. We can make many colours from only three primary colours.
2. Our paintings become bright and beautiful.
3. We learn colour names and how colours work together.

Care:
1. Use a little paint at a time. Do not waste paint.
2. Wash brushes in water after use.
3. Do not put paint in the mouth. Wash hands after painting.
4. Wear an apron or old shirt to protect uniform.'),
(3, 'Repeating patterns in art and cloth', '["3", "Repeating patterns in art and cloth", "Pattern; repeat units; patterns on cloth", "Make a repeating pattern; identify patterns on cloth", "Stamp/print patterns; cloth pattern spotting", "Stamps, paint, cloth samples (ankara etc.)"]', '- **Week 3 — Repeating patterns in art and cloth:** Subtopics: Pattern; repeat units; patterns on cloth. Objectives: Make a repeating pattern; identify patterns on cloth. Activities: Stamp/print patterns; cloth pattern spotting. Resources: Stamps, paint, cloth samples (ankara etc.).', 'TOPIC: Patterns That Repeat

Meaning: A pattern is a design that repeats in order. A repeat unit is the small part that is repeated again and again.

Examples of Repeating Patterns:
1. Circle, triangle, circle, triangle.
2. Red dot, blue dot, red dot, blue dot.
3. Leaf, flower, leaf, flower.
4. Big line, small line, big line, small line.

Patterns on Cloth:
1. Ankara cloth has bold repeating shapes and colours.
2. Aso-oke has stripes and woven patterns.
3. Adire cloth has dyed patterns, often blue and white.
4. Lace and brocade have repeating flower and shape designs.

Making Patterns:
1. Choose a repeat unit, like a star or a leaf shape.
2. Repeat it in a row, keeping spaces even.
3. Repeat rows to cover the paper or cloth design.
4. Use two or three colours in order.

Importance of Patterns:
1. Patterns make cloth, walls, mats and pots beautiful.
2. Patterns show our culture in dress.
3. Making patterns trains careful counting and order.

Care:
1. Keep stamps and paint off clothes.
2. Wash hands after printing.
3. Handle cloth samples gently. Do not tear them.'),
(4, 'Craft and modelling with local materials', '["4", "Craft and modelling with local materials", "Local materials; modelling; simple craft", "Make a simple craft/model from local materials", "Modelling with clay; craft from safe recycled/local materials", "Clay, sticks, seeds, cartons, glue, child-safe scissors"]', '- **Week 4 — Craft and modelling with local materials:** Subtopics: Local materials; modelling; simple craft. Objectives: Make a simple craft/model from local materials. Activities: Modelling with clay; craft from safe recycled/local materials. Resources: Clay, sticks, seeds, cartons, glue, child-safe scissors.', 'TOPIC: Making Things with Local Materials

Meaning: Craft is making useful or beautiful things by hand. Modelling is shaping soft material, like clay, into objects. Local materials are materials found around us.

Examples of Local Materials:
1. Clay and mud for modelling pots and animals.
2. Sticks, raffia and palm fronds for weaving and brooms.
3. Seeds, beads and shells for necklaces and decoration.
4. Cartons, bottles and tins (clean and safe) for recycled craft.
5. Cloth pieces, wool and thread.
6. Leaves, stones and sand.

Things We Can Make:
1. Clay pot, cup, animal or fruit.
2. Paper fan or greeting card.
3. Seed necklace or bracelet.
4. Carton house, car or television model.
5. Woven mat with paper or raffia strips.

Modelling Steps:
1. Knead clay until it is soft.
2. Roll, pinch and join pieces to make the shape.
3. Smooth the surface with wet fingers.
4. Add details with a stick.
5. Leave to dry. Paint when dry if paint is available.

Importance of Craft and Modelling:
1. We use materials around us and waste less.
2. Our hands become skilful.
3. Craft can become work that earns money when we grow up.

Care and Safety:
1. Use child-safe scissors. Cut away from the body. Adults help with hard materials.
2. Do not use sharp, rusty or dirty recycled materials.
3. Wash hands after using clay, seeds or recycled materials.
4. Do not put craft materials in the mouth.'),
(5, 'Singing with rhythm; local instruments', '["5", "Singing with rhythm; local instruments", "Rhythm and beat; local instruments; singing in time", "Sing with rhythm; name and play simple local instruments", "Singing with clapping; instrument playing in turn", "Local instruments (drum, shekere, bell, flute pictures/real)"]', '- **Week 5 — Singing with rhythm; local instruments:** Subtopics: Rhythm and beat; local instruments; singing in time. Objectives: Sing with rhythm; name and play simple local instruments. Activities: Singing with clapping; instrument playing in turn. Resources: Local instruments (drum, shekere, bell, flute pictures/real).', 'TOPIC: Singing, Rhythm and Local Instruments

Meaning: Rhythm is the pattern of beats in music. A beat is the steady pulse we clap or tap to. An instrument is something we use to make musical sound.

Singing with Rhythm:
1. Listen to the beat first.
2. Clap or tap on the beat.
3. Sing words in time with the beat, not too fast or too slow.
4. Sing clearly so words can be heard.
5. Start and stop together with the group.

Local Instruments:
1. Drum — for example dundun (talking drum) and bata drum. We beat them with hands or sticks.
2. Shekere (also spelled sekere) — a gourd with beads/net outside. We shake it.
3. Agogo / metal bell — we strike it with a stick.
4. Maracas — a shaken instrument.
5. Flute — we blow into it.
6. Oja / wooden or bamboo flute types in some communities.
7. Xylophone-type instruments with wooden bars in some communities.

Note: Instruments differ by community. We respect and learn the instruments of our own and other communities.

Importance of Singing and Instruments:
1. Music makes celebrations joyful.
2. Rhythm trains listening and timing.
3. Instruments carry our culture and history.

Care:
1. Handle instruments gently. Do not drop or beat them too hard.
2. Share instruments and take turns.
3. Keep noise at a good level. Do not shout while singing.'),
(6, 'Dance steps to music', '["6", "Dance steps to music", "Steps to beat; traditional dance movements; dancing together", "Perform simple dance steps to music in time", "Dance practice in lines/circle; copy-the-step game", "Music/drum, open space"]', '- **Week 6 — Dance steps to music:** Subtopics: Steps to beat; traditional dance movements; dancing together. Objectives: Perform simple dance steps to music in time. Activities: Dance practice in lines/circle; copy-the-step game. Resources: Music/drum, open space.', 'TOPIC: Dancing to Music

Meaning: Dance is moving the body in time to music. A dance step is a movement of the feet and body that repeats with the beat.

Simple Dance Movements:
1. Step side to side on the beat.
2. March in place, lifting knees gently.
3. Turn around slowly.
4. Clap hands and stamp feet lightly in rhythm.
5. Move arms up, down and side to side.
6. Bend and rise gently.

Traditional Dance Ideas:
1. Many Nigerian dances use drums, clapping and singing.
2. Dancers often wear cultural dress.
3. Some dances tell stories or celebrate harvest, weddings and festivals.
4. Dancers move together in lines or circles.

Dancing Together:
1. Watch the beat and move in time.
2. Keep space so we do not bump others.
3. Smile and enjoy the music.
4. Start and stop with the music.

Importance of Dance:
1. Dance keeps the body fit and active.
2. Dance expresses joy and culture.
3. Dancing together teaches cooperation.

Care and Safety:
1. Dance in an open space. Remove bags and sharp objects from the floor.
2. Wear comfortable clothes and safe shoes or bare feet on a clean floor, as the school directs.
3. Stop and rest if tired or dizzy. Drink water after dancing.'),
(7, 'Role play and drama with dialogue', '["7", "Role play and drama with dialogue", "Characters; dialogue; acting a short scene", "Act a short scene speaking dialogue clearly", "Role-play in groups; short drama performance", "Simple props/costume pieces"]', '- **Week 7 — Role play and drama with dialogue:** Subtopics: Characters; dialogue; acting a short scene. Objectives: Act a short scene speaking dialogue clearly. Activities: Role-play in groups; short drama performance. Resources: Simple props/costume pieces.', 'TOPIC: Drama — Acting with Dialogue

Meaning: Drama is acting a story or scene. Role play is pretending to be a character, like a trader, teacher or doctor. Dialogue is the words characters say to one another.

Parts of a Short Drama:
1. Characters — the people or animals in the scene.
2. Setting — where the scene happens, like market, home or school.
3. Dialogue — what each character says.
4. Action — what characters do: walk, carry, greet, buy, help.
5. Ending — how the scene finishes.

Example Short Dialogue — At the Market:
1. Trader: “Good morning! Welcome to my shop.”
2. Buyer: “Good morning. How much is this mango?”
3. Trader: “It is one hundred naira.”
4. Buyer: “Thank you. Here is the money.”
5. Trader: “Thank you. Come again!”

Acting Well:
1. Speak loudly and clearly, facing the audience.
2. Use face and body to show feelings: happy, sad, surprised.
3. Listen and wait for our turn to speak.
4. Remember our lines and actions.

Importance of Drama:
1. Drama builds confidence in speaking.
2. Drama teaches good behaviour through stories.
3. Drama is fun and brings stories to life.

Care:
1. Respect other actors. Do not laugh at mistakes.
2. Use props gently. Do not fight with props.
3. Keep acting safe. No real hitting, pushing or dangerous actions.'),
(8, 'Storytelling with expression', '["8", "Storytelling with expression", "Story parts; voice and face expression; retelling", "Tell/retell a story with expression", "Story listening; retelling with actions", "Story/picture cards"]', '- **Week 8 — Storytelling with expression:** Subtopics: Story parts; voice and face expression; retelling. Objectives: Tell/retell a story with expression. Activities: Story listening; retelling with actions. Resources: Story/picture cards.', 'TOPIC: Telling Stories with Expression

Meaning: Storytelling is telling a story aloud to listeners. Expression is showing feelings with voice, face and body.

Parts of a Story:
1. Beginning — who is in the story and where it happens.
2. Middle — what happens; a problem or adventure.
3. End — how it finishes; the lesson of the story.

Telling with Expression:
1. Use a clear voice. Loud for excitement, soft for secrets or sadness.
2. Change voice for different characters.
3. Show feelings on the face: smile, surprise, worry.
4. Use hands and body actions.
5. Pause a little at exciting parts.

Examples of Stories:
1. Folk tales with animals, like Tortoise stories.
2. Stories about honesty, kindness and cleverness.
3. Stories from our community and family.

Lessons in Stories:
1. Honesty is good.
2. Kindness is rewarded.
3. Pride and greed bring trouble.
4. Hard work and patience bring success.

Importance of Storytelling:
1. Stories teach morals — good behaviour.
2. Stories keep our culture and history alive.
3. Storytelling improves speaking and listening.

Care:
1. Listen quietly when others tell stories.
2. Clap and thank the storyteller.
3. Do not mock a storyteller who forgets a part.'),
(9, 'Nigerian dress, foods and festivals compared', '["9", "Nigerian dress, foods and festivals compared", "Dress, foods, festivals of different peoples; respect", "Compare dress, foods and festivals; show respect for all", "Picture sorting by people/region; cultural show-and-tell", "Dress/food/festival pictures"]', '- **Week 9 — Nigerian dress, foods and festivals compared:** Subtopics: Dress, foods, festivals of different peoples; respect. Objectives: Compare dress, foods and festivals; show respect for all. Activities: Picture sorting by people/region; cultural show-and-tell. Resources: Dress/food/festival pictures.', 'TOPIC: Dress, Foods and Festivals of Nigerian Peoples

Meaning: To compare is to look at how things are the same and how they are different. Nigeria has many peoples with different dress, foods and festivals. All are Nigerian and worthy of respect.

Dress Compared:
1. Yoruba: agbada, buba and iro, gele (head tie), fila (cap), aso-oke.
2. Hausa/Fulani: babban riga, kaftan, caps; colourful embroidery. Hijab is worn by many Muslim women across Nigeria.
3. Igbo: isiagu top, wrapper, coral beads, caps.
4. South-South peoples: wrappers, blouses, coral beads and head ties in many styles.

Foods Compared:
1. Yoruba: amala and ewedu, efo riro, akara.
2. Hausa: tuwo, miyan kuka, suya.
3. Igbo: ofe nsala, okpa, abacha.
4. South-South: banga soup, starch, fisherman soup.
5. Eaten in many places: jollof rice, beans, yam, garri/eba.

Festivals Compared:
1. Eid-el-Fitr and Eid-el-Kabir — Muslim festivals across Nigeria.
2. Christmas and Easter — Christian festivals across Nigeria.
3. New Yam Festival — harvest thanksgiving in Igbo and some other communities.
4. Durbar — horse-riding festival in many northern cities.
5. Osun-Osogbo, Eyo and other local cultural festivals.

Same and Different:
1. Same: we all celebrate, wear fine dress, eat special food and gather with family.
2. Different: dress styles, foods, languages and festival activities differ by people and religion.
3. Same: we are all Nigerians.

Importance of Comparing Cultures:
1. We learn about one another.
2. We respect differences and avoid mockery.
3. Unity grows when we understand one another.'),
(10, 'Revision and practical challenge (exhibition/performance)', '["10", "Revision and practical challenge (exhibition/performance)", "Weeks 1–9 applied; simple exhibition/performance", "Show artwork and perform song/dance/drama/story", "Class exhibition; group performance", "Term artworks, instruments, props"]', '- **Week 10 — Revision and practical challenge (exhibition/performance):** Subtopics: Weeks 1–9 applied; simple exhibition/performance. Objectives: Show artwork and perform song/dance/drama/story. Activities: Class exhibition; group performance. Resources: Term artworks, instruments, props.', 'TOPIC: Revision — Showing What We Made and Learned

Meaning: An exhibition is showing artworks for people to see. A performance is singing, dancing, acting or storytelling before an audience.

Visual Arts Revision:
1. Draw an object from observation.
2. Mix primary colours to make secondary colours.
3. Make a repeating pattern.
4. Show craft and models made from local materials.

Music, Dance and Drama Revision:
1. Sing with rhythm and play local instruments.
2. Perform dance steps to music.
3. Act a short drama with dialogue.
4. Tell a story with expression.

Culture Revision:
1. Name dress, foods and festivals of Nigerian peoples.
2. Say how they are same and different.
3. Show respect for every culture.

Challenge Points:
1. Exhibit one best artwork neatly with name label.
2. Perform in a group: song, dance, drama or story.
3. Explain one artwork: what it is, colours/pattern/materials used.

Care:
1. Handle exhibited works gently.
2. Clap for performers. Do not laugh at mistakes.
3. Tidy the exhibition space after.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 9, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Drawing from observation with shading', '["1", "Drawing from observation with shading", "Observing shape, size, parts; light and dark shading", "Draw a real object and shade light/dark parts", "Observe-and-draw; shading practice", "Real objects, pencils, paper, erasers"]', '- **Week 1 — Drawing from observation with shading:** Subtopics: Observing shape, size, parts; light and dark shading. Objectives: Draw a real object and shade light/dark parts. Activities: Observe-and-draw; shading practice. Resources: Real objects, pencils, paper, erasers.', 'TOPIC: Drawing and Shading

Meaning: Drawing from observation means looking carefully at a real object and drawing what we see. Shading means making some parts dark and some parts light to show shape.

Looking Carefully:
1. Look at the shape of the object — round, square, long or short.
2. Look at the size — big or small.
3. Look at the parts — for example, a cup has a body and a handle.
4. Look at where light falls and where shadow is dark.

Shading:
1. Press the pencil lightly for light parts.
2. Press harder or shade many lines for dark parts.
3. Shade in one direction neatly.
4. Leave the brightest part white or very light.

Examples:
1. A mango: round shape, light on one side, dark shadow on the other side.
2. A cup: body, handle, dark inside the top.
3. A leaf: middle line, veins, light and dark green parts.

Care:
1. Hold pencils safely. Do not point pencils at others.
2. Keep drawings neat and clean.
3. Respect other pupils'' artwork.'),
(2, 'Colour mixing: secondary colours and colour families', '["2", "Colour mixing: secondary colours and colour families", "Secondary colours; warm/cool colours", "Mix secondary colours; sort warm and cool colours", "Paint mixing; colour-family sorting", "Paints/crayons, palettes, paper"]', '- **Week 2 — Colour mixing: secondary colours and colour families:** Subtopics: Secondary colours; warm/cool colours. Objectives: Mix secondary colours; sort warm and cool colours. Activities: Paint mixing; colour-family sorting. Resources: Paints/crayons, palettes, paper.', 'TOPIC: Secondary Colours; Warm and Cool Colours

Meaning: Primary colours are red, blue and yellow. Secondary colours are made by mixing two primary colours. Colour families group colours that feel warm or cool.

Secondary Colours:
1. Red + yellow = orange.
2. Blue + yellow = green.
3. Red + blue = purple.

Warm Colours:
1. Red, orange and yellow are warm colours.
2. Warm colours remind us of sun, fire and heat.

Cool Colours:
1. Blue, green and violet (purple) are cool colours.
2. Cool colours remind us of water, sky, leaves and shade.

Uses of Colour:
1. Colours make drawings, clothes and rooms beautiful.
2. Artists choose warm or cool colours to show feelings.
3. Nigerian cloth, like ankara and aso-oke, uses bright, beautiful colours.

Care:
1. Mix paints neatly. Do not waste paint.
2. Wash brushes and hands after painting.
3. Do not put paint in your mouth. Use non-toxic child paints in a ventilated room.'),
(3, 'Pattern design and simple printing', '["3", "Pattern design and simple printing", "Pattern design; repeat units; simple printing", "Design a pattern and print it repeatedly", "Stamp/leaf printing; pattern design", "Stamps, leaves, paint, paper/cloth"]', '- **Week 3 — Pattern design and simple printing:** Subtopics: Pattern design; repeat units; simple printing. Objectives: Design a pattern and print it repeatedly. Activities: Stamp/leaf printing; pattern design. Resources: Stamps, leaves, paint, paper/cloth.', 'TOPIC: Pattern Design and Printing

Meaning: A pattern is a design that repeats. Pattern design means creating our own repeating design. Printing means pressing a stamp or object with paint onto paper or cloth to make a pattern.

Parts of a Pattern:
1. The repeat unit — the small shape or design that repeats.
2. Rows or lines where the unit repeats.
3. Spaces between repeats, kept even.

Examples of Patterns:
1. Ankara cloth patterns.
2. Patterns on mats, baskets and pottery.
3. Leaf prints, bottle-top prints and hand prints.
4. Geometric patterns of circles, triangles and squares.

Simple Printing:
1. Put paint on the stamp, leaf or object.
2. Press it firmly on paper or cloth.
3. Lift it gently.
4. Repeat in rows to make a pattern.

Importance:
1. Patterns decorate cloth, homes and artworks.
2. Pattern making teaches careful counting and spacing.
3. Nigerian patterns show our culture and creativity.

Care:
1. Use paint neatly. Protect clothes and tables.
2. Wash hands after printing.
3. Use child-safe tools only. Avoid thorny leaves or leaves with irritating sap for printing.'),
(4, 'Weaving and modelling with local materials', '["4", "Weaving and modelling with local materials", "Weaving strips; modelling; local materials", "Weave a simple mat pattern; model an object", "Paper/strip weaving; clay modelling", "Paper strips, raffia/mat strips, clay"]', '- **Week 4 — Weaving and modelling with local materials:** Subtopics: Weaving strips; modelling; local materials. Objectives: Weave a simple mat pattern; model an object. Activities: Paper/strip weaving; clay modelling. Resources: Paper strips, raffia/mat strips, clay.', 'TOPIC: Weaving and Modelling

Meaning: Weaving means passing strips over and under one another to make a mat or cloth. Modelling means shaping soft material, like clay, into objects. Local materials are materials found around us.

Examples of Local Materials:
1. Raffia, palm leaves and mat strips.
2. Clay from the ground.
3. Sticks, seeds, shells and stones.
4. Cartons, bottles and other safe recycled materials.

Weaving:
1. Lay strips side by side in one direction.
2. Pass another strip over one, under the next, over, under.
3. Push strips together gently to make the weaving tight.
4. Weaving is used for mats, baskets, hats and cloth like aso-oke.

Modelling:
1. Roll, pinch and press clay to make shapes.
2. Join parts carefully with wet clay.
3. Model objects like pots, animals, fruits or houses.
4. Let clay models dry in a safe place.

Importance:
1. Weaving and modelling preserve Nigerian craft skills.
2. Crafts can be sold to earn money.
3. Making things with our hands builds patience and creativity.

Safety:
1. Use child-safe scissors only, with adult supervision.
2. Do not put clay or small seeds in your mouth.
3. Wash hands after craft work. Ground clay must be clean and screened by an adult before use.'),
(5, 'Call-and-response singing; local instruments in time', '["5", "Call-and-response singing; local instruments in time", "Call and response; rhythm; local instruments", "Sing call-and-response songs in time; play simple instruments", "Group singing; instrument playing in turn", "Local instruments (drum, shekere, bell)"]', '- **Week 5 — Call-and-response singing; local instruments in time:** Subtopics: Call and response; rhythm; local instruments. Objectives: Sing call-and-response songs in time; play simple instruments. Activities: Group singing; instrument playing in turn. Resources: Local instruments (drum, shekere, bell).', 'TOPIC: Call-and-Response Songs and Local Instruments

Meaning: In call-and-response singing, a leader sings a line (the call) and the group sings back (the response). Local instruments are musical instruments made and used in our communities.

Call and Response:
1. The leader sings the call clearly.
2. The group listens carefully.
3. The group sings the response together, in time.
4. Call-and-response is used in work songs, celebration songs and school songs.

Examples of Local Instruments:
1. Drum — beaten with hands or sticks; gives deep rhythm.
2. Shekere — a gourd covered with beads; shaken to make rhythm.
3. Bell (agogo) — struck to keep time.
4. Flute — blown to make melody.
5. Talking drum — squeezed and beaten to change pitch.

Rhythm:
1. Rhythm is the pattern of beats in music.
2. Clap, stamp or play instruments on the beat.
3. Listen to others so the music stays together.

Care:
1. Handle instruments gently.
2. Do not play instruments too loudly near ears.
3. Return instruments after use. Do not share blown instruments like flutes.'),
(6, 'Traditional dance steps in formation', '["6", "Traditional dance steps in formation", "Steps to beat; lines/circle formation; dancing together", "Perform traditional dance steps in formation", "Dance practice in lines/circle", "Music/drum, open space"]', '- **Week 6 — Traditional dance steps in formation:** Subtopics: Steps to beat; lines/circle formation; dancing together. Objectives: Perform traditional dance steps in formation. Activities: Dance practice in lines/circle. Resources: Music/drum, open space.', 'TOPIC: Traditional Dance in Formation

Meaning: Traditional dance is dance from our culture, performed at festivals and celebrations. Formation means the shape dancers make together, like lines or a circle.

Dance Formations:
1. Lines — dancers stand in straight rows.
2. Circle — dancers stand round, facing the centre or holding hands where suitable.
3. Pairs — two dancers move together.
4. Dancers keep spacing so nobody is pushed.

Dance Steps:
1. Step to the beat of the drum or music.
2. Move feet, arms and body gracefully.
3. Copy the leader''s steps carefully.
4. Smile and show joy in the dance.
5. Traditional dances differ across Nigeria.

Importance:
1. Dance preserves our culture.
2. Dance exercises the body and makes us fit.
3. Dancing together teaches cooperation.

Safety:
1. Dance in a clear, open space.
2. Warm up before dancing.
3. Rest and drink water when tired.
4. Do not push other dancers. Do not dance on a wet or slippery floor.'),
(7, 'Drama: character and dialogue', '["7", "Drama: character and dialogue", "Characters; dialogue; acting a short scene", "Act a character speaking dialogue clearly", "Role-play in groups; short drama performance", "Simple props/costume pieces"]', '- **Week 7 — Drama: character and dialogue:** Subtopics: Characters; dialogue; acting a short scene. Objectives: Act a character speaking dialogue clearly. Activities: Role-play in groups; short drama performance. Resources: Simple props/costume pieces.', 'TOPIC: Drama, Character and Dialogue

Meaning: Drama is acting a story. A character is a person or animal in the story. Dialogue is the words characters say to one another.

Parts of Drama:
1. Characters — who is in the story.
2. Dialogue — what characters say.
3. Action — what characters do.
4. Setting — where the story happens.
5. Lesson — what the story teaches.

Acting Well:
1. Speak clearly and loudly enough for the audience to hear.
2. Use face and body to show feelings — happy, sad, surprised, afraid.
3. Listen to other characters and wait for your turn to speak.
4. Stay in character until the scene ends.
5. Bow or say thank you at the end.

Examples:
1. A market scene: buyer and seller dialogue.
2. A family scene: parents and children talking about school.
3. An animal story: tortoise and other animals speaking.

Care:
1. Use props safely. Do not hit others with props.
2. Respect actors. Clap politely after performance.
3. Use kind words in dialogue.'),
(8, 'Storytelling with expression and simple proverbs', '["8", "Storytelling with expression and simple proverbs", "Story parts; expression; proverbs and lessons", "Tell a story with expression; say a proverb and its lesson", "Story listening/retelling; proverb matching", "Story/picture cards, proverb cards"]', '- **Week 8 — Storytelling with expression and simple proverbs:** Subtopics: Story parts; expression; proverbs and lessons. Objectives: Tell a story with expression; say a proverb and its lesson. Activities: Story listening/retelling; proverb matching. Resources: Story/picture cards, proverb cards.', 'TOPIC: Storytelling and Proverbs

Meaning: Storytelling is telling a story to listeners. Expression means using voice and face to show feelings. A proverb is a short wise saying that teaches a lesson.

Parts of a Story:
1. Beginning — who is in the story and where it happens.
2. Middle — what happens; a problem may come.
3. End — how the problem is solved; the lesson.

Telling a Story Well:
1. Speak clearly and slowly enough for listeners to follow.
2. Change your voice for different characters.
3. Use face and hand movements to show feelings and actions.
4. Look at your listeners.
5. End with the lesson of the story.

Examples of Proverbs and Lessons:
1. "Slow and steady wins the race." — Patience and steady work bring success.
2. "Honesty is the best policy." — Always tell the truth.
3. "A stitch in time saves nine." — Fix small problems early before they grow.
4. Nigerian proverbs in Yoruba and other languages also teach wisdom.

Importance:
1. Stories teach lessons and preserve culture.
2. Proverbs make us wise.
3. Storytelling builds speaking and listening skills.'),
(9, 'Nigerian dress, foods and festivals across regions', '["9", "Nigerian dress, foods and festivals across regions", "Dress, foods, festivals by region; respect", "Compare dress, foods and festivals across regions", "Picture sorting by region; cultural show-and-tell", "Dress/food/festival pictures"]', '- **Week 9 — Nigerian dress, foods and festivals across regions:** Subtopics: Dress, foods, festivals by region; respect. Objectives: Compare dress, foods and festivals across regions. Activities: Picture sorting by region; cultural show-and-tell. Resources: Dress/food/festival pictures.', 'TOPIC: Dress, Foods and Festivals of Nigerian Regions

Meaning: Nigeria has many peoples in different regions. Dress, foods and festivals differ across regions, and all are part of our rich culture.

Examples of Dress:
1. South-west (Yoruba): agbada, buba and iro, gele, aso-oke, fila cap.
2. South-east (Igbo): isiagu top, wrapper, head tie, coral beads.
3. North (Hausa-Fulani): babban riga, hijab, caps.
4. South-south: wrapper, blouse, coral beads and traditional hats.

Examples of Foods:
1. South-west: amala and ewedu, efo riro, akara.
2. South-east: ofe nsala, abacha, ukwa.
3. North: tuwon shinkafa, miyan kuka, suya.
4. South-south: banga soup, edikang ikong, seafood dishes.

Examples of Festivals:
1. Osun-Osogbo Festival in the south-west.
2. New Yam Festival in the south-east.
3. Durbar (Hawan Sallah) in northern cities, held after Eid celebrations.
4. Boat regattas and cultural festivals in the south-south.

Respect:
1. Respect every region''s dress, food and festivals.
2. Do not mock another people''s culture.
3. Learn from one another and celebrate unity in diversity.'),
(10, 'Revision and practical challenge (exhibition/performance)', '["10", "Revision and practical challenge (exhibition/performance)", "Weeks 1–9 applied", "Show artwork and perform song/dance/drama/story", "Class exhibition; group performance", "Term artworks, instruments, props"]', '- **Week 10 — Revision and practical challenge (exhibition/performance):** Subtopics: Weeks 1–9 applied. Objectives: Show artwork and perform song/dance/drama/story. Activities: Class exhibition; group performance. Resources: Term artworks, instruments, props.', 'TOPIC: Revision, Exhibition and Performance

Meaning: An exhibition is showing artworks for people to see. A performance is singing, dancing, acting or storytelling for an audience.

Things to Remember:
1. Draw from observation and shade light and dark parts.
2. Secondary colours: orange, green and purple; warm and cool colour families.
3. Design patterns and print them in repeats.
4. Weave strips over and under; model with clay and local materials.
5. Sing call-and-response in time with local instruments.
6. Dance traditional steps in formation.
7. Act characters with clear dialogue.
8. Tell stories with expression; proverbs teach lessons.
9. Respect dress, foods and festivals across Nigerian regions.

Exhibition and Performance:
1. Display drawings, patterns, weaving and models neatly.
2. Perform songs, dance, drama and storytelling for the class or school.
3. Clap politely for performers.
4. Care for artworks and instruments after the show.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 9, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Drawing: shading, texture and perspective', '["1", "Drawing: shading, texture and perspective", "Shade drawings; show near/far with size", "Still-life drawing with shading", "Pencils, paper, objects (cup, fruit)"]', '- **Week 1 — Drawing: shading, texture and perspective:** Light/shadow shading, texture marks, overlapping and size for distance. Activities: Still-life drawing with shading. Resources: Pencils, paper, objects (cup, fruit).', 'TOPIC: Drawing: shading, texture and perspective

Meaning: Drawing uses lines and shading to show objects. Shading makes drawings look solid and real.

Shading and texture:
1. Light parts: shade lightly or leave white. Dark parts: shade heavily.
2. Texture shows surface feel: rough bark, smooth bottle, soft cloth — use dots, lines, cross-hatching.
3. Blend pencil gently with finger or tissue for smooth tones.

Near and far (perspective idea):
1. Objects near us look bigger and lower on the page.
2. Objects far away look smaller and higher, near the horizon line.
3. Overlapping: near objects cover part of far objects.

Practice ideas:
1. Draw a cup and orange with shadow.
2. Draw houses on a street getting smaller into distance.'),
(2, 'Colour theory: warm, cool, tint and shade', '["2", "Colour theory: warm, cool, tint and shade", "Mix tints/shades; identify warm/cool colours", "Paint mixing practice", "Poster colours, brushes, paper, water"]', '- **Week 2 — Colour theory: warm, cool, tint and shade:** Colour wheel revision, warm/cool, tint (add white), shade (add black), harmony. Activities: Paint mixing practice. Resources: Poster colours, brushes, paper, water.', 'TOPIC: Colour theory: warm, cool, tint and shade

Meaning: Colours create feelings and beauty in art. Artists mix colours to get many more colours.

Warm and cool colours:
1. Warm: red, orange, yellow — like fire and sun.
2. Cool: blue, green, purple — like water and shade.
3. Warm colours come forward; cool colours go back in a picture.

Tint and shade:
1. Tint: colour + white makes it lighter (pink is tint of red).
2. Shade: colour + black makes it darker (maroon is shade of red).
3. Mix small amounts at a time; test on scrap paper.

Care:
1. Wash brushes; cover paints; wear apron/old cloth.
2. Do not taste paint; wash hands after painting.'),
(3, 'Printmaking: patterns from stamps and leaves', '["3", "Printmaking: patterns from stamps and leaves", "Make prints with stamps/leaves in pattern", "Leaf/stamp printing on paper/cloth", "Leaves, foam/potato stamps, paint, paper"]', '- **Week 3 — Printmaking: patterns from stamps and leaves:** Printmaking, stamp making, repeat pattern, printing on paper/cloth. Activities: Leaf/stamp printing on paper/cloth. Resources: Leaves, foam/potato stamps, paint, paper.', 'TOPIC: Printmaking: patterns from stamps and leaves

Meaning: Printmaking is making pictures by pressing a painted surface onto paper or cloth. One stamp can print many times.

Making prints:
1. Paint the stamp/leaf evenly; press firmly; lift straight up.
2. Leaves: paint the veiny side for clear print.
3. Foam or potato stamps: adult cuts shapes; pupils print.

Pattern:
1. Repeat shapes in rows, alternating colours or turning the stamp.
2. Leave even spaces for neat pattern.
3. Printed cloth can become wrapping paper, cards or table cloth.

Care and safety:
1. Cutting tools are for adults or used with close guidance.
2. Clean stamps and tables after work.'),
(4, 'Sculpture and modelling: form in 3-D', '["4", "Sculpture and modelling: form in 3-D", "Model a figure/object with clay or papier-mâché", "Clay modelling; papier-mâché bowls", "Clay/plasticine, newspaper, glue/starch, paint"]', '- **Week 4 — Sculpture and modelling: form in 3-D:** Sculpture meaning, modelling, joining parts, drying and painting. Activities: Clay modelling; papier-mâché bowls. Resources: Clay/plasticine, newspaper, glue/starch, paint.', 'TOPIC: Sculpture and modelling: form in 3-D

Meaning: Sculpture is art you can walk around and touch; it has height, width and depth (3-D).

Modelling with clay:
1. Knead clay until soft; roll balls, coils and slabs.
2. Join parts by scratching surfaces and adding wet clay (slip).
3. Model animals, pots, fruits or human figures with details.

Papier-mâché:
1. Tear newspaper strips; dip in glue/starch paste; layer over a mould (bowl/balloon).
2. Dry fully, remove mould, paint and decorate.
3. Many thin layers are stronger than one thick layer.

Care:
1. Keep clay covered so it does not dry out.
2. Wash hands after modelling; clean tables.'),
(5, 'Textile craft: tie-dye and simple weaving', '["5", "Textile craft: tie-dye and simple weaving", "Make tie-dye cloth; weave paper strips", "Tie-dye with adult help; paper weaving", "White cloth, dyes (adult), string, coloured paper strips"]', '- **Week 5 — Textile craft: tie-dye and simple weaving:** Textile meaning, tie-dye steps, weaving warp/weft idea with paper. Activities: Tie-dye with adult help; paper weaving. Resources: White cloth, dyes (adult), string, coloured paper strips.', 'TOPIC: Textile craft: tie-dye and simple weaving

Meaning: Textiles are cloth materials. Nigerians make beautiful cloth by weaving and dyeing, e.g. aso-oke and adire.

Tie-dye / adire idea:
1. Tie cloth tightly with string in patterns; dye colours untied parts.
2. Untie after drying to reveal white patterns.
3. Dyeing uses hot water/chemicals: adults handle dye; pupils tie and observe.

Weaving with paper:
1. Warp: strips standing up-down. Weft: strips woven over-under across.
2. Push weft strips close for tight weaving; glue edges.
3. Real weaving on looms makes aso-oke, mats and baskets.

Respect craft:
1. Value handmade cloth; learn from local weavers/dyers.
2. Keep dyed cloth away from food areas; wash hands.'),
(6, 'Music: rhythm, notation and local instruments', '["6", "Music: rhythm, notation and local instruments", "Clap rhythms; read simple notation; name instruments", "Rhythm clapping; instrument identification", "Local instruments/pictures, rhythm cards"]', '- **Week 6 — Music: rhythm, notation and local instruments:** Beat/rhythm, note values (semibreve to crotchet idea), Nigerian instruments families. Activities: Rhythm clapping; instrument identification. Resources: Local instruments/pictures, rhythm cards.', 'TOPIC: Music: rhythm, notation and local instruments

Meaning: Music is organised sound. Rhythm is the pattern of long and short sounds in music.

Rhythm and notation (simple):
1. Beat: steady pulse we clap or march to.
2. Long sounds and short sounds make rhythm patterns.
3. Written notes show length: whole note (4 beats), half note (2 beats), quarter note (1 beat) in simple time.

Nigerian instruments:
1. Drums: talking drum (dundun), bata, omele — beaten.
2. Shakers/rattles: sekere, ichaka — shaken.
3. Wind: flute, kakaki trumpet — blown. Strings: goje, guitar — plucked/bowed.
4. Handle instruments gently; return them after use.

Singing:
1. Sing with correct pitch, clear words and expression.
2. Listen to others to stay together in time.'),
(7, 'Dance: cultural dance steps and formations', '["7", "Dance: cultural dance steps and formations", "Perform cultural dance steps in formation", "Dance practice with drums/music", "Drums/music, open space"]', '- **Week 7 — Dance: cultural dance steps and formations:** Cultural dances of Nigerian peoples, steps, formations, costume respect. Activities: Dance practice with drums/music. Resources: Drums/music, open space.', 'TOPIC: Dance: cultural dance steps and formations

Meaning: Dance is moving the body to music to express joy, story or celebration. Every Nigerian people has cultural dances.

Examples:
1. Bata dance (Yoruba): energetic steps to bata drums.
2. Atilogwu (Igbo): acrobatic, lively dance.
3. Koroso (Hausa): graceful steps and hand movements.
4. Swange (Tiv), Ekombi (Efik/Ibibio) and many others.

Formations and steps:
1. Lines, circles and pairs make formations.
2. Steps follow drum beats; start and stop together.
3. Keep spacing; watch others to avoid collisions.

Respect:
1. Wear/ handle cultural costumes with respect.
2. Appreciate dances of other peoples; do not mock them.'),
(8, 'Drama: script, dialogue and stage acting', '["8", "Drama: script, dialogue and stage acting", "Act a short scripted scene with dialogue", "Group drama performance", "Simple props/costumes, script cards"]', '- **Week 8 — Drama: script, dialogue and stage acting:** Drama parts, script/dialogue, voice/expression, stage manners. Activities: Group drama performance. Resources: Simple props/costumes, script cards.', 'TOPIC: Drama: script, dialogue and stage acting

Meaning: Drama is acting a story before an audience. A script is the written words and actions of a play.

Parts of drama:
1. Characters: people/animals in the play. Dialogue: words they speak.
2. Stage directions tell actors where to move and how to feel.
3. Props are objects used on stage; costumes are clothes actors wear.

Acting well:
1. Speak loudly and clearly; face the audience.
2. Use face, voice and body to show feelings.
3. Listen for your cue; do not talk over others.

Audience manners:
1. Sit quietly, watch and clap at the end.
2. Encourage performers kindly.'),
(9, 'Nigerian art heritage and crafts', '["9", "Nigerian art heritage and crafts", "Name art traditions/crafts and materials", "Heritage craft matching; craft display", "Picture cards, craft samples"]', '- **Week 9 — Nigerian art heritage and crafts:** Benin bronzes, Ife art, Nok terracotta, calabash, beadwork, leather, pottery. Activities: Heritage craft matching; craft display. Resources: Picture cards, craft samples.', 'TOPIC: Nigerian art heritage and crafts

Meaning: Nigeria has rich art heritage from ancient times to today. Crafts use skill to make useful and beautiful things.

Art traditions:
1. Nok terracotta heads: very old clay sculptures (central Nigeria).
2. Ife bronze and terracotta art and Benin bronze plaques: famous ancient art (bronze is metal; terracotta is baked clay).
3. Igbo-Ukwu bronzes: detailed ancient metal works.

Crafts today:
1. Pottery: clay pots, bowls. Calabash carving and decoration.
2. Beadwork, leather work (bags, shoes), wood carving (masks, stools).
3. Weaving/dyeing: aso-oke, adire, mats, baskets.

Valuing heritage:
1. Buy/support local crafts; learn skills from artisans.
2. Protect old artworks; they belong to our history.'),
(10, 'Revision: exhibition and performance', '["10", "Revision: exhibition and performance", "Present art/music/dance/drama work", "Class exhibition and performance", "All term works/instruments"]', '- **Week 10 — Revision: exhibition and performance:** Revision of Weeks 1–9. No new topic. Activities: Class exhibition and performance. Resources: All term works/instruments.', 'TOPIC: Revision: exhibition and performance

Meaning: An exhibition displays artworks for people to see. A performance presents music, dance or drama to an audience.

What we learned:
1. Drawing/shading, colour, printmaking, sculpture, textiles.
2. Music rhythm/instruments, cultural dance, drama.
3. Nigerian art heritage and crafts.

Presenting work:
1. Arrange artworks neatly with names/titles.
2. Perform with confidence; thank the audience.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 9, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Drawing: proportion, portrait and still life', '["1", "Drawing: proportion, portrait and still life", "Draw portraits/still life with proportion, shading and observation", "Observational drawing of objects; portrait sketching", "Pencils, erasers, drawing paper, objects for still life"]', '- **Week 1 — Drawing: proportion, portrait and still life:** Drawing is making pictures with lines and shading. Proportion is the correct size relationship between parts of a drawing. Coverage: Proportion and observation; Shading and finish. Activities: Observational drawing of objects; portrait sketching. Resources: Pencils, erasers, drawing paper, objects for still life.', 'TOPIC: Drawing: proportion, portrait and still life

Meaning: Drawing is making pictures with lines and shading. Proportion is the correct size relationship between parts of a drawing.

Proportion and observation:
1. Measure with the eye/pencil: compare head size to body, width to height of objects.
2. A face: eyes are about halfway down the head; nose and mouth divide the lower half.
3. Still life is drawing arranged objects (fruit, bottle, cup) exactly as observed.
4. Look more at the object than at the paper; draw light guide lines first.

Shading and finish:
1. Shading shows light and shadow and makes drawings look solid (3-D).
2. Use hatching (lines), cross-hatching and blending; keep the lightest part for highlights.
3. Foreground objects are bigger/lower; background objects smaller/higher.
4. Sign finished work and keep drawings in a portfolio.'),
(2, 'Painting: colour harmony and painting techniques', '["2", "Painting: colour harmony and painting techniques", "Mix harmonious colours and use painting techniques", "Colour-wheel mixing; wash/dry-brush painting", "Poster/water colours, brushes, palettes, paper"]', '- **Week 2 — Painting: colour harmony and painting techniques:** Painting is applying colour with brushes or other tools. Colour harmony is choosing colours that look pleasing together. Coverage: Colour harmony; Painting techniques. Activities: Colour-wheel mixing; wash/dry-brush painting. Resources: Poster/water colours, brushes, palettes, paper.', 'TOPIC: Painting: colour harmony and painting techniques

Meaning: Painting is applying colour with brushes or other tools. Colour harmony is choosing colours that look pleasing together.

Colour harmony:
1. Primary colours: red, blue, yellow; secondary: orange, green, purple (mixed from primaries).
2. Complementary colours are opposite on the colour wheel (red–green, blue–orange, yellow–purple) and make each other stand out.
3. Warm colours (red, orange, yellow) feel hot/near; cool colours (blue, green, purple) feel calm/far.
4. Tints add white, shades add black, tones add grey to dull/darken a colour.

Painting techniques:
1. Wash: thin watery colour for backgrounds/skies.
2. Dry brush: little paint for texture (grass, hair, bark).
3. Stippling: dots of colour; splattering only with permission and covered tables.
4. Wash brushes, protect clothes/tables, and let paintings dry flat.'),
(3, 'Printmaking: relief printing and repeated patterns', '["3", "Printmaking: relief printing and repeated patterns", "Make relief prints and repeated pattern designs", "Carved/built stamp printing; pattern repeats on paper/fabric", "Foam/card stamps, soft lino/foam sheets, blunt cutting tools (adult-supervised), paint/ink, rollers, paper/fabric"]', '- **Week 3 — Printmaking: relief printing and repeated patterns:** Printmaking is making many copies of an image from a prepared surface (block/stamp). In relief printing, the raised parts print and the cut-away parts stay blank. Coverage: Relief printing; Repeated patterns. Activities: Carved/built stamp printing; pattern repeats on paper/fabric. Resources: Foam/card stamps, soft lino/foam sheets, blunt cutting tools (adult-supervised), paint/ink, rollers, paper/fabric.', 'TOPIC: Printmaking: relief printing and repeated patterns

Meaning: Printmaking is making many copies of an image from a prepared surface (block/stamp). In relief printing, the raised parts print and the cut-away parts stay blank.

Relief printing:
1. Design boldly: fine lines may not print clearly; remember prints reverse the design (mirror image).
2. Build stamps from foam, cardboard, leaves or carved soft material (adult help for cutting tools).
3. Roll/print paint evenly, press firmly without sliding, lift carefully.
4. Test print first, then improve ink amount and pressure.

Repeated patterns:
1. Repeat motifs in rows, half-drop or rotation to cover a surface evenly.
2. Patterns decorate fabrics, wrappers, tiles, books and walls.
3. Use two/three harmonious colours and keep spacing regular.
4. Nigerian textile patterns often use symbols with meanings; respect cultural designs.'),
(4, 'Sculpture: clay modelling and assemblage', '["4", "Sculpture: clay modelling and assemblage", "Model clay forms and create assemblage sculpture", "Clay pinch/coil modelling; assemblage from safe recycled materials", "Clay/plasticine, modelling tools, recycled materials, glue"]', '- **Week 4 — Sculpture: clay modelling and assemblage:** Sculpture is 3-D art that has height, width and depth. Modelling shapes soft material; assemblage joins found/recycled objects into art. Coverage: Clay modelling; Assemblage and form. Activities: Clay pinch/coil modelling; assemblage from safe recycled materials. Resources: Clay/plasticine, modelling tools, recycled materials, glue.', 'TOPIC: Sculpture: clay modelling and assemblage

Meaning: Sculpture is 3-D art that has height, width and depth. Modelling shapes soft material; assemblage joins found/recycled objects into art.

Clay modelling:
1. Pinch pots: press thumb into a clay ball and pinch walls evenly.
2. Coil pots: roll clay ropes, stack and smooth joins.
3. Score (scratch) and slip (watery clay ''glue'') joins so parts stick firmly.
4. Dry clay slowly away from direct sun to reduce cracks; finished pieces are fragile.

Assemblage and form:
1. Join boxes, bottles, wire (adult help), fabric and natural materials to build figures/objects.
2. Balance, strength and neat joining matter; heavy parts go at the base.
3. Sculpture can be realistic (looks real) or abstract (shapes/feelings).
4. Use only clean, safe materials; keep glue off skin/eyes, bend/cover sharp wire ends (adult help), avoid breathing clay dust, and wash hands after work.'),
(5, 'Textile craft: batik, weaving and simple embroidery', '["5", "Textile craft: batik, weaving and simple embroidery", "Explain batik/weaving and sew simple embroidery stitches", "Paper weaving; embroidery stitches on fabric; batik demonstration (adult-led)", "Paper strips, fabric, needles/thread (supervised), dye/wax demonstration materials"]', '- **Week 5 — Textile craft: batik, weaving and simple embroidery:** Textiles are cloth and items made from fibres. Weaving interlaces warp (lengthwise) and weft (crosswise) threads; batik uses wax to resist dye on cloth. Coverage: Weaving and batik; Simple embroidery. Activities: Paper weaving; embroidery stitches on fabric; batik demonstration (adult-led). Resources: Paper strips, fabric, needles/thread (supervised), dye/wax demonstration materials.', 'TOPIC: Textile craft: batik, weaving and simple embroidery

Meaning: Textiles are cloth and items made from fibres. Weaving interlaces warp (lengthwise) and weft (crosswise) threads; batik uses wax to resist dye on cloth.

Weaving and batik:
1. Paper weaving: over-under-over pattern makes a mat/design; keep strips tight and even.
2. Looms weave cloth; Nigerian examples include aso-oke (Yoruba) and akwete cloth (Igbo).
3. Batik steps (adult-led, hot wax/dye): draw design, apply melted wax, dye cloth, remove wax to reveal pattern.
4. Tie-dye folds/ties cloth before dyeing to create patterns.

Simple embroidery:
1. Running stitch: in-out-in-out in a line; back stitch makes a solid line.
2. Cross stitch makes X shapes for patterns/pictures.
3. Thread needle, knot thread end, sew on lines, keep stitches even.
4. Needles are sharp: count them out/in, never leave in cloth/chairs, work only as directed.'),
(6, 'Music: scales, notation and ensemble playing', '["6", "Music: scales, notation and ensemble playing", "Sing/play scales, read simple notation and perform in ensemble", "Scale singing; rhythm/notation exercises; ensemble performance", "Local instruments (drum, shaker, xylophone), notation chart"]', '- **Week 6 — Music: scales, notation and ensemble playing:** Music is organised sound with melody (tune), rhythm (beat pattern) and harmony (sounds together). An ensemble is a group performing together. Coverage: Scales and notation; Ensemble and instruments. Activities: Scale singing; rhythm/notation exercises; ensemble performance. Resources: Local instruments (drum, shaker, xylophone), notation chart.', 'TOPIC: Music: scales, notation and ensemble playing

Meaning: Music is organised sound with melody (tune), rhythm (beat pattern) and harmony (sounds together). An ensemble is a group performing together.

Scales and notation:
1. A scale is notes in order, e.g. doh-re-mi-fah-soh-lah-ti-doh (tonic solfa).
2. Staff notation lines/spaces hold notes; higher position means higher pitch.
3. Note values: semibreve (4 beats), minim (2), crotchet (1), quaver (½) in simple time.
4. Rests are silences with beats; count rests carefully.

Ensemble and instruments:
1. Nigerian instruments: talking drum (dundun), bata, shekere, ogene (metal gong), kundung (wooden xylophone), flute and stringed instruments (e.g. goje).
2. Listen, keep the beat, start/stop together and balance volume so melody is heard.
3. Call-and-response singing is common in Nigerian music.
4. Care for instruments; store dry and handle gently.'),
(7, 'Dance: choreography and cultural dance formations', '["7", "Dance: choreography and cultural dance formations", "Choreograph short dances using formations and cultural steps", "Creating group dance sequences; formation changes", "Music/drum, open space"]', '- **Week 7 — Dance: choreography and cultural dance formations:** Choreography is planning dance movements. Formations are shapes/positions dancers make, such as lines, circles and diagonals. Coverage: Dance elements; Cultural dance. Activities: Creating group dance sequences; formation changes. Resources: Music/drum, open space.', 'TOPIC: Dance: choreography and cultural dance formations

Meaning: Choreography is planning dance movements. Formations are shapes/positions dancers make, such as lines, circles and diagonals.

Dance elements:
1. Body, space, time and energy: levels (high/low), directions, speed and force change a dance.
2. Steps, turns, jumps, gestures and stillness (freeze) build sequences.
3. Formations change smoothly without collisions; keep spacing and eye contact.
4. Warm up, wear suitable clothes/footwear, and dance on safe floors.

Cultural dance:
1. Nigerian cultural dances celebrate festivals, harvest, weddings and rites of passage.
2. Costumes, drums and songs carry meanings; learn respectfully from culture bearers.
3. Examples: bata dance (Yoruba), Atilogwu (Igbo), koroso (Hausa, northern Nigeria) — names/styles vary by community.
4. Dance preserves heritage and unites communities.'),
(8, 'Drama: improvisation, script and stage production', '["8", "Drama: improvisation, script and stage production", "Improvise scenes and perform a short scripted play", "Improvisation games; rehearsing/performing short plays", "Simple props/costumes, script extracts"]', '- **Week 8 — Drama: improvisation, script and stage production:** Drama is acting out stories for an audience. Improvisation is making up dialogue/action on the spot; a script is the written play. Coverage: Improvisation and script; Stage production. Activities: Improvisation games; rehearsing/performing short plays. Resources: Simple props/costumes, script extracts.', 'TOPIC: Drama: improvisation, script and stage production

Meaning: Drama is acting out stories for an audience. Improvisation is making up dialogue/action on the spot; a script is the written play.

Improvisation and script:
1. Listen and respond to partners; accept offers (''yes, and…'') to build scenes.
2. Script parts: characters, dialogue, stage directions in brackets, scenes/acts.
3. Voice projection, clear speech, facial expression and body language show character.
4. Rehearse lines, entrances/exits and props; respect others'' turns.

Stage production:
1. Roles: actors, director, costume/props, stage manager, audience.
2. Simple sets/props suggest place; costumes show character/time.
3. Stage safety: clear walkways, no running in darkness, handle props carefully.
4. Audience manners: listen, applaud, no talking/phones during performance.'),
(9, 'Nigerian art heritage: artists, crafts and preservation', '["9", "Nigerian art heritage: artists, crafts and preservation", "Identify Nigerian art heritage and ways to preserve it", "Heritage picture study; museum/craft discussion", "Art heritage pictures, Nigeria map"]', '- **Week 9 — Nigerian art heritage: artists, crafts and preservation:** Art heritage is the artworks, crafts and traditions passed down by our peoples. Preserving heritage keeps identity and teaches future generations. Coverage: Heritage examples; Preservation. Activities: Heritage picture study; museum/craft discussion. Resources: Art heritage pictures, Nigeria map.', 'TOPIC: Nigerian art heritage: artists, crafts and preservation

Meaning: Art heritage is the artworks, crafts and traditions passed down by our peoples. Preserving heritage keeps identity and teaches future generations.

Heritage examples:
1. Ancient: Nok terracottas, Ife brass heads, Igbo-Ukwu bronzes, Benin brass plaques/ivories (commonly called the Benin bronzes).
2. Crafts: aso-oke/akwete weaving, leatherwork (Hausa), wood carving, pottery, beadwork, calabash decoration.
3. Modern Nigerian artists include Ben Enwonwu (sculptor/painter) and Bruce Onobrakpeya (printmaker).
4. Festivals, masquerades, architecture and oral arts are also heritage.

Preservation:
1. Museums, galleries and cultural centres store, display and teach about artworks.
2. Do not touch/vandalise artworks/monuments; report damage/theft.
3. Record elders'' songs, stories and craft skills; learn crafts from masters.
4. Returned looted artworks (e.g. Benin bronzes) belong to Nigeria''s heritage and must be protected.'),
(10, 'Revision: exhibition and performance', '["10", "Revision: exhibition and performance", "Present term artworks and performances", "Class exhibition and performance; portfolio review", "All term artworks/instruments/props"]', '- **Week 10 — Revision: exhibition and performance:** Revision helps us remember and use what we learned in Cultural and Creative Arts this term. Coverage: What we learned. Activities: Class exhibition and performance; portfolio review. Resources: All term artworks/instruments/props.', 'TOPIC: Revision: exhibition and performance

Meaning: Revision helps us remember and use what we learned in Cultural and Creative Arts this term.

What we learned:
1. Drawing, painting, printmaking, sculpture and textile craft.
2. Music scales/notation/ensemble, dance choreography and drama.
3. Nigerian art heritage and preservation; exhibiting and performing with confidence.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 9, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Drawing: observation, proportion and perspective', '["1", "Drawing: observation, proportion and perspective", "Draw from observation with proportion, shading and simple perspective", "Observational drawing", "Pencils, sketchbooks, objects"]', '- **Week 1 — Drawing: observation, proportion and perspective:** Proportion, light/shade, one-point perspective awareness, still life. Activities: Observational drawing. Resources: Pencils, sketchbooks, objects.', 'TOPIC: Drawing: observation, proportion and perspective

Meaning: Drawing is making pictures with lines and shading. Proportion is the correct size relationship between parts of an object.

Observation and proportion:
1. Look more than you draw: compare heights/widths with your pencil.
2. Draw light guide shapes first, then details.
3. Heads/bodies: measure how many ''heads'' tall a figure is to keep proportion.

Shading and perspective:
1. Shade darker where light does not reach; leave highlights white.
2. Objects nearer look bigger; parallel lines appear to meet at a vanishing point in perspective.
3. A horizon line and vanishing point help draw roads/rooms realistically.'),
(2, 'Painting: colour mixing and composition', '["2", "Painting: colour mixing and composition", "Mix colours/tints/shades; compose a balanced painting", "Painting practical", "Paints, brushes, paper"]', '- **Week 2 — Painting: colour mixing and composition:** Primary/secondary/tertiary, tint/shade, warm/cool, composition, focal point. Activities: Painting practical. Resources: Paints, brushes, paper.', 'TOPIC: Painting: colour mixing and composition

Meaning: Painting is applying colour with brushes or other tools to create artwork. Composition is how elements are arranged in the artwork.

Colour:
1. Primary colours: red, blue, yellow. Secondary: orange, green, purple (mix two primaries).
2. Tertiary colours are made by mixing a primary with a neighbouring secondary: red-orange, yellow-orange, yellow-green, blue-green, blue-violet, red-violet.
3. Tint = colour + white; shade = colour + black.
4. Warm colours (red/orange/yellow) advance; cool colours (blue/green/purple) recede.

Composition:
1. Choose a focal point — the part the eye sees first.
2. Balance shapes/colours; avoid crowding everything in one corner.
3. Clean brushes between colours; wash hands after painting.'),
(3, 'Textile and printmaking: pattern, tie-dye and batik awareness', '["3", "Textile and printmaking: pattern, tie-dye and batik awareness", "Create repeating patterns; explain tie-dye/batik processes safely", "Pattern printing; tie-dye demo (supervised)", "Stamps, fabric, dyes (teacher-handled)"]', '- **Week 3 — Textile and printmaking: pattern, tie-dye and batik awareness:** Motif, repeat pattern, resist dyeing, safety. Activities: Pattern printing; tie-dye demo (supervised). Resources: Stamps, fabric, dyes (teacher-handled).', 'TOPIC: Textile and printmaking: pattern, tie-dye and batik awareness

Meaning: Pattern is a repeated design. Tie-dye and batik are resist-dyeing methods where parts of cloth are protected from dye to form patterns.

Pattern and printing:
1. A motif is the single unit repeated to make pattern.
2. Repeat motifs in rows, half-drop repeat (each row is shifted halfway along the row above) or rotation for variety.
3. Print with stamps, leaves or carved blocks; align carefully.

Tie-dye and batik:
1. Tie-dye: cloth is tied/folded tightly, dyed, then untied to reveal patterns.
2. Batik uses hot wax as resist — only trained adults handle hot wax/dyes; pupils observe/design.
3. Rinse and dry dyed cloth properly; wear aprons/gloves as directed.'),
(4, 'Sculpture: modelling, relief and assemblage', '["4", "Sculpture: modelling, relief and assemblage", "Model forms in clay/plasticine; make relief/assemblage from found materials", "Modelling practical", "Clay/plasticine, recycled materials"]', '- **Week 4 — Sculpture: modelling, relief and assemblage:** 3-D form, relief, assemblage, armature awareness, finishing. Activities: Modelling practical. Resources: Clay/plasticine, recycled materials.', 'TOPIC: Sculpture: modelling, relief and assemblage

Meaning: Sculpture is artwork in three dimensions — height, width and depth — made by modelling, carving, casting or assembling.

Modelling and relief:
1. Model clay by pinching, coiling and smoothing; join parts by scoring and slip/water.
2. Relief sculpture rises from a flat background, like images on doors/plaques.
3. An armature is a simple frame (stick or wire) inside a model to help soft materials like clay or paper-mâché hold their shape and stand.
4. Keep forms balanced so they stand without falling.

Assemblage and care:
1. Assemblage joins found/recycled materials into artwork.
2. Plan structure first; glue/tape joints firmly; finish neatly.
3. Store clay airtight; wash hands and tools after work.'),
(5, 'Nigerian art heritage: Nok, Ife, Benin and contemporary art', '["5", "Nigerian art heritage: Nok, Ife, Benin and contemporary art", "Identify heritage artworks and value contemporary Nigerian artists", "Picture study; gallery walk", "Art pictures, map"]', '- **Week 5 — Nigerian art heritage: Nok, Ife, Benin and contemporary art:** Nok terracotta, Ife heads, Benin bronzes, contemporary themes, preservation. Activities: Picture study; gallery walk. Resources: Art pictures, map.', 'TOPIC: Nigerian art heritage: Nok, Ife, Benin and contemporary art

Meaning: Art heritage is artworks and craft traditions inherited from earlier generations.

Heritage artworks:
1. Nok terracottas are among Africa''s earliest known sculptures.
2. Ife bronze/terracotta heads show great naturalism and skill.
3. Benin bronzes record court life and history; many looted in 1897 are being returned gradually.

Contemporary art and preservation:
1. Today''s Nigerian artists use painting, sculpture, photography and digital art to tell our stories.
2. Visit/protect museums and cultural sites; do not damage heritage.
3. Art can earn income and preserve identity when skills are developed.'),
(6, 'Music: notation, scales, rhythm and ensemble', '["6", "Music: notation, scales, rhythm and ensemble", "Read simple notation; sing/play scales and rhythms in ensemble", "Singing; instrument playing", "Local instruments, notation chart"]', '- **Week 6 — Music: notation, scales, rhythm and ensemble:** Staff, treble clef awareness, note values, major scale, rhythm, harmony. Activities: Singing; instrument playing. Resources: Local instruments, notation chart.', 'TOPIC: Music: notation, scales, rhythm and ensemble

Meaning: Music notation is written symbols showing pitch (high/low) and duration (long/short) of sounds.

Notation and scale:
1. The treble clef is the curled sign at the start of the staff; it fixes the pitch of the notes (lines E-G-B-D-F, spaces F-A-C-E from bottom up). Higher position = higher pitch.
2. Note values: semibreve 4 beats, minim 2, crotchet 1, quaver ½ in simple time.
3. Major scale: doh-ray-me-fah-soh-lah-te-doh — seven different notes, with the eighth being the starting note again an octave higher; the distance pattern is tone, tone, semitone, tone, tone, tone, semitone.

Rhythm and ensemble:
1. Rhythm is the pattern of beats; keep steady tempo.
2. Local instruments: drums, shekere, agogo, flute, xylophone — handle with care.
3. Harmony is two or more notes or voices sounding together, e.g. singing in parts or playing with drums.
4. Ensemble playing needs listening, starting/stopping together and respecting the conductor.'),
(7, 'Dance: cultural dance, choreography and formations', '["7", "Dance: cultural dance, choreography and formations", "Perform cultural dance steps in formations; create short choreography", "Dance practice", "Music, open space"]', '- **Week 7 — Dance: cultural dance, choreography and formations:** Steps, rhythm, formations, choreography, costume respect. Activities: Dance practice. Resources: Music, open space.', 'TOPIC: Dance: cultural dance, choreography and formations

Meaning: Choreography is planning and arranging dance movements. Formations are shapes dancers make, such as lines and circles.

Cultural dance:
1. Nigerian cultural dances reflect ethnic identity, celebrations and stories; learn steps respectfully from knowledgeable teachers.
2. Match steps to drum/music rhythm; keep posture and facial expression.
3. Costumes/props should be used respectfully and safely.

Creating dance:
1. Choose music/theme, create beginning–middle–ending movements.
2. Use formations and levels (high/low) for interest.
3. Warm up, wear suitable clothing/footwear, respect partners'' space.'),
(8, 'Drama: script, improvisation and stagecraft', '["8", "Drama: script, improvisation and stagecraft", "Act scripted/improvised scenes with voice, movement and simple stagecraft", "Drama rehearsal/performance", "Scripts, simple props/costumes"]', '- **Week 8 — Drama: script, improvisation and stagecraft:** Script, dialogue, stage directions, improvisation, props, audience. Activities: Drama rehearsal/performance. Resources: Scripts, simple props/costumes.', 'TOPIC: Drama: script, improvisation and stagecraft

Meaning: Drama is acting out stories through dialogue, movement and expression before an audience.

Script and acting:
1. A script contains dialogue and stage directions in brackets.
2. Speak clearly, face the audience, use facial expression and gesture.
3. Stay in character; listen and respond to other actors.

Improvisation and stagecraft:
1. Improvisation is acting without a prepared script from a given situation.
2. Props/costumes suggest place/character; handle them safely and return them.
3. Respect audience and fellow actors; bow/acknowledge at the end.'),
(9, 'Craft enterprise and exhibition portfolio', '["9", "Craft enterprise and exhibition portfolio", "Price craft work simply; prepare portfolio/exhibition", "Portfolio preparation; mock exhibition", "Artworks, labels, price cards"]', '- **Week 9 — Craft enterprise and exhibition portfolio:** Costing materials/time, pricing, display, portfolio, customer care. Activities: Portfolio preparation; mock exhibition. Resources: Artworks, labels, price cards.', 'TOPIC: Craft enterprise and exhibition portfolio

Meaning: A portfolio is a collection of an artist''s best work showing skill and progress. An exhibition displays artworks for viewers/buyers.

Costing and pricing:
1. Add cost of materials + value of time/skill to set price; do not sell below cost.
2. Keep records of materials, sales and profit.
3. Quality finishing and honest dealing attract customers.

Exhibition:
1. Select best works, mount/label with title, artist name and medium.
2. Arrange display neatly with space to view; prepare short talk about your work.
3. JSS readiness: keep sketchbook/portfolio and practise regularly.'),
(10, 'Revision: exhibition and performance', '["10", "Revision: exhibition and performance", "Show term learning in exhibition/performance", "Exhibition; music/dance/drama performance", "All term artworks/instruments"]', '- **Week 10 — Revision: exhibition and performance:** Revision of Weeks 1–9. No new topic. Activities: Exhibition; music/dance/drama performance. Resources: All term artworks/instruments.', 'TOPIC: Revision: exhibition and performance

Meaning: An exhibition/performance is sharing creative work with an audience to celebrate learning.

Showcase checklist:
1. Artworks labelled and displayed; instruments/props ready.
2. Performers warmed up, in formation, knowing cues.
3. Audience etiquette: watch quietly, applaud appropriately.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'english-studies', 'English Studies', 'english', 1, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Guided reading: simple sentences', '["1", "Guided reading: simple sentences", "Reading: guided reading", "read 2–3 short sentences with teacher support; point to each word; recognise 4–5 sight words (I, am, a, the, my)", "shared reading of teacher-written chart/chalkboard sentences; word-card sentence building; phonics: vowel sounds a, e, i, o, u; handwriting practice line", "sentence charts, word cards, approved textbook reader", "School approved textbook"]', '### Week 1 — Guided Reading: Simple Sentences
- **Subtopics:** reading short sentences with support; left-to-right tracking, pointing to each word; sight words (I, am, a, the, my); capital letter start and full stop end; phonics: vowel sounds a, e, i, o, u. Front-load oral/echo reading; written work is letter formation only.
- **Objectives:** pupils read 2–3 simple sentences aloud with teacher guidance and recognise 4–5 sight words.
- **Activities:** shared reading from teacher-written chart/chalkboard sentences and textbook; building sentences with word cards; echo reading in pairs; handwriting practice line (pre-writing strokes and letter a).
- **Resources:** sentence charts, word cards, approved textbook reader, pointer.
- **Textbook:** School approved textbook — guided reading / simple sentences.', null),
(2, 'Comprehension: who, what, where', '["2", "Comprehension: who, what, where", "Reading: comprehension", "answer who/what/where questions on a short Nigerian story read aloud; recognise sight words we, is", "listening story (Tortoise tale / market-day story); question games; phonics: blending two sounds (ba, ta, ma); handwriting practice line", "story pictures, question cards", "School approved textbook"]', '### Week 2 — Comprehension: Who, What, Where
- **Subtopics:** listening to a short Nigerian story (Tortoise tale or market-day story); answering who/what/where questions; sight words we, is; phonics: blending two sounds orally (ba, ta, ma).
- **Objectives:** pupils answer who/what/where questions about a story read to them, in short spoken sentences.
- **Activities:** story listening with picture prompts; who/what/where question games; draw-and-tell one part of the story; handwriting practice line (straight-line letters).
- **Resources:** story pictures, question-word cards (Who? What? Where?).
- **Textbook:** School approved textbook — comprehension.', null),
(3, 'Names of common objects', '["3", "Names of common objects", "Vocabulary: common objects", "name at least 8 common objects; match 5 to word cards", "object hunt and naming; label-the-classroom; phonics: CVC words with a (cat, bag, man); handwriting practice line", "real objects, picture/word cards", "School approved textbook"]', '### Week 3 — Names of Common Objects
- **Subtopics:** names of objects in classroom (book, pencil, bag, chair, table, board, broom, plastic chair, water bottle); at home (cup, plate, spoon, bed, door, calabash, mortar and pestle); matching spoken word, picture and written word; phonics: CVC words with a (cat, bag, man).
- **Objectives:** pupils name at least 8 common objects and match 5 to word cards.
- **Activities:** classroom object hunt; labelling objects with word cards; naming games in pairs; handwriting practice line (curved letters).
- **Resources:** real classroom objects, picture/word cards, labels.
- **Textbook:** School approved textbook — common objects.', null),
(4, 'Common objects: size, shape, colour', '["4", "Common objects: size, shape, colour", "Vocabulary: describing objects", "describe objects by size (big/small), shape (round/square) and colour (red, blue, green, yellow, black)", "sorting objects; describe-and-find game; phonics: CVC words with e/i (bed, pen, sit); handwriting practice line", "objects, colour/shape cards", "School approved textbook"]', '### Week 4 — Common Objects: Size, Shape and Colour
- **Subtopics:** big/small; long/short (pencil, rope); round/square shapes in objects; colours (red, blue, green, yellow, black); phonics: CVC words with e/i (bed, pen, sit).
- **Objectives:** pupils describe objects by size, shape and colour.
- **Activities:** sorting bottle tops, stones, leaves and sticks by size/shape/colour; describe-and-find game; colour hunt (red cloth/soil, green leaf, yellow pawpaw, black charcoal); handwriting practice line (letters in your name).
- **Resources:** assorted objects, colour and shape cards.
- **Textbook:** School approved textbook — size, shape and colour.', null),
(5, 'Common signs and symbols', '["5", "Common signs and symbols", "Reading: signs and symbols", "recognise at least 5 signs (toilet, exit, no entry, keep quiet, zebra/school crossing); say what each means", "sign walk around school (picture cards if no signs near school); match sign to meaning; phonics: CVC words with o/u (dog, cup, sun); handwriting practice line", "sign cards/posters", "School approved textbook"]', '### Week 5 — Common Signs and Symbols
- **Subtopics:** five signs: toilet (boys/girls), exit, no entry, keep quiet, zebra/school crossing (FRSC); what each sign tells us to do; phonics: CVC words with o/u (dog, cup, sun).
- **Objectives:** pupils recognise at least 5 signs and say what each one means.
- **Activities:** sign walk around the school (picture cards if no signs near school); matching sign cards to meanings; drawing one sign; handwriting practice line (copying the week''s words).
- **Resources:** sign cards/posters, school environment.
- **Textbook:** School approved textbook — signs and symbols.', null),
(6, 'Simple commands', '["6", "Simple commands", "Listening & speaking: commands", "follow at least 6 classroom commands; give 3 to a partner in a friendly voice", "action games (Teacher says); pair commands; phonics: reading 2–3 word phrases; handwriting practice line", "command cards", "School approved textbook"]', '### Week 6 — Simple Commands
- **Subtopics:** classroom commands (stand up, sit down, open/close your book, come here, go to the door, stand by the wall, listen, look at the board, raise your hand); giving commands politely; phonics: reading 2–3 word phrases (a big bag, my red cup).
- **Objectives:** pupils follow at least 6 classroom commands and give 3 to a partner in a friendly voice.
- **Activities:** Teacher-says action games; pair command practice; command-card reading; handwriting practice line (copying the week''s words).
- **Resources:** command cards, classroom space.
- **Textbook:** School approved textbook — simple commands.', null),
(7, 'Making polite requests', '["7", "Making polite requests", "Listening & speaking: polite language", "make requests with \"May I…, please?\"; respond Yes, you may / Here you are; say thank you / you are welcome", "role-play borrowing/sharing with real classroom items; polite-request chain; phonics: reading simple sentences in reader; handwriting practice line", "role-play props (pencil, book, cup)", "School approved textbook"]', '### Week 7 — Making Polite Requests
- **Subtopics:** please and thank you; "May I borrow your pencil, please?"; "May I drink water, please?"; responding to requests (Yes, you may / Here you are) and to thank you (You are welcome); phonics: reading simple sentences in the reader.
- **Objectives:** pupils make polite requests and respond politely in classroom situations.
- **Activities:** role-play borrowing and sharing with real classroom items (pencil, ruler, book, cup); polite-request chain; changing not-polite requests into polite ones (oral); handwriting practice line.
- **Resources:** real classroom items (pencil, ruler, book, cup).
- **Textbook:** School approved textbook — polite requests.', null),
(8, 'Introducing myself and others', '["8", "Introducing myself and others", "Listening & speaking: introductions", "say name, age, class (from name card); introduce a friend (This is…; He/She is…)", "circle introductions; pair interviews; phonics: reading simple sentences in reader; handwriting practice line", "name cards", "School approved textbook"]', '### Week 8 — Introducing Myself and Others
- **Subtopics:** "My name is… I am … years old. I am in Nursery 2." (name, age and class on name cards to copy, not recall); introducing a friend: "This is … He/She is my friend." (e.g. Ade, Ngozi, Musa, Bisi); asking "What is your name? How old are you?"; phonics: reading simple sentences in the reader.
- **Objectives:** pupils introduce themselves and a classmate in short spoken sentences.
- **Activities:** circle introductions; pair interviews; name-card matching; handwriting practice line.
- **Resources:** name cards.
- **Textbook:** School approved textbook — introducing myself and others.', null),
(9, 'Retelling stories in order', '["9", "Retelling stories in order", "Reading/listening: story sequence", "retell a short story using first, then, last; arrange story pictures in order", "picture sequencing; group retelling, one picture per pupil; phonics revision games; handwriting practice line", "story picture cards", "School approved textbook"]', '### Week 9 — Retelling Stories in Order
- **Subtopics:** beginning/middle/end; sequence words first, then, last; arranging story pictures in order; retelling with picture support; phonics revision games.
- **Objectives:** pupils retell a short familiar story in correct order using first/then/last.
- **Activities:** picture sequencing in groups; group retelling, one picture per pupil; story-chain game; handwriting practice line.
- **Resources:** teacher-drawn story picture cards on cardboard (3–5 pictures per story) or chalkboard drawings.
- **Textbook:** School approved textbook — retelling stories.', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "read, name, say and do the term''s tasks in station games", "reading games, stations; phonics revision", "all above", "School approved textbook"]', '### Week 10 — Revision and Challenge
- **Subtopics:** revision of Weeks 1–9 — guided reading, who/what/where, object names and descriptions, signs, commands, polite requests, introductions, story retelling. No new topic.
- **Objectives:** pupils read, name, say and do the term''s tasks in station games.
- **Activities:** station games (word cards, sign matching, role-play, picture sequencing, phonics revision); mixed practice from textbook revision pages; teacher records topics secure / needing support.
- **Resources:** all term resources; record sheet (Topic | Pupils secure | Pupils needing support).
- **Textbook:** School approved textbook — revision exercises.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'english-studies', 'English Studies', 'english', 1, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Consonant digraphs: sh, ch, th in words', '["1", "Consonant digraphs: sh, ch, th in words", "Phonics: digraphs", "read and spell words with sh, ch and th (ship, chair, this, thin)", "sound-card sorting; word building; reading digraph words in sentences", "digraph cards, word cards, approved textbook reader", "School approved textbook"]', '### Week 1 — Consonant Digraphs: sh, ch, th in Words
- **Subtopics:** sh (ship, fish, shop, brush); ch (chair, chin, church, lunch); th — voiced as in this, that, mother, and unvoiced as in thin, three, bath; reading digraph words inside short sentences; handwriting practice line (digraph words, correct spacing).
- **Objectives:** pupils hear, read and spell sh/ch/th words; sort words by their digraph; read sentences such as "The fish is in the shop."
- **Activities:** sound-card sorting (sh/ch/th hoops or boxes); building words with letter cards (sh + ip = ship); reading digraph sentences from the textbook reader in pairs.
- **Resources:** digraph cards (sh, ch, th), word cards, approved textbook reader.
- **Textbook:** School approved textbook — consonant digraphs sh, ch, th.

Note on th: teach the two sounds by example only (this/thin); do not use the terms voiced/unvoiced with pupils.', null),
(2, 'Blends and word families: reading longer words', '["2", "Blends and word families: reading longer words", "Phonics: blends and word families", "read words with blends (bl, cl, st, br, tr) and word families (-at, -an, -ig, -op)", "blend building with letter cards; family word ladders", "letter cards, word-family charts", "School approved textbook"]', '### Week 2 — Blends and Word Families: Reading Longer Words
- **Subtopics:** beginning blends bl, cl, fl, br, cr, tr, st, sp (black, clock, flag, bread, crab, tree, star, spoon); word families -at (cat, hat, mat), -an (can, man, pan), -ig (big, pig, dig), -op (top, hop, shop); reading longer words by blending sounds together; handwriting practice line.
- **Objectives:** pupils blend two consonant sounds at the start of words without a vowel between them; read new words in a known family by changing the first sound (cat → hat → mat).
- **Activities:** letter-card word building; family word ladders on the board; blend picture matching; reading blend/family words in short sentences.
- **Resources:** letter cards, word-family charts, picture cards.
- **Textbook:** School approved textbook — blends and word families.', null),
(3, 'Guided reading: short passages with fluency', '["3", "Guided reading: short passages with fluency", "Reading: guided reading", "read a short passage aloud with fluency; pause at full stops; answer simple questions", "shared reading, echo reading, paired reading from textbook reader", "approved textbook reader, passage charts", "School approved textbook"]', '### Week 3 — Guided Reading: Short Passages with Fluency
- **Subtopics:** reading a short passage (about 5–8 sentences) with teacher support; reading smoothly, not word by word; pausing at full stops and taking a breath; using picture clues for hard words; sight words in the passage (the, and, is, was, they, with); handwriting practice line (copying one sentence neatly).
- **Objectives:** pupils read a short passage aloud with growing fluency and expression; point to words when needed; answer 2–3 simple questions about the passage.
- **Activities:** teacher reads first (model), class echo-reads, then paired reading from the approved textbook reader; re-reading the same passage for fluency.
- **Resources:** approved textbook reader, passage charts, pointer.
- **Textbook:** School approved textbook — guided reading passages.', null),
(4, 'Comprehension: why and how; simple inference', '["4", "Comprehension: why and how; simple inference", "Reading: comprehension", "answer why/how questions; say what may happen next and why they think so", "story reading with why/how question games; picture clues", "story passages, question-word cards", "School approved textbook"]', '### Week 4 — Comprehension: Why and How; Simple Inference
- **Subtopics:** answering why questions (giving a reason: "because…"); answering how questions (saying the way something was done); simple inference — using clues in the story and pictures to say what may happen next, or how a character feels, and why we think so; handwriting practice line.
- **Objectives:** pupils answer why/how questions about a passage in full spoken sentences; make a simple prediction or feeling guess and point to the clue.
- **Activities:** story/passage reading with why/how question games; "How do you know?" clue hunting in pictures and sentences; draw-and-tell what happens next.
- **Resources:** story passages from textbook reader, question-word cards (Why? How?), story pictures.
- **Textbook:** School approved textbook — comprehension: why and how.

Example (for the breakdown, not a note): "Amina carried an umbrella because dark clouds covered the sky." Why did Amina carry an umbrella? How do you know rain may fall?', null),
(5, 'Describing words (adjectives): size, colour, number', '["5", "Describing words (adjectives): size, colour, number", "Grammar: adjectives", "use adjectives of size, colour and number in sentences (a big red bag; three small eggs)", "describe-and-find game; adding describing words to sentences", "objects, picture cards, adjective word bank", "School approved textbook"]', '### Week 5 — Describing Words (Adjectives): Size, Colour, Number
- **Subtopics:** adjectives tell us more about a noun; size (big, small, long, short, tall); colour (red, blue, green, yellow, black, white); number (one, two, three, many); adjective before the noun (a big bag, three small eggs); handwriting practice line.
- **Objectives:** pupils pick suitable adjectives and use them in sentences, e.g. "I have a small blue bag." "There are four ripe mangoes."
- **Activities:** describe-and-find game with classroom objects; adding one, then two describing words to a plain sentence (The dog ran. → The small brown dog ran.); adjective word-bank sentence building.
- **Resources:** classroom objects, picture cards, adjective word bank.
- **Textbook:** School approved textbook — describing words (adjectives).', null),
(6, 'Action words: present and simple past (add -ed)', '["6", "Action words: present and simple past (add -ed)", "Grammar: verbs", "use present action words and simple past with -ed (jump–jumped, play–played)", "action mime and sentence building; yesterday/today sorting", "action picture cards, verb word bank", "School approved textbook"]', '### Week 6 — Action Words: Present and Simple Past (add -ed)
- **Subtopics:** action words (verbs): run, jump, play, cook, wash, look; present — what we do now/every day (I jump. She plays.); simple past with -ed — what we did yesterday (I jumped. She played.); spelling care: play–played, jump–jumped, wash–washed, look–looked, cook–cooked; handwriting practice line. Irregular past forms (went, ate, ran) are met in reading only this term, not drilled as a rule.
- **Objectives:** pupils name action words; change regular present verbs to simple past by adding -ed; use both correctly in sentences with today/yesterday.
- **Activities:** action mime — class says the action word; today/yesterday sentence sorting; building sentences with verb cards.
- **Resources:** action picture cards, verb word bank, today/yesterday cards.
- **Textbook:** School approved textbook — action words: present and past.', null),
(7, 'Nouns and pronouns inside sentences', '["7", "Nouns and pronouns inside sentences", "Grammar: nouns and pronouns", "name nouns (person, place, animal, thing); use I, you, he, she, it, we, they correctly", "noun sorting; replacing names with pronouns in sentences", "picture cards, pronoun cards", "School approved textbook"]', '### Week 7 — Nouns and Pronouns Inside Sentences
- **Subtopics:** nouns name a person (teacher, Amina), place (school, market), animal (goat, hen) or thing (book, chair); pronouns stand in place of a noun: I, you, he, she, it, we, they; matching pronoun to noun (Amina → she, the goat → it, the boys → they); handwriting practice line.
- **Objectives:** pupils identify nouns in sentences; replace a repeated name with the correct pronoun, e.g. "Bola is my friend. He is kind." "The hen is white. It lays eggs."
- **Activities:** noun sorting into person/place/animal/thing; pronoun-card sentence completion; fixing sentences that repeat a name too many times (oral first, then written).
- **Resources:** picture cards, noun sorting chart, pronoun cards.
- **Textbook:** School approved textbook — nouns and pronouns.', null),
(8, 'Plurals with -s and -es; asking questions', '["8", "Plurals with -s and -es; asking questions", "Grammar: plurals and questions", "form plurals with -s and -es (cats, boxes); ask questions with ? (What…? Where…? Who…?)", "one/many matching; question-and-answer pair work", "picture cards, question-word cards", "School approved textbook"]', '### Week 8 — Plurals with -s and -es; Asking Questions
- **Subtopics:** one and many; plural with -s (cat–cats, book–books, egg–eggs); plural with -es after s, x, ch, sh endings (bus–buses, box–boxes, church–churches, brush–brushes); asking questions with What, Where, Who, When and a question mark (?); handwriting practice line.
- **Objectives:** pupils form regular plurals with -s/-es and use them with numbers (three boxes); ask and answer simple questions with correct end mark, e.g. "Where is my bag?" "Who is at the door?"
- **Activities:** one/many picture matching; plural sorting (-s box / -es box); pair question-and-answer practice with question-word cards.
- **Resources:** picture cards, question-word cards, sorting boxes.
- **Textbook:** School approved textbook — plurals; asking questions.', null),
(9, 'Writing sentences and a short paragraph', '["9", "Writing sentences and a short paragraph", "Writing", "write sentences with capital letter, full stop and question mark; write a short paragraph of 3–4 sentences", "sentence building and copying with correct punctuation; guided paragraph writing", "word bank, writing lines, picture prompts", "School approved textbook"]', '### Week 9 — Writing Sentences and a Short Paragraph
- **Subtopics:** a sentence begins with a capital letter and ends with a full stop (.) or question mark (?); spaces between words; writing 3–4 sentences about one thing as a short paragraph (e.g. My School, My Best Friend, The Market); using adjectives, action words and pronouns from Weeks 5–7 in writing; handwriting: neat formation and spacing in final copy.
- **Objectives:** pupils write correct sentences with capital letter and end mark; write a guided short paragraph of 3–4 sentences on one topic using a word bank.
- **Activities:** fixing sentences with missing capitals/full stops; building a class paragraph together first, then pupils write their own with a word bank and picture prompt; reading own writing aloud to a partner.
- **Resources:** word bank, writing lines, picture prompts, approved textbook writing pages.
- **Textbook:** School approved textbook — sentence and paragraph writing.

Example paragraph (model): "My school is big. It has many classrooms. I learn English and Mathematics. I love my school."', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "read, say and write the term''s tasks in station games", "reading/writing stations; phonics and grammar games", "all above", "School approved textbook"]', '### Week 10 — Revision and Challenge
- **Subtopics:** revision of Weeks 1–9 — digraphs, blends and word families, guided reading fluency, why/how comprehension, adjectives, present/past action words, nouns and pronouns, plurals and questions, sentence/paragraph writing. No new topic.
- **Objectives:** pupils read, say and write the term''s tasks in station games; teacher records topics where pupils are secure / need support.
- **Activities:** station games (digraph sorting, passage reading, adjective sentence building, plural sorting, question practice, paragraph writing); mixed practice from textbook revision pages.
- **Resources:** all term resources; record sheet (Topic | Pupils secure | Pupils needing support).
- **Textbook:** School approved textbook — revision exercises.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'english-studies', 'English Studies', 'english', 1, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '["(selection to confirm)"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Long-vowel patterns: ai/ay, ee/ea, oa/ow', '["1", "Long-vowel patterns: ai/ay, ee/ea, oa/ow", "Phonics: long vowels", "read and spell words with ai/ay, ee/ea, oa/ow (rain, day, tree, eat, boat, snow)", "sound-pattern sorting; word building; reading pattern words in sentences", "pattern cards, word cards, approved textbook reader", "School approved textbook"]', '### Week 1 — Long-Vowel Patterns: ai/ay, ee/ea, oa/ow
- **Subtopics:** ai (rain, train, wait) and ay (day, play, tray); ee (tree, see, green) and ea (eat, sea, team); oa (boat, coat, road) and ow (snow, grow, window — long o sound only this week); reading pattern words inside sentences; harder patterns met in reading: igh (night, light), y as long i (my, fly), oo (moon, school); handwriting practice line.
- **Objectives:** pupils hear, read and spell long-vowel pattern words; sort words by pattern; read sentences such as "The train waits in the rain."
- **Activities:** pattern sorting hoops/boxes; building words with letter cards; reading pattern sentences from the textbook reader in pairs.
- **Resources:** pattern cards (ai/ay, ee/ea, oa/ow), word cards, approved textbook reader.
- **Textbook:** School approved textbook — long-vowel patterns.

Note: ow also makes the "cow" sound (cow, now, town) — meet those words in reading only this week; do not mix the two ow sounds in one sorting exercise.', null),
(2, 'Silent e patterns: a-e, i-e, o-e, u-e', '["2", "Silent e patterns: a-e, i-e, o-e, u-e", "Phonics: silent e", "read and spell a-e/i-e/o-e/u-e words (cake, bike, home, cube); say how silent e changes the vowel sound", "word changing games (cap→cape); reading longer words", "letter cards, word cards", "School approved textbook"]', '### Week 2 — Silent e Patterns: a-e, i-e, o-e, u-e
- **Subtopics:** a-e (cake, name, gate); i-e (bike, five, kite); o-e (home, nose, rope); u-e (cube, tube, cute); e-e met in reading (these, theme); silent e makes the vowel say its name (cap→cape, kit→kite, hop→hope); reading longer words by finding the pattern; handwriting practice line.
- **Objectives:** pupils read and spell silent-e words; change short-vowel words into silent-e words and say both correctly.
- **Activities:** magic-e word changing with letter cards; reading silent-e words in sentences; spelling games.
- **Resources:** letter cards, word cards, approved textbook reader.
- **Textbook:** School approved textbook — silent e patterns.', null),
(3, 'Guided reading: longer passages with expression', '["3", "Guided reading: longer passages with expression", "Reading: guided reading", "read a longer passage aloud fluently with expression; pause at punctuation", "shared, echo and paired reading from textbook reader", "approved textbook reader, passage charts", "School approved textbook"]', '### Week 3 — Guided Reading: Longer Passages with Expression
- **Subtopics:** reading a longer passage (about 8–12 sentences) with teacher support; reading smoothly in phrases; pausing at full stops and commas; voice expression for questions and exclamations; sight words in the passage; handwriting practice line (copying one sentence neatly).
- **Objectives:** pupils read a longer passage aloud with fluency and expression; answer simple questions about the passage.
- **Activities:** teacher reads first (model), class echo-reads, then paired reading from the approved textbook reader; re-reading for fluency.
- **Resources:** approved textbook reader, passage charts, pointer.
- **Textbook:** School approved textbook — guided reading passages.', null),
(4, 'Comprehension: main idea, details and sequence', '["4", "Comprehension: main idea, details and sequence", "Reading: comprehension", "say the main idea; find details; retell events in order (first, next, then, last)", "passage reading; sequence-card retelling", "story passages, sequence cards", "School approved textbook"]', '### Week 4 — Comprehension: Main Idea, Details and Sequence
- **Subtopics:** main idea — what the passage is mostly about; details — small facts that tell us more; sequence — the order events happen (first, next, then, last); retelling a story in order; handwriting practice line.
- **Objectives:** pupils say the main idea in one sentence; find two or three details; retell events in correct order using sequence words.
- **Activities:** passage reading with main-idea discussion; sequence-card ordering and retelling; detail hunt in the text.
- **Resources:** story passages from textbook reader, sequence cards (first/next/then/last).
- **Textbook:** School approved textbook — comprehension: main idea, details and sequence.

Example (for the breakdown, not a note): "First, Amina planted a seed. Next, she watered it every day. Then a small shoot came out. Last, the plant grew tall." Main idea: Amina grew a plant. Sequence words show the order.', null),
(5, 'Comparing words: -er and -est', '["5", "Comparing words: -er and -est", "Grammar: adjectives", "compare two things with -er and three or more with -est (bigger, biggest)", "comparing objects/pictures; sentence building", "objects, picture cards, word bank", "School approved textbook"]', '### Week 5 — Comparing Words: -er and -est
- **Subtopics:** adjectives compare things; -er compares two things (big–bigger, tall–taller, fast–faster); -est compares three or more (biggest, tallest, fastest); sentence frames: bigger than (two things) and the biggest (three or more); spelling care: big–bigger–biggest (double g), happy–happier–happiest (y→i) met in examples; handwriting practice line.
- **Objectives:** pupils compare objects, animals and people using -er and -est in sentences, e.g. "The elephant is bigger than the goat. The elephant is the biggest animal here."
- **Activities:** comparing classroom objects and picture sets of three; sentence building with a word bank; class height/line comparisons.
- **Resources:** classroom objects, picture cards, adjective word bank.
- **Textbook:** School approved textbook — comparing words (-er, -est).', null),
(6, 'Action words: present continuous and common irregular past', '["6", "Action words: present continuous and common irregular past", "Grammar: verbs", "use is/are + -ing (is running); use went, ate, saw, came, ran correctly", "action mime; yesterday/today sentence building", "action picture cards, verb word bank", "School approved textbook"]', '### Week 6 — Action Words: Present Continuous and Common Irregular Past
- **Subtopics:** present continuous revision — action happening now: is/are + verb-ing (She is running. They are playing.); spelling care for -ing: double the last letter after a short vowel (run–running, sit–sitting, swim–swimming); common irregular past forms that do not add -ed: go–went, eat–ate, see–saw, come–came, run–ran, take–took; handwriting practice line. Keep the irregular set small and common.
- **Objectives:** pupils describe actions happening now with is/are + -ing; use the common irregular past forms correctly in yesterday sentences.
- **Activities:** action mime — class says "He is jumping"; now/yesterday sentence building; verb-card matching (present–past).
- **Resources:** action picture cards, verb word bank, now/yesterday cards.
- **Textbook:** School approved textbook — action words: present continuous and irregular past.', null),
(7, 'Joining words and position words', '["7", "Joining words and position words", "Grammar: conjunctions and prepositions", "join sentences with and, but, because; use in, on, under, behind, between correctly", "sentence joining; position games with objects", "sentence strips, classroom objects", "School approved textbook"]', '### Week 7 — Joining Words and Position Words
- **Subtopics:** joining words (conjunctions): and (adds), but (shows difference), because (gives a reason); position words (prepositions): in, on, under, behind, in front of, between, beside; handwriting practice line.
- **Objectives:** pupils join two short sentences with and, but or because, e.g. "I stayed at home because I was sick." Pupils describe where things are using position words correctly.
- **Activities:** sentence-strip joining games; hide-and-describe position games with classroom objects; picture description in pairs.
- **Resources:** sentence strips, joining-word cards, classroom objects, picture cards.
- **Textbook:** School approved textbook — joining words and position words.', null),
(8, 'Irregular plurals and possessive words', '["8", "Irregular plurals and possessive words", "Grammar: plurals and possessives", "use children, feet, teeth, men, women; use my, his, her, their correctly", "one/many matching; possessive sentence completion", "picture cards, word cards", "School approved textbook"]', '### Week 8 — Irregular Plurals and Possessive Words
- **Subtopics:** irregular plurals that do not add -s/-es: child–children, foot–feet, tooth–teeth, man–men, woman–women, person–people; possessive words showing belonging: my, your, his, her, its, our, their (my book, her bag, their school); possessive ''s met in reading (Amina''s bag); handwriting practice line.
- **Objectives:** pupils use irregular plurals correctly with numbers and in sentences; choose the correct possessive word, e.g. "This is her bag. Those are their books."
- **Activities:** one/many matching for irregular plurals; possessive sentence completion with picture cards; correcting wrong sentences orally.
- **Resources:** picture cards, word cards, sentence strips.
- **Textbook:** School approved textbook — irregular plurals and possessive words.', null),
(9, 'Writing a sequenced paragraph; dialogue awareness', '["9", "Writing a sequenced paragraph; dialogue awareness", "Writing", "write a paragraph of 4–6 sentences in order; recognise speech marks in reading", "guided paragraph writing; reading dialogue aloud", "word bank, writing lines, picture prompts", "School approved textbook"]', '### Week 9 — Writing a Sequenced Paragraph; Dialogue Awareness
- **Subtopics:** a paragraph of 4–6 sentences about one topic, in order, using first/next/then/last where suitable; capital letters, full stops and question marks; adjectives, comparing words and joining words from earlier weeks used in writing; dialogue awareness — speech marks (" ") show the exact words a person says, recognised in reading; a new speaker starts a new line; handwriting: neat formation and spacing in final copy.
- **Objectives:** pupils write a guided sequenced paragraph on one topic using a word bank; point to speech marks in a passage and say who is speaking.
- **Activities:** building a class paragraph together first, then pupils write their own with a word bank and picture prompt; reading short dialogue aloud in pairs with expression.
- **Resources:** word bank, writing lines, picture prompts, approved textbook writing pages.
- **Textbook:** School approved textbook — paragraph writing; dialogue in reading.

Example paragraph (model): "First, we went to the market. Next, Mummy bought tomatoes and pepper. Then we bought a big fish. Last, we went home and cooked soup."', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "read, say and write the term''s tasks in station games", "reading/writing stations; phonics and grammar games", "all above", "School approved textbook"]', '### Week 10 — Revision and Challenge
- **Subtopics:** revision of Weeks 1–9 — long-vowel and silent-e patterns, guided reading fluency, main idea/details/sequence, comparing words, present continuous and irregular past, joining and position words, irregular plurals and possessives, sequenced paragraph writing. No new topic.
- **Objectives:** pupils read, say and write the term''s tasks in station games; teacher records topics where pupils are secure / need support.
- **Activities:** station games (pattern sorting, passage reading, comparing sentences, sentence joining, paragraph writing); mixed practice from textbook revision pages; challenge tasks: unseen passage reading, five-word dictation and one independent paragraph.
- **Resources:** all term resources; record sheet (Topic | Pupils secure | Pupils needing support).
- **Textbook:** School approved textbook — revision exercises.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'english-studies', 'English Studies', 'english', 1, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Reading comprehension: main idea and details', '["1", "Reading comprehension: main idea and details", "Reading: comprehension", "read a passage; state main idea; answer detail questions", "guided reading from textbook reader; main-idea sentence building", "approved textbook reader, passage charts", "School approved textbook"]', '### Week 1 — Reading comprehension: main idea and details
- **Subtopics:** reading longer passages (about 150–200 words) with fluency and expression; main idea (what the passage is mostly about) versus details; answering who/what/where/when/why/how in full sentences; handwriting: joined letters practice line.
- **Objectives:** pupils read fluently, state the main idea in one sentence, and answer detail questions with evidence from the passage.
- **Activities:** teacher models, class echo-reads, paired reading; underline details that support the main idea; question-and-answer in full sentences.
- **Resources:** approved textbook reader, passage charts.
- **Textbook:** School approved textbook — reading comprehension: main idea and details.', null),
(2, 'Vocabulary: context clues, synonyms, antonyms, dictionary', '["2", "Vocabulary: context clues, synonyms, antonyms, dictionary", "Vocabulary", "work out word meanings from context; give synonyms/antonyms; use a dictionary", "word games; dictionary races; sentence building", "dictionaries, word cards, textbook reader", "School approved textbook"]', '### Week 2 — Vocabulary: context clues, synonyms, antonyms, dictionary
- **Subtopics:** using surrounding words as clues; synonyms (big/large, happy/glad) and antonyms (hot/cold, begin/end); alphabetical order to second/third letter; finding words in a simple dictionary and reading meanings; prefixes un-, re-, dis- (unhappy, rewrite, disagree) and suffixes -ful, -less (careful, careless).
- **Objectives:** pupils explain new words from context, match synonyms/antonyms, find words in a dictionary, build words with prefixes/suffixes.
- **Activities:** clue-hunting in passages; synonym/antonym matching cards; timed dictionary finding; word-building with prefix/suffix cards.
- **Resources:** dictionaries, word cards, textbook reader.
- **Textbook:** School approved textbook — vocabulary: context clues, synonyms, antonyms, dictionary.', null),
(3, 'Nouns: common, proper and collective', '["3", "Nouns: common, proper and collective", "Grammar: nouns", "identify and use common, proper and collective nouns; capital letters for proper nouns", "noun sorting; sentence writing", "picture/word cards, textbook", "School approved textbook"]', '### Week 3 — Nouns: common, proper and collective
- **Subtopics:** common nouns (town, teacher, river); proper nouns with capital letters (Ejigbo, Lagos, River Niger, Monday, January); collective nouns (a flock of birds, a herd of cattle, a bunch of bananas, a class of pupils); nouns in sentences as subject/object awareness.
- **Objectives:** pupils sort and use the three noun types correctly, with capitals for proper nouns.
- **Activities:** sorting games; correcting sentences missing capitals; building sentences with collective nouns.
- **Resources:** picture/word cards, textbook.
- **Textbook:** School approved textbook — nouns: common, proper and collective.', null),
(4, 'Pronouns: subject, object and possessive', '["4", "Pronouns: subject, object and possessive", "Grammar: pronouns", "use subject, object and possessive pronouns correctly", "pronoun replacement games; sentence building", "pronoun cards, textbook", "School approved textbook"]', '### Week 4 — Pronouns: subject, object and possessive
- **Subtopics:** subject pronouns (I, you, he, she, it, we, they); object pronouns (me, you, him, her, it, us, them); possessive words (my/mine, your/yours, his, her/hers, its, our/ours, their/theirs); its (belonging to it, e.g. The dog wagged its tail) is different from it''s (it is); replacing repeated names in a paragraph.
- **Objectives:** pupils choose correct pronouns in sentences and short paragraphs (e.g. ''Ade gave the book to me; it is mine'').
- **Activities:** replace-the-name paragraph editing; pronoun card sentence building; pair speaking practice.
- **Resources:** pronoun cards, textbook.
- **Textbook:** School approved textbook — pronouns: subject, object and possessive.', null),
(5, 'Verbs: present, past and future tenses', '["5", "Verbs: present, past and future tenses", "Grammar: verbs", "use present, simple past (regular and common irregular) and future tenses", "tense sorting; sentence transformation; story retelling", "verb cards, timeline chart, textbook", "School approved textbook"]', '### Week 5 — Verbs: present, past and future tenses
- **Subtopics:** present tense for habits (She walks to school every day); simple past regular -ed (walked, played) and irregular (go–went, see–saw, eat–ate, come–came, write–wrote); future with will/shall (We will travel tomorrow); time words (yesterday, today, tomorrow, last week, next week).
- **Objectives:** pupils write sentences in the three tenses and change sentences from one tense to another.
- **Activities:** timeline sorting of sentences; verb-card matching present–past; retelling a story in past tense; plans for tomorrow in future tense.
- **Resources:** verb cards, timeline chart, textbook.
- **Textbook:** School approved textbook — verbs: present, past and future tenses.', null),
(6, 'Adjectives and adverbs', '["6", "Adjectives and adverbs", "Grammar: adjectives and adverbs", "use comparative/superlative adjectives; use adverbs of manner, time and place", "describe-and-compare games; sentence improvement", "objects, picture cards, word banks", "School approved textbook"]', '### Week 6 — Adjectives and adverbs
- **Subtopics:** adjectives describing size/colour/quality; comparative -er/more and superlative -est/most (taller/tallest, more careful/most careful; good–better–best); adverbs of manner (quickly, carefully), time (now, yesterday, soon) and place (here, outside, everywhere); improving sentences with adjectives/adverbs.
- **Objectives:** pupils compare three things correctly and add adverbs to sentences (e.g. ''The tallest boy ran quickly'').
- **Activities:** comparing classroom objects/pupils'' heights (kindly); sentence-improvement games; adverb spotting in passages.
- **Resources:** objects, picture cards, word banks.
- **Textbook:** School approved textbook — adjectives and adverbs.', null),
(7, 'Prepositions and conjunctions: joining sentences', '["7", "Prepositions and conjunctions: joining sentences", "Grammar: prepositions and conjunctions", "use common prepositions; join sentences with and, but, or, because, so", "sentence joining; picture description", "sentence strips, picture cards, textbook", "School approved textbook"]', '### Week 7 — Prepositions and conjunctions: joining sentences
- **Subtopics:** prepositions of place/time (in, on, under, behind, between, beside, before, after, at, by); conjunctions and/but/or for joining; because/so for reasons and results (He stayed home because he was sick); writing longer joined sentences.
- **Objectives:** pupils describe positions with prepositions and join short sentences correctly with conjunctions.
- **Activities:** position games with objects; sentence-strip joining; reason-and-result matching.
- **Resources:** sentence strips, picture cards, textbook.
- **Textbook:** School approved textbook — prepositions and conjunctions: joining sentences.', null),
(8, 'Punctuation: commas, apostrophes and speech marks', '["8", "Punctuation: commas, apostrophes and speech marks", "Writing: punctuation", "use commas in lists; apostrophes in contractions and possession; speech marks in dialogue", "punctuation correction; dialogue writing", "passage charts, textbook", "School approved textbook"]', '### Week 8 — Punctuation: commas, apostrophes and speech marks
- **Subtopics:** commas in lists (yam, rice, beans and garri) and after introductory words; apostrophes in contractions (don''t, can''t, it''s) and possession (Ade''s book, the pupils'' classroom); speech marks for spoken words with capital letter and end punctuation inside (''Come here,'' said Mother.); question/exclamation marks revised.
- **Objectives:** pupils punctuate lists, contractions, possession and short dialogue correctly.
- **Activities:** correct-the-passage exercises; writing a short dialogue between two friends; dictation with punctuation.
- **Resources:** passage charts, textbook.
- **Textbook:** School approved textbook — punctuation: commas, apostrophes and speech marks.', null),
(9, 'Writing: recount and informal letter', '["9", "Writing: recount and informal letter", "Writing: composition", "write a recount paragraph sequence; write an informal letter with correct layout", "planning with sequence words; guided writing; editing", "writing frames, word banks, textbook", "School approved textbook"]', '### Week 9 — Writing: recount and informal letter
- **Subtopics:** recount of a real event (market day, school trip, Eid/Christmas celebration at home) using first/then/next/finally and past tense; informal letter layout (address, date, greeting, body paragraphs, closing, name); planning, drafting, checking capitals/punctuation/spelling; handwriting fluency and presentation.
- **Objectives:** pupils write a recount of 8–10 sentences and an informal letter to a friend with correct layout.
- **Activities:** oral recount rehearsal; sequence-word planning; guided drafting; peer checking for capitals, full stops and tense.
- **Resources:** writing frames, word banks, textbook.
- **Textbook:** School approved textbook — writing: recount and informal letter.', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "read, say and write term tasks in station games", "reading/writing stations; grammar games", "all above", "School approved textbook"]', '### Week 10 — Revision and challenge
- **Subtopics:** revision of Weeks 1–9 — comprehension, vocabulary/dictionary, nouns, pronouns, tenses, adjectives/adverbs, prepositions/conjunctions, punctuation, recount/letter writing. No new topic.
- **Objectives:** pupils apply term work; teacher records secure/needs-support areas.
- **Activities:** station games; mixed textbook revision exercises; class reading performance.
- **Resources:** all above.
- **Textbook:** School approved textbook — revision and challenge.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'english-studies', 'English Studies', 'english', 1, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Reading comprehension: inference, summary and writer''s purpose', '["1", "Reading comprehension: inference, summary and writer''s purpose", "Reading", "infer meaning not stated directly; summarise a passage in own words; state writer''s purpose and give evidence from text", "guided reading of longer passages; evidence hunts; one-paragraph summaries", "school approved textbook passages, story books, newspapers (teacher-selected)", "School approved textbook"]', '### Week 1 — Reading comprehension: inference, summary and writer''s purpose
- **Subtopics:** literal vs inferential questions; main idea and supporting details (applied); summarising by selecting key points; writer''s purpose (to inform, persuade, entertain, explain); vocabulary from context; oral reading with expression
- **Objectives:** infer meaning not stated directly; summarise a passage in own words; state writer''s purpose and give evidence from text
- **Activities:** guided reading of longer passages; evidence hunts; one-paragraph summaries
- **Resources:** school approved textbook passages, story books, newspapers (teacher-selected)
- **Textbook:** School approved textbook — reading comprehension: inference, summary and writer''s purpose.

Worked examples (checked): Inference: ''Adaeze kept glancing at the clock and tapping her foot'' suggests she was impatient or anxious, though the writer does not say so. Summary keeps the main points only, in the pupil''s own words.', null),
(2, 'Vocabulary: idioms, homophones, prefixes and suffixes', '["2", "Vocabulary: idioms, homophones, prefixes and suffixes", "Vocabulary", "use common idioms correctly; distinguish homophones; build words with prefixes/suffixes; use dictionary and thesaurus", "idiom matching; homophone sentence games; word-building ladders", "dictionary, thesaurus, word cards", "School approved textbook"]', '### Week 2 — Vocabulary: idioms, homophones, prefixes and suffixes
- **Subtopics:** idioms (raining cats and dogs; break the ice; once in a blue moon); homophones (there/their/they''re, to/too/two, hear/here, week/weak); prefixes un-, re-, dis-, mis-, pre-; suffixes -ful, -less, -ness, -ly, -er; synonyms/antonyms applied; dictionary guide words
- **Objectives:** use common idioms correctly; distinguish homophones; build words with prefixes/suffixes; use dictionary and thesaurus
- **Activities:** idiom matching; homophone sentence games; word-building ladders
- **Resources:** dictionary, thesaurus, word cards
- **Textbook:** School approved textbook — vocabulary: idioms, homophones, prefixes and suffixes.

Worked examples (checked): un- + happy = unhappy; care + -less = careless; ''Their books are over there; they''re coming too'' uses their/there/they''re and too correctly.', null),
(3, 'Nouns and determiners: abstract, collective, countable and uncountable', '["3", "Nouns and determiners: abstract, collective, countable and uncountable", "Grammar: nouns", "identify abstract, collective, countable and uncountable nouns; choose correct determiners and quantifiers", "noun sorting; determiner sentence completion; picture description", "noun/determiner charts, picture cards", "School approved textbook"]', '### Week 3 — Nouns and determiners: abstract, collective, countable and uncountable
- **Subtopics:** common/proper/collective (applied); abstract nouns (kindness, honesty, courage); countable (books, chairs) vs uncountable (water, rice, information); a/an/the; some/any, much/many, a few/a little; possessive nouns with apostrophes (applied)
- **Objectives:** identify abstract, collective, countable and uncountable nouns; choose correct determiners and quantifiers
- **Activities:** noun sorting; determiner sentence completion; picture description
- **Resources:** noun/determiner charts, picture cards
- **Textbook:** School approved textbook — nouns and determiners: abstract, collective, countable and uncountable.

Worked examples (checked): Abstract: honesty, bravery. Uncountable: ''much water'', ''a little rice'' (not ''many waters'' in ordinary use); countable: ''many books'', ''a few chairs''.', null),
(4, 'Pronouns: reflexive, relative and indefinite', '["4", "Pronouns: reflexive, relative and indefinite", "Grammar: pronouns", "use reflexive, relative and indefinite pronouns correctly in sentences", "pronoun replacement; sentence joining with who/which/that", "pronoun chart, sentence strips", "School approved textbook"]', '### Week 4 — Pronouns: reflexive, relative and indefinite
- **Subtopics:** subject/object/possessive (applied); reflexive (myself, yourself, himself, herself, itself, ourselves, yourselves, themselves); relative (who, whom, whose, which, that) joining clauses; indefinite (someone, everybody, nobody, anything); pronoun agreement with noun
- **Objectives:** use reflexive, relative and indefinite pronouns correctly in sentences
- **Activities:** pronoun replacement; sentence joining with who/which/that
- **Resources:** pronoun chart, sentence strips
- **Textbook:** School approved textbook — pronouns: reflexive, relative and indefinite.

Worked examples (checked): ''I did it myself.'' ''The girl who won the prize is my friend.'' ''Everybody is present'' (singular verb with everybody).', null),
(5, 'Verbs: continuous and perfect forms; irregular verbs', '["5", "Verbs: continuous and perfect forms; irregular verbs", "Grammar: verbs", "use present/past continuous and present perfect forms; spell and use common irregular past forms", "tense timelines; verb-form tables; sentence transformation", "tense chart, verb cards", "School approved textbook"]', '### Week 5 — Verbs: continuous and perfect forms; irregular verbs
- **Subtopics:** present/past/future simple (applied); present continuous (is/are + -ing) and past continuous (was/were + -ing); present perfect (has/have + past participle) for recent actions or past actions whose result matters now (not with a stated past time: “I finished yesterday”, not “I have finished yesterday”); irregular verbs (go/went/gone, see/saw/seen, write/wrote/written, take/took/taken); subject–verb agreement
- **Objectives:** use present/past continuous and present perfect forms; spell and use common irregular past forms
- **Activities:** tense timelines; verb-form tables; sentence transformation
- **Resources:** tense chart, verb cards
- **Textbook:** School approved textbook — verbs: continuous and perfect forms; irregular verbs.

Worked examples (checked): ''She is reading now.'' ''They were playing when it rained.'' ''I have finished my work.'' go–went–gone; write–wrote–written.', null),
(6, 'Adjectives and adverbs: degrees of comparison', '["6", "Adjectives and adverbs: degrees of comparison", "Grammar: adjectives/adverbs", "compare with -er/-est and more/most; use irregular comparisons; form and place adverbs correctly", "comparison sentences from classroom objects; adverb spotting in passages", "comparison chart, picture cards", "School approved textbook"]', '### Week 6 — Adjectives and adverbs: degrees of comparison
- **Subtopics:** adjectives describing nouns; comparative and superlative (-er/-est for short words, more/most for longer); irregular (good/better/best, bad/worse/worst, far/farther/farthest); adverbs of manner, time, place and frequency; adverb formation with -ly and exceptions (fast, hard, well)
- **Objectives:** compare with -er/-est and more/most; use irregular comparisons; form and place adverbs correctly
- **Activities:** comparison sentences from classroom objects; adverb spotting in passages
- **Resources:** comparison chart, picture cards
- **Textbook:** School approved textbook — adjectives and adverbs: degrees of comparison.

Worked examples (checked): tall–taller–tallest; beautiful–more beautiful–most beautiful; good–better–best; ''She sings beautifully'' (manner); ''He arrived early'' (time).', null),
(7, 'Sentences: simple, compound and complex; clauses', '["7", "Sentences: simple, compound and complex; clauses", "Grammar: sentences", "build simple, compound and complex sentences; identify main and subordinate clauses; join with suitable conjunctions", "sentence combining; clause hunting; conjunction choice games", "sentence strips, conjunction chart", "School approved textbook"]', '### Week 7 — Sentences: simple, compound and complex; clauses
- **Subtopics:** simple sentence (one main clause); compound (and, but, or, so); complex (because, although, when, if, while, since); main clause makes sense alone, subordinate clause does not; avoiding run-on sentences and fragments
- **Objectives:** build simple, compound and complex sentences; identify main and subordinate clauses; join with suitable conjunctions
- **Activities:** sentence combining; clause hunting; conjunction choice games
- **Resources:** sentence strips, conjunction chart
- **Textbook:** School approved textbook — sentences: simple, compound and complex; clauses.

Worked examples (checked): Simple: ''The rain fell.'' Compound: ''The rain fell, so we stayed indoors.'' Complex: ''We stayed indoors because the rain fell heavily.''', null),
(8, 'Punctuation and dialogue: colons, semicolons, brackets and speech', '["8", "Punctuation and dialogue: colons, semicolons, brackets and speech", "Punctuation", "punctuate lists and dialogue; use colons, semicolons and brackets correctly", "punctuating unpunctuated passages; writing short dialogues", "punctuation chart, dialogue extracts", "School approved textbook"]', '### Week 8 — Punctuation and dialogue: colons, semicolons, brackets and speech
- **Subtopics:** capital letters, full stops, commas, apostrophes, speech marks (applied); colon before a list or explanation; semicolon joining closely related clauses and separating list items; brackets for extra information; question/exclamation marks in dialogue; new line for a new speaker
- **Objectives:** punctuate lists and dialogue; use colons, semicolons and brackets correctly
- **Activities:** punctuating unpunctuated passages; writing short dialogues
- **Resources:** punctuation chart, dialogue extracts
- **Textbook:** School approved textbook — punctuation and dialogue: colons, semicolons, brackets and speech.

Worked examples (checked): ''Bring the following: a ruler, a pencil and an eraser.'' ''The match was postponed; the field was flooded.'' ''My uncle (a farmer in Ejigbo) visited us.''', null),
(9, 'Writing: narrative, descriptive composition and formal letter', '["9", "Writing: narrative, descriptive composition and formal letter", "Writing", "plan and write a narrative and a descriptive composition; write a formal letter with correct layout", "planning with story maps; drafting, editing and publishing compositions and letters", "story maps, letter-layout chart, dictionaries", "School approved textbook"]', '### Week 9 — Writing: narrative, descriptive composition and formal letter
- **Subtopics:** narrative structure (beginning, problem, events, ending); descriptive writing with senses and figurative language (simile/metaphor); paragraphing and linking words; formal letter layout (addresses, date, salutation, subject heading, body, closing); editing for spelling, punctuation and tense
- **Objectives:** plan and write a narrative and a descriptive composition; write a formal letter with correct layout
- **Activities:** planning with story maps; drafting, editing and publishing compositions and letters
- **Resources:** story maps, letter-layout chart, dictionaries
- **Textbook:** School approved textbook — writing: narrative, descriptive composition and formal letter.

Worked examples (checked): Simile: ''as brave as a lion''; metaphor: ''the classroom was a beehive''. Formal letter opens ''Dear Sir/Madam,'' and closes ''Yours faithfully,'' when the name is not used.', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "apply Weeks 1–9 in comprehension, grammar and writing tasks", "mixed practice; class debate/reading aloud; textbook revision pages", "all term resources", "School approved textbook"]', '### Week 10 — Revision and challenge
- **Subtopics:** revision of Weeks 1–9 — inference/summary, vocabulary, nouns/determiners, pronouns, verb forms, comparison, sentence types, punctuation/dialogue, composition/formal letter. No new topic
- **Objectives:** apply Weeks 1–9 in comprehension, grammar and writing tasks
- **Activities:** mixed practice; class debate/reading aloud; textbook revision pages
- **Resources:** all term resources
- **Textbook:** School approved textbook — revision and challenge.

Worked examples (checked): mixed comprehension, grammar and writing tasks from the school approved textbook revision pages.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'english-studies', 'English Studies', 'english', 1, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Reading comprehension: inference, main idea and summary', '["1", "Reading comprehension: inference, main idea and summary", "Reading: comprehension", "read longer passages; infer meaning; state main idea; summarise in own words — JSS-ready", "guided reading; evidence highlighting; summary frames", "approved textbook reader, passage charts", "School approved textbook"]', '### Week 1 — Reading comprehension: inference, main idea and summary
- **Subtopics:** Passages about 250–350 words; literal vs inference questions; writer''s purpose; main idea vs detail; summary in 3–5 sentences keeping only key points; vocabulary from context.
- **Objectives:** pupils can read longer passages; infer meaning; state main idea; summarise in own words — JSS-ready.
- **Activities:** guided reading; evidence highlighting; summary frames.
- **Resources:** approved textbook reader, passage charts.
- **Textbook:** School approved textbook — reading comprehension: inference, main idea and summary.

Examples (checked): Inference: ''Ada folded her umbrella and smiled at the clear sky'' suggests the rain had stopped — evidence is in the text. Summary keeps who/what/where/why; it drops examples and repeated details. Answer in full sentences and point to the line that proves it.', null),
(2, 'Vocabulary: idioms, homophones, affixes and dictionary skills', '["2", "Vocabulary: idioms, homophones, affixes and dictionary skills", "Vocabulary", "use idioms correctly; distinguish homophones; build words with prefixes/suffixes; use dictionary and thesaurus", "idiom matching; homophone sentences; dictionary races", "dictionaries, thesaurus, word cards", "School approved textbook"]', '### Week 2 — Vocabulary: idioms, homophones, affixes and dictionary skills
- **Subtopics:** Idioms (break the ice, piece of cake, once in a blue moon); homophones (their/there/they''re, to/too/two, hear/here); prefixes re-, un-, dis-, mis-, pre-; suffixes -ness,-ful,-less,-ly,-ment; guide words, multiple meanings.
- **Objectives:** pupils can use idioms correctly; distinguish homophones; build words with prefixes/suffixes; use dictionary and thesaurus.
- **Activities:** idiom matching; homophone sentences; dictionary races.
- **Resources:** dictionaries, thesaurus, word cards.
- **Textbook:** School approved textbook — vocabulary: idioms, homophones, affixes and dictionary skills.

Examples (checked): ''The test was a piece of cake'' means it was very easy — not food. Their house is over there; they''re coming home. mis- + understand = misunderstand; happy + -ness = happiness (y→i).', null),
(3, 'Nouns and pronouns: abstract, countable, agreement', '["3", "Nouns and pronouns: abstract, countable, agreement", "Grammar: nouns and pronouns", "use abstract/collective/countable/uncountable nouns; pronoun–antecedent agreement; reflexive pronouns", "noun sorting; paragraph editing", "word cards, textbook", "School approved textbook"]', '### Week 3 — Nouns and pronouns: abstract, countable, agreement
- **Subtopics:** Abstract nouns (honesty, courage); countable/uncountable (books/water, much/many, few/little); collective nouns; pronouns agree in number/gender; reflexive myself, yourself, himself, herself, itself, ourselves, yourselves, themselves; possessive determiners vs pronouns.
- **Objectives:** pupils can use abstract/collective/countable/uncountable nouns; pronoun–antecedent agreement; reflexive pronouns.
- **Activities:** noun sorting; paragraph editing.
- **Resources:** word cards, textbook.
- **Textbook:** School approved textbook — nouns and pronouns: abstract, countable, agreement.

Examples (checked): Honesty is an abstract noun — you cannot touch it. How many books? How much water? (countable vs uncountable). Each pupil should bring his or her book. The pupils brought their books. I did it myself; they did it themselves.', null),
(4, 'Verbs: tenses, subject–verb agreement, irregular and modal verbs', '["4", "Verbs: tenses, subject–verb agreement, irregular and modal verbs", "Grammar: verbs", "use present/past/future and present perfect simply; correct subject–verb agreement; use modal verbs can/must/should/may", "timeline work; sentence correction; verb tables", "timeline chart, verb cards", "School approved textbook"]', '### Week 4 — Verbs: tenses, subject–verb agreement, irregular and modal verbs
- **Subtopics:** Simple tenses revised; present perfect have/has + past participle for recent/result actions (I have finished); irregular go-went-gone, write-wrote-written; agreement: he goes/they go, each/everyone + singular verb; modal can/must/should/may.
- **Objectives:** pupils can use present/past/future and present perfect simply; correct subject–verb agreement; use modal verbs can/must/should/may.
- **Activities:** timeline work; sentence correction; verb tables.
- **Resources:** timeline chart, verb cards.
- **Textbook:** School approved textbook — verbs: tenses, subject–verb agreement and irregular verbs.

Examples (checked): She has written her letter. They have gone home. Everyone is present (not ''are''). The list of names is on the table. You should revise; you must not copy; may I come in?', null),
(5, 'Adjectives, adverbs, active and passive voice', '["5", "Adjectives, adverbs, active and passive voice", "Grammar: adjectives, adverbs, voice", "compare with adjectives/adverbs; change simple active sentences to passive and back", "describe-and-compare; sentence transformation", "picture cards, sentence strips", "School approved textbook"]', '### Week 5 — Adjectives, adverbs, active and passive voice
- **Subtopics:** Comparative/superlative incl. irregular good-better-best, bad-worse-worst; adverbs of manner/time/place/frequency; active: The boy kicked the ball → passive: The ball was kicked by the boy; when passive is useful (doer unknown).
- **Objectives:** pupils can compare with adjectives/adverbs; change simple active sentences to passive and back.
- **Activities:** describe-and-compare; sentence transformation.
- **Resources:** picture cards, sentence strips.
- **Textbook:** School approved textbook — adjectives, adverbs, active and passive voice.

Examples (checked): This is the worst road; that one is better. She speaks English fluently and always arrives early. Active: Mary wrote the letter. Passive: The letter was written by Mary.', null),
(6, 'Sentences: clauses, conjunctions and sentence types', '["6", "Sentences: clauses, conjunctions and sentence types", "Grammar: sentences", "identify subject/predicate; join clauses with conjunctions; write simple, compound and complex sentences", "sentence-strip joining; clause sorting", "sentence strips, textbook", "School approved textbook"]', '### Week 6 — Sentences: clauses, conjunctions and sentence types
- **Subtopics:** Subject and predicate; coordinating conjunctions and/but/or/so; subordinating because/when/if/although/while; statements, questions, commands, exclamations; avoiding run-on sentences and fragments.
- **Objectives:** pupils can identify subject/predicate; join clauses with conjunctions; write simple, compound and complex sentences.
- **Activities:** sentence-strip joining; clause sorting.
- **Resources:** sentence strips, textbook.
- **Textbook:** School approved textbook — sentences: clauses, conjunctions and sentence types.

Examples (checked): Although it rained, we played outside. (complex) We wanted to play, but it rained. (compound) Fragment: ''Because it rained.'' — needs a main clause to stand alone.', null),
(7, 'Punctuation and direct/indirect speech', '["7", "Punctuation and direct/indirect speech", "Writing: punctuation and speech", "punctuate dialogue correctly; report speech simply (said that…); use colon/semicolon awareness", "dialogue writing; reporting game", "passage charts, textbook", "School approved textbook"]', '### Week 7 — Punctuation and direct/indirect speech
- **Subtopics:** Speech marks, comma before reporting clause, capital start; question marks in dialogue; indirect speech tense/backshift simply (I am tired → he said he was tired); commas in lists/after clauses; apostrophes revised; colon before a list; semicolon joining closely related clauses.
- **Objectives:** pupils can punctuate dialogue correctly; report speech simply (said that…); use colon/semicolon awareness.
- **Activities:** dialogue writing; reporting game.
- **Resources:** passage charts, textbook.
- **Textbook:** School approved textbook — punctuation and direct/indirect speech.

Examples (checked): ''I am ready,'' said Musa. ''Are you ready?'' asked Ada. Direct: ''I am tired,'' he said. Indirect: He said that he was tired. Bring these items: a ruler, a pencil and an eraser. The match was postponed; the field was flooded.', null),
(8, 'Writing: narrative and descriptive composition', '["8", "Writing: narrative and descriptive composition", "Writing: composition", "plan and write a narrative with beginning–problem–ending; describe a person/place with precise vocabulary", "story planning; vocabulary banks; drafting/editing", "writing frames, word banks", "School approved textbook"]', '### Week 8 — Writing: narrative and descriptive composition
- **Subtopics:** Story mountain; paragraphing; dialogue in stories; descriptive senses vocabulary; strong verbs; editing checklist: capitals, punctuation, tense, spelling, paragraph breaks; length about 180–250 words.
- **Objectives:** pupils can plan and write a narrative with beginning–problem–ending; describe a person/place with precise vocabulary.
- **Activities:** story planning; vocabulary banks; drafting/editing.
- **Resources:** writing frames, word banks.
- **Textbook:** School approved textbook — writing: narrative and descriptive composition.

Examples (checked): Weak: ''The man walked.'' Stronger: ''The old farmer trudged slowly along the dusty path.'' Each new speaker starts a new paragraph in dialogue. Plan first: who, where, problem, events, ending — then write.', null),
(9, 'Writing: formal letter, summary and speaking for JSS', '["9", "Writing: formal letter, summary and speaking for JSS", "Writing and speaking", "write a formal letter with correct layout; summarise a passage; present/debate a view politely", "letter layout practice; summary tasks; class debate", "letter frames, textbook", "School approved textbook"]', '### Week 9 — Writing: formal letter, summary and speaking for JSS
- **Subtopics:** Formal letter: sender address, date, receiver address, salutation (Dear Sir/Madam), heading, body, Yours faithfully/sincerely; application/request letters; summary skills; debate: point–reason–example, listening and polite disagreement.
- **Objectives:** pupils can write a formal letter with correct layout; summarise a passage; present/debate a view politely.
- **Activities:** letter layout practice; summary tasks; class debate.
- **Resources:** letter frames, textbook.
- **Textbook:** School approved textbook — writing: formal letter, summary and speaking for JSS.

Examples (checked): Dear Sir/Madam … Yours faithfully, (when name unknown). Dear Mr Bello … Yours sincerely, Formal: ''I write to request…'' not ''Hi, please give me…'' Debate frame: I believe … because … For example … Therefore …', null),
(10, 'Revision and JSS-readiness challenge', '["10", "Revision and JSS-readiness challenge", "All term themes", "apply Weeks 1–9 under gentle time limits; edit own work with a checklist", "stations; mixed textbook revision; timed writing", "all above", "School approved textbook"]', '### Week 10 — Revision and JSS-readiness challenge
- **Subtopics:** Revision of comprehension, vocabulary, grammar, punctuation/speech and writing. No new topic.
- **Objectives:** pupils can apply Weeks 1–9 under gentle time limits; edit own work with a checklist.
- **Activities:** stations; mixed textbook revision; timed writing.
- **Resources:** all above.
- **Textbook:** School approved textbook — revision and JSS-readiness challenge.

Examples (checked): Editing pass 1: meaning. Pass 2: punctuation/capitals. Pass 3: spelling. Read your answer aloud in your head — missing words show up.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'english-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 6, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["1. Suratul Fatiha treatment (Week 2): Arabic text, transliteration and simple meaning are given together below. Confirm this treatment, the transliteration spelling and the simple-meaning wording with the school''s Islamic Studies teacher.\n2. Prophets (Week 5): only the named examples below are taught. The total number of prophets is not stated in these notes because that count is unconfirmed in the allocation control note. Confirm the count and the list of names with the school''s Islamic Studies teacher before adding any total."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Arabic alphabet fluency', '["1", "Arabic alphabet fluency", "The 28 Arabic letters; letter names; reading from right to left", "Name and recognise the 28 Arabic letters; read letters from right to left", "Point-and-say letter drill; letter card matching; tracing letters", "Arabic letter chart, letter cards, slate/board"]', '- **Week 1 — Arabic alphabet fluency:** Subtopics: The 28 Arabic letters; letter names; reading from right to left. Objectives: Name and recognise the 28 Arabic letters; read letters from right to left. Activities: Point-and-say letter drill; letter card matching; tracing letters. Resources: Arabic letter chart, letter cards, slate/board.', 'TOPIC: The Arabic Alphabet

Meaning: The Arabic alphabet is the set of letters used to write Arabic, the language of the Qur''an. There are 28 letters in the Arabic alphabet. We read and write Arabic from right to left.

The 28 Arabic Letters:
1. ا — Alif
2. ب — Ba
3. ت — Ta
4. ث — Tha
5. ج — Jim
6. ح — Ha (ḥā)
7. خ — Kha
8. د — Dal
9. ذ — Dhal
10. ر — Ra
11. ز — Zay
12. س — Sin
13. ش — Shin
14. ص — Sad
15. ض — Dad
16. ط — Ta (heavy)
17. ظ — Za (heavy)
18. ع — Ayn
19. غ — Ghayn
20. ف — Fa
21. ق — Qaf
22. ك — Kaf
23. ل — Lam
24. م — Mim
25. ن — Nun
26. ه — Ha (hā)
27. و — Waw
28. ي — Ya

Examples:
1. The first letter is Alif (ا).
2. The last letter is Ya (ي).
3. We start reading Arabic from the right side of the page.

Importance of Learning the Arabic Letters:
1. The letters help us to read the Qur''an.
2. The letters help us to read and write Arabic words.
3. Learning the letters well makes recitation easy.

Care:
1. Handle books containing the Qur''an or Arabic letters with respect.
2. Keep our hands clean when we touch the Qur''an.
3. Do not throw or tear books with Arabic writing.'),
(2, 'Suratul Fatiha recitation fluency', '["2", "Suratul Fatiha recitation fluency", "Reciting Suratul Fatiha; simple meaning", "Recite Suratul Fatiha fluently and respectfully; say its simple meaning", "Listen-and-repeat recitation, verse by verse; group recitation", "Qur''an (teacher-handled), Suratul Fatiha chart"]', '- **Week 2 — Suratul Fatiha recitation fluency:** Subtopics: Reciting Suratul Fatiha; simple meaning. Objectives: Recite Suratul Fatiha fluently and respectfully; say its simple meaning. Activities: Listen-and-repeat recitation, verse by verse; group recitation. Resources: Qur''an (teacher-handled), Suratul Fatiha chart.', 'TOPIC: Suratul Fatiha

Meaning: Suratul Fatiha is the first surah (chapter) of the Qur''an. It has seven verses. We recite Suratul Fatiha in every rak''ah (one unit of prayer) of our prayers. "Al-Fatiha" means "The Opening".

Suratul Fatiha in Arabic:

بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ
الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ
الرَّحْمَٰنِ الرَّحِيمِ
مَالِكِ يَوْمِ الدِّينِ
إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ
اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ
صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ

How We Say It (Transliteration):
1. Bismillahir-Rahmanir-Rahim.
2. Alhamdu lillahi Rabbil-''alamin.
3. Ar-Rahmanir-Rahim.
4. Maliki yawmid-din.
5. Iyyaka na''budu wa iyyaka nasta''in.
6. Ihdinas-siratal-mustaqim.
7. Siratal-ladhina an''amta ''alayhim, ghayril-maghdubi ''alayhim wa lad-daalleen.

Simple Meaning:
1. In the name of Allah, the Most Merciful, the Most Kind.
2. All praise belongs to Allah, the Lord of all the worlds.
3. The Most Merciful, the Most Kind.
4. The Master of the Day of Judgement (the Day Allah judges everyone).
5. You alone we worship, and You alone we ask for help.
6. Guide us on the straight path.
7. The path of those You have blessed, not the path of those who earned Your anger, nor of those who went astray.

Importance of Suratul Fatiha:
1. We recite it in every rak''ah (one unit) of prayer.
2. It teaches us to praise Allah and thank Him.
3. It teaches us to ask Allah alone for help and guidance.

Care:
1. Recite slowly and clearly.
2. Sit properly and listen with respect when the Qur''an is recited.
3. Keep our hands clean when we touch the Qur''an.'),
(3, 'Belief in Allah and Prophet Muhammad', '["3", "Belief in Allah and Prophet Muhammad", "Allah is One, our Creator; Prophet Muhammad (peace be upon him) is Allah''s Messenger", "Say that Allah is One and made everything; say that Prophet Muhammad (peace be upon him) is Allah''s Messenger", "Short talk and question-and-answer; saying the Shahadah together", "Picture cards of creation (sun, moon, trees, animals; no depiction of Allah or any prophet)"]', '- **Week 3 — Belief in Allah and Prophet Muhammad:** Subtopics: Allah is One, our Creator; Prophet Muhammad (peace be upon him) is Allah''s Messenger. Objectives: Say that Allah is One and made everything; say that Prophet Muhammad (peace be upon him) is Allah''s Messenger. Activities: Short talk and question-and-answer; saying the Shahadah together. Resources: Picture cards of creation (sun, moon, trees, animals; no depiction of Allah or any prophet).', 'TOPIC: Belief in Allah and Prophet Muhammad (peace be upon him)

Meaning: Belief means knowing in our heart that something is true. Muslims believe in Allah and in Prophet Muhammad (peace be upon him).

Belief in Allah:
1. Allah is One. There is no god but Allah.
2. Allah made everything: the sun, the moon, the stars, the trees, the animals and us.
3. Allah gives us food, water, air and life.
4. Allah sees and hears everything.
5. Allah is Most Merciful and Most Kind.
6. We worship Allah alone and ask Him alone for help.

Belief in Prophet Muhammad (peace be upon him):
1. Prophet Muhammad (peace be upon him) is the Messenger of Allah.
2. Allah sent him to teach people to worship Allah alone and to do good.
3. The Qur''an was revealed to Prophet Muhammad (peace be upon him).
4. We love Prophet Muhammad (peace be upon him) and follow his good example.
5. When we say his name, we say "peace be upon him".

The Shahadah:
1. "La ilaha illallah, Muhammadur-Rasulullah."
2. It means: "There is no god but Allah, and Muhammad is the Messenger of Allah."

Importance of This Belief:
1. It teaches us to worship Allah alone.
2. It teaches us to thank Allah for everything He gives us.
3. It teaches us to follow the good example of Prophet Muhammad (peace be upon him).'),
(4, 'Ablution practical sequence', '["4", "Ablution practical sequence", "Meaning of ablution (wudu); steps of ablution in order", "Say what ablution means; perform the steps of ablution in the correct order", "Teacher demonstration; children practise the sequence in order with water", "Clean water, bowl/jug, towel, ablution step chart"]', '- **Week 4 — Ablution practical sequence:** Subtopics: Meaning of ablution (wudu); steps of ablution in order. Objectives: Say what ablution means; perform the steps of ablution in the correct order. Activities: Teacher demonstration; children practise the sequence in order with water. Resources: Clean water, bowl/jug, towel, ablution step chart.', 'TOPIC: Ablution (Wudu)

Meaning: Ablution, called wudu in Arabic, is washing some parts of the body with clean water in a special order before prayer. Ablution makes us clean and ready to pray.

Steps of Ablution in Order:
1. Say "Bismillah" (in the name of Allah) and intend in the heart to make ablution.
2. Wash the hands up to the wrists three times.
3. Rinse the mouth with water three times.
4. Sniff water into the nose gently and blow it out three times.
5. Wash the face three times.
6. Wash the right arm up to the elbow three times, then the left arm up to the elbow three times.
7. Wipe the head once with wet hands.
8. Wipe the ears once with wet fingers, using the same wetness as the head.
9. Wash the right foot up to the ankle three times, then the left foot up to the ankle three times.

Note: We wash the right side before the left side. We do the steps in order, one after the other.

Importance of Ablution:
1. Ablution makes us clean for prayer.
2. Allah loves cleanliness.
3. Ablution washes away dirt from our hands, face, arms and feet.
4. We must make ablution before we pray.

Care:
1. Use clean water for ablution.
2. Do not waste water. Use only what you need.
3. Do not splash water on others.
4. Dry your hands and feet after ablution so that you do not slip.'),
(5, 'Prophets of Allah', '["5", "Prophets of Allah", "Meaning of a prophet; named examples of prophets", "Say what a prophet is; name examples of prophets of Allah with respect", "Name-and-repeat; picture/story cards", "Prophet name cards (names only, no depiction of prophets)"]', '- **Week 5 — Prophets of Allah:** Subtopics: Meaning of a prophet; named examples of prophets. Objectives: Say what a prophet is; name examples of prophets of Allah with respect. Activities: Name-and-repeat; picture/story cards. Resources: Prophet name cards (names only, no depiction of prophets).', 'TOPIC: Prophets of Allah

Meaning: A prophet is a special person chosen by Allah to teach people to worship Allah alone and to do good deeds. Allah sent prophets to guide people.

Examples of Prophets of Allah:
1. Prophet Adam (peace be upon him)
2. Prophet Nuh (peace be upon him)
3. Prophet Ibrahim (peace be upon him)
4. Prophet Musa (peace be upon him)
5. Prophet Isa (peace be upon him)
6. Prophet Muhammad (peace be upon him)

Note: These are examples of the prophets of Allah. Prophet Muhammad (peace be upon him) is the last prophet.

What the Prophets Taught:
1. Worship Allah alone.
2. Pray to Allah and thank Him.
3. Tell the truth and be honest.
4. Be kind to parents, family and neighbours.
5. Do good deeds and stay away from bad deeds.

Importance of the Prophets:
1. The prophets showed people the right way to live.
2. We learn good manners from the prophets.
3. We love and respect all the prophets of Allah.

Care:
1. Say "peace be upon him" when we say the name of a prophet.
2. Speak about the prophets with respect.
3. Follow their good example in our daily life.'),
(6, 'Good manners I', '["6", "Good manners I", "Greetings; respect for parents, teachers and elders", "Greet with \"As-salamu alaikum\"; show respect to parents, teachers and elders", "Greeting practice in pairs; role-play respecting elders", "Picture cards"]', '- **Week 6 — Good manners I:** Subtopics: Greetings; respect for parents, teachers and elders. Objectives: Greet with "As-salamu alaikum"; show respect to parents, teachers and elders. Activities: Greeting practice in pairs; role-play respecting elders. Resources: Picture cards.', 'TOPIC: Greetings and Respect

Meaning: Good manners are the nice ways we speak and behave with other people. A greeting is what we say when we meet somebody. Respect means treating people in a kind and honourable way.

Greetings in Islam:
1. When we meet a Muslim, we say "As-salamu alaikum", which means "Peace be upon you".
2. We reply "Wa alaikumus-salam", which means "And peace be upon you too".
3. We greet our parents, teachers, friends and neighbours.
4. We greet with a smile and a kind voice.
5. We say "Bismillah" before we eat and before we start good work.
6. We say "Alhamdulillah" to thank Allah, for example after eating and after sneezing.

Ways to Show Respect:
1. Listen to mummy, daddy and our teachers.
2. Speak politely. Do not shout at elders.
3. Stand up and greet elders when they come in.
4. Help elders, for example by carrying a light bag or giving them a seat.
5. Do not interrupt when an elder is speaking.
6. Knock before entering a room.

Importance of Greetings and Respect:
1. Greetings spread peace and love among people.
2. Respect makes parents, teachers and elders happy with us.
3. Allah loves good manners.
4. People like to be with a child who has good manners.'),
(7, 'Good manners II — Honesty', '["7", "Good manners II — Honesty", "Meaning of honesty; telling the truth; returning what is not ours", "Say what honesty means; tell the truth; return lost property", "Short stories and discussion; role-play returning a lost item", "Story/picture cards, a lost-item prop"]', '- **Week 7 — Good manners II — Honesty:** Subtopics: Meaning of honesty; telling the truth; returning what is not ours. Objectives: Say what honesty means; tell the truth; return lost property. Activities: Short stories and discussion; role-play returning a lost item. Resources: Story/picture cards, a lost-item prop.', 'TOPIC: Honesty

Meaning: Honesty means telling the truth and not taking what does not belong to us. An honest person says what is true and does what is right.

Examples of Honesty:
1. Saying the truth about what happened, even if we made a mistake.
2. Saying "I broke the cup by mistake. I am sorry."
3. Returning a lost pencil, money or toy to the owner or to the teacher.
4. Not taking another child''s food, book or toy without permission.
5. Doing our own work and not copying another child''s work.
6. Keeping a promise we made.

Examples of Dishonesty to Avoid:
1. Lying to mummy, daddy or the teacher.
2. Blaming another child for what we did.
3. Hiding something that belongs to another person.
4. Taking things from a shop or from home without permission.

Importance of Honesty:
1. Allah loves honest people.
2. People trust an honest child.
3. Honesty keeps our heart clean and happy.
4. The prophets of Allah were honest. Prophet Muhammad (peace be upon him) was known as Al-Amin, the trustworthy one.

Note: If we make a mistake, we tell the truth, say sorry, and try not to do it again.'),
(8, 'Good manners III — Kindness', '["8", "Good manners III — Kindness", "Meaning of kindness; kindness to people and animals", "Say what kindness means; show kindness to family, friends and animals", "Kindness role-play; sharing activity", "Picture cards"]', '- **Week 8 — Good manners III — Kindness:** Subtopics: Meaning of kindness; kindness to people and animals. Objectives: Say what kindness means; show kindness to family, friends and animals. Activities: Kindness role-play; sharing activity. Resources: Picture cards.', 'TOPIC: Kindness

Meaning: Kindness means being gentle, helpful and caring to people and animals. A kind person does good to others and does not hurt them.

Examples of Kindness to People:
1. Helping mummy and daddy at home.
2. Sharing toys, books and food with friends.
3. Helping a friend who has fallen down.
4. Speaking with soft, kind words. Not insulting or mocking anybody.
5. Visiting a sick friend or neighbour with our parents.
6. Giving food or water to a hungry or thirsty person.
7. Forgiving a friend who says sorry.

Examples of Kindness to Animals:
1. Giving a hen, goat or cat food and clean water.
2. Not beating or throwing stones at animals.
3. Not pulling the tail or ears of an animal.
4. Letting animals rest and not overloading them.

Importance of Kindness:
1. Allah loves kind people and rewards kindness.
2. Kindness makes family and friends happy.
3. Kindness spreads love in our home, school and community.
4. Prophet Muhammad (peace be upon him) was very kind to people and animals.

Note: Even a smile to another person is a kind deed.'),
(9, 'Cleanliness', '["9", "Cleanliness", "Clean body, clothes and surroundings; cleanliness in Islam", "Keep body, clothes and classroom clean; say why cleanliness is important in Islam", "Hand-washing practice; classroom tidying", "Soap, clean water, towel, bin"]', '- **Week 9 — Cleanliness:** Subtopics: Clean body, clothes and surroundings; cleanliness in Islam. Objectives: Keep body, clothes and classroom clean; say why cleanliness is important in Islam. Activities: Hand-washing practice; classroom tidying. Resources: Soap, clean water, towel, bin.', 'TOPIC: Cleanliness in Islam

Meaning: Cleanliness means keeping our body, clothes and surroundings clean and free from dirt. Islam teaches us to be clean at all times.

Examples of Cleanliness:
1. Making ablution before prayer.
2. Washing hands with soap before eating and after using the toilet.
3. Bathing every day and brushing our teeth.
4. Wearing clean clothes.
5. Keeping our classroom, home and mosque clean.
6. Putting rubbish in the bin, not on the floor.
7. Using clean water and keeping water containers covered.

Importance of Cleanliness:
1. Allah loves those who keep themselves clean.
2. Cleanliness keeps us healthy and stops sickness.
3. A clean body and clean clothes make us feel good.
4. A clean classroom and home are pleasant for everybody.
5. Cleanliness is part of our faith.

Care:
1. Do not throw rubbish on the road or in the gutter.
2. Do not spit on the floor.
3. Wash after using the toilet and flush or pour water.
4. Keep our prayer mat and prayer clothes clean.'),
(10, 'Revision', '["10", "Revision", "Arabic letters, Suratul Fatiha, belief, ablution, prophets and good manners from Weeks 1–9", "Show what they remember from the term", "Letter games, group recitation, ablution sequence practice, manners role-play", "Letter cards, Suratul Fatiha chart, ablution step chart, picture cards"]', '- **Week 10 — Revision:** Subtopics: Arabic letters, Suratul Fatiha, belief, ablution, prophets and good manners from Weeks 1–9. Objectives: Show what they remember from the term. Activities: Letter games, group recitation, ablution sequence practice, manners role-play. Resources: Letter cards, Suratul Fatiha chart, ablution step chart, picture cards.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision means learning again what we have learned before, so that we remember it well.

Things We Learned This Term:
1. The Arabic alphabet has 28 letters. We read Arabic from right to left, starting with Alif (ا) and ending with Ya (ي).
2. Suratul Fatiha is the first surah of the Qur''an. It has seven verses. We recite it in every rak''ah (one unit) of prayer.
3. Allah is One. Allah made everything. Prophet Muhammad (peace be upon him) is the Messenger of Allah.
4. Ablution (wudu) is washing in a special order before prayer: hands, mouth, nose, face, arms to the elbows, wipe head and ears, then feet to the ankles.
5. A prophet is chosen by Allah to teach people to worship Allah alone and do good. Examples are Adam, Nuh, Ibrahim, Musa, Isa and Muhammad (peace be upon them).
6. We greet with "As-salamu alaikum" and respect parents, teachers and elders.
7. Honesty means telling the truth and returning what is not ours.
8. Kindness means being gentle and helpful to people and animals.
9. Cleanliness means keeping our body, clothes and surroundings clean. Allah loves cleanliness.

Good Manners to Remember:
1. Say "Bismillah" before eating and starting good work.
2. Say "Alhamdulillah" to thank Allah.
3. Say "peace be upon him" after the name of a prophet.
4. Tell the truth, be kind, and keep clean every day.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 6, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["1. **Surah selection (Weeks 2–4):** Short Surah I = **Suratul Ikhlas (112)** and Short Surah II = **Suratul Falaq (113)** are MOA selections. Confirm selection, order, Arabic text, transliteration spelling and simple-meaning wording with the school''s Islamic Studies teacher.\n2. **Names of Allah (Week 5):** Ten names are selected below as a starter set. Confirm how many names, and which names, the school wants at this level.\n3. No depiction of Allah or any prophet is used anywhere in these notes. Picture resources must follow the same rule.\n4. Arabic is read and written right to left. Check Arabic rendering/RTL order in the printed layout.\n5. Arabic text is simplified vocalised text, not full Uthmani script (e.g. Ikhlas 112:4 small waw; Falaq dagger alifs). Verify against the school''s approved mushaf before printing. Suratul Nas (114) is omitted in this MOA pair — confirm.", "(selection to confirm — see flag)"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Arabic letters: fluency and joining awareness', '["1", "Arabic letters: fluency and joining awareness", "28 letters fluently; letters join in words; letters that do not join to the next letter", "Name and read the 28 letters fluently; recognise joined letters in short words", "Letter drill; joined-letter spotting in word cards; tracing joined forms", "Arabic letter chart, joined-word cards"]', '- **Week 1 — Arabic letters: fluency and joining awareness:** Subtopics: 28 letters fluently; letters join in words; letters that do not join to the next letter. Objectives: Name and read the 28 letters fluently; recognise joined letters in short words. Activities: Letter drill; joined-letter spotting in word cards; tracing joined forms. Resources: Arabic letter chart, joined-word cards.', 'TOPIC: Arabic Letters Fluently; Letters Join Together

Meaning: Arabic has 28 letters. We read and write Arabic from right to left. In Arabic words, most letters join to the letter after them, so a letter can look a little different inside a word.

The 28 Arabic Letters (read right to left):
1. ا ب ت ث ج ح خ د ذ ر
2. ز س ش ص ض ط ظ ع غ ف
3. ق ك ل م ن ه و ي

Letters That Join:
1. Most Arabic letters join to the next letter in a word.
2. Example: ب + ا joined in a word can look like با.
3. Example: س + ل + ا + م joined makes سلام (salam — peace).
4. Example: ك + ت + ا + ب joined makes كتاب (kitab — book).

Letters That Do Not Join to the Next Letter:
1. Six letters do not join to the letter after them: ا د ذ ر ز و.
2. They can join to the letter before them.
3. After one of these letters, the next letter starts a new joined part.
4. Example: in باب (bab — door), the ا does not join to the last ب.

Examples of Joined Words:
1. سلام — salam — peace
2. كتاب — kitab — book
3. باب — bab — door
4. نور — nur — light

Importance of Joining Awareness:
1. It helps us read words in the Qur''an.
2. It helps us recognise a letter even when its shape changes in a word.
3. It helps us write Arabic words correctly.

Care:
1. Handle books containing the Qur''an or Arabic writing with respect.
2. Keep hands clean when touching the Qur''an.
3. Read Arabic from right to left, not left to right.'),
(2, 'Short Surah I: recitation — Suratul Ikhlas', '["2", "Short Surah I: recitation — Suratul Ikhlas", "Reciting Suratul Ikhlas verse by verse, fluently", "Recite Suratul Ikhlas correctly and respectfully", "Listen-and-repeat; group and individual recitation", "Qur''an (teacher-handled), surah chart"]', '- **Week 2 — Short Surah I: recitation — Suratul Ikhlas:** Subtopics: Reciting Suratul Ikhlas verse by verse, fluently. Objectives: Recite Suratul Ikhlas correctly and respectfully. Activities: Listen-and-repeat; group and individual recitation. Resources: Qur''an (teacher-handled), surah chart.', 'TOPIC: Suratul Ikhlas — Recitation

Meaning: A surah is a chapter of the Qur''an. Suratul Ikhlas is a short surah with four verses. "Al-Ikhlas" means sincerity — worshipping Allah alone with a true heart.

Suratul Ikhlas in Arabic (read right to left):

بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ
قُلْ هُوَ اللَّهُ أَحَدٌ
اللَّهُ الصَّمَدُ
لَمْ يَلِدْ وَلَمْ يُولَدْ
وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ

How We Say It (Transliteration):
1. Bismillahir-Rahmanir-Rahim.
2. Qul huwallahu ahad.
3. Allahus-samad.
4. Lam yalid wa lam yulad.
5. Wa lam yakul-lahu kufuwan ahad.

Recitation Points:
1. Recite slowly and clearly, verse by verse.
2. Stop a little at the end of each verse.
3. Listen carefully when others recite.
4. Sit properly and respectfully during recitation.

Importance of Suratul Ikhlas:
1. It teaches us that Allah is One.
2. It is short and we can recite it in our prayers.
3. It reminds us to worship Allah alone.

Care:
1. Keep hands clean when touching the Qur''an.
2. Do not talk or play while the Qur''an is being recited.
3. Recite with respect, not in a shouting voice.'),
(3, 'Short Surah I: simple meaning and lesson', '["3", "Short Surah I: simple meaning and lesson", "Meaning of each verse; Allah is One; lesson for daily life", "Say the simple meaning; say Allah is One and has no partner", "Verse-meaning matching; short discussion", "Surah chart, meaning cards"]', '- **Week 3 — Short Surah I: simple meaning and lesson:** Subtopics: Meaning of each verse; Allah is One; lesson for daily life. Objectives: Say the simple meaning; say Allah is One and has no partner. Activities: Verse-meaning matching; short discussion. Resources: Surah chart, meaning cards.', 'TOPIC: Suratul Ikhlas — Simple Meaning

Meaning: The meaning of a surah tells us what its words say. Suratul Ikhlas tells us about Allah: He is One, and there is nothing like Him.

Simple Meaning, Verse by Verse:
1. "Say: He is Allah, the One." — Allah is One. There is no god but Allah.
2. "Allah, the Eternal, the One we all need." — Allah lives forever. He needs nothing. We need Him for everything.
3. "He does not give birth, and He was not born." — Allah has no children and no parents.
4. "And there is no one equal to Him." — Nothing and nobody is like Allah or equal to Him.

Words to Know:
1. Ahad — the One.
2. As-Samad — the Eternal, the One everyone needs.
3. Kufuwan — equal or like.

Lesson for Our Daily Life:
1. Worship Allah alone. Do not worship anything else.
2. Ask Allah alone for help.
3. Thank Allah for food, water, health and family.
4. Remember Allah is One when we pray and when we make dua (supplication — asking Allah).

Importance of Knowing the Meaning:
1. We understand what we recite in prayer.
2. Our hearts become sincere — true in worshipping Allah alone.
3. We love Allah more when we know Him.

Care:
1. Speak about Allah with respect.
2. Do not draw or make a picture of Allah. Nothing is like Him.'),
(4, 'Short Surah II: recitation and meaning — Suratul Falaq', '["4", "Short Surah II: recitation and meaning — Suratul Falaq", "Reciting Suratul Falaq; simple meaning; seeking Allah''s protection", "Recite Suratul Falaq; say its simple meaning", "Listen-and-repeat; meaning matching", "Qur''an (teacher-handled), surah chart"]', '- **Week 4 — Short Surah II: recitation and meaning — Suratul Falaq:** Subtopics: Reciting Suratul Falaq; simple meaning; seeking Allah''s protection. Objectives: Recite Suratul Falaq; say its simple meaning. Activities: Listen-and-repeat; meaning matching. Resources: Qur''an (teacher-handled), surah chart.', 'TOPIC: Suratul Falaq — Recitation and Simple Meaning

Meaning: Suratul Falaq is a short surah with five verses. "Al-Falaq" means the daybreak — the light of early morning. In this surah we ask Allah to protect us from harm.

Suratul Falaq in Arabic (read right to left):

بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ
قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ
مِن شَرِّ مَا خَلَقَ
وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ
وَمِن شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ
وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ

How We Say It (Transliteration):
1. Bismillahir-Rahmanir-Rahim.
2. Qul a''udhu bi-Rabbil-falaq.
3. Min sharri ma khalaq.
4. Wa min sharri ghasiqin idha waqab.
5. Wa min sharrin-naffathati fil-''uqad.
6. Wa min sharri hasidin idha hasad.

Simple Meaning:
1. "Say: I seek protection with the Lord of the daybreak" — I ask Allah, Lord of the morning light, to keep me safe.
2. "From the harm of what He created" — from every harmful thing.
3. "And from the harm of the darkness when it comes" — from harm in the dark night.
4. "And from the harm of those who blow on knots" — from people who do evil magic.
5. "And from the harm of the envier when he envies" — from a jealous person who wishes us harm. Envy means feeling bad because another person has something good.

Lesson for Our Daily Life:
1. Ask Allah for protection every day, morning and evening.
2. Recite Suratul Falaq before sleeping.
3. Do not envy others. Be happy when others have good things.
4. Trust Allah to keep us safe.

Care:
1. Recite slowly and clearly.
2. Keep hands clean when touching the Qur''an.
3. Do not use the Qur''an''s words for play or jokes.'),
(5, 'Names of Allah', '["5", "Names of Allah", "Ten selected names with meanings", "Name ten names of Allah and say what each means simply", "Name-and-meaning matching; chant and repeat", "Names chart/cards (names only, no depiction)"]', '- **Week 5 — Names of Allah:** Subtopics: Ten selected names with meanings. Objectives: Name ten names of Allah and say what each means simply. Activities: Name-and-meaning matching; chant and repeat. Resources: Names chart/cards (names only, no depiction).', 'TOPIC: Some Names of Allah and Their Meanings

Meaning: Allah has beautiful names. Each name tells us something about Allah. When we know His names, we love Him, thank Him and ask Him by His names.

Ten Names of Allah:
1. Ar-Rahman — the Most Merciful. Allah is kind and merciful to all creation.
2. Ar-Rahim — the Most Kind. Allah is specially kind to those who believe.
3. Al-Malik — the King. Allah is the true King of everything.
4. As-Salam — the Source of Peace. Peace and safety come from Allah.
5. Al-Khaliq — the Creator. Allah made everything.
6. Ar-Razzaq — the Provider. Allah gives us food and everything we need.
7. Al-''Alim — the All-Knowing. Allah knows everything.
8. As-Sami'' — the All-Hearing. Allah hears everything, even our quiet dua.
9. Al-Basir — the All-Seeing. Allah sees everything we do.
10. Al-Ghafoor — the Most Forgiving. Allah forgives us when we say sorry and stop doing wrong.

Examples in Daily Life:
1. When we eat, we thank Ar-Razzaq, the Provider.
2. When we make dua quietly, As-Sami'' hears us.
3. When we do wrong and say sorry to Allah, Al-Ghafoor forgives.
4. When we see the sun, moon and trees, we remember Al-Khaliq made them.

Importance of Knowing Allah''s Names:
1. We know Allah better and love Him more.
2. We call on Allah by His beautiful names in dua.
3. We try to be kind, truthful and forgiving like good servants of Allah.

Care:
1. Say Allah''s names with respect.
2. Do not draw or make a picture of Allah.'),
(6, 'The five daily prayers', '["6", "The five daily prayers", "Names of the five prayers; their times of day", "Name the five daily prayers in order and say when each is prayed", "Prayer-time picture sequencing; chant in order", "Prayer-time chart, day-part pictures"]', '- **Week 6 — The five daily prayers:** Subtopics: Names of the five prayers; their times of day. Objectives: Name the five daily prayers in order and say when each is prayed. Activities: Prayer-time picture sequencing; chant in order. Resources: Prayer-time chart, day-part pictures.', 'TOPIC: The Five Daily Prayers — Names and Times

Meaning: Prayer, called salah in Arabic, is worshipping Allah at set times every day. Muslims pray five times every day.

The Five Daily Prayers in Order:
1. Fajr — the dawn prayer, prayed early in the morning before sunrise.
2. Dhuhr — the midday prayer, prayed after the sun passes the middle of the sky.
3. ''Asr — the afternoon prayer.
4. Maghrib — the sunset prayer, prayed just after the sun sets.
5. ''Isha — the night prayer.

Times of Day:
1. Fajr — early morning, still a little dark.
2. Dhuhr — midday, sun high.
3. ''Asr — afternoon, sun going down.
4. Maghrib — sunset.
5. ''Isha — night, dark.

Getting Ready for Prayer:
1. Make ablution (wudu) before prayer.
2. Wear clean clothes.
3. Pray in a clean place.
4. Face the qiblah — the direction of the Kaaba in Makkah.

Importance of the Five Prayers:
1. Prayer is worship of Allah alone.
2. Prayer reminds us of Allah all through the day.
3. Prayer teaches us to be clean, on time and obedient.
4. We ask Allah for help and forgiveness in prayer.

Care:
1. Do not play or talk during prayer.
2. Do not walk in front of a person who is praying.
3. Pray on time; do not delay without a good reason.'),
(7, 'Ablution applied correctly', '["7", "Ablution applied correctly", "Full ablution sequence applied; cleanliness before prayer; not wasting water", "Perform ablution in correct order without prompting; keep clean before prayer", "Practical ablution practice; sequence ordering game", "Clean water, bowl/jug, towel, step chart"]', '- **Week 7 — Ablution applied correctly:** Subtopics: Full ablution sequence applied; cleanliness before prayer; not wasting water. Objectives: Perform ablution in correct order without prompting; keep clean before prayer. Activities: Practical ablution practice; sequence ordering game. Resources: Clean water, bowl/jug, towel, step chart.', 'TOPIC: Ablution (Wudu) Done Correctly; Cleanliness Before Prayer

Meaning: Ablution, called wudu, is washing some parts of the body with clean water in a special order before prayer. Applied means doing it ourselves, correctly and in order, every time.

Steps of Ablution in Order:
1. Say "Bismillah" and intend in the heart to make ablution.
2. Wash the hands up to the wrists three times.
3. Rinse the mouth three times.
4. Sniff water gently into the nose and blow it out three times.
5. Wash the face three times.
6. Wash the right arm up to the elbow three times, then the left arm three times.
7. Wipe the head once with wet hands.
8. Wipe the ears once with wet fingers.
9. Wash the right foot up to the ankle three times, then the left foot three times.

Doing It Correctly:
1. Do the steps in order. Do not mix them up.
2. Wash the right side before the left side.
3. Wash each part well. Do not leave dry patches, especially on the feet and elbows.
4. Use clean water.
5. Do not waste water. The Prophet Muhammad (peace be upon him) did not waste water, even for ablution.

Cleanliness Before Prayer:
1. Clean body — ablution done.
2. Clean clothes — no dirt on them.
3. Clean place — where we stand to pray is clean.

Importance of Ablution:
1. We must be clean to pray.
2. Allah loves cleanliness.
3. Ablution washes away dirt and prepares our hearts for prayer.

Care:
1. Do not splash water on others.
2. Dry feet after ablution so we do not slip.
3. If ablution is broken — for example after using the toilet or passing wind — make it again before prayer.'),
(8, 'Pillars of Islam introduced simply', '["8", "Pillars of Islam introduced simply", "The five pillars named simply", "Name the five pillars of Islam and say one simple thing about each", "Pillar cards matching; chant in order", "Five-pillars chart/cards"]', '- **Week 8 — Pillars of Islam introduced simply:** Subtopics: The five pillars named simply. Objectives: Name the five pillars of Islam and say one simple thing about each. Activities: Pillar cards matching; chant in order. Resources: Five-pillars chart/cards.', 'TOPIC: The Five Pillars of Islam

Meaning: A pillar holds up a building. The pillars of Islam are the five main acts of worship that hold up a Muslim''s religion.

The Five Pillars of Islam:
1. Shahadah — saying and believing: "La ilaha illallah, Muhammadur-Rasulullah" — There is no god but Allah, and Muhammad is the Messenger of Allah.
2. Salah — praying the five daily prayers.
3. Zakah — giving some of our wealth to the poor.
4. Sawm — fasting in the month of Ramadan: not eating or drinking from dawn to sunset for Allah.
5. Hajj — going to Makkah for pilgrimage once in a lifetime, if we are able.

Simple Examples:
1. Shahadah — we say it and believe it in our hearts.
2. Salah — Fajr, Dhuhr, ''Asr, Maghrib and ''Isha every day.
3. Zakah — a rich person gives money or food to poor people.
4. Sawm — grown-ups fast in Ramadan; children practise a little as they grow.
5. Hajj — Muslims travel to Makkah and pray at the Kaaba.

Importance of the Pillars:
1. They are the foundation of Islam.
2. They teach us to worship Allah, pray, give, be patient and obey.
3. Doing them makes our faith strong.

Care:
1. Learn the pillars in order.
2. Respect people who are praying, fasting or giving zakah.
3. Do not laugh at acts of worship.'),
(9, 'Good manners applied', '["9", "Good manners applied", "Manners to parents, teachers, neighbours; honesty and kindness in action", "Show good manners at home, school and with neighbours", "Role-play; manners scenarios sorting", "Picture/scenario cards"]', '- **Week 9 — Good manners applied:** Subtopics: Manners to parents, teachers, neighbours; honesty and kindness in action. Objectives: Show good manners at home, school and with neighbours. Activities: Role-play; manners scenarios sorting. Resources: Picture/scenario cards.', 'TOPIC: Good Manners at Home, at School and with Neighbours

Meaning: Good manners are the kind and respectful ways we speak and behave. Applied means we do them every day, not only talk about them. Islam teaches good manners.

Manners to Parents:
1. Speak to parents softly and respectfully.
2. Obey parents in good things.
3. Help at home without being asked many times.
4. Pray for parents and thank them.

Manners to Teachers:
1. Greet teachers with "As-salamu alaikum" (peace be upon you).
2. Listen when the teacher is talking.
3. Do classwork and homework well.
4. Ask questions politely, with a raised hand.

Manners to Neighbours and Friends:
1. Greet neighbours and smile.
2. Share and take turns. Do not fight.
3. Do not disturb neighbours with noise.
4. Visit and help a neighbour who is sick or in need, with a grown-up.

Honesty and Kindness in Action:
1. Always tell the truth.
2. Return anything that is not ours.
3. Be kind to animals: give water, do not beat them.
4. Say sorry when we do wrong, and forgive others.

Importance of Good Manners:
1. Allah loves good manners.
2. People love and trust a child with good manners.
3. Good manners make home, school and community peaceful.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Weeks 1–9 applied", "Show what they remember and can do", "Recitation, ablution practice, matching games circuit", "All term charts and cards"]', '- **Week 10 — Revision and challenge:** Subtopics: Weeks 1–9 applied. Objectives: Show what they remember and can do. Activities: Recitation, ablution practice, matching games circuit. Resources: All term charts and cards.', 'TOPIC: Revision — Weeks 1–9 Applied

Meaning: Revision is going over what we learned so we remember it well and can use it.

Arabic Letters and Joining:
1. Read the 28 Arabic letters fluently, right to left.
2. Read joined words: سلام، كتاب، باب، نور.
3. Name the six letters that do not join to the next letter: ا د ذ ر ز و.

Surahs:
1. Recite Suratul Ikhlas and say its simple meaning.
2. Recite Suratul Falaq and say its simple meaning.
3. Say the lesson of each surah.

Names of Allah, Prayers and Pillars:
1. Name ten names of Allah with their meanings.
2. Name the five daily prayers in order with their times.
3. Name the five pillars of Islam in order.

Ablution and Manners:
1. Perform ablution in the correct order.
2. Show good manners to parents, teachers, neighbours and friends.
3. Tell the truth, share, and say sorry when wrong.

Challenge Points:
1. Recite both surahs without help.
2. Match each name of Allah to its meaning.
3. Put the five prayers and five pillars in order.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 6, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["> ⚠️ **FLAG — VET BEFORE PRINTING:** Surah selection/order (Suratul Nas 114 first to complete the Falaq–Nas pair begun in the Primary 2 curriculum, then Suratul Kawthar 108), the ten additional names of Allah, transliteration spelling, simple-meaning wording and the ablution-breaking list must be confirmed by the school''s Islamic Studies teacher before printing. Arabic text is simplified vocalised text, not full Uthmani script — verify against the school''s approved mushaf and check Arabic right-to-left rendering in print. No depiction of Allah or any prophet is used; picture resources must follow the same rule.", "(selection to confirm — see flag)", "(simple list — to confirm per the school''s madhhab/teaching, see flag)"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Arabic letters joined: reading and writing short words', '["1", "Arabic letters joined: reading and writing short words", "Joined letter forms; reading/writing short words right to left", "Read and write short joined Arabic words", "Joined-word card reading; tracing and copying words", "Arabic letter chart, joined-word cards"]', '- **Week 1 — Arabic letters joined: reading and writing short words:** Subtopics: Joined letter forms; reading/writing short words right to left. Objectives: Read and write short joined Arabic words. Activities: Joined-word card reading; tracing and copying words. Resources: Arabic letter chart, joined-word cards.', 'TOPIC: Joined Arabic Letters in Short Words

Meaning: Arabic letters join together to form words. A letter can look different at the beginning, middle and end of a word. Arabic is read and written from right to left.

Examples of Short Joined Words:
1. كتاب — kitab — book
2. سلام — salam — peace
3. نور — nur — light
4. باب — bab — door
5. قلم — qalam — pen
6. شمس — shams — sun

Reading Joined Words:
1. Start from the right side.
2. Look at each joined letter carefully.
3. Say the sounds slowly, then read the whole word.
4. Some letters do not join to the letter after them: ا، د، ذ، ر، ز، و.

Writing Joined Words:
1. Write from right to left.
2. Join letters that should join.
3. Write neatly and copy the word correctly.
4. Practise a little every day.

Importance:
1. Joining helps us read words in the Qur''an.
2. It helps us recognise letters in different shapes.
3. It helps us write Arabic words correctly.

Care:
1. Handle books containing the Qur''an or Arabic writing with respect.
2. Keep hands clean when touching the Qur''an.'),
(2, 'Suratul Nas: recitation', '["2", "Suratul Nas: recitation", "Reciting Suratul Nas verse by verse, fluently", "Recite Suratul Nas correctly and respectfully", "Listen-and-repeat; group and individual recitation", "Qur''an (teacher-handled), surah chart"]', '- **Week 2 — Suratul Nas: recitation:** Subtopics: Reciting Suratul Nas verse by verse, fluently. Objectives: Recite Suratul Nas correctly and respectfully. Activities: Listen-and-repeat; group and individual recitation. Resources: Qur''an (teacher-handled), surah chart.', 'TOPIC: Suratul Nas — Recitation

Meaning: A surah is a chapter of the Qur''an. Suratul Nas is a short surah with six verses. "An-Nas" means mankind — people. In this surah we ask Allah to protect us.

Suratul Nas in Arabic (read right to left):

بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ
قُلْ أَعُوذُ بِرَبِّ النَّاسِ
مَلِكِ النَّاسِ
إِلَٰهِ النَّاسِ
مِن شَرِّ الْوَسْوَاسِ الْخَنَّاسِ
الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ
مِنَ الْجِنَّةِ وَالنَّاسِ

How We Say It (Transliteration) — Bismillah first, then the six verses:
Bismillahir-Rahmanir-Rahim.
1. Qul a''udhu bi-Rabbin-nas.
2. Malikin-nas.
3. Ilahin-nas.
4. Min sharril-waswasil-khannas.
5. Alladhi yuwaswisu fi sudurin-nas.
6. Minal-jinnati wan-nas.

Recitation Points:
1. Recite slowly and clearly, verse by verse.
2. Stop a little at the end of each verse.
3. Listen carefully when others recite.
4. Sit properly and respectfully during recitation.

Importance of Suratul Nas:
1. It teaches us to ask Allah alone for protection.
2. It is short and we can recite it in our prayers and before sleeping.
3. It reminds us that Allah is Lord, King and God of mankind.

Care:
1. Keep hands clean when touching the Qur''an.
2. Do not talk or play while the Qur''an is being recited.
3. Recite with respect, not in a shouting voice.'),
(3, 'Suratul Nas: simple meaning and lesson', '["3", "Suratul Nas: simple meaning and lesson", "Meaning of each verse; seeking Allah''s protection from whispering evil", "Say the simple meaning; say Allah protects us", "Verse-meaning matching; short discussion", "Surah chart, meaning cards"]', '- **Week 3 — Suratul Nas: simple meaning and lesson:** Subtopics: Meaning of each verse; seeking Allah''s protection from whispering evil. Objectives: Say the simple meaning; say Allah protects us. Activities: Verse-meaning matching; short discussion. Resources: Surah chart, meaning cards.', 'TOPIC: Suratul Nas — Simple Meaning

Meaning: The meaning of a surah tells us what its words say. Suratul Nas teaches us to seek Allah''s protection from evil whispering that tries to make us do wrong.

Simple Meaning, Verse by Verse:
1. Verse 1: "Say: I seek protection with the Lord of mankind" — I ask Allah, Lord of all people, to keep me safe.
2. Verse 2: "The King of mankind" — Allah is the true King of all people.
3. Verse 3: "The God of mankind" — Allah alone is God. We worship Him alone.
4. Verse 4: "From the harm of the whisperer who withdraws" — from evil whispering that comes and goes, trying to lead us to wrong.
5. Verse 5: "Who whispers into the chests of mankind" — bad thoughts and whispers that enter our hearts.
6. Verse 6: "From among jinn and mankind" — evil can come from jinn or from people; we ask Allah to protect us from all of it.

Words to Know:
1. An-Nas — mankind, people.
2. Al-Waswas — the whisperer of evil.
3. A''udhu — I seek protection.

Lesson for Our Daily Life:
1. Ask Allah for protection every day, morning and evening.
2. Recite Suratul Nas before sleeping.
3. When a bad thought comes to do wrong, remember Allah and do what is right.
4. Stay with good friends who remind us to do good.

Care:
1. Speak about Allah with respect.
2. Do not draw or make a picture of Allah. Nothing is like Him.'),
(4, 'Suratul Kawthar: recitation and simple meaning', '["4", "Suratul Kawthar: recitation and simple meaning", "Reciting Suratul Kawthar; simple meaning; gratitude and prayer", "Recite Suratul Kawthar; say its simple meaning", "Listen-and-repeat; meaning matching", "Qur''an (teacher-handled), surah chart"]', '- **Week 4 — Suratul Kawthar: recitation and simple meaning:** Subtopics: Reciting Suratul Kawthar; simple meaning; gratitude and prayer. Objectives: Recite Suratul Kawthar; say its simple meaning. Activities: Listen-and-repeat; meaning matching. Resources: Qur''an (teacher-handled), surah chart.', 'TOPIC: Suratul Kawthar — Recitation and Simple Meaning

Meaning: Suratul Kawthar is a short surah with three verses. "Al-Kawthar" means abundant good that Allah gives; Al-Kawthar is also the name of a river in Paradise given to the Prophet (peace be upon him). The surah teaches gratitude, prayer and trust in Allah.

Suratul Kawthar in Arabic (read right to left):

بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ
إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ
فَصَلِّ لِرَبِّكَ وَانْحَرْ
إِنَّ شَانِئَكَ هُوَ الْأَبْتَرُ

How We Say It (Transliteration) — Bismillah first, then the three verses:
Bismillahir-Rahmanir-Rahim.
1. Inna a''taynakal-kawthar.
2. Fa-salli li-Rabbika wan-har.
3. Inna shani''aka huwal-abtar.

Simple Meaning:
1. "We have given you abundant good" — Allah gives great good and blessings.
2. "So pray to your Lord and sacrifice" — worship Allah alone, pray and give in gratitude. Sacrifice here is the offering made for Allah, done by adults at its proper time.
3. "Your enemy is the one cut off" — the one who hates the Prophet (peace be upon him) is cut off from good; Allah supports His Prophet.

Lesson for Our Daily Life:
1. Thank Allah for His blessings every day.
2. Pray regularly and respectfully.
3. Be grateful and share good things with others.
4. Trust Allah when people mock or oppose what is right.

Care:
1. Recite slowly and clearly.
2. Keep hands clean when touching the Qur''an.
3. Do not use the Qur''an''s words for play or jokes.'),
(5, 'More names of Allah', '["5", "More names of Allah", "Ten more selected names with meanings", "Name ten more names of Allah and say what each means simply", "Name-and-meaning matching; chant and repeat", "Names chart/cards (names only, no depiction)"]', '- **Week 5 — More names of Allah:** Subtopics: Ten more selected names with meanings. Objectives: Name ten more names of Allah and say what each means simply. Activities: Name-and-meaning matching; chant and repeat. Resources: Names chart/cards (names only, no depiction).', 'TOPIC: Ten More Names of Allah and Their Meanings

Meaning: Allah has beautiful names. Each name tells us something about Allah. When we know His names, we love Him, thank Him and ask Him by His names.

Ten More Names of Allah:
1. Al-Quddus — the Most Pure and Holy.
2. Al-Aziz — the Almighty, the Most Powerful and Honoured.
3. Al-Hakim — the Most Wise.
4. Al-Wadud — the Most Loving.
5. Ash-Shakur — the Most Appreciative; Allah rewards even small good deeds greatly.
6. Al-Hafiz — the Guardian and Preserver; Allah protects and keeps everything.
7. Al-Karim — the Most Generous.
8. Al-Mujib — the Responsive; Allah answers dua.
9. Al-Waliyy — the Protecting Friend and Helper.
10. An-Nur — the Light; Allah guides us to truth and goodness.

Examples in Daily Life:
1. When we make dua, we remember Al-Mujib answers.
2. When we feel afraid, we remember Al-Hafiz protects.
3. When we receive good things, we thank Al-Karim, the Most Generous.
4. When we need guidance to do right, we ask An-Nur for light and guidance.

Importance of Knowing Allah''s Names:
1. We know Allah better and love Him more.
2. We call on Allah by His beautiful names in dua.
3. We try to be kind, generous and truthful like good servants of Allah.

Care:
1. Say Allah''s names with respect.
2. Do not draw or make a picture of Allah.'),
(6, 'Prayer manners', '["6", "Prayer manners", "Cleanliness, respect, concentration and quietness in prayer", "Show good manners before and during prayer", "Prayer-manners scenario sorting; role-play of respectful behaviour", "Picture/scenario cards"]', '- **Week 6 — Prayer manners:** Subtopics: Cleanliness, respect, concentration and quietness in prayer. Objectives: Show good manners before and during prayer. Activities: Prayer-manners scenario sorting; role-play of respectful behaviour. Resources: Picture/scenario cards.', 'TOPIC: Manners Before and During Prayer

Meaning: Prayer, called salah in Arabic, is worshipping Allah at set times every day. Good manners in prayer show respect for Allah and help us concentrate.

Manners Before Prayer:
1. Make ablution correctly and keep clean.
2. Wear clean clothes that cover the body properly.
3. Pray in a clean place.
4. Come to prayer on time and calmly. Do not run or push.

Manners During Prayer:
1. Stand straight and face the qiblah — the direction of the Kaaba in Makkah.
2. Keep eyes looking at the place of prostration.
3. Recite slowly and clearly.
4. Do not talk, laugh, play or look around.
5. Follow the imam when praying in congregation. Do not move before him.

Manners After Prayer:
1. Make dua and ask Allah for good.
2. Leave the prayer place calmly and respectfully.
3. Keep the prayer area clean.

Importance of Prayer Manners:
1. They show respect for Allah.
2. They help our hearts concentrate in prayer.
3. They keep prayer peaceful for everyone.

Care:
1. Do not disturb people who are praying.
2. Keep phones and noise away during prayer.'),
(7, 'Ablution applied; what breaks ablution', '["7", "Ablution applied; what breaks ablution", "Full ablution sequence applied; simple things that break ablution", "Perform ablution in correct order; name what breaks it", "Practical ablution practice; sorting game", "Clean water, bowl/jug, towel, step chart"]', '- **Week 7 — Ablution applied; what breaks ablution:** Subtopics: Full ablution sequence applied; simple things that break ablution. Objectives: Perform ablution in correct order; name what breaks it. Activities: Practical ablution practice; sorting game. Resources: Clean water, bowl/jug, towel, step chart.', 'TOPIC: Ablution — Correct Order and What Breaks It

Meaning: Ablution, called wudu in Arabic, is washing certain parts of the body before prayer. We must have ablution before we pray.

Ablution in Correct Order:
1. Say Bismillah and make intention in the heart.
2. Wash both hands up to the wrists, three times.
3. Rinse the mouth and nose with water, three times.
4. Wash the face three times, from forehead to chin and ear to ear.
5. Wash both arms up to and including the elbows, three times, right arm before left.
6. Wipe the head and ears with wet hands.
7. Wash both feet up to and including the ankles, three times, right foot before left.

Things That Break Ablution:
1. Passing urine.
2. Passing stool.
3. Passing wind.
4. Deep sleep where a person does not know what happens around them.

After Ablution:
1. If ablution breaks, make ablution again before prayer.
2. Do not waste water during ablution.
3. Keep the ablution area clean and dry the floor so nobody slips. Use a jug to pour water; do not dip hands into a common bowl.

Importance of Ablution:
1. Ablution makes us clean before prayer.
2. Cleanliness is part of our faith.
3. Ablution refreshes the body and prepares the heart for prayer.'),
(8, 'Good manners of Prophet Muhammad (peace be upon him)', '["8", "Good manners of Prophet Muhammad (peace be upon him)", "Honesty, kindness, mercy and cleanliness in the Prophet''s example", "Name good manners of the Prophet and copy them", "Story listening; manners matching", "Story/scenario cards (no depiction)"]', '- **Week 8 — Good manners of Prophet Muhammad (peace be upon him):** Subtopics: Honesty, kindness, mercy and cleanliness in the Prophet''s example. Objectives: Name good manners of the Prophet and copy them. Activities: Story listening; manners matching. Resources: Story/scenario cards (no depiction).', 'TOPIC: The Prophet''s Good Manners

Meaning: Prophet Muhammad (peace be upon him) is the last Prophet of Allah. Allah sent him as a mercy and a good example for mankind. We copy his good manners.

Examples of the Prophet''s Good Manners:
1. Honesty — he was known as Al-Amin, the trustworthy, even before prophethood.
2. Kindness to children — he greeted children, smiled at them and played gently with them.
3. Mercy to animals — he taught that animals must be fed, given water and not hurt.
4. Cleanliness — he loved cleanliness and taught washing hands, teeth cleaning and keeping places clean.
5. Helping others — he helped his family at home and helped poor and needy people.
6. Patience — he remained patient and forgiving when people were rude to him.
7. Keeping promises — he kept his word and returned people''s trusts to them.

Lesson for Our Daily Life:
1. Tell the truth always.
2. Be kind to children, elders, neighbours and animals.
3. Keep ourselves and our surroundings clean.
4. Help at home and help people in need.
5. Be patient and forgive others.

Care:
1. Say "peace be upon him" with respect when we mention the Prophet.
2. Do not draw or make a picture of the Prophet.
3. Learn his manners from correct stories told by teachers and parents.'),
(9, 'Honesty, keeping promises and care for neighbours and environment', '["9", "Honesty, keeping promises and care for neighbours and environment", "Truthfulness; promise-keeping; neighbour rights; caring for surroundings", "Show honesty, keep promises, care for neighbours and environment", "Role-play; scenario sorting", "Picture/scenario cards"]', '- **Week 9 — Honesty, keeping promises and care for neighbours and environment:** Subtopics: Truthfulness; promise-keeping; neighbour rights; caring for surroundings. Objectives: Show honesty, keep promises, care for neighbours and environment. Activities: Role-play; scenario sorting. Resources: Picture/scenario cards.', 'TOPIC: Honesty, Promise-Keeping and Care

Meaning: Honesty means telling the truth and not cheating. Keeping a promise means doing what we said we would do. Neighbours are people who live near us. The environment is everything around us.

Honesty:
1. Tell the truth at home, at school and everywhere.
2. Do not take what belongs to others.
3. Return lost items to the owner or tell a teacher.
4. Do your own work. Do not copy in tests.

Keeping Promises:
1. Think before you promise.
2. Do what you promised, at the time you promised.
3. If you cannot keep a promise, say sorry early and explain honestly.

Care for Neighbours:
1. Greet neighbours politely.
2. Do not disturb neighbours with noise or rubbish.
3. Share food and help neighbours in need when you can.
4. Visit and comfort neighbours who are sick, with an adult.

Care for the Environment:
1. Throw rubbish in bins, not on the ground or in gutters.
2. Plant and care for trees.
3. Do not waste water.
4. Keep school, mosque, home and streets clean.

Importance:
1. Honest, promise-keeping children are trusted by everyone.
2. Good neighbours make a peaceful community.
3. A clean environment keeps us healthy.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Weeks 1–9 applied", "Show what they remember and can do", "Recitation, ablution practice, matching games circuit", "All term charts and cards"]', '- **Week 10 — Revision and challenge:** Subtopics: Weeks 1–9 applied. Objectives: Show what they remember and can do. Activities: Recitation, ablution practice, matching games circuit. Resources: All term charts and cards.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision helps us remember and use what we learnt this term.

Things to Remember:
1. Arabic letters join in words; Arabic is read and written from right to left.
2. Suratul Nas: we seek Allah''s protection from evil whispering.
3. Suratul Kawthar: Allah gives abundant good; we pray and thank Him.
4. Ten more names of Allah and their meanings.
5. Prayer manners: cleanliness, respect, concentration and quietness.
6. Ablution in correct order, and what breaks ablution.
7. Good manners of Prophet Muhammad (peace be upon him): honesty, kindness, mercy, cleanliness, patience.
8. Honesty, keeping promises, care for neighbours and environment.

Care:
1. Recite the Qur''an slowly, clearly and respectfully.
2. Keep hands clean when touching the Qur''an.
3. Show good manners every day, at home, at school and in the community.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 6, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Suratun-Nas: recitation and meaning', '["1", "Suratun-Nas: recitation and meaning", "Recite Suratun-Nas; say its simple meaning", "Verse-by-verse recitation practice", "Qur''an/chart, audio if available"]', '- **Week 1 — Suratun-Nas: recitation and meaning:** Recitation of Suratun-Nas (114), simple meaning, seeking Allah''s protection. Activities: Verse-by-verse recitation practice. Resources: Qur''an/chart, audio if available.', 'TOPIC: Suratun-Nas: recitation and meaning

Meaning: Suratun-Nas is the last surah of the Qur''an (chapter 114). It teaches us to seek Allah''s protection from evil whispers.

The surah (transliteration):
1. Qul a''udhu bi-Rabbin-nas — Say: I seek refuge with the Lord of mankind.
2. Malikin-nas — the King of mankind.
3. Ilahin-nas — the God of mankind.
4. Min sharril-waswasil-khannas — from the evil of the whisperer who withdraws.
5. Alladhi yuwaswisu fi sudurin-nas — who whispers into the chests of mankind.
6. Minal-jinnati wan-nas — from among jinn and mankind.

Arabic text:
1. قُلْ أَعُوذُ بِرَبِّ النَّاسِ ۝ مَلِكِ النَّاسِ ۝ إِلَٰهِ النَّاسِ ۝ مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ ۝ الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ ۝ مِنَ الْجِنَّةِ وَالنَّاسِ

Lesson:
1. Allah is our Lord, King and God; we ask Him alone for protection.
2. Bad whispers push us to do wrong; we seek Allah''s help and do good instead.
3. Recite Suratun-Nas and Suratul-Falaq for protection, especially morning and evening.'),
(2, 'Suratul-Kawthar: recitation and meaning', '["2", "Suratul-Kawthar: recitation and meaning", "Recite Suratul-Kawthar; say its simple meaning", "Verse-by-verse recitation practice", "Qur''an/chart"]', '- **Week 2 — Suratul-Kawthar: recitation and meaning:** Recitation of Suratul-Kawthar (108), meaning, gratitude and prayer. Activities: Verse-by-verse recitation practice. Resources: Qur''an/chart.', 'TOPIC: Suratul-Kawthar: recitation and meaning

Meaning: Suratul-Kawthar (chapter 108) is the shortest surah of the Qur''an. Al-Kawthar is a river of great blessings Allah gave the Prophet Muhammad (peace be upon him).

The surah (transliteration):
1. Inna a''taynakal-Kawthar — Indeed, We have granted you Al-Kawthar.
2. Fa-salli li-Rabbika wan-har — So pray to your Lord and sacrifice.
3. Inna shani''aka huwal-abtar — Indeed, your enemy is the one cut off.

Arabic text:
1. إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ ۝ فَصَلِّ لِرَبِّكَ وَانْحَرْ ۝ إِنَّ شَانِئَكَ هُوَ الْأَبْتَرُ

Lesson:
1. Allah blesses us with many good things; we thank Him.
2. We show gratitude by praying to Allah alone and giving to others.
3. Do not mock others; Allah honours those who obey Him.'),
(3, 'Belief (Iman): Allah, angels, books and messengers', '["3", "Belief (Iman): Allah, angels, books and messengers", "Name articles of faith simply", "Matching cards: belief and example", "Picture/word cards"]', '- **Week 3 — Belief (Iman): Allah, angels, books and messengers:** Six articles of faith introduced: Allah, angels, revealed books, messengers, Last Day, divine decree. Activities: Matching cards: belief and example. Resources: Picture/word cards.', 'TOPIC: Belief (Iman): Allah, angels, books and messengers

Meaning: Iman means belief in the heart, spoken by the tongue and shown by good deeds. A Muslim believes in six articles of faith.

Articles of faith:
1. Belief in Allah: He is One, Creator of everything.
2. Belief in His angels: they obey Allah and carry out His commands (e.g. Jibril brought revelation).
3. Belief in His books: Qur''an, Tawrah, Zabur and Injil were revealed by Allah.
4. Belief in His messengers: e.g. Nuhu, Ibrahim, Musa, Isa and Muhammad (peace be upon them).
5. Belief in the Last Day: life after death, judgement, Paradise and Hell.
6. Belief in divine decree (Qadar): Allah knows and decrees all things, good and difficult.

Showing belief:
1. Pray, tell truth, help others and avoid wrongdoing.
2. Remember Allah in good times and hard times.'),
(4, 'Salah: conditions, rak''ahs and times applied', '["4", "Salah: conditions, rak''ahs and times applied", "State prayer times/rak''ahs; perform prayer movements in order", "Prayer movement practice (learning demonstration)", "Prayer mat, chart of times"]', '- **Week 4 — Salah: conditions, rak''ahs and times applied:** Five daily prayers with rak''ahs, conditions of prayer, movements and what to say simply. Activities: Prayer movement practice (learning demonstration). Resources: Prayer mat, chart of times.', 'TOPIC: Salah: conditions, rak''ahs and times applied

Meaning: Salah is the second pillar of Islam. Muslims pray five times every day to worship Allah and remember Him.

The five prayers and rak''ahs:
1. Fajr (dawn): 2 rak''ahs.
2. Dhuhr (midday): 4 rak''ahs.
3. Asr (afternoon): 4 rak''ahs.
4. Maghrib (sunset): 3 rak''ahs.
5. Isha (night): 4 rak''ahs.

Before prayer:
1. Make intention (niyyah) in the heart to pray.
2. Be clean: perform wudu (ablution).
3. Wear clean clothes covering the body properly.
4. Pray in a clean place, facing the Qiblah (Ka''bah in Makkah).
5. Pray at the correct time; do not delay without reason.

Movements of prayer:
1. Stand and say Allahu Akbar; recite Suratul-Fatiha and, in the first two rak''ahs, a short surah.
2. Bow (ruku''), stand, prostrate (sujud) twice in each rak''ah.
3. Sit for tashahhud at the end; finish with salam to right and left.
4. Pray calmly and attentively; Allah loves prayer done well.'),
(5, 'Wudu: nullifiers and tayammum', '["5", "Wudu: nullifiers and tayammum", "State what breaks wudu; explain tayammum simply", "Wudu sequence practice; scenario sorting", "Water, chart"]', '- **Week 5 — Wudu: nullifiers and tayammum:** Wudu steps revised, things that nullify wudu, dry ablution (tayammum) when water is unavailable/harmful. Activities: Wudu sequence practice; scenario sorting. Resources: Water, chart.', 'TOPIC: Wudu: nullifiers and tayammum

Meaning: Wudu is washing parts of the body before prayer. Cleanliness is part of faith.

Wudu steps (revision):
1. Say Bismillah; wash hands, rinse mouth and nose, wash face.
2. Wash arms to elbows, wipe head and ears, wash feet to ankles.
3. Wash right side before left; do not waste water.

Things that break wudu:
1. Using the toilet (urine or stool).
2. Passing wind.
3. Deep sleep where one is unaware.
4. Bleeding/flowing impurity and vomiting a mouthful (as taught by scholars).
5. After these, perform wudu again before prayer.

Tayammum (dry ablution):
1. When water is not available or using it harms a sick person, tayammum is allowed.
2. Strike clean earth/dust with hands, blow off excess, wipe face and hands.
3. Ask a knowledgeable adult/teacher to demonstrate correctly.'),
(6, 'Sawm: fasting in Ramadan', '["6", "Sawm: fasting in Ramadan", "Explain fasting, its rules and benefits simply", "Ramadan calendar activity; scenario discussion", "Chart, calendar"]', '- **Week 6 — Sawm: fasting in Ramadan:** Meaning of sawm, Ramadan, suhur/iftar, what breaks fast, kindness in Ramadan. Activities: Ramadan calendar activity; scenario discussion. Resources: Chart, calendar.', 'TOPIC: Sawm: fasting in Ramadan

Meaning: Sawm is fasting: staying away from food, drink and wrongdoing from dawn to sunset for Allah''s sake. It is the fourth pillar of Islam, in the month of Ramadan.

Fasting in Ramadan:
1. Muslims fast every day of Ramadan from Fajr (dawn) to Maghrib (sunset).
2. Suhur is the meal before dawn; iftar is breaking fast at sunset, often with dates and water.
3. Children practise gradually as parents advise; the sick, travellers and very old may be excused with rulings to learn from scholars.

What breaks the fast:
1. Eating or drinking deliberately.
2. Vomiting deliberately and other nullifiers taught by scholars.
3. Forgetting and eating by mistake: stop when you remember and continue fasting.

Benefits and manners:
1. Fasting teaches patience, self-control and care for the poor.
2. Give sadaqah (charity), read Qur''an, pray taraweeh and avoid quarrels.
3. Eid-ul-Fitr celebrates the end of Ramadan with prayer and joy.'),
(7, 'Zakat and sadaqah: caring for the poor', '["7", "Zakat and sadaqah: caring for the poor", "Explain zakat/sadaqah simply; give examples of giving", "Giving scenario sorting; charity box activity", "Scenario cards"]', '- **Week 7 — Zakat and sadaqah: caring for the poor:** Zakat as third pillar, who receives it simply, sadaqah as voluntary charity, kindness. Activities: Giving scenario sorting; charity box activity. Resources: Scenario cards.', 'TOPIC: Zakat and sadaqah: caring for the poor

Meaning: Zakat is giving a known part of one''s wealth to the poor and needy. It is the third pillar of Islam. Sadaqah is voluntary charity of any kind.

Zakat:
1. Rich Muslims who own enough wealth (nisab) for a year give zakat, commonly 2.5% of saved money.
2. Zakat purifies wealth and helps the poor, needy and others Allah named in the Qur''an.
3. Zakat-ul-Fitr is given at the end of Ramadan so the poor can celebrate Eid.

Sadaqah:
1. Giving money, food, clothes or help to others for Allah''s sake.
2. Even a smile and removing harm from the road are sadaqah.
3. Give secretly and kindly; do not remind people of your gift to hurt them.

Lesson:
1. Allah loves generous people.
2. Share what Allah gave you; wealth grows with gratitude and giving.'),
(8, 'Prophet Ibrahim and Ismail (peace be upon them)', '["8", "Prophet Ibrahim and Ismail (peace be upon them)", "Retell story of Ibrahim/Ismail; state lessons", "Story sequencing pictures", "Story pictures"]', '- **Week 8 — Prophet Ibrahim and Ismail (peace be upon them):** Ibrahim''s obedience, building Ka''bah with Ismail, sacrifice story and Eid-ul-Adha lesson. Activities: Story sequencing pictures. Resources: Story pictures.', 'TOPIC: Prophet Ibrahim and Ismail (peace be upon them)

Meaning: Prophet Ibrahim (peace be upon him) is called Khalilullah, friend of Allah. He obeyed Allah in every test.

The story (simple):
1. Ibrahim called his people to worship Allah alone and left idol worship.
2. Allah blessed him with son Ismail; Ibrahim prayed for a righteous child.
3. In a dream Ibrahim saw he should sacrifice Ismail; both submitted to Allah, and Allah accepted their obedience and sent a ram to be sacrificed instead.
4. Ibrahim and Ismail raised the foundations of the Ka''bah in Makkah and prayed for its people.

Lessons:
1. Obey Allah even when it is difficult; trust Him completely.
2. Parents and children should help one another in goodness.
3. Eid-ul-Adha remembers this obedience; Muslims sacrifice an animal and share meat with family, neighbours and the poor.'),
(9, 'Good manners and daily duas', '["9", "Good manners and daily duas", "Show honesty, trust, kindness; say daily duas", "Manners role play; dua practice", "Dua chart"]', '- **Week 9 — Good manners and daily duas:** Honesty, keeping trust, kindness to neighbours/animals, duas for eating, sleeping, leaving home. Activities: Manners role play; dua practice. Resources: Dua chart.', 'TOPIC: Good manners and daily duas

Meaning: Good manners (akhlaq) are part of Islam. The Prophet Muhammad (peace be upon him) said the best among you are best in manners.

Manners:
1. Honesty: tell truth always; return lost property to owners or authority.
2. Trust (amanah): keep what is given to you safely; keep promises.
3. Neighbours: greet them, share food, do not disturb them with noise.
4. Animals: feed and do not overwork or beat them; give water.

Daily duas (simple):
1. Before eating: Bismillah (In Allah''s name). After eating: Alhamdulillah (All praise is Allah''s).
2. Before sleeping: Bismika Allahumma amutu wa ahya (In Your name, O Allah, I die and I live).
3. Leaving home: Bismillah, tawakkaltu alallah (In Allah''s name, I trust in Allah).
4. Say duas with understanding and good behaviour.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term learning", "Recitation and games circuit", "All term charts"]', '- **Week 10 — Revision and challenge:** Revision of Weeks 1–9. No new topic. Activities: Recitation and games circuit. Resources: All term charts.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember surahs, beliefs, prayer, fasting, zakat, prophets and manners.

What we learned:
1. Suratun-Nas and Suratul-Kawthar recitation and meaning.
2. Articles of faith; salah times/rak''ahs; wudu and tayammum.
3. Fasting in Ramadan; zakat and sadaqah.
4. Prophets Ibrahim and Ismail; manners and daily duas.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 6, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Suratul-Fil: recitation and meaning', '["1", "Suratul-Fil: recitation and meaning", "Recite Suratul-Fil correctly and explain its meaning and lesson", "Choral/individual recitation; meaning discussion", "Qur''an copies, surah chart"]', '- **Week 1 — Suratul-Fil: recitation and meaning:** Suratul-Fil (The Elephant) is chapter 105 of the Qur''an. It tells how Allah protected the Ka''bah from the army of Abraha, which came with elephants to destroy it, in the year the Prophet Muhammad (peace be upon him) was born. Coverage: The surah (Arabic); Meaning and lessons. Activities: Choral/individual recitation; meaning discussion. Resources: Qur''an copies, surah chart.', 'TOPIC: Suratul-Fil: recitation and meaning

Meaning: Suratul-Fil (The Elephant) is chapter 105 of the Qur''an. It tells how Allah protected the Ka''bah from the army of Abraha, which came with elephants to destroy it, in the year the Prophet Muhammad (peace be upon him) was born.

The surah (Arabic):
1. أَلَمْ تَرَ كَيْفَ فَعَلَ رَبُّكَ بِأَصْحَابِ الْفِيلِ ﴿١﴾
2. أَلَمْ يَجْعَلْ كَيْدَهُمْ فِي تَضْلِيلٍ ﴿٢﴾
3. وَأَرْسَلَ عَلَيْهِمْ طَيْرًا أَبَابِيلَ ﴿٣﴾
4. تَرْمِيهِم بِحِجَارَةٍ مِّن سِجِّيلٍ ﴿٤﴾
5. فَجَعَلَهُمْ كَعَصْفٍ مَّأْكُولٍ ﴿٥﴾

Meaning and lessons:
1. Did you not see how your Lord dealt with the companions of the elephant? Did He not make their plan go astray?
2. He sent against them birds in flocks, striking them with stones of baked clay, and made them like eaten straw.
3. Allah protects His House and His religion; no army is stronger than Allah.
4. Pride and attacking what Allah has made sacred lead to destruction; we trust and obey Allah.'),
(2, 'Suratu Quraysh: recitation and meaning', '["2", "Suratu Quraysh: recitation and meaning", "Recite Suratu Quraysh correctly and explain its meaning and lesson", "Choral/individual recitation; meaning discussion", "Qur''an copies, surah chart"]', '- **Week 2 — Suratu Quraysh: recitation and meaning:** Suratu Quraysh is chapter 106 of the Qur''an. It reminds the Quraysh tribe of Allah''s favours — safe journeys, food and security — and commands them to worship Allah alone. Coverage: The surah (Arabic); Meaning and lessons. Activities: Choral/individual recitation; meaning discussion. Resources: Qur''an copies, surah chart.', 'TOPIC: Suratu Quraysh: recitation and meaning

Meaning: Suratu Quraysh is chapter 106 of the Qur''an. It reminds the Quraysh tribe of Allah''s favours — safe journeys, food and security — and commands them to worship Allah alone.

The surah (Arabic):
1. لِإِيلَافِ قُرَيْشٍ ﴿١﴾
2. إِيلَافِهِمْ رِحْلَةَ الشِّتَاءِ وَالصَّيْفِ ﴿٢﴾
3. فَلْيَعْبُدُوا رَبَّ هَٰذَا الْبَيْتِ ﴿٣﴾
4. الَّذِي أَطْعَمَهُم مِّن جُوعٍ وَآمَنَهُم مِّنْ خَوْفٍ ﴿٤﴾

Meaning and lessons:
1. For the accustomed security of Quraysh — their journeys in winter and summer — let them worship the Lord of this House (the Ka''bah).
2. He fed them against hunger and made them safe from fear.
3. Food, safety and successful journeys are blessings from Allah; gratitude is shown by worshipping Him alone.
4. We say Alhamdulillah for blessings and use them in obedience.'),
(3, 'Tawhid: the oneness of Allah and avoiding shirk', '["3", "Tawhid: the oneness of Allah and avoiding shirk", "Explain Tawhid and give examples of shirk to avoid", "Discussion with examples; sorting actions", "Tawhid chart, Qur''an copies"]', '- **Week 3 — Tawhid: the oneness of Allah and avoiding shirk:** Tawhid is believing and declaring that Allah is One, with no partner. It is the message of every prophet and the meaning of La ilaha illallah (there is no god worthy of worship except Allah). Coverage: Parts of Tawhid (simple); Avoiding shirk. Activities: Discussion with examples; sorting actions. Resources: Tawhid chart, Qur''an copies.', 'TOPIC: Tawhid: the oneness of Allah and avoiding shirk

Meaning: Tawhid is believing and declaring that Allah is One, with no partner. It is the message of every prophet and the meaning of La ilaha illallah (there is no god worthy of worship except Allah).

Parts of Tawhid (simple):
1. Allah alone is the Creator, Owner and Controller of everything (Tawhid ar-Rububiyyah).
2. Allah alone deserves worship: prayer, dua, sacrifice and trust are for Him alone (Tawhid al-Uluhiyyah).
3. Allah has beautiful names and perfect attributes, e.g. Ar-Rahman (Most Merciful), Al-''Alim (All-Knowing) (Tawhid al-Asma was-Sifat).
4. Say: قُلْ هُوَ اللَّهُ أَحَدٌ — Say: He is Allah, the One (Suratul-Ikhlas, 112:1).

Avoiding shirk:
1. Shirk is giving Allah''s rights to others, e.g. praying to, sacrificing for, or seeking rescue from other than Allah.
2. Charms/amulets believed to protect by themselves, fortune-telling and swearing by other than Allah are forbidden matters to avoid.
3. We ask Allah directly in dua; He hears and answers.
4. We do not call other Muslims disbelievers lightly; judgement of persons is left to Allah and qualified scholars.'),
(4, 'Salah: congregational prayer and Jumu''ah', '["4", "Salah: congregational prayer and Jumu''ah", "Explain congregational prayer and the rulings/manners of Jumu''ah", "Demonstration of rows; Jumu''ah manners discussion", "Prayer mats, mosque manners chart"]', '- **Week 4 — Salah: congregational prayer and Jumu''ah:** Salah in congregation (jama''ah) is praying together behind an imam. Jumu''ah is the Friday congregational prayer with a khutbah (sermon), prayed instead of Zuhr on Friday. Coverage: Congregational prayer; Jumu''ah. Activities: Demonstration of rows; Jumu''ah manners discussion. Resources: Prayer mats, mosque manners chart.', 'TOPIC: Salah: congregational prayer and Jumu''ah

Meaning: Salah in congregation (jama''ah) is praying together behind an imam. Jumu''ah is the Friday congregational prayer with a khutbah (sermon), prayed instead of Zuhr on Friday.

Congregational prayer:
1. Prayer in congregation is better than prayer alone by twenty-seven degrees (reported by Al-Bukhari and Muslim).
2. Rows are straightened, shoulder to shoulder, with no gaps; the imam stands in front.
3. Followers follow the imam''s movements and do not precede him.
4. Men/boys and women/girls arrangements follow the practice of the local mosque; everyone keeps cleanliness and quiet.

Jumu''ah:
1. Jumu''ah is two rak''ahs after the khutbah; listening silently to the khutbah is required.
2. Ghusl on Friday is strongly emphasised (sunnah/required according to most scholars, obligatory according to some); wear clean good clothes, use perfume (for men/boys) and go early.
3. Do not step over people, talk during khutbah, or play with phones/pebbles.
4. Whoever misses Jumu''ah prays Zuhr (four rak''ahs) instead; details follow qualified local scholarship.'),
(5, 'Hajj: the pilgrimage to Makkah', '["5", "Hajj: the pilgrimage to Makkah", "Name the main rites and days of Hajj in order", "Hajj journey map sequencing; picture discussion", "Hajj map/pictures, Ka''bah model/picture"]', '- **Week 5 — Hajj: the pilgrimage to Makkah:** Hajj is the pilgrimage to Makkah, the fifth pillar of Islam, obligatory once in a lifetime for a Muslim who is able. Its main days are 8–13 Dhul-Hijjah. Coverage: Main rites in order; Lessons of Hajj. Activities: Hajj journey map sequencing; picture discussion. Resources: Hajj map/pictures, Ka''bah model/picture.', 'TOPIC: Hajj: the pilgrimage to Makkah

Meaning: Hajj is the pilgrimage to Makkah, the fifth pillar of Islam, obligatory once in a lifetime for a Muslim who is able. Its main days are 8–13 Dhul-Hijjah.

Main rites in order:
1. Ihram: intention and state from the miqat (two white sheets for men; women wear ordinary modest clothes), with the full talbiyah: لَبَّيْكَ اللَّهُمَّ لَبَّيْكَ، لَبَّيْكَ لَا شَرِيكَ لَكَ لَبَّيْكَ، إِنَّ الْحَمْدَ وَالنِّعْمَةَ لَكَ وَالْمُلْكَ، لَا شَرِيكَ لَكَ. On reaching Makkah, pilgrims perform arrival tawaf; Sa''i is performed with the arrival tawaf or with Tawaf al-Ifadah (schools/types of Hajj differ; sacrifice — hady — is required for Tamattu''/Qiran).
2. 8 Dhul-Hijjah: go to Mina. 9 Dhul-Hijjah: stand at Arafah — the greatest rite of Hajj; then night at Muzdalifah.
3. 10 Dhul-Hijjah (Eid al-Adha): stone Jamrat al-Aqabah, sacrifice, shave/cut hair, Tawaf al-Ifadah round the Ka''bah and Sa''i between Safa and Marwah.
4. 11–12 Dhul-Hijjah: days in Mina stoning the three jamarat in order (small, middle, Aqabah); staying to the 13th is optional — a pilgrim may leave on the 12th after stoning; farewell tawaf before leaving Makkah.

Lessons of Hajj:
1. Muslims from every nation wear simple ihram: all are equal before Allah.
2. Hajj teaches patience, sacrifice, unity and remembrance of Prophet Ibrahim and his family (peace be upon them).
3. Accepted Hajj wipes away sins; the pilgrim returns careful to obey Allah.
4. Which rites are pillars/wajib and details of order follow qualified scholarship (schools differ in classification).'),
(6, 'Prophet Muhammad (peace be upon him): Makkah, the Hijrah and Madinah', '["6", "Prophet Muhammad (peace be upon him): Makkah, the Hijrah and Madinah", "Retell key events of the Prophet''s life in Makkah and Madinah", "Timeline building; seerah story discussion", "Seerah timeline chart, map of Arabia"]', '- **Week 6 — Prophet Muhammad (peace be upon him): Makkah, the Hijrah and Madinah:** The Prophet Muhammad (peace be upon him) is the final messenger of Allah. His life (seerah) is the best example for Muslims. Coverage: Makkah period; Hijrah and Madinah. Activities: Timeline building; seerah story discussion. Resources: Seerah timeline chart, map of Arabia.', 'TOPIC: Prophet Muhammad (peace be upon him): Makkah, the Hijrah and Madinah

Meaning: The Prophet Muhammad (peace be upon him) is the final messenger of Allah. His life (seerah) is the best example for Muslims.

Makkah period:
1. Born in Makkah in the Year of the Elephant (about 570 CE); his father Abdullah died before his birth, his mother Aminah when he was young; he was raised by his grandfather Abdul-Muttalib, then his uncle Abu Talib.
2. Known as Al-Amin (the Trustworthy); married Khadijah (may Allah be pleased with her) at about 25.
3. At 40, revelation began in cave Hira: اقْرَأْ بِاسْمِ رَبِّكَ الَّذِي خَلَقَ — Read in the name of your Lord who created (96:1).
4. He called people to Tawhid for 13 years in Makkah and faced rejection and persecution with patience.

Hijrah and Madinah:
1. The Hijrah (migration) to Madinah in 622 CE begins the Islamic calendar.
2. In Madinah he built the Prophet''s Mosque, established brotherhood between Muhajirun and Ansar, and made agreements for the city''s security.
3. The community prayed, fasted, gave zakat and defended itself; Makkah was later opened peacefully in 8 AH.
4. He died in Madinah in 11 AH (632 CE), leaving the Qur''an and his Sunnah as guidance.'),
(7, 'The early caliphs: Abu Bakr and Umar (may Allah be pleased with them)', '["7", "The early caliphs: Abu Bakr and Umar (may Allah be pleased with them)", "Describe the leadership and achievements of Abu Bakr and Umar", "Story discussion; timeline of caliphs", "Caliphs timeline chart"]', '- **Week 7 — The early caliphs: Abu Bakr and Umar (may Allah be pleased with them):** After the Prophet (peace be upon him), the Muslims were led by caliphs (khulafa). The first four are called the Rightly Guided Caliphs; this term covers Abu Bakr and Umar, and Uthman and Ali (may Allah be pleased with them) come later. Coverage: Abu Bakr as-Siddiq (632–634 CE); Umar ibn al-Khattab (634–644 CE). Activities: Story discussion; timeline of caliphs. Resources: Caliphs timeline chart.', 'TOPIC: The early caliphs: Abu Bakr and Umar (may Allah be pleased with them)

Meaning: After the Prophet (peace be upon him), the Muslims were led by caliphs (khulafa). The first four are called the Rightly Guided Caliphs; this term covers Abu Bakr and Umar, and Uthman and Ali (may Allah be pleased with them) come later.

Abu Bakr as-Siddiq (632–634 CE):
1. Closest companion of the Prophet (peace be upon him), first adult male to accept Islam, called As-Siddiq (the Truthful).
2. As caliph he kept the community united, sent an army north under Usama ibn Zayd and armies against tribes who withheld zakat.
3. He ordered the Qur''an to be collected into one book after many memorizers died in battle.
4. Known for humility, generosity and firmness upon truth.

Umar ibn al-Khattab (634–644 CE):
1. Second caliph, known as Al-Faruq (the one who distinguishes truth from falsehood) and for justice.
2. Under him Islam spread to Syria, Egypt, Iraq and Persia; Jerusalem came under Muslim rule peacefully in 637 CE after a treaty/surrender, without fighting.
3. He organised registers (diwan), appointed judges/governors, and checked officials strictly.
4. He was martyred in Madinah and buried beside the Prophet (peace be upon him) and Abu Bakr.'),
(8, 'Islamic manners: honesty, trust and rights of others', '["8", "Islamic manners: honesty, trust and rights of others", "Practise honesty, trustworthiness and respect for others'' rights", "Scenario discussion; manners role-play", "Manners scenario cards"]', '- **Week 8 — Islamic manners: honesty, trust and rights of others:** Good manners (akhlaq) are part of faith. The Prophet (peace be upon him) said the best among you are those with the best manners (reported by Al-Bukhari). Coverage: Honesty and trust; Rights of others. Activities: Scenario discussion; manners role-play. Resources: Manners scenario cards.', 'TOPIC: Islamic manners: honesty, trust and rights of others

Meaning: Good manners (akhlaq) are part of faith. The Prophet (peace be upon him) said the best among you are those with the best manners (reported by Al-Bukhari).

Honesty and trust:
1. Speak the truth even when it is hard; lying leads to wickedness.
2. Keep trusts (amanah): return borrowed items, keep secrets given in trust, do duties properly.
3. Do not cheat in tests, trade or games; give full measure and weight.
4. Keep promises; breaking promises is a trait of hypocrisy in conduct (not the hypocrisy that takes a person out of Islam); we do not label people.

Rights of others:
1. Parents: obey in what is right, speak gently, pray for them.
2. Teachers, elders, neighbours and friends: respect, greet with salam, help and do not harm.
3. Remove harm from the road; do not mock, backbite or spy on others.
4. Care for animals and the environment; do not waste water even at a flowing river.'),
(9, 'Duas and adhkar: remembrance morning and evening; respect for the Qur''an', '["9", "Duas and adhkar: remembrance morning and evening; respect for the Qur''an", "Recite morning/evening adhkar and show respect for the Qur''an", "Choral adhkar recitation; Qur''an-handling demonstration", "Adhkar chart, Qur''an copies"]', '- **Week 9 — Duas and adhkar: remembrance morning and evening; respect for the Qur''an:** Dhikr is remembering Allah with words of praise, gratitude and dua. Morning and evening adhkar protect and bless the Muslim''s day. Coverage: Morning and evening adhkar (examples); Respect for the Qur''an. Activities: Choral adhkar recitation; Qur''an-handling demonstration. Resources: Adhkar chart, Qur''an copies.', 'TOPIC: Duas and adhkar: remembrance morning and evening; respect for the Qur''an

Meaning: Dhikr is remembering Allah with words of praise, gratitude and dua. Morning and evening adhkar protect and bless the Muslim''s day.

Morning and evening adhkar (examples):
1. بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ — In the name of Allah, with whose name nothing on earth or in heaven can cause harm; He is All-Hearing, All-Knowing (three times).
2. رَضِيتُ بِاللَّهِ رَبًّا وَبِالْإِسْلَامِ دِينًا وَبِمُحَمَّدٍ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ نَبِيًّا — I am pleased with Allah as Lord, Islam as religion, and Muhammad (peace be upon him) as Prophet (three times).
3. Subhanallah wa bihamdihi (glory and praise to Allah) — said 100 times in the morning and evening (and at any time in the day), sins are forgiven even if like foam of the sea (reported by Muslim).
4. Ayat al-Kursi (2:255, recited in Arabic from the mushaf) is recited morning/evening and after prayers for Allah''s protection.

Respect for the Qur''an:
1. Handle the mushaf with clean hands; many scholars require wudu — follow local qualified guidance.
2. Keep it in a clean, high place; do not place it on the floor or under other books.
3. Listen silently when Qur''an is recited and reflect on its meanings.
4. Learn, recite correctly (tajwid), memorise and act upon the Qur''an.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term learning", "Recitation challenge; quiz games", "All term materials"]', '- **Week 10 — Revision and challenge:** Revision helps us remember and use what we learned in Islamic Studies this term. Coverage: What we learned. Activities: Recitation challenge; quiz games. Resources: All term materials.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember and use what we learned in Islamic Studies this term.

What we learned:
1. Suratul-Fil and Suratu Quraysh with meanings; Tawhid and avoiding shirk.
2. Congregational/Jumu''ah prayer and Hajj.
3. Seerah, Abu Bakr and Umar, manners, duas/adhkar and respect for the Qur''an.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 6, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '["[Vet phrasing.]", "[Vet list.]", "[Vet.]", "[Vet rulings.]", "[Vet; no rates taught here.]", "[Vet order/details.]", "[Vet summary.]"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Surat Al-Asr: recitation and meaning', '["1", "Surat Al-Asr: recitation and meaning", "Recite Surat Al-Asr (103); explain time, faith, good deeds, truth and patience", "Verse-by-verse recitation", "Qur''an/chart"]', '- **Week 1 — Surat Al-Asr: recitation and meaning:** Recitation, meaning, value of time. Activities: Verse-by-verse recitation. Resources: Qur''an/chart.', 'TOPIC: Surat Al-Asr: recitation and meaning

Meaning: Surat Al-Asr (chapter 103) teaches that mankind is in loss except those who believe, do good deeds, and advise one another to truth and patience.

The surah (transliteration and meaning):
1. Wal-''asr — By time.
2. Innal-insana lafi khusr — Indeed, mankind is in loss.
3. Illalladhina amanu wa ''amilus-salihat — Except those who believe and do righteous deeds.
4. Wa tawasaw bil-haqqi wa tawasaw bis-sabr — And advise one another to truth and advise one another to patience.

Arabic text:
1. وَالْعَصْرِ ۝ إِنَّ الْإِنسَانَ لَفِي خُسْرٍ ۝ إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ

Lessons:
1. Time is a blessing; do not waste it.
2. Faith must show in good deeds.
3. Advise friends to truth kindly and be patient in hardship and obedience.'),
(2, 'Surat Al-Humazah: recitation and meaning', '["2", "Surat Al-Humazah: recitation and meaning", "Recite Surat Al-Humazah (104); explain danger of mockery, backbiting and love of wealth", "Verse-by-verse recitation", "Qur''an/chart"]', '- **Week 2 — Surat Al-Humazah: recitation and meaning:** Recitation, meaning, guarding tongue and wealth. Activities: Verse-by-verse recitation. Resources: Qur''an/chart.', 'TOPIC: Surat Al-Humazah: recitation and meaning

Meaning: Surat Al-Humazah (chapter 104) warns against mocking and backbiting people and hoarding wealth as if it will last forever.

The surah (transliteration and meaning):
1. Waylun likulli humazatil-lumazah — Woe to every scorner and mocker.
2. Alladhi jama''a malan wa ''addadah — Who collects wealth and counts it.
3. Yahsabu anna malahu akhladah — Thinking his wealth will make him live forever.
4. Kalla layunbadhanna fil-hutamah — No! He will be thrown into Al-Hutamah.
5. Wa ma adraka mal-hutamah — And what will make you know what Al-Hutamah is?
6. Narullahil-muqadah (mūqadah) — It is the kindled Fire of Allah.
7. Allati tattali''u ''alal-af''idah — Which rises over the hearts.
8. Innaha ''alayhim mu''sadah — Indeed, it will be closed over them.
9. Fi ''amadim-mumaddadah — In extended columns.

Arabic text:
1. وَيْلٌ لِّكُلِّ هُمَزَةٍ لُّمَزَةٍ ۝ الَّذِي جَمَعَ مَالًا وَعَدَّدَهُ ۝ يَحْسَبُ أَنَّ مَالَهُ أَخْلَدَهُ ۝ كَلَّا لَيُنبَذَنَّ فِي الْحُطَمَةِ ۝ وَمَا أَدْرَاكَ مَا الْحُطَمَةُ ۝ نَارُ اللَّهِ الْمُوقَدَةُ ۝ الَّتِي تَطَّلِعُ عَلَى الْأَفْئِدَةِ ۝ إِنَّهَا عَلَيْهِم مُّؤْصَدَةٌ ۝ فِي عَمَدٍ مُّمَدَّدَةٍ

Lessons:
1. Do not mock, insult or backbite anyone.
2. Wealth does not give eternal life; use it in obedience and charity.
3. Guard the tongue — words can destroy good deeds.'),
(3, 'Iman: the Last Day and divine decree (Qadar)', '["3", "Iman: the Last Day and divine decree (Qadar)", "Explain belief in the Last Day and Qadar simply and its effect on behaviour", "Matching cards; discussion", "Word cards"]', '- **Week 3 — Iman: the Last Day and divine decree (Qadar):** Six articles revised, resurrection, judgement, paradise/hell awareness, qadar. Activities: Matching cards; discussion. Resources: Word cards.', 'TOPIC: Iman: the Last Day and divine decree (Qadar)

Meaning: Iman is faith: belief in Allah, His angels, His books, His messengers, the Last Day, and divine decree (Qadar), its good and its bad.

The Last Day:
1. Allah will resurrect all people and judge them with perfect justice.
2. Good deeds done for Allah are rewarded; unrepented wrongdoing is punished.
3. Belief in the Last Day makes us honest, careful with others'' rights and quick to repent.

Divine decree (Qadar):
1. Allah knows, wills, creates and records all things; nothing happens outside His knowledge and will.
2. We still choose, work and take means — Qadar is not an excuse for laziness or sin.
3. When hardship comes, be patient; when blessing comes, be grateful.'),
(4, 'Salah: conditions, invalidators and concentration', '["4", "Salah: conditions, invalidators and concentration", "State conditions/invalidators of prayer simply; pray with concentration", "Prayer sequence practice (learning demonstration)", "Prayer mat, times chart"]', '- **Week 4 — Salah: conditions, invalidators and concentration:** Conditions, pillars awareness, invalidators, khushu'', congregation/Jumu''ah revised. Activities: Prayer sequence practice (learning demonstration). Resources: Prayer mat, times chart.', 'TOPIC: Salah: conditions, invalidators and concentration

Meaning: Salah is the obligatory prayer five times daily. Its conditions must be present before it, and certain actions invalidate it.

Conditions and concentration:
1. Conditions include Islam, sanity, age of discernment, intention (niyyah), purity (wudu/ghusl as needed), clean body/clothes/place, covering awrah, prayer time entered and facing qiblah.
2. Khushu'' is humble concentration: understand what you say, look at the place of prostration, do not rush or play.
3. Guard the five prayers on time, in congregation where possible; Jumu''ah on Friday with khutbah.

What invalidates prayer (simplified):
1. Deliberate talking, eating/drinking, laughing aloud, much unnecessary movement, and losing wudu invalidate prayer.
2. Turning away from qiblah or uncovering awrah deliberately invalidates prayer.
3. If unsure about a ruling, ask a knowledgeable teacher; do not guess in worship.'),
(5, 'Sawm and Zakat applied', '["5", "Sawm and Zakat applied", "Explain fasting rules/excuses simply and zakat recipients", "Scenario sorting", "Scenario cards, calendar"]', '- **Week 5 — Sawm and Zakat applied:** Sawm rules, who is excused, zakat/sadaqah, nisab awareness. Activities: Scenario sorting. Resources: Scenario cards, calendar.', 'TOPIC: Sawm and Zakat applied

Meaning: Sawm is fasting: abstaining from food, drink and other breakers from dawn to sunset with intention, especially in Ramadan. Zakat is obligatory charity on qualifying wealth.

Sawm:
1. Fasting Ramadan is the fourth pillar of Islam; suhur is the pre-dawn meal, iftar breaks the fast at sunset.
2. Eating/drinking deliberately breaks the fast; forgetful eating is excused — continue fasting.
3. The sick, travellers and others with valid excuses may break the fast and make up days or feed the poor as applicable — ask a knowledgeable teacher.
4. Fasting teaches self-control, gratitude and care for the hungry.

Zakat:
1. Zakat is the third pillar; it purifies wealth and helps the poor and needy among its categories in the Qur''an (9:60).
2. It is due when wealth reaches the nisab (minimum amount) and a lunar year passes, on certain types of wealth.
3. Sadaqah is voluntary charity at any time — even a smile and removing harm from the road.'),
(6, 'Hajj and Umrah; Eid al-Adha', '["6", "Hajj and Umrah; Eid al-Adha", "Distinguish Hajj/Umrah; name main rites and Eid al-Adha lessons", "Sequence cards; map work", "Map/chart of Makkah/Mina/Arafat"]', '- **Week 6 — Hajj and Umrah; Eid al-Adha:** Ihram, tawaf, sa''i, Arafat, Mina, Umrah, sacrifice. Activities: Sequence cards; map work. Resources: Map/chart of Makkah/Mina/Arafat.', 'TOPIC: Hajj and Umrah; Eid al-Adha

Meaning: Hajj is the pilgrimage to Makkah in Dhul-Hijjah, the fifth pillar, obligatory once for those able. Umrah is the lesser pilgrimage that can be done at other times.

Hajj rites in order (simplified):
1. Ihram and talbiyah; tawaf around the Ka''bah; sa''i between Safa and Marwah.
2. Day of Arafat (9th Dhul-Hijjah): standing in dua — the heart of Hajj.
3. Muzdalifah, then Mina: stoning, sacrifice, shaving/cutting hair, Eid al-Adha.

Umrah and Eid al-Adha:
1. Umrah: ihram, tawaf, sa''i, then shaving/cutting hair; it has no Arafat or Mina rites.
2. Eid al-Adha remembers Ibrahim''s obedience and Allah''s provision of the ram.
3. Share sacrificial meat with family, neighbours and the poor; keep family ties.'),
(7, 'Seerah lessons: leadership, treaties and mercy', '["7", "Seerah lessons: leadership, treaties and mercy", "Draw lessons from the Prophet''s leadership in Madinah (peace be upon him)", "Timeline discussion; lesson matching", "Seerah timeline chart"]', '- **Week 7 — Seerah lessons: leadership, treaties and mercy:** Madinah community, charter/constitution awareness, Hudaybiyyah patience, mercy to opponents awareness. Activities: Timeline discussion; lesson matching. Resources: Seerah timeline chart.', 'TOPIC: Seerah lessons: leadership, treaties and mercy

Meaning: Seerah is the life story of the Prophet Muhammad (peace be upon him), our best example in worship, character and leadership.

Building a just community:
1. In Madinah he built the mosque, brotherhood between Muhajirun and Ansar, and agreements protecting the city''s people.
2. He consulted companions, kept trusts and judged with justice.
3. Lesson: leadership is service, consultation and fairness.

Patience and mercy:
1. At Hudaybiyyah he accepted a peace treaty that looked hard but opened the way for Islam to spread.
2. He forgave many who had harmed him when he had power over them.
3. Lesson: patience, keeping agreements and mercy win hearts.'),
(8, 'The rightly guided caliphs: Uthman and Ali (may Allah be pleased with them)', '["8", "The rightly guided caliphs: Uthman and Ali (may Allah be pleased with them)", "State who the third/fourth caliphs were and their qualities", "Story discussion; matching", "Story charts"]', '- **Week 8 — The rightly guided caliphs: Uthman and Ali (may Allah be pleased with them):** Uthman, standard Qur''an copies, Ali, knowledge/justice, fitnah awareness simply. Activities: Story discussion; matching. Resources: Story charts.', 'TOPIC: The rightly guided caliphs: Uthman and Ali (may Allah be pleased with them)

Meaning: A caliph (khalifah) is a leader of the Muslims after the Prophet (peace be upon him). The first four are the rightly guided caliphs: Abu Bakr, Umar, Uthman and Ali.

Uthman ibn Affan (may Allah be pleased with him):
1. Third caliph, known for modesty, generosity and buying a well for the Muslims in Madinah.
2. He ordered standard copies of the Qur''an to be written and sent to major cities, preserving one reading.
3. Lesson: generosity and protecting the Qur''an.

Ali ibn Abi Talib (may Allah be pleased with him):
1. Fourth caliph, cousin and son-in-law of the Prophet (peace be upon him), known for knowledge, bravery and justice.
2. His caliphate faced serious trials (fitnah); Muslims ask Allah to be pleased with all the companions and avoid insulting them.
3. Lesson: knowledge, courage and justice, and guarding the tongue about past disputes.'),
(9, 'Akhlaq and seeking knowledge: ready for JSS', '["9", "Akhlaq and seeking knowledge: ready for JSS", "Show honesty, trust, respect; value seeking knowledge", "Manners role play; duas practice", "Dua chart"]', '- **Week 9 — Akhlaq and seeking knowledge: ready for JSS:** Honesty, amanah, neighbours, parents/teachers, duas for knowledge. Activities: Manners role play; duas practice. Resources: Dua chart.', 'TOPIC: Akhlaq and seeking knowledge: ready for JSS

Meaning: Akhlaq means good character and manners. Amanah is trust: keeping what is entrusted to you safely and honestly.

Good character:
1. Honesty in speech and exams; no cheating or lying.
2. Keep trusts: borrowed items, secrets, duties and school property.
3. Kindness to parents, teachers, neighbours, younger pupils and animals.
4. Control anger; forgive; reconcile friends who quarrel.

Seeking knowledge:
1. Islam encourages seeking beneficial knowledge for boys and girls.
2. Dua: Rabbi zidni ''ilma — My Lord, increase me in knowledge (Qur''an 20:114).
3. Arabic: رَبِّ زِدْنِي عِلْمًا
4. JSS readiness: revise daily, respect teachers, choose righteous friends, keep prayers.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Recite term surahs and apply pillars/Seerah/akhlaq learning", "Recitation circle; games circuit", "All term charts"]', '- **Week 10 — Revision and challenge:** Revision of Weeks 1–9. No new topic. Activities: Recitation circle; games circuit. Resources: All term charts.', 'TOPIC: Revision and challenge

Meaning: Revision is going over learnt work until recitation and understanding are firm.

Revision topics:
1. Surat Al-Asr and Surat Al-Humazah recitation and meaning.
2. Iman, Salah, Sawm, Zakat, Hajj and Umrah.
3. Seerah lessons, Uthman and Ali (may Allah be pleased with them), akhlaq and duas.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'mathematics', 'Mathematics', 'mathematics', 2, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Whole numbers 11–20: tens and ones', '["1", "Whole numbers 11–20: tens and ones", "Numbers: reading/writing, counting", "count 11–20; say 14 = 1 ten + 4 ones; write 11–20", "bundle 10 sticks, add ones; number cards", "sticks, rubber bands, number cards", "School approved textbook"]', '### Week 1 — Whole Numbers 11–20: Tens and Ones
- **Subtopics:** counting 11–20; reading/writing 11–20; one ten and ones (11–19); 20 as 2 tens; numeral formation.
- **Objectives:** pupils count, read and write 11–20; state each number as 1 ten + ones (20 = 2 tens, 0 ones).
- **Activities:** review counting 1–10; bundle 10 sticks as one ten and add ones; number-card matching; dictation 11–20.
- **Resources:** sticks, rubber bands, bottle tops, number cards.
- **Textbook:** School approved textbook — whole numbers 11–20 / tens and ones.

| Number | Tens | Ones |
|---|---|---|
| 12 | 1 | 2 |
| 15 | 1 | 5 |
| 19 | 1 | 9 |
| 20 | 2 | 0 |', null),
(2, 'Whole numbers 21–50', '["2", "Whole numbers 21–50", "Numbers", "count/write 21–50; show tens/ones (34 = 3 tens 4 ones)", "bundle tens, count by tens then ones", "sticks, bottle tops, chart 1–50", "School approved textbook"]', '### Week 2 — Whole Numbers 21–50
- **Subtopics:** counting by tens to 50; counting/writing 21–50; tens digit and ones digit; decade crossing (29→30, 39→40).
- **Objectives:** pupils count, read and write 21–50; show numbers as tens and ones (e.g. 34 = 3 tens 4 ones; 40 = 4 tens 0 ones).
- **Activities:** bundle tens and count tens then ones; chart work 1–50; counting objects by making tens first.
- **Resources:** sticks, bottle tops, number chart 1–50, number cards.
- **Textbook:** School approved textbook — whole numbers 21–50.', null),
(3, 'Whole numbers 51–99', '["3", "Whole numbers 51–99", "Numbers", "count/write 51–99; identify tens/ones digit", "number chart hunt, dictation", "chart 51–99, cards", "School approved textbook"]', '### Week 3 — Whole Numbers 51–99
- **Subtopics:** counting/writing 51–99; tens/ones identification; decade crossing (59→60 … 89→90); 99 as largest two-digit number.
- **Objectives:** pupils count, read and write 51–99; identify tens and ones digits without reversing them.
- **Activities:** number-chart hunt; dictation; tens/ones card sorting.
- **Resources:** number chart 51–99 (1–100 chart), number cards.
- **Textbook:** School approved textbook — whole numbers 51–99.', null),
(4, 'Ordering: before, after, between', '["4", "Ordering: before, after, between", "Ordering numbers", "say number before/after/between; arrange smallest→biggest", "number line walk, card ordering", "floor number line, cards", "School approved textbook"]', '### Week 4 — Ordering: Before, After, Between
- **Subtopics:** number before (one less); number after (one more); number between; arranging numbers smallest to biggest.
- **Objectives:** pupils state/write the number before, after and between given numbers within 99; order a set of numbers.
- **Activities:** floor number-line walk; card ordering in groups; before/after/between oral drills.
- **Resources:** floor number line, number cards.
- **Textbook:** School approved textbook — ordering numbers.', null),
(5, 'Quantitative aptitude: addition & subtraction relations', '["5", "Quantitative aptitude: addition & subtraction relations", "Quantitative aptitude in Mathematics", "see 3+4=7, 4+3=7, 7−3=4, 7−4=3 as one family", "counters, family triangles", "counters, triangle cards", "School approved textbook"]', '### Week 5 — Quantitative Aptitude: Addition & Subtraction Relations
- **Subtopics:** fact families (three related numbers); two addition sentences and two subtraction sentences from one family. Quantitative aptitude here is number relations inside Mathematics, not a separate subject.
- **Objectives:** pupils build a fact family (e.g. 3, 4, 7: 3+4=7, 4+3=7, 7−3=4, 7−4=3) and use one sentence to derive another.
- **Activities:** counters in two colours; family-triangle cards; hide-one-part games.
- **Resources:** counters/bottle tops, triangle cards.
- **Textbook:** School approved textbook — addition and subtraction relations.', null),
(6, 'Addition, sum not above 18', '["6", "Addition, sum not above 18", "Addition", "add within 18 using objects/fingers/number line", "shop play: add oranges", "bottle tops, number line", "School approved textbook"]', '### Week 6 — Addition, Sum Not Above 18
- **Subtopics:** adding two numbers with sum ≤18; counting all; counting on from the bigger number; doubles within 18.
- **Objectives:** pupils add within 18 using objects, fingers or number line.
- **Activities:** shop/market play; pairs building sums with bottle tops; number-line jumps.
- **Resources:** bottle tops/counters, number line.
- **Textbook:** School approved textbook — addition within 18.', null),
(7, 'Subtraction within 18', '["7", "Subtraction within 18", "Subtraction", "take away within 18; say how many left", "remove counters, story sums", "counters, number line", "School approved textbook"]', '### Week 7 — Subtraction Within 18
- **Subtopics:** taking away within 18; "how many left"; counting back on number line; subtracting a number from itself (answer 0).
- **Objectives:** pupils subtract within 18 and state how many are left.
- **Activities:** removing counters; story sums in pairs; crossing-out pictures.
- **Resources:** counters/bottle tops, number line.
- **Textbook:** School approved textbook — subtraction within 18.', null),
(8, 'Open sentences I: missing numbers', '["8", "Open sentences I: missing numbers", "Word expressions & missing numbers", "find □ in 5+□=9, □+6=13, 8=□+2 (written); unknown-start oral only", "balance game, hide counters", "cards, counters, cup", "School approved textbook"]', '### Week 8 — Open Sentences I: Missing Numbers
- **Subtopics:** missing number (□) in addition sentences: 5+□=9, □+6=13, 8=□+2 (written work); unknown-start and missing-subtrahend forms oral only with hidden counters at this age.
- **Objectives:** pupils find the missing number in simple addition open sentences, checking by putting the answer back.
- **Activities:** hide-counters-under-cup game; complete-the-sentence cards in pairs.
- **Resources:** sentence cards, counters, cup.
- **Textbook:** School approved textbook — missing numbers / open sentences.', null),
(9, 'Fractions: half and quarter', '["9", "Fractions: half and quarter", "Fractions (introductory)", "share equally into 2 (half) and 4 (quarter); name ½, ¼", "fold paper, share objects equally", "paper circles/strips, counters", "School approved textbook"]', '### Week 9 — Fractions: Half and Quarter
- **Subtopics:** equal sharing into 2 parts (half, ½); equal sharing into 4 parts (quarter, ¼); half/quarter of a set of objects.
- **Objectives:** pupils share equally into 2 and 4, name half and quarter, and find half/quarter of small sets.
- **Activities:** folding paper circles/strips into halves and quarters; sharing counters/seeds equally between 2, then 4.
- **Resources:** paper circles/strips, counters/seeds.
- **Textbook:** School approved textbook — fractions: half and quarter.', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "revise weeks 1–9", "games, mixed practice", "all above", "School approved textbook"]', '### Week 10 — Revision and Challenge
- **Subtopics:** revision of Weeks 1–9 — numbers to 99, tens/ones, ordering, fact families, addition/subtraction within 18, missing numbers, half/quarter. No new topic.
- **Objectives:** pupils consolidate term work; teacher records topics where pupils are secure / need support.
- **Activities:** station games (bundles, number line, family triangles, fraction folding); mixed practice from textbook revision pages.
- **Resources:** all term resources; record sheet (Topic | Pupils secure | Pupils needing support).
- **Textbook:** School approved textbook — revision exercises.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'mathematics', 'Mathematics', 'mathematics', 2, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '["Ceiling to confirm against official Primary 2 document —", "Ceiling to confirm —"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Whole numbers 101–200: hundreds, tens and ones', '["1", "Whole numbers 101–200: hundreds, tens and ones", "Numbers: place value", "count, read and write 101–200; say 147 = 1 hundred + 4 tens + 7 ones", "bundle 100 sticks as one hundred, add tens and ones; number-card dictation", "sticks, rubber bands, number cards 101–200, chart 101–200", "School approved textbook"]', '### Week 1 — Whole Numbers 101–200: Hundreds, Tens and Ones
- **Subtopics:** counting, reading and writing 101–200; 100 as 1 hundred (10 tens); hundreds, tens and ones digits; numbers with zero tens or zero ones (105, 120, 200); expanded form.
- **Objectives:** pupils count, read and write 101–200; state the value of each digit, e.g. in 147, 1 = 100, 4 = 40, 7 = 7; write 147 = 100 + 40 + 7.
- **Activities:** review numbers to 100; bundle 10 bundles of ten sticks as one hundred and add tens and ones to build numbers; number-chart hunt 101–200; dictation; decade and hundred crossing (109→110, 199→200).
- **Resources:** sticks, rubber bands, number cards 101–200, chart 101–200, place-value chart (Hundreds | Tens | Ones).
- **Textbook:** School approved textbook — whole numbers 101–200 / place value.

| Number | Hundreds | Tens | Ones | Expanded form |
|---|---|---|---|---|
| 105 | 1 | 0 | 5 | 100 + 0 + 5 |
| 120 | 1 | 2 | 0 | 100 + 20 + 0 |
| 147 | 1 | 4 | 7 | 100 + 40 + 7 |
| 200 | 2 | 0 | 0 | 200 + 0 + 0 |', null),
(2, 'Ordering and comparing to 200; skip counting in 2s, 5s and 10s', '["2", "Ordering and comparing to 200; skip counting in 2s, 5s and 10s", "Numbers: ordering and patterns", "compare with >, < and =; order numbers to 200; skip count in 2s, 5s and 10s", "number-line jumps; card ordering; counting bottle tops in groups", "floor number line, number cards, bottle tops", "School approved textbook"]', '### Week 2 — Ordering and Comparing to 200; Skip Counting in 2s, 5s and 10s
- **Subtopics:** greater than (>), less than (<) and equal to (=); comparing first by hundreds, then tens, then ones; ordering smallest to biggest and biggest to smallest; number before, after and between to 200; skip counting in 2s (2, 4, 6 …), 5s (5, 10, 15 …) and 10s (10, 20, 30 …).
- **Objectives:** pupils compare two numbers to 200 using >, < or = (e.g. 156 > 149, 98 < 101, 175 = 175); order a set of numbers; skip count forwards in 2s, 5s and 10s.
- **Activities:** crocodile-mouth sign game (the open mouth faces the bigger number); card ordering in groups; counting bottle tops in groups of 2, 5 and 10; number-line jumps.
- **Resources:** floor number line, number cards, bottle tops, > < = cards.
- **Textbook:** School approved textbook — ordering/comparing numbers; skip counting.', null),
(3, 'Two-digit addition with renaming', '["3", "Two-digit addition with renaming", "Addition", "add two-digit numbers with renaming (carrying), e.g. 47 + 28 = 75", "bundle tens, rename 10 ones as 1 ten; column addition practice", "sticks, bottle tops, place-value chart", "School approved textbook"]', '### Week 3 — Two-Digit Addition with Renaming
- **Subtopics:** adding ones first, then tens; renaming 10 ones as 1 ten (carrying); column addition with renaming; word problems (altogether, total, sum).keep sums within 200.
- **Objectives:** pupils add two-digit numbers with renaming, e.g. 47 + 28: 7 + 8 = 15 ones = 1 ten and 5 ones; 4 tens + 2 tens + 1 carried ten = 7 tens; answer 75. Pupils also solve simple addition word problems.
- **Activities:** build both numbers with bundles, combine ones and rename 10 ones as a new ten bundle; column practice; market story sums (e.g. 36 oranges and 27 oranges).
- **Resources:** sticks, bottle tops, place-value chart.
- **Textbook:** School approved textbook — addition with renaming.

Worked examples (checked): 47 + 28 = 75; 58 + 35 = 93; 69 + 24 = 93; 76 + 47 = 123.', null),
(4, 'Two-digit subtraction with renaming', '["4", "Two-digit subtraction with renaming", "Subtraction", "subtract two-digit numbers with renaming (borrowing), e.g. 63 − 27 = 36", "unbundle 1 ten into 10 ones; column subtraction practice", "sticks, bottle tops, place-value chart", "School approved textbook"]', '### Week 4 — Two-Digit Subtraction with Renaming
- **Subtopics:** subtracting ones first, then tens; renaming 1 ten as 10 ones when ones are not enough (borrowing); column subtraction with renaming; word problems (left, remaining, difference).keep numbers within 200.
- **Objectives:** pupils subtract two-digit numbers with renaming, e.g. 63 − 27: 3 ones cannot take away 7, so rename 1 ten: 13 − 7 = 6 ones; 5 tens − 2 tens = 3 tens; answer 36. Pupils check by adding back (36 + 27 = 63).
- **Activities:** build the first number with bundles, unbundle one ten into 10 ones, take away; column practice; story sums (e.g. 84 pupils, 37 go home).
- **Resources:** sticks, bottle tops, place-value chart.
- **Textbook:** School approved textbook — subtraction with renaming.

Worked examples (checked): 63 − 27 = 36; 52 − 18 = 34; 90 − 46 = 44; 71 − 35 = 36.', null),
(5, 'Fractions: ½, ¼ and ¾', '["5", "Fractions: ½, ¼ and ¾", "Fractions", "name and shade ½, ¼ and ¾ of shapes; find ½, ¼ and ¾ of small sets", "fold paper into 2 and 4 equal parts; share counters equally", "paper circles/strips, counters, seeds", "School approved textbook"]', '### Week 5 — Fractions: ½, ¼ and ¾
- **Subtopics:** equal parts of a shape: half (½), quarter (¼), three-quarters (¾); shading fractions of shapes; fractions of a set (½ of 12 = 6, ¼ of 12 = 3, ¾ of 12 = 9); comparing ¼, ½ and ¾ (¼ is smallest, ¾ is biggest).
- **Objectives:** pupils name, shade and write ½, ¼ and ¾ of shapes; find ½, ¼ and ¾ of small sets that share exactly into 2 or 4.
- **Activities:** fold paper circles/strips into halves and quarters, shade 1 part (¼) then 3 parts (¾); share counters into 2 equal groups, then 4 equal groups; fraction card matching.
- **Resources:** paper circles/strips, counters/seeds, fraction cards.
- **Textbook:** School approved textbook — fractions ½, ¼ and ¾.

Worked examples (checked): ½ of 12 = 6; ¼ of 12 = 3; ¾ of 12 = 9; ½ of 20 = 10; ¼ of 20 = 5; ¾ of 20 = 15.', null),
(6, 'Multiplication as repeated addition: 2, 5 and 10 tables', '["6", "Multiplication as repeated addition: 2, 5 and 10 tables", "Multiplication (introductory)", "write repeated addition as multiplication, e.g. 2 + 2 + 2 = 3 × 2 = 6; recall 2, 5 and 10 tables", "make equal groups of bottle tops; skip-count chanting", "bottle tops, counters, multiplication chart", "School approved textbook"]', '### Week 6 — Multiplication as Repeated Addition: 2, 5 and 10 Tables
- **Subtopics:** equal groups; repeated addition written as multiplication (3 groups of 2: 2 + 2 + 2 = 3 × 2 = 6); 2 times table to 2 × 10 = 20; 5 times table to 5 × 10 = 50; 10 times table to 10 × 10 = 100; word problems (groups of).
- **Objectives:** pupils write repeated addition as a multiplication sentence and find the answer; recall the 2, 5 and 10 tables and use skip counting to check.
- **Activities:** make equal groups of bottle tops and write both sentences; skip-count chanting in 2s, 5s and 10s (link to Week 2); array/dot patterns in rows.
- **Resources:** bottle tops, counters, multiplication chart.
- **Textbook:** School approved textbook — multiplication as repeated addition.

Worked examples (checked): 4 × 2 = 8 (2 + 2 + 2 + 2); 3 × 5 = 15 (5 + 5 + 5); 6 × 10 = 60; 7 × 5 = 35; 8 × 2 = 16.', null),
(7, 'Division as sharing equally', '["7", "Division as sharing equally", "Division (introductory)", "share sets equally and state how many each gets, e.g. 12 ÷ 3 = 4", "share counters/seeds between 2, 3, 4 and 5 pupils; grouping games", "counters, seeds, cups/plates", "School approved textbook"]', '### Week 7 — Division as Sharing Equally
- **Subtopics:** sharing a set equally between 2, 3, 4 and 5; division sentence (12 shared by 3: 12 ÷ 3 = 4); grouping (how many groups of 5 in 20: 20 ÷ 5 = 4); link with multiplication (3 × 4 = 12, so 12 ÷ 3 = 4). Use sets that share exactly, no remainders this term.
- **Objectives:** pupils share sets equally and state how many each person gets; write and solve simple division sentences; check division with multiplication.
- **Activities:** share seeds/counters one-by-one into cups or to partners until finished, then count each share; grouping games with bottle tops; story sharing (e.g. 15 oranges shared by 5 children).
- **Resources:** counters, seeds, cups/plates.
- **Textbook:** School approved textbook — division as sharing.

Worked examples (checked): 12 ÷ 3 = 4; 20 ÷ 5 = 4; 16 ÷ 4 = 4; 18 ÷ 2 = 9; 15 ÷ 5 = 3.', null),
(8, 'Money: shopping totals and change', '["8", "Money: shopping totals and change", "Money", "add prices of two items; recognise ₦100, ₦200 and ₦500 notes; find change from ₦100 and ₦200 (confirm denominations in use)", "class shop play with price cards and play money", "play money, price cards, shop items", "School approved textbook"]', '### Week 8 — Money: Shopping Totals and Change
- **Subtopics:** recognising naira notes and coins in current use (confirm current denominations before teaching); adding prices of two items; change from ₦100 and ₦200, with ₦500 used only for simple counting-up examples; simple shopping word problems. Keep totals and change within pupils'' addition/subtraction range.
- **Objectives:** pupils add two prices to find a total, e.g. ₦60 + ₦35 = ₦95; find change, e.g. change from ₦100 for a ₦70 item is ₦30 (₦100 − ₦70 = ₦30).
- **Activities:** class shop play with price cards and play money — one pupil buys, one sells and gives change; price-list word problems.
- **Resources:** play money, price cards, shop items (empty packs, fruit models).
- **Textbook:** School approved textbook — money: totals and change.

Worked examples (checked): ₦60 + ₦35 = ₦95; ₦100 − ₦70 = ₦30 change; ₦200 − ₦150 = ₦50 change; ₦45 + ₦45 = ₦90; ₦500 − ₦400 = ₦100 change (simple counting-up only).', null),
(9, 'Length in centimetres; time to quarter hour', '["9", "Length in centimetres; time to quarter hour", "Measurement: length and time", "measure lengths in centimetres with a ruler; tell time to o''clock, half past, quarter past and quarter to", "measure books/pencils; toy-clock practice", "rulers (cm), toy clocks, real clock", "School approved textbook"]', '### Week 9 — Length in Centimetres; Time to Quarter Hour
- **Subtopics:** centimetre (cm) as a standard unit; measuring with a ruler from the 0 mark; estimating then measuring; o''clock, half past, quarter past and quarter to on an analogue clock; long hand (minutes) and short hand (hours); 1 hour = 60 minutes, quarter hour = 15 minutes.
- **Objectives:** pupils measure objects in whole centimetres and record e.g. "my pencil is 14 cm long"; tell and show o''clock, half past, quarter past and quarter to (e.g. 3:00, 3:30, 3:15, 2:45 as quarter to 3).
- **Activities:** estimate-then-measure classroom objects; toy-clock setting games in pairs; matching digital-style times (3:15) to clock faces and words (quarter past 3).
- **Resources:** rulers marked in cm, toy clocks, real classroom clock.
- **Textbook:** School approved textbook — length in centimetres; time to quarter hour.', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "revise Weeks 1–9 at application level", "station games; mixed practice", "all above", "School approved textbook"]', '### Week 10 — Revision and Challenge
- **Subtopics:** revision of Weeks 1–9 — numbers 101–200 and place value, comparing/ordering and skip counting, addition/subtraction with renaming, fractions ½ ¼ ¾, multiplication (2, 5, 10), division as sharing, money totals/change, centimetres and quarter-hour time. No new topic.
- **Objectives:** pupils apply term work in mixed problems; teacher records topics where pupils are secure / need support.
- **Activities:** station games (bundles, shop play, sharing, toy clocks, fraction folding); mixed practice from textbook revision pages.
- **Resources:** all term resources; record sheet (Topic | Pupils secure | Pupils needing support).
- **Textbook:** School approved textbook — revision exercises.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'mathematics', 'Mathematics', 'mathematics', 2, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '["Ceiling to confirm against official Primary 3 document.", "(ceiling to confirm)", "Tables selection to confirm."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Whole numbers 201–1,000: hundreds, tens and ones', '["1", "Whole numbers 201–1,000: hundreds, tens and ones", "Numbers: place value", "count, read and write 201–1,000; say 647 = 6 hundreds + 4 tens + 7 ones", "bundle hundreds, tens and ones; number-card dictation", "sticks, rubber bands, number cards, place-value chart", "School approved textbook"]', '### Week 1 — Whole Numbers 201–1,000: Hundreds, Tens and Ones
- **Subtopics:** counting, reading and writing 201–1,000; 10 hundreds = 1,000; value of each digit; numbers with zero tens or zero ones (305, 620, 1,000); expanded form.
- **Objectives:** pupils count, read and write 201–1,000; state the value of each digit, e.g. in 647, 6 = 600, 4 = 40, 7 = 7; write 647 = 600 + 40 + 7.
- **Activities:** review numbers to 200; build numbers with hundred bundles, ten bundles and ones; number-chart hunt; dictation; crossing hundreds (399→400, 999→1,000).
- **Resources:** sticks, rubber bands, number cards 201–1,000, place-value chart (Hundreds | Tens | Ones).
- **Textbook:** School approved textbook — whole numbers 201–1,000 / place value.

| Number | Hundreds | Tens | Ones | Expanded form |
|---|---|---|---|---|
| 305 | 3 | 0 | 5 | 300 + 0 + 5 |
| 620 | 6 | 2 | 0 | 600 + 20 + 0 |
| 647 | 6 | 4 | 7 | 600 + 40 + 7 |
| 1,000 | 10 hundreds = 1 thousand | 0 | 0 | 1,000 |', null),
(2, 'Ordering and comparing to 1,000; skip counting in 3s, 4s and 6s', '["2", "Ordering and comparing to 1,000; skip counting in 3s, 4s and 6s", "Numbers: ordering and patterns", "compare with >, < and =; order numbers to 1,000; skip count in 3s, 4s and 6s", "number-line jumps; card ordering; counting in groups", "floor number line, number cards, bottle tops", "School approved textbook"]', '### Week 2 — Ordering and Comparing to 1,000; Skip Counting in 3s, 4s and 6s
- **Subtopics:** greater than (>), less than (<) and equal to (=); comparing first by hundreds, then tens, then ones; ordering smallest to biggest and biggest to smallest; number before, after and between to 1,000; skip counting in 3s (3, 6, 9 …), 4s (4, 8, 12 …) and 6s (6, 12, 18 …).
- **Objectives:** pupils compare two numbers to 1,000 using >, < or = (e.g. 756 > 749, 498 < 501); order a set of numbers; skip count forwards in 3s and 4s.
- **Activities:** crocodile-mouth sign game; card ordering in groups; counting bottle tops in groups of 3, 4 and 6; number-line jumps.
- **Resources:** floor number line, number cards, bottle tops, > < = cards.
- **Textbook:** School approved textbook — ordering/comparing numbers; skip counting.', null),
(3, 'Three-digit addition with renaming', '["3", "Three-digit addition with renaming", "Addition", "add three-digit numbers with renaming, e.g. 347 + 258 = 605", "bundle tens/hundreds, rename; column addition practice", "sticks, bottle tops, place-value chart", "School approved textbook"]', '### Week 3 — Three-Digit Addition with Renaming
- **Subtopics:** adding ones, then tens, then hundreds; renaming 10 ones as 1 ten and 10 tens as 1 hundred; column addition with renaming; word problems (altogether, total, sum). Keep sums within 1,000.
- **Objectives:** pupils add three-digit numbers with renaming, e.g. 347 + 258: 7 + 8 = 15 ones = 1 ten and 5 ones; 4 tens + 5 tens + 1 carried ten = 10 tens = 1 hundred and 0 tens; 3 hundreds + 2 hundreds + 1 carried hundred = 6 hundreds; answer 605.
- **Activities:** build both numbers with bundles and rename; column practice; market story sums.
- **Resources:** sticks, bottle tops, place-value chart.
- **Textbook:** School approved textbook — addition with renaming.

Worked examples (checked): 347 + 258 = 605; 486 + 375 = 861; 529 + 264 = 793; 638 + 297 = 935.', null),
(4, 'Three-digit subtraction with renaming', '["4", "Three-digit subtraction with renaming", "Subtraction", "subtract three-digit numbers with renaming, e.g. 642 − 278 = 364", "unbundle hundreds/tens; column subtraction practice", "sticks, bottle tops, place-value chart", "School approved textbook"]', '### Week 4 — Three-Digit Subtraction with Renaming
- **Subtopics:** subtracting ones, then tens, then hundreds; renaming 1 ten as 10 ones and 1 hundred as 10 tens when needed; column subtraction with renaming; word problems (left, remaining, difference). Keep numbers within 1,000.
- **Objectives:** pupils subtract three-digit numbers with renaming, e.g. 642 − 278 = 364, and check by adding back (364 + 278 = 642).
- **Activities:** build the first number with bundles, unbundle as needed, take away; column practice; story sums; change from 1,000 by counting up (e.g. 275 → 300 → 1,000 is 25 + 700 = 725, so 1,000 − 275 = 725).
- **Resources:** sticks, bottle tops, place-value chart.
- **Textbook:** School approved textbook — subtraction with renaming.

Worked examples (checked): 642 − 278 = 364; 815 − 467 = 348; 703 − 358 = 345; 560 − 294 = 266.', null),
(5, 'Fractions: thirds and two-thirds; comparing fractions', '["5", "Fractions: thirds and two-thirds; comparing fractions", "Fractions", "name and shade ⅓ and ⅔; compare ¼, ⅓, ½, ⅔, ¾; find fractions of small sets", "fold paper into 3 equal parts; share counters equally", "paper strips/circles, counters, seeds", "School approved textbook"]', '### Week 5 — Fractions: Thirds and Two-Thirds; Comparing Fractions
- **Subtopics:** equal parts: one-third (⅓) and two-thirds (⅔) of shapes; revising ½, ¼ and ¾; comparing fractions of the same whole (¼ < ⅓ < ½ < ⅔ < ¾); fractions of a set (⅓ of 12 = 4, ⅔ of 12 = 8).
- **Objectives:** pupils name, shade and write ⅓ and ⅔; order ¼, ⅓, ½, ⅔ and ¾ from smallest to biggest; find ⅓ and ⅔ of small sets that share exactly into 3.
- **Activities:** fold paper strips into 3 equal parts, shade 1 part then 2 parts; compare folded strips of the same length; share counters into 3 equal groups.
- **Resources:** paper strips/circles, counters/seeds, fraction cards.
- **Textbook:** School approved textbook — fractions: thirds and comparing fractions.

Worked examples (checked): ⅓ of 12 = 4; ⅔ of 12 = 8; ⅓ of 15 = 5; ⅔ of 15 = 10; ½ of 18 = 9.', null),
(6, 'Multiplication: 3, 4 and 6 tables', '["6", "Multiplication: 3, 4 and 6 tables", "Multiplication", "recall 3, 4 and 6 tables; write multiplication sentences for equal groups", "equal groups and arrays; skip-count chanting", "bottle tops, counters, multiplication chart", "School approved textbook"]', '### Week 6 — Multiplication: 3, 4 and 6 Tables
- **Subtopics:** equal groups and arrays; 3 times table to 3 × 10 = 30; 4 times table to 4 × 10 = 40; 6 times table to 6 × 10 = 60; using skip counting and known tables to check (6 × 4 = double 3 × 4); word problems (groups of).
- **Objectives:** pupils recall the 3, 4 and 6 tables and use them in word problems; write multiplication sentences for arrays.
- **Activities:** make equal groups/arrays of bottle tops; skip-count chanting in 3s, 4s and 6s; table games.
- **Resources:** bottle tops, counters, multiplication chart.
- **Textbook:** School approved textbook — multiplication tables 3, 4 and 6.

Worked examples (checked): 7 × 3 = 21; 8 × 4 = 32; 6 × 6 = 36; 9 × 3 = 27; 7 × 6 = 42.', null),
(7, 'Division: sharing and grouping; remainder awareness', '["7", "Division: sharing and grouping; remainder awareness", "Division", "share and group sets; state quotient and notice remainders, e.g. 14 ÷ 4 = 3 remainder 2", "sharing/grouping with counters; link to multiplication", "counters, seeds, cups/plates", "School approved textbook"]', '### Week 7 — Division: Sharing and Grouping; Remainder Awareness
- **Subtopics:** sharing equally and grouping (how many groups); division linked to multiplication (4 × 6 = 24, so 24 ÷ 4 = 6 and 24 ÷ 6 = 4); remainder awareness — sometimes sharing leaves some left over (14 ÷ 4 = 3 remainder 2). Keep numbers within known tables.
- **Objectives:** pupils share and group sets and write division sentences; state the remainder when there is one and say what it means (left over, not enough for another equal share).
- **Activities:** share seeds/counters into cups; grouping games; story sharing with leftovers discussed honestly.
- **Resources:** counters, seeds, cups/plates.
- **Textbook:** School approved textbook — division: sharing, grouping and remainders.

Worked examples (checked): 24 ÷ 4 = 6; 30 ÷ 6 = 5; 27 ÷ 3 = 9; 14 ÷ 4 = 3 remainder 2; 20 ÷ 6 = 3 remainder 2.', null),
(8, 'Money: shopping totals and change to ₦1,000', '["8", "Money: shopping totals and change to ₦1,000", "Money", "add prices of two or three items; find change from ₦500 and ₦1,000 (confirm denominations in use)", "class shop play with price cards and play money", "play money, price cards, shop items", "School approved textbook"]', '### Week 8 — Money: Shopping Totals and Change to ₦1,000
- **Subtopics:** recognising naira notes in current use — ₦1,000, ₦500, ₦200, ₦100 and ₦50 notes, with smaller notes/coins as available (confirm current denominations in use before teaching); adding prices of two or three items; change from ₦500 and ₦1,000; simple shopping word problems. Keep totals and change within pupils'' addition/subtraction range.
- **Objectives:** pupils add two or three prices to find a total, e.g. ₦250 + ₦180 = ₦430; find change, e.g. change from ₦500 for a ₦430 purchase is ₦70 (₦500 − ₦430 = ₦70).
- **Activities:** class shop play with price cards and play money — buyer, seller and change-giver; price-list word problems.
- **Resources:** play money, price cards, shop items (empty packs, fruit models).
- **Textbook:** School approved textbook — money: totals and change.

Worked examples (checked): ₦250 + ₦180 = ₦430; ₦500 − ₦430 = ₦70 change; ₦120 + ₦95 + ₦60 = ₦275; ₦1,000 − ₦275 = ₦725 change; ₦350 + ₦350 = ₦700.', null),
(9, 'Measurement: metres/centimetres, kilograms/grams, litres/millilitres', '["9", "Measurement: metres/centimetres, kilograms/grams, litres/millilitres", "Measurement", "measure length in m and cm; compare mass in kg/g and capacity in l/ml", "measure classroom; balance and jug activities", "metre rule, rulers, balance, measuring jug, water", "School approved textbook"]', '### Week 9 — Measurement: Metres/Centimetres, Kilograms/Grams, Litres/Millilitres
- **Subtopics:** 1 metre = 100 centimetres; measuring longer lengths in metres and centimetres; 1 kilogram = 1,000 grams — comparing mass (heavier/lighter, about 1 kg); 1 litre = 1,000 millilitres — comparing capacity (holds more/less, about 1 litre). Estimate first, then measure.
- **Objectives:** pupils measure and record lengths in m and cm; compare objects by mass and containers by capacity using kg/g and l/ml language.
- **Activities:** measure classroom length/width with a metre rule; balance comparisons with a 1 kg reference; pour and compare container capacities with a measuring jug (adult-supervised water).
- **Resources:** metre rule, rulers (cm), balance, 1 kg reference weight, measuring jug, water, containers.
- **Textbook:** School approved textbook — measurement: length, mass and capacity.

Worked examples (checked): 1 m = 100 cm; 2 m = 200 cm; 150 cm = 1 m 50 cm; 1 kg = 1,000 g; 1 l = 1,000 ml.', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "revise Weeks 1–9 at application level", "station games; mixed practice", "all above", "School approved textbook"]', '### Week 10 — Revision and Challenge
- **Subtopics:** revision of Weeks 1–9 — numbers 201–1,000 and place value, comparing/ordering and skip counting, three-digit addition/subtraction with renaming, fractions including thirds, multiplication (3, 4, 6), division with remainders, money totals/change, measurement in m/cm, kg/g and l/ml. No new topic.
- **Objectives:** pupils apply term work in mixed problems; teacher records topics where pupils are secure / need support.
- **Activities:** station games (bundles, shop play, sharing/grouping, measuring, fraction folding); mixed practice from textbook revision pages.
- **Resources:** all term resources; record sheet (Topic | Pupils secure | Pupils needing support).
- **Textbook:** School approved textbook — revision exercises.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'mathematics', 'Mathematics', 'mathematics', 2, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Whole numbers to 100,000: place value', '["1", "Whole numbers to 100,000: place value", "Numbers: place value", "count, read and write numbers to 100,000; state value of each digit", "build numbers with place-value cards; dictation; number-chart work", "place-value chart (TTh Th H T O), digit cards, abacus", "School approved textbook"]', '### Week 1 — Whole numbers to 100,000: place value
- **Subtopics:** ten-thousands, thousands, hundreds, tens and ones; expanded form, e.g. 47,382 = 40,000 + 7,000 + 300 + 80 + 2; zero as a place holder (50,040; 70,006); counting in 100s, 1,000s and 10,000s.
- **Objectives:** pupils read and write numbers to 100,000 in figures and words; say the value of each digit; write expanded form.
- **Activities:** make numbers with digit cards and read them aloud; break numbers into ten-thousands/thousands/hundreds/tens/ones; counting games crossing 9,999→10,000 and 99,999→100,000.
- **Resources:** place-value chart (TTh Th H T O), digit cards, abacus.
- **Textbook:** School approved textbook — whole numbers to 100,000: place value.

Worked examples (checked): 47,382 = 40,000 + 7,000 + 300 + 80 + 2; in 50,040 the 5 = 50,000, 4 = 40; 70,006 = 70,000 + 6.', null),
(2, 'Ordering, comparing and rounding; Roman numerals', '["2", "Ordering, comparing and rounding; Roman numerals", "Numbers: ordering and patterns", "compare and order numbers to 100,000; round to nearest 10, 100 and 1,000; read and write Roman numerals to 100", "number-line work; card ordering; rounding with number lines", "number cards, floor number line, Roman numeral chart", "School approved textbook"]', '### Week 2 — Ordering, comparing and rounding; Roman numerals
- **Subtopics:** greater than/less than/equal to with 5-digit numbers; ordering smallest to biggest; rounding to nearest 10 (37→40), nearest 100 (462→500) and nearest 1,000 (4,620→5,000); Roman numerals I, V, X, L, C and numbers to 100 (IV=4, IX=9, XL=40, XC=90, C=100).
- **Objectives:** pupils compare/order to 100,000; round to nearest 10/100/1,000 and say why; read and write Roman numerals to 100.
- **Activities:** compare first by ten-thousands, then thousands, hundreds, tens, ones; place numbers on a number line to decide rounding; match Roman numeral cards to figures.
- **Resources:** number cards, floor number line, Roman numeral chart.
- **Textbook:** School approved textbook — ordering, comparing and rounding; roman numerals.

Worked examples (checked): 6,208 > 6,028; 847 rounded to nearest 10 = 850, to nearest 100 = 800; XXIV = 24; XLIX = 49.', null),
(3, 'Addition of 3- and 4-digit numbers with renaming', '["3", "Addition of 3- and 4-digit numbers with renaming", "Addition", "add 3- and 4-digit numbers with renaming; solve word problems", "column addition with place-value materials; market word problems", "place-value chart, counters, exercise books", "School approved textbook"]', '### Week 3 — Addition of 3- and 4-digit numbers with renaming
- **Subtopics:** column addition aligning thousands/hundreds/tens/ones; renaming 10 ones = 1 ten, 10 tens = 1 hundred, 10 hundreds = 1 thousand; adding three numbers; word problems (total, altogether, sum).
- **Objectives:** pupils add up to 4-digit numbers with renaming and check by estimating (rounding first).
- **Activities:** build with materials then record in columns; estimate first, add, compare; story sums from market prices and school numbers.
- **Resources:** place-value chart, counters, exercise books.
- **Textbook:** School approved textbook — addition of 3- and 4-digit numbers with renaming.

Worked examples (checked): 2,476 + 1,358 = 3,834; 5,689 + 2,475 = 8,164; estimate for 2,476 + 1,358 is about 2,500 + 1,400 = 3,900.', null),
(4, 'Subtraction of 3- and 4-digit numbers with renaming', '["4", "Subtraction of 3- and 4-digit numbers with renaming", "Subtraction", "subtract 3- and 4-digit numbers with renaming; check by addition", "column subtraction; checking by adding back; word problems", "place-value chart, counters", "School approved textbook"]', '### Week 4 — Subtraction of 3- and 4-digit numbers with renaming
- **Subtopics:** column subtraction with renaming across ones, tens and hundreds; zeros in the top number (5,000 − 2,364); word problems (difference, left, how many more).
- **Objectives:** pupils subtract up to 4-digit numbers with renaming and check answers by addition.
- **Activities:** unbundle with materials where needed; column practice; check every answer by adding back; story sums (e.g. 4,500 pupils in a town, 1,275 in one school).
- **Resources:** place-value chart, counters.
- **Textbook:** School approved textbook — subtraction of 3- and 4-digit numbers with renaming.

Worked examples (checked): 6,324 − 2,857 = 3,467 (check 3,467 + 2,857 = 6,324); 5,000 − 2,364 = 2,636.', null),
(5, 'Multiplication: 6, 7, 8 and 9 tables; 2-digit × 2-digit', '["5", "Multiplication: 6, 7, 8 and 9 tables; 2-digit × 2-digit", "Multiplication", "recall 6–9 tables; multiply 2-digit by 2-digit numbers (multipliers not exceeding 50)", "table practice; array/dot patterns; column multiplication", "multiplication chart, counters, bottle tops", "School approved textbook"]', '### Week 5 — Multiplication: 6, 7, 8 and 9 tables; 2-digit × 2-digit
- **Subtopics:** 6, 7, 8 and 9 times tables to ×12; multiplying tens (30 × 40 = 1,200); 2-digit × 1-digit revision by partitioning, then 2-digit × 2-digit (multipliers not exceeding 50) by partitioning/grid and column method; word problems (groups of, each).
- **Objectives:** pupils recall 6–9 tables; multiply 2-digit by 2-digit numbers (multipliers not exceeding 50) with and without renaming.
- **Activities:** skip-count and chant tables; build arrays; partition then record in columns; story sums (e.g. 7 crates of 24 oranges).
- **Resources:** multiplication chart, counters, bottle tops.
- **Textbook:** School approved textbook — multiplication: 6, 7, 8 and 9 tables; 2-digit × 2-digit.

Worked examples (checked): 47 × 6 = 282 (40×6=240, 7×6=42); 23 × 14 = 322 (23×10=230, 23×4=92, 230+92=322); 36 × 25 = 900; 30 × 40 = 1,200.', null),
(6, 'Division: 2- and 3-digit by 1-digit, with remainders', '["6", "Division: 2- and 3-digit by 1-digit, with remainders", "Division", "divide 2- and 3-digit numbers by 1-digit numbers; state remainders", "sharing and grouping with counters; short division recording", "counters, seeds, cups", "School approved textbook"]', '### Week 6 — Division: 2- and 3-digit by 1-digit, with remainders
- **Subtopics:** division as sharing and grouping; link with multiplication tables; short division, e.g. 96 ÷ 4; remainders, e.g. 47 ÷ 5 = 9 remainder 2; word problems where the remainder matters (buses, boxes).
- **Objectives:** pupils divide by 2–9 using table facts; write answers with remainders and check by multiplication.
- **Activities:** share counters, then record short division; grouping games; story sums deciding what to do with the remainder.
- **Resources:** counters, seeds, cups.
- **Textbook:** School approved textbook — division: 2- and 3-digit by 1-digit, with remainders.

Worked examples (checked): 96 ÷ 4 = 24; 47 ÷ 5 = 9 r 2 (9×5+2=47); 248 ÷ 8 = 31; 125 ÷ 6 = 20 r 5.', null),
(7, 'Fractions: equivalent fractions; adding and subtracting', '["7", "Fractions: equivalent fractions; adding and subtracting", "Fractions", "find equivalent fractions; add/subtract fractions with same denominator; compare fractions", "fraction walls/strips; shading; number-line fractions", "fraction strips, paper circles, fraction wall chart", "School approved textbook"]', '### Week 7 — Fractions: equivalent fractions; adding and subtracting
- **Subtopics:** numerator and denominator; equivalent fractions (½ = 2/4 = 3/6 = 4/8); comparing fractions with same denominator and unit fractions (1/3 > 1/5); adding/subtracting with same denominator (2/7 + 3/7 = 5/7); fractions of quantities (3/4 of 24).
- **Objectives:** pupils name equivalent fractions, compare fractions, add/subtract like fractions, find fractions of quantities.
- **Activities:** fold/shade strips to show equivalence; fraction wall matching; story sums sharing food and money.
- **Resources:** fraction strips, paper circles, fraction wall chart.
- **Textbook:** School approved textbook — fractions: equivalent fractions; adding and subtracting.

Worked examples (checked): ½ = 2/4 = 4/8; 2/7 + 3/7 = 5/7; 5/6 − 1/6 = 4/6; ¾ of 24 = 18; ⅔ of 15 = 10.', null),
(8, 'Decimals: tenths and hundredths; money link', '["8", "Decimals: tenths and hundredths; money link", "Decimals and money", "read/write decimals to hundredths; add/subtract simple decimals; use decimals in money", "place-value chart with decimal point; money activities", "decimal place-value chart, play money, price cards", "School approved textbook"]', '### Week 8 — Decimals: tenths and hundredths; money link
- **Subtopics:** tenths and hundredths (0.1, 0.25); fractions as decimals (½ = 0.5, ¼ = 0.25, ¾ = 0.75); naira and kobo writing (₦12.50); adding/subtracting decimals lining up the point; shopping totals and change with larger amounts (confirm denominations in use).
- **Objectives:** pupils read/write decimals to 2 places; add/subtract simple decimals; solve money problems with totals and change.
- **Activities:** shade hundredths grids; write prices as decimals; class shop with totals/change from ₦500 and ₦1,000 notes (confirm denominations).
- **Resources:** decimal place-value chart, play money, price cards.
- **Textbook:** School approved textbook — decimals: tenths and hundredths; money link.

Worked examples (checked): 0.5 = ½; 3.25 + 1.40 = 4.65; ₦1,000 − ₦650 = ₦350 change; 2.75 − 1.25 = 1.50.', null),
(9, 'Length, perimeter and area', '["9", "Length, perimeter and area", "Measurement: length and shape", "convert metres/centimetres; find perimeter of rectangles; find area by counting squares and by length × width", "measuring classroom/school compound; string perimeters; squared-paper area", "metre rule, tape measure, string, squared paper", "School approved textbook"]', '### Week 9 — Length, perimeter and area
- **Subtopics:** 1 m = 100 cm, 1 km = 1,000 m; measuring and recording lengths; perimeter as distance round a shape (rectangle: 2 × (length + width)); area by counting unit squares (cm²), then area of a rectangle = length × width; estimating before measuring.
- **Objectives:** pupils convert m↔cm; calculate perimeters of rectangles/squares; find areas by counting squares and by length × width.
- **Activities:** measure desks, classroom and field lines; walk/string the perimeter; cover shapes with squared paper and count.
- **Resources:** metre rule, tape measure, string, squared paper.
- **Textbook:** School approved textbook — length, perimeter and area.

Worked examples (checked): 3 m 45 cm = 345 cm; rectangle 8 cm by 5 cm: perimeter = 2×(8+5) = 26 cm, area = 8 × 5 = 40 cm² (40 unit squares).', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "apply Weeks 1–9 in mixed problems", "station games; mixed practice from textbook", "all term resources", "School approved textbook"]', '### Week 10 — Revision and challenge
- **Subtopics:** revision of Weeks 1–9 — numbers to 100,000, rounding and Roman numerals to 100, addition/subtraction, multiplication/division, fractions, decimals/money, length/perimeter/area. No new topic.
- **Objectives:** pupils apply term work in mixed problems; teacher records topics where pupils are secure / need support.
- **Activities:** station games; mixed word problems; textbook revision pages.
- **Resources:** all term resources.
- **Textbook:** School approved textbook — revision and challenge.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'mathematics', 'Mathematics', 'mathematics', 2, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Whole numbers to 1,000,000: place value, ordering and rounding', '["1", "Whole numbers to 1,000,000: place value, ordering and rounding", "Numbers: place value", "read, write, order and round numbers to 1,000,000; read Roman numerals to 1,000", "place-value card building; ordering races; rounding on number lines", "place-value chart (M HTh TTh Th H T O), digit cards, Roman numeral chart", "School approved textbook"]', '### Week 1 — Whole numbers to 1,000,000: place value, ordering and rounding
- **Subtopics:** hundred-thousands to ones; expanded form; zero as place holder; comparing and ordering 6-digit numbers; rounding to nearest 1,000, 10,000 and 100,000; Roman numerals I, V, X, L, C, D, M to 1,000
- **Objectives:** read, write, order and round numbers to 1,000,000; read Roman numerals to 1,000
- **Activities:** place-value card building; ordering races; rounding on number lines
- **Resources:** place-value chart (M HTh TTh Th H T O), digit cards, Roman numeral chart
- **Textbook:** School approved textbook — whole numbers to 1,000,000: place value, ordering and rounding.

Worked examples (checked): 684,205 = 600,000 + 80,000 + 4,000 + 200 + 5; 684,205 rounded to nearest 1,000 = 684,000, to nearest 10,000 = 680,000; 684 in Roman numerals = DCLXXXIV; CM = 900, M = 1,000.', null),
(2, 'Factors, multiples, prime and composite numbers', '["2", "Factors, multiples, prime and composite numbers", "Numbers: factors and multiples", "find factors and multiples; identify prime/composite numbers to 100; find simple LCM and HCF", "factor-pair hunts; hundred-square colouring; multiple grids", "hundred square, counters, multiplication chart", "School approved textbook"]', '### Week 2 — Factors, multiples, prime and composite numbers
- **Subtopics:** factors as numbers that divide exactly; factor pairs; multiples; prime numbers (exactly two factors) and composite numbers; 1 is neither prime nor composite; lowest common multiple (LCM) and highest common factor (HCF) of two small numbers
- **Objectives:** find factors and multiples; identify prime/composite numbers to 100; find simple LCM and HCF
- **Activities:** factor-pair hunts; hundred-square colouring; multiple grids
- **Resources:** hundred square, counters, multiplication chart
- **Textbook:** School approved textbook — factors, multiples, prime and composite numbers.

Worked examples (checked): factors of 48: 1, 2, 3, 4, 6, 8, 12, 16, 24, 48; primes between 50 and 100 include 53, 59, 61, 67, 71, 73, 79, 83, 89, 97; LCM of 12 and 18 = 36; HCF of 36 and 48 = 12.', null),
(3, 'Addition and subtraction of large numbers; estimation', '["3", "Addition and subtraction of large numbers; estimation", "Addition and subtraction", "add and subtract numbers up to 6 digits with renaming; estimate answers by rounding first", "column methods; estimate-then-calculate; market and population word problems", "place-value chart, exercise books, price/population cards", "School approved textbook"]', '### Week 3 — Addition and subtraction of large numbers; estimation
- **Subtopics:** column addition/subtraction to 6 digits; renaming across several columns; zeros in the top number; estimating by rounding to nearest 1,000 or 10,000; checking subtraction by addition; multi-step word problems
- **Objectives:** add and subtract numbers up to 6 digits with renaming; estimate answers by rounding first
- **Activities:** column methods; estimate-then-calculate; market and population word problems
- **Resources:** place-value chart, exercise books, price/population cards
- **Textbook:** School approved textbook — addition and subtraction of large numbers; estimation.

Worked examples (checked): 456,789 + 278,456 = 735,245; 800,000 − 347,582 = 452,418 (check 452,418 + 347,582 = 800,000); estimate for 456,789 + 278,456 is about 460,000 + 280,000 = 740,000.', null),
(4, 'Multiplication and division of larger numbers', '["4", "Multiplication and division of larger numbers", "Multiplication and division", "multiply 3-digit by 2-digit numbers; divide up to 4-digit numbers by 2-digit numbers, with remainders", "partitioning and column multiplication; long/short division recording; word problems", "multiplication chart, counters, exercise books", "School approved textbook"]', '### Week 4 — Multiplication and division of larger numbers
- **Subtopics:** 3-digit × 2-digit by partitioning and column method; multiplying by multiples of 10 and 100; division by 2-digit numbers (10–25) using table facts and chunking; remainders and what they mean in word problems; checking division by multiplication
- **Objectives:** multiply 3-digit by 2-digit numbers; divide up to 4-digit numbers by 2-digit numbers, with remainders
- **Activities:** partitioning and column multiplication; long/short division recording; word problems
- **Resources:** multiplication chart, counters, exercise books
- **Textbook:** School approved textbook — multiplication and division of larger numbers.

Worked examples (checked): 347 × 26 = 9,022 (347 × 20 = 6,940; 347 × 6 = 2,082); 4,368 ÷ 12 = 364; 5,275 ÷ 25 = 211; 739 ÷ 16 = 46 remainder 3 (46 × 16 + 3 = 739).', null),
(5, 'Fractions: mixed numbers, improper fractions and unlike denominators', '["5", "Fractions: mixed numbers, improper fractions and unlike denominators", "Fractions", "convert mixed numbers and improper fractions; add/subtract fractions with unlike denominators; find fractions of quantities", "fraction walls; converting with diagrams; sharing word problems", "fraction wall chart, paper strips/circles", "School approved textbook"]', '### Week 5 — Fractions: mixed numbers, improper fractions and unlike denominators
- **Subtopics:** proper, improper and mixed numbers; converting between mixed and improper; equivalent fractions to get a common denominator; adding/subtracting unlike fractions and simplifying; fractions of larger quantities
- **Objectives:** convert mixed numbers and improper fractions; add/subtract fractions with unlike denominators; find fractions of quantities
- **Activities:** fraction walls; converting with diagrams; sharing word problems
- **Resources:** fraction wall chart, paper strips/circles
- **Textbook:** School approved textbook — fractions: mixed numbers, improper fractions and unlike denominators.

Worked examples (checked): 7/4 = 1¾; 2⅗ = 13/5; ¾ + ⅚ = 9/12 + 10/12 = 19/12 = 1 7/12; ⅚ − ⅓ = ⅚ − 2/6 = 3/6 = ½; ⅔ of 45 = 30.', null),
(6, 'Decimals and percentages', '["6", "Decimals and percentages", "Decimals and percentages", "read/write decimals to thousandths; add/subtract decimals; convert fractions, decimals and percentages; find percentages of quantities", "hundredths/thousandths grids; percentage-of-quantity problems; money links", "decimal place-value chart, squared paper, play money", "School approved textbook"]', '### Week 6 — Decimals and percentages
- **Subtopics:** tenths, hundredths and thousandths; ordering decimals; adding/subtracting decimals lining up the point; per cent means out of 100; converting ½, ¼, ¾, ⅕, 1/10 to decimals and percentages; finding 10%, 25%, 50% and other percentages of quantities
- **Objectives:** read/write decimals to thousandths; add/subtract decimals; convert fractions, decimals and percentages; find percentages of quantities
- **Activities:** hundredths/thousandths grids; percentage-of-quantity problems; money links
- **Resources:** decimal place-value chart, squared paper, play money
- **Textbook:** School approved textbook — decimals and percentages.

Worked examples (checked): 3.475 = 3 + 0.4 + 0.07 + 0.005; 12.6 + 4.75 = 17.35; 20 − 7.85 = 12.15; 25% = ¼ = 0.25; 40% of 250 = 100.', null),
(7, 'Ratio, proportion and money: profit, loss and discount', '["7", "Ratio, proportion and money: profit, loss and discount", "Ratio and money", "write and simplify ratios; share quantities in a given ratio; calculate profit, loss and discount", "sharing counters in ratios; class-shop profit/discount problems", "counters, play money, price cards (confirm denominations in use)", "School approved textbook"]', '### Week 7 — Ratio, proportion and money: profit, loss and discount
- **Subtopics:** ratio as comparing quantities (a: b); simplifying ratios; sharing in a ratio; direct proportion in simple cases; cost price, selling price, profit = SP − CP, loss = CP − SP; discount as a percentage reduction
- **Objectives:** write and simplify ratios; share quantities in a given ratio; calculate profit, loss and discount
- **Activities:** sharing counters in ratios; class-shop profit/discount problems
- **Resources:** counters, play money, price cards (confirm denominations in use)
- **Textbook:** School approved textbook — ratio, proportion and money: profit, loss and discount.

Worked examples (checked): 12: 18 simplifies to 2: 3; sharing ₦500 in the ratio 2: 3 gives ₦200 and ₦300; cost price ₦8,000, selling price ₦9,500, profit = ₦1,500; 20% discount on ₦5,000 = ₦1,000 off, pay ₦4,000.', null),
(8, 'Geometry and measurement: angles, shapes, perimeter, area and volume', '["8", "Geometry and measurement: angles, shapes, perimeter, area and volume", "Geometry and measurement", "name and measure angles; use angle sums; find perimeter, area of rectangles/triangles and volume of cuboids; convert mass, capacity and time units", "protractor measuring; squared-paper areas; building cuboids with cubes; conversion games", "protractors, rulers, squared paper, unit cubes, metre rule", "School approved textbook"]', '### Week 8 — Geometry and measurement: angles, shapes, perimeter, area and volume
- **Subtopics:** acute, right, obtuse and reflex angles; measuring/drawing angles with a protractor; angles on a straight line (180°), round a point (360°), in a triangle (180°); properties of triangles and quadrilaterals; perimeter of compound shapes; area of rectangle and triangle (½ × base × height); volume of cuboid (length × width × height); kg↔g, litres↔ml, hours↔minutes↔seconds
- **Objectives:** name and measure angles; use angle sums; find perimeter, area of rectangles/triangles and volume of cuboids; convert mass, capacity and time units
- **Activities:** protractor measuring; squared-paper areas; building cuboids with cubes; conversion games
- **Resources:** protractors, rulers, squared paper, unit cubes, metre rule
- **Textbook:** School approved textbook — geometry and measurement: angles, shapes, perimeter, area and volume.

Worked examples (checked): triangle with angles 90° and 40° has third angle 50° (180 − 130); triangle base 10 cm, height 6 cm: area = ½ × 10 × 6 = 30 cm²; cuboid 5 cm × 4 cm × 3 cm: volume = 60 cm³; 2.5 kg = 2,500 g; 1¾ hours = 105 minutes.', null),
(9, 'Data handling: tables, bar charts and average', '["9", "Data handling: tables, bar charts and average", "Data", "collect and present data in tables and bar charts with a scale; find mode, range and average (mean)", "class surveys; drawing bar charts; finding averages of scores", "squared paper, rulers, tally charts", "School approved textbook"]', '### Week 9 — Data handling: tables, bar charts and average
- **Subtopics:** tally and frequency tables; bar charts with scales in 2s, 5s and 10s; reading and comparing charts; mode (most common), range (highest − lowest) and average/mean (total ÷ number of values); simple conclusions from data
- **Objectives:** collect and present data in tables and bar charts with a scale; find mode, range and average (mean)
- **Activities:** class surveys; drawing bar charts; finding averages of scores
- **Resources:** squared paper, rulers, tally charts
- **Textbook:** School approved textbook — data handling: tables, bar charts and average.

Worked examples (checked): scores 12, 15, 18, 15: total = 60, average = 60 ÷ 4 = 15; mode = 15; range = 18 − 12 = 6.', null),
(10, 'Revision and challenge', '["10", "Revision and challenge", "All term themes", "apply Weeks 1–9 in mixed problems", "station games; mixed practice from textbook", "all term resources", "School approved textbook"]', '### Week 10 — Revision and challenge
- **Subtopics:** revision of Weeks 1–9 — numbers to 1,000,000, factors/multiples, large-number operations, fractions, decimals/percentages, ratio/money, geometry/measurement, data. No new topic
- **Objectives:** apply Weeks 1–9 in mixed problems
- **Activities:** station games; mixed practice from textbook
- **Resources:** all term resources
- **Textbook:** School approved textbook — revision and challenge.

Worked examples (checked): mixed word problems from the school approved textbook revision pages.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'mathematics', 'Mathematics', 'mathematics', 2, false, '["Week", "Topic", "Curriculum strand (topic source)", "Objectives (pupils can…)", "Activities", "Resources", "Textbook"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Whole numbers to 10,000,000: place value and Roman numerals', '["1", "Whole numbers to 10,000,000: place value and Roman numerals", "Numbers: place value", "read, write, order and round numbers to 10,000,000; write Roman numerals to 1,000 — JSS-ready number sense", "place-value chart work; dictation; ordering cards", "place-value chart through ten-millions (TM M HTh TTh Th H T O), digit cards", "School approved textbook"]', '### Week 1 — Whole numbers to 10,000,000: place value and Roman numerals
- **Subtopics:** Ten-millions, millions, hundred-thousands to ones; expanded form; zero as placeholder; comparing by highest place; rounding to nearest 10–100,000; Roman numerals I,V,X,L,C,D,M to 1,000 (CD=400, CM=900).
- **Objectives:** pupils can read, write, order and round numbers to 10,000,000; write Roman numerals to 1,000 — JSS-ready number sense.
- **Activities:** place-value chart work; dictation; ordering cards.
- **Resources:** place-value chart through ten-millions (TM M HTh TTh Th H T O), digit cards.
- **Textbook:** School approved textbook — whole numbers to 10,000,000: place value and Roman numerals.

Worked examples (checked): 4,706,382 = 4,000,000 + 700,000 + 0 + 6,000 + 300 + 80 + 2. 6,208,450 > 6,028,450 (compare hundred-thousands first). 4,706,382 rounded to nearest 100,000 = 4,700,000; to nearest 1,000 = 4,706,000. CDXLIV = 444; CMXCIX = 999; M = 1,000.', null),
(2, 'Factors, multiples, prime numbers, HCF and LCM', '["2", "Factors, multiples, prime numbers, HCF and LCM", "Numbers: factors and multiples", "find factors/multiples; identify prime and composite numbers; find HCF and LCM of two small numbers", "factor trees; multiple grids; Venn sorting", "number grid 1–100, counters", "School approved textbook"]', '### Week 2 — Factors, multiples, prime numbers, HCF and LCM
- **Subtopics:** Factor pairs; multiples; prime (exactly two factors) and composite; 1 is neither; HCF by listing factors; LCM by listing multiples; divisibility by 2,3,5,10.
- **Objectives:** pupils can find factors/multiples; identify prime and composite numbers; find HCF and LCM of two small numbers.
- **Activities:** factor trees; multiple grids; Venn sorting.
- **Resources:** number grid 1–100, counters.
- **Textbook:** School approved textbook — factors, multiples, prime numbers, HCF and LCM.

Worked examples (checked): Factors of 24: 1,2,3,4,6,8,12,24. Multiples of 6: 6,12,18,24,30… Primes to 20: 2,3,5,7,11,13,17,19. 2 is the only even prime. HCF of 12 and 18 = 6. LCM of 4 and 6 = 12. 135 is divisible by 3 (1+3+5=9) and by 5 (ends in 5), not by 2 or 10.', null),
(3, 'Fractions: unlike denominators, mixed numbers, multiplication and division', '["3", "Fractions: unlike denominators, mixed numbers, multiplication and division", "Fractions", "add/subtract fractions with unlike denominators; convert mixed/improper; multiply fractions; divide by a whole number — JSS-ready", "fraction walls; bar models; sharing problems", "fraction strips, bar-model charts", "School approved textbook"]', '### Week 3 — Fractions: unlike denominators, mixed numbers, multiplication and division
- **Subtopics:** Equivalent fractions to get common denominators (use LCM); mixed ↔ improper; multiply numerators/denominators and simplify; divide a fraction by a whole number by sharing; word problems.
- **Objectives:** pupils can add/subtract fractions with unlike denominators; convert mixed/improper; multiply fractions; divide by a whole number — JSS-ready.
- **Activities:** fraction walls; bar models; sharing problems.
- **Resources:** fraction strips, bar-model charts.
- **Textbook:** School approved textbook — fractions: unlike denominators, mixed numbers, multiplication and division.

Worked examples (checked): 2/3 + 1/4 = 8/12 + 3/12 = 11/12. 5/6 − 1/4 = 10/12 − 3/12 = 7/12. 2¾ = 11/4; 17/5 = 3⅖. 3/4 × 2/5 = 6/20 = 3/10. 2/3 ÷ 4 = 2/12 = 1/6. ¾ of 48 = 36 (48÷4=12, 12×3=36).', null),
(4, 'Decimals and percentages', '["4", "Decimals and percentages", "Decimals and percentages", "add, subtract, multiply and divide decimals; convert fraction–decimal–percentage; find percentages of quantities", "hundredths grids; shop problems; percentage bars", "decimal chart, play money, percentage bar", "School approved textbook"]', '### Week 4 — Decimals and percentages
- **Subtopics:** Decimals to thousandths; ×/÷ by 10,100,1,000; decimal × whole number; % means out of 100; ½=0.5=50%, ¼=25%, ⅕=20%, 1/10=10%; percentage of a quantity; simple discount/increase in money (confirm denominations).
- **Objectives:** pupils can add, subtract, multiply and divide decimals; convert fraction–decimal–percentage; find percentages of quantities.
- **Activities:** hundredths grids; shop problems; percentage bars.
- **Resources:** decimal chart, play money, percentage bar.
- **Textbook:** School approved textbook — decimals and percentages.

Worked examples (checked): 3.475 = 3 + 0.4 + 0.07 + 0.005. 4.6 × 100 = 460; 73 ÷ 1,000 = 0.073. 2.35 × 4 = 9.40. 7.2 ÷ 6 = 1.2. 0.35 = 35/100 = 35%. 20% of 150 = 30. 15% of ₦2,000 = ₦300. ₦5,000 with 10% discount: discount ₦500, pay ₦4,500.', null),
(5, 'Ratio and proportion', '["5", "Ratio and proportion", "Ratio and proportion", "write and simplify ratios; share a quantity in a given ratio; solve simple direct-proportion problems", "sharing counters in ratio; recipe scaling", "counters, ratio bars", "School approved textbook"]', '### Week 5 — Ratio and proportion
- **Subtopics:** Ratio a:b; simplifying by HCF; sharing in ratio (total parts); unit rate; scaling recipes/prices; map scale awareness (1 cm: 1 km style, simple).
- **Objectives:** pupils can write and simplify ratios; share a quantity in a given ratio; solve simple direct-proportion problems.
- **Activities:** sharing counters in ratio; recipe scaling.
- **Resources:** counters, ratio bars.
- **Textbook:** School approved textbook — ratio and proportion.

Worked examples (checked): 12:18 simplifies to 2:3 (divide both by 6). Share ₦600 in ratio 2:3 — 5 parts, each ₦120, shares ₦240 and ₦360. If 4 books cost ₦2,000, 1 book = ₦500, 7 books = ₦3,500. Juice 1 part syrup: 4 parts water; for 20 cups total, syrup = 4 cups, water = 16 cups.', null),
(6, 'Introduction to algebra: unknowns and simple equations', '["6", "Introduction to algebra: unknowns and simple equations", "Algebra (introduction)", "use a letter for an unknown; simplify simple expressions; solve one-step equations — first step to JSS algebra", "balance-scale model; missing-number boxes", "balance chart, equation cards", "School approved textbook"]', '### Week 6 — Introduction to algebra: unknowns and simple equations
- **Subtopics:** Unknown as □ then x/a; expressions like 3x, x+5, 2a+3a=5a; inverse operations; x+7=15, 3x=21, x−4=9, x÷2=6; checking by substitution; word problems.
- **Objectives:** pupils can use a letter for an unknown; simplify simple expressions; solve one-step equations — first step to JSS algebra.
- **Activities:** balance-scale model; missing-number boxes.
- **Resources:** balance chart, equation cards.
- **Textbook:** School approved textbook — introduction to algebra: unknowns and simple equations.

Worked examples (checked): x + 7 = 15 → x = 8. Check: 8+7=15. 3x = 21 → x = 7. x ÷ 2 = 6 → x = 12. 2a + 3a = 5a. If a=4, 5a=20. A number plus 9 is 25: x+9=25, x=16.', null),
(7, 'Geometry: angles, triangles and quadrilaterals', '["7", "Geometry: angles, triangles and quadrilaterals", "Geometry", "measure/draw angles; find missing angles on a straight line and in triangles; name properties of quadrilaterals", "protractor practice; angle hunts; shape sorting", "protractors, rulers, shape cards", "School approved textbook"]', '### Week 7 — Geometry: angles, triangles and quadrilaterals
- **Subtopics:** Acute/right/obtuse/reflex; angles on a straight line =180°, around a point=360°, in a triangle=180°; triangle types; square/rectangle/parallelogram/rhombus/trapezium/kite properties; parallel/perpendicular lines.
- **Objectives:** pupils can measure/draw angles; find missing angles on a straight line and in triangles; name properties of quadrilaterals.
- **Activities:** protractor practice; angle hunts; shape sorting.
- **Resources:** protractors, rulers, shape cards.
- **Textbook:** School approved textbook — geometry: angles, triangles and quadrilaterals.

Worked examples (checked): Angles on a straight line: 65° + x = 180°, so x = 115°. Triangle angles 50°, 60°, x: x = 180−110 = 70°. A square has 4 equal sides, 4 right angles, opposite sides parallel. An angle of 95° is obtuse; 180° is a straight angle; 270° is reflex.', null),
(8, 'Perimeter, area and volume', '["8", "Perimeter, area and volume", "Measurement", "find perimeter/area of rectangles, squares, triangles and simple composite shapes; volume of cuboids", "measuring compound; squared paper; stacking cubes", "tape measure, squared paper, unit cubes", "School approved textbook"]', '### Week 8 — Perimeter, area and volume
- **Subtopics:** Perimeter of composite rectilinear shapes; area rectangle l×w, square s×s, triangle ½×base×height; units cm²/m²; volume cuboid l×w×h in cm³; estimate before calculating.
- **Objectives:** pupils can find perimeter/area of rectangles, squares, triangles and simple composite shapes; volume of cuboids.
- **Activities:** measuring compound; squared paper; stacking cubes.
- **Resources:** tape measure, squared paper, unit cubes.
- **Textbook:** School approved textbook — perimeter, area and volume.

Worked examples (checked): Rectangle 12 cm × 7 cm: perimeter 38 cm, area 84 cm². Triangle base 10 cm, height 6 cm: area = ½×10×6 = 30 cm². Cuboid 5×4×3 cm: volume = 60 cm³. L-shape made of 8×3 rectangle + 4×2 rectangle: area 24+8 = 32 (square units).', null),
(9, 'Data handling: tables, graphs, mean, mode, median and range', '["9", "Data handling: tables, graphs, mean, mode, median and range", "Data handling", "read/draw bar charts and pictograms; find mean, mode, median and range — JSS-ready data skills", "class survey; graph drawing; data cards", "graph paper, survey sheets", "School approved textbook"]', '### Week 9 — Data handling: tables, graphs, mean, mode, median and range
- **Subtopics:** Tally/frequency tables; bar charts with scale; pictogram keys; mean = total ÷ number; mode = most common; median = middle value (order first); range = highest − lowest; interpreting graphs honestly (scale from zero).
- **Objectives:** pupils can read/draw bar charts and pictograms; find mean, mode, median and range — JSS-ready data skills.
- **Activities:** class survey; graph drawing; data cards.
- **Resources:** graph paper, survey sheets.
- **Textbook:** School approved textbook — data handling: tables, graphs, mean, mode, median and range.

Worked examples (checked): Scores 4,6,6,8,11: mean = 35÷5 = 7; mode = 6; median = 6; range = 11−4 = 7. Even count 2,4,7,9: median = (4+7)÷2 = 5.5. Mean of 12,15,18 = 45÷3 = 15. A bar chart scale of 1 cm = 5 pupils: a bar 4 cm tall shows 20 pupils.', null),
(10, 'Revision and JSS-readiness challenge', '["10", "Revision and JSS-readiness challenge", "All term themes", "apply Weeks 1–9 in mixed, timed-style problems and explain methods aloud", "station games; mixed textbook revision; method explanations", "all term resources", "School approved textbook"]', '### Week 10 — Revision and JSS-readiness challenge
- **Subtopics:** Revision of numbers, factors, fractions, decimals/percentages, ratio, algebra intro, geometry, measurement and data. No new topic.
- **Objectives:** pupils can apply Weeks 1–9 in mixed, timed-style problems and explain methods aloud.
- **Activities:** station games; mixed textbook revision; method explanations.
- **Resources:** all term resources.
- **Textbook:** School approved textbook — revision and JSS-readiness challenge.

Worked examples (checked): Mixed check: 3/5 of 40 = 24; 25% of 80 = 20; HCF(16,24)=8. Solve 5x = 45 (x=9); share 35 in ratio 3:4 (15 and 20). Triangle angles 90° and 35° → third angle 55°.', null)
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'mathematics' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'nigerian-history', 'Nigerian History', 'nigerian-history', 7, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["VERIFY FLAG: Nigeria returned to the anthem “Nigeria, We Hail Thee” in 2024 (signed into law 29 May 2024, replacing “Arise, O Compatriots”). The first verse below uses the National Orientation Agency standardised wording — “Though tribes and tongues may differ” and “Nigerians all, are proud to serve”. Please verify against the school''s approved anthem chart before printing."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'National symbols: coat of arms', '["1", "National symbols: coat of arms", "Meaning of national symbol; parts of the coat of arms; motto", "Name the coat of arms; point to eagle, shield, horses and flower; say the motto", "Look at a big coat-of-arms picture; point-and-say game; colouring page", "Coat-of-arms chart/picture, colouring pages, crayons"]', '- **Week 1 — National symbols: coat of arms:** Subtopics: Meaning of national symbol; parts of the coat of arms; motto. Objectives: Name the coat of arms; point to eagle, shield, horses and flower; say the motto. Activities: Look at a big coat-of-arms picture; point-and-say game; colouring page. Resources: Coat-of-arms chart/picture, colouring pages, crayons.', 'TOPIC: The Coat of Arms

Meaning: A national symbol is a special sign that stands for our country, Nigeria. The coat of arms is a national symbol of Nigeria. It is a special picture with a shield, horses, an eagle and flowers.

Parts of the Coat of Arms:
1. The eagle — at the top. The eagle stands for strength.
2. The black shield — in the middle. The black shield stands for our good, fertile soil.
3. The white Y shape on the shield — it stands for two big rivers, the River Niger and the River Benue. The two rivers meet at Lokoja.
4. The two white horses — one on each side of the shield. The horses stand for dignity. Dignity means being proud and worthy of respect.
5. The green and white wreath — under the eagle. Green and white are the colours of our flag.
6. The yellow flowers at the bottom — the flower is called Costus spectabilis. It is our national flower. It stands for the beauty of Nigeria.

Our National Motto:
1. The words under the coat of arms are our national motto.
2. The motto is: “Unity and Faith, Peace and Progress.”
3. Unity means we stay together as one.
4. Faith means we believe and trust.
5. Peace means we live without fighting.
6. Progress means we keep getting better.

Examples of Other National Symbols:
1. The green-white-green flag
2. The national anthem
3. The national pledge
4. The eagle
5. The naira
6. The Costus spectabilis flower

Care:
1. Do not tear or dirty a picture of the coat of arms.
2. Stand respectfully when we sing the anthem.
3. Be proud of Nigeria.'),
(2, 'National anthem and pledge', '["2", "National anthem and pledge", "Anthem first verse; national pledge; respect during anthem/pledge", "Sing the first verse with the class; say the pledge; stand still and respectfully", "Sing together line by line; say pledge together; practise standing still", "Anthem/pledge chart, flag picture"]', '- **Week 2 — National anthem and pledge:** Subtopics: Anthem first verse; national pledge; respect during anthem/pledge. Objectives: Sing the first verse with the class; say the pledge; stand still and respectfully. Activities: Sing together line by line; say pledge together; practise standing still. Resources: Anthem/pledge chart, flag picture.', 'TOPIC: The National Anthem and the National Pledge

Meaning: The national anthem is the special song of Nigeria. The national pledge is a special promise we make to Nigeria.

Note: Nigeria''s national anthem is “Nigeria, We Hail Thee”. Nigeria returned to this anthem in 2024.

The National Anthem — First Verse:
1. Nigeria, we hail thee,
2. Our own dear native land,
3. Though tribes and tongues may differ,
4. In brotherhood we stand,
5. Nigerians all, are proud to serve
6. Our sovereign Motherland.

Meaning of Some Words:
1. Hail means to greet with respect.
2. Native land means the country where we come from.
3. Tribes and tongues means our different peoples and languages.
4. Brotherhood means living together like one family.
5. Sovereign Motherland means our own free country.

The National Pledge:
1. I pledge to Nigeria my country,
2. To be faithful, loyal and honest,
3. To serve Nigeria with all my strength,
4. To defend her unity,
5. And uphold her honour and glory,
6. So help me God.

Meaning of Some Words:
1. Pledge means to promise.
2. Faithful means true and steady.
3. Loyal means standing by Nigeria.
4. Honest means telling the truth.
5. Unity means staying together as one.
6. Honour and glory means the good name of Nigeria.

Respect for the Anthem and Pledge:
1. Stand still when we sing the anthem.
2. Do not talk or play during the anthem and pledge.
3. Sing and say the words with respect.
4. Face the flag when we can.'),
(3, 'Nigerian currency as a national symbol', '["3", "Nigerian currency as a national symbol", "Naira and kobo; notes; coins; care of money", "Name naira and kobo; name some notes and coins; say how to care for money", "Sort play money into notes/coins; shop play", "Play money/pictures of notes and coins, toy shop items"]', '- **Week 3 — Nigerian currency as a national symbol:** Subtopics: Naira and kobo; notes; coins; care of money. Objectives: Name naira and kobo; name some notes and coins; say how to care for money. Activities: Sort play money into notes/coins; shop play. Resources: Play money/pictures of notes and coins, toy shop items.', 'TOPIC: Nigerian Currency — the Naira and Kobo

Meaning: Currency is the money of a country. The currency of Nigeria is the naira. The naira is a national symbol of Nigeria. The sign for naira is ₦.

Naira and Kobo:
1. Money in Nigeria is counted in naira and kobo.
2. 100 kobo makes 1 naira.
3. Kobo is the small part of the naira, like small pieces of one whole.

Examples of Naira Notes:
1. ₦5 note
2. ₦10 note
3. ₦20 note
4. ₦50 note
5. ₦100 note
6. ₦200 note
7. ₦500 note
8. ₦1,000 note

Examples of Coins:
1. 50 kobo coin
2. ₦1 coin
3. ₦2 coin

Note: Some notes are made of paper. The small notes (₦5, ₦10, ₦20 and ₦50) are made of strong plastic called polymer. Coins are made of metal. Some small notes and coins are not seen often now, but they are still part of our money story.

Uses of Money:
1. We use money to buy food, like bread, rice and oranges.
2. We use money to buy books and pencils.
3. We use money to pay for transport, like keke and bus.
4. We save money for things we will need later.

Care of Money:
1. Do not tear naira notes.
2. Do not write on naira notes.
3. Keep money in a purse, bag or pocket.
4. Do not throw money on the floor.
5. Give money you find to an adult.

Importance:
1. The naira shows we are one country, Nigeria.
2. Pictures on our notes remind us of our leaders and our land.'),
(4, 'Past leaders I', '["4", "Past leaders I", "Nnamdi Azikiwe; Tafawa Balewa", "Name two past leaders; say one good thing each did", "Picture talk; name-and-match game", "Pictures of Azikiwe and Balewa"]', '- **Week 4 — Past leaders I:** Subtopics: Nnamdi Azikiwe; Tafawa Balewa. Objectives: Name two past leaders; say one good thing each did. Activities: Picture talk; name-and-match game. Resources: Pictures of Azikiwe and Balewa.', 'TOPIC: Past Leaders of Nigeria I

Meaning: A leader is a person who guides other people. A past leader is a leader from long ago. Past leaders helped Nigeria to grow.

Examples of Past Leaders:
1. Dr Nnamdi Azikiwe
2. Sir Abubakar Tafawa Balewa

Dr Nnamdi Azikiwe:
1. Nnamdi Azikiwe was a great Nigerian leader.
2. He helped Nigeria to become free from British rule. Nigeria became independent on 1 October 1960.
3. He became the first President of Nigeria.
4. He loved learning and encouraged children to go to school.
5. People called him “Zik”.

Sir Abubakar Tafawa Balewa:
1. Tafawa Balewa was a great Nigerian leader.
2. He became the first Prime Minister of Nigeria.
3. He helped Nigeria to become independent in 1960.
4. He was known as a calm and gentle leader.
5. He worked for peace and unity in Nigeria.

Importance:
1. Past leaders worked hard for Nigeria.
2. We remember them and thank them.
3. We can learn to be good leaders like them.'),
(5, 'Past leaders II', '["5", "Past leaders II", "Obafemi Awolowo; Ahmadu Bello", "Name two past leaders; say one good thing each did", "Picture talk; name-and-match game", "Pictures of Awolowo and Bello"]', '- **Week 5 — Past leaders II:** Subtopics: Obafemi Awolowo; Ahmadu Bello. Objectives: Name two past leaders; say one good thing each did. Activities: Picture talk; name-and-match game. Resources: Pictures of Awolowo and Bello.', 'TOPIC: Past Leaders of Nigeria II

Meaning: A past leader is a leader from long ago. Past leaders helped their people and helped Nigeria to grow.

Examples of Past Leaders:
1. Chief Obafemi Awolowo
2. Sir Ahmadu Bello

Chief Obafemi Awolowo:
1. Obafemi Awolowo was a great Nigerian leader.
2. He was a leader in the Western Region of Nigeria.
3. He helped many children to go to primary school free.
4. He built schools and helped farmers and workers.
5. He loved learning and reading.

Sir Ahmadu Bello:
1. Ahmadu Bello was a great Nigerian leader.
2. He was a leader in the Northern Region of Nigeria.
3. He helped to build schools in the North.
4. He encouraged children, including girls, to go to school.
5. He worked for unity in Nigeria. He was called the Sardauna of Sokoto.

Importance:
1. Past leaders helped children to learn.
2. Past leaders helped Nigeria to grow.
3. We remember them with respect.'),
(6, 'Heroes and contributions', '["6", "Heroes and contributions", "Herbert Macaulay; Funmilayo Ransome-Kuti; Queen Amina; Mary Slessor", "Name heroes; say one good thing each did", "Story time; hero picture match", "Hero picture cards"]', '- **Week 6 — Heroes and contributions:** Subtopics: Herbert Macaulay; Funmilayo Ransome-Kuti; Queen Amina; Mary Slessor. Objectives: Name heroes; say one good thing each did. Activities: Story time; hero picture match. Resources: Hero picture cards.', 'TOPIC: Heroes of Nigeria and Their Contributions

Meaning: A hero is a brave person who did great and good things for other people. A contribution is a good thing a person did to help others.

Examples of Heroes:
1. Herbert Macaulay
2. Funmilayo Ransome-Kuti
3. Queen Amina
4. Mary Slessor

Herbert Macaulay:
1. Herbert Macaulay lived long ago in Lagos.
2. He spoke bravely for Nigerians.
3. He helped Nigerians to have a voice in how they were ruled.
4. People call him a father of Nigerian nationalism. Nationalism means loving and standing for your country.

Funmilayo Ransome-Kuti:
1. Funmilayo Ransome-Kuti was a brave Nigerian woman.
2. She was a teacher.
3. She stood up for women and girls.
4. She helped women to be heard and respected.
5. She encouraged girls to go to school.

Queen Amina:
1. Queen Amina lived very long ago.
2. She was a queen of Zazzau, in the land we now call Zaria.
3. She was brave and strong.
4. She protected her people and her land.
5. She built strong walls to keep her city safe.

Mary Slessor:
1. Mary Slessor came from Scotland to live in Calabar, in Nigeria.
2. She was kind to children and families.
3. She helped to stop the killing of twin babies.
4. She taught people and helped the sick.
5. People in Calabar loved her and called her a mother.

Importance:
1. Heroes teach us to be brave.
2. Heroes teach us to help others.
3. Heroes teach us to love Nigeria.'),
(7, 'Historical sites in my community', '["7", "Historical sites in my community", "Meaning of historical site; examples; care of sites", "Say what a historical site is; name examples; say how to care for them", "Picture walk/talk about known places; draw a site", "Pictures of local/Osun State sites (examples), drawing paper"]', '- **Week 7 — Historical sites in my community:** Subtopics: Meaning of historical site; examples; care of sites. Objectives: Say what a historical site is; name examples; say how to care for them. Activities: Picture walk/talk about known places; draw a site. Resources: Pictures of local/Osun State sites (examples), drawing paper.', 'TOPIC: Historical Sites in My Community

Meaning: A historical site is an old and special place that tells us about the past. A community is the place where we live, with our families and neighbours.

Examples of Historical Sites:
1. An old palace of a king or chief
2. An old market square
3. An old school building
4. An old mosque or old church
5. A special river, hill or grove
6. A statue or monument

Examples Near Us (examples only):
1. Osun-Osogbo Sacred Grove in Osogbo, Osun State — a special forest by the Osun River.
2. Erin-Ijesa Waterfall, also called Olumirin Waterfall, in Osun State.
3. Old places in Ile-Ife, Osun State — Ile-Ife is a very old Yoruba town.
4. Old palaces, markets and places of worship in towns like Ejigbo.

Note: These are examples. Every community has its own special old places.

Importance of Historical Sites:
1. They teach us about people who lived long ago.
2. They help us remember our story.
3. Visitors come to see them and learn.

Care of Historical Sites:
1. Do not dirty historical sites.
2. Do not break or write on old buildings and statues.
3. Do not take things away from historical sites.
4. Walk gently and listen when we visit.'),
(8, 'Historical events in my community', '["8", "Historical events in my community", "Meaning of historical event; examples; special days", "Say what a historical event is; name examples", "Talk about special days; sequence picture cards", "Picture cards of special days"]', '- **Week 8 — Historical events in my community:** Subtopics: Meaning of historical event; examples; special days. Objectives: Say what a historical event is; name examples. Activities: Talk about special days; sequence picture cards. Resources: Picture cards of special days.', 'TOPIC: Historical Events in My Community

Meaning: A historical event is an important thing that happened in the past. We remember historical events so that we do not forget our story.

Examples of Historical Events:
1. Nigeria became independent on 1 October 1960.
2. The founding of a town — when a town first began.
3. The building of the first school in a community.
4. The building of a palace, mosque or church.
5. A special festival that began long ago.

Special Days We Remember (examples):
1. Independence Day — 1 October. We celebrate Nigeria''s freedom.
2. Children''s Day — 27 May. We celebrate children.
3. Democracy Day — 12 June. We celebrate choosing our leaders by voting.
4. Town festivals, Eid celebrations and Christmas celebrations in our community.

Note: These are examples. Every community also remembers its own special days.

Importance:
1. Historical events teach us about the past.
2. They help us feel proud of our community and Nigeria.
3. They bring people together to celebrate and remember.'),
(9, 'Why we respect our heritage', '["9", "Why we respect our heritage", "Meaning of heritage; ways to respect it; importance", "Say what heritage is; name ways to respect it", "Show-and-tell of cultural items/pictures; song/dance picture talk", "Pictures of dress, food, music, language"]', '- **Week 9 — Why we respect our heritage:** Subtopics: Meaning of heritage; ways to respect it; importance. Objectives: Say what heritage is; name ways to respect it. Activities: Show-and-tell of cultural items/pictures; song/dance picture talk. Resources: Pictures of dress, food, music, language.', 'TOPIC: Respecting Our Heritage

Meaning: Heritage is the good things we receive from people who lived before us. Our language, dress, food, music, stories and special places are part of our heritage.

Examples of Our Heritage:
1. Our languages, like Yoruba, Hausa, Igbo and many others
2. Our dress, like agbada, buba, iro, isiagu and babban riga
3. Our food, like amala and ewedu, jollof rice, tuwo and ofe onugbu
4. Our music and dance, like talking drum music
5. Our stories, proverbs and greetings
6. Our historical sites and special places

Ways to Respect Our Heritage:
1. Speak our language with pride.
2. Greet elders respectfully.
3. Wear our cultural dress proudly.
4. Listen to stories from grandparents and elders.
5. Keep historical sites clean and safe.
6. Do not laugh at another person''s language, dress or food.

Importance:
1. Heritage tells us who we are.
2. Heritage keeps the memory of our grandparents alive.
3. Respecting heritage helps us respect one another.
4. Nigeria is beautiful because we have many cultures living together.'),
(10, 'Revision', '["10", "Revision", "Weeks 1–9", "Show what they remember", "Games circuit with term cards", "All term picture cards"]', '- **Week 10 — Revision:** Subtopics: Weeks 1–9. Objectives: Show what they remember. Activities: Games circuit with term cards. Resources: All term picture cards.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision means learning again what we have learned before, so that we remember it well.

Things We Learned This Term:
1. The coat of arms is a national symbol. It has an eagle, a black shield, a white Y for the Niger and Benue rivers, two white horses, a green and white wreath, and Costus spectabilis flowers.
2. Our motto is “Unity and Faith, Peace and Progress.”
3. Our national anthem is “Nigeria, We Hail Thee”. It begins: “Nigeria, we hail thee, our own dear native land.”
4. The national pledge begins: “I pledge to Nigeria my country.”
5. Our money is the naira and kobo. 100 kobo makes 1 naira.
6. Nnamdi Azikiwe was the first President of Nigeria. Tafawa Balewa was the first Prime Minister.
7. Obafemi Awolowo helped children in the West to go to school free. Ahmadu Bello helped to build schools in the North.
8. Herbert Macaulay, Funmilayo Ransome-Kuti, Queen Amina and Mary Slessor are heroes who helped others.
9. A historical site is an old, special place. A historical event is an important thing that happened in the past.
10. Heritage is the good things we receive from people before us. We respect our heritage and one another.

Respect Rules to Remember:
1. Stand still during the anthem and pledge.
2. Do not tear naira notes.
3. Keep historical sites clean.
4. Greet elders respectfully.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'nigerian-history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'nigerian-history', 'Nigerian History', 'nigerian-history', 7, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["1. Anthem: Nigeria returned to “Nigeria, We Hail Thee” in 2024. Verify first-verse wording against the school''s approved anthem chart.\n2. Currency: confirm current naira notes/coins in circulation before printing Week 8.\n3. Local examples (community, rulers, festivals, occupations) should be localised to Ejigbo/Osun State by the school where marked."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'My community: past and present', '["1", "My community: past and present", "Community then and now; things that changed; things that stayed", "Say how the community was in the past and how it is now", "Past/present picture sorting; talk about old and new things", "Old/new community pictures"]', '- **Week 1 — My community: past and present:** Subtopics: Community then and now; things that changed; things that stayed. Objectives: Say how the community was in the past and how it is now. Activities: Past/present picture sorting; talk about old and new things. Resources: Old/new community pictures.', 'TOPIC: Our Community in the Past and Now

Meaning: A community is a place where people live together, like our town or village. The past is the time before now. The present is now, today.

Our Community in the Past:
1. Houses were often built with mud, wood and thatch (dry grass) roofs.
2. People fetched water from streams and wells.
3. People walked long distances or rode bicycles and horses.
4. Messages were sent by messengers and talking drums.
5. Lamps and firewood gave light at night.

Our Community Now (Present):
1. Many houses are built with blocks, cement and zinc or tiled roofs.
2. Many homes get water from taps and boreholes.
3. People travel by cars, buses, motorcycles and aeroplanes.
4. People send messages quickly by phone.
5. Electricity gives light in many homes and schools.

Things That Have Stayed the Same:
1. People still farm, trade and go to school.
2. Families still live together and care for children.
3. People still greet and respect elders.
4. Markets still bring people together to buy and sell.

Importance of Knowing Past and Present:
1. We learn how our community grew and changed.
2. We thank those who built good things before us.
3. We take care of good things so they last for children after us.'),
(2, 'Sources of history', '["2", "Sources of history", "Stories, photographs, objects, elders", "Name sources we learn history from and say what each tells us", "Show-and-tell old object/photo; elder story listening", "Old photographs, old objects"]', '- **Week 2 — Sources of history:** Subtopics: Stories, photographs, objects, elders. Objectives: Name sources we learn history from and say what each tells us. Activities: Show-and-tell old object/photo; elder story listening. Resources: Old photographs, old objects.', 'TOPIC: Where We Learn History From

Meaning: History is the story of what happened in the past. A source of history is anything that tells us about the past.

Sources of History:
1. Stories — old people tell stories about long ago.
2. Photographs — old pictures show how people, houses and clothes looked.
3. Objects — old tools, pots, clothes and coins from the past.
4. Elders — grandparents and old people who remember the past.
5. Books — history books written about the past.
6. Buildings and places — old palaces, walls, shrines, churches and mosques that are still standing.

What Each Source Tells Us:
1. A photograph of an old market shows what people sold and wore.
2. An old farming tool shows how people farmed long ago.
3. An elder''s story tells us about festivals and rulers of the past.
4. An old coin shows the money people used long ago.

Examples:
1. Grandmother tells how she fetched water as a child.
2. An old photograph shows our school when it was new.
3. A clay pot in a museum was used by people long ago.

Care for Sources of History:
1. Keep old photographs and objects safe. Do not tear or break them.
2. Listen respectfully when elders tell stories.
3. Do not write on or damage old buildings and places.'),
(3, 'Peoples of our community and Nigeria', '["3", "Peoples of our community and Nigeria", "Many peoples; languages; living together in peace", "Name some peoples of Nigeria and their languages; say we live together as one country", "Map/picture talk; greetings in different languages", "Nigeria map, peoples picture cards"]', '- **Week 3 — Peoples of our community and Nigeria:** Subtopics: Many peoples; languages; living together in peace. Objectives: Name some peoples of Nigeria and their languages; say we live together as one country. Activities: Map/picture talk; greetings in different languages. Resources: Nigeria map, peoples picture cards.', 'TOPIC: The Peoples of Nigeria

Meaning: Nigeria is our country. Many different peoples (ethnic groups) live in Nigeria. Each people has its own language and culture. Culture is a people''s way of life: language, dress, food, music and festivals.

Some Peoples of Nigeria:
1. Yoruba — many live in the South-West, including Osun State. They speak Yoruba.
2. Hausa — many live in the North. They speak Hausa.
3. Igbo — many live in the South-East. They speak Igbo.
4. Fulani — many live in the North and keep cattle. They speak Fulfulde.
5. Ijaw — many live in the South-South, near rivers and the sea.
6. Tiv — many live in the North-Central.
7. Kanuri — many live in the North-East.
8. Efik and Ibibio — many live in the South-South.

Note: There are many more peoples in Nigeria than these examples. All of them are Nigerians.

Living Together as One Country:
1. We are all Nigerians, whatever people we come from.
2. We speak different languages, and English helps us talk together.
3. We respect other peoples'' dress, food, language and festivals.
4. We do not fight or mock people because they are different.

Examples of Greetings:
1. Yoruba: “Ẹ kú àárọ̀” — good morning.
2. Hausa: “Ina kwana” — good morning.
3. Igbo: “Ụtụtụ ọma” — good morning.

Importance of Knowing the Peoples of Nigeria:
1. We understand and respect one another.
2. We are proud of Nigeria''s many cultures.
3. Unity — staying together as one — makes Nigeria strong.'),
(4, 'Early settlements and traditional rulers', '["4", "Early settlements and traditional rulers", "Early settlements; traditional rulers and their work", "Say what a settlement is; name traditional rulers and their duties simply", "Story of an early settlement; ruler picture matching", "Settlement/ruler pictures"]', '- **Week 4 — Early settlements and traditional rulers:** Subtopics: Early settlements; traditional rulers and their work. Objectives: Say what a settlement is; name traditional rulers and their duties simply. Activities: Story of an early settlement; ruler picture matching. Resources: Settlement/ruler pictures.', 'TOPIC: Early Settlements and Traditional Rulers

Meaning: A settlement is a place where people come to live and build homes. Early settlements were the first towns and villages people built long ago. A traditional ruler is a king or chief who leads a community by custom.

Why People Settled in a Place:
1. Near water — a river or stream for drinking and farming.
2. On good land for farming.
3. In a safe place, protected from enemies.
4. Near trade routes where people bought and sold goods.

Examples of Early Settlements and Kingdoms:
1. Ile-Ife — an ancient Yoruba city, known as a cradle of Yoruba culture.
2. Oyo — a powerful Yoruba kingdom long ago.
3. Benin Kingdom — famous for its bronze artworks.
4. Kano — an old trading city in the North.
5. Sokoto — founded long ago and led by a Sultan.

Traditional Rulers:
1. Oba — a Yoruba king, for example the Ooni of Ife and the Alaafin of Oyo.
2. Emir — a ruler in many northern communities, for example the Emir of Kano.
3. Sultan — for example the Sultan of Sokoto.
4. Obi — a ruler in some Igbo communities.
5. Chiefs and baales help the ruler lead smaller towns and villages.

Work of Traditional Rulers:
1. They keep peace in the community.
2. They settle quarrels between people.
3. They protect the culture and festivals of the people.
4. They advise government leaders about the community.

Respect for Traditional Rulers:
1. Greet them respectfully.
2. Listen when they speak to the community.
3. Obey good community rules.'),
(5, 'Occupations then and now', '["5", "Occupations then and now", "Old occupations; new occupations; tools then and now", "Compare occupations and tools of the past and today", "Then/now matching game; tool picture talk", "Occupation and tool pictures"]', '- **Week 5 — Occupations then and now:** Subtopics: Old occupations; new occupations; tools then and now. Objectives: Compare occupations and tools of the past and today. Activities: Then/now matching game; tool picture talk. Resources: Occupation and tool pictures.', 'TOPIC: Occupations in the Past and Today

Meaning: An occupation is the work a person does to earn a living. Some occupations are old. Some are new. Tools for work have also changed.

Occupations in the Past:
1. Farming with hoes and cutlasses.
2. Hunting.
3. Fishing with nets and canoes.
4. Blacksmithing — making tools from iron.
5. Weaving cloth on looms.
6. Pottery — making clay pots.
7. Trading in markets and carrying goods on the head or by donkey.

Occupations Today:
1. Farming, some with tractors and machines.
2. Teaching, nursing, doctoring and engineering.
3. Driving cars, buses and aeroplanes.
4. Banking and office work with computers.
5. Building with blocks, cement and machines.
6. Selling in shops, supermarkets and by phone/online.

Tools Then and Now:
1. Then: hoe and cutlass. Now: hoe, cutlass, tractor and machines.
2. Then: clay pot for water. Now: bucket, tank and tap.
3. Then: messenger and talking drum. Now: phone and internet.
4. Then: lamp and firewood. Now: electricity and gas cooker.
5. Then: walking and horses. Now: bicycles, motorcycles, cars and aeroplanes.

Importance of Occupations:
1. Work gives families food, clothes and homes.
2. Every honest occupation is important.
3. We respect all workers.'),
(6, 'Festivals and cultural heritage', '["6", "Festivals and cultural heritage", "Festivals in our community; heritage; respecting heritage", "Name festivals; say what heritage means and how to respect it", "Festival picture talk; dress/food show-and-tell", "Festival/dress/food pictures"]', '- **Week 6 — Festivals and cultural heritage:** Subtopics: Festivals in our community; heritage; respecting heritage. Objectives: Name festivals; say what heritage means and how to respect it. Activities: Festival picture talk; dress/food show-and-tell. Resources: Festival/dress/food pictures.', 'TOPIC: Festivals and Cultural Heritage in Our Community

Meaning: A festival is a special celebration day. Heritage is the good things passed down to us from people before us: language, dress, food, music, dance, stories and festivals.

Examples of Festivals:
1. Eid-el-Fitr and Eid-el-Kabir — Muslim festivals.
2. Christmas and Easter — Christian festivals.
3. New Yam Festival — celebrated by Igbo people and others to thank God for yam harvest.
4. Durbar — a colourful horse-riding festival in many northern cities.
5. Osun-Osogbo Festival — celebrated in Osogbo, Osun State.
6. Eyo Festival — celebrated in Lagos with white costumes.

Note: Our school and community may celebrate some of these and other local festivals. We respect festivals of other people too.

Our Cultural Heritage:
1. Language — for example Yoruba language and proverbs.
2. Dress — agbada, buba and iro, isiagu, babban riga, gele and caps.
3. Food — amala and ewedu, jollof rice, tuwo, ofe nsala and many others.
4. Music and dance — drums like dundun (talking drum), bata, and traditional dances.
5. Stories, proverbs and greetings of respect.

Respecting Our Heritage:
1. Learn our language and speak it well.
2. Wear our cultural dress with pride on cultural days.
3. Keep festival places clean. Do not litter.
4. Do not mock other peoples'' heritage.

Importance of Festivals and Heritage:
1. They bring people together in joy and unity.
2. They teach children about their culture.
3. They help us remember people who lived before us.'),
(7, 'National symbols in depth: flag and coat of arms', '["7", "National symbols in depth: flag and coat of arms", "Flag colours and meaning; parts of coat of arms; motto", "Say what flag colours and coat-of-arms parts stand for; say the motto", "Point-and-say; colour the flag and coat of arms", "Flag, coat-of-arms chart, crayons"]', '- **Week 7 — National symbols in depth: flag and coat of arms:** Subtopics: Flag colours and meaning; parts of coat of arms; motto. Objectives: Say what flag colours and coat-of-arms parts stand for; say the motto. Activities: Point-and-say; colour the flag and coat of arms. Resources: Flag, coat-of-arms chart, crayons.', 'TOPIC: The Nigerian Flag and Coat of Arms

Meaning: A national symbol is a special sign that stands for our country, Nigeria. The flag and the coat of arms are national symbols.

The Nigerian Flag:
1. The flag has three vertical bands: green, white, green.
2. Green stands for our forests, farms and natural wealth.
3. White stands for peace and unity.
4. The flag was designed by Michael Taiwo Akinkunmi and first flown on 1 October 1960, Independence Day.

Parts of the Coat of Arms:
1. The eagle at the top stands for strength.
2. The black shield in the middle stands for our fertile soil.
3. The white Y shape on the shield stands for the River Niger and River Benue meeting at Lokoja.
4. The two white horses stand for dignity — being proud and worthy of respect.
5. The green and white wreath under the eagle uses our flag colours.
6. The yellow Costus spectabilis flowers at the bottom are our national flower and stand for Nigeria''s beauty.

Our National Motto:
1. The words under the coat of arms are: “Unity and Faith, Peace and Progress.”
2. Unity — staying together as one.
3. Faith — believing and trusting.
4. Peace — living without fighting.
5. Progress — moving forward and getting better.

Care for National Symbols:
1. Do not tear, dirty or sit on the flag.
2. Stand respectfully when the flag is raised and the anthem is sung.
3. Be proud of Nigeria.'),
(8, 'National anthem, pledge and currency', '["8", "National anthem, pledge and currency", "Anthem first verse; pledge; naira notes and coins", "Sing first verse; say the pledge; name naira notes and coins", "Singing; pledge recitation; play-money sorting", "Anthem/pledge chart, play money"]', '- **Week 8 — National anthem, pledge and currency:** Subtopics: Anthem first verse; pledge; naira notes and coins. Objectives: Sing first verse; say the pledge; name naira notes and coins. Activities: Singing; pledge recitation; play-money sorting. Resources: Anthem/pledge chart, play money.', 'TOPIC: The National Anthem, National Pledge and Nigerian Currency

Meaning: The national anthem is Nigeria''s special song. The national pledge is a promise we make to Nigeria. Currency is the money of a country.

The National Anthem — First Verse:
1. Nigeria, we hail thee,
2. Our own dear native land,
3. Though tribes and tongues may differ,
4. In brotherhood we stand,
5. Nigerians all, are proud to serve
6. Our sovereign Motherland.

Meaning of Some Words:
1. Hail — greet with respect.
2. Native land — the country we come from.
3. Tribes and tongues — peoples and languages.
4. Brotherhood — living together like brothers and sisters.
5. Sovereign — free and ruling ourselves.

The National Pledge:
1. “I pledge to Nigeria my country,
2. To be faithful, loyal and honest,
3. To serve Nigeria with all my strength,
4. To defend her unity,
5. And uphold her honour and glory.
6. So help me God.”

Nigerian Currency:
1. Nigeria''s money is the naira. The sign for naira is ₦.
2. 100 kobo makes ₦1.
3. Naira notes include ₦5, ₦10, ₦20, ₦50, ₦100, ₦200, ₦500 and ₦1,000.
4. Coins include 50 kobo, ₦1 and ₦2. Coins are now rarely used.

Care of Money:
1. Keep money safe in a purse, pocket or bank.
2. Do not tear, write on or throw away naira notes.
3. Spend wisely. Save some money.

Respect During Anthem and Pledge:
1. Stand still and straight.
2. Sing and say the words clearly.
3. Do not talk, laugh or play.'),
(9, 'Heroes and heroines', '["9", "Heroes and heroines", "Heroes/heroines and their contributions", "Name heroes and heroines and say one contribution of each", "Story time; hero picture matching", "Hero/heroine picture cards"]', '- **Week 9 — Heroes and heroines:** Subtopics: Heroes/heroines and their contributions. Objectives: Name heroes and heroines and say one contribution of each. Activities: Story time; hero picture matching. Resources: Hero/heroine picture cards.', 'TOPIC: Nigerian Heroes and Heroines and Their Contributions

Meaning: A hero is a man who did great, brave or good things for Nigeria. A heroine is a woman who did great, brave or good things for Nigeria. A contribution is the good thing a person gave or did for others.

Heroes and Their Contributions:
1. Herbert Macaulay — an early leader who fought for Nigerians'' rights; called the father of Nigerian nationalism.
2. Dr Nnamdi Azikiwe — led the fight for independence; first President of Nigeria.
3. Chief Obafemi Awolowo — leader in the West; introduced free primary education in the Western Region.
4. Sir Ahmadu Bello — leader in the North; worked for education and unity in Northern Nigeria.
5. Sir Abubakar Tafawa Balewa — first Prime Minister of Nigeria.

Heroines and Their Contributions:
1. Queen Amina of Zazzau — a brave queen long ago who protected and expanded her kingdom.
2. Funmilayo Ransome-Kuti — fought for women''s rights and education.
3. Margaret Ekpo — fought for women''s rights and helped women take part in politics.
4. Mary Slessor — a Scottish missionary who helped stop the killing of twins in parts of the South-South and cared for children.

Note: These are examples. Nigeria has many more heroes and heroines.

Lessons from Heroes and Heroines:
1. Love Nigeria and serve others.
2. Be brave and speak for what is right.
3. Value education.
4. Work for unity and peace.

Importance of Heroes and Heroines:
1. They helped Nigeria become free and grow.
2. Their lives teach us good values.
3. We honour them by being good citizens.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Weeks 1–9 applied", "Show what they remember", "Games circuit with term cards", "All term cards and charts"]', '- **Week 10 — Revision and challenge:** Subtopics: Weeks 1–9 applied. Objectives: Show what they remember. Activities: Games circuit with term cards. Resources: All term cards and charts.', 'TOPIC: Revision — Weeks 1–9 Applied

Meaning: Revision is going over what we learned so we remember it well.

Community, Sources and Peoples:
1. Say two ways our community changed from past to present.
2. Name sources of history: stories, photographs, objects, elders, books.
3. Name peoples of Nigeria and greet in Yoruba, Hausa and Igbo.

Settlements, Rulers and Occupations:
1. Say why people settled near water and good land.
2. Name traditional rulers: Oba, Emir, Sultan, Obi.
3. Compare one occupation and its tools then and now.

Festivals and Heritage:
1. Name festivals celebrated in Nigeria.
2. Say what heritage means and how we respect it.

National Symbols, Anthem, Pledge and Currency:
1. Say what green and white on the flag stand for.
2. Name parts of the coat of arms and say the motto.
3. Sing the anthem first verse and say the pledge.
4. Name naira notes and say 100 kobo = ₦1.

Heroes and Heroines:
1. Name heroes and heroines.
2. Say one contribution of each person named.

Challenge Points:
1. Sort pictures into past and present.
2. Match each hero or heroine to a contribution.
3. Point to each part of the coat of arms and say what it stands for.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'nigerian-history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'nigerian-history', 'Nigerian History', 'nigerian-history', 7, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["> ⚠️ **FLAG — VERIFY BEFORE PRINTING:** Nigeria returned to the national anthem \"Nigeria, We Hail Thee\" in 2024 — verify first-verse wording against the school''s approved anthem chart (Week 8). Localise Ejigbo traditional ruler, festival and heritage examples with the school; do not print a named local ruler/festival without school confirmation."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Our town and state: Ejigbo and Osun State, past and present', '["1", "Our town and state: Ejigbo and Osun State, past and present", "Ejigbo town; Osun State; past and present", "Say where Ejigbo and Osun State are; say how life has changed", "Map talk; past/present picture sorting", "Nigeria/Osun map, old/new pictures"]', '- **Week 1 — Our town and state: Ejigbo and Osun State, past and present:** Subtopics: Ejigbo town; Osun State; past and present. Objectives: Say where Ejigbo and Osun State are; say how life has changed. Activities: Map talk; past/present picture sorting. Resources: Nigeria/Osun map, old/new pictures.', 'TOPIC: Ejigbo and Osun State, Past and Present

Meaning: History tells us about people and places in the past. Our school is in Ejigbo town, in Osun State, in Nigeria.

Facts About Our Town and State:
1. Ejigbo is a town in Osun State. It is also a local government area.
2. Osun State was created in 1991 from part of the old Oyo State.
3. Osogbo is the capital city of Osun State.
4. Osun State is in the south-west of Nigeria.
5. Many people in Ejigbo are Yoruba and speak the Yoruba language.
6. Farming and trading are common work in and around Ejigbo.

Past and Present:
1. In the past, people travelled mostly on foot, by bicycle and by horse. Today, people use motorcycles, cars and buses.
2. In the past, messages travelled by messengers and letters. Today, people use phones.
3. In the past, houses were built with mud and thatch in many places. Today, many houses use blocks and zinc roofs.
4. Schools, hospitals, roads and electricity have grown over time.

Importance of Knowing Our Town and State:
1. It helps us know where we come from.
2. It helps us respect our community and its leaders.
3. It helps us care for our town and state.

Care:
1. Keep our town clean.
2. Respect elders and community property.
3. Learn the history of Ejigbo from elders and teachers.'),
(2, 'Sources of history compared', '["2", "Sources of history compared", "Oral, written and object sources", "Name sources of history and say what each tells us", "Show-and-tell old object/photo; elder story listening", "Old photographs, old objects, books"]', '- **Week 2 — Sources of history compared:** Subtopics: Oral, written and object sources. Objectives: Name sources of history and say what each tells us. Activities: Show-and-tell old object/photo; elder story listening. Resources: Old photographs, old objects, books.', 'TOPIC: Oral, Written and Object Sources of History

Meaning: Sources of history are places we learn about the past from. There are oral sources, written sources and object sources.

Oral Sources:
1. Stories told by elders and grandparents.
2. Songs, proverbs and praise poetry.
3. Oral sources pass history from one generation to another by word of mouth.

Written Sources:
1. Books and newspapers.
2. Letters and government records.
3. Written sources can be kept and read many years later.

Object Sources:
1. Old photographs.
2. Old tools, pots, clothes and coins.
3. Old buildings and monuments.
4. Objects show us how people lived, worked and dressed.

Comparing Sources:
1. Oral sources are told; written sources are read; object sources are seen and touched carefully.
2. Good historians compare sources to know the true story.
3. One source alone may not tell the whole story.

Care:
1. Listen respectfully when elders tell history.
2. Handle old photographs and objects gently, with the teacher. Watch out for sharp or rusty edges.
3. Keep books and records safe.'),
(3, 'Peoples and languages of Nigeria''s regions', '["3", "Peoples and languages of Nigeria''s regions", "Major and other peoples; languages; unity", "Name peoples and languages in different regions; say we are one country", "Map/picture talk; greetings in different languages", "Nigeria map, peoples picture cards"]', '- **Week 3 — Peoples and languages of Nigeria''s regions:** Subtopics: Major and other peoples; languages; unity. Objectives: Name peoples and languages in different regions; say we are one country. Activities: Map/picture talk; greetings in different languages. Resources: Nigeria map, peoples picture cards.', 'TOPIC: Peoples and Languages of Nigeria

Meaning: Nigeria is made up of many peoples with different languages and cultures. We are different peoples, but we are one country.

Examples of Peoples and Languages:
1. Yoruba people, mainly in the south-west, speak Yoruba.
2. Igbo people, mainly in the south-east, speak Igbo.
3. Hausa people, mainly in the north, speak Hausa.
4. Fulani people, found in many northern parts, speak Fulfulde.
5. Efik and Ibibio peoples in the south-south speak Efik and Ibibio languages.
6. Tiv, Idoma and other peoples in the middle belt speak their own languages.
7. There are many other peoples and languages in Nigeria.

Unity in Diversity:
1. Diversity means many differences — languages, dress, food and festivals.
2. Unity means we live together as one Nigeria.
3. We respect every people''s language and culture.
4. English is used in school and government so we can understand one another.

Examples:
1. A Yoruba child in Ejigbo, an Igbo child in Enugu and a Hausa child in Kano are all Nigerians.
2. We greet one another in different languages and learn from one another.

Care:
1. Do not mock another person''s language or culture.
2. Be friendly to people from every part of Nigeria.'),
(4, 'Early kingdoms: Ile-Ife, Oyo and Benin', '["4", "Early kingdoms: Ile-Ife, Oyo and Benin", "Early kingdoms; rulers; art and trade (simple)", "Name three early kingdoms and one thing about each", "Story time; kingdom picture matching", "Kingdom/ruler picture cards, map"]', '- **Week 4 — Early kingdoms: Ile-Ife, Oyo and Benin:** Subtopics: Early kingdoms; rulers; art and trade (simple). Objectives: Name three early kingdoms and one thing about each. Activities: Story time; kingdom picture matching. Resources: Kingdom/ruler picture cards, map.', 'TOPIC: Early Kingdoms in Nigeria

Meaning: A kingdom is a land ruled by a king. Long ago, before Nigeria became one country, there were kingdoms in different parts of our land.

Ile-Ife:
1. Ile-Ife is an ancient Yoruba city in present-day Osun State.
2. Yoruba tradition regards Ile-Ife as a very important early home of the Yoruba people.
3. Ile-Ife is famous for beautiful bronze and terracotta artworks made long ago.
4. The traditional ruler of Ile-Ife is called the Ooni.

Oyo Kingdom:
1. The Oyo Kingdom was a powerful Yoruba kingdom.
2. Its ruler was called the Alaafin.
3. Oyo was known for strong horsemen, trade and good government.
4. Old Oyo was an important city of the kingdom.

Benin Kingdom:
1. The Benin Kingdom was in present-day Edo State.
2. Its ruler is called the Oba of Benin.
3. Benin is famous for bronze artworks and ivory carvings.
4. Benin traded with other peoples, including Europeans who came by sea.

Importance:
1. Early kingdoms show that our people had government, art and trade long ago.
2. Their artworks and stories are part of our heritage.

Care:
1. Respect traditional rulers and cultural heritage.
2. Do not destroy old artworks, buildings or monuments.'),
(5, 'Traditional rulers then and now', '["5", "Traditional rulers then and now", "Roles of traditional rulers past and present", "Say duties of traditional rulers then and now", "Ruler picture matching; duty sorting", "Ruler picture cards"]', '- **Week 5 — Traditional rulers then and now:** Subtopics: Roles of traditional rulers past and present. Objectives: Say duties of traditional rulers then and now. Activities: Ruler picture matching; duty sorting. Resources: Ruler picture cards.', 'TOPIC: Traditional Rulers — Past and Present

Meaning: Traditional rulers are kings and chiefs who lead communities according to custom and tradition. Examples of titles include Oba, Alaafin, Ooni, Emir, Obi and Igwe, in different parts of Nigeria.

Duties of Traditional Rulers in the Past:
1. They ruled their kingdoms and towns.
2. They settled quarrels and judged cases.
3. They protected their people.
4. They led festivals and cultural ceremonies.
5. They received visitors and traders.

Duties of Traditional Rulers Today:
1. They preserve culture, customs and festivals.
2. They settle community quarrels peacefully.
3. They advise government on community matters.
4. They encourage development, like schools, roads and clean water.
5. They promote peace among their people.

Examples:
1. The Ooni of Ife, the Alaafin of Oyo and the Oba of Benin are well-known traditional rulers.
2. Ejigbo has its own traditional ruler and chiefs.

Respect for Traditional Rulers:
1. Greet traditional rulers respectfully.
2. Obey good community rules.
3. Respect palaces and cultural places.'),
(6, 'Work and technology then and now', '["6", "Work and technology then and now", "Occupations and tools past and present", "Compare work and tools of the past and today", "Then/now matching game", "Occupation and tool pictures"]', '- **Week 6 — Work and technology then and now:** Subtopics: Occupations and tools past and present. Objectives: Compare work and tools of the past and today. Activities: Then/now matching game. Resources: Occupation and tool pictures.', 'TOPIC: Occupations and Technology — Past and Present

Meaning: Occupation is the work a person does. Technology is the tools and machines people use to work and live. Work and tools have changed over time.

Work in the Past:
1. Farming with hoes and cutlasses.
2. Hunting and fishing.
3. Blacksmithing, weaving, pottery and carving.
4. Trading in local markets, carrying goods on the head or by donkey and horse.

Work Today:
1. Farming with tractors and modern tools, as well as hoes.
2. Teaching, nursing, banking, engineering and computer work.
3. Driving, phone repairs, tailoring with sewing machines.
4. Trading in shops and markets, and online trading by adults.

Technology Then and Now:
1. Messages: messengers and letters then; phones and internet now.
2. Transport: foot, horse and canoe then; cars, buses, trains and aeroplanes now.
3. Light: firewood, oil lamps and lanterns then; electricity and solar lamps now.
4. Money: cowries and barter (exchange of goods) long ago; naira notes, coins and bank transfers now.

Importance:
1. New technology makes work faster and easier.
2. Old skills like weaving, carving and pottery are still valuable heritage.

Care:
1. Respect every honest occupation.
2. Use technology safely and wisely.'),
(7, 'Festivals and heritage sites in Nigeria', '["7", "Festivals and heritage sites in Nigeria", "Festivals; heritage sites; respecting heritage", "Name festivals and heritage sites; say how to respect them", "Festival/site picture talk", "Festival and heritage-site pictures"]', '- **Week 7 — Festivals and heritage sites in Nigeria:** Subtopics: Festivals; heritage sites; respecting heritage. Objectives: Name festivals and heritage sites; say how to respect them. Activities: Festival/site picture talk. Resources: Festival and heritage-site pictures.', 'TOPIC: Festivals and Heritage Sites

Meaning: A festival is a special celebration. Heritage is what we inherit from people before us — stories, artworks, buildings, festivals and places. A heritage site is an important old place we protect.

Examples of Festivals:
1. Osun-Osogbo Festival in Osun State.
2. Durbar festival in northern cities, with horsemen in colourful dress.
3. New Yam Festival among Igbo people, thanking God for the yam harvest.
4. Eyo festival in Lagos.
5. Local town festivals in Ejigbo and nearby communities.

Examples of Heritage Sites:
1. Osun-Osogbo Sacred Grove in Osogbo, Osun State.
2. Ile-Ife, the ancient Yoruba city.
3. Old Oyo National Park area, where Old Oyo once stood.
4. Benin City walls and artworks.
5. Sukur cultural landscape in Adamawa State.

Importance:
1. Festivals bring people together in joy and unity.
2. Heritage sites teach us about our past.
3. Visitors from other places come to see our heritage.

Care:
1. Respect festivals and the people celebrating them. We learn about festivals of all faiths and traditions with respect; families decide on participation.
2. Do not damage heritage sites, artworks or old buildings.
3. Keep heritage places clean.'),
(8, 'Independence and national symbols applied', '["8", "Independence and national symbols applied", "Independence 1960; flag, coat of arms, anthem, pledge", "Say when Nigeria became independent; explain symbols simply", "Singing; pledge recitation; symbol point-and-say", "Flag, coat-of-arms and anthem/pledge charts"]', '- **Week 8 — Independence and national symbols applied:** Subtopics: Independence 1960; flag, coat of arms, anthem, pledge. Objectives: Say when Nigeria became independent; explain symbols simply. Activities: Singing; pledge recitation; symbol point-and-say. Resources: Flag, coat-of-arms and anthem/pledge charts.', 'TOPIC: Nigeria''s Independence and National Symbols

Meaning: Independence means a country rules itself. Nigeria became independent from Britain on 1 October 1960. National symbols are signs that represent our country.

Facts About Independence:
1. Nigeria became independent on 1 October 1960.
2. Dr Nnamdi Azikiwe became the first Nigerian Governor-General in November 1960, and later the first President when Nigeria became a republic in 1963.
3. Sir Abubakar Tafawa Balewa was the first Prime Minister.
4. Independence Day is celebrated every year on 1 October.

National Symbols:
1. National flag — green, white, green. Green stands for land and agriculture. White stands for peace and unity.
2. Coat of arms — the eagle stands for strength; the white horses stand for dignity; the shield and rivers represent Nigeria and its great rivers, the Niger and Benue. The motto is "Unity and Faith, Peace and Progress."
3. National anthem — "Nigeria, We Hail Thee."
4. National pledge — our promise to be faithful, loyal and honest to Nigeria.
5. Currency — naira notes and coins (100 kobo make one naira).

Respect for National Symbols:
1. Stand respectfully when the anthem is sung.
2. Handle the flag with care. Do not let it touch the ground.
3. Say the pledge with understanding and pride.'),
(9, 'Heroes and heroines of Nigeria in depth', '["9", "Heroes and heroines of Nigeria in depth", "Heroes/heroines and contributions", "Name heroes and heroines and say contributions of each", "Story time; hero picture matching", "Hero/heroine picture cards"]', '- **Week 9 — Heroes and heroines of Nigeria in depth:** Subtopics: Heroes/heroines and contributions. Objectives: Name heroes and heroines and say contributions of each. Activities: Story time; hero picture matching. Resources: Hero/heroine picture cards.', 'TOPIC: Heroes and Heroines and Their Contributions

Meaning: Heroes and heroines are men and women who did great things for Nigeria. We remember and honour them.

Examples of Heroes:
1. Herbert Macaulay — an early leader who spoke against colonial rule and helped start Nigerian political parties.
2. Dr Nnamdi Azikiwe — led the struggle for independence; first President of Nigeria.
3. Chief Obafemi Awolowo — leader in the Western Region; introduced free primary education in the region.
4. Sir Ahmadu Bello — leader in the Northern Region; worked for education and unity.
5. Sir Abubakar Tafawa Balewa — first Prime Minister of Nigeria.

Examples of Heroines:
1. Funmilayo Ransome-Kuti — fought for women''s rights and education.
2. Margaret Ekpo — a political leader who worked for women and her community.
3. Queen Amina of Zazzau — a brave queen and warrior leader in the north long ago.
4. Moremi Ajasoro — a brave Yoruba heroine remembered in Ile-Ife tradition.

Importance:
1. Heroes and heroines teach us courage, honesty and service.
2. Their work helped build Nigeria.
3. We honour them by being good citizens.

Care:
1. Learn the stories of our heroes and heroines.
2. Respect monuments and places named after them.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Weeks 1–9 applied", "Show what they remember", "Games circuit with term cards", "All term cards and charts"]', '- **Week 10 — Revision and challenge:** Subtopics: Weeks 1–9 applied. Objectives: Show what they remember. Activities: Games circuit with term cards. Resources: All term cards and charts.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision helps us remember and use what we learnt this term.

Things to Remember:
1. Ejigbo is in Osun State; Osogbo is the capital; Osun State was created in 1991.
2. Sources of history are oral, written and object sources.
3. Nigeria has many peoples and languages, but we are one country.
4. Early kingdoms include Ile-Ife, Oyo and Benin.
5. Traditional rulers preserve culture, settle quarrels and promote peace and development.
6. Work and technology have changed from the past to today.
7. Festivals and heritage sites are part of our heritage; we must respect and protect them.
8. Nigeria became independent on 1 October 1960; flag, coat of arms, anthem, pledge and currency are national symbols.
9. Heroes and heroines served Nigeria with courage and honesty.

Care:
1. Respect our community, culture and country.
2. Keep learning history from elders, teachers and books.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'nigerian-history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'nigerian-history', 'Nigerian History', 'nigerian-history', 7, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Peoples and regions of Nigeria', '["1", "Peoples and regions of Nigeria", "Name major peoples and where they live; respect diversity", "Map work: peoples and regions", "Nigeria map, picture cards"]', '- **Week 1 — Peoples and regions of Nigeria:** Nigeria''s many peoples, major groups and regions, languages, unity in diversity. Activities: Map work: peoples and regions. Resources: Nigeria map, picture cards.', 'TOPIC: Peoples and regions of Nigeria

Meaning: Nigeria is a country of many peoples and languages living together. History helps us know how our peoples lived and how Nigeria came to be.

Major peoples and areas:
1. Hausa-Fulani: mainly in the north (e.g. Kano, Sokoto, Kaduna).
2. Yoruba: mainly in the south-west (e.g. Lagos, Ibadan, Ejigbo).
3. Igbo: mainly in the south-east (e.g. Enugu, Onitsha, Owerri).
4. Other peoples include Ijaw, Tiv, Kanuri, Efik, Ibibio, Nupe, Edo and many more.

Languages and culture:
1. Nigeria has over 250 ethnic groups and many languages.
2. English is the official language; Hausa, Yoruba and Igbo are widely spoken.
3. Dress, food, festivals and greetings differ; we respect all cultures.

Unity:
1. Our motto teaches unity and faith, peace and progress.
2. We are one country; no group is better than another.'),
(2, 'Early kingdoms and empires', '["2", "Early kingdoms and empires", "Name early kingdoms and one achievement of each", "Kingdom matching cards; map pointing", "Map, picture cards"]', '- **Week 2 — Early kingdoms and empires:** Ife, Benin, Oyo, Hausa city-states, Kanem-Bornu, Nri; art, trade and government. Activities: Kingdom matching cards; map pointing. Resources: Map, picture cards.', 'TOPIC: Early kingdoms and empires

Meaning: Long before Nigeria existed as one country, powerful kingdoms and empires ruled different areas.

Southern kingdoms:
1. Ile-Ife: ancient Yoruba city, famous for bronze and terracotta art; Oduduwa is honoured as ancestor.
2. Benin Kingdom: famous for bronze plaques and ivory carvings; strong kings (Oba) and organised city.
3. Oyo Empire: Yoruba empire with powerful cavalry (horsemen) and Alaafin as king.
4. Nri Kingdom: Igbo kingdom known for peace, religion and bronze works (Igbo-Ukwu).

Northern states:
1. Hausa city-states: Kano, Katsina, Zaria and others; trade, farming and learning; Queen Amina of Zaria was a famous ruler.
2. Kanem-Bornu Empire: around Lake Chad; trade across the Sahara and Islamic learning.

Lesson:
1. Our ancestors built great cities, art and trade long ago.
2. We protect historical objects and places as heritage.'),
(3, 'Trade and contact with the outside world', '["3", "Trade and contact with the outside world", "Explain trans-Saharan and coastal trade simply", "Trade-goods sorting; route map tracing", "Map, goods picture cards"]', '- **Week 3 — Trade and contact with the outside world:** Trans-Saharan trade, coastal trade with Europeans, goods exchanged, effects including slave trade sorrow. Activities: Trade-goods sorting; route map tracing. Resources: Map, goods picture cards.', 'TOPIC: Trade and contact with the outside world

Meaning: Trade is buying and selling. For centuries, our peoples traded with North Africa across the Sahara and later with Europeans at the coast.

Trans-Saharan trade:
1. Caravans of camels crossed the Sahara desert.
2. Goods from our land: gold, kola nuts, leather, cloth.
3. Goods brought in: salt, books, beads, horses.
4. Cities like Kano and Katsina grew rich from trade and learning.

Coastal trade:
1. European ships came to the coast from the 1400s onwards.
2. They traded cloth, guns and metal goods for palm oil, ivory and other goods.
3. Sadly, many Africans were captured and sold as slaves across the ocean; families suffered greatly.
4. Slave trade was later abolished; we remember victims with respect and reject slavery and human trafficking today.'),
(4, 'Colonial rule and resistance', '["4", "Colonial rule and resistance", "Explain colonial rule simply; name resistance examples", "Timeline ordering; story discussion", "Timeline chart, pictures"]', '- **Week 4 — Colonial rule and resistance:** British colonial rule, amalgamation 1914, effects, resistance by Nigerians. Activities: Timeline ordering; story discussion. Resources: Timeline chart, pictures.', 'TOPIC: Colonial rule and resistance

Meaning: Colonial rule is when a foreign country controls another land and its people. Britain ruled Nigeria as a colony for many years.

How it happened:
1. British traders and officials gradually took control of coastal and inland areas.
2. In 1914, Lord Lugard joined Northern and Southern protectorates into one Nigeria (amalgamation).
3. British governors ruled; Nigerians had little say in government at first.

Effects:
1. Railways, roads, schools and hospitals were built, often to serve British trade.
2. Taxes and forced labour caused hardship; our resources benefited Britain more.
3. Western education and English language spread.

Resistance:
1. Nigerians resisted through protests, newspapers, unions and political parties.
2. Women protested unfair taxes, e.g. Aba Women''s Riot of 1929.
3. Nationalists demanded self-government and independence.'),
(5, 'Independence and nationalists', '["5", "Independence and nationalists", "Name nationalists and independence date", "Hero matching; independence timeline", "Picture cards, timeline"]', '- **Week 5 — Independence and nationalists:** Nationalists (Azikiwe, Awolowo, Ahmadu Bello, Balewa, etc.), independence 1 Oct 1960, first leaders. Activities: Hero matching; independence timeline. Resources: Picture cards, timeline.', 'TOPIC: Independence and nationalists

Meaning: Independence means a country ruling itself. Nigeria became independent from Britain on 1 October 1960.

Nationalists:
1. Dr Nnamdi Azikiwe: journalist and politician; first President of Nigeria.
2. Chief Obafemi Awolowo: leader in Western Region; promoted free education.
3. Sir Ahmadu Bello: Premier of Northern Region; promoted education and unity.
4. Sir Abubakar Tafawa Balewa: first Prime Minister of Nigeria.
5. Mrs Funmilayo Ransome-Kuti and Mrs Margaret Ekpo fought for women''s rights and independence.

Independence Day:
1. 1 October 1960: Nigerian flag (green-white-green) was raised.
2. Green stands for land/agriculture; white stands for peace and unity.
3. We celebrate Independence Day every 1 October.'),
(6, 'Nigeria after independence: leaders and challenges', '["6", "Nigeria after independence: leaders and challenges", "Outline major periods simply and respectfully", "Timeline work; discussion of unity", "Timeline chart"]', '- **Week 6 — Nigeria after independence: leaders and challenges:** Republic 1963, civil war sorrow and reconciliation, military/civilian rule awareness, return to democracy 1999. Activities: Timeline work; discussion of unity. Resources: Timeline chart.', 'TOPIC: Nigeria after independence: leaders and challenges

Meaning: After independence, Nigeria faced joys and challenges. Knowing our history helps us build peace.

Key periods (simple):
1. 1963: Nigeria became a republic; Dr Azikiwe became first President.
2. 1967–1970: Civil War caused great suffering; it ended with ''no victor, no vanquished'' and reconciliation.
3. For many years soldiers ruled (military government) at different times.
4. 1999: Nigeria returned to democratic civilian rule and has remained democratic since.

Lessons:
1. War destroys lives and property; dialogue and justice keep peace.
2. Leaders should serve all Nigerians fairly.
3. Citizens help democracy by obeying laws and voting peacefully when adults.'),
(7, 'States, capitals and the Federal Capital Territory', '["7", "States, capitals and the Federal Capital Territory", "Name states/capitals of own zone; locate Abuja FCT", "Map labelling game", "Nigeria states map"]', '- **Week 7 — States, capitals and the Federal Capital Territory:** 36 states and FCT, capitals, own state (Osun) and neighbouring states, Abuja. Activities: Map labelling game. Resources: Nigeria states map.', 'TOPIC: States, capitals and the Federal Capital Territory

Meaning: Nigeria is a federation of 36 states and the Federal Capital Territory (FCT). Each state has a capital city and a governor.

Facts:
1. Capital of Nigeria: Abuja, in the FCT, near the centre of the country.
2. Lagos was the former capital and remains a major commercial city.
3. Our school is in Ejigbo, Osun State; Osun State capital is Osogbo.
4. Neighbouring states include Oyo (Ibadan), Ondo (Akure), Ekiti (Ado-Ekiti) and Kwara (Ilorin).

Examples of states and capitals:
1. Kano — Kano; Kaduna — Kaduna; Enugu — Enugu; Rivers — Port Harcourt.
2. Borno — Maiduguri; Plateau — Jos; Cross River — Calabar; Niger — Minna.
3. Learn states by zones on the map, a few at a time.'),
(8, 'Cultural heritage and historic sites', '["8", "Cultural heritage and historic sites", "Name heritage sites/festivals; say how to protect them", "Heritage picture matching", "Picture cards"]', '- **Week 8 — Cultural heritage and historic sites:** Historic sites (Osun-Osogbo Grove, Sukur, Benin/Ife art), festivals, protecting heritage. Activities: Heritage picture matching. Resources: Picture cards.', 'TOPIC: Cultural heritage and historic sites

Meaning: Heritage is what we inherit from the past: buildings, objects, festivals, stories and skills. We must protect it for children coming after us.

Examples:
1. Osun-Osogbo Sacred Grove (Osun State): forest, shrines and art; UNESCO World Heritage site.
2. Sukur Cultural Landscape (Adamawa State): terraced hills and palace; UNESCO site.
3. Ancient city walls of Benin and Kano; Ile-Ife bronze heads; Igbo-Ukwu bronzes.
4. Festivals: Osun-Osogbo Festival, Argungu Fishing Festival, Durbar, New Yam Festival, Eyo Festival.

Protecting heritage:
1. Do not destroy or steal historical objects; report finds to authorities.
2. Keep heritage sites clean; obey guide rules during visits.
3. Learn traditional crafts, songs and stories from elders.'),
(9, 'National symbols, values and unity', '["9", "National symbols, values and unity", "Explain flag, coat of arms, anthem, pledge; show unity", "Symbol labelling; anthem/pledge recitation", "Flag, coat of arms chart"]', '- **Week 9 — National symbols, values and unity:** National symbols revised in depth, national values, respecting others. Activities: Symbol labelling; anthem/pledge recitation. Resources: Flag, coat of arms chart.', 'TOPIC: National symbols, values and unity

Meaning: National symbols represent Nigeria and remind us of our duties as citizens.

Symbols:
1. Flag: green-white-green; green for agriculture/land, white for peace/unity.
2. Coat of arms: black shield for fertile soil, white Y for Rivers Niger and Benue meeting, horses for dignity, eagle for strength, motto: Unity and Faith, Peace and Progress.
3. National anthem and pledge: we sing/recite them respectfully standing still.
4. Currency: naira notes and coins carry pictures of heroes and important places.

Values for unity:
1. Respect people of other tribes, languages and religions.
2. Be honest, hardworking and patriotic; protect public property.
3. Say no to tribalism, cheating and violence.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term learning", "Games circuit; map challenge", "All term cards/maps"]', '- **Week 10 — Revision and challenge:** Revision of Weeks 1–9. No new topic. Activities: Games circuit; map challenge. Resources: All term cards/maps.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember peoples, kingdoms, trade, colonial rule, independence, states, heritage and symbols.

What we learned:
1. Peoples/regions and early kingdoms.
2. Trade, colonial rule and resistance.
3. Independence, nationalists and Nigeria after independence.
4. States/FCT, heritage, symbols and unity.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'nigerian-history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'nigerian-history', 'Nigerian History', 'nigerian-history', 7, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Sources of history: oral tradition, artefacts and written records', '["1", "Sources of history: oral tradition, artefacts and written records", "Identify and use sources of history; distinguish fact from opinion", "Examining artefact pictures; interviewing elders (prepared questions)", "Artefact/source picture cards, timeline"]', '- **Week 1 — Sources of history: oral tradition, artefacts and written records:** History is the study of the past. Historians learn about the past from sources — things left behind or told by people who were there. Coverage: Types of sources; Using sources carefully. Activities: Examining artefact pictures; interviewing elders (prepared questions). Resources: Artefact/source picture cards, timeline.', 'TOPIC: Sources of history: oral tradition, artefacts and written records

Meaning: History is the study of the past. Historians learn about the past from sources — things left behind or told by people who were there.

Types of sources:
1. Oral tradition: stories, proverbs, praise songs and accounts passed by word of mouth.
2. Artefacts: objects made/used by people, e.g. pots, tools, beads, buildings and artworks.
3. Written records: books, letters, newspapers, inscriptions and official documents.
4. Archaeology is digging and studying remains of past settlements, e.g. Nok terracottas.

Using sources carefully:
1. Primary sources come from the time itself; secondary sources are made later about the time.
2. Ask: who made this, when, and why? Sources can be biased or mistaken.
3. Compare sources; agreement between independent sources makes a claim stronger.
4. Timelines place events in order using years and centuries (100 years).'),
(2, 'Early cultures and kingdoms: Nok, Ile-Ife and Benin', '["2", "Early cultures and kingdoms: Nok, Ile-Ife and Benin", "Describe Nok, Ile-Ife and Benin achievements", "Map work; artwork picture study", "Nigeria map, Nok/Ife/Benin art pictures"]', '- **Week 2 — Early cultures and kingdoms: Nok, Ile-Ife and Benin:** Long before Nigeria existed, peoples in this land built cultures and kingdoms with skilled art, farming, iron-working and trade. Coverage: Nok and Ile-Ife; Benin Kingdom. Activities: Map work; artwork picture study. Resources: Nigeria map, Nok/Ife/Benin art pictures.', 'TOPIC: Early cultures and kingdoms: Nok, Ile-Ife and Benin

Meaning: Long before Nigeria existed, peoples in this land built cultures and kingdoms with skilled art, farming, iron-working and trade.

Nok and Ile-Ife:
1. Nok culture (about 1500 BCE–500 CE, central Nigeria) made terracotta heads and worked iron early.
2. Ile-Ife, the Yoruba holy city, produced famous naturalistic bronze and terracotta heads (about 1100–1500 CE).
3. Oduduwa is remembered in Yoruba tradition as founder/ancestor of Ile-Ife kingship.
4. Ife art shows skilled metal-casting (lost-wax method) and organised city life.

Benin Kingdom:
1. Benin (Edo) kingdom grew powerful under obas such as Ewuare the Great (15th century).
2. Benin bronzes/ivories decorated the oba''s palace and recorded court history.
3. Benin traded with Portuguese and other Europeans from the late 15th century.
4. In 1897 British forces invaded Benin and looted artworks; many are now being returned to Nigeria.'),
(3, 'Northern states: Hausa city-states and Kanem-Bornu', '["3", "Northern states: Hausa city-states and Kanem-Bornu", "Describe Hausa city-states, Kanem-Bornu and trans-Saharan trade", "Map work; trade-goods sorting", "Nigeria/Africa map, trade picture cards"]', '- **Week 3 — Northern states: Hausa city-states and Kanem-Bornu:** In the north, city-states and empires grew rich through farming, crafts and trade across the Sahara desert. Coverage: Hausa city-states; Kanem-Bornu and trans-Saharan trade. Activities: Map work; trade-goods sorting. Resources: Nigeria/Africa map, trade picture cards.', 'TOPIC: Northern states: Hausa city-states and Kanem-Bornu

Meaning: In the north, city-states and empires grew rich through farming, crafts and trade across the Sahara desert.

Hausa city-states:
1. Hausa states such as Kano, Katsina, Zazzau (Zaria), Gobir and Daura were walled cities with kings (sarki).
2. Queen Amina of Zazzau is remembered as a strong 16th-century ruler and builder of walls.
3. Kano was famous for dye pits, leather, cloth and trade; Islam spread through trade and scholarship.
4. City-states sometimes fought and traded with one another; no single Hausa empire existed then.

Kanem-Bornu and trans-Saharan trade:
1. Kanem-Bornu empire (around Lake Chad) lasted many centuries under mais (rulers), including Mai Idris Alooma.
2. Caravans carried salt, gold, kola nuts, leather and cloth across the Sahara to North Africa.
3. Elsewhere in the trans-Saharan network, Timbuktu and other centres became famous for Islamic learning and books.
4. Trade brought wealth, new ideas and religion, but also rivalry and warfare.'),
(4, 'Southern states: Oyo, Nri and the Niger Delta peoples', '["4", "Southern states: Oyo, Nri and the Niger Delta peoples", "Describe Oyo Empire, Nri and Niger Delta city-states", "Map work; comparing forms of government", "Nigeria map, picture cards"]', '- **Week 4 — Southern states: Oyo, Nri and the Niger Delta peoples:** Southern peoples organised government in different ways: large empires, priest-kingdoms and trading city-states. Coverage: Oyo and Nri; Niger Delta peoples. Activities: Map work; comparing forms of government. Resources: Nigeria map, picture cards.', 'TOPIC: Southern states: Oyo, Nri and the Niger Delta peoples

Meaning: Southern peoples organised government in different ways: large empires, priest-kingdoms and trading city-states.

Oyo and Nri:
1. Oyo Empire (Yoruba) became powerful with cavalry, tribute towns and trade; its capital was Old Oyo (Katunga).
2. The alaafin ruled with checks from the Oyo Mesi council; abuse could lead to rejection of a king.
3. Nri kingdom (Igbo) was led by an eze Nri priest-king; influence spread by religion, ritual and trade, not mainly war.
4. Earlier, Igbo-Ukwu bronzes (about 9th–10th century) show early skilled metalwork in the south-east.

Niger Delta peoples:
1. Delta peoples (Ijaw, Itsekiri, Efik, Ibibio and others) lived by fishing, farming and river/sea trade.
2. City-states such as Bonny, Brass, Calabar and Warri traded salt, fish, palm produce and later with Europeans.
3. Canoes were the main transport in creeks and rivers.
4. Coastal trade brought wealth and foreign contact, and later the slave trade and colonisation.'),
(5, 'Trade and the transatlantic slave trade: causes and effects', '["5", "Trade and the transatlantic slave trade: causes and effects", "Explain the transatlantic slave trade and its effects on Africa", "Map of trade routes; sensitive discussion with sources", "Atlantic map, source extracts (age-appropriate)"]', '- **Week 5 — Trade and the transatlantic slave trade: causes and effects:** For over 300 years, millions of Africans were captured, sold and shipped across the Atlantic to work as enslaved people in the Americas. It was a great crime against humanity. Coverage: How it happened; Effects and abolition. Activities: Map of trade routes; sensitive discussion with sources. Resources: Atlantic map, source extracts (age-appropriate).', 'TOPIC: Trade and the transatlantic slave trade: causes and effects

Meaning: For over 300 years, millions of Africans were captured, sold and shipped across the Atlantic to work as enslaved people in the Americas. It was a great crime against humanity.

How it happened:
1. European traders exchanged goods such as guns, cloth and alcohol for captives at coastal ports.
2. Captives were marched to the coast, held in forts, and packed into slave ships in terrible conditions; many died on the journey (Middle Passage).
3. In the Americas enslaved Africans worked on plantations without pay or freedom; they resisted in many ways.
4. Some African rulers/traders took part for profit; wars and kidnapping increased to supply captives.

Effects and abolition:
1. Africa lost millions of young people; families and communities were broken, and development was harmed.
2. Britain abolished its slave trade in 1807 and slavery in its colonies in 1833; other countries followed at different times.
3. Freed Africans settled in Freetown (from 1792); later, Sierra Leonean returnees (''Saro'') settled in Lagos.
4. We remember this history with respect and reject slavery and human trafficking today.'),
(6, 'Colonial conquest and African resistance', '["6", "Colonial conquest and African resistance", "Explain colonisation and examples of resistance", "Map/timeline work; resistance figure profiles", "Nigeria map, timeline, picture cards"]', '- **Week 6 — Colonial conquest and African resistance:** Colonisation is when a foreign country takes control of another land and its people. Britain gradually conquered the area now called Nigeria in the late 19th and early 20th centuries. Coverage: Conquest and amalgamation; Resistance. Activities: Map/timeline work; resistance figure profiles. Resources: Nigeria map, timeline, picture cards.', 'TOPIC: Colonial conquest and African resistance

Meaning: Colonisation is when a foreign country takes control of another land and its people. Britain gradually conquered the area now called Nigeria in the late 19th and early 20th centuries.

Conquest and amalgamation:
1. British power grew through trade, treaties, wars and the Royal Niger Company.
2. Lagos was annexed in 1861; northern and southern protectorates were later created.
3. In 1914 Lord Lugard amalgamated Northern and Southern Nigeria into one colony.
4. Colonial rule took resources, imposed taxes and forced labour in places, and denied Nigerians self-government.

Resistance:
1. King Jaja of Opobo resisted British trade control and was exiled in 1887.
2. Nana Olomu of Itsekiri resisted and was defeated/exiled in the 1890s.
3. The Aba Women''s War (1929) protested taxation and warrant chiefs; many women were killed.
4. Resistance also included strikes, newspapers, petitions and refusal to cooperate.'),
(7, 'Nationalism: parties, leaders and women''s roles', '["7", "Nationalism: parties, leaders and women''s roles", "Explain nationalism and key leaders/parties/women", "Leader profile cards; party/region map work", "Leader picture cards, Nigeria map"]', '- **Week 7 — Nationalism: parties, leaders and women''s roles:** Nationalism is love of one''s country and the struggle for its freedom. Nigerian nationalists demanded self-government and independence from Britain. Coverage: Leaders and parties; Women in the struggle. Activities: Leader profile cards; party/region map work. Resources: Leader picture cards, Nigeria map.', 'TOPIC: Nationalism: parties, leaders and women''s roles

Meaning: Nationalism is love of one''s country and the struggle for its freedom. Nigerian nationalists demanded self-government and independence from Britain.

Leaders and parties:
1. Herbert Macaulay, called father of Nigerian nationalism, founded early political organisations and newspapers.
2. Nnamdi Azikiwe (NCNC), Obafemi Awolowo (Action Group) and Ahmadu Bello (NPC) led major parties in different regions.
3. Anthony Enahoro moved the motion for independence in 1953.
4. Trade unions, students, journalists and ex-servicemen also pressed for freedom.

Women in the struggle:
1. Funmilayo Ransome-Kuti led women''s organisations and campaigned for women''s rights and independence.
2. Margaret Ekpo organised women in the east and entered politics.
3. Women protested taxes, voted when allowed, raised funds and supported parties.
4. Independence was won by the efforts of many Nigerians, not one person or group.'),
(8, 'Independence, the republic and keeping Nigeria one', '["8", "Independence, the republic and keeping Nigeria one", "Explain independence, republic and lessons of the civil war", "Timeline work; unity discussion", "Timeline, flag/anthem chart"]', '- **Week 8 — Independence, the republic and keeping Nigeria one:** Nigeria became independent from Britain on 1 October 1960. Keeping the country united and peaceful is a duty of every generation. Coverage: Independence and republic; Lessons for unity. Activities: Timeline work; unity discussion. Resources: Timeline, flag/anthem chart.', 'TOPIC: Independence, the republic and keeping Nigeria one

Meaning: Nigeria became independent from Britain on 1 October 1960. Keeping the country united and peaceful is a duty of every generation.

Independence and republic:
1. 1 October 1960: independence (the Queen as Head of State, Abubakar Tafawa Balewa Prime Minister); Nnamdi Azikiwe became Governor-General in November 1960.
2. 1 October 1963: Nigeria became a republic; Azikiwe became first President.
3. Early challenges included regional rivalry, elections disputes and military coups in 1966.
4. The civil war (1967–1970) followed the attempted secession of Biafra; it caused great suffering and loss of life.

Lessons for unity:
1. General Yakubu Gowon''s government declared ''no victor, no vanquished'' after the war to promote reconciliation.
2. Nigeria''s motto in the coat of arms is Unity and Faith, Peace and Progress.
3. Respecting every ethnic/religious group and settling disputes peacefully keeps Nigeria one.
4. National Youth Service Corps (NYSC, from 1973) promotes unity among young graduates.'),
(9, 'Government since independence: constitutions, states and democracy', '["9", "Government since independence: constitutions, states and democracy", "Trace military/civilian rule, state creation and return to democracy", "Timeline work; states/capitals map quiz", "Nigeria states map, timeline"]', '- **Week 9 — Government since independence: constitutions, states and democracy:** Since independence Nigeria has had civilian and military governments. A constitution is the supreme law that sets how the country is governed. Coverage: Governments and constitutions; States and the FCT. Activities: Timeline work; states/capitals map quiz. Resources: Nigeria states map, timeline.', 'TOPIC: Government since independence: constitutions, states and democracy

Meaning: Since independence Nigeria has had civilian and military governments. A constitution is the supreme law that sets how the country is governed.

Governments and constitutions:
1. Military rulers governed for many years (1966–1979 and 1983–1999, plus the brief Interim National Government in 1993).
2. Civilian republics: First (1963–66), Second (1979–83), Third (aborted 1993), Fourth (from 1999 to date).
3. The 1999 Constitution (amended since) guides the Fourth Republic; elections choose presidents, governors and legislators.
4. Democracy needs free/fair elections, rule of law, free press and respect for rights.

States and the FCT:
1. Nigeria grew from 3 regions to 36 states plus the Federal Capital Territory (Abuja).
2. States were created to bring government closer to people and reduce domination fears.
3. Abuja became capital in 1991, replacing Lagos as federal capital (Lagos remains a major commercial city).
4. Every state has a governor and House of Assembly; local governments serve grassroots communities.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term learning", "Timeline challenge; map quiz games", "All term materials"]', '- **Week 10 — Revision and challenge:** Revision helps us remember and use what we learned in Nigerian History this term. Coverage: What we learned. Activities: Timeline challenge; map quiz games. Resources: All term materials.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember and use what we learned in Nigerian History this term.

What we learned:
1. Sources of history and early kingdoms/cultures of Nigeria.
2. Slave trade, colonisation, resistance and nationalism.
3. Independence, civil war lessons, constitutions, states and democracy.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'nigerian-history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'nigerian-history', 'Nigerian History', 'nigerian-history', 7, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '["[Vet dates.]", "[Vet claim wording.]", "[Vet details.]", "[Vet.]", "[Vet party details.]", "[Vet UNESCO status.]"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Studying history: sources, timelines and chronology', '["1", "Studying history: sources, timelines and chronology", "Distinguish primary/secondary sources; read timelines and centuries", "Timeline construction", "Timeline chart, artefacts/pictures"]', '- **Week 1 — Studying history: sources, timelines and chronology:** Oral/written/archaeological sources, BC/AD (BCE/CE), decades/centuries. Activities: Timeline construction. Resources: Timeline chart, artefacts/pictures.', 'TOPIC: Studying history: sources, timelines and chronology

Meaning: History is the study of past human events using evidence. Chronology is arranging events in time order.

Sources of history:
1. Primary sources come from the time: artefacts, photographs, letters, eyewitness accounts.
2. Secondary sources are made later: textbooks, documentaries, histories.
3. Oral tradition (stories, songs, proverbs) preserves memory; check it against other evidence.
4. Archaeology studies objects dug from the ground, such as Nok terracottas.

Time language:
1. A decade = 10 years; a century = 100 years; a millennium = 1,000 years.
2. The year 1960 is in the 20th century; 2026 is in the 21st century.
3. BC/BCE counts years before the birth of Jesus; AD/CE counts after. [Use school convention.]'),
(2, 'Early civilisations: Nok, Ife and Benin', '["2", "Early civilisations: Nok, Ife and Benin", "Describe achievements of Nok, Ife and Benin civilisations", "Picture study; map work", "Map, art pictures"]', '- **Week 2 — Early civilisations: Nok, Ife and Benin:** Nok terracotta, Ife bronzes/heads, Benin bronzes, Oba, guilds. Activities: Picture study; map work. Resources: Map, art pictures.', 'TOPIC: Early civilisations: Nok, Ife and Benin

Meaning: A civilisation is an advanced society with towns, government, art, trade and skills.

Nok and Ife:
1. Nok culture (about 1500 BC–AD 500) in central Nigeria made terracotta heads and worked iron.
2. Ife, sacred city of the Yoruba, produced famous naturalistic bronze and terracotta heads.
3. Ife is remembered in Yoruba tradition as a place of origin.

Benin:
1. The Benin Kingdom, ruled by the Oba, was powerful and well organised, with guilds of brass casters, ivory carvers and weavers.
2. Benin bronzes are world-famous artworks; many were looted in 1897 and campaigns seek their return.
3. Benin''s walls and moats were among the largest earthworks of their time.'),
(3, 'Great states: Hausa states, Kanem-Bornu and Oyo Empire', '["3", "Great states: Hausa states, Kanem-Bornu and Oyo Empire", "Compare government/trade of Hausa states, Kanem-Bornu and Oyo", "Map work; comparison table", "Map of Nigeria/West Africa"]', '- **Week 3 — Great states: Hausa states, Kanem-Bornu and Oyo Empire:** Hausa city-states, Kano/Katsina trade, Kanem-Bornu, Alaafin, Oyo cavalry/trade. Activities: Map work; comparison table. Resources: Map of Nigeria/West Africa.', 'TOPIC: Great states: Hausa states, Kanem-Bornu and Oyo Empire

Meaning: A state/empire is a large political unit under one ruler or government controlling many towns and peoples.

Hausa states and Kanem-Bornu:
1. Hausa city-states such as Kano, Katsina, Zazzau (Zaria) and Gobir traded across the Sahara in salt, gold, kola and leather.
2. Queen Amina of Zazzau is remembered as a great warrior ruler.
3. Kanem-Bornu, around Lake Chad, lasted many centuries and traded across the desert; Islam spread there early.

Oyo Empire:
1. Oyo, ruled by the Alaafin with the Oyo Mesi council, controlled a large Yoruba empire.
2. Its cavalry (horsemen) and trade routes brought wealth and power.
3. Checks on the Alaafin''s power show early ideas of accountable leadership.'),
(4, 'Trade, contact and the slave trade', '["4", "Trade, contact and the slave trade", "Explain trans-Saharan/coastal trade and the harm/abolition of the slave trade", "Map routes; discussion", "Trade-route map"]', '- **Week 4 — Trade, contact and the slave trade:** Trans-Saharan trade, Portuguese contact, trans-Atlantic slave trade, abolition, legitimate trade. Activities: Map routes; discussion. Resources: Trade-route map.', 'TOPIC: Trade, contact and the slave trade

Meaning: Trade is exchange of goods. The trans-Atlantic slave trade forcibly took millions of Africans to the Americas as enslaved labour.

Trade and contact:
1. Trans-Saharan caravans carried salt south and gold, ivory and kola north across the desert.
2. From the late 1400s, Portuguese and later other Europeans traded on the coast for pepper, ivory, palm produce — and enslaved people.

Slave trade and abolition:
1. Enslaved Africans were captured, marched to the coast, shipped in cruel conditions; many died.
2. The trade depopulated communities and caused wars and suffering; African and European actors both took part. [Teach factually.]
3. Britain abolished its slave trade in 1807; slavery was abolished in British colonies in 1834; ''legitimate trade'' in palm oil and other goods grew.'),
(5, 'Colonial rule and resistance', '["5", "Colonial rule and resistance", "Explain colonisation, amalgamation and Nigerian resistance", "Timeline; map work", "Map, timeline"]', '- **Week 5 — Colonial rule and resistance:** Scramble for Africa, Lagos 1861, protectorates, amalgamation 1914, indirect rule, resistance. Activities: Timeline; map work. Resources: Map, timeline.', 'TOPIC: Colonial rule and resistance

Meaning: Colonial rule is when a foreign country controls another land and its people for its own benefit.

How Nigeria was formed:
1. European powers divided Africa at the Berlin Conference (1884–85) without African consent.
2. Lagos became a British colony in 1861; Northern and Southern Protectorates followed.
3. In 1914 Lord Lugard amalgamated North and South into one Nigeria.
4. Indirect rule governed through traditional rulers, especially in the North.

Resistance:
1. Nigerians resisted by war, protest, newspapers, unions and women''s movements.
2. Examples: Benin resistance 1897, Aba Women''s War 1929, Egba women''s protests led by Funmilayo Ransome-Kuti.
3. Resistance showed Nigerians never accepted foreign rule quietly.'),
(6, 'Nationalism and independence', '["6", "Nationalism and independence", "Name nationalists and key steps to independence in 1960", "Biography cards; timeline", "Portraits/chart"]', '- **Week 6 — Nationalism and independence:** Nnamdi Azikiwe, Obafemi Awolowo, Ahmadu Bello, parties, elections, 1 Oct 1960, republic 1963. Activities: Biography cards; timeline. Resources: Portraits/chart.', 'TOPIC: Nationalism and independence

Meaning: Nationalism is love of one''s nation and the struggle for its freedom and unity. Independence is freedom from foreign rule.

Nationalists and parties:
1. Dr Nnamdi Azikiwe (NCNC), Chief Obafemi Awolowo (Action Group) and Sir Ahmadu Bello (NPC) led major parties.
2. Newspapers, trade unions and youth movements spread nationalist ideas.
3. Constitutions and elections in the 1950s increased Nigerian self-government.

Independence:
1. Nigeria became independent on 1 October 1960; Sir Abubakar Tafawa Balewa was first Prime Minister.
2. Dr Nnamdi Azikiwe became first President when Nigeria became a republic on 1 October 1963.
3. Independence Day reminds us of sacrifice, unity and responsibility.'),
(7, 'Nigeria after independence: civil war and reconciliation', '["7", "Nigeria after independence: civil war and reconciliation", "Explain causes/effects of the civil war and the value of reconciliation", "Timeline; discussion", "Timeline chart"]', '- **Week 7 — Nigeria after independence: civil war and reconciliation:** 1966 coups, Biafra secession, war 1967–70, ''No victor, no vanquished'', NYSC/unity efforts. Activities: Timeline; discussion. Resources: Timeline chart.', 'TOPIC: Nigeria after independence: civil war and reconciliation

Meaning: A civil war is a war between groups within the same country.

What happened (simplified):
1. Military coups in 1966 and ethnic/political tensions led the Eastern Region under Lt-Col Odumegwu Ojukwu to declare Biafra in 1967.
2. The Federal Government under Gen. Yakubu Gowon fought to keep Nigeria one; war lasted until January 1970.
3. Many people, including children, died from fighting, hunger and disease — war brings suffering to all sides.

Reconciliation:
1. ''No victor, no vanquished'' guided reintegration after the war.
2. The National Youth Service Corps (NYSC, 1973) and federal character aim to build unity.
3. Lesson: dialogue, justice and fairness prevent conflict; unity in diversity is strength.'),
(8, 'Governments and democracy since 1970', '["8", "Governments and democracy since 1970", "Outline military/civilian governments and return to democracy in 1999", "Timeline; constitution discussion", "Timeline, constitution extract"]', '- **Week 8 — Governments and democracy since 1970:** Military rule, Second Republic, June 12 1993, Fourth Republic 1999, constitution. Activities: Timeline; constitution discussion. Resources: Timeline, constitution extract.', 'TOPIC: Governments and democracy since 1970

Meaning: Democracy is government by the people through free elections, rule of law and protected rights.

Changing governments:
1. Nigeria has had both military and civilian governments since independence.
2. The Second Republic (1979–83) under President Shehu Shagari ended in a military coup.
3. The annulled June 12, 1993 election, believed won by Chief M.K.O. Abiola, is remembered as Democracy Day (now 12 June).

Fourth Republic:
1. Civilian democracy returned on 29 May 1999 with President Olusegun Obasanjo.
2. The 1999 Constitution is the supreme law; elections are held every four years.
3. Citizens protect democracy by voting peacefully and obeying laws.'),
(9, 'Nigeria in Africa and the world; preserving heritage', '["9", "Nigeria in Africa and the world; preserving heritage", "Explain ECOWAS/AU/UN roles and heritage preservation", "Map work; heritage project", "Maps, heritage pictures"]', '- **Week 9 — Nigeria in Africa and the world; preserving heritage:** ECOWAS, African Union, United Nations, peacekeeping, museums/heritage sites. Activities: Map work; heritage project. Resources: Maps, heritage pictures.', 'TOPIC: Nigeria in Africa and the world; preserving heritage

Meaning: Heritage is what we inherit from the past — buildings, art, language, customs and sites — worth preserving.

Nigeria among nations:
1. ECOWAS promotes West African trade, movement and peace; Nigeria is a founding member (1975).
2. The African Union (AU) unites African countries for peace and development.
3. Nigeria belongs to the United Nations (UN) and has contributed peacekeepers in Africa and beyond.

Preserving heritage:
1. Museums, archives and heritage sites such as Sukur and Osun-Osogbo Grove protect our past.
2. Do not destroy artefacts or historic buildings; report finds to authorities.
3. Learning history helps us avoid past mistakes and build unity — ready for JSS Nigerian History.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Apply timelines, maps and explanations from Weeks 1–9", "Timeline games; map quiz", "All term charts"]', '- **Week 10 — Revision and challenge:** Revision of Weeks 1–9. No new topic. Activities: Timeline games; map quiz. Resources: All term charts.', 'TOPIC: Revision and challenge

Meaning: Revision is going over learnt history until events, dates and lessons are firm.

Revision topics:
1. Sources, early civilisations and great states.
2. Trade, slave trade, colonial rule and resistance.
3. Independence, civil war, democracy and Nigeria in the world.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'nigerian-history' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Local games I', '["1", "Local games I", "Names of local games; how to play safely", "Name local games; join in a simple local game; play without pushing or hurting others", "Play a simple local game in a clear, safe space; name games from home", "Clear playground space, soft ball, chalk lines"]', '- **Week 1 — Local games I:** Subtopics: Names of local games; how to play safely. Objectives: Name local games; join in a simple local game; play without pushing or hurting others. Activities: Play a simple local game in a clear, safe space; name games from home. Resources: Clear playground space, soft ball, chalk lines.', 'TOPIC: Local Games

Meaning: Local games are games people in our community play. Children, mummies, daddies, grandmothers and grandfathers have played some of these games for a long time.

Examples of Local Games:
1. Suwe (hopscotch) — hopping in boxes drawn on the ground.
2. Ten-ten — a clapping and leg game played with a friend.
3. Boju-boju (hide-and-seek) — one child looks for the others who are hiding.
4. Ayo — a board game played with seeds in small holes.
5. Ludo — another game we play; a board game played with dice and counters.
6. Skipping with a rope.
7. Catching game — running and gently touching a friend to catch them.

Uses of Local Games:
1. Local games help our bodies to grow strong.
2. Local games help us to run, jump and balance.
3. Local games help us to make friends.
4. Local games help us to learn counting and thinking.
5. Local games make us happy.

Safety:
1. Play in a clear place with no stones, broken bottles or sharp things.
2. Do not push, hit or drag anybody.
3. Wear shoes that fit well. Tie your shoelaces.
4. Drink clean water when you are thirsty.
5. Rest when you are tired.
6. Tell an adult if you fall or get hurt.'),
(2, 'Local games II', '["2", "Local games II", "Rules of games; cooperation and fair play", "Say simple rules; take turns; cooperate with others; accept winning and losing calmly", "Play a turn-taking game; practise waiting, cheering and saying \"well done\"", "Soft ball, chalk lines, picture cards"]', '- **Week 2 — Local games II:** Subtopics: Rules of games; cooperation and fair play. Objectives: Say simple rules; take turns; cooperate with others; accept winning and losing calmly. Activities: Play a turn-taking game; practise waiting, cheering and saying "well done". Resources: Soft ball, chalk lines, picture cards.', 'TOPIC: Rules and Cooperation in Games

Meaning: A rule tells us how to play a game fairly and safely. Cooperation means working and playing together nicely with others.

Examples of Game Rules:
1. Wait for your turn.
2. Stay inside the lines of the game.
3. Touch gently. Do not push.
4. Stop when the teacher or adult says stop.
5. If you are out, sit and watch quietly until the game starts again.

Ways to Cooperate:
1. Share the ball, rope and other play things.
2. Let everybody have a turn.
3. Help a friend who falls. Ask, "Are you okay?"
4. Say "well done" to others.
5. Clap for the winner.
6. It is okay to feel sad if you lose, but do not fight or spoil the game. Say, "I will try again."

Importance of Rules and Cooperation:
1. Rules keep us safe.
2. Rules make the game fair for everybody.
3. Cooperation helps us to make and keep friends.
4. Playing together nicely makes the game fun.

Safety:
1. Do not argue or fight over a game.
2. Tell an adult if somebody is rough or unkind.
3. Keep hands and feet to yourself when you are waiting.'),
(3, 'Swimming and aquatic safety', '["3", "Swimming and aquatic safety", "Water places; dangers in water; safe rules near water", "Name places with water; say why water can be dangerous; state safe rules near water", "Safe/unsafe picture sorting; practise calling an adult for help", "Picture cards of river, pool, bucket, well"]', '- **Week 3 — Swimming and aquatic safety:** Subtopics: Water places; dangers in water; safe rules near water. Objectives: Name places with water; say why water can be dangerous; state safe rules near water. Activities: Safe/unsafe picture sorting; practise calling an adult for help. Resources: Picture cards of river, pool, bucket, well.', 'TOPIC: Swimming and Safety Near Water

Meaning: Swimming is moving in water with our arms and legs. Aquatic safety means staying safe in and near water.

Examples of Places With Water:
1. Swimming pool
2. River
3. Stream
4. Sea
5. Well
6. Bucket and basin of water at home
7. Flood water on the road after heavy rain

Importance of Swimming:
1. Swimming makes the body strong.
2. Swimming is good exercise.
3. Swimming can be fun when an adult is watching.

Safety:
1. Never swim alone.
2. Never go into water without an adult watching you.
3. Only swim where an adult says it is safe.
4. Do not run near a swimming pool. The floor can be slippery.
5. Do not push anybody into water.
6. Do not play near a well, river or stream.
7. Do not walk, wade or play in flood water or dirty gutter water.
8. Do not lean over a bucket or basin of water.
9. If somebody falls into water, shout for an adult at once. Do not jump in to save them.
10. Tell an adult if you see a small child near water.

Note: Small children must always have an adult close by near water. A bucket of water can be dangerous for a baby or small child.'),
(4, 'First aid I', '["4", "First aid I", "Meaning of first aid; the first aid box", "Say what first aid means; name things in a first aid box; know that adults give first aid", "Look at a first aid box with an adult; match items to pictures", "First aid box, plasters, cotton wool, bandage, picture cards"]', '- **Week 4 — First aid I:** Subtopics: Meaning of first aid; the first aid box. Objectives: Say what first aid means; name things in a first aid box; know that adults give first aid. Activities: Look at a first aid box with an adult; match items to pictures. Resources: First aid box, plasters, cotton wool, bandage, picture cards.', 'TOPIC: First Aid and the First Aid Box

Meaning: First aid is the first help we give to a person who is hurt or sick, before the person goes to the hospital or sees a doctor or nurse.

Examples of Things in a First Aid Box:
1. Plasters
2. Cotton wool
3. Bandage
4. Clean gauze
5. Scissors — for adults only
6. Gloves — for adults
7. A small torch

Uses of Things in a First Aid Box:
1. A plaster covers a small cut and keeps it clean.
2. Cotton wool helps an adult to clean around a small cut.
3. A bandage covers and protects a hurt place.
4. Clean gauze covers a cut.

Importance of First Aid:
1. First aid helps a hurt person quickly.
2. First aid can stop a small hurt from getting worse.
3. First aid helps the person to feel calm and cared for.

Safety:
1. A first aid box is for adults to use.
2. Children do not take medicine from a first aid box.
3. Children do not play with things in a first aid box.
4. Tell an adult at once when somebody is hurt or sick.
5. Keep the first aid box where adults can reach it quickly, away from small children.'),
(5, 'First aid II', '["5", "First aid II", "Simple care for small hurts; seeking adult help", "Tell an adult at once when hurt; say simple care for a small cut, a small burn and a fall", "Role-play telling an adult; practise washing hands and putting on a plaster on a doll", "Doll or teddy, clean water, soap, plasters, towel"]', '- **Week 5 — First aid II:** Subtopics: Simple care for small hurts; seeking adult help. Objectives: Tell an adult at once when hurt; say simple care for a small cut, a small burn and a fall. Activities: Role-play telling an adult; practise washing hands and putting on a plaster on a doll. Resources: Doll or teddy, clean water, soap, plasters, towel.', 'TOPIC: Simple Care for Small Hurts

Meaning: Simple care is the small, safe help we can give while we wait for an adult. The most important first aid for a child is to tell an adult at once.

Examples of Small Hurts:
1. A small cut on the finger
2. A graze on the knee after a fall
3. A small burn from hot water or a hot pot
4. A bump after falling down
5. A nosebleed

Simple Care:
1. Tell an adult at once. Shout for help if you cannot find an adult near you.
2. Stay calm. Sit down and rest.
3. Wash your hands with soap and clean water before touching a cut.
4. For a small cut or graze, an adult washes it gently with clean water.
5. An adult dries it gently and puts on a clean plaster.
6. For a small burn, an adult puts the burnt place under cool, clean running water. Do not put butter, oil, toothpaste, ash or ice on a burn.
7. For a nosebleed, sit down, lean a little forward, and pinch the soft part of the nose gently while an adult helps you. Do not tilt your head back.
8. If you fall and your head, arm or leg hurts badly, do not move about. Wait for an adult.

Safety:
1. Do not touch another person''s blood.
2. Do not put dirty things on a cut.
3. Do not take any medicine by yourself.
4. Go to the hospital with an adult if the hurt is big, bleeding does not stop, or the person feels very sick.
5. Never hide a hurt. Always tell an adult, even if it looks small.

Importance of Telling an Adult:
1. Adults know how to help safely.
2. Adults can take the person to the hospital quickly.
3. Quick help stops small hurts from getting worse.'),
(6, 'Safety at home', '["6", "Safety at home", "Dangers at home; safe rules at home", "Name dangers at home; state safe rules for fire, sharp things, medicine and electricity", "Safe/unsafe picture sorting at home corner", "Picture cards, home-corner objects"]', '- **Week 6 — Safety at home:** Subtopics: Dangers at home; safe rules at home. Objectives: Name dangers at home; state safe rules for fire, sharp things, medicine and electricity. Activities: Safe/unsafe picture sorting at home corner. Resources: Picture cards, home-corner objects.', 'TOPIC: Safety at Home

Meaning: Safety at home means keeping away from things at home that can hurt us, and using things at home in a safe way.

Examples of Dangers at Home:
1. Cooking fire, matches and lighters
2. Hot water, hot oil and hot pots
3. Knives and other sharp things
4. Medicine, bleach, kerosene and other chemicals
5. Electric sockets and wires
6. Broken bottles and broken glass
7. Wet, slippery floors
8. Stairs and high places

Safety Rules at Home:
1. Do not play with matches, lighters or fire.
2. Do not touch hot pots, hot water or hot oil.
3. Do not touch knives. Only adults use knives.
4. Do not drink or taste medicine, bleach or kerosene. They are not food or drink.
5. Do not touch sockets or electric wires. Do not put fingers or sticks in a socket.
6. Do not climb on chairs, tables or railings.
7. Walk, do not run, on wet floors.
8. Do not open the door to strangers. Call an adult.
9. Tell an adult if you see broken glass, a bad wire or spilled water on the floor.

Importance of Safety at Home:
1. Safety rules keep us from burns, cuts and poisoning.
2. Safety rules keep our brothers, sisters and friends safe too.
3. A safe home is a happy home.'),
(7, 'Road safety', '["7", "Road safety", "Safe places to walk and cross; looking and listening; holding an adult''s hand", "Say where to walk safely; stop, look and listen before crossing with an adult; never play on the road", "Practise stop-look-listen in the playground; walk in a line holding hands", "Chalk road and zebra crossing, picture cards"]', '- **Week 7 — Road safety:** Subtopics: Safe places to walk and cross; looking and listening; holding an adult''s hand. Objectives: Say where to walk safely; stop, look and listen before crossing with an adult; never play on the road. Activities: Practise stop-look-listen in the playground; walk in a line holding hands. Resources: Chalk road and zebra crossing, picture cards.', 'TOPIC: Road Safety

Meaning: Road safety means using the road in a safe way so that cars, motorcycles, keke and bicycles do not hurt us.

Examples of Road Users:
1. People walking
2. Cars and buses
3. Motorcycles
4. Keke
5. Bicycles
6. Trucks

Safety Rules on the Road:
1. Never play on the road.
2. Walk on the side of the road, away from moving vehicles, with an adult.
3. Hold an adult''s hand when you walk near the road.
4. Cross the road only with an adult.
5. Cross at a zebra crossing if there is one.
6. Stop at the side of the road before crossing.
7. Look left, look right, and look left again.
8. Listen for vehicles coming.
9. Cross only when the road is clear and the adult says go. Walk quickly, do not run.
10. Do not chase a ball or toy onto the road. Tell an adult.
11. Wear bright clothes so drivers can see you easily.

Importance of Road Safety:
1. Road safety keeps us from being hit by vehicles.
2. Road safety keeps other road users safe too.
3. Looking and listening helps us to cross safely.

Note: A vehicle cannot stop at once. Always wait for vehicles to pass.'),
(8, 'Body care and hygiene consolidation', '["8", "Body care and hygiene consolidation", "Washing hands and body; brushing teeth; clean clothes; toilet habits", "Show how to wash hands and brush teeth; say why we keep the body clean", "Hand-washing practice; tooth-brushing mime; clean/dirty sorting", "Soap, clean water, towel, toothbrush picture, picture cards"]', '- **Week 8 — Body care and hygiene consolidation:** Subtopics: Washing hands and body; brushing teeth; clean clothes; toilet habits. Objectives: Show how to wash hands and brush teeth; say why we keep the body clean. Activities: Hand-washing practice; tooth-brushing mime; clean/dirty sorting. Resources: Soap, clean water, towel, toothbrush picture, picture cards.', 'TOPIC: Caring for Our Body

Meaning: Hygiene means keeping our body clean. Body care means looking after our body every day so that we stay healthy and strong.

Examples of Body Care:
1. Washing hands with soap and clean water
2. Bathing every day
3. Brushing teeth in the morning and at night
4. Washing the face
5. Cutting nails short and clean — adults help us
6. Wearing clean clothes and clean underwear
7. Combing or brushing hair
8. Using the toilet properly and flushing or pouring water after use

When to Wash Our Hands:
1. Before eating
2. After using the toilet
3. After playing outside
4. After touching animals, soil or rubbish
5. After coughing or sneezing into our hands
6. When we come home from school

How to Wash Our Hands:
1. Wet hands with clean water.
2. Rub soap all over hands, between fingers and under nails.
3. Rub hands together well.
4. Rinse with clean water.
5. Dry with a clean towel.

Importance of Body Care:
1. Clean hands stop germs from making us sick.
2. Brushing teeth keeps teeth strong and stops tooth pain.
3. Bathing keeps the body fresh and stops bad smell and skin sickness.
4. Clean clothes help us to feel good and look neat.

Care:
1. Do not share toothbrushes.
2. Cover your mouth and nose with your elbow or a tissue when you cough or sneeze, then wash your hands.
3. Put used tissue in the bin.
4. Drink clean water and eat good food like yam, beans, egg, fruit and vegetables.
5. Sleep well at night.'),
(9, 'Movement-skills consolidation', '["9", "Movement-skills consolidation", "Walking, running, jumping, hopping, balancing, throwing and catching", "Move in different ways safely; balance, throw and catch a soft ball", "Movement circuit in a clear space", "Soft balls, chalk lines, low beam or line on the floor, beanbags"]', '- **Week 9 — Movement-skills consolidation:** Subtopics: Walking, running, jumping, hopping, balancing, throwing and catching. Objectives: Move in different ways safely; balance, throw and catch a soft ball. Activities: Movement circuit in a clear space. Resources: Soft balls, chalk lines, low beam or line on the floor, beanbags.', 'TOPIC: Moving Our Body

Meaning: Movement skills are the ways we move our body, like walking, running, jumping, hopping, balancing, throwing and catching.

Examples of Movement Skills:
1. Walking — moving with one foot after the other.
2. Running — moving fast with our feet.
3. Jumping — leaving the ground with two feet and landing on two feet.
4. Hopping — jumping on one foot.
5. Balancing — staying steady without falling, like walking on a line.
6. Throwing — sending a ball away with our hand.
7. Catching — holding a ball that comes to us.
8. Kicking — sending a ball away with our foot.
9. Skipping — jumping over a turning rope.

Uses of Movement Skills:
1. Movement skills help us to play games well.
2. Movement skills make our muscles and bones strong.
3. Movement skills help us to balance and not fall easily.
4. Movement skills help our heart and lungs to work well.

Safety:
1. Warm up first with gentle stretching and marching.
2. Play in a clear space. Look around before you run, jump or throw.
3. Land softly with bent knees when you jump.
4. Throw soft balls gently. Do not throw balls at faces.
5. Do not push others when running or jumping.
6. Wear shoes that fit well.
7. Drink clean water and rest when you are tired.
8. Tell an adult if any part of your body hurts.'),
(10, 'Revision and practical challenge', '["10", "Revision and practical challenge", "Games, safety, first aid, hygiene and movement from Weeks 1–9", "Show what they remember; complete simple practical challenges safely", "Games and safety circuit; hygiene and movement challenge stations", "All term picture cards, soft balls, soap, towel, plasters"]', '- **Week 10 — Revision and practical challenge:** Subtopics: Games, safety, first aid, hygiene and movement from Weeks 1–9. Objectives: Show what they remember; complete simple practical challenges safely. Activities: Games and safety circuit; hygiene and movement challenge stations. Resources: All term picture cards, soft balls, soap, towel, plasters.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision means learning again what we have learned before, so that we remember it well. A practical challenge is showing with our body and hands what we can do.

Things We Learned This Term:
1. Local games like suwe, ten-ten, boju-boju, ayo and ludo help us grow strong and make friends.
2. Game rules keep us safe and fair. We wait for our turn and cooperate with others.
3. Never swim alone. Never go into water without an adult watching.
4. First aid is the first help for a hurt or sick person. A first aid box has plasters, cotton wool and bandages for adults to use.
5. For a small cut, tell an adult, wash your hands, and let the adult clean the cut with clean water and cover it with a clean plaster.
6. For a small burn, an adult uses cool, clean running water. Do not put butter, oil or toothpaste on a burn.
7. At home, do not touch fire, hot pots, knives, medicine, bleach, sockets or wires.
8. On the road, never play on the road. Hold an adult''s hand, stop, look left, look right, look left again, and listen.
9. Wash hands with soap before eating and after the toilet. Brush teeth morning and night. Bath every day.
10. We can walk, run, jump, hop, balance, throw, catch, kick and skip safely.

Safety Rules to Remember:
1. Tell an adult at once when you or somebody else is hurt.
2. Never swim or play near water without an adult.
3. Do not play with fire, sharp things or medicine.
4. Never play or chase a ball on the road.
5. Warm up, play in a clear space, drink water and rest when tired.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Athletics: running with technique', '["1", "Athletics: running with technique", "Run with good arm/leg action; start and finish safely", "Short sprints in lanes; relay running", "Clear field/track space, chalk lanes, whistle"]', '- **Week 1 — Running:** warm-up; running technique (look ahead, swing arms, land lightly); start on signal, stay in lane, slow down after finish; relay with baton/object handover. Resources: clear space, chalk lanes, whistle.', 'TOPIC: Running

Meaning: Athletics is sports like running, jumping and throwing. Running is moving fast with our feet. Good technique means running in the right way, so we run well and do not fall.

How to Run Well:
1. Warm up first with gentle stretching and marching.
2. Look ahead, not down at your feet.
3. Swing your arms forward and back. Do not swing them across your body.
4. Lift your knees and land lightly on your feet.
5. Run in your own lane. Do not push or hold anybody.
6. Start only when you hear the signal, like a whistle or "Go!"
7. Run past the finish line, then slow down gently. Do not stop suddenly.

Relay Running:
1. In a relay, team members take turns to run.
2. Each runner carries a baton or an object and hands it to the next runner.
3. Wait for your turn and cheer for your team.

Safety:
1. Run in a clear place with no stones, holes or sharp things.
2. Wear shoes that fit well. Tie your shoelaces.
3. Drink clean water and rest when you are tired.
4. Tell an adult if any part of your body hurts.'),
(2, 'Athletics: jumping and throwing', '["2", "Athletics: jumping and throwing", "Jump for distance/height safely; throw a soft ball for distance", "Standing long jump; soft-ball throw", "Soft balls/beanbags, chalk lines, sandpit or mats"]', '- **Week 2 — Jumping and throwing:** two-foot take-off and soft landing with bent knees; standing long jump; overarm throw of soft ball/beanbag for distance; safety spacing. Resources: soft balls, beanbags, chalk lines, mats/sandpit.', 'TOPIC: Jumping and Throwing

Meaning: Jumping is leaving the ground with our feet and landing again. Throwing is sending a ball or object away with our hand.

How to Jump Well:
1. Warm up first.
2. Bend your knees and swing your arms back.
3. Jump forward with two feet and swing your arms forward.
4. Land softly on two feet with bent knees.
5. In a standing long jump, we jump as far forward as we can from a line.
6. For a safe height jump, bend your knees, swing your arms up, jump straight up and land softly on two feet. Jump only over a low, safe marker.

How to Throw Well:
1. Hold a soft ball or beanbag in one hand.
2. Stand sideways to where you will throw.
3. Take your throwing arm back, then throw overarm, over your shoulder.
4. Throw only when the teacher or adult says to throw, and when nobody is in front of you.

Safety:
1. Jump and land on soft ground, sand or mats. Do not jump from high places.
2. Keep a safe space from others when jumping and throwing.
3. Never throw balls or objects at anybody''s face or body.
4. Fetch thrown balls only when an adult says it is safe.'),
(3, 'Ball games: passing, catching, kicking with rules', '["3", "Ball games: passing, catching, kicking with rules", "Pass, catch and kick a ball to a partner; follow simple game rules", "Partner passing/kicking; small-sided ball game", "Soft balls, cones/chalk markers"]', '- **Week 3 — Ball games:** chest/bounce pass, catching with two hands, kicking to a partner/target; simple rules (stay in area, no pushing, stop on whistle); small-sided game. Resources: soft balls, markers.', 'TOPIC: Ball Games and Their Rules

Meaning: Ball games are games we play with a ball, like football and throwing-and-catching games. Rules tell us how to play fairly and safely.

Ball Skills:
1. Passing — sending the ball to a partner with our hands or feet.
2. Catching — holding a ball that comes to us, with two hands, watching the ball.
3. Kicking — sending the ball away with our foot, using the inside of the foot to pass to a partner.
4. Dribbling — moving the ball along the ground with small kicks or bounces.

Examples of Ball Game Rules:
1. Stay inside the playing area.
2. Do not push, hold, trip or kick anybody.
3. Stop at once when the whistle blows.
4. Only the goalkeeper may hold the ball with hands in a football game.
5. If the ball goes out, wait for the teacher or adult to restart the game.
6. Play fairly. Do not argue or fight over the ball.

Teamwork in Ball Games:
1. Pass the ball to team members. Do not keep it to yourself all the time.
2. Call your partner''s name before passing.
3. Encourage your team. Say "well done."

Safety:
1. Use soft balls for practice games.
2. Look around before you kick or throw.
3. Never chase a ball onto the road. Tell an adult.'),
(4, 'Local games: scoring, fair play and teamwork', '["4", "Local games: scoring, fair play and teamwork", "Play local games with scoring; show fair play and teamwork", "Suwe/ten-ten/ayo-type games with scores kept", "Chalk, seeds/counters, skipping ropes"]', '- **Week 4 — Local games:** suwe, ten-ten, boju-boju, ayo, skipping; keeping score fairly; fair play, teamwork, accepting winning/losing. Resources: chalk, seeds/counters, ropes.', 'TOPIC: Local Games, Scoring and Fair Play

Meaning: Local games are games people in our community play. Scoring means counting points to know who is winning. Fair play means playing honestly and kindly, following the rules.

Examples of Local Games:
1. Suwe (hopscotch) — hopping in boxes drawn on the ground.
2. Ten-ten — a clapping and leg game played with a friend.
3. Boju-boju (hide-and-seek) — one child looks for the others who are hiding.
4. Ayo — a board game played with seeds in small holes.
5. Skipping with a rope, alone or with friends turning the rope.

Scoring in Games:
1. We count points or wins honestly, the same way for everybody.
2. In ayo, we count the seeds we have won.
3. In suwe, we score when we hop through the boxes without stepping on a line.
4. The player or team with more points at the end wins.

Fair Play and Teamwork:
1. Wait for your turn. Let everybody play.
2. Do not cheat. Cheating spoils the game.
3. Help a friend who falls. Ask, "Are you okay?"
4. Clap for the winner. Say "well done."
5. If you lose, do not fight or spoil the game. Say, "I will try again."

Safety:
1. Play in a clear place away from roads, wells and sharp things.
2. Hide only in safe places in boju-boju. Never hide in a well, a dustbin, a car boot or a locked room.
3. Drink clean water and rest when tired.'),
(5, 'Healthy food and balanced eating', '["5", "Healthy food and balanced eating", "Name food groups in simple terms; choose a balanced meal", "Build-a-plate picture activity", "Food picture cards, plate chart"]', '- **Week 5 — Healthy food:** food gives strength/energy, helps growth, protects from sickness; balanced meal examples with Nigerian foods; clean water; washing fruit/hands. Resources: food picture cards, plate chart.', 'TOPIC: Healthy Food and Balanced Eating

Meaning: Healthy food is food that helps our body grow strong and stay well. A balanced meal has different kinds of food together, not only one kind.

Kinds of Food and Their Jobs:
1. Energy foods give us strength to run, play and learn. Examples: yam, rice, garri, bread, maize, potatoes.
2. Body-building foods help us grow. Examples: beans, egg, fish, meat, milk, soya beans.
3. Protective foods protect us from sickness. Examples: oranges, mango, pawpaw, banana, vegetables like ugu, okra and carrots.

Examples of Balanced Meals:
1. Rice, beans, egg and vegetables.
2. Yam with egg sauce and vegetables.
3. Garri (eba) with okra soup and fish.
4. Bread, egg and a banana, with clean water or milk.

Healthy Eating Habits:
1. Eat different kinds of food every day.
2. Wash your hands with soap before eating.
3. Wash fruits before eating them.
4. Drink clean water every day.
5. Do not eat too many sweets and sugary drinks. They spoil our teeth.
6. Eat breakfast before school so you have strength to learn.

Note: No single food does everything. That is why we eat a balanced meal with different kinds of food.'),
(6, 'Rest, sleep and hygiene habits', '["6", "Rest, sleep and hygiene habits", "Say why rest/sleep matter; show daily hygiene habits", "Daily routine sequencing; handwashing practice", "Routine picture cards, soap, water, towel"]', '- **Week 6 — Rest, sleep, hygiene:** sleep and rest help body/brain grow; daily habits — bathing, teeth morning/night, handwashing times, clean clothes, toilet habits. Resources: routine cards, soap, water, towel.', 'TOPIC: Rest, Sleep and Hygiene

Meaning: Rest means relaxing our body after work or play. Sleep is the deep rest we take at night. Hygiene means keeping our body clean.

Importance of Rest and Sleep:
1. Sleep helps our body and brain to grow.
2. Sleep gives us strength and helps us remember what we learned.
3. Children need plenty of sleep every night, about 9 to 11 hours.
4. Rest during the day stops us from getting too tired.

Good Sleep Habits:
1. Go to bed early at night and wake up early in the morning.
2. Bath or wash before bed and wear clean night clothes.
3. Do not play rough games just before bedtime.

Daily Hygiene Habits:
1. Bath every day with soap and clean water.
2. Brush your teeth in the morning and at night before bed.
3. Wash hands with soap before eating, after using the toilet, after playing outside and after touching animals or rubbish.
4. Wear clean clothes and clean underwear every day.
5. Cut nails short and clean, with an adult''s help.
6. Use the toilet properly. Flush or pour water after use, then wash your hands.
7. Cover your mouth and nose with your elbow or a tissue when you cough or sneeze.

Importance of Hygiene:
1. Clean hands stop germs from making us sick.
2. Brushing teeth keeps teeth strong and stops tooth pain.
3. Bathing keeps the body fresh and stops bad smell and skin sickness.'),
(7, 'First aid application: minor cuts and burns', '["7", "First aid application: minor cuts and burns", "Tell an adult first; state simple care for minor cuts/burns", "Role-play telling an adult; plaster practice on a doll", "Doll/teddy, plasters, clean water, soap"]', '- **Week 7 — First aid applied:** adult help first; minor cut/graze care; minor burn — cool clean running water, no butter/oil/toothpaste/ice; when to go to hospital. Resources: doll, plasters, soap, water.', 'TOPIC: First Aid for Minor Cuts and Burns

Meaning: First aid is the first help we give to a person who is hurt or sick, before the person goes to the hospital or sees a doctor or nurse. The most important first aid for a child is to tell an adult at once.

First Steps for Any Hurt:
1. Tell an adult at once. Shout for help if no adult is near.
2. Stay calm. Sit down and rest.
3. Wash your hands with soap and clean water before touching a cut.
4. Do not touch another person''s blood.

Simple Care for a Minor Cut or Graze:
1. An adult washes the cut gently with clean water.
2. An adult dries it gently with clean gauze or cotton wool.
3. An adult covers it with a clean plaster or bandage to keep dirt out.
4. Change the plaster if it gets dirty or wet, with an adult''s help.

Simple Care for a Minor Burn:
1. An adult puts the burnt place under cool, clean running water for about 20 minutes.
2. Do not put butter, oil, toothpaste, ash or ice on a burn.
3. An adult covers the burn loosely with clean gauze if needed.
4. Do not burst blisters.

When to Go to the Hospital:
1. The cut is big or deep, or bleeding does not stop.
2. The burn is big, or on the face, hands or joints.
3. The person feels very sick, dizzy or cannot move the hurt part.
4. Something is stuck inside the cut.

Safety:
1. Children do not take medicine by themselves.
2. Never hide a hurt. Always tell an adult, even if it looks small.'),
(8, 'Safety: home, school and road applied', '["8", "Safety: home, school and road applied", "Apply safety rules in home/school/road situations", "Safe/unsafe scenario sorting and role-play", "Scenario picture cards, chalk road/zebra crossing"]', '- **Week 8 — Safety applied:** home (fire, hot things, sharp things, medicine/chemicals, electricity), school (playground, stairs, strangers), road (hold adult hand, stop-look-listen, zebra crossing, never chase ball). Resources: scenario cards, chalk road.', 'TOPIC: Safety at Home, in School and on the Road

Meaning: Safety means keeping away from things that can hurt us and using things in a safe way, at home, in school and on the road.

Safety Rules at Home:
1. Do not play with matches, lighters or cooking fire.
2. Do not touch hot pots, hot water or hot oil.
3. Do not touch knives and other sharp things. Only adults use them.
4. Do not drink or taste medicine, bleach, kerosene or other chemicals. They are not food or drink.
5. Do not touch electric sockets or wires. Do not put fingers or sticks in a socket.
6. Do not open the door to strangers. Call an adult.

Safety Rules in School:
1. Walk, do not run, on stairs and wet floors.
2. Do not climb on chairs, tables, railings or fences.
3. Play in the playground, not near the gate or road.
4. Do not push others when lining up or playing.
5. Tell a teacher if you see broken glass, a bad wire, or if a stranger calls you.

Safety Rules on the Road:
1. Never play on the road.
2. Hold an adult''s hand when walking near the road.
3. Cross the road only with an adult, at a zebra crossing if there is one.
4. Stop at the side of the road. Look left, look right, and look left again. Listen for vehicles.
5. Cross only when the road is clear and the adult says go. Walk quickly, do not run.
6. Do not chase a ball or toy onto the road. Tell an adult.

Note: A vehicle cannot stop at once. Always wait for vehicles to pass.'),
(9, 'Water safety and movement challenge', '["9", "Water safety and movement challenge", "State water safety rules; complete a movement circuit", "Water-safety sorting; movement circuit", "Picture cards, soft balls, chalk lines, beanbags"]', '- **Week 9 — Water safety/movement:** never swim alone, adult watching, no flood/gutter water, shout for adult; movement circuit (run, jump, hop, balance, throw, catch, kick). Resources: picture cards, soft balls, chalk lines.', 'TOPIC: Safety Near Water and Moving Our Body

Meaning: Water safety means staying safe in and near water. Movement skills are the ways we move our body, like running, jumping, hopping, balancing, throwing, catching and kicking.

Safety Rules Near Water:
1. Never swim alone. Never go into water without an adult watching you.
2. Only swim where an adult says it is safe.
3. Do not run near a swimming pool. The floor can be slippery.
4. Do not push anybody into water.
5. Do not play near a well, river, stream or deep gutter.
6. Do not walk, wade or play in flood water or dirty gutter water.
7. Do not lean over a bucket or basin of water. Small children can fall in.
8. If somebody falls into water, shout for an adult at once. Do not jump in to save them.

Movement Skills:
1. Running — moving fast with our feet, looking ahead.
2. Jumping — leaving the ground with two feet and landing softly with bent knees.
3. Hopping — jumping on one foot.
4. Balancing — staying steady, like walking slowly on a line.
5. Throwing and catching — sending a soft ball to a partner and holding the ball that comes to us.
6. Kicking — sending a ball with the inside of the foot to a partner or target.

Safety in Movement:
1. Warm up first with gentle stretching and marching.
2. Play in a clear space. Look around before you run, jump, throw or kick.
3. Drink clean water and rest when you are tired.
4. Tell an adult if any part of your body hurts.'),
(10, 'Revision and practical challenge', '["10", "Revision and practical challenge", "Show what they remember", "Games, safety and movement circuit", "All term resources"]', '- **Week 10 — Revision:** Weeks 1–9, no new topic; practical challenge circuit. Resources: all term materials.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision means learning again what we have learned before, so that we remember it well. A practical challenge is showing with our body and hands what we can do.

Things We Learned This Term:
1. Running well means looking ahead, swinging our arms, staying in our lane and slowing down after the finish line.
2. We jump with two feet and land softly with bent knees. We throw a soft ball overarm only when an adult says to throw.
3. In ball games we pass, catch and kick to partners, follow rules and work as a team.
4. Local games like suwe, ten-ten, boju-boju and ayo have scoring. Fair play means playing honestly and kindly.
5. A balanced meal has energy foods, body-building foods and protective foods together.
6. Sleep and rest help us grow and learn. We bath daily, brush teeth morning and night, and wash hands with soap.
7. For a minor cut, tell an adult, wash hands, and let the adult clean the cut and cover it with a plaster. For a minor burn, an adult uses cool, clean running water — never butter, oil or toothpaste.
8. At home and school, keep away from fire, hot things, sharp things, medicine, chemicals, sockets and wires. On the road, hold an adult''s hand, stop, look left, look right, look left again, and listen.
9. Never swim alone or go into water without an adult watching. Shout for an adult if somebody falls into water.

Safety Rules to Remember:
1. Warm up, play in a clear space, drink clean water and rest when tired.
2. Tell an adult at once when you or somebody else is hurt.
3. Never play or chase a ball on the road.
4. Never swim or play near water without an adult.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '["> ⚠️ **FLAG — SCHOOL POLICY:** First aid (Week 7) is adult-help-first awareness only, and water safety (Week 9) is rules/awareness — no unsupervised swimming or water practical is implied. Confirm both against school policy before any practical work."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Athletics: sprinting and relay running', '["1", "Athletics: sprinting and relay running", "Sprint in a lane; pass a baton safely in a relay", "Short sprints; relay practice with soft batons", "Clear field, chalk lanes, soft batons/rings, whistle"]', '- **Week 1 — Sprinting and relay:** start, run, finish in lane; baton passing hand to hand without dropping. Activities: sprints, relay practice. Resources: lanes, soft batons.', 'TOPIC: Sprinting and Relay Running

Meaning: Sprinting is running very fast over a short distance. A relay is a team race. Each runner runs part of the race and passes a baton to the next runner.

Sprinting Points:
1. Stand ready behind the start line.
2. Run fast in your own lane.
3. Swing your arms and lift your knees.
4. Look ahead, not at your feet.
5. Run through the finish line. Slow down gently after it.

Relay Running Points:
1. Hold the baton firmly. Do not drop it.
2. Run towards your team mate who is waiting.
3. Pass the baton into your team mate''s hand.
4. Your team mate holds the baton and runs.
5. Cheer for your team. Wait for your turn patiently.

Importance:
1. Running makes our heart, lungs and muscles strong.
2. Relay running teaches teamwork.
3. Athletics teaches us to follow rules and be fair.

Safety:
1. Warm up before running fast. Tell the teacher if you feel unwell or cannot run.
2. Run only on a clear, safe field.
3. Do not push or trip other runners.
4. Drink clean water and rest after running.
5. Tell an adult if you fall or feel pain or dizziness.'),
(2, 'Athletics: jumping and throwing for distance and accuracy', '["2", "Athletics: jumping and throwing for distance and accuracy", "Jump for distance; throw a soft ball at a target and for distance", "Standing long jump; target throwing", "Soft balls/beanbags, chalk lines, targets, mats/sandpit"]', '- **Week 2 — Jumping and throwing:** standing long jump with safe landing; throwing for distance and at targets. Activities: jump/throw stations. Resources: soft balls, targets, mats.', 'TOPIC: Jumping and Throwing for Distance and Accuracy

Meaning: Jumping for distance means jumping as far as we can. Throwing for distance means throwing as far as we can. Accuracy means throwing to hit a target.

Jumping Points:
1. Stand with feet together behind the line.
2. Swing your arms back, then forwards.
3. Bend your knees and jump forwards.
4. Land on both feet with knees bent.
5. Walk away from the landing area safely.

Throwing Points:
1. Hold the soft ball firmly.
2. Stand sideways to the target or throwing direction.
3. Swing your arm back, then throw forwards.
4. Look at the target when throwing for accuracy.
5. Wait until everyone has thrown before collecting balls.

Examples:
1. Standing long jump — jump far from a line.
2. Target throw — throw beanbags into a hoop or box.
3. Distance throw — throw a soft ball as far as possible.

Safety:
1. Throw only when the teacher says so.
2. Never throw towards people.
3. Land on soft ground, sand or mats.
4. Tell an adult if you hurt yourself.'),
(3, 'Small-sided ball games: positions, rules and fair play', '["3", "Small-sided ball games: positions, rules and fair play", "Play a small-sided game in a position; follow rules and play fairly", "3-a-side/4-a-side ball game", "Soft balls, cones/chalk markers, bibs if available"]', '- **Week 3 — Small-sided ball games:** positions (goalkeeper, defender, attacker in simple terms), rules, fair play, teamwork. Activities: small-sided game. Resources: balls, markers.', 'TOPIC: Ball Games — Positions, Rules and Fair Play

Meaning: A small-sided game is a ball game with few players on each team, like three against three. Each player has a position — a place and a job in the game.

Examples of Positions:
1. Goalkeeper — guards the goal and stops the ball.
2. Defender — helps stop the other team from scoring.
3. Attacker — tries to score for the team.
4. In some games, players pass the ball to team mates in space.

Rules of Ball Games:
1. Start and stop when the whistle blows.
2. Do not push, kick or trip other players.
3. The ball must stay inside the playing area.
4. A goal counts only when the ball crosses the goal line fairly.

Fair Play:
1. Play honestly. Do not cheat.
2. Respect the referee, teacher and other players.
3. Shake hands and say "well played" after the game.
4. Win happily and lose without fighting or crying over the result.

Importance:
1. Ball games make us fit and strong.
2. They teach teamwork, passing and sharing the ball.
3. They teach us to follow rules.

Safety:
1. Wear shoes where the ground is rough.
2. Warm up before playing.
3. Tell an adult if you are hurt.'),
(4, 'Local games with strategy and scoring', '["4", "Local games with strategy and scoring", "Play local games with scoring and simple strategy; show fair play", "Suwe, ten-ten, ayo-type games with scores kept", "Chalk, seeds/counters, skipping ropes"]', '- **Week 4 — Local games:** suwe, ten-ten, ayo-type games with scoring, turn-taking and strategy. Activities: games with scores. Resources: chalk, counters, ropes.', 'TOPIC: Local Games — Strategy, Scoring and Fair Play

Meaning: Local games are traditional games played in our community. Strategy means thinking of a good plan to play well. Scoring means counting points to know who is winning.

Examples of Local Games:
1. Suwe (hopscotch) — hopping through numbered boxes drawn with chalk.
2. Ten-ten — a clapping and leg game played with a partner to music or counting.
3. Ayo — a counting game with seeds in holes on a board.
4. Skipping rope games — jumping over a turning rope in time.
5. Hide and seek — one person seeks, others hide in safe places.

Strategy in Games:
1. Watch carefully before you move.
2. Think about your next move.
3. In ayo, count your seeds before you play.
4. In suwe, aim your stone carefully and balance well.

Scoring and Fair Play:
1. Agree the rules before the game starts.
2. Count points honestly.
3. Take turns. Do not argue over scores.
4. Congratulate the winner.

Safety:
1. Play in a clear, safe area away from roads.
2. Do not push or fight during games.
3. Rest in the shade and drink clean water when tired. Use large seeds for counting games only — do not eat them or put them in ears or nose. In hide and seek, stay inside the school compound; never hide in cars, wells or gutters.'),
(5, 'Food groups and balanced meals applied', '["5", "Food groups and balanced meals applied", "Name food groups; choose a balanced meal from Nigerian foods", "Build-a-plate activity with food cards", "Food picture cards, plate chart"]', '- **Week 5 — Balanced meals:** energy foods, body-building foods, protective foods; Nigerian meal examples. Activities: build-a-plate. Resources: food cards.', 'TOPIC: Balanced Meals Applied

Meaning: A balanced meal has foods from all the food groups. It gives us energy, helps our body grow and protects us from sickness.

Food Groups:
1. Energy foods — give us strength to work and play. Examples: yam, rice, maize, bread, garri, potatoes.
2. Body-building foods — help us grow and repair our body. Examples: beans, eggs, fish, meat, milk, groundnuts.
3. Protective foods — protect us from sickness. Examples: oranges, mangoes, vegetables like ugu and carrots. Bananas give energy and vitamins too.

Examples of Balanced Nigerian Meals:
1. Rice, beans, fish and vegetables.
2. Yam, egg sauce and fruit.
3. Amala, ewedu soup, meat and orange.
4. Bread, egg and milk with banana.

Importance of Balanced Meals:
1. We grow well and stay strong.
2. We have energy for school and play.
3. We fall sick less often.
4. We think and learn better.

Care:
1. Eat different kinds of food, not only one kind.
2. Wash fruits and vegetables before eating.
3. Wash hands with soap before eating.
4. Drink clean water every day.
5. Do not eat too many sweets or drink too many fizzy drinks.'),
(6, 'Personal hygiene: care of teeth, eyes and ears', '["6", "Personal hygiene: care of teeth, eyes and ears", "Say how to care for teeth, eyes and ears", "Hygiene picture sorting; toothbrushing mime", "Picture cards, toothbrush model if available"]', '- **Week 6 — Hygiene:** teeth, eyes and ears care; handwashing and bathing habits applied. Activities: picture sorting. Resources: picture cards.', 'TOPIC: Care of Teeth, Eyes and Ears

Meaning: Personal hygiene means keeping our body clean and healthy. Clean teeth, eyes and ears help us eat, see and hear well.

Care of Teeth:
1. Brush teeth in the morning and before bed.
2. Brush gently in small circles, and up and down on chewing surfaces.
3. Do not eat too many sweets.
4. Rinse your mouth with clean water after eating.
5. Tell an adult if a tooth hurts.

Care of Eyes:
1. Do not rub eyes with dirty hands.
2. Do not look straight at the sun.
3. Read and write where there is good light.
4. Do not share face towels.
5. Tell an adult if your eyes hurt or you cannot see the board well.

Care of Ears:
1. Do not put sticks, pins or seeds in your ears.
2. Clean the outside of ears gently with a clean cloth.
3. Do not listen to very loud sound close to your ears.
4. Tell an adult if your ear hurts or you cannot hear well.

Daily Hygiene Habits:
1. Bath every day with soap and clean water.
2. Wash hands with soap after the toilet and before eating.
3. Wear clean clothes.
4. Keep fingernails short and clean. Never share a toothbrush.'),
(7, 'First aid: bleeding, nosebleed and sprains', '["7", "First aid: bleeding, nosebleed and sprains", "Tell an adult first; state simple care for bleeding, nosebleed and sprains", "Role-play telling an adult; practice on a doll", "Doll/teddy, clean cloth, plasters"]', '- **Week 7 — First aid:** adult help first; bleeding, nosebleed, sprain simple care. Activities: role-play. Resources: doll, cloth, plasters.', 'TOPIC: First Aid Application (Adult Help First)

Meaning: First aid is the first help given to a hurt person before more help comes. Children must tell an adult first. Adults give the main help.

Tell an Adult First:
1. Stay calm.
2. Tell an adult at once — teacher, parent or another trusted adult.
3. Do not try to treat serious injury by yourself.

Bleeding from a Small Cut:
1. Tell an adult.
2. An adult washes the cut with clean water.
3. An adult presses a clean cloth on the cut to stop the bleeding.
4. An adult covers it with a plaster or bandage.
5. Heavy bleeding needs hospital help quickly.

Nosebleed:
1. Tell an adult.
2. Sit down and lean slightly forwards, not backwards.
3. An adult helps pinch the soft part of the nose gently.
4. Breathe through the mouth.
5. If bleeding does not stop, go for medical help.

Sprain (Twisted Ankle or Wrist):
1. Tell an adult.
2. Rest the hurt part. Do not run or play on it.
3. An adult may put a cold, wet cloth on it.
4. Keep the hurt part raised on a pillow if an adult says so.
5. See a health worker if it swells, hurts badly or cannot move.

Safety:
1. Do not touch another person''s blood with bare hands.
2. Wash hands with soap after helping.
3. Never give medicine to another child.'),
(8, 'Safety: road, fire and electricity', '["8", "Safety: road, fire and electricity", "Apply road, fire and electrical safety rules", "Safe/unsafe scenario sorting and role-play", "Scenario picture cards, chalk road/zebra crossing"]', '- **Week 8 — Safety:** road crossing, fire safety, electrical safety. Activities: scenario sorting/role-play. Resources: scenario cards.', 'TOPIC: Road, Fire and Electrical Safety

Meaning: Safety rules protect us from harm. We must follow road, fire and electrical safety rules at home, at school and in the community.

Road Safety:
1. Walk on a safe walkway where there is one.
2. Stop, look left, look right, look left again, and listen before crossing.
3. Cross at a zebra crossing or with a trusted adult.
4. Do not run across the road.
5. Do not play on the road.
6. Obey traffic lights and road signs.

Fire Safety:
1. Do not play with matches, lighters or candles.
2. Keep away from cooking fire and hot pots.
3. If clothes catch fire, stop, drop and roll — and shout for an adult.
4. If there is a fire in a building, leave quickly and tell an adult. Do not go back for toys.
5. Never pour water on an oil or electrical fire. Adults handle fires.

Electrical Safety:
1. Do not touch sockets with wet hands.
2. Do not put fingers, pins or wires into sockets.
3. Do not touch fallen electric wires. Tell an adult at once.
4. Keep water away from electrical appliances.
5. Only adults repair electrical things.

Importance:
1. Safety rules prevent injury and death.
2. Careful children protect themselves and others.'),
(9, 'Water safety applied; fitness circuit', '["9", "Water safety applied; fitness circuit", "State water safety rules; complete a fitness circuit", "Water-safety sorting; movement/fitness circuit", "Picture cards, soft balls, chalk lines, beanbags"]', '- **Week 9 — Water safety and fitness:** water rules applied; fitness circuit (run, jump, throw, balance). Activities: sorting + circuit. Resources: cards, balls, chalk.', 'TOPIC: Water Safety Applied; Fitness Circuit

Meaning: Water safety rules keep us safe near water. Fitness means our body is strong and healthy for work and play. A fitness circuit is a set of exercises done one after another.

Water Safety Rules:
1. Never swim alone. Swim only where adults watch and allow.
2. Do not play near wells, rivers, ponds or deep water.
3. Do not walk or play in flood water or dirty gutter water.
4. Do not push others into water.
5. Tell an adult at once if a small child is near water.
6. If someone is in trouble in water, shout for an adult. Do not jump in.

Fitness Circuit Examples:
1. Running on the spot or short shuttle runs.
2. Jumping jacks (star jumps).
3. Standing long jump.
4. Throwing and catching a soft ball.
5. Balancing on one leg.
6. Skipping with a rope.

Importance of Fitness:
1. Exercise makes heart, lungs and muscles strong.
2. Fit children play, learn and sleep better.
3. Exercise helps us grow strong and healthy.

Safety:
1. Warm up before exercise and cool down after.
2. Rest and drink clean water when tired.
3. Stop and tell an adult if you feel pain or dizziness.'),
(10, 'Revision and practical challenge', '["10", "Revision and practical challenge", "Show what they remember", "Games, safety and movement circuit", "All term resources"]', '- **Week 10 — Revision:** Weeks 1–9, no new topic. Activities: games/safety/movement circuit. Resources: all term materials.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision helps us remember and use what we learnt this term.

Things to Remember:
1. Sprint in your lane; pass the baton safely in a relay.
2. Jump and throw with safe technique; aim for distance and accuracy.
3. Play ball games in positions, follow rules and play fairly.
4. Local games need strategy, honest scoring and turn-taking.
5. A balanced meal has energy, body-building and protective foods.
6. Care for teeth, eyes and ears every day.
7. First aid: tell an adult first — bleeding, nosebleed and sprains.
8. Follow road, fire and electrical safety rules.
9. Never swim alone; keep fit with regular exercise.

Safety:
1. Warm up, play fairly and rest when tired.
2. Tell an adult about any injury or danger.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Athletics: sprinting and relay races', '["1", "Athletics: sprinting and relay races", "Sprint with technique; pass a baton in relay", "Sprint practice; relay baton passing", "Batons/sticks, cones, whistle"]', '- **Week 1 — Athletics: sprinting and relay races:** Start positions, sprint action, finish, relay changeover and rules. Activities: Sprint practice; relay baton passing. Resources: Batons/sticks, cones, whistle.', 'TOPIC: Athletics: sprinting and relay races

Meaning: Athletics includes running, jumping and throwing events. Sprinting is running a short distance very fast.

Sprinting:
1. Stand ready, lean slightly forward, look ahead.
2. Drive arms forward and back; lift knees; land on the front of the feet.
3. Run in your lane to the finish; do not stop suddenly.
4. Warm up before running and cool down after.

Relay race:
1. A relay team has four runners; each runs one part.
2. The baton is passed from hand to hand inside the changeover area.
3. The next runner starts moving before receiving the baton.
4. Dropping the baton: the runner who dropped it picks it up.

Safety and fair play:
1. Run on a clear, flat surface; wear suitable shoes or bare feet on grass.
2. Obey the starter; do not push other runners.
3. Cheer for everyone; accept results kindly.'),
(2, 'Athletics: long jump and throwing', '["2", "Athletics: long jump and throwing", "Jump for distance safely; throw for distance with technique", "Standing/running long jump into sand; soft-ball throw", "Sand pit/soft ground, soft balls, tape"]', '- **Week 2 — Athletics: long jump and throwing:** Long jump phases and safe landing; overarm throw technique and safety. Activities: Standing/running long jump into sand; soft-ball throw. Resources: Sand pit/soft ground, soft balls, tape.', 'TOPIC: Athletics: long jump and throwing

Meaning: Field events are jumping and throwing events done on the field.

Long jump:
1. Run fast towards the take-off board.
2. Take off from one foot; swing arms forward.
3. Stretch legs forward and land on both feet in the sand.
4. Fall forward, not backward, after landing.

Throwing:
1. Hold the ball; stand side-on to the throwing direction.
2. Step forward with the opposite foot and throw overarm.
3. Follow through with the arm after release.
4. Throw only when the area is clear and the signal is given.

Safety:
1. Land only in sand or soft ground, never on hard floor.
2. Never walk in front of a thrower.
3. Warm up shoulders and legs before throwing/jumping.'),
(3, 'Football: skills and simple rules', '["3", "Football: skills and simple rules", "Dribble, pass, control and shoot; state simple rules", "Skill stations; small-sided game", "Footballs, cones, bibs"]', '- **Week 3 — Football: skills and simple rules:** Dribbling, passing, controlling, shooting; team positions and basic rules. Activities: Skill stations; small-sided game. Resources: Footballs, cones, bibs.', 'TOPIC: Football: skills and simple rules

Meaning: Football is a team game. Players kick the ball to score goals in the other team''s goal.

Skills:
1. Dribbling: tap the ball gently with inside/outside of foot, keep it close, look up.
2. Passing: use inside of foot, aim at teammate''s feet.
3. Controlling: cushion the ball with foot or thigh to stop it.
4. Shooting: strike with instep towards goal, body over ball.

Simple rules:
1. Only the goalkeeper may handle the ball inside the penalty area (except at a throw-in).
2. A goal is scored when the whole ball crosses the goal line.
3. Fouls include tripping, pushing and deliberate handball.
4. Play restarts with throw-in, corner, goal kick or free kick.

Teamwork:
1. Pass to teammates in better positions.
2. Call for the ball politely; encourage one another.
3. Respect the referee and opponents.'),
(4, 'Net and target games: volleyball and handball basics', '["4", "Net and target games: volleyball and handball basics", "Serve/pass a volleyball; pass and shoot in handball", "Ball-handling practice; target shooting", "Volleyballs/soft balls, net or rope, cones"]', '- **Week 4 — Net and target games: volleyball and handball basics:** Volleyball underarm serve and forearm pass; handball passing/catching/shooting; simple rules. Activities: Ball-handling practice; target shooting. Resources: Volleyballs/soft balls, net or rope, cones.', 'TOPIC: Net and target games: volleyball and handball basics

Meaning: In net games, players send the ball over a net. In handball, players pass and throw the ball into a goal.

Volleyball basics:
1. Underarm serve: hold ball, swing other arm and strike under the ball over the net.
2. Forearm pass (dig): join forearms flat, bend knees, lift ball up.
3. Set: push ball up with fingertips above the head.
4. A team may touch the ball up to three times before sending it over.

Handball basics:
1. Catch with two hands; pass quickly to teammates.
2. Players may take three steps with the ball, then pass or shoot.
3. Shoot at goal from outside the goal area.
4. Only the goalkeeper stands inside the goal area.

Safety:
1. Use soft balls while learning.
2. Warm up wrists, shoulders and legs.
3. Stop play at the whistle.'),
(5, 'Traditional games and dance movements', '["5", "Traditional games and dance movements", "Play traditional games with rules; perform dance steps", "Suwe, ten-ten, sack race; cultural dance steps", "Chalk, sacks, local music/drums"]', '- **Week 5 — Traditional games and dance movements:** Traditional Nigerian games, rules, scoring and cultural dance movements. Activities: Suwe, ten-ten, sack race; cultural dance steps. Resources: Chalk, sacks, local music/drums.', 'TOPIC: Traditional games and dance movements

Meaning: Traditional games are games played by our people for a long time. They keep us fit and teach fair play.

Examples of traditional games:
1. Suwe (hopscotch): hop through numbered boxes without stepping on lines.
2. Ten-ten: clapping and leg movements with a partner to rhythm.
3. Sack race: hop inside a sack to the finish on soft, clear ground, with space from others; no pushing.
4. Ayo: counting and strategy game with seeds and board holes.

Dance movements:
1. Move feet and arms to the drum beat.
2. Follow the leader''s steps; keep spacing from others.
3. Smile and show the story or joy of the dance.

Fair play:
1. Agree rules before starting.
2. Take turns; do not quarrel over scores.
3. Praise winners and encourage others.'),
(6, 'Food and nutrition: balanced diet', '["6", "Food and nutrition: balanced diet", "Name food groups; choose a balanced meal", "Build-a-plate activity with food cards", "Food picture cards"]', '- **Week 6 — Food and nutrition: balanced diet:** Food groups (energy, body-building, protective), balanced diet, local food examples, clean food habits. Activities: Build-a-plate activity with food cards. Resources: Food picture cards.', 'TOPIC: Food and nutrition: balanced diet

Meaning: Food gives us energy to work and play, helps us grow, and protects us from sickness. A balanced diet contains foods from all groups.

Food groups:
1. Energy foods: yam, rice, garri, bread, maize, potatoes.
2. Body-building foods: beans, egg, fish, meat, milk, groundnuts.
3. Protective foods: fruits and vegetables — orange, mango, pawpaw, ugu, okra, carrots.
4. Water is also very important every day.

Balanced meal examples:
1. Rice, beans, fish and vegetables.
2. Yam with egg sauce and fruit.
3. Garri (eba), egusi soup with fish and vegetables.

Clean food habits:
1. Wash hands before eating and after toilet.
2. Wash fruits before eating; cover food from flies.
3. Do not eat spoiled food; tell an adult if food smells bad.'),
(7, 'Personal hygiene and preventing sickness', '["7", "Personal hygiene and preventing sickness", "State hygiene habits; prevent malaria and common sickness", "Hygiene routine chart; mosquito-net demonstration picture", "Charts, soap, water, towel"]', '- **Week 7 — Personal hygiene and preventing sickness:** Daily hygiene, clean environment, malaria prevention, immunisation awareness, rest. Activities: Hygiene routine chart; mosquito-net demonstration picture. Resources: Charts, soap, water, towel.', 'TOPIC: Personal hygiene and preventing sickness

Meaning: Hygiene means keeping our bodies and surroundings clean to stay healthy. Prevention is better than cure.

Daily hygiene:
1. Bathe daily; brush teeth morning and night.
2. Wash hands with soap after toilet and before eating.
3. Keep nails short and clean; wear clean clothes.
4. Use clean toilet; do not defecate in open places.

Preventing malaria:
1. Sleep under treated mosquito nets.
2. Clear bushes and stagnant water near the home.
3. Cover water containers; mosquitoes breed in standing water.
4. Go to hospital/clinic when fever comes; do not guess medicine.

Staying strong:
1. Sleep well every night; rest after hard work/play.
2. Exercise daily through play and sports.
3. Take immunisation as advised by health workers.'),
(8, 'First aid: bleeding, sprains and fractures', '["8", "First aid: bleeding, sprains and fractures", "State first-aid steps; call adult/emergency help", "Role play with bandages (practice only)", "Bandages, clean cloth, splint sticks, chart"]', '- **Week 8 — First aid: bleeding, sprains and fractures:** First aid meaning, cuts/bleeding, nosebleed, sprains, suspected fracture, burns reminder, getting help. Activities: Role play with bandages (practice only). Resources: Bandages, clean cloth, splint sticks, chart.', 'TOPIC: First aid: bleeding, sprains and fractures

Meaning: First aid is the first help given to a sick or injured person before going to hospital. Always tell an adult first.

Cuts and bleeding:
1. Tell an adult at once.
2. Press a clean cloth on the cut to stop bleeding.
3. Raise the injured part if possible.
4. Wash small cuts with clean water; cover with plaster/bandage.

Nosebleed and sprains:
1. Nosebleed: sit, lean head slightly forward, pinch soft part of nose; do not blow nose hard.
2. Sprain: rest the joint, apply cold cloth, do not massage hard; tell an adult.

Suspected fracture and burns:
1. Fracture (broken bone): do not move the part; support it and get adult/hospital help quickly.
2. Burns: cool with clean running water for about 20 minutes; do not apply toothpaste, oil or herbs; cover loosely with clean cloth.
3. Know emergency help in your area and your school clinic/first-aid box.'),
(9, 'Safety and medicines: using medicines wisely', '["9", "Safety and medicines: using medicines wisely", "State road/fire/water safety; use medicines only as directed", "Safety scenario sorting; medicine-label reading (empty packs)", "Scenario cards, empty medicine packs"]', '- **Week 9 — Safety and medicines: using medicines wisely:** Safety at home/school/road/water; medicines help when used rightly and harm when misused; refuse unknown substances. Activities: Safety scenario sorting; medicine-label reading (empty packs). Resources: Scenario cards, empty medicine packs.', 'TOPIC: Safety and medicines: using medicines wisely

Meaning: Safety rules protect us from injury. Medicines are for sickness and must be used only as a doctor, nurse or trusted adult directs.

Safety rules:
1. Road: look left, right and left again; use zebra crossing where available; do not play on roads.
2. Fire: keep away from matches, stoves and fuel; leave burning buildings and call adults/fire service.
3. Water: swim only where adults watch; never play in flood water or wells.
4. Electricity: do not touch sockets or fallen wires.

Medicines:
1. Take only medicine given by parent/guardian or health worker.
2. Follow the dose and time on the label; more is not better.
3. Never take another person''s medicine or unknown tablets/drinks.
4. Tell an adult if someone offers you unknown substances; say no and move away.

Getting help:
1. Tell a trusted adult about danger or injury.
2. Know your name, school and home area to tell helpers.'),
(10, 'Revision and practical challenge', '["10", "Revision and practical challenge", "Show term skills and knowledge", "Practical circuit and games", "All term equipment"]', '- **Week 10 — Revision and practical challenge:** Revision of Weeks 1–9. No new topic. Activities: Practical circuit and games. Resources: All term equipment.', 'TOPIC: Revision and practical challenge

Meaning: Revision and practical challenge show what we can do in Physical and Health Education this term.

What we learned:
1. Athletics: sprint, relay, long jump, throwing.
2. Football, volleyball/handball basics, traditional games.
3. Balanced diet, hygiene and malaria prevention.
4. First aid, safety and wise use of medicines.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Athletics: middle-distance running and relay baton change', '["1", "Athletics: middle-distance running and relay baton change", "Run at a steady pace over a longer distance; change a relay baton safely", "Paced runs; baton-change practice in lanes", "Batons, cones, stopwatch, marked track/field"]', '- **Week 1 — Athletics: middle-distance running and relay baton change:** Middle-distance running is running a longer distance, such as 400–600 metres at this level (jog/walk intervals may be used), at a steady pace. A relay race is a team race where runners pass a baton to the next runner. Coverage: Middle-distance running; Relay baton change. Activities: Paced runs; baton-change practice in lanes. Resources: Batons, cones, stopwatch, marked track/field.', 'TOPIC: Athletics: middle-distance running and relay baton change

Meaning: Middle-distance running is running a longer distance, such as 400–600 metres at this level (jog/walk intervals may be used), at a steady pace. A relay race is a team race where runners pass a baton to the next runner.

Middle-distance running:
1. Start at a steady pace; do not sprint at the beginning.
2. Breathe regularly and keep arms and shoulders relaxed.
3. Save energy for a faster finish in the last part of the race.
4. Warm up before running and cool down and stretch afterwards.

Relay baton change:
1. The baton must be passed inside the change-over zone.
2. The outgoing runner starts moving before receiving the baton and reaches back with an open hand.
3. The incoming runner places the baton firmly into the hand and calls to signal.
4. Dropping the baton loses time; the runner who dropped it picks it up.'),
(2, 'Field events: high jump and throwing for distance', '["2", "Field events: high jump and throwing for distance", "Use safe high-jump and throwing techniques", "Scissors high jump over a low bar/rope; throwing soft implements for distance", "High-jump stands/rope, landing mats, soft balls/beanbags"]', '- **Week 2 — Field events: high jump and throwing for distance:** Field events are athletics events of jumping and throwing. High jump is jumping over a bar without knocking it down; throwing events measure how far an implement is thrown. Coverage: High jump; Throwing for distance. Activities: Scissors high jump over a low bar/rope; throwing soft implements for distance. Resources: High-jump stands/rope, landing mats, soft balls/beanbags.', 'TOPIC: Field events: high jump and throwing for distance

Meaning: Field events are athletics events of jumping and throwing. High jump is jumping over a bar without knocking it down; throwing events measure how far an implement is thrown.

High jump:
1. Run up in a straight line at an angle to the bar; take off from the foot further from the bar and swing the leg nearer the bar up and over first (scissors style at this level); land on the feet on thick mats.
2. Land on thick mats, never on bare ground.
3. The bar is raised gradually; each jumper gets attempts at each height.
4. Only jump when the landing area is clear and an adult is supervising.

Throwing for distance:
1. Throw from behind a line; measure from the line to where the implement first lands.
2. Use the whole body: step, turn and throw with a strong arm action.
3. Never throw when anyone is in front; retrieve implements only on a signal.
4. At this level use soft balls/beanbags; javelin, discus and shot are for older athletes with specialist supervision.'),
(3, 'Football: positions, tactics and officiating', '["3", "Football: positions, tactics and officiating", "Explain team positions, simple tactics and officials'' roles/signals", "Small-sided games; refereeing practice with whistle and flags", "Footballs, cones, bibs, whistle, flags"]', '- **Week 3 — Football: positions, tactics and officiating:** Football is a team game where players pass, dribble and shoot to score in the opponents'' goal. Positions give each player a main job on the field. Coverage: Positions and tactics; Officiating. Activities: Small-sided games; refereeing practice with whistle and flags. Resources: Footballs, cones, bibs, whistle, flags.', 'TOPIC: Football: positions, tactics and officiating

Meaning: Football is a team game where players pass, dribble and shoot to score in the opponents'' goal. Positions give each player a main job on the field.

Positions and tactics:
1. Goalkeeper guards the goal and may handle the ball inside their own penalty area (not from a team-mate''s deliberate kick/back-pass or throw-in).
2. Defenders stop attacks, midfielders link defence and attack, forwards try to score.
3. Tactics: keep width, pass into space, support the player with the ball, mark opponents when defending.
4. Fair play: no tripping, pushing or handling the ball deliberately.

Officiating:
1. The referee controls the match, starts/stops play and awards free kicks and penalties.
2. Assistant referees signal offside and when the ball leaves the field.
3. Offside (simple): an attacker must not wait behind the defence to receive a pass.
4. Players respect officials'' decisions and play to the whistle.'),
(4, 'Ball games: basketball, netball and handball skills', '["4", "Ball games: basketball, netball and handball skills", "Pass, catch, dribble and shoot in basketball/netball/handball", "Passing/dribbling circuits; small-sided conditioned games", "Basketballs/netballs/handballs or soft balls, hoops/goals, cones"]', '- **Week 4 — Ball games: basketball, netball and handball skills:** Basketball, netball and handball are team ball games where players pass and shoot into a hoop or goal. Each game has its own rules for moving with the ball. Coverage: Skills; Team play and safety. Activities: Passing/dribbling circuits; small-sided conditioned games. Resources: Basketballs/netballs/handballs or soft balls, hoops/goals, cones.', 'TOPIC: Ball games: basketball, netball and handball skills

Meaning: Basketball, netball and handball are team ball games where players pass and shoot into a hoop or goal. Each game has its own rules for moving with the ball.

Skills:
1. Chest pass, bounce pass and overhead pass move the ball to a team-mate.
2. Basketball/handball: dribble by bouncing the ball with one hand at a time; travelling (walking with the ball) is not allowed.
3. Netball: players stay in their court areas and must not run with the ball or hold it too long.
4. Shooting: aim, follow through with the wrist, and use the backboard in basketball where available.

Team play and safety:
1. Call for the ball, find space, and pass to a free team-mate.
2. Defend by staying goal-side without pushing or holding.
3. Warm up, wear suitable footwear, and remove jewellery/watches for games.
4. Stop play at once if a player is hurt and tell an adult.'),
(5, 'Gymnastics, fitness and cultural dance movements', '["5", "Gymnastics, fitness and cultural dance movements", "Perform balances, rolls and dance sequences; explain fitness components", "Balance/roll practice on mats; fitness circuit; cultural dance steps", "Mats, cones, music/drum"]', '- **Week 5 — Gymnastics, fitness and cultural dance movements:** Gymnastics is controlled body movement such as balances, rolls and jumps. Fitness is being able to carry out daily activities and exercise without undue tiredness. Coverage: Gymnastics and fitness; Cultural dance movements. Activities: Balance/roll practice on mats; fitness circuit; cultural dance steps. Resources: Mats, cones, music/drum.', 'TOPIC: Gymnastics, fitness and cultural dance movements

Meaning: Gymnastics is controlled body movement such as balances, rolls and jumps. Fitness is being able to carry out daily activities and exercise without undue tiredness.

Gymnastics and fitness:
1. Balances: stand on one leg, arabesque and partner balances need control and a fixed gaze point.
2. Forward roll: tuck chin, roll over shoulders on a mat with a spotter, stand without using hands if able; rolls only on mats, no jewellery.
3. Fitness parts: stamina (heart/lungs), strength (muscles), suppleness (joints), speed and agility.
4. Exercise most days, sleep well and eat balanced food to stay fit.

Cultural dance movements:
1. Nigerian cultural dances use steps, clapping, turns and formations to music and drumming.
2. Dancers move in time with the beat and keep spacing in formations.
3. Dance tells stories and celebrates festivals, harvests and important events.
4. Respect the culture and meaning of dances from all parts of Nigeria.'),
(6, 'Nutrition: food groups, deficiency diseases and meal planning', '["6", "Nutrition: food groups, deficiency diseases and meal planning", "Group foods, name deficiency effects and plan balanced meals", "Food-card sorting; planning a day''s balanced meals", "Food picture cards, meal-plan chart"]', '- **Week 6 — Nutrition: food groups, deficiency diseases and meal planning:** Nutrition is how food keeps the body healthy. A balanced diet contains the right amounts of all food groups. Coverage: Food groups; Deficiency and meal planning. Activities: Food-card sorting; planning a day''s balanced meals. Resources: Food picture cards, meal-plan chart.', 'TOPIC: Nutrition: food groups, deficiency diseases and meal planning

Meaning: Nutrition is how food keeps the body healthy. A balanced diet contains the right amounts of all food groups.

Food groups:
1. Energy foods (carbohydrates/fats): yam, rice, maize, bread, oils.
2. Body-building foods (protein): beans, fish, meat, egg, milk, soya.
3. Protective foods (vitamins/minerals): fruits and vegetables.
4. Water is essential every day; fibre from vegetables, fruits and whole grains aids digestion.

Deficiency and meal planning:
1. Lack of protein/energy can cause kwashiorkor/marasmus in young children.
2. Lack of vitamin A harms eyesight; lack of iron causes anaemia (weak blood); lack of iodine harms the thyroid/neck.
3. Plan meals with energy + body-building + protective foods, e.g. rice, beans and vegetables with fruit.
4. Limit sugary drinks, sweets and very salty/fatty foods; wash hands and food before eating.'),
(7, 'Disease prevention: communicable diseases, immunisation and sanitation', '["7", "Disease prevention: communicable diseases, immunisation and sanitation", "Explain how diseases spread and how immunisation/sanitation prevent them", "Handwashing demonstration; sanitation survey of school", "Soap, water, sanitation chart, immunisation card sample"]', '- **Week 7 — Disease prevention: communicable diseases, immunisation and sanitation:** Communicable diseases spread from person to person or through water, food, air or insects. Immunisation protects the body against some diseases before they strike. Coverage: How diseases spread and prevention; Immunisation. Activities: Handwashing demonstration; sanitation survey of school. Resources: Soap, water, sanitation chart, immunisation card sample.', 'TOPIC: Disease prevention: communicable diseases, immunisation and sanitation

Meaning: Communicable diseases spread from person to person or through water, food, air or insects. Immunisation protects the body against some diseases before they strike.

How diseases spread and prevention:
1. Spread: coughs/sneezes, dirty hands, unsafe water/food, mosquitoes (malaria), contact with body fluids.
2. Wash hands with soap after toilet, before eating and after playing outside.
3. Drink safe water, cover food, use toilets properly and keep surroundings free of refuse and stagnant water.
4. Sleep under insecticide-treated mosquito nets; cover coughs and stay home when very ill, as advised.

Immunisation:
1. Vaccines train the body to fight diseases such as measles, polio, tuberculosis and tetanus.
2. Children should complete immunisation at health centres and keep the card safe.
3. Mild fever or soreness after vaccination can occur; serious reactions need medical care at once.
4. Immunisation protects the child and also helps protect the whole community.'),
(8, 'First aid: burns, fainting, choking and recovery position', '["8", "First aid: burns, fainting, choking and recovery position", "Give simple first aid and call for adult/medical help quickly", "Role-play first-aid scenarios; recovery-position practice on mats", "Mats, clean cloths, first-aid box (demonstration)"]', '- **Week 8 — First aid: burns, fainting, choking and recovery position:** First aid is the first help given to a sick or injured person before medical care arrives. The first steps are: stay calm, make the place safe, and call an adult or emergency help. Coverage: Burns, fainting and choking; Recovery position and calling help. Activities: Role-play first-aid scenarios; recovery-position practice on mats. Resources: Mats, clean cloths, first-aid box (demonstration).', 'TOPIC: First aid: burns, fainting, choking and recovery position

Meaning: First aid is the first help given to a sick or injured person before medical care arrives. The first steps are: stay calm, make the place safe, and call an adult or emergency help.

Burns, fainting and choking:
1. Burns: cool under cool running water for 20 minutes (at least 10 as a minimum), never ice; remove rings/watches/clothing near the burn unless stuck; do not apply oil, toothpaste or herbs or burst blisters; cover loosely with cling film or a clean non-fluffy cloth and get medical help.
2. Fainting: lay the person down, raise legs slightly, loosen tight clothing, keep air flowing; get help if they do not recover quickly.
3. Choking (conscious person who cannot breathe/cough effectively): call/shout for emergency help at once and encourage coughing; lean the person forward and give up to 5 back blows between the shoulder blades with the heel of the hand; if that fails, a trained adult gives up to 5 abdominal thrusts.
4. Never put fingers blindly into a choking person''s mouth.

Recovery position and calling help:
1. An unconscious person who is breathing is placed on their side (recovery position) to keep the airway clear, while waiting for help.
2. Check breathing for up to 10 seconds; if not breathing normally, shout for an adult/emergency help and start chest compressions — hard and fast in the centre of the chest, about 100–120 per minute — if trained or willing, until help arrives.
3. Give clear information: where you are, what happened, how many people are hurt.
4. Do not move a person with a suspected neck/back injury unless in danger; if they are breathing, keep them still and monitor breathing instead of rolling them. Recovery-position practice is on a healthy partner or mannequin only, never on an injured classmate.'),
(9, 'Safety: road, fire and water safety; refusing harmful substances', '["9", "Safety: road, fire and water safety; refusing harmful substances", "Apply road/fire/water safety and refuse harmful substances", "Road-crossing practice; fire-drill discussion; refusal role-play", "Road-safety chart, fire-exit plan"]', '- **Week 9 — Safety: road, fire and water safety; refusing harmful substances:** Safety means preventing accidents and harm. Most accidents can be prevented by careful behaviour and obeying rules. Coverage: Road, fire and water; Refusing harmful substances. Activities: Road-crossing practice; fire-drill discussion; refusal role-play. Resources: Road-safety chart, fire-exit plan.', 'TOPIC: Safety: road, fire and water safety; refusing harmful substances

Meaning: Safety means preventing accidents and harm. Most accidents can be prevented by careful behaviour and obeying rules.

Road, fire and water:
1. Road: use crossings/pavements, stop, look right, left and right again, and listen, never run into the road, wear seat belts in vehicles.
2. Fire: never play with matches/fuel; leave by the nearest exit in a fire, do not use lifts, never re-enter a burning building.
3. Water: never swim alone or in unknown/flood water; obey lifeguard/adult instructions.
4. Electricity: never touch fallen wires or sockets with wet hands.

Refusing harmful substances:
1. Alcohol, cigarettes, tramadol and other drugs harm the growing body and brain.
2. Say no firmly, leave the place, and tell a trusted adult if offered harmful substances.
3. Medicines are taken only as prescribed/directed by health workers and adults.
4. True friends do not pressure others into danger.'),
(10, 'Revision and practical challenge', '["10", "Revision and practical challenge", "Show term learning", "Practical stations; health quiz games", "All term materials"]', '- **Week 10 — Revision and practical challenge:** Revision helps us remember and use what we learned in Physical and Health Education this term. Coverage: What we learned. Activities: Practical stations; health quiz games. Resources: All term materials.', 'TOPIC: Revision and practical challenge

Meaning: Revision helps us remember and use what we learned in Physical and Health Education this term.

What we learned:
1. Athletics, football, ball games, gymnastics, fitness and dance.
2. Nutrition, disease prevention and immunisation.
3. First aid and safety, including refusing harmful substances.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'physical-health-education', 'Physical and Health Education', 'physical-health', 5, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Athletics: sprinting, relay and hurdles awareness', '["1", "Athletics: sprinting, relay and hurdles awareness", "Use sprint start, relay baton exchange and safe hurdle technique over low obstacles", "Sprint/relay practice", "Batons, cones, low hurdles"]', '- **Week 1 — Athletics: sprinting, relay and hurdles awareness:** Start positions, baton exchange zone, hurdle rhythm, rules. Activities: Sprint/relay practice. Resources: Batons, cones, low hurdles.', 'TOPIC: Athletics: sprinting, relay and hurdles awareness

Meaning: Athletics includes track events (running) and field events (jumping and throwing).

Sprinting and relay:
1. Sprint start: ''On your marks, set, go'' — drive out low, then rise gradually.
2. Run tall, pump arms, land on the front of the foot.
3. Relay: the baton must change hands inside the exchange zone; the receiver looks forward and reaches back.
4. Dropping the baton: the runner who dropped it picks it up without blocking others.

Hurdles and safety:
1. Use low hurdles only, with teacher supervision.
2. Lead leg stretches over; trail leg comes round the side; land running.
3. Warm up, stretch, and cool down to prevent injury.
4. Wear suitable footwear; keep the track clear.'),
(2, 'Athletics: jumping and throwing', '["2", "Athletics: jumping and throwing", "Perform long jump/high jump basics and safe throwing technique", "Jump/throw practice", "Sand pit/mat, soft implements"]', '- **Week 2 — Athletics: jumping and throwing:** Approach, take-off, flight, landing; shot/javelin awareness with soft implements. Activities: Jump/throw practice. Resources: Sand pit/mat, soft implements.', 'TOPIC: Athletics: jumping and throwing

Meaning: Field events test how far or high an athlete can jump or throw.

Jumping:
1. Long jump: fast approach, take off from one foot at the board, land with both feet in the pit.
2. High jump (scissors style at this level): approach, take off, clear the bar, land safely on the mat.
3. Measure from the take-off board to the nearest landing mark.

Throwing and safety:
1. Throw only on the teacher''s signal, in one direction, with soft/light implements at this level.
2. Shot is pushed from the neck, not thrown like a ball.
3. Javelin (soft/foam training javelin at this level): hold high, pull back and throw over the shoulder on the teacher''s signal, in one direction only.
4. Never walk into the throwing/jumping area until told.
5. Retrieve implements by walking, carrying them safely.'),
(3, 'Football: skills, tactics and rules', '["3", "Football: skills, tactics and rules", "Pass, dribble, shoot; understand positions, offside simply and fair play", "Small-sided games", "Footballs, cones, bibs"]', '- **Week 3 — Football: skills, tactics and rules:** Passing, control, shooting, positions, throw-in, corner, goal kick, fouls. Activities: Small-sided games. Resources: Footballs, cones, bibs.', 'TOPIC: Football: skills, tactics and rules

Meaning: Football is a team game where players move the ball mainly with the feet to score in the opponent''s goal.

Skills and tactics:
1. Pass with the inside of the foot; control the ball with a soft first touch.
2. Move into space after passing; support the player with the ball.
3. Positions: goalkeeper, defenders, midfielders, forwards — each has a job.
4. Shoot low and to the corners for better chances.

Rules and fair play:
1. Throw-in when the ball crosses the side line; corner/goal kick at the ends.
2. Handball (except goalkeeper in the box), tripping and pushing are fouls.
3. Offside simply: an attacker must not wait behind the defence to receive the ball. [Simplify per school rules.]
4. Respect referees and opponents; no dangerous play.'),
(4, 'Net and invasion games: volleyball, handball and basketball basics', '["4", "Net and invasion games: volleyball, handball and basketball basics", "Use basic skills and rules of volleyball/handball/basketball", "Skill stations; small games", "Volleyballs, handballs, basketballs, hoops"]', '- **Week 4 — Net and invasion games: volleyball, handball and basketball basics:** Serve, dig, set; dribbling, passing, shooting; travelling/double dribble. Activities: Skill stations; small games. Resources: Volleyballs, handballs, basketballs, hoops.', 'TOPIC: Net and invasion games: volleyball, handball and basketball basics

Meaning: Net games send the ball over a net; invasion games move the ball into the opponent''s area to score.

Volleyball:
1. Serve underarm/overarm over the net into the opponent''s court.
2. Dig (forearm pass) and set (overhead pass) to a teammate; three touches maximum per side.
3. Rotate positions when your team wins back the serve.

Handball and basketball:
1. Handball: pass, dribble and shoot at goal — three steps only, then pass, dribble or shoot; hold the ball no more than three seconds; only the goalkeeper may stand in the goal area.
2. Basketball: dribble with one hand, pass (chest/bounce), shoot into the hoop.
3. Travelling (running with the ball) and double dribble are violations in basketball.
4. Defend without holding or pushing opponents.'),
(5, 'Fitness, traditional games and dance', '["5", "Fitness, traditional games and dance", "Build endurance, strength, flexibility; perform traditional games/dance movements", "Fitness circuit; traditional games", "Mats, ropes, music"]', '- **Week 5 — Fitness, traditional games and dance:** Components of fitness, FITT simply, traditional games, dance formations. Activities: Fitness circuit; traditional games. Resources: Mats, ropes, music.', 'TOPIC: Fitness, traditional games and dance

Meaning: Physical fitness is the ability to do daily work and play without getting too tired, with energy left for emergencies.

Components of fitness:
1. Endurance: heart/lungs keep going (running, skipping).
2. Strength: muscles push/pull/lift (press-ups, carrying).
3. Flexibility: joints bend freely (stretching).
4. Speed, agility and balance help in games and dance.
5. FITT helps plan exercise: Frequency (how often), Intensity (how hard), Time (how long), Type (kind of exercise).

Traditional games and dance:
1. Traditional games such as ayo/oware, ten-ten and suwe (hopscotch) build skill, counting and friendship. [Confirm local names.]
2. Dance movements follow rhythm, steps and formations (lines, circles, pairs).
3. Warm up before and cool down after vigorous activity.
4. Drink water and rest when needed.'),
(6, 'Food and nutrition: balanced diet for growth', '["6", "Food and nutrition: balanced diet for growth", "Plan balanced meals; explain nutrients and deficiency diseases simply", "Meal planning; food sorting", "Food charts, local food pictures"]', '- **Week 6 — Food and nutrition: balanced diet for growth:** Carbohydrates, proteins, fats, vitamins, minerals, water, fibre; kwashiorkor, anaemia, goitre awareness. Activities: Meal planning; food sorting. Resources: Food charts, local food pictures.', 'TOPIC: Food and nutrition: balanced diet for growth

Meaning: Nutrition is how food keeps the body growing, strong and healthy. A balanced diet contains all nutrient classes in right amounts.

Nutrient classes:
1. Carbohydrates (yam, rice, garri) give energy.
2. Proteins (beans, egg, fish, meat, milk) build and repair the body.
3. Fats/oils give concentrated energy and warmth; use in moderation.
4. Vitamins/minerals (fruits, vegetables) protect against disease; water and fibre aid digestion.

Deficiency and good habits:
1. Lack of protein can cause kwashiorkor; lack of iron can cause anaemia (weak blood); lack of iodine can cause goitre.
2. Eat varied local foods; wash fruits/vegetables; cook food well.
3. Limit sugary drinks and very salty/fatty snacks.
4. Eat breakfast before school for concentration.'),
(7, 'Personal health: hygiene, puberty and disease prevention', '["7", "Personal health: hygiene, puberty and disease prevention", "Practise hygiene; describe puberty changes respectfully; prevent common diseases", "Discussion; hygiene demonstrations", "Charts, soap/water"]', '- **Week 7 — Personal health: hygiene, puberty and disease prevention:** Body hygiene, menstruation hygiene awareness, immunisation, malaria/cholera prevention. Activities: Discussion; hygiene demonstrations. Resources: Charts, soap/water.', 'TOPIC: Personal health: hygiene, puberty and disease prevention

Meaning: Puberty is the stage when a child''s body begins to change towards adulthood, usually between about 9 and 14 years.

Hygiene and puberty changes:
1. Bathe daily, wash hands with soap, brush teeth, wear clean clothes; use deodorant/talc only as parents allow.
2. Puberty changes include growth spurt, body hair, voice deepening in boys, breast development and menstruation in girls.
3. Menstruation is normal: use clean pads/cloth, change regularly, wash hands, dispose of pads properly; tell a trusted female adult/teacher if in pain or worried.
4. These changes happen at different times for different children — do not tease anyone.

Preventing disease:
1. Immunisation protects against diseases such as measles, polio and tetanus.
2. Sleep under treated mosquito nets; clear stagnant water to prevent malaria.
3. Drink safe water, wash hands, use toilets properly to prevent cholera/typhoid.
4. Cover coughs/sneezes; stay home and seek care when seriously ill.'),
(8, 'First aid: bleeding, burns, choking and fractures', '["8", "First aid: bleeding, burns, choking and fractures", "Give simple first aid and get adult/medical help quickly", "Demonstrations with models; scenarios", "First-aid box, bandages, splints"]', '- **Week 8 — First aid: bleeding, burns, choking and fractures:** DRABC awareness simply, bleeding pressure, burns cooling, choking back blows awareness, fracture immobilisation. Activities: Demonstrations with models; scenarios. Resources: First-aid box, bandages, splints.', 'TOPIC: First aid: bleeding, burns, choking and fractures

Meaning: First aid is the first help given to an injured or sick person before medical care arrives.

General steps:
1. Stay calm, keep yourself safe, shout for an adult and call emergency help where available.
2. DRABC: D–Danger (keep safe), R–Response (shout and tap), A–Airway, B–Breathing, C–Circulation — an adult starts CPR if the person is not breathing. Check response and breathing; do not move a person with suspected neck/back injury unless in danger.
3. Keep the person warm and reassured; do not give food/drink to an unconscious person.

Common emergencies:
1. Bleeding: press firmly with clean cloth, raise the part if possible, bandage; seek care if heavy.
2. Burns: cool under clean running water for at least 10 minutes; cover loosely with clean cloth; do not apply toothpaste/oil.
3. Choking: encourage coughing; an adult gives up to five back blows between the shoulder blades, then abdominal thrusts (chest thrusts for a small child) if the object is not out — get help immediately.
4. Fracture: support/immobilise the part, do not straighten it, get medical help.'),
(9, 'Safety: road, water, fire, medicines and harmful substances', '["9", "Safety: road, water, fire, medicines and harmful substances", "Apply safety rules and refuse harmful substances", "Scenario discussion; safety posters", "Safety charts"]', '- **Week 9 — Safety: road, water, fire, medicines and harmful substances:** Road crossing, swimming supervision, fire escape, medicine/drug refusal, stranger/online safety link. Activities: Scenario discussion; safety posters. Resources: Safety charts.', 'TOPIC: Safety: road, water, fire, medicines and harmful substances

Meaning: Safety is behaving in ways that prevent injury to yourself and others.

Everyday safety:
1. Road: stop, look both ways, listen, cross at safe places; walk facing traffic where there is no pavement.
2. Water: never swim alone; obey lifeguards/teachers; do not dive into unknown water.
3. Fire: leave the building, do not go back for belongings, gather at the assembly point, call adults/fire service. Nigeria emergency number: 112 (fire: 199). [Confirm local numbers.]

Medicines and harmful substances:
1. Take medicine only from a parent/guardian/health worker, in the right dose.
2. Refuse cigarettes, alcohol and unknown drugs/substances; tell a trusted adult if offered.
3. Do not share personal information/photos with strangers online or offline.
4. Say no firmly, leave, and tell an adult — that is strength, not rudeness.'),
(10, 'Revision and practical challenge', '["10", "Revision and practical challenge", "Show term skills in athletics/games and health knowledge", "Practical circuit; quiz games", "All term equipment"]', '- **Week 10 — Revision and practical challenge:** Revision of Weeks 1–9. No new topic. Activities: Practical circuit; quiz games. Resources: All term equipment.', 'TOPIC: Revision and practical challenge

Meaning: Revision is practising learnt skills and knowledge until they are firm.

Revision areas:
1. Athletics, football and net/invasion games.
2. Fitness, traditional games and dance.
3. Nutrition, hygiene/puberty, first aid and safety.
4. JSS readiness: bring kit, follow rules, respect officials and teammates.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'pre-vocational-studies', 'Pre-Vocational Studies', 'pre-vocational', 10, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Vocations, tools and workshop safety', '["1", "Vocations, tools and workshop safety", "Name vocations/tools; state safety rules", "Tool matching; safety sorting", "Tool picture cards (real tools adult-handled)"]', '- **Week 1 — Vocations, tools and workshop safety:** Vocation meaning, examples, tools, safety and cleanliness. Activities: Tool matching; safety sorting. Resources: Tool picture cards (real tools adult-handled).', 'TOPIC: Vocations, tools and workshop safety

Meaning: Pre-vocational studies prepare us for useful work skills. A vocation is a job or trade a person does to earn a living and serve others.

Examples of vocations:
1. Farming, tailoring, carpentry, hairdressing, catering, welding, plumbing, electrical work, trading, teaching, nursing.

Tools:
1. Farmer: hoe, cutlass, watering can. Tailor: sewing machine, scissors, tape measure.
2. Carpenter: saw, hammer, plane, nails. Caterer: pots, stove, knife, chopping board.
3. Right tool for the job makes work safe and neat.

Safety:
1. Use tools only with adult guidance; sharp tools cut.
2. Keep work area clean; return tools after use.
3. Wash hands before and after practical work.'),
(2, 'Crop farming: planting and caring for crops', '["2", "Crop farming: planting and caring for crops", "Plant seeds; care for seedlings; name farm tools", "Planting maize/vegetables in school garden/cups", "Seeds, soil, cups, watering can"]', '- **Week 2 — Crop farming: planting and caring for crops:** Crop types, land preparation, planting, watering/weeding, harvest. Activities: Planting maize/vegetables in school garden/cups. Resources: Seeds, soil, cups, watering can.', 'TOPIC: Crop farming: planting and caring for crops

Meaning: Crop farming is growing plants for food and sale, e.g. maize, yam, cassava, vegetables and fruits.

Steps in crop farming:
1. Prepare land: clear weeds, loosen soil, make beds/heaps.
2. Plant good seeds at right spacing and depth.
3. Water regularly; weed to remove unwanted plants competing for food/light.
4. Protect from pests; harvest when mature.

Crops and seasons:
1. Rainy-season crops: maize, yam, cassava, pepper, okra.
2. Vegetables need frequent watering; dry-season farming uses irrigation.
3. Manure/compost feeds soil naturally.

Care and safety:
1. Wash hands after farm work; wear gloves/boots if available.
2. Cutlasses/hoes are sharp: adults guide their use.'),
(3, 'Animal husbandry: poultry keeping', '["3", "Animal husbandry: poultry keeping", "State poultry care: housing, feeding, health", "Poultry picture study; feed sorting", "Picture cards, feed samples"]', '- **Week 3 — Animal husbandry: poultry keeping:** Poultry types, housing, feeding, eggs/meat, disease prevention. Activities: Poultry picture study; feed sorting. Resources: Picture cards, feed samples.', 'TOPIC: Animal husbandry: poultry keeping

Meaning: Animal husbandry is rearing animals for food and income. Poultry are domestic birds: chickens, ducks, turkeys and guinea fowls.

Housing:
1. Dry, ventilated house/coop protects birds from rain, sun and predators.
2. Provide perches, laying nests and clean litter; clean regularly.

Feeding and water:
1. Feed grains/mash appropriate to age; give clean water always.
2. Chicks need warmth and starter feed; layers need calcium (oyster shell) for strong eggshells.

Health and products:
1. Vaccinate as veterinary officers advise; separate sick birds; report deaths.
2. Products: eggs, meat, feathers, manure for farms.
3. Wash hands after handling birds/eggs.'),
(4, 'Home economics: food preparation and kitchen hygiene', '["4", "Home economics: food preparation and kitchen hygiene", "Prepare simple food hygienically; state kitchen safety", "Making fruit salad/sandwich (no fire) or recipe ordering", "Fruits, bread, plates, soap, water"]', '- **Week 4 — Home economics: food preparation and kitchen hygiene:** Kitchen hygiene, simple food preparation, measuring, fire/knife safety. Activities: Making fruit salad/sandwich (no fire) or recipe ordering. Resources: Fruits, bread, plates, soap, water.', 'TOPIC: Home economics: food preparation and kitchen hygiene

Meaning: Home economics teaches skills for managing the home: food, clothing, cleanliness and family care.

Kitchen hygiene:
1. Wash hands, utensils and surfaces before cooking.
2. Wash fruits/vegetables; cover food from flies.
3. Store raw meat away from cooked food; refrigerate leftovers where possible.

Simple preparation:
1. Fruit salad: wash, peel (adult for knife), cut, mix, serve clean.
2. Sandwich: spread filling on bread, cut neatly.
3. Measure ingredients with cups/spoons for correct taste.

Safety:
1. Knives and fire/stoves are adult-guided only.
2. Turn pot handles inward; keep cloth away from flame.
3. Clean spills at once to prevent slipping.'),
(5, 'Needlework: sewing a button and simple stitches', '["5", "Needlework: sewing a button and simple stitches", "Thread needle; sew button; do running stitch", "Button sewing on cloth; running stitch practice", "Needles, thread, buttons, cloth pieces"]', '- **Week 5 — Needlework: sewing a button and simple stitches:** Sewing tools, threading, running stitch, button sewing, safety. Activities: Button sewing on cloth; running stitch practice. Resources: Needles, thread, buttons, cloth pieces.', 'TOPIC: Needlework: sewing a button and simple stitches

Meaning: Needlework is sewing cloth by hand or machine. It helps us mend clothes and make useful items.

Tools:
1. Needle, thread, scissors, tape measure, pins, thimble, cloth, buttons.

Simple stitches:
1. Running stitch: needle goes in-out-in-out in a line.
2. Back stitch is stronger for seams.
3. Knot thread at start and end so stitches hold.

Sewing a button:
1. Mark button position; thread needle and knot end.
2. Pass needle up/down through button holes several times.
3. Wrap thread under button to make shank; knot firmly at back.

Safety:
1. Keep needles in pincushion/box; never in mouth or clothes.
2. Scissors cut: carry closed, point down, adult guidance.'),
(6, 'Woodwork and paper craft: measuring and making', '["6", "Woodwork and paper craft: measuring and making", "Measure accurately; make simple craft item", "Making paper box/kite frame; measuring wood pieces", "Rulers, cardboard, glue, wood pieces (adult cut)"]', '- **Week 6 — Woodwork and paper craft: measuring and making:** Measuring/marking, simple joints idea, paper craft construction, tool safety. Activities: Making paper box/kite frame; measuring wood pieces. Resources: Rulers, cardboard, glue, wood pieces (adult cut).', 'TOPIC: Woodwork and paper craft: measuring and making

Meaning: Woodwork makes items from wood: stools, boxes, doors. Paper craft makes models, cards and decorations from paper/cardboard.

Measuring and marking:
1. Measure twice, cut once: accuracy saves materials.
2. Use ruler/tape and pencil to mark lines before cutting.
3. Adults cut wood with saws; pupils sand smooth and assemble with guidance.

Making a paper box:
1. Draw net of box on cardboard with ruler.
2. Cut on lines (scissors, adult guidance), fold on edges, glue flaps.
3. Decorate and label the finished box.

Care:
1. Sandpaper smooths rough wood; avoid splinters.
2. Clean work area; store tools safely.'),
(7, 'Business basics: buying, selling and records', '["7", "Business basics: buying, selling and records", "Calculate cost/profit simply; keep simple records", "Class shop role play; record book practice", "Play money, price cards, record book"]', '- **Week 7 — Business basics: buying, selling and records:** Trade, cost price, selling price, profit/loss, simple records, honest trading. Activities: Class shop role play; record book practice. Resources: Play money, price cards, record book.', 'TOPIC: Business basics: buying, selling and records

Meaning: Business is buying and selling goods or services to make profit and serve customers.

Key words:
1. Cost price: amount paid to buy goods. Selling price: amount customers pay.
2. Profit: selling price minus cost price when selling price is higher.
3. Loss: when selling price is lower than cost price.
4. Example: buy oranges for ₦500, sell for ₦700; profit = ₦200.

Records:
1. Write date, item, quantity, cost, sales and balance in a record book.
2. Records show if business is growing or losing money.

Honest trading:
1. Use correct measures; give correct change; do not sell spoiled goods.
2. Be polite to customers; keep shop clean.'),
(8, 'Waste, recycling and small enterprise ideas', '["8", "Waste, recycling and small enterprise ideas", "Sort waste; make useful item from waste; state enterprise ideas", "Waste sorting; bottle/tyre planter making", "Clean waste materials, soil, seedlings"]', '- **Week 8 — Waste, recycling and small enterprise ideas:** Waste types, reduce/reuse/recycle, turning waste to useful products, enterprise. Activities: Waste sorting; bottle/tyre planter making. Resources: Clean waste materials, soil, seedlings.', 'TOPIC: Waste, recycling and small enterprise ideas

Meaning: Waste is unwanted material. Recycling turns waste into new useful things and keeps environment clean.

Reduce, reuse, recycle:
1. Reduce: use less plastic; carry reusable bags/bottles.
2. Reuse: bottles as planters, tyres as flower pots, jars for storage.
3. Recycle: paper, metal, plastic and glass can be processed into new products.
4. Compost food/leaf waste into manure for farms.

Small enterprise ideas:
1. Selling seedlings, crafts, snacks (with adults), beadwork, printed cards.
2. Start small, keep records, price fairly, save profit.

Safety:
1. Wash waste materials; avoid sharp metal/glass and medical waste.
2. Adults handle cutting/burning; never burn plastic waste.'),
(9, 'Careers and skills for the future', '["9", "Careers and skills for the future", "Name careers and skills/education they need", "Career matching; skills discussion", "Career picture cards"]', '- **Week 9 — Careers and skills for the future:** Career awareness, skills (communication, teamwork, digital, craft), subjects link. Activities: Career matching; skills discussion. Resources: Career picture cards.', 'TOPIC: Careers and skills for the future

Meaning: A career is the work a person does over a long time. Good skills and education open many career doors.

Careers and preparation:
1. Teacher/nurse/doctor/engineer: strong school education and training.
2. Farmer/trader/artisan: practical skills, honesty and hard work.
3. Computer careers: digital literacy, mathematics and creativity.

Skills for every career:
1. Reading, writing, speaking clearly and listening.
2. Teamwork, punctuality, honesty and problem-solving.
3. Digital skills and willingness to keep learning.

Choosing wisely:
1. Know your interests and strengths; ask adults about careers.
2. All honest work is dignified; respect every worker.'),
(10, 'Revision and practical project', '["10", "Revision and practical project", "Show term skills in a project", "Practical project exhibition", "All term materials"]', '- **Week 10 — Revision and practical project:** Revision of Weeks 1–9 with a chosen practical project. No new topic. Activities: Practical project exhibition. Resources: All term materials.', 'TOPIC: Revision and practical project

Meaning: A practical project uses skills learned to make or do something useful.

What we learned:
1. Vocations/tools/safety; crop farming and poultry.
2. Food preparation, needlework, wood/paper craft.
3. Business records, recycling/enterprise, careers.

Project ideas:
1. School garden bed, sewn item, paper craft, recycled planter, class shop records.
2. Present project: what it is, materials, steps, cost and use.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'pre-vocational-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'pre-vocational-studies', 'Pre-Vocational Studies', 'pre-vocational', 10, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Workshop safety, tools and tool care', '["1", "Workshop safety, tools and tool care", "Identify tools, use them safely and care for them", "Tool identification; safety-rule sorting; tool-care practice", "Hand tools (demonstration), safety chart, protective gear samples"]', '- **Week 1 — Workshop safety, tools and tool care:** Pre-vocational studies teach practical skills for work and daily life. A workshop is a place where things are made/repaired with tools; safety rules prevent injuries. Coverage: Tools and their uses; Safety and care. Activities: Tool identification; safety-rule sorting; tool-care practice. Resources: Hand tools (demonstration), safety chart, protective gear samples.', 'TOPIC: Workshop safety, tools and tool care

Meaning: Pre-vocational studies teach practical skills for work and daily life. A workshop is a place where things are made/repaired with tools; safety rules prevent injuries.

Tools and their uses:
1. Measuring/marking: tape measure, ruler, try square, marking gauge.
2. Cutting: saw, scissors, craft knife (adult-supervised), wire cutters.
3. Holding/joining: hammer, screwdriver, spanner, pliers, vice/clamp, glue.
4. Agriculture/home tools: hoe, cutlass (adult-supervised), watering can, sewing needle/machine.

Safety and care:
1. Wear suitable clothing/eye protection; tie back hair/jewellery; keep work area tidy.
2. Use the right tool for the job, cut away from the body, carry sharp tools point-down and pass handle-first.
3. Clean, dry and store tools properly; oil metal parts lightly to prevent rust; report damaged tools.
4. First aid box and adult supervision are required for practical work.'),
(2, 'Crop production: soil fertility, pests and organic methods', '["2", "Crop production: soil fertility, pests and organic methods", "Improve soil fertility and control pests safely/organically", "Compost making; school garden planting/weeding", "Seeds/seedlings, compost materials, watering cans, garden tools"]', '- **Week 2 — Crop production: soil fertility, pests and organic methods:** Crop production is growing plants for food/income. Soil fertility is how well soil supplies nutrients and water for healthy growth. Coverage: Soil fertility; Pests, diseases and organic control. Activities: Compost making; school garden planting/weeding. Resources: Seeds/seedlings, compost materials, watering cans, garden tools.', 'TOPIC: Crop production: soil fertility, pests and organic methods

Meaning: Crop production is growing plants for food/income. Soil fertility is how well soil supplies nutrients and water for healthy growth.

Soil fertility:
1. Plants need nitrogen, phosphorus, potassium and other nutrients from soil.
2. Compost/manure adds nutrients and improves soil texture; cover crops and mulching protect soil.
3. Crop rotation (changing crops each season) rests soil and reduces pests/diseases.
4. Fertilisers must be used in correct amounts; excess pollutes water and wastes money.

Pests, diseases and organic control:
1. Pests (insects, birds, rodents) and diseases reduce yield; inspect crops regularly.
2. Organic methods: hand-picking pests, neem/ash preparations (adult guidance), traps, resistant varieties, clean farm tools.
3. Remove diseased plants, space crops for air flow, and avoid wetting leaves late in the day.
4. Chemical pesticides are poisonous: only trained adults handle them, following label instructions.'),
(3, 'Animal husbandry: poultry records, goats and fish keeping', '["3", "Animal husbandry: poultry records, goats and fish keeping", "Keep simple livestock records and explain goat/fish care", "Poultry record keeping; visiting/discussing goat/fish units", "Record book samples, pictures of poultry/goat/fish units"]', '- **Week 3 — Animal husbandry: poultry records, goats and fish keeping:** Animal husbandry is rearing animals for food/income. Good records show feeding, health, production, sales and profit/loss. Coverage: Poultry records and care; Goats and fish. Activities: Poultry record keeping; visiting/discussing goat/fish units. Resources: Record book samples, pictures of poultry/goat/fish units.', 'TOPIC: Animal husbandry: poultry records, goats and fish keeping

Meaning: Animal husbandry is rearing animals for food/income. Good records show feeding, health, production, sales and profit/loss.

Poultry records and care:
1. Records: number of birds, feed bought/used, eggs collected, deaths, medicines/vaccines, sales.
2. Layers need calcium for shells; broilers need protein feed for growth; clean water always.
3. Vaccination, clean housing, ventilation and separating sick birds prevent disease.
4. Wash hands after handling animals/manure; cook eggs/meat thoroughly.

Goats and fish:
1. Goats need shelter, grazing/browse, clean water, salt lick and deworming/vaccination as advised by veterinary workers.
2. Fish ponds/tanks need clean oxygenated water, correct stocking, feeding and protection from predators/theft.
3. Catfish and tilapia are common farmed fish in Nigeria.
4. Animal welfare: enough space, food, water and humane handling; report sick animals to adults/vets.'),
(4, 'Food and nutrition: preservation, cooking and food safety', '["4", "Food and nutrition: preservation, cooking and food safety", "Preserve foods and cook safely/hygienically", "Food preservation demonstrations; simple cooking practical (supervised)", "Food samples, cooking utensils, preservation containers"]', '- **Week 4 — Food and nutrition: preservation, cooking and food safety:** Food preservation slows spoilage so food lasts longer. Food safety prevents food poisoning from germs, chemicals and dirt. Coverage: Preservation methods; Cooking and food safety. Activities: Food preservation demonstrations; simple cooking practical (supervised). Resources: Food samples, cooking utensils, preservation containers.', 'TOPIC: Food and nutrition: preservation, cooking and food safety

Meaning: Food preservation slows spoilage so food lasts longer. Food safety prevents food poisoning from germs, chemicals and dirt.

Preservation methods:
1. Drying/smoking: fish, meat, pepper, vegetables lose water so germs grow slowly.
2. Salting, fermenting (e.g. garri, ogiri, yoghurt) and pickling preserve by salt/acid.
3. Refrigeration/freezing slows germs; keep raw meat separate from ready foods.
4. Canning/bottling (adult-led — hot water/steam) and airtight storage protect from air, insects and moisture; label with dates.

Cooking and food safety:
1. Wash hands, utensils and raw foods; keep kitchen clean and waste covered.
2. Cook foods thoroughly, serve hot, refrigerate leftovers promptly and reheat well.
3. Use knives/fire/gas safely with adult supervision; turn pot handles inward.
4. Balanced meals combine energy, body-building and protective foods (see PHE nutrition).'),
(5, 'Needlework: measuring, cutting, hemming and making an item', '["5", "Needlework: measuring, cutting, hemming and making an item", "Measure, cut, hem and finish a simple sewn item", "Making a handkerchief/apron/book cover with hems", "Fabric, tape measures, scissors, needles/thread, pins, sewing machine demonstration"]', '- **Week 5 — Needlework: measuring, cutting, hemming and making an item:** Needlework is sewing cloth to make/repair items. Accurate measuring and neat hemming make items fit and last. Coverage: Measuring and cutting; Hemming and finishing. Activities: Making a handkerchief/apron/book cover with hems. Resources: Fabric, tape measures, scissors, needles/thread, pins, sewing machine demonstration.', 'TOPIC: Needlework: measuring, cutting, hemming and making an item

Meaning: Needlework is sewing cloth to make/repair items. Accurate measuring and neat hemming make items fit and last.

Measuring and cutting:
1. Measure twice, cut once: use tape measure and chalk/pins to mark lines.
2. Cut on a flat table with sharp fabric scissors, keeping fingers away from blades.
3. Leave seam/hem allowance (extra cloth) beyond the finished size.
4. The lengthwise grain (warp) runs along the selvedge; place pattern pieces on it so items hang straight.

Hemming and finishing:
1. Fold hem twice to hide raw edge, pin, then sew with running/hemming stitch or machine.
2. Back stitch strengthens seams; press finished item with iron (adult-supervised).
3. Attach buttons/hooks neatly; trim loose threads.
4. Needles/pins counted out and in; never sew with needle in mouth or leave in chairs.'),
(6, 'Woodwork and craft: joints, measuring and finishing', '["6", "Woodwork and craft: joints, measuring and finishing", "Measure, cut (supervised), join and finish a simple wooden/craft item", "Making a simple frame/box/plant label with joints and finishing", "Soft wood/cardboard, saws (supervised), hammer/nails, glue, sandpaper, paint"]', '- **Week 6 — Woodwork and craft: joints, measuring and finishing:** Woodwork is making items from wood. Joints connect pieces of wood strongly; finishing protects and beautifies the item. Coverage: Measuring and joints; Finishing and safety. Activities: Making a simple frame/box/plant label with joints and finishing. Resources: Soft wood/cardboard, saws (supervised), hammer/nails, glue, sandpaper, paint.', 'TOPIC: Woodwork and craft: joints, measuring and finishing

Meaning: Woodwork is making items from wood. Joints connect pieces of wood strongly; finishing protects and beautifies the item.

Measuring and joints:
1. Measure/mark accurately with tape, ruler and try square before cutting.
2. Butt joint: ends joined with nails/glue (simple, weaker).
3. Lap joint: overlapping pieces joined for more strength; mortise-and-tenon is a stronger joint made by skilled workers.
4. Pilot holes prevent wood splitting when nailing/screwing near ends.

Finishing and safety:
1. Sand smooth with sandpaper along the grain; remove dust before painting/varnishing.
2. Paint/varnish protects wood from moisture/insects; work in ventilated areas.
3. Saws/hammers used only as directed, with eye protection and secure clamping.
4. Clean workshop, store tools, dispose of offcuts/nails safely.'),
(7, 'Business: costing, pricing, profit and simple records', '["7", "Business: costing, pricing, profit and simple records", "Cost a product, set price and keep simple business records", "Costing a class product; record-book practice", "Record books, calculators, sample products/prices"]', '- **Week 7 — Business: costing, pricing, profit and simple records:** A business provides goods/services for profit. Costing adds all expenses of making/selling a product so price can be set wisely. Coverage: Costing and pricing; Simple records. Activities: Costing a class product; record-book practice. Resources: Record books, calculators, sample products/prices.', 'TOPIC: Business: costing, pricing, profit and simple records

Meaning: A business provides goods/services for profit. Costing adds all expenses of making/selling a product so price can be set wisely.

Costing and pricing:
1. Costs include materials, transport, packaging, labour/time and overheads (rent, electricity).
2. Selling price = total cost + profit; too high loses customers, too low loses money.
3. Profit = selling price − total cost; loss occurs when cost is higher than price.
4. Market research asks customers what they need and what prices competitors charge.

Simple records:
1. Record date, item, quantity, cost, sales and balance in a cash/record book.
2. Keep receipts/invoices; separate business money from personal money.
3. Stock records show goods bought, sold and remaining.
4. Honest records help get loans, pay tax and plan growth.'),
(8, 'Recycling, enterprise ideas and selling safely', '["8", "Recycling, enterprise ideas and selling safely", "Turn waste into useful products and sell safely/ethically", "Recycled-product making; enterprise pitch practice", "Clean recycled materials, glue, paints, tools"]', '- **Week 8 — Recycling, enterprise ideas and selling safely:** Recycling turns waste materials into new useful products. Enterprise ideas solve problems for customers in honest, profitable ways. Coverage: Recycling and upcycling; Selling safely and ethically. Activities: Recycled-product making; enterprise pitch practice. Resources: Clean recycled materials, glue, paints, tools.', 'TOPIC: Recycling, enterprise ideas and selling safely

Meaning: Recycling turns waste materials into new useful products. Enterprise ideas solve problems for customers in honest, profitable ways.

Recycling and upcycling:
1. Sort waste: plastic, paper, metal, glass, organic; compost organic waste.
2. Upcycle bottles/tins/fabric scraps into planters, pen holders, bags and decorations.
3. Clean materials thoroughly; avoid sharp/rusty/chemical containers.
4. Recycling saves resources, reduces pollution and can earn income.

Selling safely and ethically:
1. Describe products honestly; no false claims, fake goods or cheating measures.
2. Sell with adult permission in safe places; keep money records and receipts.
3. Online selling needs adult accounts/supervision; never share personal details or meet buyers alone.
4. Customer care: politeness, quality, fair prices and handling complaints calmly.'),
(9, 'Careers: pathways, skills and subject choices', '["9", "Careers: pathways, skills and subject choices", "Explore careers, required skills/subjects and work values", "Career talks/profiles; skills self-assessment", "Career picture cards, subject-choice chart"]', '- **Week 9 — Careers: pathways, skills and subject choices:** A career is work a person trains for and does over time. Pathways include secondary school, technical/vocational training, apprenticeships, polytechnics and universities. Coverage: Career families (examples); Skills and values. Activities: Career talks/profiles; skills self-assessment. Resources: Career picture cards, subject-choice chart.', 'TOPIC: Careers: pathways, skills and subject choices

Meaning: A career is work a person trains for and does over time. Pathways include secondary school, technical/vocational training, apprenticeships, polytechnics and universities.

Career families (examples):
1. Health: doctor, nurse, pharmacist, laboratory scientist (science subjects).
2. Technical: engineer, electrician, mechanic, builder, computer technician (maths/science/technical drawing).
3. Business/office: accountant, banker, marketer, entrepreneur (maths, English, commerce/accounting later).
4. Creative/agriculture: artist, musician, fashion designer, farmer. Services/professions: chef, teacher, lawyer, journalist.

Skills and values:
1. Literacy, numeracy, digital skills, communication, teamwork and problem-solving help every career.
2. Choose subjects by interest/ability and career needs; ask counsellors/teachers/parents.
3. Work values: honesty, punctuality, diligence, respect and continuous learning.
4. No honest work is shameful; skills learned now build future choices.'),
(10, 'Revision and practical project', '["10", "Revision and practical project", "Show term learning in a practical project", "Practical project: garden, sewn/craft item, recycled product or business plan", "All term materials"]', '- **Week 10 — Revision and practical project:** Revision helps us remember and use what we learned in Pre-Vocational Studies this term. Coverage: What we learned. Activities: Practical project: garden, sewn/craft item, recycled product or business plan. Resources: All term materials.', 'TOPIC: Revision and practical project

Meaning: Revision helps us remember and use what we learned in Pre-Vocational Studies this term.

What we learned:
1. Workshop safety/tools, crop production and animal husbandry.
2. Food preservation/cooking, needlework and woodwork/craft.
3. Business costing/records, recycling/enterprise, selling safely and careers.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'pre-vocational-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'pre-vocational-studies', 'Pre-Vocational Studies', 'pre-vocational', 10, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '["[Vet local practice.]"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Vocations, trade pathways and workplace safety', '["1", "Vocations, trade pathways and workplace safety", "Identify vocations/JSS trade pathways; apply safety and workers'' responsibilities", "Career matching; safety audit", "Career cards, safety chart"]', '- **Week 1 — Vocations, trade pathways and workplace safety:** Vocations, trade subjects awareness, PPE, hazards, rights/responsibilities. Activities: Career matching; safety audit. Resources: Career cards, safety chart.', 'TOPIC: Vocations, trade pathways and workplace safety

Meaning: A vocation is work a person is trained to do. Pre-vocational studies prepare pupils with practical skills for future trades and enterprise.

Vocations and pathways:
1. Examples: farming, tailoring, carpentry, catering, ICT, electrical work, hairdressing, mechanics.
2. JSS offers trade/entrepreneurship subjects; choose by interest, ability and guidance. [Confirm school offerings.]
3. Skills, honesty and further training matter in every vocation.

Safety at work:
1. Wear protective equipment (gloves, apron, goggles) where required.
2. Keep tools sharp/clean/stored; report hazards; know first aid/fire points.
3. Workers have rights to safety/fair pay and duties to work honestly and carefully.'),
(2, 'Crop production: soil, planting and pest control', '["2", "Crop production: soil, planting and pest control", "Prepare soil, plant/care for crops, control pests safely", "School garden practical", "Seeds, watering cans, simple tools (supervised)"]', '- **Week 2 — Crop production: soil, planting and pest control:** Soil types, nursery, transplanting, spacing, weeding, organic pest control, harvesting. Activities: School garden practical. Resources: Seeds, watering cans, simple tools (supervised).', 'TOPIC: Crop production: soil, planting and pest control

Meaning: Crop production is growing plants for food, income or other uses.

Soil and planting:
1. Loamy soil, rich in humus, suits most crops; sandy drains fast, clay holds water.
2. Prepare beds, add compost/manure, sow seeds at right depth/spacing, water gently.
3. Transplant seedlings in cool hours; mulch to conserve moisture and reduce weeds.

Care and harvest:
1. Weed, stake climbing crops, and scout for pests/diseases early.
2. Prefer safe methods: hand-picking pests, neem/ash awareness, crop rotation; chemicals only by trained adults.
3. Harvest at maturity, handle gently, record yield and sales/use.'),
(3, 'Animal husbandry: poultry and records', '["3", "Animal husbandry: poultry and records", "Explain poultry housing, feeding, health and record keeping", "Poultry visit/model; record exercise", "Charts, record book"]', '- **Week 3 — Animal husbandry: poultry and records:** Housing, breeds awareness, feed/water, vaccination, hygiene, records, profit. Activities: Poultry visit/model; record exercise. Resources: Charts, record book.', 'TOPIC: Animal husbandry: poultry and records

Meaning: Animal husbandry is rearing animals for food, income and other products with proper care.

Poultry care:
1. Housing must be dry, ventilated, secure from predators, with perches/nest boxes and clean litter.
2. Provide balanced feed and clean water always; chicks need warmth and starter feed.
3. Vaccinate/deworm as veterinary officers advise; isolate sick birds and seek help.

Records and welfare:
1. Record feed, eggs, deaths, sales and expenses to know profit/loss.
2. Handle birds gently; wash hands after handling animals/manure.
3. Other options include fish, snail, rabbit and goat rearing — choose by space, feed and market.'),
(4, 'Food: preservation, meal planning and kitchen safety', '["4", "Food: preservation, meal planning and kitchen safety", "Preserve foods simply; plan balanced meals; apply kitchen safety/hygiene", "Food preservation demo; meal planning", "Local foods, charts"]', '- **Week 4 — Food: preservation, meal planning and kitchen safety:** Drying, smoking, salting, refrigeration awareness, balanced meals, burns/cuts prevention. Activities: Food preservation demo; meal planning. Resources: Local foods, charts.', 'TOPIC: Food: preservation, meal planning and kitchen safety

Meaning: Food preservation is treating food so it keeps longer without spoiling.

Preservation methods:
1. Drying removes water (fish, pepper, grains); smoking adds heat/flavour and dries fish/meat.
2. Salting, fermenting (e.g. iru, ogiri awareness) and refrigeration/freezing slow spoilage. [Confirm local examples.]
3. Store preserved food in clean, dry, sealed containers away from pests.

Meals and safety:
1. Plan meals with energy, body-building and protective foods within budget.
2. Wash hands/utensils, cook thoroughly, keep raw/cooked foods separate.
3. Knives/hot oil/fire only with adult supervision; turn pot handles inward; know burn first aid.'),
(5, 'Needlework: measuring, pattern and garment repair', '["5", "Needlework: measuring, pattern and garment repair", "Take body measurements, use simple pattern, sew/repair garments", "Measuring; sewing practical (supervised needles)", "Tape measures, fabric, needles/thread (supervised)"]', '- **Week 5 — Needlework: measuring, pattern and garment repair:** Measurements, pattern symbols awareness, seams, hemming, buttons, ironing safety. Activities: Measuring; sewing practical (supervised needles). Resources: Tape measures, fabric, needles/thread (supervised).', 'TOPIC: Needlework: measuring, pattern and garment repair

Meaning: Needlework is sewing cloth to make or repair garments and household items.

Measuring and pattern:
1. Measure chest/waist/hip/length accurately with tape, recording in cm.
2. A pattern is a template for cutting fabric pieces; add seam allowance before cutting.
3. Lay pattern on fabric grain correctly; pin before cutting; scissors supervised.

Sewing and finishing:
1. Stitches: running, back stitch for strength, hemming stitch for edges.
2. Sew buttons firmly; repair tears promptly to extend garment life.
3. Press finished work; iron safety — adult supervision, never leave iron unattended.'),
(6, 'Woodwork and craft production: measuring, joining and finishing', '["6", "Woodwork and craft production: measuring, joining and finishing", "Measure/mark/cut safely (supervised), join and finish a simple product", "Product making", "Wood/cardboard, ruler, glue, sandpaper; saws teacher-handled"]', '- **Week 6 — Woodwork and craft production: measuring, joining and finishing:** Measuring, marking, cutting, joining (nails/screws/glue awareness), sanding, varnish/paint finishing. Activities: Product making. Resources: Wood/cardboard, ruler, glue, sandpaper; saws teacher-handled.', 'TOPIC: Woodwork and craft production: measuring, joining and finishing

Meaning: Woodwork is making useful articles from wood using measuring, cutting, joining and finishing skills.

Measuring and making:
1. Measure twice, mark clearly, cut once — accuracy prevents waste.
2. Join with glue/nails/screws as suitable; check squareness and strength.
3. Sand smooth, then paint/varnish for beauty and protection; ventilate and supervise finishes.

Safety and quality:
1. Saws/chisels/drills only with trained adult supervision and protective equipment.
2. Clamp work securely; keep hands away from blades; tidy shavings.
3. Quality work is accurate, strong, neat and fit for purpose.'),
(7, 'Business basics: records, profit and customer care', '["7", "Business basics: records, profit and customer care", "Keep simple business records; calculate profit/loss; serve customers well", "Mock shop; record exercise", "Record book, play money"]', '- **Week 7 — Business basics: records, profit and customer care:** Capital, cost price, selling price, profit/loss, receipts, customer care, honesty. Activities: Mock shop; record exercise. Resources: Record book, play money.', 'TOPIC: Business basics: records, profit and customer care

Meaning: Business is buying/producing goods or services to sell for profit while serving customers honestly.

Records and profit:
1. Record date, item, quantity, cost, sales and balance daily.
2. Profit = selling price − cost price (including transport/materials). Loss is the opposite.
3. Example: buy 10 pens at ₦100 each (₦1,000), sell at ₦150 each (₦1,500): profit ₦500 before other costs.
4. Keep business money separate from personal money.

Customer care:
1. Greet politely, listen, give correct change/receipts, handle complaints calmly.
2. Honest weights/prices and quality goods build repeat customers.
3. Advertise truthfully; never deceive buyers.'),
(8, 'Entrepreneurship: business plan, recycling enterprise and digital selling safety', '["8", "Entrepreneurship: business plan, recycling enterprise and digital selling safety", "Draft simple business plan; turn waste to value; sell online safely with adults", "Business plan workshop", "Plan template, recycled materials"]', '- **Week 8 — Entrepreneurship: business plan, recycling enterprise and digital selling safety:** Business idea, market, costs, pricing, recycling products, online safety. Activities: Business plan workshop. Resources: Plan template, recycled materials.', 'TOPIC: Entrepreneurship: business plan, recycling enterprise and digital selling safety

Meaning: Entrepreneurship is identifying an opportunity, organising resources and taking calculated risk to create value/profit.

Simple business plan:
1. Idea/product, customers, competitors, materials/equipment needed.
2. Start-up and running costs, price, expected sales/profit, risks and solutions.
3. Start small, test, keep records, improve from feedback.

Recycling and digital safety:
1. Waste such as plastic, paper, fabric scraps can become bags, mats, cards and other products.
2. Clean/sort materials safely; avoid hazardous waste.
3. Online selling only through adults/school-approved accounts; never share personal/bank details with strangers.'),
(9, 'Career guidance and JSS transition skills', '["9", "Career guidance and JSS transition skills", "Set goals, choose subjects wisely, build study/portfolio habits", "Goal setting; guidance discussion", "Goal sheets, portfolio folders"]', '- **Week 9 — Career guidance and JSS transition skills:** Interests/abilities, subject choice, study skills, portfolio, interview manners awareness. Activities: Goal setting; guidance discussion. Resources: Goal sheets, portfolio folders.', 'TOPIC: Career guidance and JSS transition skills

Meaning: Career guidance helps pupils understand themselves and choose education/work pathways wisely.

Knowing yourself:
1. Interests (what you enjoy), abilities (what you do well) and values guide choices.
2. Ask parents/teachers/counsellors; visit workplaces where possible.
3. No honest work is shameful; skill + character bring success.

Transition skills:
1. Keep portfolio of best work, certificates and records.
2. Study timetable, note-taking, revision and asking questions prepare for JSS.
3. Punctuality, neatness, politeness and honesty impress teachers/employers.'),
(10, 'Revision and practical project', '["10", "Revision and practical project", "Complete a practical project applying term skills", "Project production/showcase", "All term tools/materials"]', '- **Week 10 — Revision and practical project:** Revision of Weeks 1–9 through project. No new topic. Activities: Project production/showcase. Resources: All term tools/materials.', 'TOPIC: Revision and practical project

Meaning: A practical project applies learnt skills to make a useful product or provide a service.

Project steps:
1. Choose product/service, plan materials/costs/time, assign roles.
2. Produce safely, check quality, calculate cost/price.
3. Present/exhibit, explain process and lessons, keep records.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'pre-vocational-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'social-citizenship-studies', 'Social and Citizenship Studies', 'social-citizenship', 8, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Duties and responsibilities', '["1", "Duties and responsibilities", "Meaning; duties at home; duties in school", "Say what a duty is; name duties at home and in school", "Picture talk; mime a duty", "Picture cards of home/school duties"]', '- **Week 1 — Duties and responsibilities:** Subtopics: Meaning; duties at home; duties in school. Objectives: Say what a duty is; name duties at home and in school. Activities: Picture talk; mime a duty. Resources: Picture cards of home/school duties.', 'TOPIC: Duties and Responsibilities

Meaning: A duty is a good job we should do. A responsibility is a duty we must take care of. Every child has duties at home and in school.

Examples of Duties at Home:
1. Brush my teeth and take my bath.
2. Dress neatly for school.
3. Eat my food well.
4. Pack my toys away after playing.
5. Help to sweep or tidy small places.
6. Obey my parents and elders.
7. Do my homework.

Examples of Duties in School:
1. Come to school on time.
2. Listen to my teacher.
3. Do my class work and homework.
4. Keep my books and bag tidy.
5. Play gently with my friends.
6. Keep my classroom clean.

Importance of Doing Our Duties:
1. Our home and school become neat and happy.
2. Adults trust us.
3. We learn to take care of ourselves.
4. We grow to be good citizens. A citizen is a person who belongs to a country.'),
(2, 'Good values: honesty', '["2", "Good values: honesty", "Meaning; examples; importance", "Say what honesty is; give examples", "Story time; honest/not-honest sorting", "Story/picture cards"]', '- **Week 2 — Good values: honesty:** Subtopics: Meaning; examples; importance. Objectives: Say what honesty is; give examples. Activities: Story time; honest/not-honest sorting. Resources: Story/picture cards.', 'TOPIC: Honesty

Meaning: Honesty means telling the truth and doing the right thing. An honest child does not lie, steal or cheat.

Examples of Honesty:
1. I tell the truth about what I did.
2. I say sorry when I make a mistake.
3. I return a pencil that is not mine.
4. I do my own work. I do not copy my friend''s work.
5. I give money I find to an adult.
6. I keep my promise.

Examples of Dishonesty:
1. Lying — saying what is not true.
2. Stealing — taking what is not mine.
3. Cheating — copying another person''s work.
4. Hiding a mistake and blaming another person.

Importance of Honesty:
1. People trust an honest child.
2. Honesty keeps our heart clean and happy.
3. Honesty helps our class and country to grow well.'),
(3, 'Good values: respect', '["3", "Good values: respect", "Meaning; respect for elders, teachers, friends; greetings", "Say what respect is; greet respectfully", "Greeting practice; picture talk", "Picture cards"]', '- **Week 3 — Good values: respect:** Subtopics: Meaning; respect for elders, teachers, friends; greetings. Objectives: Say what respect is; greet respectfully. Activities: Greeting practice; picture talk. Resources: Picture cards.', 'TOPIC: Respect

Meaning: Respect means treating people and things in a good and careful way. We respect elders, teachers, friends and other people''s things.

Ways to Show Respect:
1. Greet elders, teachers and visitors politely.
2. Say “please”, “thank you” and “sorry”.
3. Listen when another person is talking.
4. Do not shout at elders or teachers.
5. Do not laugh at another person''s language, dress or food.
6. Take care of other people''s books and toys.
7. Wait for my turn.

Examples of Respectful Greetings and Polite Words:
1. “Good morning, Ma.”
2. “Good afternoon, Sir.”
3. “Thank you very much.”
4. “Please, may I go out?”
5. “I am sorry.”

Importance of Respect:
1. Respect makes people happy.
2. Respect helps us live in peace.
3. People respect a child who respects others.'),
(4, 'Good values: cooperation', '["4", "Good values: cooperation", "Meaning; examples at home/school; importance", "Say what cooperation is; work together in a task", "Group tidy-up/building task", "Blocks, classroom items"]', '- **Week 4 — Good values: cooperation:** Subtopics: Meaning; examples at home/school; importance. Objectives: Say what cooperation is; work together in a task. Activities: Group tidy-up/building task. Resources: Blocks, classroom items.', 'TOPIC: Cooperation

Meaning: Cooperation means working together with other people to do a job well. When we cooperate, we help one another.

Examples of Cooperation at Home:
1. We tidy the room together.
2. We carry small things together.
3. We help to set the table.
4. We play together without fighting.

Examples of Cooperation in School:
1. We clean the classroom together.
2. We build with blocks together.
3. We sing and clap together.
4. We share crayons and take turns.
5. We help a friend who falls down.

Importance of Cooperation:
1. Work finishes faster.
2. Work becomes easier.
3. We make good friends.
4. Our class and home become happy.

Note: Cooperation is not fighting over toys. Cooperation is sharing, helping and taking turns.'),
(5, 'Rules and regulations', '["5", "Rules and regulations", "Meaning; school rules; importance", "Name school rules; say why rules help", "Rule picture match", "School rules chart/pictures"]', '- **Week 5 — Rules and regulations:** Subtopics: Meaning; school rules; importance. Objectives: Name school rules; say why rules help. Activities: Rule picture match. Resources: School rules chart/pictures.', 'TOPIC: Rules and Regulations

Meaning: A rule is an instruction that tells us what to do and what not to do. Regulations are rules for a place, like our school. Rules keep us safe and help us learn.

Examples of School Rules:
1. Come to school on time.
2. Wear the correct school uniform.
3. Listen to the teacher.
4. Raise my hand before I talk in class.
5. Do not fight or push.
6. Do not run in the classroom.
7. Keep the classroom and toilet clean.
8. Take care of school books and chairs.
9. Do not go out of the school gate alone.

Examples of Rules at Home:
1. Wash my hands before eating.
2. Do not play with fire or sharp things.
3. Sleep early at night.
4. Obey my parents and elders.

Importance of Rules:
1. Rules keep us safe.
2. Rules help us learn well.
3. Rules help us live in peace with others.
4. Rules make our school neat and happy.'),
(6, 'Cleanliness of the environment', '["6", "Cleanliness of the environment", "Meaning; clean home/classroom; handwashing", "Name ways to keep places clean; wash hands well", "Tidy classroom; handwashing practice", "Soap, water, bin, broom (adult use)"]', '- **Week 6 — Cleanliness of the environment:** Subtopics: Meaning; clean home/classroom; handwashing. Objectives: Name ways to keep places clean; wash hands well. Activities: Tidy classroom; handwashing practice. Resources: Soap, water, bin, broom (adult use).', 'TOPIC: Cleanliness of the Environment

Meaning: The environment is everything around us — our home, school, street, trees, water and air. Cleanliness means keeping ourselves and our environment clean.

Ways to Keep Ourselves Clean:
1. Take my bath every day.
2. Brush my teeth morning and night.
3. Wash my hands with soap and water.
4. Cut my nails short.
5. Wear clean clothes and uniform.

When to Wash Our Hands:
1. Before eating.
2. After using the toilet.
3. After playing outside.
4. After coughing or sneezing into my hands.
5. After touching dirty things.

Ways to Keep Our Environment Clean:
1. Throw rubbish in the dustbin.
2. Sweep the floor and compound.
3. Clean the toilet and bathroom.
4. Wash plates and cups after eating.
5. Do not throw dirt on the floor or in the gutter.
6. Keep water covered.

Importance of Cleanliness:
1. Cleanliness keeps germs away. Germs are tiny things that can make us sick.
2. A clean place smells good.
3. Cleanliness keeps us healthy and strong.'),
(7, 'Care of the environment', '["7", "Care of the environment", "Meaning; trees, water, animals; not littering", "Name ways to care for nature", "Plant/water a seed; litter sorting pictures", "Seed/pot, watering can, picture cards"]', '- **Week 7 — Care of the environment:** Subtopics: Meaning; trees, water, animals; not littering. Objectives: Name ways to care for nature. Activities: Plant/water a seed; litter sorting pictures. Resources: Seed/pot, watering can, picture cards.', 'TOPIC: Care of the Environment

Meaning: Care of the environment means looking after everything around us — trees, water, animals, soil and air — so that they stay good for us.

Ways to Care for the Environment:
1. Plant trees and flowers.
2. Water plants.
3. Do not cut down trees for fun.
4. Do not throw rubbish on the ground or in rivers.
5. Do not waste water. Close the tap after use.
6. Be kind to animals. Do not hurt them.
7. Do not burn rubbish near homes and school.
8. Use the dustbin.

Examples:
1. A tree gives us shade.
2. A tree gives us fruits, like mango and orange.
3. Clean water helps us drink, cook and wash.
4. Grass and flowers make our school beautiful.

Importance:
1. Trees clean the air we breathe.
2. Clean water keeps us healthy.
3. A cared-for environment is beautiful and safe.
4. Animals and plants need our care to live.'),
(8, 'Safety at home and in school', '["8", "Safety at home and in school", "Meaning; dangers; safety rules", "Name dangers; say safety rules", "Safe/unsafe picture sorting", "Picture cards"]', '- **Week 8 — Safety at home and in school:** Subtopics: Meaning; dangers; safety rules. Objectives: Name dangers; say safety rules. Activities: Safe/unsafe picture sorting. Resources: Picture cards.', 'TOPIC: Safety at Home and in School

Meaning: Safety means staying away from danger so that we do not get hurt. A danger is something that can hurt us.

Examples of Dangers:
1. Fire and matches
2. Hot water and hot food
3. Knives and other sharp things
4. Electric sockets and wires
5. Medicine and chemicals, like bleach
6. Broken bottles and glass
7. Deep water, like wells and buckets of water

Safety Rules at Home:
1. Do not play with matches or fire.
2. Do not touch sockets and wires.
3. Do not touch medicine or bleach. Only adults give medicine.
4. Do not run with sharp things.
5. Tell an adult if I see fire, broken glass or a bad wire.

Safety Rules in School:
1. Do not push or fight.
2. Do not run on wet floors.
3. Walk gently on stairs.
4. Do not climb on chairs and tables.
5. Tell the teacher if I am hurt or sick.
6. Do not go out of the school gate alone.

Importance of Safety:
1. Safety keeps our body from hurt.
2. Safety helps us learn and play happily.'),
(9, 'Road safety', '["9", "Road safety", "Meaning; crossing; traffic lights/zebra crossing", "Say how to cross safely with an adult; name traffic light colours", "Practice looking left-right-left; colour game", "Traffic light/zebra crossing pictures"]', '- **Week 9 — Road safety:** Subtopics: Meaning; crossing; traffic lights/zebra crossing. Objectives: Say how to cross safely with an adult; name traffic light colours. Activities: Practice looking left-right-left; colour game. Resources: Traffic light/zebra crossing pictures.', 'TOPIC: Road Safety

Meaning: Road safety means using the road in a safe way so that cars, motorcycles and keke do not hurt us. The road is for vehicles. The side of the road is for people walking.

Road Safety Rules:
1. Walk on the side of the road, away from vehicles.
2. Hold an adult''s hand near the road.
3. Do not play on the road.
4. Do not run across the road.
5. Cross the road only with an adult.
6. Use a zebra crossing where there is one. A zebra crossing has white stripes on the road.
7. Obey the traffic light and the traffic officer or warden.

How to Cross the Road Safely with an Adult:
1. Stop at the side of the road.
2. Look left.
3. Look right.
4. Look left again.
5. Listen for vehicles.
6. When the road is clear, walk across quickly with the adult. Do not run.

Traffic Light Colours:
1. Red means stop.
2. Yellow (amber) means get ready and be careful.
3. Green means go, when it is safe.

Importance of Road Safety:
1. Road safety keeps us alive and unhurt.
2. Road safety helps drivers and people walking to use the road in peace.'),
(10, 'Revision', '["10", "Revision", "Weeks 1–9", "Show what they remember", "Games circuit with term cards", "All term picture cards"]', '- **Week 10 — Revision:** Subtopics: Weeks 1–9. Objectives: Show what they remember. Activities: Games circuit with term cards. Resources: All term picture cards.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision means learning again what we have learned before, so that we remember it well.

Things We Learned This Term:
1. A duty is a good job we should do at home and in school.
2. Honesty means telling the truth. An honest child does not lie, steal or cheat.
3. Respect means treating people and things in a good and careful way.
4. Cooperation means working together and helping one another.
5. Rules tell us what to do and what not to do. Rules keep us safe.
6. Cleanliness means keeping ourselves and our environment clean. We wash our hands with soap and water.
7. We care for the environment by planting trees, saving water and using the dustbin.
8. Safety means staying away from danger, like fire, sharp things, sockets and medicine.
9. Road safety means walking on the side of the road and crossing only with an adult.
10. At the traffic light, red means stop, yellow means get ready, and green means go when it is safe.

Good Habits to Remember:
1. Tell the truth.
2. Greet elders respectfully.
3. Share and take turns.
4. Throw rubbish in the dustbin.
5. Hold an adult''s hand near the road.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'social-citizenship-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'social-citizenship-studies', 'Social and Citizenship Studies', 'social-citizenship', 8, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["1. Localise community leader examples to Ejigbo/Osun State where marked.\n2. Safety/security content is awareness only — children must tell a trusted adult; no child should confront a stranger or danger."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Community leaders and their duties', '["1", "Community leaders and their duties", "Types of leaders; duties of leaders", "Name community leaders and say their duties", "Leader picture matching; duty sorting", "Leader picture cards"]', '- **Week 1 — Community leaders and their duties:** Subtopics: Types of leaders; duties of leaders. Objectives: Name community leaders and say their duties. Activities: Leader picture matching; duty sorting. Resources: Leader picture cards.', 'TOPIC: Leaders in Our Community and What They Do

Meaning: A leader is a person who guides and helps a group of people. A duty is a job a person must do. Community leaders work for the good of everyone in the community.

Types of Community Leaders:
1. Traditional rulers — Oba, Emir, Sultan, Obi, chiefs and baales.
2. Religious leaders — Imam and Pastor/Priest, who lead worship and teach good behaviour.
3. Government leaders — Governor of a state, Chairman of a local government, councillors.
4. School leaders — Proprietor/Proprietress, Head Teacher/Principal, teachers.
5. Family leaders — father, mother and elders at home.
6. Community helpers with leader roles — police officers, health workers, market leaders.

Duties of Community Leaders:
1. Keep peace and settle quarrels.
2. Make and enforce good rules for the community.
3. Provide or ask government for water, roads, schools and hospitals.
4. Protect people and property.
5. Teach good behaviour and unity.
6. Listen to people''s problems and help solve them.

Examples:
1. A traditional ruler settles a land quarrel between two families.
2. A local government chairman repairs a community road.
3. A Head Teacher makes school rules and keeps pupils safe.

Our Duty to Leaders:
1. Respect leaders and greet them politely.
2. Obey good rules.
3. Tell leaders about problems in the community through parents or teachers.
4. Pray for leaders.

Importance of Leaders:
1. Leaders keep order and peace.
2. Leaders help the community grow and develop.'),
(2, 'Rights of a child balanced with duties', '["2", "Rights of a child balanced with duties", "Rights; duties; rights go with duties", "Name rights of a child and matching duties", "Rights/duties matching game", "Rights/duties cards"]', '- **Week 2 — Rights of a child balanced with duties:** Subtopics: Rights; duties; rights go with duties. Objectives: Name rights of a child and matching duties. Activities: Rights/duties matching game. Resources: Rights/duties cards.', 'TOPIC: My Rights and My Duties

Meaning: A right is something every child should have by law. A duty is something a child must do. Rights and duties go together: we enjoy our rights and we do our duties.

Rights of a Child:
1. Right to life — to live and be protected.
2. Right to a name and a family.
3. Right to food, clean water, clothes and a home.
4. Right to education — to go to school and learn.
5. Right to health care — to see a doctor or nurse when sick.
6. Right to play and rest.
7. Right to be protected from harm, beating that injures, and hard dangerous work.
8. Right to be heard — to say our feelings respectfully.

Duties of a Child:
1. Obey and respect parents, teachers and elders.
2. Go to school, learn well and do homework.
3. Keep our body, clothes and surroundings clean.
4. Help at home with small jobs.
5. Respect other children''s rights. Do not bully or fight.
6. Take care of school and community property.
7. Tell the truth and obey rules and laws.

Rights Balanced with Duties — Examples:
1. Right to education — duty to attend school and learn.
2. Right to food — duty not to waste food and to thank those who provide it.
3. Right to play — duty to play safely and share with others.
4. Right to be heard — duty to listen to others too.

Importance of Rights and Duties:
1. Rights protect children and help them grow well.
2. Duties teach responsibility — doing what we must do.
3. When everyone does their duties, home, school and community are peaceful.'),
(3, 'Good values applied: honesty and respect', '["3", "Good values applied: honesty and respect", "Honesty in action; respect in action", "Show honesty and respect at home and school", "Scenario role-play; sorting good/not good", "Scenario cards"]', '- **Week 3 — Good values applied: honesty and respect:** Subtopics: Honesty in action; respect in action. Objectives: Show honesty and respect at home and school. Activities: Scenario role-play; sorting good/not good. Resources: Scenario cards.', 'TOPIC: Honesty and Respect in Daily Life

Meaning: Values are good behaviours we believe in and practise. Honesty is telling the truth and not stealing or cheating. Respect is treating people politely and honourably. Applied means we show them every day.

Honesty in Action:
1. Tell the truth even when it is hard.
2. Return money or things that are not ours.
3. Do our own classwork. Do not copy in tests.
4. Admit mistakes and say sorry.
5. Keep promises.

Respect in Action:
1. Greet parents, teachers, elders and visitors politely.
2. Listen without interrupting when others talk.
3. Use polite words: please, thank you, excuse me, sorry.
4. Respect other people''s property and feelings.
5. Respect people of other religions, languages and cultures.

Examples:
1. A pupil finds a pencil on the floor and gives it to the teacher. That is honesty.
2. A pupil says, “Good morning, Ma,” and waits for her turn to speak. That is respect.
3. A pupil breaks a cup at home and tells mother the truth. That is honesty.

Importance of Honesty and Respect:
1. People trust an honest child.
2. Respect brings peace at home and school.
3. Honest, respectful children grow into good citizens.'),
(4, 'Cooperation and tolerance', '["4", "Cooperation and tolerance", "Working together; accepting differences", "Cooperate in group work; tolerate others'' differences", "Group task; sharing/turn-taking games", "Group-work materials"]', '- **Week 4 — Cooperation and tolerance:** Subtopics: Working together; accepting differences. Objectives: Cooperate in group work; tolerate others'' differences. Activities: Group task; sharing/turn-taking games. Resources: Group-work materials.', 'TOPIC: Working Together and Accepting Differences

Meaning: Cooperation is working together to do something well. Tolerance is accepting people who are different from us — in language, religion, dress or ability — without fighting or mocking them.

Cooperation in School:
1. Share books, crayons and play materials.
2. Take turns in games and group work.
3. Help a classmate who finds work hard.
4. Clean the classroom together.
5. Play team games without quarrelling.

Cooperation in the Community:
1. Neighbours help one another during celebrations and sickness.
2. People join together to clean streets and gutters.
3. Traders and farmers help one another.

Tolerance in Daily Life:
1. Play with children of other languages and religions.
2. Do not laugh at another child''s dress, food or way of speaking.
3. Be patient with a child who learns slowly or has a disability.
4. Listen to other people''s opinions, even when we disagree.

Examples:
1. Two pupils carry a bench together. That is cooperation.
2. A pupil invites a new classmate who speaks another language to play. That is tolerance.

Importance of Cooperation and Tolerance:
1. Work finishes faster and better together.
2. Tolerance brings peace and unity in Nigeria.
3. Everyone feels welcome and safe.'),
(5, 'Rules and laws: why they matter', '["5", "Rules and laws: why they matter", "Rules at home/school; laws in the country; consequences", "Say why rules and laws matter; obey them", "Rule sorting; consequence discussion", "Rule picture cards"]', '- **Week 5 — Rules and laws: why they matter:** Subtopics: Rules at home/school; laws in the country; consequences. Objectives: Say why rules and laws matter; obey them. Activities: Rule sorting; consequence discussion. Resources: Rule picture cards.', 'TOPIC: Rules and Laws

Meaning: A rule is an instruction that tells us what to do or not do in a place, like home or school. A law is a rule made by government for the whole country. Breaking a law can lead to arrest by the police and punishment by a court.

Examples of Rules:
1. Home rules: greet elders, do homework, sleep on time.
2. School rules: come on time, wear the uniform, do not fight, keep the school clean.
3. Road rules: look left and right before crossing, use the zebra crossing where there is one.

Examples of Laws:
1. Do not steal.
2. Do not hurt or kill people.
3. Drivers must obey traffic lights and speed limits.
4. Children must go to school; adults must not give children dangerous work.
5. Do not damage government or other people''s property.

Why Rules and Laws Matter:
1. They keep people safe.
2. They bring order — things happen in a good, organised way.
3. They protect our rights and property.
4. They help everyone live together in peace.

What Happens When Rules and Laws Are Broken:
1. A pupil who breaks school rules may be corrected or punished by the school.
2. A person who breaks the law may be arrested by police and taken to court.
3. Breaking rules can hurt ourselves and others.

Importance of Obeying Rules and Laws:
1. Good citizens obey rules and laws.
2. Safe, peaceful communities obey rules and laws.'),
(6, 'Environment: waste, cleanliness and care', '["6", "Environment: waste, cleanliness and care", "Waste types; keeping environment clean; caring for plants/water", "Dispose of waste properly; keep surroundings clean", "Clean-up practice; waste sorting", "Bins, gloves (adult-supervised), sorting cards"]', '- **Week 6 — Environment: waste, cleanliness and care:** Subtopics: Waste types; keeping environment clean; caring for plants/water. Objectives: Dispose of waste properly; keep surroundings clean. Activities: Clean-up practice; waste sorting. Resources: Bins, gloves (adult-supervised), sorting cards.', 'TOPIC: Caring for Our Environment

Meaning: The environment is everything around us: air, water, land, plants, animals and people. Waste is rubbish we throw away. A clean environment keeps us healthy.

Types of Waste:
1. Food waste — peels, leftover food.
2. Paper and nylon/plastic waste — wrappers, bottles, bags.
3. Broken things — broken glass, tins, old batteries.
4. Human and animal waste.

Keeping Our Environment Clean:
1. Throw waste in a dustbin, not on the ground or in gutters.
2. Sweep classrooms, homes and surroundings.
3. Keep toilets clean. Flush or pour water after use.
4. Do not throw waste into streams, rivers or wells.
5. Cover food and drinking water to keep flies away.

Caring for Plants, Water and Air:
1. Plant trees and flowers. Water them.
2. Do not cut trees carelessly.
3. Do not waste water. Turn off taps.
4. Do not burn waste near homes. Smoke makes air dirty and harms breathing.

Dangers of a Dirty Environment:
1. Flies and mosquitoes breed in dirty places. Mosquitoes spread malaria, and flies can spread cholera and diarrhoea.
2. Blocked gutters cause flooding when rain falls.
3. Dirty water makes people sick.

Importance of a Clean Environment:
1. We stay healthy.
2. Our community looks beautiful.
3. Plants and animals live well.

Care:
1. Wash hands with soap after touching waste and after using the toilet.
2. Do not touch broken glass, sharp tins or used batteries. Tell an adult.'),
(7, 'Safety and security awareness', '["7", "Safety and security awareness", "Safety at home/school/road; strangers; telling trusted adults", "Keep safe; say what to do in danger; tell a trusted adult", "Safety scenario sorting; road-crossing practice in school compound", "Safety picture cards"]', '- **Week 7 — Safety and security awareness:** Subtopics: Safety at home/school/road; strangers; telling trusted adults. Objectives: Keep safe; say what to do in danger; tell a trusted adult. Activities: Safety scenario sorting; road-crossing practice in school compound. Resources: Safety picture cards.', 'TOPIC: Keeping Safe at Home, at School and on the Road

Meaning: Safety is keeping away from harm. Security is protection from danger and bad people. Awareness means knowing about danger and what to do.

Safety at Home:
1. Do not play with fire, matches, knives or electric sockets.
2. Do not take medicine by ourselves. Only adults give medicine.
3. Do not climb high places or lean out of windows.
4. Tell an adult at once if we see smoke, fire or a stranger forcing entry.

Safety at School:
1. Do not run on stairs or push others.
2. Do not climb fences, trees or roofs.
3. Play gently. Do not throw stones.
4. Tell a teacher about bullying, fighting or anything that frightens us.

Road Safety:
1. Walk on the side of the road, facing oncoming traffic where there is no pavement, with an adult.
2. Stop, look left, look right, look left again before crossing.
3. Cross at a zebra crossing or with a traffic officer/adult where possible.
4. Do not play on the road. Do not run after a ball into the road.

Security Awareness:
1. Do not follow or accept gifts, food or rides from strangers.
2. If a stranger tries to take us away, shout “No! Help!” and run to a trusted adult.
3. Know our full name, parents'' names, home address and school name.
4. Tell a trusted adult — parent, teacher or police officer — about anything strange or frightening. Do not keep secrets that make us feel bad or afraid.

Importance of Safety and Security:
1. We avoid injuries and danger.
2. Trusted adults can help us quickly.'),
(8, 'Money: needs, wants and saving', '["8", "Money: needs, wants and saving", "Needs and wants; saving; wise spending", "Sort needs and wants; say why and how to save", "Needs/wants sorting; play-money saving game", "Picture cards, play money, savings box"]', '- **Week 8 — Money: needs, wants and saving:** Subtopics: Needs and wants; saving; wise spending. Objectives: Sort needs and wants; say why and how to save. Activities: Needs/wants sorting; play-money saving game. Resources: Picture cards, play money, savings box.', 'TOPIC: Needs, Wants and Saving Money

Meaning: Money is what we use to buy things. Needs are things we must have to live well. Wants are things we would like but can live without. Saving is keeping some money for later instead of spending it all.

Needs:
1. Food and clean water.
2. Clothes and shoes.
3. A home to live in.
4. School books and uniform.
5. Medicine when sick.

Wants:
1. Sweets and biscuits every day.
2. A new toy when we already have toys.
3. Fancy shoes and clothes beyond what we need.
4. Games and treats.

Saving:
1. Put some money in a savings box (kolo) or bank account with parents'' help.
2. Save for school needs, a book, or a special goal.
3. Do not spend all our money at once.
4. Keep saved money safe. Do not tell everyone where it is.

Wise Spending:
1. Buy needs before wants.
2. Compare prices before buying.
3. Do not waste money. Do not buy things that spoil quickly or harm health.
4. Thank parents/guardians for money given. Do not steal money.

Examples:
1. Buying a notebook for school is a need.
2. Buying sweets every day is a want.
3. Keeping ₦50 from a gift in a kolo is saving.

Importance of Saving:
1. Saved money helps in emergencies and for future needs.
2. Saving teaches patience and good planning.'),
(9, 'Transport and communication in our community', '["9", "Transport and communication in our community", "Types of transport; ways of communicating; safety and manners", "Name transport and communication types in the community", "Picture matching; message-passing game", "Transport/communication pictures"]', '- **Week 9 — Transport and communication in our community:** Subtopics: Types of transport; ways of communicating; safety and manners. Objectives: Name transport and communication types in the community. Activities: Picture matching; message-passing game. Resources: Transport/communication pictures.', 'TOPIC: Transport and Communication

Meaning: Transport is moving people and goods from one place to another. Communication is sending and receiving messages and information.

Types of Transport in Our Community:
1. Land transport — walking, bicycle, motorcycle (okada), tricycle (keke), car, bus, lorry, train.
2. Water transport — canoe and boat, used near rivers and the sea.
3. Air transport — aeroplane, used for long journeys.

Note: Trains and aeroplanes may not be in our community. They are transport used in other parts of Nigeria and for long journeys.

Uses of Transport:
1. Children go to school.
2. Traders carry goods to market.
3. Sick people go to hospital.
4. Families visit relatives in other towns.

Ways of Communicating:
1. Talking face to face.
2. Telephone and mobile phone calls.
3. Text messages and voice notes (with adults'' help).
4. Radio and television.
5. Letters and messages sent through people.
6. School notice boards and community announcements.

Good Manners and Safety:
1. Greet drivers and conductors politely. Pay fare honestly.
2. Sit properly in vehicles. Do not put head or hands out of windows.
3. Wear a seat belt where there is one.
4. Use phones only with an adult''s permission. Do not talk to strangers on the phone.
5. Speak politely and truthfully in messages.

Importance of Transport and Communication:
1. They connect our community to other places.
2. They help trade, education, health and family life.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Weeks 1–9 applied", "Show what they remember and can do", "Games circuit with term cards", "All term cards"]', '- **Week 10 — Revision and challenge:** Subtopics: Weeks 1–9 applied. Objectives: Show what they remember and can do. Activities: Games circuit with term cards. Resources: All term cards.', 'TOPIC: Revision — Weeks 1–9 Applied

Meaning: Revision is going over what we learned so we remember it well and can use it.

Leaders, Rights and Duties:
1. Name community leaders and their duties.
2. Name rights of a child and matching duties.

Values, Cooperation and Tolerance:
1. Show honesty and respect in examples.
2. Say how we cooperate and tolerate others.

Rules, Laws and Environment:
1. Say why rules and laws matter.
2. Say how we dispose of waste and keep the environment clean.

Safety, Money, Transport and Communication:
1. Say road-safety steps and what to do about strangers.
2. Sort needs and wants. Say why we save.
3. Name types of transport and ways of communicating.

Challenge Points:
1. Match each leader to a duty.
2. Sort cards into rights, duties, needs and wants.
3. Act out honesty, respect and cooperation in short scenes.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'social-citizenship-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'social-citizenship-studies', 'Social and Citizenship Studies', 'social-citizenship', 8, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Leaders at local, state and national levels', '["1", "Leaders at local, state and national levels", "Local government, state and national leaders and duties", "Name leaders at each level and say their duties", "Leader picture matching; level sorting", "Leader picture cards, map"]', '- **Week 1 — Leaders at local, state and national levels:** Subtopics: Local government, state and national leaders and duties. Objectives: Name leaders at each level and say their duties. Activities: Leader picture matching; level sorting. Resources: Leader picture cards, map.', 'TOPIC: Leaders and Their Duties

Meaning: A leader is a person who guides and serves other people. Nigeria has leaders at local government, state and national levels.

Local Government Leaders:
1. The local government chairman leads the local government area, like Ejigbo Local Government.
2. Councillors represent wards (small areas) in the local government.
3. They help provide markets, primary health centres, local roads and clean surroundings.

State Leaders:
1. The governor leads the state, like Osun State.
2. Members of the State House of Assembly make laws for the state.
3. They help provide schools, hospitals, state roads and water.

National Leaders:
1. The President leads the whole country, Nigeria.
2. Members of the National Assembly (Senate and House of Representatives) make laws for the country.
3. They protect the country and provide national roads, universities and other big projects.

Duties of Good Leaders:
1. Serve the people honestly.
2. Listen to the people''s needs.
3. Use public money wisely.
4. Promote peace and fairness.

Respect for Leaders:
1. Greet leaders respectfully.
2. Obey good laws and community rules.
3. Wish our leaders well and respect them.'),
(2, 'Rights of a child with responsibilities', '["2", "Rights of a child with responsibilities", "Rights; responsibilities that go with rights", "Name rights and matching responsibilities", "Rights/responsibilities matching game", "Rights/responsibilities cards"]', '- **Week 2 — Rights of a child with responsibilities:** Subtopics: Rights; responsibilities that go with rights. Objectives: Name rights and matching responsibilities. Activities: Rights/responsibilities matching game. Resources: Rights/responsibilities cards.', 'TOPIC: Rights and Responsibilities

Meaning: Rights are things every child should have and enjoy. Responsibilities are duties we must do. Rights and responsibilities go together.

Rights of a Child:
1. Right to life and good health.
2. Right to education — to go to school and learn.
3. Right to food, clean water and shelter.
4. Right to protection from harm and abuse.
5. Right to play and rest.
6. Right to a name and to be loved and cared for.

Responsibilities of a Child:
1. Obey parents, teachers and elders.
2. Go to school regularly and do school work.
3. Keep ourselves and our surroundings clean.
4. Respect other people''s rights.
5. Take care of school and home property.
6. Tell the truth and be kind to others.

Examples:
1. I have the right to learn; my responsibility is to listen in class and do my homework.
2. I have the right to play; my responsibility is to play safely and not hurt others.
3. I have the right to clean water; my responsibility is not to waste or dirty water.

Care:
1. Tell a trusted adult if your rights are denied or you are hurt.
2. Do not deny other children their rights.'),
(3, 'Good values: integrity and kindness', '["3", "Good values: integrity and kindness", "Integrity; kindness in action", "Show integrity and kindness at home and school", "Scenario role-play; sorting good/not good", "Scenario cards"]', '- **Week 3 — Good values: integrity and kindness:** Subtopics: Integrity; kindness in action. Objectives: Show integrity and kindness at home and school. Activities: Scenario role-play; sorting good/not good. Resources: Scenario cards.', 'TOPIC: Integrity and Kindness

Meaning: Values are good ways of behaving. Integrity means being honest and doing right even when nobody is watching. Kindness means being gentle, helpful and caring to others.

Examples of Integrity:
1. Telling the truth even when it is hard.
2. Returning extra change given by mistake.
3. Doing your own work in tests without copying.
4. Keeping promises.
5. Admitting a mistake and saying sorry.

Examples of Kindness:
1. Helping a classmate who falls down.
2. Sharing pencils, food or toys with others.
3. Speaking gently, not shouting or insulting.
4. Comforting a sad friend.
5. Helping younger children and elders.

Importance of Integrity and Kindness:
1. People trust a child with integrity.
2. Kindness makes home, school and community peaceful.
3. Good values make us good citizens.

Care:
1. Do not lie, cheat or steal.
2. Do not bully or mock others.
3. Say sorry and forgive quickly.'),
(4, 'Cooperation and settling quarrels peacefully', '["4", "Cooperation and settling quarrels peacefully", "Working together; peaceful conflict resolution", "Cooperate in group work; settle quarrels without fighting", "Group task; peace-making role-play", "Group-work materials"]', '- **Week 4 — Cooperation and settling quarrels peacefully:** Subtopics: Working together; peaceful conflict resolution. Objectives: Cooperate in group work; settle quarrels without fighting. Activities: Group task; peace-making role-play. Resources: Group-work materials.', 'TOPIC: Cooperation and Peaceful Settlement of Quarrels

Meaning: Cooperation means working together to achieve something. A quarrel is an angry disagreement. We must settle quarrels peacefully, without fighting.

Examples of Cooperation:
1. Cleaning the classroom together.
2. Playing team games and passing the ball.
3. Doing group work and sharing ideas.
4. Helping to arrange chairs for assembly.

Settling Quarrels Peacefully:
1. Stay calm. Do not shout, hit or insult.
2. Listen to the other person.
3. Say how you feel with gentle words.
4. Say sorry if you are wrong.
5. Forgive the other person.
6. Ask a teacher or elder to help if you cannot settle it.

Importance:
1. Cooperation makes work faster and easier.
2. Peaceful settlement prevents injury and keeps friendships.
3. Peaceful schools and communities grow well.

Care:
1. Never fight, bite, push or throw things at others.
2. Tell a trusted adult about bullying.'),
(5, 'Rules, laws and road traffic rules', '["5", "Rules, laws and road traffic rules", "School/home rules; laws; traffic rules", "Say why rules and laws matter; obey traffic rules", "Rule sorting; chalk road-crossing practice", "Rule picture cards, chalk road"]', '- **Week 5 — Rules, laws and road traffic rules:** Subtopics: School/home rules; laws; traffic rules. Objectives: Say why rules and laws matter; obey traffic rules. Activities: Rule sorting; chalk road-crossing practice. Resources: Rule picture cards, chalk road.', 'TOPIC: Rules, Laws and Traffic Rules

Meaning: Rules are instructions for good behaviour at home and school. Laws are rules made by government for the whole country. Traffic rules keep road users safe.

Examples of School and Home Rules:
1. Come to school on time.
2. Listen when the teacher is talking.
3. Keep the classroom and home clean.
4. Obey parents and teachers.

Examples of Laws:
1. Do not steal.
2. Do not hurt other people.
3. Parents and guardians must send their children to school.
4. Drivers must drive carefully and obey traffic rules.

Road Traffic Rules:
1. Walk on a safe walkway where there is one.
2. Stop, look both ways and listen before crossing.
3. Cross at a zebra crossing or with a trusted adult.
4. Obey traffic lights: red means stop, green means go, yellow/amber means get ready to stop; stop if it is safe to do so.
5. Do not play on the road.
6. Wear a seat belt in a car where one is provided, as adults direct.

Why Rules and Laws Matter:
1. They keep us safe.
2. They protect people''s rights and property.
3. They bring order and peace.
4. Breaking laws can lead to punishment.'),
(6, 'Environment: pollution, waste and recycling', '["6", "Environment: pollution, waste and recycling", "Pollution types; waste; recycling/reuse", "Dispose of waste properly; reuse/recycle items", "Waste sorting; clean-up practice (adult-supervised)", "Bins, sorting cards, reusable items"]', '- **Week 6 — Environment: pollution, waste and recycling:** Subtopics: Pollution types; waste; recycling/reuse. Objectives: Dispose of waste properly; reuse/recycle items. Activities: Waste sorting; clean-up practice (adult-supervised). Resources: Bins, sorting cards, reusable items.', 'TOPIC: Pollution, Waste and Recycling

Meaning: The environment is everything around us. Pollution is making the environment dirty and harmful. Waste is rubbish we throw away. Recycling means using waste materials again to make new things.

Types of Pollution:
1. Land pollution — rubbish, plastic and oil thrown on the ground.
2. Water pollution — dirty water, oil and rubbish in rivers, wells and gutters.
3. Air pollution — smoke from burning rubbish, generators and vehicles.
4. Noise pollution — very loud noise that disturbs people.

Harm Done by Pollution:
1. Dirty environment spreads sickness like cholera and malaria (mosquitoes breed in dirty, stagnant water).
2. Polluted water is unsafe to drink.
3. Smoke hurts our lungs and makes us cough.
4. Rubbish blocks gutters and causes flooding.

Reduce, Reuse and Recycle:
1. Reduce — use less; do not waste food, water or materials.
2. Reuse — use bottles, bags and containers again safely.
3. Recycle — old plastic, metal, paper and glass can be made into new things.
4. Throw waste in bins. Separate waste where bins are provided.
5. Do not burn plastic rubbish. Burning rubbish makes harmful smoke and can spread fire.

Care:
1. Keep home, school and community clean. Pick waste with gloves or a stick, never bare hands; tell an adult about broken glass or sharp objects.
2. Wash hands after handling waste.
3. Tell an adult about blocked gutters or dangerous waste.'),
(7, 'Safety, security and emergencies', '["7", "Safety, security and emergencies", "Safety at home/school/road; emergencies; telling trusted adults", "Keep safe; say what to do in an emergency", "Safety scenario sorting; emergency role-play", "Safety picture cards"]', '- **Week 7 — Safety, security and emergencies:** Subtopics: Safety at home/school/road; emergencies; telling trusted adults. Objectives: Keep safe; say what to do in an emergency. Activities: Safety scenario sorting; emergency role-play. Resources: Safety picture cards.', 'TOPIC: Safety, Security and Emergencies

Meaning: Safety means being protected from harm. Security means protection from danger and bad people. An emergency is a sudden dangerous event that needs quick help.

Safety at Home and School:
1. Do not play with fire, knives, medicine or electrical sockets.
2. Do not climb dangerous places.
3. Keep sharp and harmful things away from small children.
4. Tell an adult about broken glass, exposed wires or dangerous places.

Security:
1. Do not follow strangers or accept gifts from strangers.
2. Do not tell strangers your home address or family secrets.
3. Stay with trusted adults in public places.
4. Tell a trusted adult at once if someone tries to hurt or take you away.

Emergencies and What to Do:
1. Fire — leave the building quickly, stay low under smoke, shout for help, tell an adult. Do not go back inside.
2. Injury — tell an adult at once; stay calm.
3. Flood — move to high, safe ground with adults; do not play in flood water.
4. Lost child — stay in one safe place and tell a trusted adult, teacher or police officer.
5. In Nigeria, adults can call the emergency number 112 for help.

Importance:
1. Safety and security rules protect life.
2. Quick action in emergencies saves lives.'),
(8, 'Money: saving, spending choices and simple budgeting', '["8", "Money: saving, spending choices and simple budgeting", "Saving; needs/wants; simple budget", "Sort needs and wants; make a simple spending plan", "Play-money budgeting game", "Picture cards, play money, savings box"]', '- **Week 8 — Money: saving, spending choices and simple budgeting:** Subtopics: Saving; needs/wants; simple budget. Objectives: Sort needs and wants; make a simple spending plan. Activities: Play-money budgeting game. Resources: Picture cards, play money, savings box.', 'TOPIC: Saving and Simple Budgeting

Meaning: Money is used to buy things and pay for services. Saving means keeping some money for later. A budget is a plan for how to spend money wisely.

Needs and Wants:
1. Needs are things we must have: food, water, clothes, shelter, school materials, medicine.
2. Wants are things we like but can live without: sweets, toys, fizzy drinks, extra snacks.
3. Wise spending buys needs before wants.

Saving:
1. Save part of money given to you, even if it is small.
2. Keep savings in a savings box or with a trusted adult/bank as parents direct.
3. Saving helps us buy important things later and meet emergencies.

Simple Budgeting:
1. Know how much money you have.
2. List what you need to buy.
3. Buy needs first.
4. Keep some money as savings.
5. Do not spend all your money at once.

Example:
1. A pupil has ₦500. Exercise book ₦200 (need), pen ₦100 (need), savings ₦150, snack ₦50 (want). Total: ₦200 + ₦100 + ₦150 + ₦50 = ₦500.

Care:
1. Do not steal or beg for money.
2. Take care of money given to you.
3. Thank people who give you money and use it wisely.'),
(9, 'Modern transport and communication; safe use', '["9", "Modern transport and communication; safe use", "Modern transport; phones/internet; safe use", "Name modern transport/communication; use them safely", "Picture matching; message game", "Transport/communication pictures"]', '- **Week 9 — Modern transport and communication; safe use:** Subtopics: Modern transport; phones/internet; safe use. Objectives: Name modern transport/communication; use them safely. Activities: Picture matching; message game. Resources: Transport/communication pictures.', 'TOPIC: Modern Transport and Communication

Meaning: Transport is the way people and goods move from place to place. Communication is sending and receiving messages. Modern transport and communication are fast, but we must use them safely.

Modern Transport:
1. Road transport — cars, buses, motorcycles, trucks.
2. Rail transport — trains.
3. Water transport — boats and ships.
4. Air transport — aeroplanes and helicopters.

Modern Communication:
1. Mobile phones for calls and messages.
2. Radio and television.
3. Internet, email and video calls (with adult permission).
4. Email and internet messages (adults).

Safe Use of Transport:
1. Cross roads carefully; use zebra crossings and trusted adults.
2. Sit properly in vehicles; do not put head or hands outside windows.
3. Do not play near moving vehicles or railway lines.
4. Wear life jackets on boats where adults provide them.

Safe Use of Communication:
1. Use phones and internet only with adult permission.
2. Do not talk to strangers online or share personal information.
3. Tell a trusted adult about strange messages or calls.
4. Do not spread false news or insulting messages.

Importance:
1. Transport helps us travel, trade and visit people.
2. Communication helps us learn, work and stay in touch.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Weeks 1–9 applied", "Show what they remember and can do", "Games circuit with term cards", "All term cards"]', '- **Week 10 — Revision and challenge:** Subtopics: Weeks 1–9 applied. Objectives: Show what they remember and can do. Activities: Games circuit with term cards. Resources: All term cards.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision helps us remember and use what we learnt this term.

Things to Remember:
1. Leaders serve at local, state and national levels.
2. Children have rights and responsibilities.
3. Integrity is doing right when nobody is watching; kindness is caring for others.
4. Cooperate with others and settle quarrels peacefully.
5. Rules, laws and traffic rules keep us safe and bring order.
6. Pollution harms health; reduce, reuse and recycle waste.
7. Keep safe from danger and bad people and act quickly in emergencies; adults can call 112.
8. Save money, buy needs before wants and budget wisely.
9. Use modern transport and communication safely.

Care:
1. Be a good citizen at home, at school and in the community.
2. Respect leaders, elders and other people''s rights.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'social-citizenship-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'social-citizenship-studies', 'Social and Citizenship Studies', 'social-citizenship', 8, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Family: roles, responsibilities and care', '["1", "Family: roles, responsibilities and care", "State family types, roles and care for members", "Family role discussion; helping-at-home chart", "Picture cards"]', '- **Week 1 — Family: roles, responsibilities and care:** Nuclear/extended family, roles of parents/children/elders, care for babies, elderly and sick. Activities: Family role discussion; helping-at-home chart. Resources: Picture cards.', 'TOPIC: Family: roles, responsibilities and care

Meaning: A family is a group of people related by blood, marriage or adoption who live and care for one another.

Types of family:
1. Nuclear family: father, mother and children.
2. Extended family: nuclear family plus grandparents, uncles, aunts and cousins.
3. Single-parent and guardian families also care for children with love.

Roles and responsibilities:
1. Parents/guardians provide food, shelter, education and guidance.
2. Children obey, help with chores, study hard and respect elders.
3. Elders advise, tell stories and pray for the family.

Care:
1. Help care for babies, elderly and sick members gently.
2. Share, forgive and speak kindly at home.
3. Tell a trusted adult if anyone hurts or frightens you at home.'),
(2, 'Community development: working together', '["2", "Community development: working together", "Explain community development and self-help projects", "Community project picture discussion", "Picture cards"]', '- **Week 2 — Community development: working together:** Community, development, self-help (road, well, school), roles of groups. Activities: Community project picture discussion. Resources: Picture cards.', 'TOPIC: Community development: working together

Meaning: A community is people living in an area and sharing facilities. Community development means people working together to improve their area.

Examples of development:
1. Building/renovating classrooms, health centres and town halls.
2. Digging wells/boreholes, clearing roads and drainage.
3. Planting trees and keeping markets/schools clean.

How it happens:
1. Community members contribute money, labour and materials (self-help).
2. Age grades, women''s groups, youth groups and town unions organise work.
3. Government and NGOs may support with funds and expertise.

Our part:
1. Keep surroundings clean; do not damage public property.
2. Join school/community clean-up exercises.
3. Report broken public facilities to leaders.'),
(3, 'Local government: leaders and services', '["3", "Local government: leaders and services", "Name local government leaders and services", "Leader matching; council services sorting", "Chart, picture cards"]', '- **Week 3 — Local government: leaders and services:** Local Government Area (LGA), chairman, councillors, services (primary health, markets, roads, birth registration). Activities: Leader matching; council services sorting. Resources: Chart, picture cards.', 'TOPIC: Local government: leaders and services

Meaning: Local government is the government closest to the people. Nigeria has 774 Local Government Areas.

Leaders:
1. Chairman: head of the local government council.
2. Councillors: represent wards and make local laws (bye-laws).
3. Traditional rulers and community leaders advise and keep peace.

Services:
1. Primary health centres and immunisation.
2. Local roads, markets, motor parks and drainage.
3. Birth and death registration; primary school support with state government.
4. Environmental sanitation and waste collection.

Citizens and council:
1. Pay approved levies/taxes through proper channels; demand receipts.
2. Attend community meetings; report problems peacefully.'),
(4, 'Rights and responsibilities of citizens', '["4", "Rights and responsibilities of citizens", "Match rights with responsibilities", "Rights–duties matching cards", "Matching cards"]', '- **Week 4 — Rights and responsibilities of citizens:** Child rights, citizen rights, responsibilities, respecting others'' rights. Activities: Rights–duties matching cards. Resources: Matching cards.', 'TOPIC: Rights and responsibilities of citizens

Meaning: Rights are freedoms every person should enjoy. Responsibilities are duties we must do. Rights and responsibilities go together.

Rights of a child:
1. Life, name and nationality; education and health care.
2. Protection from abuse, neglect and harmful work.
3. Play, rest and expressing views respectfully.

Responsibilities:
1. Obey laws and school rules; respect parents, teachers and leaders.
2. Protect public property; keep environment clean.
3. Respect other people''s rights, religion and property.

When rights are denied:
1. Tell a trusted adult: parent, teacher or community leader.
2. Adults can report to police, social welfare or human rights offices.'),
(5, 'Values: integrity, diligence and contentment', '["5", "Values: integrity, diligence and contentment", "Explain values with examples", "Value story discussion; scenario sorting", "Scenario cards"]', '- **Week 5 — Values: integrity, diligence and contentment:** Integrity (honesty), diligence (hard work), contentment, punctuality, self-control. Activities: Value story discussion; scenario sorting. Resources: Scenario cards.', 'TOPIC: Values: integrity, diligence and contentment

Meaning: Values are good qualities that guide our behaviour. Good values build trust and success.

Integrity:
1. Tell truth even when difficult; do not cheat in exams or games.
2. Return lost items; keep promises; do the right thing when nobody watches.

Diligence and punctuality:
1. Work hard at studies and chores; finish tasks well.
2. Come to school and appointments on time; prepare early.

Contentment and self-control:
1. Be thankful for what you have; do not steal or envy others.
2. Control anger; think before speaking or acting.
3. Avoid bad company that pushes you to wrongdoing.'),
(6, 'Environment: pollution and climate care', '["6", "Environment: pollution and climate care", "Name pollution types/effects; care for environment", "Pollution picture sorting; tree planting", "Picture cards, seedlings"]', '- **Week 6 — Environment: pollution and climate care:** Air/water/land/noise pollution, effects, climate change simple, tree planting, waste management. Activities: Pollution picture sorting; tree planting. Resources: Picture cards, seedlings.', 'TOPIC: Environment: pollution and climate care

Meaning: The environment is everything around us: air, water, land, plants and animals. Pollution makes the environment dirty and harmful.

Types of pollution:
1. Air pollution: smoke from burning rubbish, generators, vehicles.
2. Water pollution: dumping refuse/chemicals into rivers and wells.
3. Land pollution: littering, open defecation, careless waste dumping.
4. Noise pollution: very loud music/horns disturbing rest and learning.

Effects and climate:
1. Pollution causes sickness, kills fish/plants and spoils drinking water.
2. Cutting trees and burning fuels make the earth hotter (climate change): more floods, droughts and heat.

Care:
1. Dispose waste in bins; separate and recycle where possible.
2. Plant and care for trees; do not burn bushes carelessly.
3. Save water and electricity; keep drainage clear.'),
(7, 'Security and emergency awareness', '["7", "Security and emergency awareness", "State security tips and emergency actions", "Scenario role play; emergency numbers chart", "Scenario cards, chart"]', '- **Week 7 — Security and emergency awareness:** Personal security, strangers, kidnapping/trafficking awareness, fire/flood emergencies, reporting. Activities: Scenario role play; emergency numbers chart. Resources: Scenario cards, chart.', 'TOPIC: Security and emergency awareness

Meaning: Security means being safe from harm. We must be alert and tell trusted adults about danger quickly.

Staying safe:
1. Do not follow strangers or accept gifts/rides from unknown people.
2. Walk with friends on known routes; tell parents where you are going.
3. Do not share family information with strangers in person or online.
4. Say no, shout and run to a safe place if someone tries to force you.

Emergencies:
1. Fire: leave building, do not hide, call adults/fire service; do not use lifts.
2. Flood: move to high ground; never play or wade in flood water.
3. Accident/injury: call adults, give first aid if trained, go to hospital.

Reporting:
1. Tell parents, teachers, community leaders or police about suspicious people/objects.
2. Do not touch unknown objects; move away and report.'),
(8, 'Money: budgeting, saving and banking', '["8", "Money: budgeting, saving and banking", "Make simple budget; explain saving and bank services", "Budget planning with play money; bank visit pictures", "Play money, budget chart"]', '- **Week 8 — Money: budgeting, saving and banking:** Income, needs/wants revised, budget, saving methods, bank accounts, mobile money safety. Activities: Budget planning with play money; bank visit pictures. Resources: Play money, budget chart.', 'TOPIC: Money: budgeting, saving and banking

Meaning: Money must be planned wisely. A budget is a plan for spending and saving money.

Budgeting:
1. List needs first: food, transport, school items.
2. Then wants: snacks, toys, games — only if money remains.
3. Keep part for saving before spending on wants.

Saving:
1. Piggy bank/kolo, cooperative (ajo/esusu with trusted adults), bank savings account.
2. Saving helps for emergencies, school needs and future goals.
3. Set a goal and save little by little.

Banking safety:
1. Banks keep money safe and help transfers/payments.
2. Never share PIN, password or OTP codes with anyone.
3. Children use banks with parents/guardians only.'),
(9, 'Transport, communication and digital citizenship', '["9", "Transport, communication and digital citizenship", "Name transport/communication types; behave well online", "Sorting cards; message-writing practice", "Picture cards"]', '- **Week 9 — Transport, communication and digital citizenship:** Land/water/air transport, communication old/new, road safety, kind/responsible online behaviour. Activities: Sorting cards; message-writing practice. Resources: Picture cards.', 'TOPIC: Transport, communication and digital citizenship

Meaning: Transport moves people and goods. Communication sends and receives messages. Both connect our community to the world.

Transport:
1. Land: bus, car, motorcycle, bicycle, train.
2. Water: canoe, boat, ship. Air: aeroplane, helicopter.
3. Use seat belts; wear helmets on motorcycles/bicycles; obey traffic rules.

Communication:
1. Old: town crier, drum, letter, messenger.
2. New: phone, radio, television, internet, social media.
3. Choose clear, polite words in messages and calls.

Digital citizenship:
1. Be kind and truthful online; do not bully or spread fake news.
2. Protect private information; ask adults before posting photos.
3. Balance screen time with study, play and sleep.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term learning", "Games circuit", "All term cards"]', '- **Week 10 — Revision and challenge:** Revision of Weeks 1–9. No new topic. Activities: Games circuit. Resources: All term cards.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember family, community, government, rights, values, environment, security, money and communication.

What we learned:
1. Family care, community development, local government.
2. Rights/responsibilities and good values.
3. Environment, security and emergencies.
4. Budgeting/saving/banking, transport/communication/digital citizenship.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'social-citizenship-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'social-citizenship-studies', 'Social and Citizenship Studies', 'social-citizenship', 8, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Leadership and followership in school and community', '["1", "Leadership and followership in school and community", "Describe qualities of good leaders/followers and how leaders are chosen", "Class leadership role-play; qualities sorting", "Leadership scenario cards"]', '- **Week 1 — Leadership and followership in school and community:** A leader guides and serves a group towards a goal. Followers support, cooperate with and also respectfully question leaders for the good of the group. Coverage: Good leaders; Good followers and choosing leaders. Activities: Class leadership role-play; qualities sorting. Resources: Leadership scenario cards.', 'TOPIC: Leadership and followership in school and community

Meaning: A leader guides and serves a group towards a goal. Followers support, cooperate with and also respectfully question leaders for the good of the group.

Good leaders:
1. Honest, fair, hardworking, humble and ready to listen.
2. Serve others first; do not use position for selfish gain or bullying.
3. Keep promises, accept correction and take responsibility for mistakes.
4. Examples: class captain, prefects, community leaders, elected officials.

Good followers and choosing leaders:
1. Obey lawful instructions, do duties well and speak respectfully when something is wrong.
2. Leaders may be chosen by election, appointment, inheritance (traditional rulers) or volunteering.
3. Choose leaders by character and ability, not gifts, tribe or empty promises.
4. Both leaders and followers are accountable for the group''s success.'),
(2, 'Government in Nigeria: tiers and arms of government', '["2", "Government in Nigeria: tiers and arms of government", "Name tiers/arms of government and their functions", "Government chart completion; matching functions to arms/tiers", "Government structure chart, Nigeria map"]', '- **Week 2 — Government in Nigeria: tiers and arms of government:** Government is the system and people that rule and serve a country. Nigeria is a federation: power is shared between federal, state and local governments. Coverage: Three tiers; Three arms. Activities: Government chart completion; matching functions to arms/tiers. Resources: Government structure chart, Nigeria map.', 'TOPIC: Government in Nigeria: tiers and arms of government

Meaning: Government is the system and people that rule and serve a country. Nigeria is a federation: power is shared between federal, state and local governments.

Three tiers:
1. Federal government: defence, foreign affairs, currency, immigration and national policies; headed by the President.
2. State governments (36 states): education, health, agriculture and state roads; headed by governors.
3. Local governments (774): markets, primary health care, local roads, refuse and birth registration; headed by chairmen.
4. The Federal Capital Territory, Abuja, is administered by a minister appointed by the President.
5. Some duties are shared (concurrent): education and health are handled by federal, state and local governments together.

Three arms:
1. Legislature makes laws: National Assembly (Senate and House of Representatives) federally; State Houses of Assembly in states.
2. Executive carries out laws and runs government: President/governors, ministers/commissioners.
3. Judiciary interprets laws and settles disputes: courts and judges.
4. Separation of powers (each arm has its own job) and checks and balances (each arm can limit the others) prevent one arm becoming too powerful.'),
(3, 'The constitution, rights, duties and the rule of law', '["3", "The constitution, rights, duties and the rule of law", "Explain constitution, fundamental rights, duties and rule of law", "Rights/duties sorting; scenario discussion", "Constitution summary chart, scenario cards"]', '- **Week 3 — The constitution, rights, duties and the rule of law:** The constitution is the supreme law of Nigeria; every other law and action of government must agree with it. The rule of law means everyone, including leaders, must obey the law. Coverage: Fundamental rights (examples); Duties of citizens. Activities: Rights/duties sorting; scenario discussion. Resources: Constitution summary chart, scenario cards.', 'TOPIC: The constitution, rights, duties and the rule of law

Meaning: The constitution is the supreme law of Nigeria; every other law and action of government must agree with it. The rule of law means everyone, including leaders, must obey the law.

Fundamental rights (examples):
1. Right to life, dignity, personal liberty and fair hearing.
2. Freedom of thought/religion, expression, movement and association.
3. Rights of the child (Child''s Rights Act): free/compulsory basic education, health care and protection from abuse.
4. Rights end where another person''s rights begin; rights must be used responsibly.

Duties of citizens:
1. Obey laws, pay taxes when due, respect national symbols and other people.
2. Protect public property, keep environment clean and report crime/danger.
3. Vote when of age, serve the nation when called, and defend Nigeria lawfully.
4. No one is above the law; courts punish offenders after fair hearing.'),
(4, 'Elections and voting: choosing leaders peacefully', '["4", "Elections and voting: choosing leaders peacefully", "Explain election steps and peaceful democratic behaviour", "Mock class election with ballot papers and counting", "Ballot box/papers, voter card sample"]', '- **Week 4 — Elections and voting: choosing leaders peacefully:** An election is choosing leaders by voting. In Nigeria, citizens aged 18 and above register and vote; the Independent National Electoral Commission (INEC) conducts federal and state elections; local government council elections are conducted by each State Independent Electoral Commission (SIEC). Coverage: Election steps; Peaceful elections. Activities: Mock class election with ballot papers and counting. Resources: Ballot box/papers, voter card sample.', 'TOPIC: Elections and voting: choosing leaders peacefully

Meaning: An election is choosing leaders by voting. In Nigeria, citizens aged 18 and above register and vote; the Independent National Electoral Commission (INEC) conducts federal and state elections; local government council elections are conducted by each State Independent Electoral Commission (SIEC).

Election steps:
1. Registration and collection of Permanent Voter Cards (PVC); parties campaign and present manifestos (their plans/promises).
2. Voters cast secret ballots at polling units; votes are counted openly and results announced.
3. Winners are declared by INEC; losers may challenge results peacefully in election tribunals (special courts for election disputes).
4. Elected leaders serve fixed terms and can be voted out at the next election.

Peaceful elections:
1. Do not sell votes, snatch ballot boxes, fight or spread false results.
2. Campaign with ideas, not insults, tribe or religion.
3. Accept lawful results peacefully; democracy needs good losers and humble winners.
4. Children learn democracy through class elections and respecting outcomes.'),
(5, 'Values: patriotism, tolerance and respect for diversity', '["5", "Values: patriotism, tolerance and respect for diversity", "Show patriotism, tolerance and respect for Nigeria''s diversity", "Cultural sharing day; values scenario discussion", "Nigeria map, cultural picture cards"]', '- **Week 5 — Values: patriotism, tolerance and respect for diversity:** Values are beliefs about what is right and important. Nigeria has over 250 ethnic groups and many religions/languages; diversity is a strength when respected. Coverage: Patriotism; Tolerance and respect. Activities: Cultural sharing day; values scenario discussion. Resources: Nigeria map, cultural picture cards.', 'TOPIC: Values: patriotism, tolerance and respect for diversity

Meaning: Values are beliefs about what is right and important. Nigeria has over 250 ethnic groups and many religions/languages; diversity is a strength when respected.

Patriotism:
1. Love Nigeria: respect flag/anthem/pledge, obey laws, protect public property and speak well of the country honestly.
2. National pledge promises faithfulness, loyalty, honesty and service to Nigeria.
3. Work hard in school and future jobs to build the nation; avoid corruption and examination malpractice.
4. Celebrate Nigerian achievements in sports, arts, science and enterprise.

Tolerance and respect:
1. Tolerance is allowing others their beliefs/culture without hatred or violence.
2. Learn greetings/customs of other groups; do not mock accents, dress, food or worship.
3. Settle disagreements by dialogue; leaders of religions/communities promote peace.
4. Every Nigerian deserves dignity and equal treatment under the law.'),
(6, 'Environment: climate change, disasters and preparedness', '["6", "Environment: climate change, disasters and preparedness", "Explain climate change, common disasters and preparedness", "School disaster-preparedness walk; weather/climate sorting", "Disaster picture cards, school plan"]', '- **Week 6 — Environment: climate change, disasters and preparedness:** Climate is the usual weather of a place over many years. Climate change is long-term warming/change caused mainly by human burning of fossil fuels and deforestation. Coverage: Effects in Nigeria; Disasters and preparedness. Activities: School disaster-preparedness walk; weather/climate sorting. Resources: Disaster picture cards, school plan.', 'TOPIC: Environment: climate change, disasters and preparedness

Meaning: Climate is the usual weather of a place over many years. Climate change is long-term warming/change caused mainly by human burning of fossil fuels and deforestation.

Effects in Nigeria:
1. Heavier floods in some places, drought and desert spread in the north, hotter days and changing rainfall for farmers.
2. Floods destroy homes, farms, roads and spread water diseases.
3. Bush burning, tree cutting and blocked drains worsen flooding and erosion.
4. Planting trees, clearing drains, proper waste disposal and clean energy reduce harm.

Disasters and preparedness:
1. Common disasters: floods, fire, building collapse, road accidents, epidemics.
2. Preparedness: know exits, keep emergency numbers, store water/food/documents safely, obey warnings.
3. During floods: move to high ground, never walk/drive through flood water, avoid fallen electric wires.
4. Agencies such as NEMA/SEMA and fire services help; communities must also prepare.'),
(7, 'Peace and security: resolving conflict without violence', '["7", "Peace and security: resolving conflict without violence", "Use dialogue/mediation and stay security-conscious", "Conflict role-play with mediation steps", "Conflict scenario cards"]', '- **Week 7 — Peace and security: resolving conflict without violence:** Peace is living together without violence, with justice and respect. Security is protection of lives and property from danger and crime. Coverage: Resolving conflict; Security awareness. Activities: Conflict role-play with mediation steps. Resources: Conflict scenario cards.', 'TOPIC: Peace and security: resolving conflict without violence

Meaning: Peace is living together without violence, with justice and respect. Security is protection of lives and property from danger and crime.

Resolving conflict:
1. Conflict starts from misunderstanding, scarce resources, insults or injustice.
2. Steps: calm down, listen to each side, state feelings respectfully, find common ground, agree and forgive.
3. Mediation uses a neutral third person (teacher, elder, counsellor) to help settle disputes.
4. Never use weapons, cults, gangs or mob action; report threats to adults/authorities.

Security awareness:
1. Know emergency numbers and trusted adults; report suspicious objects/persons to security, do not touch unknown objects.
2. Avoid lonely/dark places, keep valuables safe, and tell adults your movements.
3. Security agencies include Police, Army, NSCDC and road-safety corps (FRSC); respect and cooperate with them lawfully.
4. Online security: protect passwords and report strangers/threats (see Digital Literacy).'),
(8, 'Money and enterprise: banking, tax and avoiding fraud', '["8", "Money and enterprise: banking, tax and avoiding fraud", "Explain banking, tax, enterprise and fraud prevention", "Bank role-play; enterprise idea pitching; fraud scenario spotting", "Play money, bank forms sample, scenario cards"]', '- **Week 8 — Money and enterprise: banking, tax and avoiding fraud:** Enterprise is starting and running a business to provide goods/services and earn profit honestly. Banks keep money safe and help payments, savings and loans. Coverage: Banking and tax; Avoiding fraud. Activities: Bank role-play; enterprise idea pitching; fraud scenario spotting. Resources: Play money, bank forms sample, scenario cards.', 'TOPIC: Money and enterprise: banking, tax and avoiding fraud

Meaning: Enterprise is starting and running a business to provide goods/services and earn profit honestly. Banks keep money safe and help payments, savings and loans.

Banking and tax:
1. Savings accounts keep money safe and may earn interest (extra money paid by the bank); current accounts allow frequent payments/cheques/transfers.
2. Use ATMs, transfers and POS carefully; keep PINs secret and confirm recipient details.
3. Tax is money citizens/businesses pay government for roads, schools, hospitals and security.
4. Honest records, receipts and separating business/personal money help enterprises grow.

Avoiding fraud:
1. Fraud is cheating people of money/property by lies; it is a crime.
2. Beware too-good-to-be-true investments, fake alerts, impersonation and requests for PIN/OTP (secret codes) — banks never ask for PIN/OTP.
3. Verify before paying; involve adults for money matters; report fraud to bank/police.
4. Earn money honestly; quick-money schemes often end in loss or prison.'),
(9, 'Transport, communication and media literacy', '["9", "Transport, communication and media literacy", "Compare transport/communication and judge media messages", "Transport/communication chart; advert analysis", "Picture cards, sample adverts/news"]', '- **Week 9 — Transport, communication and media literacy:** Transport moves people and goods; communication shares information. Media are channels such as radio, television, newspapers and social media. Coverage: Transport and communication; Media literacy. Activities: Transport/communication chart; advert analysis. Resources: Picture cards, sample adverts/news.', 'TOPIC: Transport, communication and media literacy

Meaning: Transport moves people and goods; communication shares information. Media are channels such as radio, television, newspapers and social media.

Transport and communication:
1. Road, rail, water and air transport each suit different distances/loads/costs.
2. Modern communication: phone calls, messages, email, video calls and social media are fast and wide.
3. Traditional communication: town criers, drums, bells and messengers still serve communities.
4. Use transport/communication safely and respectfully; obey road rules and phone manners.

Media literacy:
1. Ask: who made this message, why, and what evidence is given?
2. Adverts persuade people to buy; check needs, price and quality before buying.
3. Fake news spreads quickly; verify with trusted sources before sharing.
4. Limit screen time, protect privacy, and balance media with study, play and family time.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Show term learning", "Quiz games; mock election/project", "All term materials"]', '- **Week 10 — Revision and challenge:** Revision helps us remember and use what we learned in Social and Citizenship Studies this term. Coverage: What we learned. Activities: Quiz games; mock election/project. Resources: All term materials.', 'TOPIC: Revision and challenge

Meaning: Revision helps us remember and use what we learned in Social and Citizenship Studies this term.

What we learned:
1. Leadership, government tiers/arms, constitution, rights/duties and elections.
2. Patriotism, tolerance, environment/disasters and peace/security.
3. Money/enterprise, fraud prevention, transport, communication and media literacy.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'social-citizenship-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'social-citizenship-studies', 'Social and Citizenship Studies', 'social-citizenship', 8, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '["[Vet.]", "[Vet mandates simply.]"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Citizenship: rights, duties and the constitution', '["1", "Citizenship: rights, duties and the constitution", "State rights/duties of citizens and role of constitution/rule of law", "Rights/duties sorting", "Constitution extract, cards"]', '- **Week 1 — Citizenship: rights, duties and the constitution:** Citizenship by birth/registration/naturalisation simply, fundamental rights, duties. Activities: Rights/duties sorting. Resources: Constitution extract, cards.', 'TOPIC: Citizenship: rights, duties and the constitution

Meaning: A citizen is a legal member of a country with rights and duties. The constitution is the supreme law of the country.

Rights of citizens:
1. Right to life, dignity, personal liberty, fair hearing, privacy and freedom of thought/religion.
2. Freedom of expression, assembly, association and movement.
3. Freedom from discrimination; right to own property. Free/adequate education is a constitutional goal the government must pursue as provided by law (not a Chapter IV fundamental right).

Duties and rule of law:
1. Obey laws, pay taxes, respect others'' rights, protect public property, respect the National Flag, Anthem and Pledge, and vote when of age (a right — good citizens use it).
2. Rule of law means everyone, including leaders, must obey the law.
3. Rights end where another person''s rights begin.'),
(2, 'Government: tiers, arms and elections', '["2", "Government: tiers, arms and elections", "Distinguish federal/state/local government and legislature/executive/judiciary; explain voting", "Government chart; mock election", "Government chart, ballot box"]', '- **Week 2 — Government: tiers, arms and elections:** Three tiers, three arms, INEC, voting age 18, secret ballot. Activities: Government chart; mock election. Resources: Government chart, ballot box.', 'TOPIC: Government: tiers, arms and elections

Meaning: Government is the body that makes, carries out and interprets laws for a country or community.

Tiers and arms:
1. Federal Government handles defence, currency, foreign affairs; State Governments handle state matters; Local Governments handle grassroots services.
2. Legislature makes laws (National/State Assemblies); Executive implements (President/Governors/Chairmen); Judiciary interprets laws (courts).
3. Separation of powers prevents one arm from becoming too powerful.

Elections:
1. Citizens aged 18 and above may vote; INEC conducts federal/state elections.
2. Voting is by secret ballot; results should be accepted peacefully or challenged in court.
3. Do not sell votes or fight during elections.'),
(3, 'Leadership, integrity and accountability', '["3", "Leadership, integrity and accountability", "Show integrity; explain accountability and anti-corruption", "Scenario discussion", "Scenario cards"]', '- **Week 3 — Leadership, integrity and accountability:** Leadership qualities, corruption effects, EFCC/ICPC awareness, transparency. Activities: Scenario discussion. Resources: Scenario cards.', 'TOPIC: Leadership, integrity and accountability

Meaning: Integrity is being honest and doing right even when nobody is watching. Accountability means leaders must explain their actions and use of resources.

Good leadership:
1. A good leader serves others, listens, is fair, keeps promises and leads by example.
2. Class/school leaders should not use position for personal gain or bullying.

Corruption and accountability:
1. Corruption is dishonest use of position for personal gain, such as bribery and stealing public funds.
2. It steals money for roads, schools and hospitals and destroys trust.
3. Transparency means doing things openly so people can see how money and resources are used.
4. Agencies such as the EFCC (Economic and Financial Crimes Commission) and ICPC (Independent Corrupt Practices and Other Related Offences Commission) fight corruption; citizens report wrongdoing safely and refuse bribes.'),
(4, 'Family, community, inclusion and respect', '["4", "Family, community, inclusion and respect", "Value family/community roles; respect differences and persons with disabilities", "Discussion; community project planning", "Picture cards"]', '- **Week 4 — Family, community, inclusion and respect:** Family types/roles, community development, inclusion, gender respect, disability etiquette. Activities: Discussion; community project planning. Resources: Picture cards.', 'TOPIC: Family, community, inclusion and respect

Meaning: Inclusion means everyone, whatever their ability, background or gender, is respected and given fair opportunity to participate.

Family and community:
1. Families provide love, care, training and support; children obey and help at home.
2. Communities develop when people cooperate: clean-ups, security, school support.
3. Respect elders, neighbours and people of other ethnic/religious groups.

Inclusion:
1. Persons with disabilities have rights to education, access and respect; offer help politely, do not mock.
2. Boys and girls both deserve education and opportunity.
3. Bullying and discrimination are wrong; report them to adults.'),
(5, 'Environment: climate change, waste and flooding', '["5", "Environment: climate change, waste and flooding", "Explain climate change causes/effects and actions to protect environment", "Environment audit; poster making", "Charts, posters"]', '- **Week 5 — Environment: climate change, waste and flooding:** Greenhouse gases simply, deforestation, waste management, flooding, tree planting. Activities: Environment audit; poster making. Resources: Charts, posters.', 'TOPIC: Environment: climate change, waste and flooding

Meaning: Climate change is long-term change in weather patterns, mainly from human activities that trap heat in the atmosphere.

Causes and effects:
1. Burning fossil fuels, deforestation and bush burning increase greenhouse gases.
2. Effects include hotter weather, irregular rain, flooding, drought and harm to farming/health.
3. Dumping waste in drains blocks water and worsens flooding and disease.

Protecting our environment:
1. Plant and care for trees; do not burn bush carelessly.
2. Reduce, reuse, recycle; dispose of waste properly; keep drains clear.
3. Save water/electricity; use energy wisely; educate others.'),
(6, 'Security, peace and conflict resolution', '["6", "Security, peace and conflict resolution", "Apply personal/community security and peaceful conflict resolution", "Role play; emergency drill awareness", "Scenario cards"]', '- **Week 6 — Security, peace and conflict resolution:** Security agencies, emergency numbers awareness, mediation, tolerance. Activities: Role play; emergency drill awareness. Resources: Scenario cards.', 'TOPIC: Security, peace and conflict resolution

Meaning: Security is protection of life and property from danger. Conflict resolution is settling disagreements peacefully.

Staying safe:
1. Know trusted adults and safe places; do not follow strangers or share personal details.
2. Report suspicious objects/persons to adults/security; do not touch unknown objects.
3. Security agencies include Police, Civil Defence and others; respect lawful instructions. [Confirm local emergency numbers before teaching.]

Making peace:
1. Listen to both sides, speak calmly, find the real problem, agree a fair solution.
2. Mediation uses a neutral person to help settle disputes.
3. Tolerance means respecting different beliefs/opinions without violence.'),
(7, 'Money and enterprise: budgeting, saving, borrowing and consumer rights', '["7", "Money and enterprise: budgeting, saving, borrowing and consumer rights", "Make a budget; explain saving/borrowing risks and consumer rights", "Budget exercise; shop role play", "Budget sheets, play money"]', '- **Week 7 — Money and enterprise: budgeting, saving, borrowing and consumer rights:** Income/expenditure, savings, interest, loans caution, taxes simply, consumer rights. Activities: Budget exercise; shop role play. Resources: Budget sheets, play money.', 'TOPIC: Money and enterprise: budgeting, saving, borrowing and consumer rights

Meaning: A budget is a plan for how money will be earned, spent and saved. Saving is keeping part of money for future needs.

Budgeting and saving:
1. List income, needs first (food, transport, school), then wants.
2. Save regularly, even small amounts, in a safe place/bank with parents'' guidance.
3. Keep records of money received and spent.

Borrowing, tax and consumer rights:
1. Borrowing must be repaid, often with interest; borrow only for real needs and with a repayment plan.
2. Taxes fund public services; adults/businesses pay tax as law requires.
3. Consumers have rights to safe goods, correct information and fair treatment; check expiry dates and receipts.'),
(8, 'Transport, communication and media literacy', '["8", "Transport, communication and media literacy", "Compare transport/communication; identify fake news and verify information", "Media examples sorting", "Newspaper/phone examples (teacher-led)"]', '- **Week 8 — Transport, communication and media literacy:** Road/rail/air/water transport, communication media, fake news checks. Activities: Media examples sorting. Resources: Newspaper/phone examples (teacher-led).', 'TOPIC: Transport, communication and media literacy

Meaning: Media literacy is the ability to access, understand, evaluate and create media messages wisely.

Transport and communication:
1. Transport modes: road, rail, air and water — each has cost, speed and safety considerations.
2. Communication has grown from town criers/drums/letters to radio, television, phones and internet.
3. Obey road rules and use transport safely.

Fighting fake news:
1. Fake news is false information spread as if true, often to deceive or cause panic.
2. Check source, date, author and other trusted reports before sharing.
3. Do not forward alarming messages without verification; ask adults/teachers.'),
(9, 'National unity and transition to JSS', '["9", "National unity and transition to JSS", "Value unity in diversity; state responsibilities of a JSS student", "Discussion; pledge/goal writing", "Map, symbols chart"]', '- **Week 9 — National unity and transition to JSS:** Ethnic diversity, national symbols revised, unity, study habits, school rules. Activities: Discussion; pledge/goal writing. Resources: Map, symbols chart.', 'TOPIC: National unity and transition to JSS

Meaning: National unity is citizens of different groups living together in peace as one country.

Unity in diversity:
1. Nigeria has many ethnic groups, languages and religions — diversity is strength when we respect one another.
2. National symbols (flag, anthem, coat of arms) remind us we are one nation.
3. Avoid tribal/religious insults; judge people by character.

Ready for JSS:
1. Follow school rules, respect teachers/seniors, keep uniform and books neat.
2. Plan study time, do homework, ask questions, join positive clubs/sports.
3. Choose friends wisely; refuse drugs, cultism and examination malpractice. [Age-appropriate warning.]'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Apply citizenship knowledge in scenarios and projects", "Quiz games; scenario circuit", "All term cards"]', '- **Week 10 — Revision and challenge:** Revision of Weeks 1–9. No new topic. Activities: Quiz games; scenario circuit. Resources: All term cards.', 'TOPIC: Revision and challenge

Meaning: Revision is going over learnt civic knowledge until it guides daily behaviour.

Revision topics:
1. Citizenship, government, leadership and inclusion.
2. Environment, security/peace and money.
3. Media literacy, unity and JSS readiness.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'social-citizenship-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery2', 'yoruba-language', 'Yoruba Language', 'yoruba', 3, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["> ⚠️ **FLAG FOR MUBARAK — VET BEFORE PRINTING:** All Yoruba tone marks, spelling and underdots (ẹ, ọ, ṣ) in this file must be vetted by Mubarak himself before this is printed or given to teachers. Tone marks change meaning in Yoruba. Do not print until Mubarak has checked every Yoruba word, greeting, command and sentence.", "> ⚠️ **FLAG FOR MUBARAK — VET BEFORE PRINTING:** Tone marks, spelling and underdots (ẹ, ọ, ṣ) in this whole file are for Mubarak''s own vetting before printing. Do not print until Mubarak has checked them."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Alphabet I — Recognising and Pronouncing', '["1", "Alphabet I — Recognising and Pronouncing", "The 25 letters; letter sounds; letters with underdots and gb", "Pupils will be able to recognise the 25 Yoruba letters and pronounce each letter sound.", "Letter card matching; sound-and-point game; sing/chant the alphabet.", "Large letter cards (a–y Yoruba set), alphabet chart"]', '- **Week 1 — Alphabet I — Recognising and Pronouncing:** Subtopics: The 25 letters; letter sounds; letters with underdots and gb. Objectives: Pupils will be able to recognise the 25 Yoruba letters and pronounce each letter sound. Activities: Letter card matching; sound-and-point game; sing/chant the alphabet. Resources: Large letter cards (a–y Yoruba set), alphabet chart.', 'TOPIC: The Yoruba Alphabet — Recognising and Pronouncing Letters

Meaning: The alphabet is all the letters we use to read and write a language. Yoruba has 25 letters.

The 25 Yoruba Letters:
1. a
2. b
3. d
4. e
5. ẹ
6. f
7. g
8. gb
9. h
10. i
11. j
12. k
13. l
14. m
15. n
16. o
17. ọ
18. p
19. r
20. s
21. ṣ
22. t
23. u
24. w
25. y

Note: Yoruba does not have the letters c, q, v, x and z.

Special Letters:
1. ẹ has a dot under it. It sounds different from e.
2. ọ has a dot under it. It sounds different from o.
3. ṣ has a dot under it. It sounds like "sh" in "shoe".
4. gb is two letters written together, but it is one letter sound in Yoruba.

Examples:
1. e — as in ilé (house), the last sound.
2. ẹ — as in ẹja (fish), the first sound.
3. o — as in omi (water), the first sound.
4. ọ — as in ọmọ (child), the first sound.
5. ṣ — as in ṣeré (play).
6. gb — as in gbọ́ (hear/listen).'),
(2, 'Alphabet II — Writing Vowels and Consonants', '["2", "Alphabet II — Writing Vowels and Consonants", "7 oral vowels; consonants; writing letters", "Pupils will be able to name the 7 vowels, name consonants, and write vowels and simple consonants.", "Trace and write letters; vowel/consonant sorting cards; air writing.", "Slates/exercise books, pencils, letter cards, sand tray"]', '- **Week 2 — Alphabet II — Writing Vowels and Consonants:** Subtopics: 7 oral vowels; consonants; writing letters. Objectives: Pupils will be able to name the 7 vowels, name consonants, and write vowels and simple consonants. Activities: Trace and write letters; vowel/consonant sorting cards; air writing. Resources: Slates/exercise books, pencils, letter cards, sand tray.', 'TOPIC: Vowels and Consonants — Writing Letters

Meaning: Vowels are letter sounds we make with an open mouth. Consonants are the other letter sounds. We join consonants and vowels to make syllables and words.

The 7 Oral Vowels:
1. a
2. e
3. ẹ
4. i
5. o
6. ọ
7. u

The Consonants:
1. b
2. d
3. f
4. g
5. gb
6. h
7. j
8. k
9. l
10. m
11. n
12. p
13. r
14. s
15. ṣ
16. t
17. w
18. y

Note: There are 7 vowels and 18 consonants. 7 + 18 = 25 letters.

Writing Letters:
1. Start at the top and write slowly.
2. Write ẹ with a dot under the e.
3. Write ọ with a dot under the o.
4. Write ṣ with a dot under the s.
5. Write gb together with no space between g and b.

Examples:
1. Vowels: a, e, ẹ, i, o, ọ, u.
2. Consonants: b, d, f, g, gb, h, j, k, l, m, n, p, r, s, ṣ, t, w, y.'),
(3, 'Syllables — Two Letters', '["3", "Syllables — Two Letters", "Consonant + vowel syllables; reading syllable rows", "Pupils will be able to join a consonant and a vowel to read two-letter syllables like ba, be, bẹ.", "Build syllables with letter cards; read syllable rows aloud; syllable bingo.", "Consonant and vowel cards, syllable chart"]', '- **Week 3 — Syllables — Two Letters:** Subtopics: Consonant + vowel syllables; reading syllable rows. Objectives: Pupils will be able to join a consonant and a vowel to read two-letter syllables like ba, be, bẹ. Activities: Build syllables with letter cards; read syllable rows aloud; syllable bingo. Resources: Consonant and vowel cards, syllable chart.', 'TOPIC: Syllables with Two Letters

Meaning: A syllable is a part of a word we say in one beat. A two-letter syllable is one consonant joined to one vowel.

How to Make a Syllable:
1. Take a consonant, like b.
2. Add a vowel, like a.
3. Read them together: ba.

Syllables with b:
1. ba
2. be
3. bẹ
4. bi
5. bo
6. bọ
7. bu

Syllables with m:
1. ma
2. me
3. mẹ
4. mi
5. mo
6. mọ
7. mu

Syllables with t:
1. ta
2. te
3. tẹ
4. ti
5. to
6. tọ
7. tu

Syllables with l:
1. la
2. le
3. lẹ
4. li
5. lo
6. lọ
7. lu

Syllables with gb and ṣ:
1. gba, gbe, gbẹ, gbi, gbo, gbọ, gbu
2. ṣa, ṣe, ṣẹ, ṣi, ṣo, ṣọ, ṣu

Note: Every syllable row has 7 syllables because Yoruba has 7 vowels. The vowel changes the sound: ba, be, bẹ, bi, bo, bọ, bu.'),
(4, 'Words — Two Syllables', '["4", "Words — Two Syllables", "Joining syllables to make words; common two-syllable words", "Pupils will be able to join two syllables to read simple words like ìwé, ilé, omi and ẹja.", "Syllable-card word building; picture-word matching; read word cards.", "Syllable cards, word/picture cards (book, house, water, fish, chair, child, mother, father)"]', '- **Week 4 — Words — Two Syllables:** Subtopics: Joining syllables to make words; common two-syllable words. Objectives: Pupils will be able to join two syllables to read simple words like ìwé, ilé, omi and ẹja. Activities: Syllable-card word building; picture-word matching; read word cards. Resources: Syllable cards, word/picture cards (book, house, water, fish, chair, child, mother, father).', 'TOPIC: Words with Two Syllables

Meaning: A word is made by joining syllables together. A two-syllable word has two beats when we say it.

How to Make a Word:
1. Take one syllable, like ì.
2. Add another syllable, like wé.
3. Read them together: ìwé (book).

Examples of Two-Syllable Words:
1. ìwé — book
2. ilé — house
3. omi — water
4. ẹja — fish
5. àga — chair
6. ọmọ — child
7. ìyá — mother
8. bàbá — father
9. ajá — dog
10. ẹyẹ — bird

Reading the Words:
1. ì-wé: ìwé
2. i-lé: ilé
3. o-mi: omi
4. ẹ-ja: ẹja
5. à-ga: àga
6. ọ-mọ: ọmọ
7. ì-yá: ìyá
8. bà-bá: bàbá
9. a-já: ajá
10. ẹ-yẹ: ẹyẹ

Note: The small marks on letters are tone marks. They show how the voice goes up, down or stays in the middle. Tone marks help us say the word correctly.'),
(5, 'Short Sentences — 3 to 4 Words', '["5", "Short Sentences — 3 to 4 Words", "Simple sentences; reading a short sentence", "Pupils will be able to read and say short sentences of 3–4 words.", "Sentence strip building; read-and-act; picture-sentence matching.", "Sentence strips, word cards, picture cards"]', '- **Week 5 — Short Sentences — 3 to 4 Words:** Subtopics: Simple sentences; reading a short sentence. Objectives: Pupils will be able to read and say short sentences of 3–4 words. Activities: Sentence strip building; read-and-act; picture-sentence matching. Resources: Sentence strips, word cards, picture cards.', 'TOPIC: Short Sentences

Meaning: A sentence is a group of words that tells a complete thing. A short sentence has only a few words.

Examples of Short Sentences:
1. Mo ní ìwé. — I have a book.
2. Mo fẹ́ omi. — I want water.
3. Mo ń lọ sí ilé-ìwé. — I am going to school.
4. Ìyá wà ní ilé. — Mother is at home.
5. Ọmọ náà ń ṣeré. — The child is playing.
6. Ajá náà tóbi. — The dog is big.
7. Bàbá wà ní oko. — Father is at the farm.
8. Mo rí ẹja. — I see a fish.

Words in the Sentences:
1. Mo — I
2. ní — have / at, in (by tone and use)
3. fẹ́ — want
4. ń lọ — am going
5. sí — to
6. ilé-ìwé — school (house of books)
7. mi — my
8. wà — is (present, at a place)
9. náà — the / that
10. ń ṣeré — is playing
11. tóbi — is big
12. rí — see

Note: ilé-ìwé means school. It joins ilé (house) and ìwé (book): house of books.'),
(6, 'Greetings', '["6", "Greetings", "Morning, afternoon, evening greetings; thank you; welcome; goodbye", "Pupils will be able to greet in Yoruba at the right time of day and say thank you, welcome and goodbye.", "Greeting role play; time-of-day picture game; greeting song/chant.", "Morning/afternoon/evening picture cards"]', '- **Week 6 — Greetings:** Subtopics: Morning, afternoon, evening greetings; thank you; welcome; goodbye. Objectives: Pupils will be able to greet in Yoruba at the right time of day and say thank you, welcome and goodbye. Activities: Greeting role play; time-of-day picture game; greeting song/chant. Resources: Morning/afternoon/evening picture cards.', 'TOPIC: Greetings in Yoruba

Meaning: A greeting is what we say when we meet a person, to show respect and kindness. In Yoruba, we greet by the time of day.

Greetings by Time of Day:
1. Ẹ kú àárọ̀. — Good morning.
2. Ẹ kú ọ̀sán. — Good afternoon.
3. Ẹ kú ìrọ̀lẹ́. — Good evening.

Other Greetings and Kind Words:
1. Báwo ni? — How are you?
2. Mo wà dáadáa. — I am fine.
3. Ẹ ṣé. — Thank you.
4. Káàbọ̀. — Welcome.
5. Ó dàbọ̀. — Goodbye.
6. Ẹ kú iṣẹ́. — Well done / greeting for work. (Literally: greeting for the work.)
7. Ẹ pẹ̀lẹ́. — Sorry / greeting of sympathy, said when someone is hurt, tired or has had trouble.

Examples:
1. In the morning, we say: Ẹ kú àárọ̀.
2. In the afternoon, we say: Ẹ kú ọ̀sán.
3. In the evening, we say: Ẹ kú ìrọ̀lẹ́.
4. When someone helps us, we say: Ẹ ṣé.
5. When a visitor or elder comes, we say: Ẹ káàbọ̀.
6. When we are leaving, we say: Ó dàbọ̀.

Showing Respect in Greeting:
1. Greet elders first.
2. Speak politely and smile.
3. Boys may prostrate (dọ̀bálẹ̀) and girls may kneel (ìkúnlẹ̀) to greet elders, as the family teaches.'),
(7, 'Commands and Requests', '["7", "Commands and Requests", "Simple commands; please; classroom commands", "Pupils will be able to understand and obey simple Yoruba commands and make a polite request with jọ̀wọ́.", "Command-and-do game (Simon Says style); request role play.", "Classroom objects (book, chair, door)"]', '- **Week 7 — Commands and Requests:** Subtopics: Simple commands; please; classroom commands. Objectives: Pupils will be able to understand and obey simple Yoruba commands and make a polite request with jọ̀wọ́. Activities: Command-and-do game (Simon Says style); request role play. Resources: Classroom objects (book, chair, door).', 'TOPIC: Commands and Requests

Meaning: A command tells a person what to do. A request asks a person politely to do something. We add jọ̀wọ́ (please) to make a request polite.

Simple Commands:
1. Jókòó. — Sit down.
2. Dìde. — Stand up.
3. Wá. — Come.
4. Lọ. — Go.
5. Dákẹ́. — Be quiet.
6. Gbọ́. — Listen / hear.
7. Wo ìwé rẹ. — Look at your book.
8. Ṣí ìwé rẹ. — Open your book.
9. Pa ìwé rẹ dé. — Close your book.
10. Kọ ọ́ sílẹ̀. — Write it down.

Polite Requests:
1. Jọ̀wọ́, fún mi ní omi. — Please, give me water.
2. Jọ̀wọ́, ṣí ilẹ̀kùn náà. — Please, open the door.
3. Jọ̀wọ́, ràn mí lọ́wọ́. — Please, help me.

Words in the Commands:
1. jọ̀wọ́ — please
2. ìwé — book
3. rẹ — your
4. ilẹ̀kùn — door
5. omi — water

Note: Commands are short. Requests are polite because we say jọ̀wọ́ (please) and Ẹ ṣé (thank you) after.'),
(8, 'Reading Simple Words', '["8", "Reading Simple Words", "Reading word cards; word-picture meaning", "Pupils will be able to read simple Yoruba words aloud and say/show their meaning.", "Word card reading; match word to picture/object; reading race in pairs.", "Word cards, real objects/pictures"]', '- **Week 8 — Reading Simple Words:** Subtopics: Reading word cards; word-picture meaning. Objectives: Pupils will be able to read simple Yoruba words aloud and say/show their meaning. Activities: Word card reading; match word to picture/object; reading race in pairs. Resources: Word cards, real objects/pictures.', 'TOPIC: Reading Simple Words

Meaning: Reading is saying the words we see written down. We read a word syllable by syllable, then say the whole word.

Words About Home and Family:
1. ilé — house
2. ìyá — mother
3. bàbá — father
4. ọmọ — child
5. àga — chair
6. omi — water

Words About School:
1. ìwé — book
2. ilé-ìwé — school
3. àga — chair

Words About Animals and Nature:
1. ẹja — fish
2. ajá — dog
3. ẹyẹ — bird
4. òjò — rain
5. oòrùn — sun

How to Read a Word:
1. Look at the first syllable.
2. Look at the second syllable.
3. Join them and say the whole word.
4. Example: ọ-mọ: ọmọ (child).
5. Example: ẹ-ja: ẹja (fish).

Note: Underdots matter. ẹ is not e, ọ is not o, and ṣ is not s. Tone marks matter too.'),
(9, 'Reading and Understanding Simple Sentences', '["9", "Reading and Understanding Simple Sentences", "Reading sentences; answering simple questions on a sentence", "Pupils will be able to read a simple sentence and show they understand it by acting, pointing or answering.", "Read-and-act; read-and-point to picture; simple question and answer.", "Sentence cards, picture cards"]', '- **Week 9 — Reading and Understanding Simple Sentences:** Subtopics: Reading sentences; answering simple questions on a sentence. Objectives: Pupils will be able to read a simple sentence and show they understand it by acting, pointing or answering. Activities: Read-and-act; read-and-point to picture; simple question and answer. Resources: Sentence cards, picture cards.', 'TOPIC: Reading and Understanding Simple Sentences

Meaning: Understanding a sentence means knowing what the sentence is telling us. We show we understand by acting it, pointing to the right picture, or answering a question.

Sentences to Read:
1. Mo ń lọ sí ilé-ìwé. — I am going to school.
2. Ìyá mi wà ní ilé. — My mother is at home.
3. Ọmọ náà ń ṣeré. — The child is playing.
4. Mo fẹ́ omi. — I want water.
5. Ajá náà tóbi. — The dog is big.
6. Mo ní ìwé. — I have a book.
7. Bàbá mi wà ní oko. — My father is at the farm.
8. Ẹja wà nínú omi. — The fish is in the water.

Questions and Answers:
1. Question: Ta ló ń ṣeré? (Who is playing?) Answer: Ọmọ náà. (The child.)
2. Question: Kí ni o fẹ́? (What do you want?) Answer: Mo fẹ́ omi. (I want water.)
3. Question: Níbo ni ìyá mi wà? (Where is my mother?) Answer: Ìyá mi wà ní ilé. (My mother is at home.)

Words to Know:
1. Ta ni? — Who?
2. Kí ni? — What?
3. Níbo ni? — Where?
4. nínú — inside / in
5. oko — farm'),
(10, 'Revision', '["10", "Revision", "Revision of Weeks 1–9", "Pupils will be able to show what they remember: letters, syllables, words, sentences, greetings and commands.", "Revision games circuit: letter hunt, syllable building, word reading, greeting/command role play.", "All term letter, syllable, word and sentence cards"]', '- **Week 10 — Revision:** Subtopics: Revision of Weeks 1–9. Objectives: Pupils will be able to show what they remember: letters, syllables, words, sentences, greetings and commands. Activities: Revision games circuit: letter hunt, syllable building, word reading, greeting/command role play. Resources: All term letter, syllable, word and sentence cards.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision means learning again what we have learned before, so that we remember it well.

Things We Learned This Term:
1. Yoruba has 25 letters: a b d e ẹ f g gb h i j k l m n o ọ p r s ṣ t u w y.
2. Yoruba does not have c, q, v, x and z.
3. The 7 vowels are: a e ẹ i o ọ u.
4. A syllable joins a consonant and a vowel: ba be bẹ bi bo bọ bu.
5. Two-syllable words: ìwé (book), ilé (house), omi (water), ẹja (fish), àga (chair), ọmọ (child), ìyá (mother), bàbá (father).
6. Short sentences: Mo ní ìwé. Mo fẹ́ omi. Mo ń lọ sí ilé-ìwé.
7. Greetings: Ẹ kú àárọ̀ (good morning), Ẹ kú ọ̀sán (good afternoon), Ẹ kú ìrọ̀lẹ́ (good evening), Ẹ ṣé (thank you).
8. Commands: Jókòó (sit down), Dìde (stand up), Wá (come), Lọ (go).
9. Polite request: Jọ̀wọ́ (please).
10. Reading sentences and showing we understand them.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery2' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary1', 'yoruba-language', 'Yoruba Language', 'yoruba', 3, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["> ⚠️ **FLAG — VET BEFORE PRINTING:** All Yoruba spelling, tone marks (´ high, ` low, unmarked mid) and underdots (ẹ, ọ, ṣ) in this file must be vetted by a competent Yoruba teacher / Mubarak before printing. Tone marks change meaning in Yoruba. Week 2 uses a small vetted set only — do not expand tone-mark exercises before vetting. Months/days/number forms in Week 7 also require vetting.", "All forms below require vetting before printing."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Longer words: three-syllable word building', '["1", "Longer words: three-syllable word building", "Joining three syllables; reading three-syllable words", "Build and read three-syllable Yoruba words", "Syllable-card building; word reading in pairs", "Syllable/word cards"]', '- **Week 1 — Longer words: three-syllable word building:** Subtopics: Joining three syllables; reading three-syllable words. Objectives: Build and read three-syllable Yoruba words. Activities: Syllable-card building; word reading in pairs. Resources: Syllable/word cards.', 'TOPIC: Three-Syllable Words (Ọ̀rọ̀ Onísílébù Mẹ́ta)

Meaning: A syllable (sílébù) is a part of a word we say in one beat. A three-syllable word has three beats. We join three syllables to build and read longer words.

How to Build a Three-Syllable Word:
1. Say the first syllable.
2. Say the second syllable.
3. Say the third syllable.
4. Join all three and read the whole word.

Examples of Three-Syllable Words:
1. ọ-mọ-dé = ọmọdé — child
2. à-kà-rà = àkàrà — bean cake (akara)
3. à-gbà-do = àgbàdo — maize/corn
4. à-dú-rà = àdúrà — prayer
5. ì-dán-wò = ìdánwò — test/examination
6. o-lù-kọ́ = olùkọ́ — teacher
7. ì-lẹ̀-kùn = ìlẹ̀kùn — door
8. fè-rè-sé = fèrèsé — window
9. à-bú-rò = àbúrò — younger brother/sister
10. ì-kò-kò = ìkòkò — pot

Reading Longer Words:
1. Read syllable by syllable first.
2. Then read the whole word smoothly.
3. Say the meaning of the word.
4. Use the word in a short sentence.

Examples in Sentences:
1. Ọmọdé ń ṣeré. — The child is playing.
2. Olùkọ́ wà ní ilé-ìwé. — The teacher is in the school.
3. Mo jẹ àkàrà. — I ate akara.'),
(2, 'Tone marks: hearing and marking simple words', '["2", "Tone marks: hearing and marking simple words", "High, low, mid tone; vetted word set only", "Hear and mark tones on the vetted set", "Listen-and-point tone game; mark tones on word cards", "Vetted tone word cards"]', '- **Week 2 — Tone marks: hearing and marking simple words:** Subtopics: High, low, mid tone; vetted word set only. Objectives: Hear and mark tones on the vetted set. Activities: Listen-and-point tone game; mark tones on word cards. Resources: Vetted tone word cards.', 'TOPIC: Tone Marks (Àmì Ohùn)

Meaning: Yoruba is a tone language. The tone — how high or low our voice goes — can change the meaning of a word. Tone marks show the tone in writing.

The Three Tones:
1. High tone — voice goes up. Mark: ´ (for example á, é, ẹ́, í, ó, ọ́, ú).
2. Low tone — voice goes down. Mark: ` (for example à, è, ẹ̀, ì, ò, ọ̀, ù).
3. Mid tone — voice stays in the middle. No mark (for example a, e, ẹ, i, o, ọ, u).

Vetted Word Set for This Week:
1. bàbá — father (low, high)
2. ìyá — mother (low, high)
3. ọmọ — child (mid, mid)
4. ilé — house (mid, high)
5. ìwé — book (low, high)
6. omi — water (mid, mid)
7. ẹja — fish (mid, mid)
8. aṣọ — cloth/clothes (mid, mid)
9. ọjà — market (mid, low)
10. ìlú — town (low, high)

Tone Can Change Meaning — Examples to Hear:
1. ọkọ — husband.
2. ọkọ̀ — vehicle.
3. The words look alike. The tone mark on the last ọ is different, and the meaning is different.

Marking Tones Carefully:
1. Listen to the word first.
2. Say it slowly, syllable by syllable.
3. Mark high tone with ´ and low tone with `.
4. Leave mid tone without a mark.
5. Keep underdots: ẹ, ọ, ṣ are different letters from e, o, s.

Importance of Tone Marks:
1. Tone marks help us read words correctly.
2. Tone marks stop confusion between words that look alike.
3. Good tone makes our Yoruba clear and correct.'),
(3, 'Reading short sentences fluently', '["3", "Reading short sentences fluently", "Sentence reading with expression; fluency", "Read short Yoruba sentences fluently", "Choral and pair sentence reading; read-and-act", "Sentence strips/cards"]', '- **Week 3 — Reading short sentences fluently:** Subtopics: Sentence reading with expression; fluency. Objectives: Read short Yoruba sentences fluently. Activities: Choral and pair sentence reading; read-and-act. Resources: Sentence strips/cards.', 'TOPIC: Reading Sentences (Kíkà Gbólóhùn)

Meaning: A sentence (gbólóhùn) is a group of words that makes complete sense. Fluent reading is reading smoothly, without stopping at every word, with expression.

Sentences to Read:
1. Mo ń lọ sí ilé-ìwé. — I am going to school.
2. Ìyá mi ń sè oúnjẹ. — My mother is cooking food.
3. Bàbá mi lọ sí ọjà. — My father went to the market.
4. Ọmọdé ń ṣeré níta. — The child is playing outside.
5. Mo fẹ́ omi. — I want water.
6. Olùkọ́ ń kọ́ wa ní ẹ̀kọ́. — The teacher is teaching us a lesson.
7. A ń ka ìwé. — We are reading a book.
8. Ẹja wà nínú omi. — Fish is in the water.

Reading Fluently:
1. Look at the whole sentence first.
2. Read in phrases, not word by word.
3. Pause a little at commas. Stop at full stops.
4. Use voice expression: happy, asking, surprised.
5. Read again to become smoother.

Words to Know:
1. Mo — I. 2. Ìyá mi — my mother. 3. Bàbá mi — my father.
4. Sí — to. 5. Ní — in/at. 6. Fẹ́ — want/like.
7. Oúnjẹ — food. 8. Níta — outside.

Importance of Fluent Reading:
1. We understand what we read.
2. Reading becomes enjoyable.
3. Fluent reading helps in every subject.'),
(4, 'Reading a short passage: comprehension', '["4", "Reading a short passage: comprehension", "Short passage; answering questions on passage", "Read a passage and answer simple questions", "Passage reading; question-and-answer", "Passage chart/cards"]', '- **Week 4 — Reading a short passage: comprehension:** Subtopics: Short passage; answering questions on passage. Objectives: Read a passage and answer simple questions. Activities: Passage reading; question-and-answer. Resources: Passage chart/cards.', 'TOPIC: Passage Reading and Understanding (Àyọkà Kíkà)

Meaning: A passage (àyọkà) is a short piece of writing with several sentences. Comprehension is understanding what we read and answering questions about it.

Passage: Ìdílé Mi (My Family)
1. Orúkọ mi ni Adé. — My name is Ade.
2. Mo wà ní ilé-ìwé. — I am in school.
3. Bàbá mi jẹ́ àgbẹ̀. — My father is a farmer.
4. Ìyá mi jẹ́ oníṣòwò. — My mother is a trader.
5. Mo ní àbúrò kan. — I have one younger sibling.
6. A ń gbé ní ìlú Ejigbo. — We live in Ejigbo town.
7. Mo fẹ́ràn ìdílé mi. — I love my family.

Questions on the Passage (Ìbéèrè):
1. Kí ni orúkọ ọmọdé náà? — What is the child''s name?
2. Kí ni bàbá rẹ̀ jẹ́? — What does his/her father do?
3. Kí ni ìyá rẹ̀ jẹ́? — What does his/her mother do?
4. Níbo ni wọ́n ń gbé? — Where do they live?

Answers (Ìdáhùn):
1. Orúkọ rẹ̀ ni Adé. — His/her name is Ade.
2. Bàbá rẹ̀ jẹ́ àgbẹ̀. — His/her father is a farmer.
3. Ìyá rẹ̀ jẹ́ oníṣòwò. — His/her mother is a trader.
4. Wọ́n ń gbé ní ìlú Ejigbo. — They live in Ejigbo town.

Understanding a Passage:
1. Read the passage slowly first.
2. Read it again smoothly.
3. Find answers inside the passage.
4. Answer in full sentences where possible.'),
(5, 'Family and home vocabulary in sentences', '["5", "Family and home vocabulary in sentences", "Family members; home items; sentences", "Name family/home words and use them in sentences", "Picture naming; sentence building", "Family/home picture cards"]', '- **Week 5 — Family and home vocabulary in sentences:** Subtopics: Family members; home items; sentences. Objectives: Name family/home words and use them in sentences. Activities: Picture naming; sentence building. Resources: Family/home picture cards.', 'TOPIC: Family and Home Words (Ẹbí àti Ilé)

Meaning: Vocabulary is the words of a language. Family words name people in our family. Home words name things in our house.

Family Words (Ẹbí):
1. bàbá — father
2. ìyá — mother
3. ọmọ — child
4. ẹ̀gbọ́n — elder brother/sister
5. àbúrò — younger brother/sister
6. ìyá àgbà — grandmother
7. bàbá àgbà — grandfather
8. ọkọ — husband
9. aya — wife
10. ẹbí — family/relative

Home Words (Ilé):
1. ilé — house
2. yàrá — room
3. ìlẹ̀kùn — door
4. fèrèsé — window
5. àga — chair
6. tábìlì — table
7. ibùsùn — bed
8. ìkòkò — pot
9. abọ́ — plate/bowl
10. ìmọ́lẹ̀ — light/lamp

Sentences with Family and Home Words:
1. Ìyá mi wà ní ilé. — My mother is at home.
2. Bàbá àgbà jókòó lórí àga. — Grandfather is sitting on a chair.
3. Ṣí ìlẹ̀kùn, jọ̀wọ́. — Open the door, please.
4. Àbúrò mi sùn lórí ibùsùn. — My younger sibling slept on the bed.
5. Mo fẹ́ràn ẹbí mi. — I love my family.

Importance of Family and Home Words:
1. We can talk about our family in Yoruba.
2. We can name things at home correctly.'),
(6, 'School and community vocabulary in sentences', '["6", "School and community vocabulary in sentences", "School words; community words; sentences", "Name school/community words and use them in sentences", "Picture naming; sentence building", "School/community picture cards"]', '- **Week 6 — School and community vocabulary in sentences:** Subtopics: School words; community words; sentences. Objectives: Name school/community words and use them in sentences. Activities: Picture naming; sentence building. Resources: School/community picture cards.', 'TOPIC: School and Community Words (Ilé-Ìwé àti Àdúgbò)

Meaning: School words name people and things in school. Community words name people and places in our town or neighbourhood (àdúgbò).

School Words (Ilé-Ìwé):
1. ilé-ìwé — school
2. olùkọ́ — teacher
3. akẹ́kọ̀ọ́ — pupil/student
4. yàrá ìkẹ́kọ̀ọ́ — classroom
5. ìwé — book
6. ìwé ìkọ̀wé — notebook/exercise book
7. pẹ́ńsù — pencil
8. kálámù — pen
9. àga — chair
10. tábìlì — table

Community Words (Àdúgbò):
1. ọjà — market
2. ìlú — town
3. ilé ìwòsàn — hospital
4. ọlọ́pàá — police officer
5. dókítà — doctor
6. àgbẹ̀ — farmer
7. oníṣòwò — trader
8. awakọ̀ — driver
9. ilé ìjọsìn — place of worship (church/mosque context
10. mọ́ṣáláṣí — mosque

Sentences with School and Community Words:
1. Olùkọ́ wà ní yàrá ìkẹ́kọ̀ọ́. — The teacher is in the classroom.
2. Akẹ́kọ̀ọ́ ń ka ìwé. — The pupil is reading a book.
3. Ìyá mi lọ sí ọjà. — My mother went to the market.
4. Àgbẹ̀ ń ṣiṣẹ́ ní oko. — The farmer is working on the farm.
5. Dókítà wà ní ilé ìwòsàn. — The doctor is in the hospital.

Importance of School and Community Words:
1. We can talk about school and town life in Yoruba.
2. Our Yoruba vocabulary grows for reading and writing.'),
(7, 'Numbers, days and months in use', '["7", "Numbers, days and months in use", "Numbers 1–20; days of week; months of year", "Say numbers, days and months and use them in sentences", "Counting games; calendar talk", "Number/calendar charts"]', '- **Week 7 — Numbers, days and months in use:** Subtopics: Numbers 1–20; days of week; months of year. Objectives: Say numbers, days and months and use them in sentences. Activities: Counting games; calendar talk. Resources: Number/calendar charts.', 'TOPIC: Numbers, Days and Months (Nọ́ńbà, Ọjọ́ àti Oṣù)

Meaning: Numbers help us count. Days are the seven days of the week. Months are the twelve parts of the year.

Numbers 1–20:
1. ọ̀kan — 1
2. méjì — 2
3. mẹ́ta — 3
4. mẹ́rin — 4
5. márùn-ún — 5
6. mẹ́fà — 6
7. méje — 7
8. mẹ́jọ — 8
9. mẹ́sàn-án — 9
10. mẹ́wàá — 10
11. mọ́kànlá — 11
12. méjìlá — 12
13. mẹ́tàlá — 13
14. mẹ́rìnlá — 14
15. mẹ́ẹ̀ẹ́dógún — 15
16. mẹ́rìndínlógún — 16
17. mẹ́tàdínlógún — 17
18. méjìdínlógún — 18
19. mọ́kàndínlógún — 19
20. ogún — 20

Days of the Week:
1. Ọjọ́ Ajé — Monday
2. Ọjọ́ Ìṣẹ́gun — Tuesday
3. Ọjọ́rú — Wednesday
4. Ọjọ́bọ̀ — Thursday
5. Ọjọ́ Ẹtì — Friday
6. Ọjọ́ Àbámẹ́ta — Saturday
7. Ọjọ́ Àìkú — Sunday

Months of the Year:
1. Ṣẹ́rẹ́ — January
2. Èrèlè — February
3. Ẹrẹ̀nà — March
4. Ìgbé — April
5. Ẹ̀bìbì — May
6. Òkúdu — June
7. Agẹmọ — July
8. Ògún — August
9. Owewe — September
10. Ọ̀wàrà — October
11. Bélú — November
12. Ọ̀pẹ̀ — December

Using Numbers, Days and Months in Sentences:
1. Mo ní ìwé méjì. — I have two books.
2. Lónìí jẹ́ Ọjọ́ Ajé. — Today is Monday.
3. Oṣù yìí jẹ́ Ṣẹ́rẹ́. — This month is January.

Importance:
1. We count and tell days and months in Yoruba.
2. We use Yoruba in daily life, not only in class.'),
(8, 'Questions and answers: conversation practice', '["8", "Questions and answers: conversation practice", "Question words; answering; short conversation", "Ask and answer simple Yoruba questions in conversation", "Pair conversation role-play", "Question cards"]', '- **Week 8 — Questions and answers: conversation practice:** Subtopics: Question words; answering; short conversation. Objectives: Ask and answer simple Yoruba questions in conversation. Activities: Pair conversation role-play. Resources: Question cards.', 'TOPIC: Questions and Answers (Ìbéèrè àti Ìdáhùn)

Meaning: A question asks for information. An answer gives the information. Conversation is talking together, asking and answering in turn.

Question Words:
1. Kí ni...? — What is...?
2. Ta ni...? — Who is...?
3. Níbo ni...? — Where is...?
4. Báwo ni...? — How is...?
5. Mélòó ni...? — How many...?

Questions and Answers:
1. Báwo ni? — How are you? / Mo wà dáadáa. — I am fine.
2. Kí ni orúkọ rẹ? — What is your name? / Orúkọ mi ni... — My name is...
3. Níbo ni ilé rẹ wà? — Where is your house? / Ilé mi wà ní Ejigbo. — My house is in Ejigbo.
4. Ta ni olùkọ́ rẹ? — Who is your teacher? / Olùkọ́ mi ni... — My teacher is...
5. Kí ni o fẹ́? — What do you want? / Mo fẹ́ omi. — I want water.
6. Mélòó ni ìwé rẹ? — How many books do you have? / Mo ní ìwé méjì. — I have two books.

Greetings in Conversation:
1. Ẹ kú àárọ̀. — Good morning (respectful/plural).
2. Ẹ kú ìrọ̀lẹ́. — Good evening.
3. Ẹ ṣé. — Thank you (respectful/plural).
4. Ó dára. — It is good / okay.
5. Ó dàbọ̀. — Goodbye.

Conversation Manners:
1. Greet before asking questions.
2. Listen to the answer.
3. Speak politely, especially to elders: use ẹ (respectful you).
4. Take turns. Do not shout over others.

Importance of Conversation Practice:
1. We speak Yoruba with confidence.
2. We understand questions and answer correctly.'),
(9, 'Writing short correct sentences', '["9", "Writing short correct sentences", "Sentence writing; capital letter, full stop; underdots/tone care", "Write short correct Yoruba sentences", "Dictation of vetted sentences; sentence writing", "Exercise books, sentence cards"]', '- **Week 9 — Writing short correct sentences:** Subtopics: Sentence writing; capital letter, full stop; underdots/tone care. Objectives: Write short correct Yoruba sentences. Activities: Dictation of vetted sentences; sentence writing. Resources: Exercise books, sentence cards.', 'TOPIC: Writing Sentences (Kíkọ Gbólóhùn)

Meaning: Writing is putting words on paper correctly. A correct sentence starts with a capital letter, makes complete sense, and ends with a full stop or question mark.

Rules for Writing Yoruba Sentences:
1. Start with a capital letter.
2. Leave spaces between words.
3. Write underdots: ẹ, ọ, ṣ — not e, o, s where underdot is needed.
4. Mark tone marks where the vetted set requires them.
5. End a statement with a full stop (.).
6. End a question with a question mark (?).

Sentences to Write:
1. Mo ń lọ sí ilé-ìwé.
2. Ìyá mi ń sè oúnjẹ.
3. Bàbá mi lọ sí ọjà.
4. Ọmọdé ń ṣeré.
5. Mo fẹ́ omi.
6. Kí ni orúkọ rẹ?
7. Orúkọ mi ni Adé.
8. Ẹ ṣé.

Building Our Own Sentences:
1. Choose who: Mo / Ìyá mi / Bàbá mi / Ọmọdé / Olùkọ́.
2. Choose action: ń lọ / ń ka / ń ṣeré / fẹ́.
3. Choose what or where: ìwé / omi / sí ọjà / sí ilé-ìwé.
4. Read the sentence aloud. Check capital letter and full stop.

Examples of Built Sentences:
1. Mo ń ka ìwé. — I am reading a book.
2. Olùkọ́ ń lọ sí ilé-ìwé. — The teacher is going to school.

Importance of Writing Correct Sentences:
1. Others can read and understand our writing.
2. Correct underdots and tones keep meaning clear.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Weeks 1–9 applied", "Show what they remember", "Games circuit: words, sentences, conversation", "All term cards"]', '- **Week 10 — Revision and challenge:** Subtopics: Weeks 1–9 applied. Objectives: Show what they remember. Activities: Games circuit: words, sentences, conversation. Resources: All term cards.', 'TOPIC: Revision — Weeks 1–9 Applied

Meaning: Revision is going over what we learned so we remember it well and can use it.

Words and Tones:
1. Build and read three-syllable words: ọmọdé, àkàrà, olùkọ́, àgbàdo.
2. Name the 25 Yoruba letters, including ẹ, ọ, ṣ and gb.
3. Mark high, low and mid tones on the vetted set: bàbá, ìyá, ọmọ, ilé, ìwé.

Reading:
1. Read short sentences fluently.
2. Read the passage Ìdílé Mi and answer questions on it.

Vocabulary:
1. Name family and home words in sentences.
2. Name school and community words in sentences.
3. Say numbers 1–20, days of the week and months of the year.

Conversation and Writing:
1. Ask and answer questions: Báwo ni? Kí ni orúkọ rẹ? Níbo ni ilé rẹ wà?
2. Write short correct sentences with capital letter, full stop, underdots and tone marks.

Challenge Points:
1. Read a sentence smoothly without stopping at every word.
2. Hold a short conversation: greet, ask name, ask where house is, say thank you and goodbye.
3. Write three correct sentences without help.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary1' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary2', 'yoruba-language', 'Yoruba Language', 'yoruba', 3, true, '["Week", "Topic", "Subtopics", "Objectives", "Activities", "Resources"]', '["> ⚠️ **FLAG — VET BEFORE PRINTING:** All Yoruba spelling, tone marks (´ high, ` low, unmarked mid) and underdots (ẹ, ọ, ṣ) in this file must be vetted by a competent Yoruba teacher / Mubarak before printing. Tone marks change meaning in Yoruba. Week 6 number forms (counting in tens), days and months especially require vetting — Yoruba counting has special forms. Do not expand tone-mark exercises before vetting.", "(vetted set)", "(vetted)"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Longer words: four-syllable and longer word building', '["1", "Longer words: four-syllable and longer word building", "Joining four or more syllables; reading longer words", "Build and read longer Yoruba words", "Syllable-card building; word reading in pairs", "Syllable/word cards"]', '- **Week 1 — Longer words: four-syllable and longer word building:** Subtopics: Joining four or more syllables; reading longer words. Objectives: Build and read longer Yoruba words. Activities: Syllable-card building; word reading in pairs. Resources: Syllable/word cards.', 'TOPIC: Longer Words (Ọ̀rọ̀ Gígùn)

Meaning: A syllable (sílébù) is a part of a word we say in one beat. Longer words have four or more beats. We join the syllables to build and read longer words.

How to Build a Longer Word:
1. Say each syllable slowly.
2. Join the syllables two at a time.
3. Then read the whole word smoothly.
4. Say the meaning and use the word in a sentence.

Examples of Longer Words:
1. ọ-mọ-kùn-rin = ọmọkùnrin — boy
2. ọ-mọ-bìn-rin = ọmọbìnrin — girl
3. à-kẹ́-kọ̀-ọ́ = àkẹ́kọ̀ọ́ — student/pupil
4. ì-bá-ṣe-pọ̀ = ìbáṣepọ̀ — relationship
5. ì-lé-ì-wé = ilé-ìwé — school
6. ì-dá-ni-lẹ́-kọ̀-ọ́ = ìdánilẹ́kọ̀ọ́ — teaching/lesson
7. ì-kẹ́-kọ̀-ọ́ = ìkẹ́kọ̀ọ́ — learning
8. ì-dí-lé = ìdílé — family

Examples in Sentences:
1. Ọmọkùnrin náà ń ka ìwé. — The boy is reading a book.
2. Ọmọbìnrin náà ń ṣeré. — The girl is playing.
3. Àkẹ́kọ̀ọ́ wà ní ilé-ìwé. — The pupil is in school.
4. Ìdílé mi ń gbé ní Ejigbo. — My family lives in Ejigbo.

Reading Longer Words:
1. Read syllable by syllable first.
2. Then read the whole word smoothly.
3. Keep underdots: ẹ, ọ, ṣ are different letters from e, o, s.'),
(2, 'Tone marks in words and sentences', '["2", "Tone marks in words and sentences", "High, low, mid tone in words and short sentences", "Hear and mark tones in words and sentences (vetted set)", "Listen-and-point tone game; mark tones on cards", "Vetted tone word/sentence cards"]', '- **Week 2 — Tone marks in words and sentences:** Subtopics: High, low, mid tone in words and short sentences. Objectives: Hear and mark tones in words and sentences. Activities: Listen-and-point tone game; mark tones on cards. Resources: Vetted tone word/sentence cards.', 'TOPIC: Tone Marks (Àmì Ohùn) in Words and Sentences

Meaning: Yoruba is a tone language. The tone — how high or low our voice goes — can change the meaning of a word. Tone marks show the tone in writing, in single words and in sentences.

The Three Tones:
1. High tone — voice goes up. Mark: ´ (for example á, é, ẹ́, í, ó, ọ́, ú).
2. Low tone — voice goes down. Mark: ` (for example à, è, ẹ̀, ì, ò, ọ̀, ù).
3. Mid tone — voice stays in the middle. No mark (for example a, e, ẹ, i, o, ọ, u).

Words with Tone Marks:
1. bàbá — father
2. ìyá — mother
3. ilé — house
4. ìwé — book
5. ọjà — market
6. ìlú — town
7. omi — water
8. ẹja — fish

Sentences with Tone Marks:
1. Mo lọ sí ọjà. — I went to the market.
2. Ìyá mi ń se oúnjẹ. — My mother is cooking food.
3. Bàbá mi wà ní ilé. — My father is at home.
4. A ń ka ìwé ní ilé-ìwé. — We are reading a book in school.

Marking Tones Carefully:
1. Listen to the word or sentence first.
2. Say it slowly, syllable by syllable.
3. Mark high tone with ´ and low tone with `.
4. Leave mid tone without a mark.
5. Keep underdots on ẹ, ọ, ṣ.

Importance of Tone Marks:
1. Tone marks help us read words and sentences correctly.
2. Tone marks stop confusion between words that look alike.
3. Good tone makes our Yoruba clear and correct.'),
(3, 'Reading a longer passage fluently', '["3", "Reading a longer passage fluently", "Longer passage; fluency and expression", "Read a longer Yoruba passage fluently", "Choral and pair passage reading; read-and-act", "Passage chart/cards"]', '- **Week 3 — Reading a longer passage fluently:** Subtopics: Longer passage; fluency and expression. Objectives: Read a longer Yoruba passage fluently. Activities: Choral and pair passage reading; read-and-act. Resources: Passage chart/cards.', 'TOPIC: Passage Reading (Àyọkà Kíkà)

Meaning: A passage (àyọkà) is a short piece of writing with several sentences. Fluent reading is reading smoothly, in phrases, with expression — not word by word.

Passage: Ọjọ́ Mi Ní Ilé-ìwé (My Day in School)
1. Orúkọ mi ni Adé. — My name is Ade.
2. Mo jí ní òwúrọ̀ kùtùkùtù. — I woke up early in the morning.
3. Mo wẹ̀, mo jẹun, mo sì wọ aṣọ ilé-ìwé mi. — I bathed, ate, and wore my school uniform.
4. Mo lọ sí ilé-ìwé pẹ̀lú ọ̀rẹ́ mi. — I went to school with my friend.
5. Olùkọ́ wa kọ́ wa ní Yorùbá àti Ìṣirò. — Our teacher taught us Yoruba and Mathematics.
6. A ṣeré ní àkókò ìsinmi. — We played at break time.
7. Mo fẹ́ràn ilé-ìwé mi gan-an. — I love my school very much.

Reading Fluently:
1. Look at the whole sentence first.
2. Read in phrases, not word by word.
3. Pause a little at commas. Stop at full stops.
4. Use voice expression: happy, asking, surprised.
5. Read the passage again to become smoother.

Words to Know:
1. Òwúrọ̀ — morning. 2. Kùtùkùtù — very early. 3. Aṣọ — clothes/uniform.
4. Pẹ̀lú — with. 5. Àkókò ìsinmi — break/rest time. 6. Gan-an — very much.

Importance of Fluent Reading:
1. We understand what we read.
2. Reading becomes enjoyable.
3. Fluent reading helps in every subject.'),
(4, 'Passage comprehension: questions and simple inference', '["4", "Passage comprehension: questions and simple inference", "Answering questions; saying what may happen and why", "Read a passage and answer questions, including simple inference", "Passage reading; question-and-answer", "Passage chart/cards"]', '- **Week 4 — Passage comprehension: questions and simple inference:** Subtopics: Answering questions; saying what may happen and why. Objectives: Read a passage and answer questions, including simple inference. Activities: Passage reading; question-and-answer. Resources: Passage chart/cards.', 'TOPIC: Understanding a Passage (Òye Àyọkà)

Meaning: Comprehension is understanding what we read. Inference means using clues in the passage to say what may happen next, or how a person feels, and why we think so.

Passage: Àgbẹ̀ àti Ọmọ Rẹ̀ (The Farmer and His Child)
1. Bàbá Adé jẹ́ àgbẹ̀. — Ade''s father is a farmer.
2. Ó ní oko ńlá ní ẹ̀yìn ìlú. — He has a big farm behind the town.
3. Ní ọjọ́ Àbámẹ́ta, Adé tẹ̀lé bàbá rẹ̀ lọ sí oko. — On Saturday, Ade followed his father to the farm.
4. Wọ́n gbin àgbàdo àti ẹ̀wà. — They planted maize and beans.
5. Òjò rọ̀ ní ìrọ̀lẹ́. — Rain fell in the evening.
6. Bàbá Adé dúpẹ́ lọ́wọ́ Ọlọ́run. — Ade''s father thanked God.

Questions on the Passage (Ìbéèrè):
1. Kí ni bàbá Adé jẹ́? — What is Ade''s father''s work?
2. Níbo ni oko rẹ̀ wà? — Where is his farm?
3. Kí ni wọ́n gbìn? — What did they plant?
4. Kí ló ṣẹlẹ̀ ní ìrọ̀lẹ́? — What happened in the evening?

Inference Questions:
1. Báwo ni bàbá Adé ṣe ní ìmọ̀lára nígbà tí òjò rọ̀? — How did Ade''s father feel when rain fell? (Clue: he thanked God, so he was happy and grateful.)
2. Kí ni yóò ṣẹlẹ̀ sí àgbàdo àti ẹ̀wà? — What will happen to the maize and beans? (Clue: rain helps seeds grow.)

Answers (Ìdáhùn):
1. Bàbá Adé jẹ́ àgbẹ̀. — Ade''s father is a farmer.
2. Oko rẹ̀ wà ní ẹ̀yìn ìlú. — His farm is behind the town.
3. Wọ́n gbin àgbàdo àti ẹ̀wà. — They planted maize and beans.
4. Òjò rọ̀ ní ìrọ̀lẹ́. — Rain fell in the evening.

Importance of Comprehension:
1. We understand and remember what we read.
2. Clues help us think and answer wisely.'),
(5, 'Action words at home and in the community', '["5", "Action words at home and in the community", "Action words (verbs); sentences", "Name action words and use them in sentences", "Picture naming; mime-and-say; sentence building", "Action picture cards"]', '- **Week 5 — Action words at home and in the community:** Subtopics: Action words (verbs); sentences. Objectives: Name action words and use them in sentences. Activities: Picture naming; mime-and-say; sentence building. Resources: Action picture cards.', 'TOPIC: Action Words (Ọ̀rọ̀ Ìṣe)

Meaning: An action word tells us what a person or animal does. Examples are cook, sweep, read and run.

Action Words at Home:
1. sè — cook
2. gbálẹ̀ — sweep the floor
3. fọ̀ — wash
4. jẹun — eat
5. mu — drink
6. sùn — sleep
7. jí — wake up

Action Words at School and in the Community:
1. kà — read
2. kọ — write
3. ṣeré — play
4. rìn — walk
5. sáré — run
6. ṣiṣẹ́ — work
7. ra — buy
8. tà — sell

Examples in Sentences:
1. Ìyá mi ń se oúnjẹ. — My mother is cooking food.
2. Mo ń gbálẹ̀ ní ilé. — I am sweeping at home.
3. Àkẹ́kọ̀ọ́ ń ka ìwé. — The pupil is reading a book.
4. Ọmọdé ń sáré níta. — The child is running outside.
5. Oníṣòwò ń ta aṣọ ní ọjà. — The trader is selling cloth in the market.

Importance of Action Words:
1. Action words make our sentences complete and clear.
2. They help us tell what people do every day.'),
(6, 'Counting in tens; days, months and seasons in sentences', '["6", "Counting in tens; days, months and seasons in sentences", "Tens numbers; days; months; seasons", "Say tens, days, months and seasons and use them in sentences", "Counting games; calendar talk", "Number/calendar charts (vetted)"]', '- **Week 6 — Counting in tens; days, months and seasons in sentences:** Subtopics: Tens numbers; days; months; seasons. Objectives: Say tens, days, months and seasons and use them in sentences. Activities: Counting games; calendar talk. Resources: Number/calendar charts.', 'TOPIC: Numbers, Days, Months and Seasons

Meaning: We count in tens to count bigger numbers. Days make a week, months make a year, and seasons are parts of the year with usual weather.

Counting in Tens:
1. 10 — ẹẹ́wàá (cardinal: ẹ̀wá)
2. 20 — ogún
3. 30 — ọgbọ̀n
4. 40 — ogójì
5. 50 — àádọ́ta
6. 60 — ọgọ́ta
7. 70 — àádọ́rin
8. 80 — ọgọ́rin
9. 90 — àádọ́rùn-ún
10. 100 — ọgọ́rùn-ún

Days of the Week:
1. Ọjọ́ Ajé — Monday
2. Ìṣẹ́gun — Tuesday
3. Ọjọ́rú — Wednesday
4. Ọjọ́bọ̀ — Thursday
5. Ẹtì — Friday
6. Àbámẹ́ta — Saturday
7. Ọjọ́ Àìkú — Sunday

Months of the Year:
1. Ṣẹ́rẹ́ — January. 2. Èrèlè — February. 3. Ẹrẹ̀nà — March. 4. Ìgbé — April.
5. Ẹ̀bìbì — May. 6. Òkúdù — June. 7. Agẹmọ — July. 8. Ògún — August.
9. Owewe — September. 10. Ọ̀wàrà — October. 11. Bélú — November. 12. Ọ̀pẹ̀ — December.

Seasons:
1. Ìgbà òjò — rainy season. Rain falls often; plants grow well.
2. Ìgbà ẹ̀rùn — dry season. Rain is little; the sun is hot.
3. Ọ̀yẹ́ — harmattan, part of the dry season with dry, dusty wind.

Examples in Sentences:
1. Lónìí ni Ọjọ́ Ajé. — Today is Monday.
2. A ń lọ sí ilé-ìwé láti Ọjọ́ Ajé dé Ọjọ́ Ẹtì. — We go to school from Monday to Friday.
3. Òjò ń rọ̀ ní ìgbà òjò. — Rain falls in the rainy season.'),
(7, 'Pronouns and possessive words in sentences', '["7", "Pronouns and possessive words in sentences", "Pronouns; possessive words (my, your, his/her, our, their)", "Use pronouns and possessive words correctly in sentences", "Sentence completion; picture talk", "Pronoun/possessive cards"]', '- **Week 7 — Pronouns and possessive words in sentences:** Subtopics: Pronouns; possessive words (my, your, his/her, our, their). Objectives: Use pronouns and possessive words correctly in sentences. Activities: Sentence completion; picture talk. Resources: Pronoun/possessive cards.', 'TOPIC: Pronouns and Possessive Words in Sentences

Meaning: A pronoun stands in place of a name. A possessive word shows belonging — whose thing it is.

Pronouns:
1. èmi / mo — I
2. ìwọ / o — you (one person)
3. òun / ó — he/she
4. àwa / a — we
5. ẹ̀yin / ẹ — you (many people, or respectfully)
6. àwọn / wọ́n — they

Possessive Words:
1. mi — my (ìwé mi — my book)
2. rẹ — your (ìwé rẹ — your book)
3. rẹ̀ — his/her (ìwé rẹ̀ — his/her book)
4. wa — our (ilé-ìwé wa — our school)
5. yín — your (many/respectful) (ìwé yín — your book)
6. wọn — their (ìwé wọn — their book)

Examples in Sentences:
1. Èmi ni Adé. — I am Ade.
2. Ó ń ka ìwé rẹ̀. — He/She is reading his/her book.
3. A ń lọ sí ilé-ìwé wa. — We are going to our school.
4. Wọ́n ń ṣeré pẹ̀lú ọ̀rẹ́ wọn. — They are playing with their friend.
5. Ìwé mi wà lórí tábìlì. — My book is on the table.

Importance:
1. Pronouns stop us repeating names too many times.
2. Possessive words show clearly whose thing it is.
3. Respectful forms (ẹ, yín) show respect to elders.'),
(8, 'Conversation: asking and answering about yesterday, today and tomorrow', '["8", "Conversation: asking and answering about yesterday, today and tomorrow", "Question words; past, present and future talk", "Ask and answer questions about yesterday, today and tomorrow", "Pair conversation role-play", "Question cards"]', '- **Week 8 — Conversation: asking and answering about yesterday, today and tomorrow:** Subtopics: Question words; past, present and future talk. Objectives: Ask and answer questions about yesterday, today and tomorrow. Activities: Pair conversation role-play. Resources: Question cards.', 'TOPIC: Asking and Answering Questions (Ìbánisọ̀rọ̀)

Meaning: Conversation is talking with another person — asking questions and answering them. We can talk about yesterday (àná), today (lónìí) and tomorrow (ọ̀la).

Time Words:
1. àná — yesterday
2. lónìí — today
3. ọ̀la — tomorrow
4. òwúrọ̀ — morning
5. ìrọ̀lẹ́ — evening

Question Words:
1. Kí ni…? — What is…?
2. Níbo ni…? — Where is…?
3. Ta ni…? — Who is…?
4. Báwo ni…? — How is…?
5. Ìgbà wo ni…? — When is…?

Example Conversation:
1. Báwo ni o ṣe wà lónìí? — How are you today?
2. Mo wà dáadáa, ẹ ṣé. — I am fine, thank you.
3. Níbo ni o lọ lánàá? — Where did you go yesterday?
4. Mo lọ sí ọjà pẹ̀lú ìyá mi lánàá. — I went to the market with my mother yesterday.
5. Kí ni o ń ṣe lónìí? — What are you doing today?
6. Mo ń ka ìwé lónìí. — I am reading a book today.
7. Níbo ni o máa lọ lọ́la? — Where will you go tomorrow?
8. Mo máa lọ sí ilé-ìwé lọ́la. — I will go to school tomorrow.

Good Conversation:
1. Listen carefully before answering.
2. Answer in complete sentences.
3. Greet elders respectfully.
4. Take turns to speak. Do not shout.'),
(9, 'Writing a short paragraph', '["9", "Writing a short paragraph", "Paragraph writing; capital letter, full stop; underdots/tone care", "Write a short Yoruba paragraph of 4–5 sentences", "Dictation of vetted sentences; paragraph writing", "Exercise books, sentence cards"]', '- **Week 9 — Writing a short paragraph:** Subtopics: Paragraph writing; capital letter, full stop; underdots/tone care. Objectives: Write a short Yoruba paragraph of 4–5 sentences. Activities: Dictation of vetted sentences; paragraph writing. Resources: Exercise books, sentence cards.', 'TOPIC: Paragraph Writing (Kíkọ Àyọkà Kúkúrú)

Meaning: A paragraph is a group of sentences about one thing. A short paragraph has four or five sentences in good order.

Writing a Paragraph Well:
1. Choose one topic, like my school, my family or the market.
2. Write sentences in order — first, next, then, last.
3. Start each sentence with a capital letter.
4. End each sentence with a full stop.
5. Keep underdots (ẹ, ọ, ṣ) and tone marks correct.
6. Read your paragraph again and correct mistakes.

Example Paragraph: Ilé-ìwé Mi (My School)
1. Ilé-ìwé mi tóbi. — My school is big.
2. Ó ní yàrá ìkẹ́kọ̀ọ́ púpọ̀. — It has many classrooms.
3. Mo ń kọ́ Yorùbá, Gẹ̀ẹ́sì àti Ìṣirò. — I learn Yoruba, English and Mathematics.
4. Olùkọ́ wa dára gan-an. — Our teacher is very good.
5. Mo fẹ́ràn ilé-ìwé mi. — I love my school.

Importance of Paragraph Writing:
1. We express our thoughts clearly in writing.
2. Good writing helps in every subject.
3. Writing preserves our language and culture.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "Weeks 1–9 applied", "Show what they remember", "Games circuit: words, passage, conversation", "All term cards"]', '- **Week 10 — Revision and challenge:** Subtopics: Weeks 1–9 applied. Objectives: Show what they remember. Activities: Games circuit: words, passage, conversation. Resources: All term cards.', 'TOPIC: Revision of Weeks 1–9

Meaning: Revision helps us remember and use what we learnt this term.

Things to Remember:
1. Longer words: join syllables and read the whole word smoothly.
2. Tone marks: high (´), low (`), mid (no mark) — in words and sentences.
3. Read a longer passage fluently, in phrases, with expression.
4. Answer passage questions and use clues for inference.
5. Action words at home, school and in the community.
6. Counting in tens; days, months and seasons.
7. Pronouns and possessive words: mi, rẹ, rẹ̀, wa, yín, wọn.
8. Conversation about yesterday, today and tomorrow.
9. Write a short paragraph of four or five sentences in order.

Care:
1. Keep underdots and tone marks correct.
2. Speak Yoruba respectfully, especially to elders.
3. Read Yoruba every day to become fluent.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary2' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary3', 'yoruba-language', 'Yoruba Language', 'yoruba', 3, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Àkàyé: kíkà àyọkà gígùn (Reading longer passages)', '["1", "Àkàyé: kíkà àyọkà gígùn (Reading longer passages)", "Read a longer Yoruba passage and answer questions", "Paired reading; question and answer", "Passage charts, textbook reader"]', '- **Week 1 — Àkàyé: kíkà àyọkà gígùn (Reading longer passages):** Longer passage reading with expression; answering questions from the passage; new words in context. Activities: Paired reading; question and answer. Resources: Passage charts, textbook reader.', 'TOPIC: Àkàyé: kíkà àyọkà gígùn (Reading longer passages)

Meaning: Àkàyé ni kíkà àyọkà kí a sì dáhùn ìbéèrè lórí rẹ̀. Reading a passage and answering questions on it is called comprehension (àkàyé).

Bí a ṣe ń ka àyọkà (How we read a passage):
1. Ka àyọkà náà lẹ́ẹ̀kan sílẹ̀ ní ìdákẹ́jẹ́ẹ́. (Read the passage silently first.)
2. Ka á jáde pẹ̀lú ohùn tó dára. (Read it aloud with a good voice.)
3. Dúró díẹ̀ níbi àmì ìdúró (.). (Pause at full stops.)
4. Bí ọ̀rọ̀ kan bá ṣòro, wo àwọn ọ̀rọ̀ tó yí i ká. (If a word is hard, look at the words around it.)

Àpẹẹrẹ àyọkà (Example passage):
1. Táíwò lọ sí ọjà pẹ̀lú ìyá rẹ̀. (Taiwo went to the market with his mother.)
2. Wọ́n ra ìrẹsì, ẹ̀wà àti ẹja. (They bought rice, beans and fish.)
3. Táíwò ran ìyá rẹ̀ lọ́wọ́ láti gbé ẹrù. (Taiwo helped his mother to carry the load.)
4. Ìyá rẹ̀ dúpẹ́ lọ́wọ́ rẹ̀. (His mother thanked him.)

Ìbéèrè lórí àyọkà (Questions on the passage):
1. Ta ni Táíwò bá lọ sí ọjà? (Who did Taiwo go to the market with?)
2. Kí ni wọ́n rà? (What did they buy?)
3. Báwo ni Táíwò ṣe ran ìyá rẹ̀ lọ́wọ́? (How did Taiwo help his mother?)
4. Dáhùn ìbéèrè pẹ̀lú gbólóhùn tó pé. (Answer questions in full sentences.)'),
(2, 'Òwe Yorùbá (Yoruba proverbs)', '["2", "Òwe Yorùbá (Yoruba proverbs)", "Say common proverbs and their simple meanings", "Proverb matching; using proverbs in talk", "Proverb cards"]', '- **Week 2 — Òwe Yorùbá (Yoruba proverbs):** Common proverbs, their meanings, and when they are used. Activities: Proverb matching; using proverbs in talk. Resources: Proverb cards.', 'TOPIC: Òwe Yorùbá (Yoruba proverbs)

Meaning: Òwe ni ọ̀rọ̀ ọgbọ́n tí àwọn àgbà ń sọ láti kọ́ wa lẹ́kọ̀ọ́. A proverb is a wise saying elders use to teach us lessons.

Àpẹẹrẹ òwe (Examples of proverbs):
1. Ọ̀rọ̀ òwe: ''Ìwà lẹ̀wà.'' Ìtumọ̀: Ìwà rere ló ṣe pàtàkì jù ẹwà lọ. (Good character is beauty — character matters more than looks.)
2. Ọ̀rọ̀ òwe: ''Àgbà kì í wà lọ́jà kí orí ọmọ tuntun wọ́.'' Ìtumọ̀: Àgbà gbọ́dọ̀ ṣe ìtọ́sọ́nà. (An elder must guide the young.)
3. Ọ̀rọ̀ òwe: ''Bí ọmọdé bá ṣubú, á wo iwájú; bí àgbà bá ṣubú, á wo ẹ̀yìn.'' Ìtumọ̀: Àgbà ń ronú lórí ohun tó ṣẹlẹ̀. (When an elder falls, he looks back to learn.)

Lílò òwe (Using proverbs):
1. A ń lo òwe láti gba ènìyàn nímọ̀ràn. (We use proverbs to advise people.)
2. A ń lo òwe láti fi ọgbọ́n sọ̀rọ̀. (We use proverbs to speak wisely.)
3. Kọ́ òwe díẹ̀ nípa sísọ ọ́ nígbà gbogbo. (Learn proverbs by saying them often.)
4. Béèrè ìtumọ̀ òwe lọ́wọ́ àgbà bí o kò bá mọ̀ ọ́. (Ask an elder the meaning if you do not know it.)'),
(3, 'Orúkọ àti ọ̀rọ̀ ìṣe (Nouns and verbs)', '["3", "Orúkọ àti ọ̀rọ̀ ìṣe (Nouns and verbs)", "Identify nouns and verbs in sentences", "Word sorting; sentence building", "Word cards, sentence strips"]', '- **Week 3 — Orúkọ àti ọ̀rọ̀ ìṣe (Nouns and verbs):** Nouns (orúkọ) for people, places, animals and things; verbs (ọ̀rọ̀ ìṣe) for actions; finding them in sentences. Activities: Word sorting; sentence building. Resources: Word cards, sentence strips.', 'TOPIC: Orúkọ àti ọ̀rọ̀ ìṣe (Nouns and verbs)

Meaning: Orúkọ ni ọ̀rọ̀ tí a fi ń pe ènìyàn, ibi, ẹranko tàbí ohun. A noun names a person, place, animal or thing. Ọ̀rọ̀ ìṣe fi ìṣe hàn. A verb shows an action.

Àpẹẹrẹ orúkọ (Examples of nouns):
1. Ènìyàn: ọmọ, ìyá, bàbá, olùkọ́. (People: child, mother, father, teacher.)
2. Ibi: ilé, ọjà, ilé-ìwé, abúlé. (Places: house, market, school, village.)
3. Ẹranko: ajá, ewúrẹ́, adìyẹ, ẹṣin. (Animals: dog, goat, hen, horse.)
4. Ohun: ìwé, tábìlì, omi, aṣọ. (Things: book, table, water, cloth.)

Àpẹẹrẹ ọ̀rọ̀ ìṣe (Examples of verbs):
1. lọ (go), wá (come), jẹ (eat), mu (drink).
2. kà (read/count), kọ (write), sùn (sleep), ṣiṣẹ́ (work).
3. Ọmọ náà ń kà ìwé. (The child is reading a book.) ''Ọmọ'' àti ''ìwé'' jẹ́ orúkọ; ''kà'' jẹ́ ọ̀rọ̀ ìṣe.

Gbólóhùn (Sentences):
1. Ìyá ń sè oúnjẹ. (Mother is cooking food.)
2. Àwọn ọmọ ń ṣeré ní pápá. (The children are playing on the field.)
3. Gbólóhùn tó pé ní orúkọ àti ọ̀rọ̀ ìṣe. (A full sentence has a noun and a verb.)'),
(4, 'Àkókò ìṣe: ti, ń, yóò (Verb time markers)', '["4", "Àkókò ìṣe: ti, ń, yóò (Verb time markers)", "Use ti (done), ń (doing now) and yóò (will) in sentences", "Sentence changing games", "Sentence strips, time cards"]', '- **Week 4 — Àkókò ìṣe: ti, ń, yóò (Verb time markers):** Showing past, present and future actions with ti, ń and yóò. Activities: Sentence changing games. Resources: Sentence strips, time cards.', 'TOPIC: Àkókò ìṣe: ti, ń, yóò (Verb time markers)

Meaning: Àmì àkókò fi hàn nígbà tí ìṣe ṣẹlẹ̀. Time markers show when an action happens.

Àmì àkókò mẹ́ta (Three time markers):
1. ''ti'' fi hàn pé ìṣe ti parí: Mo ti jẹun. (I have eaten.)
2. ''ń'' fi hàn pé ìṣe ń lọ lọ́wọ́: Mo ń jẹun. (I am eating.)
3. ''yóò'' fi hàn pé ìṣe yóò ṣẹlẹ̀: Mo yóò jẹun. (I will eat.)

Àpẹẹrẹ (Examples):
1. Ó ti lọ sí ilé-ìwé. (He/She has gone to school.)
2. Ó ń lọ sí ilé-ìwé. (He/She is going to school.)
3. Ó yóò lọ sí ilé-ìwé lọ́la. (He/She will go to school tomorrow.)
4. Àná (yesterday), lónìí (today), lọ́la (tomorrow) jẹ́ ọ̀rọ̀ àkókò. (They are time words.)'),
(5, 'Ọ̀rọ̀ àpèjúwe (Describing words)', '["5", "Ọ̀rọ̀ àpèjúwe (Describing words)", "Describe people and things with describing words", "Describe-and-find game", "Objects, picture cards"]', '- **Week 5 — Ọ̀rọ̀ àpèjúwe (Describing words):** Describing words for size, colour and quality in sentences. Activities: Describe-and-find game. Resources: Objects, picture cards.', 'TOPIC: Ọ̀rọ̀ àpèjúwe (Describing words)

Meaning: Ọ̀rọ̀ àpèjúwe sọ bí ohun kan ṣe rí. A describing word tells us what something is like.

Àpẹẹrẹ ọ̀rọ̀ àpèjúwe (Examples):
1. Ìtóbi: tóbi (big), kékeré (small), gígùn (long/tall), kúkúrú (short).
2. Àwọ̀: funfun (white), dúdú (black), pupa (red), àwọ̀ ewé (green).
3. Ìwà/ìrísí: dára (good/fine), burúkú (bad), tuntun (new), àtijọ́ (old).

Gbólóhùn (Sentences):
1. Mo ní ìwé pupa. (I have a red book.)
2. Ilé tóbi wà ní ọ̀nà wa. (A big house is on our street.)
3. Ajá kékeré ń sùn. (The small dog is sleeping.)
4. Ọ̀rọ̀ àpèjúwe sábà máa ń tẹ̀lé orúkọ. (The describing word usually follows the noun.)'),
(6, 'Ìbéèrè àti ìdáhùn (Questions and answers)', '["6", "Ìbéèrè àti ìdáhùn (Questions and answers)", "Ask and answer questions in conversation", "Pair conversation practice", "Question-word cards"]', '- **Week 6 — Ìbéèrè àti ìdáhùn (Questions and answers):** Question words and polite conversation in longer exchanges. Activities: Pair conversation practice. Resources: Question-word cards.', 'TOPIC: Ìbéèrè àti ìdáhùn (Questions and answers)

Meaning: Ìbéèrè ni gbólóhùn tí a fi ń béèrè ohun kan. A question asks for something; ìdáhùn is the answer.

Ọ̀rọ̀ ìbéèrè (Question words):
1. Ta ni? (Who?) — Ta ni yìí? (Who is this?)
2. Kí ni? (What?) — Kí ni èyí? (What is this?) Kí ni orúkọ rẹ? (What is your name?)
3. Níbo ni? (Where?) — Níbo ni ilé rẹ wà? (Where is your house?)
4. Ìgbà wo ni? (When?) — Ìgbà wo ni wàá wá? (When will you come?)
5. Báwo ni? (How?) — Báwo ni ara rẹ? (How are you?)
6. Èélòó ni? (How much?) — Èélòó ni ìwé yìí? (How much is this book?)
7. Mélòó ni? (How many?) — Mélòó ni ìwé rẹ? (How many books do you have?)

Ìjíròrò (Conversation):
1. Ẹ n lẹ́, ṣé aláàfíà ni? (Hello, are you well?) — Aláàfíà ni, ẹ ṣé. (I am well, thank you.)
2. Jọ̀wọ́, níbo ni ọjà wà? (Please, where is the market?) — Ó wà ní ìwájú. (It is in front/ahead.)
3. Fi ọ̀wọ̀ sọ̀rọ̀ sí àgbà: lo ''ẹ'' fún àgbà. (Speak respectfully to elders: use ''ẹ'' for an elder.)'),
(7, 'Ìtàn àròsọ (Folktales and storytelling)', '["7", "Ìtàn àròsọ (Folktales and storytelling)", "Retell a folktale in order; state its lesson", "Storytelling circle; sequencing pictures", "Story pictures"]', '- **Week 7 — Ìtàn àròsọ (Folktales and storytelling):** Folktale parts, retelling in order, and the lesson of the story. Activities: Storytelling circle; sequencing pictures. Resources: Story pictures.', 'TOPIC: Ìtàn àròsọ (Folktales and storytelling)

Meaning: Ìtàn àròsọ ni ìtàn àtijọ́ tí àgbà ń pa fún ọmọdé. A folktale is an old story elders tell children; it teaches a lesson (ẹ̀kọ́).

Apá ìtàn (Parts of a story):
1. Ìbẹ̀rẹ̀: ta ni ó wà nínú ìtàn, níbo ni ó ti ṣẹlẹ̀. (Beginning: who is in the story and where it happened.)
2. Àárín: ohun tó ṣẹlẹ̀. (Middle: what happened.)
3. Òpin: bí ìtàn ṣe parí. (End: how the story ended.)
4. Ẹ̀kọ́: ohun tí a kọ́ nínú ìtàn. (Lesson: what we learned.)

Àpẹẹrẹ: Ìjàpá àti Ehoro (Example: Tortoise and Hare — summary):
1. Ìjàpá àti Ehoro díje eré sísá. (Tortoise and Hare raced.)
2. Ehoro sùn lọ́nà nítorí ó rò pé òun yára. (Hare slept on the way because he thought he was fast.)
3. Ìjàpá ń lọ díẹ̀díẹ̀, ó sì dé ṣáájú. (Tortoise went slowly and arrived first.)
4. Ẹ̀kọ́: Sùúrù àti ìtẹ̀síwájú ṣe pàtàkì. (Lesson: Patience and steady effort matter.)'),
(8, 'Àròkọ kúkúrú (Short composition)', '["8", "Àròkọ kúkúrú (Short composition)", "Write a short composition of 6–8 sentences", "Guided writing; reading aloud", "Word bank, writing lines"]', '- **Week 8 — Àròkọ kúkúrú (Short composition):** Writing about a familiar topic in ordered sentences. Activities: Guided writing; reading aloud. Resources: Word bank, writing lines.', 'TOPIC: Àròkọ kúkúrú (Short composition)

Meaning: Àròkọ ni kíkọ̀wé lórí kókó kan. A composition is writing on one topic, sentence by sentence.

Bí a ṣe ń kọ àròkọ (How we write a composition):
1. Yan kókó: ''Ilé-ìwé mi'', ''Ọ̀rẹ́ mi'', ''Ọjà wa''. (Choose a topic: My school, My friend, Our market.)
2. Ronú nípa ohun mẹ́fà sí mẹ́jọ tí o fẹ́ sọ. (Think of six to eight things to say.)
3. Kọ gbólóhùn kọ̀ọ̀kan pẹ̀lú lẹ́tà ńlá ní ìbẹ̀rẹ̀ àti àmì ìdúró ní òpin. (Write each sentence with a capital letter and full stop.)
4. Ka ohun tí o kọ padà kí o sì ṣàtúnṣe rẹ̀. (Read your writing back and correct it.)

Àpẹẹrẹ ìbẹ̀rẹ̀ (Example opening):
1. Orúkọ ilé-ìwé mi ni Way to Success. (The name of my school is Way to Success.)
2. Ilé-ìwé mi tóbi, ó sì dára. (My school is big and fine.)
3. Mo ní ọ̀rẹ́ púpọ̀ ní ilé-ìwé mi. (I have many friends in my school.)
4. Mo fẹ́ràn ilé-ìwé mi. (I love my school.)'),
(9, 'Lẹ́tà sí ọ̀rẹ́ (Letter to a friend)', '["9", "Lẹ́tà sí ọ̀rẹ́ (Letter to a friend)", "Write a simple friendly letter in Yoruba", "Letter layout practice", "Letter frame, word bank"]', '- **Week 9 — Lẹ́tà sí ọ̀rẹ́ (Letter to a friend):** Parts of a friendly letter and greetings in writing. Activities: Letter layout practice. Resources: Letter frame, word bank.', 'TOPIC: Lẹ́tà sí ọ̀rẹ́ (Letter to a friend)

Meaning: Lẹ́tà ni ìwé tí a ń kọ sí ènìyàn tó jìnnà sí wa. A letter is writing sent to someone far from us.

Apá lẹ́tà (Parts of a letter):
1. Àdírẹ́sì àti ọjọ́ ní òkè apá ọ̀tún. (Address and date at the top right.)
2. Ìkíni: ''Ọ̀rẹ́ mi ọ̀wọ́n,'' (Greeting: My dear friend,)
3. Ara lẹ́tà: ìròyìn rẹ. (Body: your news.)
4. Ìparí: ''Ọ̀rẹ́ rẹ,'' àti orúkọ rẹ. (Closing: Your friend, and your name.)

Àpẹẹrẹ gbólóhùn (Example sentences):
1. Báwo ni ara rẹ? (How are you?)
2. Ara mi dá, ẹ ṣé. (I am fine, thank you.)
3. Mo ń kọ́ ẹ̀kọ́ mi dáadáa ní ilé-ìwé. (I am learning well at school.)
4. Kí ìyá àti bàbá fún mi. (Greet mother and father for me.)'),
(10, 'Àtúnyẹ̀wò (Revision and challenge)', '["10", "Àtúnyẹ̀wò (Revision and challenge)", "Show term learning in games and writing", "Games circuit; mixed practice", "All term cards"]', '- **Week 10 — Àtúnyẹ̀wò (Revision and challenge):** Revision of Weeks 1–9. No new topic. Activities: Games circuit; mixed practice. Resources: All term cards.', 'TOPIC: Àtúnyẹ̀wò (Revision and challenge)

Meaning: Àtúnyẹ̀wò ni ṣíṣe àwọn ẹ̀kọ́ tí a ti kọ́ lẹ́ẹ̀kan sí i. Revision is doing again what we have learned.

Ohun tí a kọ́ (What we learned):
1. Àkàyé: kíkà àyọkà àti ìdáhùn ìbéèrè. (Comprehension.)
2. Òwe àti ìtumọ̀ wọn. (Proverbs and meanings.)
3. Orúkọ, ọ̀rọ̀ ìṣe, àmì àkókò àti ọ̀rọ̀ àpèjúwe. (Nouns, verbs, time markers, describing words.)
4. Ìbéèrè, ìtàn àròsọ, àròkọ àti lẹ́tà. (Questions, folktale, composition, letter.)')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary3' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary4', 'yoruba-language', 'Yoruba Language', 'yoruba', 3, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Àkàyé: ìtumọ̀ àti ìrònú jìnlẹ̀ (Reading: meaning and inference)', '["1", "Àkàyé: ìtumọ̀ àti ìrònú jìnlẹ̀ (Reading: meaning and inference)", "Read a longer passage and explain meanings that are not stated directly", "Reading passage aloud and silently; answering literal and inference questions", "Yorùbá passage cards, story books"]', '- **Week 1 — Àkàyé: ìtumọ̀ àti ìrònú jìnlẹ̀ (Reading: meaning and inference):** Àkàyé ni kíkà ìwé tàbí àyọkà láti lóye ìtumọ̀ rẹ̀. Ìtumọ̀ kan hàn kedere, ìtumọ̀ mìíràn a máa wà nínú ọ̀rọ̀ olùkọ̀wé láìsọ ọ́ jáde tààrà (inference). Coverage: Àyọkà àpẹẹrẹ; Bí a ṣe ń rí ìtumọ̀ jìnlẹ̀. Activities: Reading passage aloud and silently; answering literal and inference questions. Resources: Yorùbá passage cards, story books.', 'TOPIC: Àkàyé: ìtumọ̀ àti ìrònú jìnlẹ̀ (Reading: meaning and inference)

Meaning: Àkàyé ni kíkà ìwé tàbí àyọkà láti lóye ìtumọ̀ rẹ̀. Ìtumọ̀ kan hàn kedere, ìtumọ̀ mìíràn a máa wà nínú ọ̀rọ̀ olùkọ̀wé láìsọ ọ́ jáde tààrà (inference).

Àyọkà àpẹẹrẹ:
1. Ní àárọ̀ ọjọ́ Ajé, Adé dé ilé-ìwé ní kùtùkùtù. Ó mú ìwé rẹ̀ jáde, ó sì ń wo ẹnu-ọ̀nà léraléra. Nígbà tí Tọ́pẹ́ dé, ojú Adé tàn, ó sì rẹ́rìn-ín músẹ́.
2. Ìtumọ̀ tó hàn kedere: Adé dé ilé-ìwé ní kùtùkùtù ní ọjọ́ Ajé.
3. Ìtumọ̀ tí a rònú jìnlẹ̀: Adé ń retí Tọ́pẹ́, inú rẹ̀ sì dùn nígbà tí Tọ́pẹ́ dé.

Bí a ṣe ń rí ìtumọ̀ jìnlẹ̀:
1. Ka àyọkà náà dáadáa, kí o sì wo ọ̀rọ̀ àti ìṣe ẹ̀dá ìtàn.
2. Béèrè: kí ló dé tí ó fi ṣe bẹ́ẹ̀? Báwo ni ó ṣe ń nímọ̀lára?
3. Fi ẹ̀rí láti inú àyọkà ṣètìlẹ́yìn fún ìdáhùn rẹ.
4. Àkọlé àyọkà àti gbólóhùn àkọ́kọ́ máa ń ran wa lọ́wọ́ láti mọ kókó ọ̀rọ̀.'),
(2, 'Òwe àti àlọ́ (Proverbs and riddles in use)', '["2", "Òwe àti àlọ́ (Proverbs and riddles in use)", "Explain proverbs and riddles and use a proverb suitably in speech/writing", "Matching proverbs to meanings; riddle games; using proverbs in short dialogues", "Proverb/riddle cards"]', '- **Week 2 — Òwe àti àlọ́ (Proverbs and riddles in use):** Òwe ni ọ̀rọ̀ ọlọ́gbọ́n tí àwọn àgbà máa ń lò láti kọ́ wa lẹ́kọ̀ọ́. Àlọ́ ni ìbéèrè ìrònú tí ìdáhùn rẹ̀ máa ń pamọ́. Coverage: Òwe Yorùbá; Àlọ́. Activities: Matching proverbs to meanings; riddle games; using proverbs in short dialogues. Resources: Proverb/riddle cards.', 'TOPIC: Òwe àti àlọ́ (Proverbs and riddles in use)

Meaning: Òwe ni ọ̀rọ̀ ọlọ́gbọ́n tí àwọn àgbà máa ń lò láti kọ́ wa lẹ́kọ̀ọ́. Àlọ́ ni ìbéèrè ìrònú tí ìdáhùn rẹ̀ máa ń pamọ́.

Òwe Yorùbá:
1. Òwe lẹ́ṣin ọ̀rọ̀; bí ọ̀rọ̀ bá sọnù, òwe la fi ń wá a — proverbs help us explain deep matters.
2. Ìwà lẹ́wà — good character is true beauty.
3. Àgbà kì í wà lọ́jà kí orí ọmọ tuntun wọ́ — elders present should guide and correct the young.
4. Bí ọmọdé bá ṣubú, a wo iwájú; bí àgbà bá ṣubú, a wo ẹ̀yìn — experience teaches elders to look back and learn.
5. Ọwọ́ ọmọdé kò tó pẹpẹ, t''àgbà kò wọ kèrègbè — young and old each have what the other cannot do; we need one another.

Àlọ́:
1. Àlọ́ o! — Àlọ̀! (the call and answer that begin riddles)
2. Mo ní ilé kan, kò ní ilẹ̀kùn, kò ní fèrèsé. Kí ni? — Ẹyin (an egg).
3. Kí ni ó ń lọ nígbà gbogbo, tí kò sì padà wá? — Àkókò (time).
4. Àlọ́ máa ń mú ọpọlọ ṣiṣẹ́, ó sì ń kọ́ wa ní ìrònú jìnlẹ̀.'),
(3, 'Ọ̀rọ̀ orúkọ: ẹ̀yà rẹ̀ (Nouns and their kinds)', '["3", "Ọ̀rọ̀ orúkọ: ẹ̀yà rẹ̀ (Nouns and their kinds)", "Identify kinds of nouns in Yoruba sentences", "Sorting noun cards; underlining nouns in sentences", "Noun cards, sentence strips"]', '- **Week 3 — Ọ̀rọ̀ orúkọ: ẹ̀yà rẹ̀ (Nouns and their kinds):** Ọ̀rọ̀ orúkọ ni ọ̀rọ̀ tí a fi ń dárúkọ ènìyàn, ẹranko, ohun, ibì tàbí ìmọ̀lára. Coverage: Ẹ̀yà ọ̀rọ̀ orúkọ; Àpẹẹrẹ nínú gbólóhùn. Activities: Sorting noun cards; underlining nouns in sentences. Resources: Noun cards, sentence strips.', 'TOPIC: Ọ̀rọ̀ orúkọ: ẹ̀yà rẹ̀ (Nouns and their kinds)

Meaning: Ọ̀rọ̀ orúkọ ni ọ̀rọ̀ tí a fi ń dárúkọ ènìyàn, ẹranko, ohun, ibì tàbí ìmọ̀lára.

Ẹ̀yà ọ̀rọ̀ orúkọ:
1. Orúkọ ènìyàn: Adé, Tọ́pẹ́, olùkọ́, ìyá, ọmọ.
2. Orúkọ ẹranko àti ohun: ajá, ewúrẹ́, ìwé, tábìlì, kẹ̀kẹ́.
3. Orúkọ ibì: Ejigbo, ilé-ìwé, ọjà, ilé, oko.
4. Orúkọ ohun tí a kò rí pẹ̀lú ojú (abstract): ìfẹ́, òtítọ́, ìgboyà, ìsọ̀kan, ayọ̀.

Àpẹẹrẹ nínú gbólóhùn:
1. Adé ra ìwé ní ọjà. (Adé, ìwé, ọjà jẹ́ ọ̀rọ̀ orúkọ.)
2. Òtítọ́ dára ju irọ́ lọ. (Òtítọ́ àti irọ́ jẹ́ orúkọ ohun tí a kò rí.)
3. Orúkọ ìlú àti ènìyàn máa ń bẹ̀rẹ̀ pẹ̀lú lẹ́tà ńlá: Ejigbo, Adé.'),
(4, 'Ọ̀rọ̀ ìṣe àti àkókò ìṣe nínú gbólóhùn (Verbs and time in sentences)', '["4", "Ọ̀rọ̀ ìṣe àti àkókò ìṣe nínú gbólóhùn (Verbs and time in sentences)", "Use ń, ti, yóò, máa ń and kò tíì correctly in longer sentences", "Sentence building with time markers; changing sentences from one time to another", "Sentence strips, time-marker cards"]', '- **Week 4 — Ọ̀rọ̀ ìṣe àti àkókò ìṣe nínú gbólóhùn (Verbs and time in sentences):** Ọ̀rọ̀ ìṣe ni ọ̀rọ̀ tí ó ń sọ ohun tí ẹnìkan ń ṣe. Àmì àkókò máa ń fi ìgbà ìṣe náà hàn. Coverage: Àmì àkókò ìṣe; Gbólóhùn gígùn. Activities: Sentence building with time markers; changing sentences from one time to another. Resources: Sentence strips, time-marker cards.', 'TOPIC: Ọ̀rọ̀ ìṣe àti àkókò ìṣe nínú gbólóhùn (Verbs and time in sentences)

Meaning: Ọ̀rọ̀ ìṣe ni ọ̀rọ̀ tí ó ń sọ ohun tí ẹnìkan ń ṣe. Àmì àkókò máa ń fi ìgbà ìṣe náà hàn.

Àmì àkókò ìṣe:
1. Ń — ìṣe tí ń lọ lọ́wọ́: Mo ń kà ìwé. (I am reading.)
2. Ti — ìṣe tí ó ti parí: Mo ti kà ìwé náà tán. (I have finished reading the book.)
3. Yóò — ìṣe ọjọ́ iwájú: Mo yóò kà á lọ́la. (I will read it tomorrow.)
4. Máa ń — ìṣe ìṣàṣà (habitual): Mo máa ń kà ìwé ní alẹ́. (I usually read at night.)
5. Kò tíì — ìṣe tí kò tíì ṣẹlẹ̀: Mo kò tíì jẹun. (I have not eaten yet.)

Gbólóhùn gígùn:
1. Nígbà tí mo dé ilé, ìyá mi ti sè oúnjẹ tán.
2. Bí òjò bá rọ̀ lọ́la, a yóò dúró sí ilé.
3. Àwọn ọmọ ń kọ orin nígbà tí olùkọ́ wọlé.'),
(5, 'Ọ̀rọ̀ àpèjúwe àti ìfiwéra (Describing words and comparison)', '["5", "Ọ̀rọ̀ àpèjúwe àti ìfiwéra (Describing words and comparison)", "Describe and compare people/things using ju … lọ and jùlọ", "Comparing classroom objects and pupils (kindly); description games", "Picture/object cards"]', '- **Week 5 — Ọ̀rọ̀ àpèjúwe àti ìfiwéra (Describing words and comparison):** Ọ̀rọ̀ àpèjúwe máa ń ṣàlàyé bí ènìyàn tàbí ohun ṣe rí. Ìfiwéra ni fífi ohun méjì tàbí jù bẹ́ẹ̀ wé ara wọn. Coverage: Ọ̀rọ̀ àpèjúwe; Ìfiwéra. Activities: Comparing classroom objects and pupils (kindly); description games. Resources: Picture/object cards.', 'TOPIC: Ọ̀rọ̀ àpèjúwe àti ìfiwéra (Describing words and comparison)

Meaning: Ọ̀rọ̀ àpèjúwe máa ń ṣàlàyé bí ènìyàn tàbí ohun ṣe rí. Ìfiwéra ni fífi ohun méjì tàbí jù bẹ́ẹ̀ wé ara wọn.

Ọ̀rọ̀ àpèjúwe:
1. Ìwọ̀n: ńlá, kékeré, gígùn, kúkúrú, ga, kúrú.
2. Àwọ̀ àti ìrísí: funfun, dúdú, pupa, yípo, onígun mẹ́rin.
3. Ìwà: onínúure, ọlọ́gbọ́n, alágbára, onísùúrù.

Ìfiwéra:
1. Ju … lọ: Tọ́pẹ́ ga ju Adé lọ. (Tọ́pẹ́ is taller than Adé.)
2. Jùlọ: Adé ni ó kéré jùlọ nínú kíláàsì wa. (Adé is the smallest in our class.)
3. Bí … bí: Ó yára bí ẹṣin. (He/she is as fast as a horse.)
4. Fi ọ̀rọ̀ ìfiwéra ṣe ìṣàpèjúwe tó ṣe kedere, má ṣe fi ṣe ẹlẹ́yà ẹnikẹ́ni.'),
(6, 'Ọ̀rọ̀ ìsopọ̀ (Joining words)', '["6", "Ọ̀rọ̀ ìsopọ̀ (Joining words)", "Join ideas with àti, sì, ṣùgbọ́n, nítorí, tàbí and bí", "Joining sentence pairs; choosing the correct joining word", "Sentence strips, joining-word cards"]', '- **Week 6 — Ọ̀rọ̀ ìsopọ̀ (Joining words):** Ọ̀rọ̀ ìsopọ̀ ni ọ̀rọ̀ tí a fi ń so ọ̀rọ̀, gbólóhùn tàbí èrò méjì pọ̀. Coverage: Ọ̀rọ̀ ìsopọ̀ àti ìtumọ̀ wọn; Àkíyèsí. Activities: Joining sentence pairs; choosing the correct joining word. Resources: Sentence strips, joining-word cards.', 'TOPIC: Ọ̀rọ̀ ìsopọ̀ (Joining words)

Meaning: Ọ̀rọ̀ ìsopọ̀ ni ọ̀rọ̀ tí a fi ń so ọ̀rọ̀, gbólóhùn tàbí èrò méjì pọ̀.

Ọ̀rọ̀ ìsopọ̀ àti ìtumọ̀ wọn:
1. Àti (and): Mo ra ìwé àti ìkọ̀wé.
2. Sì (and/also, joining actions): Ó dé, ó sì jókòó.
3. Ṣùgbọ́n (but): Mo fẹ́ lọ, ṣùgbọ́n òjò ń rọ̀.
4. Nítorí (because): Mo dúró sí ilé nítorí ara mi kò yá.
5. Tàbí (or): Ṣé o fẹ́ omi tàbí oúnjẹ?
6. Bí (if/as): Bí o bá kàwé dáadáa, o yóò yege.

Àkíyèsí:
1. Yàn ọ̀rọ̀ ìsopọ̀ tó bá ìtumọ̀ gbólóhùn mu.
2. Gbólóhùn gígùn pẹ̀lú ọ̀rọ̀ ìsopọ̀ máa ń ṣe kedere ju gbólóhùn kúkúrú púpọ̀ lọ.'),
(7, 'Ìtàn àròsọ: ẹ̀dá ìtàn àti ẹ̀kọ́ (Folktales: characters and lessons)', '["7", "Ìtàn àròsọ: ẹ̀dá ìtàn àti ẹ̀kọ́ (Folktales: characters and lessons)", "Retell a folktale, describe its characters and state its lesson", "Storytelling; character description; lesson discussion", "Folktale books/picture cards"]', '- **Week 7 — Ìtàn àròsọ: ẹ̀dá ìtàn àti ẹ̀kọ́ (Folktales: characters and lessons):** Ìtàn àròsọ ni ìtàn àtijọ́ tí a máa ń sọ láti kọ́ wa lẹ́kọ̀ọ́ ìwà rere. Ẹ̀dá ìtàn ni àwọn ènìyàn tàbí ẹranko inú ìtàn náà. Coverage: Ẹ̀dá ìtàn àti ìwà wọn; Ẹ̀kọ́ inú ìtàn. Activities: Storytelling; character description; lesson discussion. Resources: Folktale books/picture cards.', 'TOPIC: Ìtàn àròsọ: ẹ̀dá ìtàn àti ẹ̀kọ́ (Folktales: characters and lessons)

Meaning: Ìtàn àròsọ ni ìtàn àtijọ́ tí a máa ń sọ láti kọ́ wa lẹ́kọ̀ọ́ ìwà rere. Ẹ̀dá ìtàn ni àwọn ènìyàn tàbí ẹranko inú ìtàn náà.

Ẹ̀dá ìtàn àti ìwà wọn:
1. Àjàpá (tortoise) máa ń hàn bí ẹlẹ́tàn ọlọ́gbọ́n nínú ìtàn púpọ̀.
2. Ẹranko àti ènìyàn inú ìtàn máa ń sọ̀rọ̀ bí ènìyàn.
3. Ìwà ẹ̀dá ìtàn ló ń fa àbájáde ìtàn náà: ìwà rere máa ń gba èrè, ìwà búburú máa ń gba ìjìyà.

Ẹ̀kọ́ inú ìtàn:
1. Sọ ìtàn náà ní ṣókí: ìbẹ̀rẹ̀, àárín, òpin.
2. Dárúkọ ẹ̀kọ́ ìtàn náà, fún àpẹẹrẹ: òtítọ́, ìsùúrù, ìfẹ́, ìṣọ̀kan.
3. So ẹ̀kọ́ náà pọ̀ mọ́ ìgbésí ayé ojoojúmọ́ wa.'),
(8, 'Àròkọ àpèjúwe àti ìròyìn (Descriptive and report composition)', '["8", "Àròkọ àpèjúwe àti ìròyìn (Descriptive and report composition)", "Write a descriptive composition and a short report in paragraphs", "Planning, drafting and editing compositions", "Composition plan chart"]', '- **Week 8 — Àròkọ àpèjúwe àti ìròyìn (Descriptive and report composition):** Àròkọ ni kíkọ èrò wa sílẹ̀ ní ìtòlẹ́sẹẹsẹ. Àròkọ àpèjúwe ń ṣàlàyé bí ohun ṣe rí; ìròyìn ń sọ ohun tí ó ṣẹlẹ̀. Coverage: Àròkọ àpèjúwe; Ìròyìn. Activities: Planning, drafting and editing compositions. Resources: Composition plan chart.', 'TOPIC: Àròkọ àpèjúwe àti ìròyìn (Descriptive and report composition)

Meaning: Àròkọ ni kíkọ èrò wa sílẹ̀ ní ìtòlẹ́sẹẹsẹ. Àròkọ àpèjúwe ń ṣàlàyé bí ohun ṣe rí; ìròyìn ń sọ ohun tí ó ṣẹlẹ̀.

Àròkọ àpèjúwe:
1. Lo ìmọ̀lára márùn-ún: ojú (rí), etí (gbọ́), imú (gbòórùn), ahọ́n (tọ́), ọwọ́ (fọwọ́kàn).
2. Lo ọ̀rọ̀ àpèjúwe àti ìfiwéra: ilé ńlá funfun, yára bí ẹṣin.
3. Ṣètò àròkọ sí ìpínrọ̀ (paragraph): ìbẹ̀rẹ̀, àárín, òpin.

Ìròyìn:
1. Dáhùn: kí ló ṣẹlẹ̀? Níbo? Nígbà wo? Ta ló wà níbẹ̀?
2. Kọ ìṣẹ̀lẹ̀ náà ní ìtòlẹ́sẹẹsẹ ìgbà.
3. Lo àkókò ìṣe tó ti parí (ti) fún ohun tó ti ṣẹlẹ̀.'),
(9, 'Lẹ́tà ìjọba sí olùkọ́ àgbà (Formal letter to the head teacher)', '["9", "Lẹ́tà ìjọba sí olùkọ́ àgbà (Formal letter to the head teacher)", "Write a formal letter with correct layout and respectful language", "Studying a model layout; drafting formal letters", "Letter-layout chart"]', '- **Week 9 — Lẹ́tà ìjọba sí olùkọ́ àgbà (Formal letter to the head teacher):** Lẹ́tà ìjọba ni lẹ́tà tí a kọ sí ẹni tí ó wà ní ipò àṣẹ, bí olùkọ́ àgbà. Èdè rẹ̀ gbọ́dọ̀ jẹ́ èdè ìbọ̀wọ̀, kò sì gbọ́dọ̀ ní ọ̀rọ̀ ìṣeré. Coverage: Ìtòlẹ́sẹẹsẹ lẹ́tà ìjọba; Ìyàtọ̀ sí lẹ́tà sí ọ̀rẹ́. Activities: Studying a model layout; drafting formal letters. Resources: Letter-layout chart.', 'TOPIC: Lẹ́tà ìjọba sí olùkọ́ àgbà (Formal letter to the head teacher)

Meaning: Lẹ́tà ìjọba ni lẹ́tà tí a kọ sí ẹni tí ó wà ní ipò àṣẹ, bí olùkọ́ àgbà. Èdè rẹ̀ gbọ́dọ̀ jẹ́ èdè ìbọ̀wọ̀, kò sì gbọ́dọ̀ ní ọ̀rọ̀ ìṣeré.

Ìtòlẹ́sẹẹsẹ lẹ́tà ìjọba:
1. Àdírẹ́sì olùkọ̀wé àti ọjọ́ (writer''s address and date).
2. Àdírẹ́sì ẹni tí a kọ sí (receiver''s address).
3. Ìkíni ìbọ̀wọ̀: Ẹ kú iṣẹ́, Olùkọ́ àgbà.
4. Àkọlé kókó ọ̀rọ̀ (subject heading), fún àpẹẹrẹ: ÌBÉÈRÈ FÚN ÌYỌ̀ǸDA.
5. Ara lẹ́tà: ṣàlàyé ìdí lẹ́tà náà ní ṣókí àti ní ìbọ̀wọ̀.
6. Ìparí: Ẹ ṣé púpọ̀. Tiyín ní ìbọ̀wọ̀, orúkọ àti ìfọwọ́sí.

Ìyàtọ̀ sí lẹ́tà sí ọ̀rẹ́:
1. Lẹ́tà sí ọ̀rẹ́ máa ń ní èdè ìfẹ́ àti ìṣeré; lẹ́tà ìjọba kò ní bẹ́ẹ̀.
2. Lẹ́tà ìjọba máa ń ní àdírẹ́sì méjì àti àkọlé kókó ọ̀rọ̀.'),
(10, 'Àtúnyẹ̀wò (Revision and challenge)', '["10", "Àtúnyẹ̀wò (Revision and challenge)", "Show term learning in reading, grammar and writing", "Reading, grammar games and writing challenge", "All term materials"]', '- **Week 10 — Àtúnyẹ̀wò (Revision and challenge):** Àtúnyẹ̀wò ń ran wa lọ́wọ́ láti rántí ohun tí a kọ́ ní sáà yìí kí a sì lò ó dáadáa. Coverage: Ohun tí a kọ́. Activities: Reading, grammar games and writing challenge. Resources: All term materials.', 'TOPIC: Àtúnyẹ̀wò (Revision and challenge)

Meaning: Àtúnyẹ̀wò ń ran wa lọ́wọ́ láti rántí ohun tí a kọ́ ní sáà yìí kí a sì lò ó dáadáa.

Ohun tí a kọ́:
1. Àkàyé àti ìrònú jìnlẹ̀; òwe àti àlọ́.
2. Ọ̀rọ̀ orúkọ, ọ̀rọ̀ ìṣe àti àkókò ìṣe, ọ̀rọ̀ àpèjúwe àti ìfiwéra, ọ̀rọ̀ ìsopọ̀.
3. Ìtàn àròsọ, àròkọ àpèjúwe/ìròyìn àti lẹ́tà ìjọba.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary4' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('primary5', 'yoruba-language', 'Yoruba Language', 'yoruba', 3, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '["[Vet wording.]", "[Vet.]", "[Vet / replace with approved poem]", "[Vet local practice.]"]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Àkàyé: ìfọkànsínú àti àkótán (Comprehension: inference and summary)', '["1", "Àkàyé: ìfọkànsínú àti àkótán (Comprehension: inference and summary)", "Read a longer passage, infer, and summarise in own words", "Paired reading; summary writing", "Passage charts, reader"]', '- **Week 1 — Àkàyé: ìfọkànsínú àti àkótán (Comprehension: inference and summary):** Longer passage; literal and inference questions; main idea; summary. Activities: Paired reading; summary writing. Resources: Passage charts, reader.', 'TOPIC: Àkàyé: ìfọkànsínú àti àkótán (Comprehension: inference and summary)

Meaning: Àkàyé ni kíkà àyọkà, dídáhùn ìbéèrè, àti sísọ ìtumọ̀ rẹ̀ ní ọ̀rọ̀ ara ẹni. Comprehension is reading a passage, answering questions and retelling its meaning in your own words.

Bí a ṣe ń rí ìtumọ̀ tí kò hàn kedere (Finding hidden meaning):
1. Ka àyọkà náà dáadáa kí o tó dáhùn. (Read the passage well before answering.)
2. Wo ohun tí ènìyàn ṣe àti ohun tó sọ. (Look at what a person did and said.)
3. Àpẹẹrẹ: ''Bọ́lá mú agboòrùn rẹ̀, ó sì wo ojú ọ̀run tó mọ́.'' Ìtumọ̀: òjò ti dáwọ́ dúró. (Example: Bola took her umbrella and looked at the clear sky — the rain had stopped.)
4. Fi ẹ̀rí hàn nínú àyọkà fún ìdáhùn rẹ. (Show evidence from the passage for your answer.)

Àkótán (Summary):
1. Sọ ohun pàtàkì nìkan: ta, kí, níbo, kí ló dé. (Say only the main points: who, what, where, why.)
2. Má ṣe da àyọkà náà kọ padà. (Do not copy the passage back.)
3. Lo gbólóhùn kúkúrú tí ó pé. (Use short, complete sentences.)
4. Àkótán kúkúrú ju àyọkà lọ. (A summary is shorter than the passage.)'),
(2, 'Òwe àti àlọ́ (Proverbs and riddles)', '["2", "Òwe àti àlọ́ (Proverbs and riddles)", "Say proverbs/riddles and explain their lessons", "Proverb matching; riddle game", "Proverb cards"]', '- **Week 2 — Òwe àti àlọ́ (Proverbs and riddles):** Common proverbs, riddles, lessons and correct use. Activities: Proverb matching; riddle game. Resources: Proverb cards.', 'TOPIC: Òwe àti àlọ́ (Proverbs and riddles)

Meaning: Òwe ni ọ̀rọ̀ ọgbọ́n àgbà. Àlọ́ ni ìbéèrè ìmọ̀ tí a fi ń dán ọgbọ́n wò. A proverb is an elder''s wise saying; a riddle is a question that tests wisdom.

Àpẹẹrẹ òwe (Examples of proverbs):
1. ''Ìwà lẹ̀wà.'' Ìtumọ̀: ìwà rere ṣe pàtàkì ju ẹwà lọ. (Good character is beauty.)
2. ''Àgbà kì í wà lọ́jà kí orí ọmọ tuntun wọ́.'' Ìtumọ̀: àgbà gbọ́dọ̀ tọ́ ọmọ sọ́nà. (An elder must guide the young.)
3. ''Ọmọ tí a kò kọ́ ni yóò gbé ilé tí a kọ́ tà.'' Ìtumọ̀: kọ́ ọmọ ní ìwà rere. (A child not trained will sell the house that was built — train children well.)
4. Lo òwe nígbà tó yẹ, kì í ṣe nígbà gbogbo. (Use a proverb when it fits, not all the time.)

Àlọ́ (Riddles):
1. Àlọ́: ''Kí ni mo ní, tí mo bá fún ọ, ìwọ náà ní, ṣùgbọ́n èmi kò pàdánù rẹ̀?'' Ìdáhùn: ìmọ̀. (What do I have that I can give you and still keep? Knowledge.)
2. Fetí sí àlọ́ dáadáa kí o tó dáhùn. (Listen well before answering a riddle.)
3. Àlọ́ ń kọ́ wa láti ronú jinlẹ̀. (Riddles teach us to think deeply.)'),
(3, 'Ẹ̀yà ọ̀rọ̀ (Parts of speech)', '["3", "Ẹ̀yà ọ̀rọ̀ (Parts of speech)", "Identify nouns, verbs, describing words, joining words and question words in sentences", "Word sorting; sentence building", "Word cards, sentence strips"]', '- **Week 3 — Ẹ̀yà ọ̀rọ̀ (Parts of speech):** Orúkọ, ọ̀rọ̀ ìṣe, ọ̀rọ̀ àpèjúwe, ọ̀rọ̀ àsopọ̀, ọ̀rọ̀ ìbéèrè. Activities: Word sorting; sentence building. Resources: Word cards, sentence strips.', 'TOPIC: Ẹ̀yà ọ̀rọ̀ (Parts of speech)

Meaning: Ẹ̀yà ọ̀rọ̀ ni oríṣiríṣi ọ̀rọ̀ tí a ń lò nínú gbólóhùn, bí orúkọ àti ọ̀rọ̀ ìṣe. Parts of speech are the kinds of words used in a sentence, such as nouns and verbs.

Oríṣiríṣi ẹ̀yà ọ̀rọ̀ (Kinds of words):
1. Orúkọ: ọmọ, ilé, ọjà, ajá. (Nouns: child, house, market, dog.)
2. Ọ̀rọ̀ ìṣe: lọ, jẹ, kọ, sáré. (Verbs: go, eat, write, run.)
3. Ọ̀rọ̀ àpèjúwe: ńlá, kékeré, dára, gígùn. (Describing words: big, small, good, long.)
4. Ọ̀rọ̀ àsopọ̀: àti, ṣùgbọ́n, tàbí, nítorí. (Joining words: and, but, or, because.)
5. Ọ̀rọ̀ ìbéèrè: ta, kí, níbo, báwo, kí ló dé. (Question words: who, what, where, how, why.)

Àpẹẹrẹ nínú gbólóhùn (Example in a sentence):
1. ''Ọmọ kékeré náà sáré lọ sí ilé.'' (The small child ran home.)
2. Orúkọ: ọmọ, ilé. Ọ̀rọ̀ àpèjúwe: kékeré. Ọ̀rọ̀ ìṣe: sáré, lọ. (Nouns: child, home. Describing: small. Verbs: ran, went.)
3. Kọ gbólóhùn tirẹ kí o sì fi ẹ̀yà ọ̀rọ̀ hàn. (Write your own sentence and show the parts of speech.)'),
(4, 'Gbólóhùn: oríṣiríṣi rẹ̀ (Sentence types)', '["4", "Gbólóhùn: oríṣiríṣi rẹ̀ (Sentence types)", "Write statement, question, command and exclamation sentences with correct marks", "Sentence changing; punctuation practice", "Sentence strips"]', '- **Week 4 — Gbólóhùn: oríṣiríṣi rẹ̀ (Sentence types):** Gbólóhùn ìsọ, ìbéèrè, àṣẹ àti ìyanu; punctuation. Activities: Sentence changing; punctuation practice. Resources: Sentence strips.', 'TOPIC: Gbólóhùn: oríṣiríṣi rẹ̀ (Sentence types)

Meaning: Gbólóhùn ni ọ̀rọ̀ tó pé tí ó ní ìtumọ̀. A sentence is a complete group of words with meaning.

Oríṣiríṣi gbólóhùn (Types of sentences):
1. Gbólóhùn ìsọ: ''Mo lọ sí ilé-ìwé.'' (Statement: I went to school.)
2. Gbólóhùn ìbéèrè: ''Níbo ni o lọ?'' (Question: Where did you go?)
3. Gbólóhùn àṣẹ: ''Jókòó sílẹ̀.'' (Command: Sit down.)
4. Gbólóhùn ìyanu: ''Ó dára púpọ̀!'' (Exclamation: It is very good!)

Àmì ìdánudúró (Punctuation marks):
1. Àmì ìdúró (.) parí gbólóhùn ìsọ. (A full stop ends a statement.)
2. Àmì ìbéèrè (?) parí ìbéèrè. (A question mark ends a question.)
3. Àmì ìyanu (!) fi ìyanu tàbí ìmọ̀lára hàn. (An exclamation mark shows surprise or strong feeling.)
4. Bẹ̀rẹ̀ gbólóhùn pẹ̀lú lẹ́tà ńlá. (Begin a sentence with a capital letter.)'),
(5, 'Àròkọ: ìtàn àti àpèjúwe (Composition: narrative and descriptive)', '["5", "Àròkọ: ìtàn àti àpèjúwe (Composition: narrative and descriptive)", "Plan and write a composition of 10–14 sentences in paragraphs", "Planning; guided writing; reading aloud", "Word bank, writing lines"]', '- **Week 5 — Àròkọ: ìtàn àti àpèjúwe (Composition: narrative and descriptive):** Planning, paragraphs, narrative order, descriptive words. Activities: Planning; guided writing; reading aloud. Resources: Word bank, writing lines.', 'TOPIC: Àròkọ: ìtàn àti àpèjúwe (Composition: narrative and descriptive)

Meaning: Àròkọ ni ìkọ̀wé gígùn lórí kókó kan. A composition is a longer piece of writing on one topic.

Ìtàn (Narrative):
1. Bẹ̀rẹ̀ pẹ̀lú ẹni, ibi àti àkókò. (Begin with who, where and when.)
2. Sọ ohun tó ṣẹlẹ̀ ní ìtòlẹ́sẹẹsẹ. (Tell events in order.)
3. Fi ìṣòro àti bí ó ṣe parí hàn. (Show the problem and how it ended.)
4. Lo àkókò ìṣe tó tọ́: ti, ń, yóò. (Use correct time markers.)

Àpèjúwe (Descriptive):
1. Lo ọ̀rọ̀ àpèjúwe fún ìwọ̀n, àwọ̀ àti ìwà. (Use describing words for size, colour and character.)
2. Sọ ohun tí o rí, gbọ́ àti nímọ̀lára. (Say what you see, hear and feel.)
3. Pín àròkọ sí ìpínrọ̀. (Divide the composition into paragraphs.)
4. Ka á padà kí o sì tún àṣìṣe ṣe. (Read it back and correct mistakes.)'),
(6, 'Lẹ́tà: sí ọ̀rẹ́ àti lẹ́tà ìbéèrè (Letters: friendly and request)', '["6", "Lẹ́tà: sí ọ̀rẹ́ àti lẹ́tà ìbéèrè (Letters: friendly and request)", "Write a friendly letter and a simple request letter with correct layout", "Letter layout practice", "Letter frames, word bank"]', '- **Week 6 — Lẹ́tà: sí ọ̀rẹ́ àti lẹ́tà ìbéèrè (Letters: friendly and request):** Parts of letters; greetings; polite request language. [Vet formal-letter terms.] Activities: Letter layout practice. Resources: Letter frames, word bank.', 'TOPIC: Lẹ́tà: sí ọ̀rẹ́ àti lẹ́tà ìbéèrè (Letters: friendly and request)

Meaning: Lẹ́tà ni ìkọ̀wé tí a fi ń bá ẹni tí kò sí níbẹ̀ sọ̀rọ̀. A letter is writing used to speak to someone who is not present.

Ẹ̀yà lẹ́tà sí ọ̀rẹ́ (Parts of a friendly letter):
1. Àdírẹ́sì àti ọjọ́ lókè. (Address and date at the top.)
2. Ìkíni: ''Ọ̀rẹ́ mi ọ̀wọ́n,'' (Greeting: My dear friend,)
3. Ara lẹ́tà: ìròyìn àti ìbéèrè nípa ọ̀rẹ́. (Body: news and asking after the friend.)
4. Ìparí: ''Èmi ni ọ̀rẹ́ rẹ,'' àti orúkọ. (Closing and name.)

Lẹ́tà ìbéèrè (Request letter):
1. Kọ àdírẹ́sì rẹ àti ti ẹni tí o ń kọ sí. (Write your address and the receiver''s.)
2. Sọ ohun tí o ń béèrè pẹ̀lú ọ̀wọ̀. (State your request politely.)
3. Ṣàlàyé ìdí ìbéèrè rẹ kúkúrú. (Explain your reason briefly.)
4. Dúpẹ́ ní ìparí. (Give thanks at the end.)'),
(7, 'Ewì Yorùbá (Yoruba poetry)', '["7", "Ewì Yorùbá (Yoruba poetry)", "Recite a short poem with expression and state its message", "Choral recitation; discussion", "Poem chart"]', '- **Week 7 — Ewì Yorùbá (Yoruba poetry):** Poem lines, rhythm, message, new words. Activities: Choral recitation; discussion. Resources: Poem chart.', 'TOPIC: Ewì Yorùbá (Yoruba poetry)

Meaning: Ewì ni ọ̀rọ̀ tí a ṣètò pẹ̀lú ohùn àti ìtumọ̀ jinlẹ̀. Poetry is words arranged with rhythm and deep meaning.

Kíkà ewì (Reading a poem):
1. Ka ewì pẹ̀lú ohùn tó dára. (Read the poem with a good voice.)
2. Dúró díẹ̀ ní ìparí ìlà kọ̀ọ̀kan. (Pause briefly at the end of each line.)
3. Wá ìtumọ̀ ọ̀rọ̀ tuntun. (Find the meanings of new words.)
4. Sọ ẹ̀kọ́ inú ewì náà. (State the lesson in the poem.)

Àpẹẹrẹ kúkúrú (Short example):
1. ''Ìwà rere ni ọ̀nà àlàáfíà.'' (Good character is the path of peace.)
2. ''Ẹni tó bá ní ìwà, ó ní ọlá.'' (Whoever has good character has honour.)
3. Kọ ìlà ewì tirẹ méjì. (Write two poem lines of your own.)'),
(8, 'Ìtàn àròsọ àti orin ìbílẹ̀ (Folktales and traditional songs)', '["8", "Ìtàn àròsọ àti orin ìbílẹ̀ (Folktales and traditional songs)", "Retell a folktale, state its lesson, and sing/describe a traditional song", "Storytelling circle; singing", "Story pictures"]', '- **Week 8 — Ìtàn àròsọ àti orin ìbílẹ̀ (Folktales and traditional songs):** Folktale structure, characters, lesson; song purpose. Activities: Storytelling circle; singing. Resources: Story pictures.', 'TOPIC: Ìtàn àròsọ àti orin ìbílẹ̀ (Folktales and traditional songs)

Meaning: Ìtàn àròsọ ni ìtàn àtijọ́ tí ó ní ẹ̀kọ́. A folktale is an old story with a lesson. Orin ìbílẹ̀ ni orin àṣà wa. A traditional song is a song of our culture.

Ìtàn àròsọ (Folktale):
1. Àwọn ẹ̀dá inú ìtàn lè jẹ́ ènìyàn tàbí ẹranko. (Characters may be people or animals.)
2. Ìtàn ní ìbẹ̀rẹ̀, àárín àti ìparí. (A story has beginning, middle and end.)
3. Ẹ̀kọ́ ni ohun tí ìtàn ń kọ́ wa. (The lesson is what the story teaches us.)
4. Sọ ìtàn náà padà ní ọ̀rọ̀ tirẹ. (Retell the story in your own words.)

Orin ìbílẹ̀ (Traditional songs):
1. Orin ìbílẹ̀ ń pa àṣà mọ́. (Traditional songs preserve culture.)
2. A ń kọ orin ní ayẹyẹ àti nígbà iṣẹ́. (Songs are sung at celebrations and during work.)
3. Ohun èlò orin: ìlù, ṣẹ̀kẹ̀rẹ̀, agogo. (Instruments: drum, shekere, bell.)
4. Kọ orin pẹ̀lú ọ̀wọ̀ fún àṣà. (Sing with respect for culture.)'),
(9, 'Àṣà Yorùbá àti ìmúrasílẹ̀ fún JSS (Yoruba culture and JSS readiness)', '["9", "Àṣà Yorùbá àti ìmúrasílẹ̀ fún JSS (Yoruba culture and JSS readiness)", "Show greetings/respect; name cultural items; state readiness habits", "Role play; discussion", "Picture cards"]', '- **Week 9 — Àṣà Yorùbá àti ìmúrasílẹ̀ fún JSS (Yoruba culture and JSS readiness):** Greetings by time/posture, respect, dress/food, study habits. Activities: Role play; discussion. Resources: Picture cards.', 'TOPIC: Àṣà Yorùbá àti ìmúrasílẹ̀ fún JSS (Yoruba culture and JSS readiness)

Meaning: Àṣà ni ọ̀nà ìgbé ayé àwọn ènìyàn, bí ìkíni, aṣọ àti oúnjẹ. Culture is a people''s way of life, such as greetings, dress and food.

Ìkíni àti ọ̀wọ̀ (Greetings and respect):
1. ''Ẹ káàárọ̀'' ní òwúrọ̀, ''Ẹ káàsán'' ní ọ̀sán, ''Ẹ káalẹ́'' ní alẹ́. (Good morning/afternoon/evening.)
2. Ọmọkùnrin ń dọ̀bálẹ̀, ọmọbìnrin ń kúnlẹ̀ nígbà ìkíni àgbà. (Boys prostrate and girls kneel when greeting elders.)
3. ''Ẹ ṣé'' ni ọ̀rọ̀ ìdúpẹ́; ''Ẹ jọ̀wọ́'' ni ọ̀rọ̀ ìbẹ̀bẹ̀. (Thank you; please.)
4. Bọ̀wọ̀ fún àgbà àti olùkọ́. (Respect elders and teachers.)

Ìmúrasílẹ̀ fún ilé-ìwé gíga kékeré (Preparing for junior secondary school):
1. Ka ìwé lójoojúmọ́ kí o sì kọ iṣẹ́ ilé. (Read daily and do homework.)
2. Tọ́jú ìwé àti ohun èlò rẹ. (Care for your books and materials.)
3. Béèrè ìbéèrè nígbà tí o kò bá yé ọ. (Ask questions when you do not understand.)
4. Yan ọ̀rẹ́ rere. (Choose good friends.)'),
(10, 'Àtúnyẹ̀wò (Revision and challenge)', '["10", "Àtúnyẹ̀wò (Revision and challenge)", "Show term learning in reading, grammar and writing", "Games circuit; mixed practice", "All term cards"]', '- **Week 10 — Àtúnyẹ̀wò (Revision and challenge):** Revision of Weeks 1–9. No new topic. Activities: Games circuit; mixed practice. Resources: All term cards.', 'TOPIC: Àtúnyẹ̀wò (Revision and challenge)

Meaning: Àtúnyẹ̀wò ni ṣíṣe àwọn ẹ̀kọ́ tí a ti kọ́ padà. Revision is going over lessons already learnt.

Àwọn kókó àtúnyẹ̀wò (Revision topics):
1. Àkàyé, òwe àti àlọ́. (Comprehension, proverbs and riddles.)
2. Ẹ̀yà ọ̀rọ̀, gbólóhùn àti àmì ìdánudúró. (Parts of speech, sentences and punctuation.)
3. Àròkọ, lẹ́tà àti ewì. (Composition, letters and poetry.)
4. Ìtàn àròsọ, orin, àṣà àti ìmúrasílẹ̀ fún JSS. (Folktales, songs, culture and JSS readiness.)')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'primary5' and s.subject_key = 'yoruba-language' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;

-- Teaching Compass early-childhood seed: Creche, KG1, KG2, Nursery 1 (35 areas, 350 weeks) and class order.
insert into public.teaching_compass_classes (class_key, display_name, curriculum_label, sort_order, term_name) values
('creche', 'Creche', 'Early Childhood (ECCDE)', 1, '2nd Term'),
('kg1', 'KG1', 'Early Childhood (ECCDE)', 2, '2nd Term'),
('kg2', 'KG2', 'Early Childhood (ECCDE)', 3, '2nd Term'),
('nursery1', 'Nursery 1', 'Early Childhood (ECCDE)', 4, '2nd Term'),
('nursery2', 'Nursery 2', 'Primary 1 Curriculum', 5, '2nd Term'),
('primary1', 'Primary 1', 'Primary 2 Curriculum', 6, '2nd Term'),
('primary2', 'Primary 2', 'Primary 3 Curriculum', 7, '2nd Term'),
('primary3', 'Primary 3', 'Primary 4 Curriculum', 8, '2nd Term'),
('primary4', 'Primary 4', 'Primary 5 Curriculum', 9, '2nd Term'),
('primary5', 'Primary 5', 'Primary 6 Curriculum', 10, '2nd Term')
on conflict (class_key) do update set display_name = excluded.display_name, curriculum_label = excluded.curriculum_label, sort_order = excluded.sort_order, term_name = excluded.term_name;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'computer-studies', 'Computer Studies', 'digital-literacy', 9, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'What is a computer?', '["1", "What is a computer?", "say what a computer is and where computers are used", "computer picture talk, where-do-we-see-computers sorting", "computer picture cards (school, office, shop, hospital)"]', '### Week 1 — What is a computer?
- **Subtopics:** what a computer does; where computers are used.
- **Objectives:** pupils can say what a computer is and where computers are used.
- **Activities:** computer picture talk, where-do-we-see-computers sorting.
- **Resources:** computer picture cards (school, office, shop, hospital).', 'TOPIC: What is a computer?

Meaning: A computer is a machine that takes in what we press or click, works on it, and shows pictures and words. Phones and tablets are computers too.

What a Computer Does:
1. Shows pictures, words and numbers on the screen
2. Helps us type letters and numbers
3. Plays sounds, songs and learning games
4. Stores our work so we can see it again

Where Computers Are Used:
1. School and office
2. Shop and bank
3. Hospital and home
4. Safety from the start: use screens only with an adult. Tell a trusted adult if something on a screen is scary or strange.'),
(2, 'Parts of a computer: monitor and screen', '["2", "Parts of a computer: monitor and screen", "name the monitor/screen and say what it does", "point-and-name on real computer or large picture", "real computer if available, large labelled picture"]', '### Week 2 — Parts of a computer: monitor and screen
- **Subtopics:** the monitor and screen; care of the screen.
- **Objectives:** pupils can name the monitor/screen and say what it does.
- **Activities:** point-and-name on real computer or large picture.
- **Resources:** real computer if available, large labelled picture.', 'TOPIC: Parts of a computer: monitor and screen

Meaning: The monitor is the part with the screen. The screen shows pictures and words.

The Monitor and Screen:
1. The screen shows what the computer is doing.
2. We look at the screen with our eyes.
3. Pictures, letters and games appear on the screen.

Care of the Screen:
1. Do not touch or press the screen hard.
2. Do not put food or water near the computer.
3. Sit well and look at the screen from a good distance.'),
(3, 'The keyboard: letters and numbers', '["3", "The keyboard: letters and numbers", "find letters and numbers on the keyboard", "letter hunt on keyboard/picture keyboard, typing name initials", "real keyboard or printed keyboard mat"]', '### Week 3 — The keyboard: letters and numbers
- **Subtopics:** keys on the keyboard; typing play.
- **Objectives:** pupils can find letters and numbers on the keyboard.
- **Activities:** letter hunt on keyboard/picture keyboard, typing name initials.
- **Resources:** real keyboard or printed keyboard mat.', 'TOPIC: The keyboard: letters and numbers

Meaning: The keyboard has keys with letters and numbers. We press keys to type.

Keys on the Keyboard:
1. Letter keys: A B C D E F G and more
2. Number keys: 1 2 3 4 5 6 7 8 9 0
3. Space bar — the long key that makes a space
4. Enter key — starts a new line

Typing Play:
1. Press keys gently, one at a time.
2. Find the first letter of my name.
3. Do not bang or pull the keys.'),
(4, 'The mouse: move, point and click', '["4", "The mouse: move, point and click", "move the pointer and click with the mouse (or trackpad with adult help)", "mouse movement and clicking games", "computer with mouse, or mouse picture and pointer cards"]', '### Week 4 — The mouse: move, point and click
- **Subtopics:** using the mouse; mouse rules.
- **Objectives:** pupils can move the pointer and click with the mouse (or trackpad with adult help).
- **Activities:** mouse movement and clicking games.
- **Resources:** computer with mouse, or mouse picture and pointer cards.', 'TOPIC: The mouse: move, point and click

Meaning: The mouse is a small part we move with our hand. It moves the pointer on the screen.

Using the Mouse:
1. Move the mouse — the pointer moves on the screen.
2. Point at a picture or word.
3. Click — press the mouse button once, gently.

Mouse Rules:
1. Hold the mouse gently. Do not throw or pull its wire.
2. Keep the mouse on the table or mouse pad.
3. Ask an adult for help when the pointer is lost.'),
(5, 'More parts: system unit, printer, speaker and headphones', '["5", "More parts: system unit, printer, speaker and headphones", "name system unit, printer; recognise speaker and headphones", "parts matching game with pictures/real parts", "labelled picture cards, printer/speaker pictures"]', '### Week 5 — More parts: system unit, printer, speaker and headphones
- **Subtopics:** parts and their jobs; care rules.
- **Objectives:** pupils can name system unit, printer; recognise speaker and headphones.
- **Activities:** parts matching game with pictures/real parts.
- **Resources:** labelled picture cards, printer/speaker pictures.', 'TOPIC: More parts: system unit, printer, speaker and headphones

Meaning: A computer has many parts. Each part has its own job.

Parts and Their Jobs:
1. System unit — the box that holds the CPU, the working part inside
2. Printer — prints words and pictures on paper
3. Speaker — lets us hear sounds and songs (recognition)
4. Headphones — let one person listen quietly (recognition)

Care Rules:
1. Do not open the system unit.
2. Do not pull wires. Tell an adult about loose wires.
3. Keep volume low to protect ears.'),
(6, 'Turning on and off with an adult; caring for computers', '["6", "Turning on and off with an adult; caring for computers", "say computers are turned on/off with an adult and follow care rules", "on/off sequence picture talk, care-rules sorting", "sequence picture cards, care-rule cards"]', '### Week 6 — Turning on and off with an adult; caring for computers
- **Subtopics:** on and off; care rules.
- **Objectives:** pupils can say computers are turned on/off with an adult and follow care rules.
- **Activities:** on/off sequence picture talk, care-rules sorting.
- **Resources:** sequence picture cards, care-rule cards.', 'TOPIC: Turning on and off with an adult; caring for computers

Meaning: Only adults turn computers on and off for us. We care for computers so they keep working.

On and Off:
1. An adult controls the plug and socket and turns the computer on.
2. Dry hands only. We wait patiently while it starts.
3. An adult shuts it down properly at the end.
4. Never pull the plug or force the power button to turn it off.

Care Rules:
1. No food or water near the computer.
2. Clean, dry hands before touching keys.
3. Sit well. Do not rock or bang the table.'),
(7, 'Drawing and colouring on the computer', '["7", "Drawing and colouring on the computer", "use mouse clicks to colour shapes and pictures in a drawing program", "colouring shapes on screen (shared computer, turns) or picture-card practice", "computer with drawing program, shape cards"]', '### Week 7 — Drawing and colouring on the computer
- **Subtopics:** drawing on screen; taking turns.
- **Objectives:** pupils can use mouse clicks to colour shapes and pictures in a drawing program.
- **Activities:** colouring shapes on screen (shared computer, turns) or picture-card practice.
- **Resources:** computer with drawing program, shape cards.', 'TOPIC: Drawing and colouring on the computer

Meaning: On a computer we can draw and colour without crayons. We click colours and shapes.

Drawing on Screen:
1. Click a colour. Click a shape.
2. Circle, square, triangle and rectangle on screen.
3. Colour the picture neatly.

Taking Turns:
1. One child uses the mouse at a time.
2. Friends watch, encourage and wait for their turn.
3. An adult saves or prints our work.'),
(8, 'Typing my name and letter games', '["8", "Typing my name and letter games", "find and press letters of own name in order", "name typing with name card, letter-matching games", "computer/keyboard mat, name cards"]', '### Week 8 — Typing my name and letter games
- **Subtopics:** typing my name; letter games.
- **Objectives:** pupils can find and press letters of own name in order.
- **Activities:** name typing with name card, letter-matching games.
- **Resources:** computer/keyboard mat, name cards.', 'TOPIC: Typing my name and letter games

Meaning: Typing is pressing letter keys to make words on the screen.

Typing My Name:
1. Look at my name card.
2. Find each letter on the keyboard.
3. Press letters in order, gently.
4. Use the space bar between words.

Letter Games:
1. Match the letter on screen to the key.
2. Say the letter sound as I press.
3. Well done — I typed my name!'),
(9, 'Digital safety: staying safe with screens', '["9", "Digital safety: staying safe with screens", "follow digital safety rules and tell a trusted adult", "safe/unsafe screen picture sorting, tell-an-adult role-play", "safety picture cards"]', '### Week 9 — Digital safety: staying safe with screens
- **Subtopics:** safety rules; healthy screen habits.
- **Objectives:** pupils can follow digital safety rules and tell a trusted adult.
- **Activities:** safe/unsafe screen picture sorting, tell-an-adult role-play.
- **Resources:** safety picture cards.', 'TOPIC: Digital safety: staying safe with screens

Meaning: Digital safety means staying safe when using computers, tablets and phones.

Safety Rules:
1. Use computers only with an adult nearby.
2. Do not share my name, school, photo or address on a screen.
3. Do not tap strange pictures or messages. Tell a trusted adult at once.
4. Never agree to meet someone from a screen. Tell a trusted adult.

Healthy Screen Habits:
1. Rest eyes: look away from the screen often.
2. Sit well, with feet on the floor.
3. Play outside and read books too — not screens all day.'),
(10, 'Revision: parts-of-computer game', '["10", "Revision: parts-of-computer game", "name all parts and show mouse, keyboard and safety skills in games", "parts labelling game, letter hunt, safety sorting stations", "labelled pictures, keyboard mat, safety cards"]', '### Week 10 — Revision: parts-of-computer game
- **Subtopics:** what we revise; ready for nursery 2.
- **Objectives:** pupils can name all parts and show mouse, keyboard and safety skills in games.
- **Activities:** parts labelling game, letter hunt, safety sorting stations.
- **Resources:** labelled pictures, keyboard mat, safety cards.', 'TOPIC: Revision: parts-of-computer game

Meaning: Revision means doing our work again so we remember it well.

What We Revise:
1. Monitor/screen, keyboard, mouse
2. System unit, printer, speaker, headphones
3. Drawing, typing my name, taking turns
4. Digital safety and healthy screen habits

Ready for Nursery 2:
1. I can name the parts of a computer.
2. I can move and click the mouse and find letters.
3. I use screens safely with an adult.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'computer-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 9, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Colours: Red, Yellow, Blue', '["1", "Colours: Red, Yellow, Blue", "name and use red, yellow and blue in painting", "sensory colour play: naming red, yellow, blue as we paint; colour hunt", "non-toxic washable non-toxic washable paints, big paper, aprons"]', '### Week 1 — Colours: Red, Yellow, Blue
- **Focus:** Colours make our pictures bright and beautiful. Red, yellow and blue are strong colours.
- **Children will be able to:** name and use red, yellow and blue in painting.
- **Play activities:** sensory colour play: naming red, yellow, blue as we paint; colour hunt.
- **Resources:** non-toxic washable non-toxic washable paints, big paper, aprons.', 'TOPIC: Colours: Red, Yellow, Blue

Meaning: Colours make our pictures bright and beautiful. Red, yellow and blue are strong colours.

Colours Around Us:
1. Red — ripe tomato and hibiscus flower.
2. Yellow — ripe banana and pawpaw.
3. Blue — the sky and blue ankara cloth.

Painting Words:
1. One finger goes in one colour.
2. Clean fingers keep colours bright.
3. Wash hands after painting.'),
(2, 'Finger Painting', '["2", "Finger Painting", "make pictures with fingers and paint", "finger painting and stamping: dots, rain, flowers", "non-toxic washable non-toxic washable paints, paper, water bowls, towels, aprons, aprons"]', '### Week 2 — Finger Painting
- **Focus:** Finger painting means making pictures with our fingers instead of a brush.
- **Children will be able to:** make pictures with fingers and paint.
- **Play activities:** finger painting and stamping: dots, rain, flowers.
- **Resources:** non-toxic washable non-toxic washable paints, paper, water bowls, towels, aprons, aprons.', 'TOPIC: Finger Painting

Meaning: Finger painting means making pictures with our fingers instead of a brush.

Finger Painting Words:
1. Dots can make flowers.
2. Lines can make rain.
3. Handprints can make trees and animals.
4. Red and yellow mixed make orange. Blue and yellow mixed make green.

Clean Hands Words:
1. Paint stays on the paper.
2. We do not put paint in our mouths.
3. We wash hands with soap after painting.'),
(3, 'Tearing and Pasting', '["3", "Tearing and Pasting", "tear paper and paste pieces to make a picture", "tearing coloured paper, pasting a house or tree picture", "coloured paper, glue sticks, card"]', '### Week 3 — Tearing and Pasting
- **Focus:** Tearing means pulling paper into small pieces. Pasting means sticking pieces onto paper.
- **Children will be able to:** tear paper and paste pieces to make a picture.
- **Play activities:** tearing coloured paper, pasting a house or tree picture.
- **Resources:** coloured paper, glue sticks, card.', 'TOPIC: Tearing and Pasting

Meaning: Tearing means pulling paper into small pieces. Pasting means sticking pieces onto paper.

Tearing and Pasting Words:
1. Hold the paper with two hands.
2. Tear small pieces slowly.
3. Put a little glue on each piece.
4. Press the piece down gently.

Pictures We Make:
1. A tree with green leaves.
2. A house with a red roof.
3. A sun with yellow pieces.'),
(4, 'Shape Pictures', '["4", "Shape Pictures", "make pictures from circles, squares and triangles", "shape collage: house, bus, fish", "paper shapes, glue sticks, card"]', '### Week 4 — Shape Pictures
- **Focus:** Shapes can join together to make pictures of things we know.
- **Children will be able to:** make pictures from circles, squares and triangles.
- **Play activities:** shape collage: house, bus, fish.
- **Resources:** paper shapes, glue sticks, card.', 'TOPIC: Shape Pictures

Meaning: Shapes can join together to make pictures of things we know.

Shape Pictures:
1. A square and a triangle can make a house.
2. Circles can make bus wheels.
3. A triangle and a circle can make a fish.

Shape Words:
1. Circle is round.
2. Square has four sides.
3. Triangle has three sides.'),
(5, 'Clay and Playdough', '["5", "Clay and Playdough", "roll, squeeze and shape clay or playdough", "rolling balls and snakes, making clay fruits", "clean prepared clean prepared clay or playdough, boards"]', '### Week 5 — Clay and Playdough
- **Focus:** Clay is soft earth we can shape with our hands. Playdough is soft dough for playing and making.
- **Children will be able to:** roll, squeeze and shape clay or playdough.
- **Play activities:** rolling balls and snakes, making clay fruits.
- **Resources:** clean prepared clean prepared clay or playdough, boards.', 'TOPIC: Clay and Playdough

Meaning: Clay is soft earth we can shape with our hands. Playdough is soft dough for playing and making.

Clay Words:
1. Roll clay into a ball.
2. Roll clay into a long snake.
3. Press clay flat like a pancake.
4. Make an orange, a mango or a pot.

Clean Words:
1. Clay is not food. We do not eat it.
2. Wash hands after playing with clay.
3. Keep clay in its container so it stays soft.'),
(6, 'Drawing My Family', '["6", "Drawing My Family", "draw people with head, body, arms and legs", "family drawing, talking about our drawings", "crayons, paper"]', '### Week 6 — Drawing My Family
- **Focus:** Drawing means making pictures with lines. People in drawings have a head, body, arms and legs.
- **Children will be able to:** draw people with head, body, arms and legs.
- **Play activities:** family drawing, talking about our drawings.
- **Resources:** crayons, paper.', 'TOPIC: Drawing My Family

Meaning: Drawing means making pictures with lines. People in drawings have a head, body, arms and legs.

Drawing People:
1. A circle for the head.
2. Lines for the body, arms and legs.
3. Dots for eyes and a curve for a smile.

Family Drawing Words:
1. This is my mother (ìyá).
2. This is my father (bàbá).
3. This is me.
4. Every drawing is special.'),
(7, 'Patterns with Bottle Tops and Beads', '["7", "Patterns with Bottle Tops and Beads", "make repeating patterns with local materials", "bottle-top patterns, big-bead threading", "bottle tops, big beads, thick string"]', '### Week 7 — Patterns with Bottle Tops and Beads
- **Focus:** A pattern repeats again and again. Bottle tops and beads can make colourful patterns.
- **Children will be able to:** make repeating patterns with local materials.
- **Play activities:** bottle-top patterns, big-bead threading.
- **Resources:** bottle tops, big beads, thick string.', 'TOPIC: Patterns with Bottle Tops and Beads

Meaning: A pattern repeats again and again. Bottle tops and beads can make colourful patterns.

Pattern Words:
1. Red, blue, red, blue.
2. Big bead, small bead, big bead, small bead.
3. Ankara cloth has beautiful patterns.

Safety Words:
1. Beads and bottle tops are not food.
2. We do not put small things in our mouths or noses.
3. Wash hands after playing.
4. Big beads and tops (over 3 cm) are used, and counted back into the box after play.'),
(8, 'Our Clothes and Culture', '["8", "Our Clothes and Culture", "name Nigerian clothes and their colours", "clothes picture talk, dress-up corner with safe cloth pieces", "picture cards, ankara cloth pieces"]', '### Week 8 — Our Clothes and Culture
- **Focus:** Culture is the way a people dress, speak, eat and celebrate. Nigeria has many cultures.
- **Children will be able to:** name Nigerian clothes and their colours.
- **Play activities:** clothes picture talk, dress-up corner with safe cloth pieces.
- **Resources:** picture cards, ankara cloth pieces.', 'TOPIC: Our Clothes and Culture

Meaning: Culture is the way a people dress, speak, eat and celebrate. Nigeria has many cultures.

Nigerian Clothes:
1. Ankara cloth has bright colours and patterns.
2. Agbada is a big flowing dress for men.
3. Buba and wrapper are worn by women.
4. Fìlà is a cap. Gèlè is a head tie.

Culture Words:
1. We greet elders with respect.
2. We sing and dance at celebrations.
3. We are proud of our culture.'),
(9, 'Making a Shaker', '["9", "Making a Shaker", "make a bottle shaker and shake it to music", "filling sealed bottles with beans, shaking to drum beats", "plastic bottles, beans, tape (adult seals)"]', '### Week 9 — Making a Shaker
- **Focus:** A shaker is an instrument that makes sound when we shake it.
- **Children will be able to:** make a bottle shaker and shake it to music.
- **Play activities:** filling sealed bottles with beans, shaking to drum beats.
- **Resources:** plastic bottles, beans, tape (adult seals).', 'TOPIC: Making a Shaker

Meaning: A shaker is an instrument that makes sound when we shake it.

Shaker Words:
1. Beans inside the bottle make the sound.
2. Shakers can shake slowly or fast.
3. Shakers stop when the drum stops.
4. Music has beats we can clap and shake to.

Safety Words:
1. An adult seals the bottle tightly.
2. We do not open the shaker or eat the beans.
3. Shake away from other children''s faces.'),
(10, 'Revision: Our Art Display', '["10", "Revision: Our Art Display", "show and talk about term art work", "art display walk, colour and pattern games", "term art work, bottle tops, beads"]', '### Week 10 — Revision: Our Art Display
- **Focus:** Revision means learning again what we learned. A display shows our work for everyone to see.
- **Children will be able to:** show and talk about term art work.
- **Play activities:** art display walk, colour and pattern games.
- **Resources:** term art work, bottle tops, beads.', 'TOPIC: Revision: Our Art Display

Meaning: Revision means learning again what we learned. A display shows our work for everyone to see.

Things We Learned:
1. Colours: red, yellow, blue.
2. Finger painting, tearing and pasting.
3. Shape pictures and clay making.
4. Drawing our family.
5. Patterns with bottle tops and beads.
6. Nigerian clothes: ankara, agbada, buba, fìlà, gèlè.
7. Making and shaking a shaker.

Words to Remember:
1. Wash hands after painting and clay.
2. Small things are not food.
3. Every child''s art is special.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 10, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Cultural & Creative Arts. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Colours around us', '["1", "Colours around us", "name primary and common colours and find them in cloth and nature", "colour hunt indoors and outdoors", "colour cards, Ankara cloth pieces"]', '### Week 1 — Colours around us
- **Subtopics:** Colours we know; Mixing colours.
- **Objectives:** pupils name primary and common colours and find them in cloth and nature.
- **Activities:** colour hunt indoors and outdoors.
- **Resources:** colour cards, Ankara cloth pieces.', 'TOPIC: Colours around us

Meaning: Colour makes the world beautiful. Red, blue and yellow are primary colours; other colours can be mixed from them.

Colours we know:
1. Red — ripe tomato, red hibiscus flower.
2. Blue — sky, blue wrapper.
3. Yellow — ripe banana, yellow pawpaw.
4. Green — leaves, grass, Nigerian flag stripe.
5. Orange, purple, pink, brown, black and white.

Mixing colours:
1. Red and yellow make orange.
2. Blue and yellow make green.
3. Red and blue make purple.'),
(2, 'Drawing lines and shapes', '["2", "Drawing lines and shapes", "draw people, houses and objects using lines and shapes", "guided drawing: my house, my family", "paper, crayons, pencils"]', '### Week 2 — Drawing lines and shapes
- **Subtopics:** Drawing with shapes; My drawing.
- **Objectives:** pupils draw people, houses and objects using lines and shapes.
- **Activities:** guided drawing: my house, my family.
- **Resources:** paper, crayons, pencils.', 'TOPIC: Drawing lines and shapes

Meaning: Drawing is making pictures with lines and shapes. A house is a square, a triangle roof, a rectangle door.

Drawing with shapes:
1. Circle for the sun and a head.
2. Square for a house wall.
3. Triangle for a roof.
4. Rectangle for a door and a book.
5. Lines for arms, legs, trees and rain.

My drawing:
1. Draw myself and my family.
2. Draw my house and a tree.
3. Tell the story of my drawing.'),
(3, 'Colouring neatly', '["3", "Colouring neatly", "colour inside lines with chosen colours and steady strokes", "colouring big outlined pictures", "outline pictures, thick crayons"]', '### Week 3 — Colouring neatly
- **Subtopics:** Good colouring; Pictures to colour.
- **Objectives:** pupils colour inside lines with chosen colours and steady strokes.
- **Activities:** colouring big outlined pictures.
- **Resources:** outline pictures, thick crayons.', 'TOPIC: Colouring neatly

Meaning: Colouring fills a picture with colour. Slow, steady strokes keep colour inside the lines.

Good colouring:
1. Hold the crayon well.
2. Colour in one direction with small strokes.
3. Stay inside the lines as much as possible.
4. Choose colours that fit: green leaves, blue sky.

Pictures to colour:
1. A mango and an orange.
2. A hen and a goat.
3. The Nigerian flag: green, white, green.'),
(4, 'Tearing, cutting safety and pasting collage', '["4", "Tearing, cutting safety and pasting collage", "tear paper, use safety scissors with supervision and paste a collage", "paper tearing and pasting collage", "coloured paper, glue, safety scissors (supervised)"]', '### Week 4 — Tearing, cutting safety and pasting collage
- **Subtopics:** Making a collage; Safety.
- **Objectives:** pupils tear paper, use safety scissors with supervision and paste a collage.
- **Activities:** paper tearing and pasting collage.
- **Resources:** coloured paper, glue, safety scissors (supervised).', 'TOPIC: Tearing, cutting safety and pasting collage

Meaning: A collage is a picture made by pasting pieces of paper or cloth together.

Making a collage:
1. Tear paper into small pieces.
2. Spread a little glue.
3. Paste pieces inside the picture shape.
4. Press gently and let it dry.

Safety:
1. Scissors are used only with an adult watching.
2. Carry scissors closed, pointing down.
3. Glue is not food; wash hands after.'),
(5, 'Moulding with clay and play dough', '["5", "Moulding with clay and play dough", "roll, pinch and join clay to make simple objects", "moulding balls, snakes, pots and animals", "clay/play dough, boards"]', '### Week 5 — Moulding with clay and play dough
- **Subtopics:** Moulding skills; Things to mould.
- **Objectives:** pupils roll, pinch and join clay to make simple objects.
- **Activities:** moulding balls, snakes, pots and animals.
- **Resources:** clay/play dough, boards.', 'TOPIC: Moulding with clay and play dough

Meaning: Moulding means shaping soft clay with the hands. Potters mould clay pots in many Nigerian towns.

Moulding skills:
1. Roll a ball between the palms.
2. Roll a long snake on the board.
3. Pinch a pot shape with thumbs.
4. Join pieces with a little water or pressure.

Things to mould:
1. A small pot and a cup.
2. A mango, orange and banana.
3. A hen, goat or fish.
4. Clay is not food; an adult watches moulding and hands are washed after.'),
(6, 'Music: singing and Nigerian instruments', '["6", "Music: singing and Nigerian instruments", "sing call-and-response songs and name drum, shekere and agogo", "singing with clapping; instrument exploration", "drum, shekere, agogo, sticks"]', '### Week 6 — Music: singing and Nigerian instruments
- **Subtopics:** Instruments; Making music.
- **Objectives:** pupils sing call-and-response songs and name drum, shekere and agogo.
- **Activities:** singing with clapping; instrument exploration.
- **Resources:** drum, shekere, agogo, sticks.', 'TOPIC: Music: singing and Nigerian instruments

Meaning: Music is sound arranged to sing, clap and dance to. Nigerian music uses drums, shakers and bells.

Instruments:
1. Drum (ìlù) — beaten with hands or sticks.
2. Shekere — shaken; beads rattle on a gourd.
3. Agogo — metal bell struck with a stick.
4. Clapping hands is also music.

Making music:
1. Sing loudly and softly.
2. Clap fast and slow with the beat.
3. Start and stop with the music.'),
(7, 'Dance and movement to music', '["7", "Dance and movement to music", "move the body in time to music: step, sway, turn and freeze", "dance-and-freeze game", "music player/drum"]', '### Week 7 — Dance and movement to music
- **Subtopics:** Dance movements; Dance manners.
- **Objectives:** pupils move the body in time to music: step, sway, turn and freeze.
- **Activities:** dance-and-freeze game.
- **Resources:** music player/drum.', 'TOPIC: Dance and movement to music

Meaning: Dance is moving the body to music. Dancers listen to the beat and move together.

Dance movements:
1. Step side to side.
2. Sway arms like palm trees in wind.
3. Turn round slowly.
4. Freeze still when the music stops.

Dance manners:
1. Give friends space to move.
2. Watch where your feet and arms go.
3. Smile and enjoy the music.'),
(8, 'Pretend play and simple drama', '["8", "Pretend play and simple drama", "act out market, home and helper scenes with voices and actions", "pretend market and family role-play", "props: baskets, toy goods, caps, scarves"]', '### Week 8 — Pretend play and simple drama
- **Subtopics:** Scenes to act; Good acting.
- **Objectives:** pupils act out market, home and helper scenes with voices and actions.
- **Activities:** pretend market and family role-play.
- **Resources:** props: baskets, toy goods, caps, scarves.', 'TOPIC: Pretend play and simple drama

Meaning: Drama is pretending to be someone else in a story. Actors use voices, faces and body movements.

Scenes to act:
1. Buying and selling in the market.
2. Mummy, daddy and baby at home.
3. Doctor caring for a patient.
4. Teacher and pupils in class.

Good acting:
1. Speak clearly so friends can hear.
2. Take turns; let others act too.
3. Props are handled gently.'),
(9, 'Patterns in cloth and threading beads', '["9", "Patterns in cloth and threading beads", "copy cloth patterns and thread beads in a repeating pattern", "Ankara pattern spotting; bead threading", "Ankara pieces, large beads, strings"]', '### Week 9 — Patterns in cloth and threading beads
- **Subtopics:** Cloth patterns; Threading.
- **Objectives:** pupils copy cloth patterns and thread beads in a repeating pattern.
- **Activities:** Ankara pattern spotting; bead threading.
- **Resources:** Ankara pieces, large beads, strings.', 'TOPIC: Patterns in cloth and threading beads

Meaning: Nigerian cloth like Ankara and aso-oke carries bold repeating patterns and colours.

Cloth patterns:
1. Shapes and colours repeat across the cloth.
2. Aso-oke is woven in strips with stripes.
3. Adire cloth has dyed patterns.

Threading:
1. Thread large beads on a string.
2. Repeat a pattern: red, blue, red, blue.
3. Tie or knot the ends with adult help.
4. Beads are not food; keep them out of the mouth.'),
(10, 'Revision: art and music show', '["10", "Revision: art and music show", "show drawings, collage, moulding, songs and dance from the term", "class exhibition and performance circle", "term artworks, instruments"]', '### Week 10 — Revision: art and music show
- **Subtopics:** Our work; Showing work.
- **Objectives:** pupils show drawings, collage, moulding, songs and dance from the term.
- **Activities:** class exhibition and performance circle.
- **Resources:** term artworks, instruments.', 'TOPIC: Revision: art and music show

Meaning: A show shares our art and music with friends and family.

Our work:
1. Drawings and colouring.
2. Paper collage and clay moulding.
3. Songs, instruments and dance.
4. Pretend-play scenes.

Showing work:
1. Say the name of my work.
2. Clap for friends'' work.
3. Handle artworks gently.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'cultural-creative-arts', 'Cultural and Creative Arts', 'cca', 10, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Colours all around us', '["1", "Colours all around us", "name colours and mix two colours in play", "colour hunt, finger-paint mixing (washable)", "colour cards, washable paints, aprons"]', '### Week 1 — Colours all around us
- **Subtopics:** colours we know; mixing colours.
- **Objectives:** pupils can name colours and mix two colours in play.
- **Activities:** colour hunt, finger-paint mixing (washable).
- **Resources:** colour cards, washable paints, aprons.', 'TOPIC: Colours all around us

Meaning: Colours make our world beautiful. Red, blue and yellow are primary colours.

Colours We Know:
1. red, blue, yellow, green
2. orange, purple, black, white, brown

Mixing Colours:
1. Blue and yellow make green.
2. Red and yellow make orange.
3. Red and blue make purple.
4. Wash hands after painting. Do not put paint in the mouth.'),
(2, 'Drawing myself and my family', '["2", "Drawing myself and my family", "draw people with head, body, arms and legs", "draw-and-tell, family drawing", "crayons, drawing paper"]', '### Week 2 — Drawing myself and my family
- **Subtopics:** drawing a person; my family picture.
- **Objectives:** pupils can draw people with head, body, arms and legs.
- **Activities:** draw-and-tell, family drawing.
- **Resources:** crayons, drawing paper.', 'TOPIC: Drawing myself and my family

Meaning: Drawing is making pictures with lines and colours.

Drawing a Person:
1. Round head with eyes, nose and mouth
2. Body, two arms and two legs
3. Hair and clothes in bright colours

My Family Picture:
1. Draw father, mother, brother, sister and me.
2. Tell the class about my picture.'),
(3, 'Shapes and patterns in art', '["3", "Shapes and patterns in art", "make pictures and patterns from shapes and bottle tops", "shape stamping/printing, large bottle-top patterns (adult-supervised)", "shape cut-outs, bottle tops, paint, paper"]', '### Week 3 — Shapes and patterns in art
- **Subtopics:** shape pictures; patterns.
- **Objectives:** pupils can make pictures and patterns from shapes and bottle tops.
- **Activities:** shape stamping/printing, large bottle-top patterns (adult-supervised).
- **Resources:** shape cut-outs, bottle tops, paint, paper.', 'TOPIC: Shapes and patterns in art

Meaning: Shapes and patterns are in our clothes, mats, buildings and art.

Shape Pictures:
1. Circle sun, square house, triangle roof
2. Rectangle door and windows

Patterns:
1. Repeat: circle, square, circle, square.
2. Repeat colours: red, yellow, red, yellow.
3. Ankara cloth has beautiful repeating patterns.
4. Use large bottle tops only. Nothing goes in the mouth.'),
(4, 'Paper tearing, pasting and collage', '["4", "Paper tearing, pasting and collage", "tear paper safely and paste a collage picture", "torn-paper collage of fruit, tree or fish", "coloured paper, glue sticks, card"]', '### Week 4 — Paper tearing, pasting and collage
- **Subtopics:** making a collage; care rules.
- **Objectives:** pupils can tear paper safely and paste a collage picture.
- **Activities:** torn-paper collage of fruit, tree or fish.
- **Resources:** coloured paper, glue sticks, card.', 'TOPIC: Paper tearing, pasting and collage

Meaning: Collage is a picture made by pasting pieces of paper or cloth together.

Making a Collage:
1. Tear paper into small pieces.
2. Put a little glue on each piece.
3. Paste pieces inside the picture shape.
4. Press gently and let it dry.

Care Rules:
1. Glue is not food. Do not put glue in the mouth.
2. Wash hands after pasting.
3. Put waste paper in the bin.'),
(5, 'Modelling with clay', '["5", "Modelling with clay", "roll, squeeze and shape clay/plasticine into simple forms", "clay modelling: ball, snake, cup, fruit", "clay or plasticine, boards, aprons"]', '### Week 5 — Modelling with clay
- **Subtopics:** shaping clay; care rules.
- **Objectives:** pupils can roll, squeeze and shape clay/plasticine into simple forms.
- **Activities:** clay modelling: ball, snake, cup, fruit.
- **Resources:** clay or plasticine, boards, aprons.', 'TOPIC: Modelling with clay

Meaning: Modelling is shaping soft material with our hands to make things.

Shaping Clay:
1. Roll a ball. Roll a long snake.
2. Pinch a small cup or bowl.
3. Make a mango, orange or egg shape.

Care Rules:
1. Clay is not food. Do not put clay in the mouth.
2. Wash hands before and after modelling.
3. Keep clay in its container so it stays soft.'),
(6, 'Music: singing, clapping and simple instruments', '["6", "Music: singing, clapping and simple instruments", "sing together, clap rhythm and play shakers and drum", "call-and-response singing, shaker and drum play", "bottle-top shakers, small drum, sticks"]', '### Week 6 — Music: singing, clapping and simple instruments
- **Subtopics:** making music; listening well.
- **Objectives:** pupils can sing together, clap rhythm and play shakers and drum.
- **Activities:** call-and-response singing, shaker and drum play.
- **Resources:** bottle-top shakers, small drum, sticks.', 'TOPIC: Music: singing, clapping and simple instruments

Meaning: Music is singing and sounds made in rhythm. Instruments help us keep the beat.

Making Music:
1. Sing with a clear, happy voice.
2. Clap on the beat.
3. Shake the shaker gently. Tap the drum softly.

Listening Well:
1. Listen first, then join in.
2. Play softly when the teacher signals.
3. Take turns with instruments.'),
(7, 'Cultural dance steps', '["7", "Cultural dance steps", "copy simple dance steps respectfully and move in a circle", "circle dance, step-and-clap patterns", "drum/clapping, open space"]', '### Week 7 — Cultural dance steps
- **Subtopics:** simple dance steps; respect in dance.
- **Objectives:** pupils can copy simple dance steps respectfully and move in a circle.
- **Activities:** circle dance, step-and-clap patterns.
- **Resources:** drum/clapping, open space.', 'TOPIC: Cultural dance steps

Meaning: Dance is moving the body to music. Every culture in Nigeria has its own dances and dress.

Simple Dance Steps:
1. Step right, step left, clap.
2. Turn slowly in a circle.
3. Sway arms like a tree in the wind.

Respect in Dance:
1. Dance in my own space. Do not push.
2. Respect every culture''s dance and dress.
3. Stop and sit when music ends.'),
(8, 'Drama and role-play: at the market', '["8", "Drama and role-play: at the market", "act out buying and selling with polite words", "market role-play with play money and food items", "play food items, baskets, play money cards"]', '### Week 8 — Drama and role-play: at the market
- **Subtopics:** at the market; acting well.
- **Objectives:** pupils can act out buying and selling with polite words.
- **Activities:** market role-play with play money and food items.
- **Resources:** play food items, baskets, play money cards.', 'TOPIC: Drama and role-play: at the market

Meaning: Drama is acting a story or real-life event. Role-play helps us practise talking and manners.

At the Market:
1. Trader: Good morning! Buy fresh oranges!
2. Buyer: Good morning. Please, how much?
3. Trader: Thank you. Come again!

Acting Well:
1. Speak clearly so friends can hear.
2. Take turns being trader and buyer.
3. Use polite words: please and thank you.'),
(9, 'Making a card and stringing beads', '["9", "Making a card and stringing beads", "decorate a card and string beads in a pattern", "card decorating, bead stringing (large beads, adult-supervised)", "card, crayons, large beads, thick string"]', '### Week 9 — Making a card and stringing beads
- **Subtopics:** making a card; stringing beads.
- **Objectives:** pupils can decorate a card and string beads in a pattern.
- **Activities:** card decorating, bead stringing (large beads, adult-supervised).
- **Resources:** card, crayons, large beads, thick string.', 'TOPIC: Making a card and stringing beads

Meaning: Handmade things are gifts we make with our own hands for people we love.

Making a Card:
1. Fold the card in half.
2. Draw flowers, hearts or shapes.
3. Write or copy: Thank you. / I love you.

Stringing Beads:
1. String large beads in a colour pattern.
2. Pattern: red, white, red, white.
3. Beads are not food. Keep beads away from the mouth.'),
(10, 'Our art exhibition and revision', '["10", "Our art exhibition and revision", "show artwork, sing and dance for the class", "class exhibition, favourite song and dance", "term artwork, shakers, drum"]', '### Week 10 — Our art exhibition and revision
- **Subtopics:** showing our work; ready for nursery 2.
- **Objectives:** pupils can show artwork, sing and dance for the class.
- **Activities:** class exhibition, favourite song and dance.
- **Resources:** term artwork, shakers, drum.', 'TOPIC: Our art exhibition and revision

Meaning: An exhibition is showing our work to others so they can enjoy it.

Showing Our Work:
1. Hold my picture up and say its name.
2. Say the colours and shapes I used.
3. Clap for my friends'' work.

Ready for Nursery 2:
1. I know colours and can mix new colours.
2. I can draw, paste, model, sing and dance.
3. I respect our cultures and my friends'' work.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'cultural-creative-arts' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('creche', 'english-language-play', 'English — Language Play', 'english', 1, true, '["Week", "Topic", "Words / play focus", "Things for play"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Hello! My Name', '["1", "Hello! My Name", "hello, bye-bye, my name is…", "soft ball, name cards with photos (adult use)"]', '### Week 1 — Hello! My Name
- **Words / play focus:** hello, bye-bye, my name is….
- **Words we say:** Hello; Good morning; Bye-bye; My name is Ade. My name is Bisi. My name is Musa.
- **Sounds and play:** We wave and say hello; We roll a soft ball and say a name; We sing a hello song; We listen when a friend says a name; The grown-up says each child''s own name; a child joins in with a wave, a smile or a sound — no child is made to speak.
- **Things for play:** soft ball, name cards with photos (adult use).', '**TOPIC:** Hello! My Name

**Meaning:** Greeting words help us talk to people. Our name is the word people call us.

#### Words we say
1. Hello.
2. Good morning.
3. Bye-bye.
4. My name is Ade. My name is Bisi. My name is Musa.

#### Sounds and play
1. We wave and say hello.
2. We roll a soft ball and say a name.
3. We sing a hello song.
4. We listen when a friend says a name.
5. The grown-up says each child''s own name; a child joins in with a wave, a smile or a sound — no child is made to speak.'),
(2, 'My Body Words', '["2", "My Body Words", "head, eyes, nose, mouth, ears, hands, feet", "mirror, big doll or teddy"]', '### Week 2 — My Body Words
- **Words / play focus:** head, eyes, nose, mouth, ears, hands, feet.
- **Parts of my body:** Head and hair; Eyes, nose and mouth; Ears; Hands and feet.
- **Point and say:** Touch your head; Touch your nose; Clap your hands; Stamp your feet gently.
- **Things for play:** mirror, big doll or teddy.', '**TOPIC:** My Body Words

**Meaning:** Our body has many parts. We can point to each part and say its name.

#### Parts of my body
1. Head and hair.
2. Eyes, nose and mouth.
3. Ears.
4. Hands and feet.

#### Point and say
1. Touch your head.
2. Touch your nose.
3. Clap your hands.
4. Stamp your feet gently.'),
(3, 'My Family Words', '["3", "My Family Words", "mummy, daddy, baby, brother, sister, grandma, grandpa", "family pictures, dolls"]', '### Week 3 — My Family Words
- **Words / play focus:** mummy, daddy, baby, brother, sister, grandma, grandpa.
- **People in my family:** Mummy and Daddy; Baby; Brother and sister; Grandma and Grandpa.
- **Family play:** We rock the baby doll gently; We wave to Mummy and Daddy; We say the family words in a song; We use each child''s own family pictures; grandma, auntie, uncle or whoever cares for the child is family too.
- **Things for play:** family pictures, dolls.', '**TOPIC:** My Family Words

**Meaning:** A family is the people who love and care for us at home.

#### People in my family
1. Mummy and Daddy.
2. Baby.
3. Brother and sister.
4. Grandma and Grandpa.

#### Family play
1. We rock the baby doll gently.
2. We wave to Mummy and Daddy.
3. We say the family words in a song.
4. We use each child''s own family pictures; grandma, auntie, uncle or whoever cares for the child is family too.'),
(4, 'Animal Sounds', '["4", "Animal Sounds", "dog, cat, goat, hen, cow, duck", "animal picture cards, toy animals"]', '### Week 4 — Animal Sounds
- **Words / play focus:** dog, cat, goat, hen, cow, duck.
- **Animals and sounds:** Dog — woof, woof; Cat — meow; Goat — maa, maa; Hen — cluck, cluck; Cow — moo; Duck — quack, quack.
- **Animal play:** We point to the animal picture; We make the animal sound; We move like a hen, a goat or a duck.
- **Things for play:** animal picture cards, toy animals.', '**TOPIC:** Animal Sounds

**Meaning:** Animals make different sounds. We can listen, look and copy the sounds in play.

#### Animals and sounds
1. Dog — woof, woof.
2. Cat — meow.
3. Goat — maa, maa.
4. Hen — cluck, cluck.
5. Cow — moo.
6. Duck — quack, quack.

#### Animal play
1. We point to the animal picture.
2. We make the animal sound.
3. We move like a hen, a goat or a duck.'),
(5, 'Food Words', '["5", "Food Words", "rice, yam, banana, orange, mango, pawpaw, water, milk", "picture cards, play food, real fruit to look at and touch"]', '### Week 5 — Food Words
- **Words / play focus:** rice, yam, banana, orange, mango, pawpaw, water, milk.
- **Foods we know:** Rice and yam; Banana and orange; Mango and pawpaw; Water and milk.
- **Food play:** We point to the food picture; We say, “I like banana.”; We pretend to eat with a spoon; We wash hands before real food; A grown-up cuts real fruit into small pieces, keeps it off the floor, and checks with parents about allergies before any tasting.
- **Things for play:** picture cards, play food, real fruit to look at and touch.', '**TOPIC:** Food Words

**Meaning:** Food helps us grow strong. We eat food and drink clean water every day.

#### Foods we know
1. Rice and yam.
2. Banana and orange.
3. Mango and pawpaw.
4. Water and milk.

#### Food play
1. We point to the food picture.
2. We say, “I like banana.”
3. We pretend to eat with a spoon.
4. We wash hands before real food.
5. A grown-up cuts real fruit into small pieces, keeps it off the floor, and checks with parents about allergies before any tasting.'),
(6, 'Colour Words', '["6", "Colour Words", "red, blue, yellow, green", "big colour cards, soft balls, cloth pieces"]', '### Week 6 — Colour Words
- **Words / play focus:** red, blue, yellow, green.
- **Colours we see:** Red — a red ball; Blue — a blue cup; Yellow — a yellow banana; Green — a green leaf.
- **Colour play:** We find something red; We hold up the blue card; We sort soft balls by colour; We sing a colour song.
- **Things for play:** big colour cards, soft balls, cloth pieces.', '**TOPIC:** Colour Words

**Meaning:** Colours are all around us. A leaf is green. A ripe banana is yellow.

#### Colours we see
1. Red — a red ball.
2. Blue — a blue cup.
3. Yellow — a yellow banana.
4. Green — a green leaf.

#### Colour play
1. We find something red.
2. We hold up the blue card.
3. We sort soft balls by colour.
4. We sing a colour song.'),
(7, 'Big, Small, Up, Down', '["7", "Big, Small, Up, Down", "big, small, up, down, in, out", "big and small soft balls, a box, a basket"]', '### Week 7 — Big, Small, Up, Down
- **Words / play focus:** big, small, up, down, in, out.
- **Opposite words:** Big ball, small ball; Hands up, hands down; Ball in the box; Ball out of the box.
- **Word play:** We stretch up tall; We crouch down small; We put toys in the basket; We take toys out of the basket.
- **Things for play:** big and small soft balls, a box, a basket.', '**TOPIC:** Big, Small, Up, Down

**Meaning:** Some things are big and some are small. Things can go up, down, in and out.

#### Opposite words
1. Big ball, small ball.
2. Hands up, hands down.
3. Ball in the box.
4. Ball out of the box.

#### Word play
1. We stretch up tall.
2. We crouch down small.
3. We put toys in the basket.
4. We take toys out of the basket.'),
(8, 'Action Words', '["8", "Action Words", "clap, jump, sit, stand, walk, dance, eat, drink, sleep", "drum or shaker, mats"]', '### Week 8 — Action Words
- **Words / play focus:** clap, jump, sit, stand, walk, dance, eat, drink, sleep.
- **Actions we do:** Clap and dance; Sit and stand; Walk and jump; Eat, drink and sleep.
- **Action play:** We copy the action word; We do the action slowly, then fast; We pretend to sleep, then wake up.
- **Things for play:** drum or shaker, mats.', '**TOPIC:** Action Words

**Meaning:** Action words tell what we do. We clap, we dance, we eat and we sleep.

#### Actions we do
1. Clap and dance.
2. Sit and stand.
3. Walk and jump.
4. Eat, drink and sleep.

#### Action play
1. We copy the action word.
2. We do the action slowly, then fast.
3. We pretend to sleep, then wake up.'),
(9, 'Things Around Us', '["9", "Things Around Us", "cup, plate, spoon, bag, chair, ball, book, shoe", "real safe objects, picture cards"]', '### Week 9 — Things Around Us
- **Words / play focus:** cup, plate, spoon, bag, chair, ball, book, shoe.
- **Things we use:** Cup, plate and spoon; Bag and shoe; Chair and table; Ball and book.
- **Naming play:** We point to the cup; We find the bag; We put the spoon on the plate; We look at pictures and say the names.
- **Things for play:** real safe objects, picture cards.', '**TOPIC:** Things Around Us

**Meaning:** We use many things at home and at school. Each thing has a name.

#### Things we use
1. Cup, plate and spoon.
2. Bag and shoe.
3. Chair and table.
4. Ball and book.

#### Naming play
1. We point to the cup.
2. We find the bag.
3. We put the spoon on the plate.
4. We look at pictures and say the names.'),
(10, 'Sounds and Words Play Again', '["10", "Sounds and Words Play Again", "hello, body, family, animal, food, colour and action words", "all the term''s picture cards and soft toys"]', '### Week 10 — Sounds and Words Play Again
- **Words / play focus:** hello, body, family, animal, food, colour and action words.
- **Words we remember:** Hello and bye-bye; Head, eyes, nose and mouth; Animal sounds; Red, blue, yellow and green.
- **Favourite word games:** We sing our favourite songs; We point to pictures and say names; We clap, jump and dance to action words.
- **Things for play:** all the term''s picture cards and soft toys.', '**TOPIC:** Sounds and Words Play Again

**Meaning:** We play with all our words again. We listen, point, sing and say the words we know.

#### Words we remember
1. Hello and bye-bye.
2. Head, eyes, nose and mouth.
3. Animal sounds.
4. Red, blue, yellow and green.

#### Favourite word games
1. We sing our favourite songs.
2. We point to pictures and say names.
3. We clap, jump and dance to action words.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'creche' and s.subject_key = 'english-language-play' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'english-skill', 'English Skill', 'english', 1, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Greetings and My Name', '["1", "Greetings and My Name", "say hello, good morning and own name", "greeting circle, name-song game, puppet greetings, finding own name card, finding own name card, finding own name card, finding own name card, finding own name card", "name cards, puppet"]', '### Week 1 — Greetings and My Name
- **Focus:** A greeting is a kind word we say when we meet people. My name is the word people call me.
- **Children will be able to:** say hello, good morning and own name.
- **Play activities:** greeting circle, name-song game, puppet greetings, finding own name card, finding own name card, finding own name card, finding own name card, finding own name card.
- **Resources:** name cards, puppet.', 'TOPIC: Greetings and My Name

Meaning: A greeting is a kind word we say when we meet people. My name is the word people call me.

Words We Say:
1. Hello.
2. Good morning.
3. Good afternoon.
4. My name is ____.
5. I am in KG1.

Kind Greetings:
1. We smile when we greet.
2. We look at the person.
3. In Yoruba we say: Ẹ nlẹ́ (hello, with respect).
4. We answer when people greet us.'),
(2, 'Sounds Around Us', '["2", "Sounds Around Us", "listen to and name sounds at school and home", "listening walk, sound-matching game, copy-the-sound game", "bell, drum, bottle tops in a tin"]', '### Week 2 — Sounds Around Us
- **Focus:** A sound is something we hear with our ears.
- **Children will be able to:** listen to and name sounds at school and home.
- **Play activities:** listening walk, sound-matching game, copy-the-sound game.
- **Resources:** bell, drum, bottle tops in a tin.', 'TOPIC: Sounds Around Us

Meaning: A sound is something we hear with our ears.

Sounds We Hear:
1. A bell rings: ding, ding.
2. A drum beats: gbam, gbam.
3. A cock (àkùkọ) crows: kokoroko. A hen (adìyẹ) says: cluck, cluck.
4. Rain falls: pa, pa, pa.
5. A car horn says: pim, pim.

Listening Words:
1. Loud means a big sound.
2. Soft means a small sound.
3. Quiet means no sound.
4. We listen with our ears.'),
(3, 'Letter Sounds a, b, c', '["3", "Letter Sounds a, b, c", "say the sounds a, b, c and name a picture for each", "sound songs, picture-card matching, sound hunt in class", "letter cards a b c, picture cards"]', '### Week 3 — Letter Sounds a, b, c
- **Focus:** A letter sound is the sound a letter makes when we say it.
- **Children will be able to:** say the sounds a, b, c and name a picture for each.
- **Play activities:** sound songs, picture-card matching, sound hunt in class.
- **Resources:** letter cards a b c, picture cards.', 'TOPIC: Letter Sounds a, b, c

Meaning: A letter sound is the sound a letter makes when we say it.

The Sounds:
1. a says "a" — apple.
2. b says "b" — ball. Bọ́ọ̀lù is ball.
3. c says "k" — cat. Cat is ológbò.
4. Àgbàdo is a Yoruba word. It means maize.

Words That Start With the Sounds:
1. a: apple, ant, axe.
2. b: ball, bag, banana (ọ̀gẹ̀dẹ̀).
3. c: cat, cup, cap (fìlà).'),
(4, 'Letter Sounds d, e, f', '["4", "Letter Sounds d, e, f", "say the sounds d, e, f and name a picture for each", "sound songs, picture-card matching, action words (dance, eat)", "letter cards d e f, picture cards"]', '### Week 4 — Letter Sounds d, e, f
- **Focus:** A letter sound is the sound a letter makes when we say it.
- **Children will be able to:** say the sounds d, e, f and name a picture for each.
- **Play activities:** sound songs, picture-card matching, action words (dance, eat).
- **Resources:** letter cards d e f, picture cards.', 'TOPIC: Letter Sounds d, e, f

Meaning: A letter sound is the sound a letter makes when we say it.

The Sounds:
1. d says "d" — dog. Dog is ajá.
2. e says "e" — egg. Egg is ẹyin.
3. f says "f" — fish. Fish is ẹja.

Words That Start With the Sounds:
1. d: dog, door, drum (ìlù).
2. e: egg, elephant (erin), elbow.
3. f: fish, fan, fufu.'),
(5, 'Naming Colours', '["5", "Naming Colours", "name red, blue, yellow and green", "colour hunt, sorting bottle tops, colour song", "colour cards, bottle tops, cloth pieces"]', '### Week 5 — Naming Colours
- **Focus:** A colour is how a thing looks, like red or blue.
- **Children will be able to:** name red, blue, yellow and green.
- **Play activities:** colour hunt, sorting bottle tops, colour song.
- **Resources:** colour cards, bottle tops, cloth pieces.', 'TOPIC: Naming Colours

Meaning: A colour is how a thing looks, like red or blue.

Colours Around Us:
1. Red — ripe tomato, red hibiscus flower (òdòdó).
2. Blue — the sky on a sunny day.
3. Yellow — ripe pawpaw and banana.
4. Green — leaves and grass.

Colour Words in Yoruba:
1. Red is pupa.
2. Blue is àwọ̀ ojú ọ̀run — the colour of the sky. Búlùú is a borrowed word.
3. Yellow is yẹ́lò — a borrowed word.
4. Green is àwọ̀ ewé — the colour of leaves.'),
(6, 'My Family Words', '["6", "My Family Words", "name father, mother, brother, sister and baby", "family picture talk, doll play, family song", "family picture cards, dolls"]', '### Week 6 — My Family Words
- **Focus:** A family is the people who love us and care for us.
- **Children will be able to:** name father, mother, brother, sister and baby.
- **Play activities:** family picture talk, doll play, family song.
- **Resources:** family picture cards, dolls.', 'TOPIC: My Family Words

Meaning: A family is the people who love us and care for us.

People in My Family:
1. Father — bàbá.
2. Mother — ìyá.
3. Brother — ọmọkùnrin. Sister — ọmọbìnrin.
4. Ẹ̀gbọ́n means an elder brother or sister. Àbúrò means a younger brother or sister.
5. Baby — ọmọ-ọwọ́.

Words We Say:
1. This is my mother.
2. This is my father.
3. I love my family.
4. My family loves me.'),
(7, 'Action Words', '["7", "Action Words", "say and do run, jump, clap, sit, stand and dance", "action games, copy-me game, action picture cards", "action picture cards, drum"]', '### Week 7 — Action Words
- **Focus:** An action word tells us what a person is doing.
- **Children will be able to:** say and do run, jump, clap, sit, stand and dance.
- **Play activities:** action games, copy-me game, action picture cards.
- **Resources:** action picture cards, drum.', 'TOPIC: Action Words

Meaning: An action word tells us what a person is doing.

Action Words:
1. Run — sáré.
2. Jump — fò.
3. Clap — pàtẹ́wọ́.
4. Sit — jókòó.
5. Stand — dúró.
6. Dance — jó.

Sentences:
1. I can run.
2. I can jump.
3. I can clap my hands.
4. I can dance.'),
(8, 'Listening to a Story', '["8", "Listening to a Story", "listen to a short story and answer who and what", "story time with pictures, who/what question game, draw one part", "story picture cards"]', '### Week 8 — Listening to a Story
- **Focus:** A story tells us about people or animals and what happened to them.
- **Children will be able to:** listen to a short story and answer who and what.
- **Play activities:** story time with pictures, who/what question game, draw one part.
- **Resources:** story picture cards.', 'TOPIC: Listening to a Story

Meaning: A story tells us about people or animals and what happened to them.

Story Words:
1. Who — the person or animal in the story.
2. What — the thing that happened.
3. First — what happened at the start.
4. Last — what happened at the end.

A Short Story: Tortoise and the Drum:
1. Ìjàpá the tortoise found a drum.
2. Ìjàpá beat the drum: gbam, gbam.
3. All the animals danced.
4. Ìjàpá shared the drum. Everyone was happy.
5. This is a new Ìjàpá story made for our class.'),
(9, 'Opposite Words', '["9", "Opposite Words", "say big/small, up/down and in/out with objects", "big-small sorting, up-down action game, in-out box game", "big and small balls, box, cups"]', '### Week 9 — Opposite Words
- **Focus:** Opposite words are words that mean the reverse of each other.
- **Children will be able to:** say big/small, up/down and in/out with objects.
- **Play activities:** big-small sorting, up-down action game, in-out box game.
- **Resources:** big and small balls, box, cups.', 'TOPIC: Opposite Words

Meaning: Opposite words are words that mean the reverse of each other.

Opposites:
1. Big and small — a big ball, a small ball.
2. Up and down — hands up, hands down.
3. In and out — ball in the box, ball out of the box.
4. Open and close — open the door, close the door.
5. On, under and behind — cup on the table, ball under the chair, bag behind the door.

Sentences:
1. The elephant (erin) is big.
2. The ant is small.
3. The sun is up in the sky.
4. The ball is in the box.'),
(10, 'Revision: Words and Sounds', '["10", "Revision: Words and Sounds", "say greetings, sounds a–f, colours, family and action words in games", "station games: sound cards, colour hunt, action game, story pictures", "all term cards and objects"]', '### Week 10 — Revision: Words and Sounds
- **Focus:** Revision means learning again what we learned, so we remember it well.
- **Children will be able to:** say greetings, sounds a–f, colours, family and action words in games.
- **Play activities:** station games: sound cards, colour hunt, action game, story pictures.
- **Resources:** all term cards and objects.', 'TOPIC: Revision: Words and Sounds

Meaning: Revision means learning again what we learned, so we remember it well.

Things We Learned:
1. We greet: Hello. Good morning. My name is ____.
2. Sounds: a apple, b ball, c cat, d dog, e egg, f fish.
3. Colours: red, blue, yellow, green.
4. Family: father, mother, brother, sister, baby.
5. Actions: run, jump, clap, sit, stand, dance.
6. Opposites: big/small, up/down, in/out.

Words to Remember:
1. We listen with our ears.
2. We speak kindly to people.
3. Stories have a first part and a last part.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'english-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'english-skill', 'English Skill', 'english', 1, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · English Skill. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Vowel sounds a, e, i, o, u', '["1", "Vowel sounds a, e, i, o, u", "say the five short vowel sounds and match each to a picture word", "sound-and-picture matching game; mouth-shape mirror play", "letter cards a e i o u, picture cards (apple, egg, insect, orange, umbrella)"]', '### Week 1 — Vowel sounds a, e, i, o, u
- **Subtopics:** The five vowel sounds; Words around us; Good listening.
- **Objectives:** pupils say the five short vowel sounds and match each to a picture word.
- **Activities:** sound-and-picture matching game; mouth-shape mirror play.
- **Resources:** letter cards a e i o u, picture cards (apple, egg, insect, orange, umbrella).', 'TOPIC: Vowel sounds a, e, i, o, u

Meaning: A vowel sound is one of the five special letter sounds a, e, i, o, u. Every word needs a vowel sound.

The five vowel sounds:
1. a says /a/ as in apple and ant.
2. e says /e/ as in egg and elephant.
3. i says /i/ as in insect and ink.
4. o says /o/ as in orange and ox.
5. u says /u/ as in umbrella and up.

Words around us:
1. a — akara, apple, ant.
2. e — egg, elephant, elbow.
3. i — insect, ink, igloo picture.
4. o — orange, okra, onion.
5. u — umbrella, uniform, up.

Good listening:
1. Sounds are heard with the ears.
2. The mouth opens in a different shape for each vowel sound.
3. A word is made by joining sounds together.'),
(2, 'Letter sounds b, c, d, f, g', '["2", "Letter sounds b, c, d, f, g", "say b, c, d, f, g sounds and name a word for each", "sound hunt with objects in a feely bag", "letter cards, ball, cup, drum picture, fish picture, goat picture"]', '### Week 2 — Letter sounds b, c, d, f, g
- **Subtopics:** Sounds and words; First sound.
- **Objectives:** pupils say b, c, d, f, g sounds and name a word for each.
- **Activities:** sound hunt with objects in a feely bag.
- **Resources:** letter cards, ball, cup, drum picture, fish picture, goat picture.', 'TOPIC: Letter sounds b, c, d, f, g

Meaning: A letter sound is the sound a letter makes in a word. The letter b says /b/ in ball.

Sounds and words:
1. b says /b/ — ball, bag, banana, bread.
2. c says /k/ — cup, cap, cat, cow.
3. d says /d/ — dog, drum, door, duck.
4. f says /f/ — fish, fan, foot, fufu.
5. g says /g/ — goat, gate, girl, garri.

First sound:
1. Ball starts with the /b/ sound.
2. Cup starts with the /k/ sound.
3. Dog starts with the /d/ sound.
4. Fish starts with the /f/ sound.
5. Goat starts with the /g/ sound.'),
(3, 'Letter sounds h, j, k, l, m', '["3", "Letter sounds h, j, k, l, m", "say h, j, k, l, m sounds and name a word for each", "sound corners: run to the letter you hear", "letter cards, hat, jug, kite picture, leaf, mango"]', '### Week 3 — Letter sounds h, j, k, l, m
- **Subtopics:** Sounds and words; First sound.
- **Objectives:** pupils say h, j, k, l, m sounds and name a word for each.
- **Activities:** sound corners: run to the letter you hear.
- **Resources:** letter cards, hat, jug, kite picture, leaf, mango.', 'TOPIC: Letter sounds h, j, k, l, m

Meaning: Letters h, j, k, l and m each make their own sound at the start of words.

Sounds and words:
1. h says /h/ — hat, hen, hand, house.
2. j says /j/ — jug, jam, jump, jelly.
3. k says /k/ — kite, key, king, kettle.
4. l says /l/ — leaf, leg, lion, lamp.
5. m says /m/ — mango, moon, milk, mat.

First sound:
1. Hat starts with the /h/ sound.
2. Jug starts with the /j/ sound.
3. Kite starts with the /k/ sound.
4. Leaf starts with the /l/ sound.
5. Mango starts with the /m/ sound.'),
(4, 'Letter sounds n, p, q, r, s', '["4", "Letter sounds n, p, q, r, s", "say n, p, q, r, s sounds and name a word for each", "sound bingo with picture cards", "letter cards, nose picture, pawpaw, queen picture, rat picture, sun picture"]', '### Week 4 — Letter sounds n, p, q, r, s
- **Subtopics:** Sounds and words; First sound.
- **Objectives:** pupils say n, p, q, r, s sounds and name a word for each.
- **Activities:** sound bingo with picture cards.
- **Resources:** letter cards, nose picture, pawpaw, queen picture, rat picture, sun picture.', 'TOPIC: Letter sounds n, p, q, r, s

Meaning: Letters n, p, q, r and s each make their own sound. The letter q usually walks with u, as in queen.

Sounds and words:
1. n says /n/ — nose, net, nut, nurse.
2. p says /p/ — pawpaw, pen, pot, pig.
3. q says /kw/ with u — queen, quiet, quilt.
4. r says /r/ — rat, rain, rice, ring.
5. s says /s/ — sun, snake, soap, school.

First sound:
1. Nose starts with the /n/ sound.
2. Pawpaw starts with the /p/ sound.
3. Queen starts with the /kw/ sound.
4. Rat starts with the /r/ sound.
5. Sun starts with the /s/ sound.'),
(5, 'Letter sounds t, v, w, x, y, z', '["5", "Letter sounds t, v, w, x, y, z", "say t, v, w, x, y, z sounds and name a word for each", "alphabet parade with letter cards", "letter cards, table picture, van picture, water, box, yam, zebra picture"]', '### Week 5 — Letter sounds t, v, w, x, y, z
- **Subtopics:** Sounds and words; The whole alphabet.
- **Objectives:** pupils say t, v, w, x, y, z sounds and name a word for each.
- **Activities:** alphabet parade with letter cards.
- **Resources:** letter cards, table picture, van picture, water, box, yam, zebra picture.', 'TOPIC: Letter sounds t, v, w, x, y, z

Meaning: Letters t, v, w, x, y and z finish the alphabet sounds. The letter x often says /ks/ at the end of a word, as in box.

Sounds and words:
1. t says /t/ — table, tap, ten, tortoise.
2. v says /v/ — van, vest, violin picture.
3. w says /w/ — water, wall, window, woman.
4. x says /ks/ at the end — box, fox, six.
5. y says /y/ — yam, yellow, yes, yo-yo.
6. z says /z/ — zebra, zip, zoo.

The whole alphabet:
1. The alphabet has 26 letters.
2. Letters a, e, i, o, u are vowel letters.
3. The other letters are consonant letters.'),
(6, 'Joining two sounds', '["6", "Joining two sounds", "blend a consonant and a vowel sound, like b-a = ba", "sound train game: join two letter cards and say the blend", "letter cards, picture cards"]', '### Week 6 — Joining two sounds
- **Subtopics:** Two sounds join; Hearing the join.
- **Objectives:** pupils blend a consonant and a vowel sound, like b-a = ba.
- **Activities:** sound train game: join two letter cards and say the blend.
- **Resources:** letter cards, picture cards.', 'TOPIC: Joining two sounds

Meaning: Blending means joining sounds together smoothly. The sounds /b/ and /a/ join to say ba.

Two sounds join:
1. b + a = ba, as in ball and bag.
2. m + a = ma, as in mango and mat.
3. t + a = ta, as in table and tap.
4. s + u = su, as in sun.
5. p + o = po, as in pot.
6. g + o = go, as in goat.

Hearing the join:
1. The first sound is said first.
2. The second sound follows without a stop.
3. Joined sounds start many words we know.'),
(7, 'Three-letter words with a and e', '["7", "Three-letter words with a and e", "read simple words like cat, bag, bed, pen by joining sounds", "word-building with letter cards and pictures", "letter cards, picture cards (cat, bag, man, bed, pen, hen)"]', '### Week 7 — Three-letter words with a and e
- **Subtopics:** Words with a; Words with e.
- **Objectives:** pupils read simple words like cat, bag, bed, pen by joining sounds.
- **Activities:** word-building with letter cards and pictures.
- **Resources:** letter cards, picture cards (cat, bag, man, bed, pen, hen).', 'TOPIC: Three-letter words with a and e

Meaning: A three-letter word can be read by joining its three sounds: c-a-t says cat.

Words with a:
1. c-a-t — cat.
2. b-a-g — bag.
3. m-a-n — man.
4. h-a-t — hat.
5. r-a-t — rat.
6. m-a-t — mat.

Words with e:
1. b-e-d — bed.
2. p-e-n — pen.
3. h-e-n — hen.
4. t-e-n — ten.
5. l-e-g — leg.
6. n-e-t — net.'),
(8, 'Three-letter words with i, o and u', '["8", "Three-letter words with i, o and u", "read simple words like pig, dog, cup by joining sounds", "read-and-match picture game", "letter cards, picture cards (pig, sit, dog, pot, cup, sun)"]', '### Week 8 — Three-letter words with i, o and u
- **Subtopics:** Words with i; Words with o; Words with u.
- **Objectives:** pupils read simple words like pig, dog, cup by joining sounds.
- **Activities:** read-and-match picture game.
- **Resources:** letter cards, picture cards (pig, sit, dog, pot, cup, sun).', 'TOPIC: Three-letter words with i, o and u

Meaning: Joining three sounds makes a word: p-i-g says pig, d-o-g says dog, c-u-p says cup.

Words with i:
1. p-i-g — pig.
2. s-i-t — sit.
3. b-i-g — big.
4. f-i-sh — fish is a longer word with sh.

Words with o:
1. d-o-g — dog.
2. p-o-t — pot.
3. t-o-p — top.
4. h-o-t — hot.

Words with u:
1. c-u-p — cup.
2. s-u-n — sun.
3. b-u-s — bus.
4. r-u-n — run.'),
(9, 'Little words we see often: I, am, a, the, my, is, we', '["9", "Little words we see often: I, am, a, the, my, is, we", "recognise seven little words and read a short sentence with support", "sentence building with word cards; shared reading chart", "word cards, sentence chart"]', '### Week 9 — Little words we see often: I, am, a, the, my, is, we
- **Subtopics:** Little words; Short sentences.
- **Objectives:** pupils recognise seven little words and read a short sentence with support.
- **Activities:** sentence building with word cards; shared reading chart.
- **Resources:** word cards, sentence chart.', 'TOPIC: Little words we see often: I, am, a, the, my, is, we

Meaning: Some little words appear in almost every sentence. We learn to know them at once by sight.

Little words:
1. I — I am a girl. I am a boy.
2. am — I am happy.
3. a — a bag, a cup, a mat.
4. the — the sun, the goat, the book.
5. my — my name, my bag, my mummy.
6. is — She is my friend. He is tall.
7. we — We can play. We are in KG2.

Short sentences:
1. I am in KG2.
2. My bag is red.
3. We can run.
4. The sun is hot.'),
(10, 'Revision: sounds, words and a story', '["10", "Revision: sounds, words and a story", "show the term''s sounds and words in games and retell a short story", "sound-and-word stations; story picture sequencing", "all term letter, word and picture cards"]', '### Week 10 — Revision: sounds, words and a story
- **Subtopics:** Sounds we know; Words we know; Story order.
- **Objectives:** pupils show the term''s sounds and words in games and retell a short story.
- **Activities:** sound-and-word stations; story picture sequencing.
- **Resources:** all term letter, word and picture cards.', 'TOPIC: Revision: sounds, words and a story

Meaning: Revision means practising again what we have learnt so it stays strong.

Sounds we know:
1. Vowel sounds: a, e, i, o, u.
2. Consonant sounds from b to z.
3. Two sounds join: b-a = ba.
4. Three sounds join: c-a-t = cat.

Words we know:
1. cat, bag, man, bed, pen, hen.
2. pig, dog, pot, cup, sun, bus.
3. Little words: I, am, a, the, my, is, we.

Story order:
1. A story has a beginning, a middle and an end.
2. First, then and last tell the order.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'english-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'english-skill', 'English Skill', 'english', 1, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Vowel sounds a, e, i, o, u', '["1", "Vowel sounds a, e, i, o, u", "say the five vowel sounds and hear them in words", "sound hunt, mouth-shape mirror play, picture sorting", "letter cards, picture cards (ant, egg, ink, orange, umbrella)"]', '### Week 1 — Vowel sounds a, e, i, o, u
- **Subtopics:** the five vowels; hearing vowels.
- **Objectives:** pupils can say the five vowel sounds and hear them in words.
- **Activities:** sound hunt, mouth-shape mirror play, picture sorting.
- **Resources:** letter cards, picture cards (ant, egg, ink, orange, umbrella).', 'TOPIC: Vowel sounds a, e, i, o, u

Meaning: Vowels are the sounds a, e, i, o and u. Every word needs a vowel sound.

The Five Vowels:
1. a — ant, apple, yam (the a in yam)
2. e — egg, elephant, bed
3. i — ink, insect, fish
4. o — orange, ox, pot
5. u — umbrella, up, cup

Hearing Vowels:
1. Say the short vowel sound, not the letter name.
2. Listen for the vowel sound in the middle.
3. a in cat, e in pen, i in sit.
4. o in dog, u in cup.'),
(2, 'Blending two sounds', '["2", "Blending two sounds", "blend two sounds together, like b-a = ba", "sound train game, clap-and-blend, letter-card joining", "two-letter cards (ba, ma, ta, sa, pa, na)"]', '### Week 2 — Blending two sounds
- **Subtopics:** how we blend; blending practice.
- **Objectives:** pupils can blend two sounds together, like b-a = ba.
- **Activities:** sound train game, clap-and-blend, letter-card joining.
- **Resources:** two-letter cards (ba, ma, ta, sa, pa, na).', 'TOPIC: Blending two sounds

Meaning: Blending means joining sounds together to read. We say each sound, then say them fast together.

How We Blend:
1. Say the first sound /b/, not the letter name.
2. Say the second sound: a.
3. Say them fast: ba.
4. b-a makes ba. m-a makes ma. t-a makes ta.

Blending Practice:
1. ba, be, bi, bo, bu
2. ma, me, mi, mo, mu
3. ta, te, ti, to, tu
4. sa, se, si, so, su
5. na, ne, ni, no, nu'),
(3, 'CVC words with a', '["3", "CVC words with a", "blend and read short a words", "word building with letter cards, picture matching", "letter cards, pictures (cat, bag, man, cap, yam, rat)"]', '### Week 3 — CVC words with a
- **Subtopics:** words with a; reading the word.
- **Objectives:** pupils can blend and read short a words.
- **Activities:** word building with letter cards, picture matching.
- **Resources:** letter cards, pictures (cat, bag, man, cap, yam, rat).', 'TOPIC: CVC words with a

Meaning: CVC words have a consonant, a vowel and a consonant. In this week the vowel is a.

Words with a:
1. c-a-t = cat
2. b-a-g = bag
3. m-a-n = man
4. c-a-p = cap
5. y-a-m = yam
6. r-a-t = rat

Reading the Word:
1. Say each sound slowly.
2. Join the sounds together.
3. Say the whole word.
4. Point to the picture of the word.'),
(4, 'CVC words with e and i', '["4", "CVC words with e and i", "blend and read short e and i words", "word building, listen-and-point game", "letter cards, pictures (bed, pen, hen, sit, pig, pin)"]', '### Week 4 — CVC words with e and i
- **Subtopics:** words with e; words with i.
- **Objectives:** pupils can blend and read short e and i words.
- **Activities:** word building, listen-and-point game.
- **Resources:** letter cards, pictures (bed, pen, hen, sit, pig, pin).', 'TOPIC: CVC words with e and i

Meaning: Some CVC words have e in the middle. Some have i in the middle.

Words with e:
1. b-e-d = bed
2. p-e-n = pen
3. h-e-n = hen
4. t-e-n = ten
5. l-e-g = leg

Words with i:
1. s-i-t = sit
2. p-i-g = pig
3. p-i-n = pin
4. b-i-g = big
5. t-i-n = tin'),
(5, 'CVC words with o and u', '["5", "CVC words with o and u", "blend and read short o and u words", "word building, odd-one-out sound game", "letter cards, pictures (dog, pot, box, cup, sun, bus)"]', '### Week 5 — CVC words with o and u
- **Subtopics:** words with o; words with u.
- **Objectives:** pupils can blend and read short o and u words.
- **Activities:** word building, odd-one-out sound game.
- **Resources:** letter cards, pictures (dog, pot, box, cup, sun, bus).', 'TOPIC: CVC words with o and u

Meaning: Some CVC words have o in the middle. Some have u in the middle.

Words with o:
1. d-o-g = dog
2. p-o-t = pot
3. b-o-x = box
4. t-o-p = top
5. h-o-t = hot

Words with u:
1. c-u-p = cup
2. s-u-n = sun
3. b-u-s = bus
4. r-u-n = run
5. m-u-d = mud'),
(6, 'Sight words: I, am, a, the, my, is', '["6", "Sight words: I, am, a, the, my, is", "recognise six sight words by sight", "word-card flash games, find-the-word hunt", "sight-word cards"]', '### Week 6 — Sight words: I, am, a, the, my, is
- **Subtopics:** our sight words; using sight words.
- **Objectives:** pupils can recognise six sight words by sight.
- **Activities:** word-card flash games, find-the-word hunt.
- **Resources:** sight-word cards.', 'TOPIC: Sight words: I, am, a, the, my, is

Meaning: Sight words are words we learn to know at once, without blending every sound.

Our Sight Words:
1. I
2. am
3. a
4. the
5. my
6. is

Using Sight Words:
1. I am a boy. I am a girl.
2. My bag is big.
3. The cat is big.
4. My cup is red.
5. Learn a and the as whole words. Do not blend them.'),
(7, 'Reading simple sentences', '["7", "Reading simple sentences", "read 2–3 short sentences with support, pointing to each word", "shared reading from chart, word-card sentence building", "sentence chart, word cards, pointer"]', '### Week 7 — Reading simple sentences
- **Subtopics:** sentences to read; how we read.
- **Objectives:** pupils can read 2–3 short sentences with support, pointing to each word.
- **Activities:** shared reading from chart, word-card sentence building.
- **Resources:** sentence chart, word cards, pointer.', 'TOPIC: Reading simple sentences

Meaning: A sentence is a group of words that makes sense. A sentence starts with a capital letter and ends with a full stop.

Sentences to Read:
1. The cat can run.
2. My bag is big.
3. I can sit.
4. The dog is hot.
5. I am a girl. / I am a boy.

How We Read:
1. Start from the left side.
2. Point to each word.
3. Say the words in order.
4. Stop at the full stop.'),
(8, 'Naming and describing objects', '["8", "Naming and describing objects", "name objects at school and home and describe colour and size", "object hunt, describe-and-find game", "real objects, colour cards"]', '### Week 8 — Naming and describing objects
- **Subtopics:** objects at school; objects at home; describing words.
- **Objectives:** pupils can name objects at school and home and describe colour and size.
- **Activities:** object hunt, describe-and-find game.
- **Resources:** real objects, colour cards.', 'TOPIC: Naming and describing objects

Meaning: Objects are things we can see and touch. We can say the name, colour and size of an object.

Objects at School:
1. book, pencil, bag, chair, table
2. board, broom, cup, water bottle

Objects at Home:
1. plate, spoon, bed, door, bucket
2. calabash, mortar and pestle, pot

Describing Words:
1. big and small
2. red, blue, green, yellow, black
3. long and short
4. Example: a big red bag. A small yellow cup.'),
(9, 'Listening to a story: who, what, where', '["9", "Listening to a story: who, what, where", "answer who, what and where questions and retell first, then, last", "story listening with pictures, picture sequencing", "story picture cards (Tortoise tale or market-day story)"]', '### Week 9 — Listening to a story: who, what, where
- **Subtopics:** questions we answer; telling the story in order.
- **Objectives:** pupils can answer who, what and where questions and retell first, then, last.
- **Activities:** story listening with pictures, picture sequencing.
- **Resources:** story picture cards (Tortoise tale or market-day story).', 'TOPIC: Listening to a story: who, what, where

Meaning: A story tells us about people or animals and what happened to them.

Questions We Answer:
1. Who is in the story?
2. What happened in the story?
3. Where did it happen?

Telling the Story in Order:
1. First — what happened at the start.
2. Then — what happened next.
3. Last — what happened at the end.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "show blending, sight words, sentence reading and story talk in games", "station games: blending, sight words, sentences, story pictures", "all term cards and pictures"]', '### Week 10 — Revision and challenge
- **Subtopics:** what we revise; ready for nursery 2.
- **Objectives:** pupils can show blending, sight words, sentence reading and story talk in games.
- **Activities:** station games: blending, sight words, sentences, story pictures.
- **Resources:** all term cards and pictures.', 'TOPIC: Revision and challenge

Meaning: Revision means doing our work again so we remember it well.

What We Revise:
1. Vowel sounds a, e, i, o, u
2. Blending two sounds and CVC words
3. Sight words: I, am, a, the, my, is
4. Reading simple sentences
5. Naming objects and telling a story in order

Ready for Nursery 2:
1. I can blend sounds to read short words.
2. I can read simple sentences with help.
3. I can answer questions about a story.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'english-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('creche', 'health-habits', 'Health Habits', 'health', 3, true, '["Week", "Topic", "Words / play focus", "Things for play"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Washing My Hands', '["1", "Washing My Hands", "soap, water, wash, rinse, dry, towel", "soap, water, small towel (grown-up helps)"]', '### Week 1 — Washing My Hands
- **Words / play focus:** soap, water, wash, rinse, dry, towel.
- **How we wash:** Wet hands with water; Rub with soap — palms, backs, between fingers and thumbs — for as long as one handwash song (about 20 seconds); Rinse the soap away; Dry hands with a clean towel.
- **When we wash:** Before eating; After using the toilet or potty; After playing outside; After coughing or sneezing; If rinsing from a bowl or bucket, a grown-up pours clean water for rinsing and changes the water often.
- **Things for play:** soap, water, small towel (grown-up helps).', '**TOPIC:** Washing My Hands

**Meaning:** Washing hands with soap and water takes germs away. We wash before eating and after the toilet.

#### How we wash
1. Wet hands with water.
2. Rub with soap — palms, backs, between fingers and thumbs — for as long as one handwash song (about 20 seconds).
3. Rinse the soap away.
4. Dry hands with a clean towel.

#### When we wash
1. Before eating.
2. After using the toilet or potty.
3. After playing outside.
4. After coughing or sneezing.
5. If rinsing from a bowl or bucket, a grown-up pours clean water for rinsing and changes the water often.'),
(2, 'Toilet and Potty', '["2", "Toilet and Potty", "toilet, potty, wee, poo, tell teacher, wash hands", "potty, toilet paper (grown-up helps)"]', '### Week 2 — Toilet and Potty
- **Words / play focus:** toilet, potty, wee, poo, tell teacher, wash hands.
- **Toilet words:** “Teacher, toilet, please.”; We sit on the potty or toilet; A grown-up helps us clean up; We wash hands with soap after.
- **Good toilet habits:** We do not hold it in — we tell a grown-up quickly; We keep clothes clean and dry; We never play in the toilet; A grown-up stays nearby, empties and washes the potty after each use, and wipes the toilet seat before a child sits.
- **Things for play:** potty, toilet paper (grown-up helps).', '**TOPIC:** Toilet and Potty

**Meaning:** When we need the toilet, we tell a grown-up. After the toilet, we wash our hands.

#### Toilet words
1. “Teacher, toilet, please.”
2. We sit on the potty or toilet.
3. A grown-up helps us clean up.
4. We wash hands with soap after.

#### Good toilet habits
1. We do not hold it in — we tell a grown-up quickly.
2. We keep clothes clean and dry.
3. We never play in the toilet.
4. A grown-up stays nearby, empties and washes the potty after each use, and wipes the toilet seat before a child sits.'),
(3, 'Eating Well', '["3", "Eating Well", "eat, spoon, chew, drink water, sit down", "spoon, plate, cup, clean water"]', '### Week 3 — Eating Well
- **Words / play focus:** eat, spoon, chew, drink water, sit down.
- **Eating well:** Wash hands before eating; Sit down to eat; Chew slowly with mouth closed; Drink clean water.
- **Foods that help us grow:** Rice, yam and beans; Egg, fish and milk; Banana, orange and mango; Vegetables like ugu and carrots; A grown-up cuts fruit and vegetables into small pieces, removes fish bones, and asks parents about any food a child cannot eat. No whole nuts, whole grapes or whole groundnuts.
- **Things for play:** spoon, plate, cup, clean water.', '**TOPIC:** Eating Well

**Meaning:** Good food helps us grow. We sit down, chew slowly and drink clean water.

#### Eating well
1. Wash hands before eating.
2. Sit down to eat.
3. Chew slowly with mouth closed.
4. Drink clean water.

#### Foods that help us grow
1. Rice, yam and beans.
2. Egg, fish and milk.
3. Banana, orange and mango.
4. Vegetables like ugu and carrots.
5. A grown-up cuts fruit and vegetables into small pieces, removes fish bones, and asks parents about any food a child cannot eat. No whole nuts, whole grapes or whole groundnuts.'),
(4, 'Brushing My Teeth', '["4", "Brushing My Teeth", "teeth, toothbrush, toothpaste, morning, night", "soft toothbrush, small toothpaste (grown-up helps)"]', '### Week 4 — Brushing My Teeth
- **Words / play focus:** teeth, toothbrush, toothpaste, morning, night.
- **How we brush:** A grown-up puts a tiny smear (rice-grain size) of children''s fluoride toothpaste on the brush; We brush up and down, gently; We brush front teeth and back teeth; We spit out and rinse with clean water.
- **Keeping teeth happy:** Brush morning and night; Do not share toothbrushes; Too many sweets can hurt teeth; Toothpaste stays out of children''s reach and is never eaten; the child spits out after brushing.
- **Things for play:** soft toothbrush, small toothpaste (grown-up helps).', '**TOPIC:** Brushing My Teeth

**Meaning:** Brushing keeps teeth clean and strong. A grown-up helps us brush in the morning and at night.

#### How we brush
1. A grown-up puts a tiny smear (rice-grain size) of children''s fluoride toothpaste on the brush.
2. We brush up and down, gently.
3. We brush front teeth and back teeth.
4. We spit out and rinse with clean water.

#### Keeping teeth happy
1. Brush morning and night.
2. Do not share toothbrushes.
3. Too many sweets can hurt teeth.
4. Toothpaste stays out of children''s reach and is never eaten; the child spits out after brushing.'),
(5, 'Bathing and Clean Clothes', '["5", "Bathing and Clean Clothes", "bath, soap, sponge, towel, clean clothes", "sponge, towel, clean clothes (grown-up helps)"]', '### Week 5 — Bathing and Clean Clothes
- **Words / play focus:** bath, soap, sponge, towel, clean clothes.
- **Bath time:** A grown-up puts cold water first, then hot, and tests it with the elbow or wrist; We wash with soap and a sponge; We rinse and dry with a towel; We wear clean clothes.
- **Staying clean:** Wash face and hands every morning; Change wet or dirty clothes; Keep nails short and clean — a grown-up cuts them; Never leave a child alone near a bucket, basin or bath.
- **Things for play:** sponge, towel, clean clothes (grown-up helps).', '**TOPIC:** Bathing and Clean Clothes

**Meaning:** A bath washes dirt and germs off our body. Clean clothes keep us fresh.

#### Bath time
1. A grown-up puts cold water first, then hot, and tests it with the elbow or wrist.
2. We wash with soap and a sponge.
3. We rinse and dry with a towel.
4. We wear clean clothes.

#### Staying clean
1. Wash face and hands every morning.
2. Change wet or dirty clothes.
3. Keep nails short and clean — a grown-up cuts them.
4. Never leave a child alone near a bucket, basin or bath.'),
(6, 'Coughs, Sneezes and Runny Noses', '["6", "Coughs, Sneezes and Runny Noses", "cough, sneeze, tissue, elbow, bin", "tissues, covered bin"]', '### Week 6 — Coughs, Sneezes and Runny Noses
- **Words / play focus:** cough, sneeze, tissue, elbow, bin.
- **Covering coughs:** Cough into your elbow; Sneeze into a tissue; Put used tissue in the bin; Wash hands after.
- **Runny nose care:** Wipe nose gently with a tissue; Do not wipe nose on clothes or hands; Tell a grown-up if you feel sick.
- **Things for play:** tissues, covered bin.', '**TOPIC:** Coughs, Sneezes and Runny Noses

**Meaning:** Coughs and sneezes carry germs. We cover our mouth and nose so friends stay well.

#### Covering coughs
1. Cough into your elbow.
2. Sneeze into a tissue.
3. Put used tissue in the bin.
4. Wash hands after.

#### Runny nose care
1. Wipe nose gently with a tissue.
2. Do not wipe nose on clothes or hands.
3. Tell a grown-up if you feel sick.'),
(7, 'Staying Safe — Mouth, Nose and Ears', '["7", "Staying Safe — Mouth, Nose and Ears", "safe, hot, sharp, do not put in mouth, tell a grown-up", "picture cards"]', '### Week 7 — Staying Safe — Mouth, Nose and Ears
- **Words / play focus:** safe, hot, sharp, do not put in mouth, tell a grown-up.
- **Safe rules:** Only food and drink go in the mouth; Nothing goes in the nose or ears; Hot pots and kettles can burn — stay away; Sharp things are for grown-ups only; We stay away from fire, stove, kerosene lamp and hot water; No coins, buttons, batteries, small stones or groundnuts in the mouth, nose or ears.
- **If something is wrong:** Tell a grown-up at once; Do not run with food in your mouth; Sit down when eating and drinking.
- **Things for play:** picture cards.', '**TOPIC:** Staying Safe — Mouth, Nose and Ears

**Meaning:** Some things are not safe. We never put small things, sticks or fingers deep in our mouth, nose or ears.

#### Safe rules
1. Only food and drink go in the mouth.
2. Nothing goes in the nose or ears.
3. Hot pots and kettles can burn — stay away.
4. Sharp things are for grown-ups only.
5. We stay away from fire, stove, kerosene lamp and hot water.
6. No coins, buttons, batteries, small stones or groundnuts in the mouth, nose or ears.

#### If something is wrong
1. Tell a grown-up at once.
2. Do not run with food in your mouth.
3. Sit down when eating and drinking.'),
(8, 'Sleep and Rest', '["8", "Sleep and Rest", "sleep, rest, bed, quiet, wake up", "mats, small blankets, teddy"]', '### Week 8 — Sleep and Rest
- **Words / play focus:** sleep, rest, bed, quiet, wake up.
- **Sleep and rest:** We sleep at night in our bed; We rest quietly after lunch; A story or soft song helps us rest; We wake up fresh and happy.
- **Rest time:** Lie on the mat quietly; Hug a teddy or small blanket; Close eyes and breathe slowly; Each child uses their own mat and blanket (washed each week); blanket stays below the chin; a grown-up stays in the room.
- **Things for play:** mats, small blankets, teddy.', '**TOPIC:** Sleep and Rest

**Meaning:** Sleep helps our body and brain grow. Rest makes us fresh for play.

#### Sleep and rest
1. We sleep at night in our bed.
2. We rest quietly after lunch.
3. A story or soft song helps us rest.
4. We wake up fresh and happy.

#### Rest time
1. Lie on the mat quietly.
2. Hug a teddy or small blanket.
3. Close eyes and breathe slowly.
4. Each child uses their own mat and blanket (washed each week); blanket stays below the chin; a grown-up stays in the room.'),
(9, 'Clean Water and Washed Fruit', '["9", "Clean Water and Washed Fruit", "clean water, wash fruit, cup, bottle", "clean water, washed fruit, cups"]', '### Week 9 — Clean Water and Washed Fruit
- **Words / play focus:** clean water, wash fruit, cup, bottle.
- **Clean water:** Drink water from a clean cup or bottle; Do not share cups with friends; Grown-ups keep drinking water covered.
- **Washed fruit:** A grown-up washes fruit with clean water; We wash hands before eating fruit; We throw peels and seeds in the bin; Fruit is cut into small pieces; no whole grapes, whole nuts or whole groundnuts.
- **Things for play:** clean water, washed fruit, cups.', '**TOPIC:** Clean Water and Washed Fruit

**Meaning:** Clean water is safe to drink. Fruit must be washed before we eat it.

#### Clean water
1. Drink water from a clean cup or bottle.
2. Do not share cups with friends.
3. Grown-ups keep drinking water covered.

#### Washed fruit
1. A grown-up washes fruit with clean water.
2. We wash hands before eating fruit.
3. We throw peels and seeds in the bin.
4. Fruit is cut into small pieces; no whole grapes, whole nuts or whole groundnuts.'),
(10, 'Clean Body Play Again', '["10", "Clean Body Play Again", "wash hands, brush teeth, bath, toilet, eat well, sleep", "soap, towel, toothbrush pictures, mats"]', '### Week 10 — Clean Body Play Again
- **Words / play focus:** wash hands, brush teeth, bath, toilet, eat well, sleep.
- **Clean habits we remember:** Wash hands with soap; Brush teeth morning and night; Bath and wear clean clothes; Eat well, drink water and sleep.
- **Favourite health games:** We sing a handwashing song; We pretend to brush the teddy''s teeth; We rest quietly, then wake and stretch.
- **Things for play:** soap, towel, toothbrush pictures, mats.', '**TOPIC:** Clean Body Play Again

**Meaning:** We remember how to keep our bodies clean, safe and strong every day.

#### Clean habits we remember
1. Wash hands with soap.
2. Brush teeth morning and night.
3. Bath and wear clean clothes.
4. Eat well, drink water and sleep.

#### Favourite health games
1. We sing a handwashing song.
2. We pretend to brush the teddy''s teeth.
3. We rest quietly, then wake and stretch.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'creche' and s.subject_key = 'health-habits' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'health-habits', 'Health Habits', 'health', 6, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Washing Our Hands', '["1", "Washing Our Hands", "wash hands with soap before eating and after the toilet", "handwashing with running water or a tipped jug, handwash song", "jug of clean water, soap, individual towels"]', '### Week 1 — Washing Our Hands
- **Focus:** Washing our hands with soap and water removes germs. Germs are tiny things that can make us sick.
- **Children will be able to:** wash hands with soap before eating and after the toilet.
- **Play activities:** handwashing with running water or a tipped jug, handwash song.
- **Resources:** jug of clean water, soap, individual towels.', 'TOPIC: Washing Our Hands

Meaning: Washing our hands with soap and water removes germs. Germs are tiny things that can make us sick.

When We Wash Hands:
1. Before eating.
2. After using the toilet.
3. After playing outside.
4. After touching animals or soil.

How We Wash Hands:
1. Wet hands with running water or water poured from a jug. Shared basin water is not used.
2. Rub soap all over our hands.
3. Wash between our fingers.
4. Rinse with clean poured water and dry with our own clean towel.'),
(2, 'Brushing Our Teeth', '["2", "Brushing Our Teeth", "say we brush morning and night and name toothbrush and toothpaste", "brushing practice: big tooth model, then own brush with pea-size toothpaste from an adult", "big tooth model, individual toothbrushes, toothpaste, cups"]', '### Week 2 — Brushing Our Teeth
- **Focus:** Brushing our teeth keeps them clean and strong and stops tooth pain.
- **Children will be able to:** say we brush morning and night and name toothbrush and toothpaste.
- **Play activities:** brushing practice: big tooth model, then own brush with pea-size toothpaste from an adult.
- **Resources:** big tooth model, individual toothbrushes, toothpaste, cups.', 'TOPIC: Brushing Our Teeth

Meaning: Brushing our teeth keeps them clean and strong and stops tooth pain.

Brushing Words:
1. We brush in the morning.
2. We brush at night before bed.
3. We use a toothbrush and a little toothpaste.
4. We spit out the foam into a cup. We do not swallow toothpaste.
5. Toothbrushes are never shared. Each child uses only their own.

Healthy Teeth Words:
1. Sweets can spoil our teeth.
2. We rinse our mouth after eating.
3. Tell an adult if a tooth hurts.'),
(3, 'Bathing and Clean Clothes', '["3", "Bathing and Clean Clothes", "say we bathe every day and wear clean clothes", "bath-time picture talk, clean/dirty clothes sorting", "picture cards, doll, cloth pieces"]', '### Week 3 — Bathing and Clean Clothes
- **Focus:** Bathing washes dirt and germs off our bodies. Clean clothes keep us fresh and healthy.
- **Children will be able to:** say we bathe every day and wear clean clothes.
- **Play activities:** bath-time picture talk, clean/dirty clothes sorting.
- **Resources:** picture cards, doll, cloth pieces.', 'TOPIC: Bathing and Clean Clothes

Meaning: Bathing washes dirt and germs off our bodies. Clean clothes keep us fresh and healthy.

Clean Body Words:
1. We bathe every day with water and soap.
2. We wash our hair and keep it tidy.
3. We wear clean clothes. Nails are kept short and clean, and hair is kept tidy. Nails are kept short and clean, and hair is kept tidy. Nails are kept short and clean, and hair is kept tidy.
4. We change clothes that are dirty or wet.

Private Body Words:
1. The parts of our body covered by underwear are private.
2. Only mummy, daddy, or a doctor or nurse helping us with our parent beside us should see them — and nobody else.
3. Tell a trusted adult if anyone touches us in a way we do not like.'),
(4, 'Toilet Habits', '["4", "Toilet Habits", "use the toilet properly and wash hands after", "toilet picture talk, handwash practice with poured water, flushing mime", "picture cards, jug of water, soap, towels"]', '### Week 4 — Toilet Habits
- **Focus:** Good toilet habits keep us clean and stop germs from spreading.
- **Children will be able to:** use the toilet properly and wash hands after.
- **Play activities:** toilet picture talk, handwash practice with poured water, flushing mime.
- **Resources:** picture cards, jug of water, soap, towels.', 'TOPIC: Toilet Habits

Meaning: Good toilet habits keep us clean and stop germs from spreading.

Toilet Words:
1. Tell an adult when we need the toilet.
2. Use the toilet, not the floor or bush.
3. Wipe from front to back after mess. An adult helps us when we need help.
4. Flush or pour water as we are shown.
5. Wash hands with soap after the toilet.

Clean Words:
1. Keep the toilet clean for the next person.
2. Do not play in the toilet.
3. Tell an adult if the toilet is dirty or blocked.'),
(5, 'Healthy Food', '["5", "Healthy Food", "name healthy foods and say they help us grow", "food picture sorting, market play, fruit tasting talk", "food picture cards, play food"]', '### Week 5 — Healthy Food
- **Focus:** Healthy food helps our bodies grow strong and gives us energy to play and learn.
- **Children will be able to:** name healthy foods and say they help us grow.
- **Play activities:** food picture sorting, market play, fruit tasting talk.
- **Resources:** food picture cards, play food.', 'TOPIC: Healthy Food

Meaning: Healthy food helps our bodies grow strong and gives us energy to play and learn.

Healthy Foods:
1. Rice (ìrẹsì), yam (iṣu), beans (ẹ̀wà).
2. Egg (ẹyin), fish (ẹja), milk.
3. Orange, banana, mango, pawpaw.
4. Vegetables like ugu and carrot.

Food Words:
1. Eat breakfast before school.
2. Too many sweets and fizzy drinks spoil our teeth.
3. Wash fruits before eating them.
4. Wash hands before eating.'),
(6, 'Drinking Clean Water', '["6", "Drinking Clean Water", "drink clean water and keep cups clean", "clean-water picture talk, cup practice", "cups, covered water container picture"]', '### Week 6 — Drinking Clean Water
- **Focus:** Clean water keeps our bodies healthy. Dirty water can make us sick.
- **Children will be able to:** drink clean water and keep cups clean.
- **Play activities:** clean-water picture talk, cup practice.
- **Resources:** cups, covered water container picture.', 'TOPIC: Drinking Clean Water

Meaning: Clean water keeps our bodies healthy. Dirty water can make us sick.

Clean Water Words:
1. Drink clean water every day.
2. Keep drinking water covered.
3. Use a clean cup.
4. Do not drink water from dirty places.

Thirst Words:
1. We drink more water when it is hot.
2. We drink water after running and playing.
3. Tell an adult if we feel very thirsty or sick.'),
(7, 'Sleep and Rest', '["7", "Sleep and Rest", "say sleep helps us grow and we sleep at night", "bedtime picture talk, rest-corner quiet time", "bedtime picture cards, mat"]', '### Week 7 — Sleep and Rest
- **Focus:** Sleep is rest for our bodies. Sleep helps us grow and feel strong.
- **Children will be able to:** say sleep helps us grow and we sleep at night.
- **Play activities:** bedtime picture talk, rest-corner quiet time.
- **Resources:** bedtime picture cards, mat.', 'TOPIC: Sleep and Rest

Meaning: Sleep is rest for our bodies. Sleep helps us grow and feel strong.

Sleep Words:
1. We sleep at night.
2. We brush our teeth before bed.
3. A quiet, dark room helps us sleep.
4. Rest after playing makes us feel better.

Good Day Words:
1. Children who sleep well can play and learn well.
2. Tell an adult if we feel tired or sick.
3. We do not play with phones or tablets all night.'),
(8, 'Coughing, Sneezing and Germs', '["8", "Coughing, Sneezing and Germs", "cover coughs and sneezes and use a handkerchief", "cover-cough practice, handkerchief game", "handkerchiefs, tissues"]', '### Week 8 — Coughing, Sneezing and Germs
- **Focus:** Germs can spread when we cough or sneeze. Covering our mouth and nose stops germs from reaching others.
- **Children will be able to:** cover coughs and sneezes and use a handkerchief.
- **Play activities:** cover-cough practice, handkerchief game.
- **Resources:** handkerchiefs, tissues.', 'TOPIC: Coughing, Sneezing and Germs

Meaning: Germs can spread when we cough or sneeze. Covering our mouth and nose stops germs from reaching others.

Cough and Sneeze Words:
1. Cover our mouth and nose when we cough.
2. Use a handkerchief or tissue.
3. Turn away from other people.
4. Wash hands after coughing or sneezing.

Sick Words:
1. Tell an adult if we feel sick.
2. Rest at home when we are very sick. Doctors and nurses at the clinic help us get well. Doctors and nurses at the clinic help us get well.
3. Do not share cups or spoons when sick.'),
(9, 'Safe Play', '["9", "Safe Play", "play safely and stay away from fire, sharp things and roads", "safe/unsafe picture sorting, playground rules talk", "safe/unsafe picture cards"]', '### Week 9 — Safe Play
- **Focus:** Safe play means playing in a way that does not hurt us or others.
- **Children will be able to:** play safely and stay away from fire, sharp things and roads.
- **Play activities:** safe/unsafe picture sorting, playground rules talk.
- **Resources:** safe/unsafe picture cards.', 'TOPIC: Safe Play

Meaning: Safe play means playing in a way that does not hurt us or others.

Safety Rules:
1. Do not touch fire, matches or hot pots.
2. Do not touch knives or broken glass.
3. Do not play on the road or near open gutters.
4. Do not touch sockets, plugs or wires.
5. Kerosene and medicine are not drinks. Medicine comes only from an adult, never from unlabelled bottles.
6. Hold an adult''s hand near roads.
7. Do not climb high places alone.

Safe Words:
1. Tell an adult if we see something dangerous.
2. Do not eat things we find on the ground.
3. Do not follow strangers. Tell a trusted adult.'),
(10, 'Revision: Healthy Habits', '["10", "Revision: Healthy Habits", "show handwashing, brushing, healthy food and safe play in games", "handwash practice with poured water, picture sorting stations", "jug of water, soap, towels, picture cards"]', '### Week 10 — Revision: Healthy Habits
- **Focus:** Revision means learning again what we learned, so we remember it well.
- **Children will be able to:** show handwashing, brushing, healthy food and safe play in games.
- **Play activities:** handwash practice with poured water, picture sorting stations.
- **Resources:** jug of water, soap, towels, picture cards.', 'TOPIC: Revision: Healthy Habits

Meaning: Revision means learning again what we learned, so we remember it well.

Things We Learned:
1. Wash hands with soap before eating and after the toilet.
2. Brush teeth morning and night.
3. Bathe every day and wear clean clothes.
4. Use the toilet properly.
5. Eat healthy food and drink clean water.
6. Sleep well at night.
7. Cover coughs and sneezes.
8. Play safely, away from fire and roads.

Words to Remember:
1. Germs make us sick. Soap and water remove germs.
2. Tell a trusted adult if we feel sick or unsafe.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'health-habits' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'health-habits', 'Health Habits', 'health', 6, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Health Habits. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Keeping my body clean', '["1", "Keeping my body clean", "say daily body-cleaning routines and why they matter", "bath-time sequencing pictures; pretend washing", "sequencing cards, soap, towel, sponge"]', '### Week 1 — Keeping my body clean
- **Subtopics:** Daily cleaning; Why we wash.
- **Objectives:** pupils say daily body-cleaning routines and why they matter.
- **Activities:** bath-time sequencing pictures; pretend washing.
- **Resources:** sequencing cards, soap, towel, sponge.', 'TOPIC: Keeping my body clean

Meaning: A clean body stays healthy and smells fresh. We wash every day.

Daily cleaning:
1. Bathe with soap and clean water every day.
2. Wash the face every morning.
3. Wash feet after playing outside.
4. Dry the body with a clean towel.
5. Wear clean clothes and underwear.

Why we wash:
1. Washing removes dirt and germs.
2. Germs are tiny living things that can make us sick.
3. Clean skin does not itch or smell bad.'),
(2, 'Brushing my teeth', '["2", "Brushing my teeth", "describe brushing teeth morning and night and foods that help or harm teeth", "big-tooth brushing practice with a model brush", "tooth model/picture, toothbrush, cup"]', '### Week 2 — Brushing my teeth
- **Subtopics:** Brushing teeth; Foods and teeth.
- **Objectives:** pupils describe brushing teeth morning and night and foods that help or harm teeth.
- **Activities:** big-tooth brushing practice with a model brush.
- **Resources:** tooth model/picture, toothbrush, cup.', 'TOPIC: Brushing my teeth

Meaning: Teeth help us bite and chew food and smile. Brushing keeps teeth strong and white.

Brushing teeth:
1. Brush in the morning and before bed at night.
2. Use a small soft brush and a pea-size of toothpaste.
3. Brush up, down and round, front and back.
4. Spit out; do not swallow toothpaste.
5. Rinse the mouth with clean water.

Foods and teeth:
1. Milk, egg, fish and beans help teeth grow strong.
2. Too many sweets and fizzy drinks spoil teeth.
3. Rinse the mouth after eating.'),
(3, 'Washing hands and using the toilet', '["3", "Washing hands and using the toilet", "wash hands at key times and use the toilet cleanly and privately", "handwashing practice with soap; toilet routine pictures", "soap, water, towel, routine cards"]', '### Week 3 — Washing hands and using the toilet
- **Subtopics:** When to wash hands; How to wash hands; Toilet habits.
- **Objectives:** pupils wash hands at key times and use the toilet cleanly and privately.
- **Activities:** handwashing practice with soap; toilet routine pictures.
- **Resources:** soap, water, towel, routine cards.', 'TOPIC: Washing hands and using the toilet

Meaning: Handwashing with soap stops germs from entering the body. The toilet is private and must be kept clean.

When to wash hands:
1. Before eating.
2. After using the toilet.
3. After playing outside or touching animals.
4. After coughing, sneezing or blowing the nose.

How to wash hands:
1. Wet hands, rub soap all over.
2. Scrub palms, backs, between fingers and thumbs.
3. Rinse with clean water and dry.

Toilet habits:
1. Go to the toilet when you feel pressed; do not hold it long.
2. Clean yourself properly and flush or pour water.
3. Wash hands with soap after.
4. Private parts are private; tell a trusted adult if anyone touches them.'),
(4, 'Good food for growing children', '["4", "Good food for growing children", "name body-building, energy and protective Nigerian foods", "food picture sorting into three groups", "food picture cards: egg, beans, yam, rice, orange, ugu"]', '### Week 4 — Good food for growing children
- **Subtopics:** Body-building foods; Energy foods; Protective foods; Eating habits.
- **Objectives:** pupils name body-building, energy and protective Nigerian foods.
- **Activities:** food picture sorting into three groups.
- **Resources:** food picture cards: egg, beans, yam, rice, orange, ugu.', 'TOPIC: Good food for growing children

Meaning: Good food helps children grow strong, play and learn. We eat different kinds of food every day.

Body-building foods:
1. Egg, beans, fish, meat, milk and soya beans.
2. These help the body grow.

Energy foods:
1. Yam, rice, garri, maize, bread and plantain.
2. These give strength to play and learn.

Protective foods:
1. Orange, mango, pawpaw, banana and pineapple.
2. Ugu, tomato, carrot, okra and pepper.
3. These protect the body from sickness.

Eating habits:
1. Eat breakfast before school.
2. Wash fruits before eating.
3. Do not share cups and spoons.'),
(5, 'Drinking clean water', '["5", "Drinking clean water", "say why and when to drink water and how to keep drinking water safe", "water-cup routine; covered-water picture sorting", "covered water container, clean cups"]', '### Week 5 — Drinking clean water
- **Subtopics:** Why we drink water; Safe drinking water.
- **Objectives:** pupils say why and when to drink water and how to keep drinking water safe.
- **Activities:** water-cup routine; covered-water picture sorting.
- **Resources:** covered water container, clean cups.', 'TOPIC: Drinking clean water

Meaning: Water keeps the body working well. Children need clean drinking water through the day.

Why we drink water:
1. Water helps food move in the body.
2. Water cools the body on hot days.
3. Thirst is the body''s signal to drink.

Safe drinking water:
1. Drink boiled or treated water.
2. Keep drinking water covered.
3. Use your own clean cup.
4. Do not drink from streams or dirty containers.'),
(6, 'Sleep, rest and play', '["6", "Sleep, rest and play", "say why sleep and rest matter and name a bedtime routine", "bedtime sequencing cards; quiet-corner rest", "sequencing cards, mat"]', '### Week 6 — Sleep, rest and play
- **Subtopics:** Why we sleep; Bedtime routine.
- **Objectives:** pupils say why sleep and rest matter and name a bedtime routine.
- **Activities:** bedtime sequencing cards; quiet-corner rest.
- **Resources:** sequencing cards, mat.', 'TOPIC: Sleep, rest and play

Meaning: Sleep helps the body grow and the brain remember. Young children need long night sleep and rest in the day.

Why we sleep:
1. Sleep gives the body strength for a new day.
2. Sleep helps us remember what we learnt.
3. Tired children find it hard to play and listen.

Bedtime routine:
1. Bathe, brush teeth, wear night clothes.
2. Say good night to family.
3. Sleep in a clean, airy place.
4. Wake up fresh in the morning.'),
(7, 'Clean clothes and clean surroundings', '["7", "Clean clothes and clean surroundings", "keep clothes, classroom and compound clean and put litter in the bin", "litter-sorting game; classroom tidy-up race", "bins, litter picture cards, broom"]', '### Week 7 — Clean clothes and clean surroundings
- **Subtopics:** Clean clothes; Clean surroundings.
- **Objectives:** pupils keep clothes, classroom and compound clean and put litter in the bin.
- **Activities:** litter-sorting game; classroom tidy-up race.
- **Resources:** bins, litter picture cards, broom.', 'TOPIC: Clean clothes and clean surroundings

Meaning: Clean surroundings keep germs, flies and mosquitoes away.

Clean clothes:
1. Wear clean uniform and underwear daily.
2. Hang wet clothes to dry in the sun.
3. Keep shoes clean and dry.

Clean surroundings:
1. Put litter in the dustbin, not on the floor.
2. Sweep the classroom and compound.
3. Cover dustbins.
4. Empty standing water so mosquitoes cannot breed.
5. Wash hands after cleaning.'),
(8, 'Safety at home and on the road', '["8", "Safety at home and on the road", "name home and road dangers and safe actions with adults", "safe/unsafe picture sorting", "safety picture cards"]', '### Week 8 — Safety at home and on the road
- **Subtopics:** Safety at home; Safety on the road.
- **Objectives:** pupils name home and road dangers and safe actions with adults.
- **Activities:** safe/unsafe picture sorting.
- **Resources:** safety picture cards.', 'TOPIC: Safety at home and on the road

Meaning: Safety means keeping the body from harm. Adults keep children safe; children follow safety rules.

Safety at home:
1. Do not touch fire, hot pots or boiling water.
2. Do not play with knives, matches or sockets.
3. Medicine is taken only from a trusted adult.
4. Do not climb high places alone.

Safety on the road:
1. Hold an adult''s hand near the road.
2. Cross at a zebra crossing with an adult.
3. Look left, right and left again.
4. Do not run after a ball into the road.'),
(9, 'When I feel sick', '["9", "When I feel sick", "tell an adult about sickness signs and say how rest, water and the clinic help", "doctor role-play corner", "toy stethoscope, picture cards"]', '### Week 9 — When I feel sick
- **Subtopics:** Signs of sickness; Getting better.
- **Objectives:** pupils tell an adult about sickness signs and say how rest, water and the clinic help.
- **Activities:** doctor role-play corner.
- **Resources:** toy stethoscope, picture cards.', 'TOPIC: When I feel sick

Meaning: When the body feels sick, telling an adult quickly helps us get care.

Signs of sickness:
1. Body feels hot (fever).
2. Head or stomach pain.
3. Cough, vomiting or running stomach.
4. Feeling too tired to play.

Getting better:
1. Tell mummy, daddy or teacher at once.
2. Rest and drink clean water.
3. Go to the clinic or hospital with an adult.
4. Take only medicine given by a trusted adult.
5. Cover coughs and sneezes; wash hands after.'),
(10, 'Revision: healthy habits games', '["10", "Revision: healthy habits games", "show the term''s health routines in games and sequencing", "health stations circuit", "all term health materials"]', '### Week 10 — Revision: healthy habits games
- **Subtopics:** Remember.
- **Objectives:** pupils show the term''s health routines in games and sequencing.
- **Activities:** health stations circuit.
- **Resources:** all term health materials.', 'TOPIC: Revision: healthy habits games

Meaning: Revision practises body care, teeth, hands, food, water, sleep, cleanliness and safety.

Remember:
1. Bathe daily; brush teeth morning and night.
2. Wash hands with soap before eating and after toilet.
3. Eat body-building, energy and protective foods.
4. Drink clean water; sleep well at night.
5. Keep clothes and surroundings clean.
6. Tell an adult when sick; medicine only from a trusted adult.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'health-habits' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'health-habits-phe', 'Health Habits and PHE', 'health', 6, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Washing my hands', '["1", "Washing my hands", "wash hands with soap and clean water at the right times", "hand-washing practice at tap/bowl with soap", "soap, clean water, towel"]', '### Week 1 — Washing my hands
- **Subtopics:** when to wash hands; how to wash hands.
- **Objectives:** pupils can wash hands with soap and clean water at the right times.
- **Activities:** hand-washing practice at tap/bowl with soap.
- **Resources:** soap, clean water, towel.', 'TOPIC: Washing my hands

Meaning: Washing hands with soap removes germs. Germs are tiny things that can make us sick.

When to Wash Hands:
1. Before eating and after using the toilet
2. After playing outside and after coughing or sneezing
3. After touching animals or waste

How to Wash Hands:
1. Wet hands with clean water.
2. Rub soap all over, front and back.
3. Rinse with clean water and dry.'),
(2, 'Brushing teeth, bathing and clean clothes', '["2", "Brushing teeth, bathing and clean clothes", "brush teeth morning and night and bath daily; clean clothes talked about in class", "toothbrush demonstration on model/picture, sorting clean/dirty clothes", "big toothbrush model or picture, clothes pictures"]', '### Week 2 — Brushing teeth, bathing and clean clothes
- **Subtopics:** brushing my teeth; bathing and clothes.
- **Objectives:** pupils can brush teeth morning and night and bath daily; clean clothes talked about in class.
- **Activities:** toothbrush demonstration on model/picture, sorting clean/dirty clothes.
- **Resources:** big toothbrush model or picture, clothes pictures.', 'TOPIC: Brushing teeth, bathing and clean clothes

Meaning: Clean teeth, a clean body and clean clothes keep us healthy and fresh.

Brushing My Teeth:
1. Brush in the morning and before bed at night.
2. Use a small brush and a little toothpaste.
3. Brush gently, up and down. Spit, do not swallow toothpaste.

Bathing and Clothes:
1. Bath every day with soap and clean water.
2. Wear clean clothes and clean underwear.
3. Keep nails short and clean.'),
(3, 'Healthy food and clean water', '["3", "Healthy food and clean water", "name healthy Nigerian foods and drink clean water", "food picture sorting: grow-strong / sometimes foods", "food picture cards (yam, beans, egg, fish, orange, pawpaw, vegetables)"]', '### Week 3 — Healthy food and clean water
- **Subtopics:** foods that help me grow; good eating habits.
- **Objectives:** pupils can name healthy Nigerian foods and drink clean water.
- **Activities:** food picture sorting: grow-strong / sometimes foods.
- **Resources:** food picture cards (yam, beans, egg, fish, orange, pawpaw, vegetables).', 'TOPIC: Healthy food and clean water

Meaning: Healthy food helps my body grow strong and fight sickness.

Foods That Help Me Grow:
1. Yam, rice, maize, bread — give energy
2. Beans, egg, fish, meat, milk — build the body
3. Orange, pawpaw, mango, banana, vegetables — protect the body

Good Eating Habits:
1. Wash hands before eating.
2. Drink clean water every day.
3. Eat slowly. Do not talk with food in the mouth.
4. Too many sweets can spoil teeth.'),
(4, 'Toilet habits, coughing and sneezing', '["4", "Toilet habits, coughing and sneezing", "use the toilet well, flush/pour water, cover coughs and sneezes", "toilet routine picture sequencing, cover-cough practice", "routine picture cards, tissue/handkerchief"]', '### Week 4 — Toilet habits, coughing and sneezing
- **Subtopics:** using the toilet; coughing and sneezing.
- **Objectives:** pupils can use the toilet well, flush/pour water, cover coughs and sneezes.
- **Activities:** toilet routine picture sequencing, cover-cough practice.
- **Resources:** routine picture cards, tissue/handkerchief.', 'TOPIC: Toilet habits, coughing and sneezing

Meaning: Good toilet habits keep us clean and stop sickness from spreading.

Using the Toilet:
1. Tell the teacher when I need the toilet.
2. Use the toilet, not the floor or bush.
3. Flush or pour water after use.
4. Wash hands with soap after the toilet.

Coughing and Sneezing:
1. Cover mouth and nose with elbow or handkerchief.
2. Put used tissue in the bin.
3. Wash hands after coughing or sneezing.
4. Tell an adult when I feel sick.'),
(5, 'Rest, sleep and exercise', '["5", "Rest, sleep and exercise", "say why sleep and exercise matter and move actively every day", "movement break games, sleep routine talk", "open space, soft balls"]', '### Week 5 — Rest, sleep and exercise
- **Subtopics:** sleep and rest; exercise every day.
- **Objectives:** pupils can say why sleep and exercise matter and move actively every day.
- **Activities:** movement break games, sleep routine talk.
- **Resources:** open space, soft balls.', 'TOPIC: Rest, sleep and exercise

Meaning: Sleep rests my body and brain. Exercise makes my muscles and heart strong.

Sleep and Rest:
1. Sleep early at night.
2. Rest when my body is tired.
3. Sleep helps me learn and grow.

Exercise Every Day:
1. Run, jump, dance and play outside.
2. Drink water after playing.
3. Play where adults can see me.'),
(6, 'Running, jumping, hopping and balancing', '["6", "Running, jumping, hopping and balancing", "run, jump, hop and balance safely", "running games, hopscotch-style hopping, balance line walk", "cones/markers, chalk line, open field"]', '### Week 6 — Running, jumping, hopping and balancing
- **Subtopics:** movement skills; safe movement.
- **Objectives:** pupils can run, jump, hop and balance safely.
- **Activities:** running games, hopscotch-style hopping, balance line walk.
- **Resources:** cones/markers, chalk line, open field.', 'TOPIC: Running, jumping, hopping and balancing

Meaning: Moving skills help my body become strong and steady.

Movement Skills:
1. Run — move fast with arms swinging.
2. Jump — two feet leave the ground together.
3. Hop — jump on one foot.
4. Balance — stand or walk steady on a line.

Safe Movement:
1. Warm up first. Wear fitting shoes.
2. Look where I am going. Do not push.
3. Stop and rest if I feel pain. Tell the teacher.'),
(7, 'Throwing, catching and kicking a ball', '["7", "Throwing, catching and kicking a ball", "throw, catch and kick a soft ball to a partner", "partner ball games in a clear space, target throwing", "soft balls, target box/hoop"]', '### Week 7 — Throwing, catching and kicking a ball
- **Subtopics:** ball skills; playing fairly.
- **Objectives:** pupils can throw, catch and kick a soft ball to a partner.
- **Activities:** partner ball games in a clear space, target throwing.
- **Resources:** soft balls, target box/hoop.', 'TOPIC: Throwing, catching and kicking a ball

Meaning: Ball skills help my eyes and hands work together.

Ball Skills:
1. Throw — swing the arm and let the ball go.
2. Catch — watch the ball, hands ready.
3. Kick — swing the leg and tap the ball with the foot.
4. Use a soft ball in a clear space. Watch out for friends.

Playing Fairly:
1. Take turns with the ball.
2. Encourage friends: Well done!
3. Use a soft ball. Never throw at the face.'),
(8, 'Dance, rhythm and movement games', '["8", "Dance, rhythm and movement games", "move to rhythm, clap patterns and follow movement instructions", "clap-and-move, freeze dance, follow-the-leader", "drum or clapping, music player if available"]', '### Week 8 — Dance, rhythm and movement games
- **Subtopics:** moving to rhythm; respect in dance.
- **Objectives:** pupils can move to rhythm, clap patterns and follow movement instructions.
- **Activities:** clap-and-move, freeze dance, follow-the-leader.
- **Resources:** drum or clapping, music player if available.', 'TOPIC: Dance, rhythm and movement games

Meaning: Rhythm is the beat in music. We can move our bodies to the beat.

Moving to Rhythm:
1. Clap on the beat: clap, clap, clap.
2. March, sway, turn and freeze when music stops.
3. Copy the leader''s movements.

Respect in Dance:
1. Dance in my own space.
2. Respect friends'' space and bodies.
3. Stop when the teacher says stop.'),
(9, 'Safe play and sun safety', '["9", "Safe play and sun safety", "play safely, drink water in heat and tell an adult about injuries", "safe/unsafe play sorting, shade and water talk", "safety picture cards, water bottles, hats"]', '### Week 9 — Safe play and sun safety
- **Subtopics:** safe play rules; sun and heat.
- **Objectives:** pupils can play safely, drink water in heat and tell an adult about injuries.
- **Activities:** safe/unsafe play sorting, shade and water talk.
- **Resources:** safety picture cards, water bottles, hats.', 'TOPIC: Safe play and sun safety

Meaning: Safe play means having fun without hurting myself or others.

Safe Play Rules:
1. Play in safe places, away from roads and fire.
2. Do not climb high places or push friends.
3. Use play equipment as shown by the teacher.

Sun and Heat:
1. Wear a hat in strong sun. Rest in shade.
2. Drink clean water often.
3. Tell an adult at once if I am hurt or feel dizzy.'),
(10, 'Revision and games circuit', '["10", "Revision and games circuit", "show hygiene, food, rest and movement skills in games", "games circuit: handwash steps, food sort, ball and balance stations", "soap/water, food cards, soft balls, markers"]', '### Week 10 — Revision and games circuit
- **Subtopics:** what we revise; ready for nursery 2.
- **Objectives:** pupils can show hygiene, food, rest and movement skills in games.
- **Activities:** games circuit: handwash steps, food sort, ball and balance stations.
- **Resources:** soap/water, food cards, soft balls, markers.', 'TOPIC: Revision and games circuit

Meaning: Revision means doing our work again so we remember it well.

What We Revise:
1. Hand washing, teeth, bathing, toilet habits
2. Healthy food, clean water, sleep and exercise
3. Running, jumping, hopping, balancing, ball skills
4. Safe play and sun safety

Ready for Nursery 2:
1. I wash my hands with soap.
2. I eat healthy food and drink clean water.
3. I run, jump, throw, catch and play safely.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'health-habits-phe' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 8, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Religion and National Values (Islamic Studies only), light for ages 4–5: greetings, short duas, manners and cleanliness. Transliteration for oral learning; Arabic script and dua wording to be vetted by an Islamic Studies teacher before printing.", "Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Islamic Studies. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Greeting: As-salāmu ʿalaykum', '["1", "Greeting: As-salāmu ʿalaykum", "say the Islamic greeting and its reply politely", "greeting circle and door role-play", "greeting picture cards"]', '### Week 1 — Greeting: As-salāmu ʿalaykum
- **Subtopics:** The greeting; Good manners.
- **Objectives:** pupils say the Islamic greeting and its reply politely.
- **Activities:** greeting circle and door role-play.
- **Resources:** greeting picture cards.', 'TOPIC: Greeting: As-salāmu ʿalaykum

Meaning: Muslims greet one another with peace. As-salāmu ʿalaykum means: may peace be upon you.

The greeting:
1. As-salāmu ʿalaykum — may peace be upon you.
2. Wa ʿalaykum as-salām — and upon you be peace (the reply).
3. We smile and look at the person we greet.
4. We greet elders, teachers and friends.

Good manners:
1. Greet before asking for anything.
2. Answer greetings kindly and clearly.'),
(2, 'Bismillāh: beginning with Allah''s name', '["2", "Bismillāh: beginning with Allah''s name", "say Bismillāh before eating, drinking and starting good actions", "meal-time and activity-start practice", "food picture cards"]', '### Week 2 — Bismillāh: beginning with Allah''s name
- **Subtopics:** When we say Bismillāh; Eating manners.
- **Objectives:** pupils say Bismillāh before eating, drinking and starting good actions.
- **Activities:** meal-time and activity-start practice.
- **Resources:** food picture cards.', 'TOPIC: Bismillāh: beginning with Allah''s name

Meaning: Bismillāh means: in the name of Allah. Muslims say it before beginning good things.

When we say Bismillāh:
1. Before eating and drinking.
2. Before starting work or play.
3. Before entering the home.
4. Before reading or writing.

Eating manners:
1. Wash hands before eating.
2. Eat with the right hand.
3. Take small bites and chew well.
4. Do not waste food.'),
(3, 'Al-ḥamdu lillāh: thanking Allah', '["3", "Al-ḥamdu lillāh: thanking Allah", "say Al-ḥamdu lillāh after eating, sneezing and receiving good things", "thankfulness circle: name one blessing", "picture cards of blessings"]', '### Week 3 — Al-ḥamdu lillāh: thanking Allah
- **Subtopics:** When we say Al-ḥamdu lillāh; Blessings to thank for.
- **Objectives:** pupils say Al-ḥamdu lillāh after eating, sneezing and receiving good things.
- **Activities:** thankfulness circle: name one blessing.
- **Resources:** picture cards of blessings.', 'TOPIC: Al-ḥamdu lillāh: thanking Allah

Meaning: Al-ḥamdu lillāh means: all praise and thanks belong to Allah. Thanking Allah is good manners.

When we say Al-ḥamdu lillāh:
1. After eating and drinking.
2. After sneezing.
3. When we wake up healthy.
4. When something good happens.

Blessings to thank for:
1. Food, water and family.
2. Health and safety.
3. Teachers and friends.'),
(4, 'Dua when waking up and before sleeping', '["4", "Dua when waking up and before sleeping", "say short duas on waking and before sleep with adult support", "bedtime and morning sequencing with duas", "sequencing cards"]', '### Week 4 — Dua when waking up and before sleeping
- **Subtopics:** Dua on waking; Dua before sleeping; Learning duas.
- **Objectives:** pupils say short duas on waking and before sleep with adult support.
- **Activities:** bedtime and morning sequencing with duas.
- **Resources:** sequencing cards.', 'TOPIC: Dua when waking up and before sleeping

Meaning: A dua is asking Allah for good things. We make dua when we wake and before we sleep.

Dua on waking:
1. Al-ḥamdu lillāhi lladhī aḥyānā baʿda mā amātanā wa ilayhi n-nushūr — all praise to Allah who gave us life after sleep, and to Him is the return.
2. Children repeat the dua after an adult; full memorisation is not expected at this age.
3. We wake, wash the face and greet family.

Dua before sleeping:
1. Bismika Allāhumma amūtu wa aḥyā — in Your name, O Allah, I die and I live.
2. We brush teeth, say good night and sleep calmly.

Learning duas:
1. Duas are learnt by listening and repeating.
2. Adults help children say the words correctly.'),
(5, 'Cleanliness: washing and wudu (light)', '["5", "Cleanliness: washing and wudu (light)", "describe washing hands, face, arms and feet for wudu with an adult", "wudu step pictures in order (no water play in class)", "wudu picture sequence"]', '### Week 5 — Cleanliness: washing and wudu (light)
- **Subtopics:** Wudu steps (light, with an adult); Clean habits.
- **Objectives:** pupils describe washing hands, face, arms and feet for wudu with an adult.
- **Activities:** wudu step pictures in order (no water play in class).
- **Resources:** wudu picture sequence.', 'TOPIC: Cleanliness: washing and wudu (light)

Meaning: Cleanliness is part of Islam. Wudu is washing parts of the body before prayer.

Wudu steps (light, with an adult):
1. Say Bismillāh.
2. Wash the hands.
3. Rinse the mouth and nose gently.
4. Wash the face.
5. Wash the arms to the elbows.
6. Wipe the head and ears.
7. Wash the feet to the ankles.

Clean habits:
1. Bathe daily and wear clean clothes.
2. Keep nails short and clean.
3. Wash hands before eating and after toilet.'),
(6, 'Manners with parents and teachers', '["6", "Manners with parents and teachers", "show respect to parents and teachers in words and actions", "role-play: greeting, listening, helping", "role-play props"]', '### Week 6 — Manners with parents and teachers
- **Subtopics:** Respecting parents; Respecting teachers.
- **Objectives:** pupils show respect to parents and teachers in words and actions.
- **Activities:** role-play: greeting, listening, helping.
- **Resources:** role-play props.', 'TOPIC: Manners with parents and teachers

Meaning: Islam teaches kindness and respect to parents and teachers.

Respecting parents:
1. Greet parents warmly every morning.
2. Listen when parents speak.
3. Help with small jobs at home.
4. Speak gently; do not shout at parents.

Respecting teachers:
1. Greet the teacher politely.
2. Listen in class and raise a hand to speak.
3. Say thank you for teaching us.'),
(7, 'Kindness, sharing and honesty', '["7", "Kindness, sharing and honesty", "share, speak truthfully and be kind to people and animals", "sharing games; true-story discussion", "shared toys, picture stories"]', '### Week 7 — Kindness, sharing and honesty
- **Subtopics:** Kindness; Honesty.
- **Objectives:** pupils share, speak truthfully and be kind to people and animals.
- **Activities:** sharing games; true-story discussion.
- **Resources:** shared toys, picture stories.', 'TOPIC: Kindness, sharing and honesty

Meaning: A good Muslim is kind, shares with others and always tells the truth.

Kindness:
1. Share toys and food.
2. Help a friend who falls.
3. Be gentle with animals; give them water.
4. Do not mock or hurt others.

Honesty:
1. Tell the truth always.
2. Return things that are not ours.
3. Say sorry when we do wrong.'),
(8, 'Respect for the mosque and the Qur''an', '["8", "Respect for the mosque and the Qur''an", "describe mosque manners and handling the Qur''an with clean hands", "mosque picture talk; quiet-voice practice", "mosque and Qur''an pictures"]', '### Week 8 — Respect for the mosque and the Qur''an
- **Subtopics:** Mosque manners; Respect for the Qur''an.
- **Objectives:** pupils describe mosque manners and handling the Qur''an with clean hands.
- **Activities:** mosque picture talk; quiet-voice practice.
- **Resources:** mosque and Qur''an pictures.', 'TOPIC: Respect for the mosque and the Qur''an

Meaning: The mosque is a place of prayer. The Qur''an is the holy book of Islam and is handled with respect.

Mosque manners:
1. Enter quietly and greet with salām.
2. Keep voices low; no running or shouting.
3. Keep the mosque clean.
4. Listen respectfully.

Respect for the Qur''an:
1. Wash hands before touching the Qur''an.
2. Hold it carefully with two hands.
3. Keep it in a clean, high place.
4. Listen quietly when it is read.'),
(9, 'Duas for the toilet and leaving home (light)', '["9", "Duas for the toilet and leaving home (light)", "say short duas before toilet and when leaving home, with privacy and safety", "routine picture sequencing", "routine cards"]', '### Week 9 — Duas for the toilet and leaving home (light)
- **Subtopics:** Toilet manners and dua; Leaving home.
- **Objectives:** pupils say short duas before toilet and when leaving home, with privacy and safety.
- **Activities:** routine picture sequencing.
- **Resources:** routine cards.', 'TOPIC: Duas for the toilet and leaving home (light)

Meaning: Short duas remind us of Allah through the day, at home and outside.

Toilet manners and dua:
1. Say the dua before entering the toilet, repeating after an adult (echo only at this age): Allāhumma innī aʿūdhu bika min al-khubthi wa''l-khabā''ith.
2. Close the door; the toilet is private.
3. Clean properly and wash hands with soap after.
4. Say Ghufrānak — I ask Your forgiveness — after leaving.

Leaving home:
1. Say the leaving-home dua with an adult: Bismillāhi tawakkaltu ʿalā llāh, wa lā ḥawla wa lā quwwata illā billāh — in Allah''s name, I trust in Allah; there is no might or power except with Allah.
2. Children repeat after an adult; full memorisation is not expected at this age.
3. Hold an adult''s hand outside.
4. Greet people we meet with salām.'),
(10, 'Revision: greetings, duas and manners', '["10", "Revision: greetings, duas and manners", "show the term''s greetings, duas, manners and cleanliness", "manners stations and dua circle", "all term picture cards"]', '### Week 10 — Revision: greetings, duas and manners
- **Subtopics:** Remember.
- **Objectives:** pupils show the term''s greetings, duas, manners and cleanliness.
- **Activities:** manners stations and dua circle.
- **Resources:** all term picture cards.', 'TOPIC: Revision: greetings, duas and manners

Meaning: Revision practises greetings, short duas, good manners and cleanliness together.

Remember:
1. As-salāmu ʿalaykum and its reply.
2. Bismillāh before good actions and eating.
3. Al-ḥamdu lillāh to thank Allah.
4. Duas on waking, before sleep, toilet and leaving home.
5. Wudu steps and clean habits.
6. Respect parents, teachers, mosque and Qur''an.
7. Kindness, sharing and honesty.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'islamic-studies', 'Islamic Studies', 'islamic-studies', 8, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Allah is One, our Creator', '["1", "Allah is One, our Creator", "say Allah is One and made everything", "picture talk: sun, moon, trees, animals (no depiction of Allah or any prophet)", "creation picture cards"]', '### Week 1 — Allah is One, our Creator
- **Subtopics:** allah made everything; thanking allah.
- **Objectives:** pupils can say Allah is One and made everything.
- **Activities:** picture talk: sun, moon, trees, animals (no depiction of Allah or any prophet).
- **Resources:** creation picture cards.', 'TOPIC: Allah is One, our Creator

Meaning: Allah is One. Allah made us and made everything in the world.

Allah Made Everything:
1. Allah made the sun and the moon.
2. Allah made the trees, animals and people.
3. Allah made me. Allah loves us and cares for us.

Thanking Allah:
1. We thank Allah for food, family and health.
2. We say Alhamdulillah — all praise is for Allah.'),
(2, 'Saying Bismillah and Alhamdulillah', '["2", "Saying Bismillah and Alhamdulillah", "say Bismillah before eating/starting and Alhamdulillah after", "meal-time role-play, start-of-lesson practice", "food picture cards"]', '### Week 2 — Saying Bismillah and Alhamdulillah
- **Subtopics:** words we say; at meal time.
- **Objectives:** pupils can say Bismillah before eating/starting and Alhamdulillah after.
- **Activities:** meal-time role-play, start-of-lesson practice.
- **Resources:** food picture cards.', 'TOPIC: Saying Bismillah and Alhamdulillah

Meaning: Bismillah means: In the name of Allah. We say it before we begin good things.

Words We Say:
1. Bismillah — before eating, drinking and starting work.
2. Alhamdulillah — after eating and when good things happen.

At Meal Time:
1. Wash hands. Say Bismillah. Eat with the right hand.
2. After eating, say Alhamdulillah.
3. Do not waste food. Share with others.'),
(3, 'Greeting: As-salamu alaikum', '["3", "Greeting: As-salamu alaikum", "greet with As-salamu alaikum and reply Wa alaikumus-salam", "greeting practice in pairs, entering-class role-play", "greeting picture cards"]', '### Week 3 — Greeting: As-salamu alaikum
- **Subtopics:** the greeting; greeting well.
- **Objectives:** pupils can greet with As-salamu alaikum and reply Wa alaikumus-salam.
- **Activities:** greeting practice in pairs, entering-class role-play.
- **Resources:** greeting picture cards.', 'TOPIC: Greeting: As-salamu alaikum

Meaning: Muslims greet one another with peace. As-salamu alaikum means: Peace be upon you.

The Greeting:
1. As-salamu alaikum — Peace be upon you.
2. Wa alaikumus-salam — And upon you be peace.

Greeting Well:
1. Smile and greet teachers, parents and friends.
2. Greet elders with respect.
3. Answer the greeting politely.'),
(4, 'Arabic letters: Alif to Kha (recognition)', '["4", "Arabic letters: Alif to Kha (recognition)", "recognise and name the first Arabic letters", "letter-card matching, tracing in air/sand tray", "Arabic letter cards, chart"]', '### Week 4 — Arabic letters: Alif to Kha (recognition)
- **Subtopics:** first letters; reading arabic letters.
- **Objectives:** pupils can recognise and name the first Arabic letters.
- **Activities:** letter-card matching, tracing in air/sand tray.
- **Resources:** Arabic letter cards, chart.', 'TOPIC: Arabic letters: Alif to Kha (recognition)

Meaning: Arabic is the language of the Qur''an. Arabic letters are read from right to left.

First Letters:
1. ا Alif, ب Baa, ت Taa, ث Thaa
2. ج Jeem, ح Haa, خ Khaa

Reading Arabic Letters:
1. Start from the right side.
2. Point to each letter and say its name.
3. Trace letters gently with a finger.'),
(5, 'Arabic letters: Dal to Saad (recognition)', '["5", "Arabic letters: Dal to Saad (recognition)", "recognise and name more Arabic letters", "letter-card matching games, right-to-left pointing practice", "Arabic letter cards, chart"]', '### Week 5 — Arabic letters: Dal to Saad (recognition)
- **Subtopics:** more letters; remember.
- **Objectives:** pupils can recognise and name more Arabic letters.
- **Activities:** letter-card matching games, right-to-left pointing practice.
- **Resources:** Arabic letter cards, chart.', 'TOPIC: Arabic letters: Dal to Saad (recognition)

Meaning: We are learning more Arabic letters. Each letter has its own shape and sound.

More Letters:
1. د Dal, ذ Dhal, ر Ra, ز Zay
2. س Seen, ش Sheen, ص Saad

Remember:
1. Arabic is read from right to left.
2. Some letters have dots. Dots help us know the letter.'),
(6, 'Cleanliness and first steps of wudu (light)', '["6", "Cleanliness and first steps of wudu (light)", "say cleanliness is important in Islam and practise washing hands and face in order", "washing practice with clean water (hands and face), tidy-classroom game", "clean water, bowl/jug, towel, soap"]', '### Week 6 — Cleanliness and first steps of wudu (light)
- **Subtopics:** cleanliness in islam; first steps of wudu (light).
- **Objectives:** pupils can say cleanliness is important in Islam and practise washing hands and face in order.
- **Activities:** washing practice with clean water (hands and face), tidy-classroom game.
- **Resources:** clean water, bowl/jug, towel, soap.', 'TOPIC: Cleanliness and first steps of wudu (light)

Meaning: Islam teaches cleanliness. Muslims wash before prayer. This washing is called wudu (ablution). We learn the first steps now; the full steps come in Nursery 2.

Cleanliness in Islam:
1. Keep body, clothes and classroom clean.
2. Wash hands before eating and after the toilet.
3. Put waste in the bin.

First Steps of Wudu (light):
1. Wash hands, rinse mouth and nose gently.
2. Wash the face and arms.
3. Full wudu also includes head, ears and feet. We learn all the steps in Nursery 2.'),
(7, 'Prophet Muhammad (peace be upon him)', '["7", "Prophet Muhammad (peace be upon him)", "say Prophet Muhammad (peace be upon him) is Allah''s Messenger and follow his good manners", "short talk and question-and-answer (no pictures, figures or depiction of the Prophet)", "name card only — no depiction"]', '### Week 7 — Prophet Muhammad (peace be upon him)
- **Subtopics:** what we learn; following his good manners.
- **Objectives:** pupils can say Prophet Muhammad (peace be upon him) is Allah''s Messenger and follow his good manners.
- **Activities:** short talk and question-and-answer (no pictures, figures or depiction of the Prophet).
- **Resources:** name card only — no depiction.', 'TOPIC: Prophet Muhammad (peace be upon him)

Meaning: Prophet Muhammad (peace be upon him) is the Messenger of Allah. He taught us to worship Allah and be good to people.

What We Learn:
1. Prophet Muhammad (peace be upon him) is Allah''s Messenger.
2. He was kind, honest and gentle.
3. We say peace be upon him when we hear his name.

Following His Good Manners:
1. Tell the truth. Be kind to people and animals.
2. Smile, greet others and share.
3. Respect parents and teachers.'),
(8, 'Suratul Fatiha: listening and repeating', '["8", "Suratul Fatiha: listening and repeating", "listen respectfully and repeat Suratul Fatiha with the teacher", "listen-and-repeat, verse by verse, group recitation", "Suratul Fatiha chart, Qur''an (teacher-handled)"]', '### Week 8 — Suratul Fatiha: listening and repeating
- **Subtopics:** listening and repeating; simple meaning.
- **Objectives:** pupils can listen respectfully and repeat Suratul Fatiha with the teacher.
- **Activities:** listen-and-repeat, verse by verse, group recitation.
- **Resources:** Suratul Fatiha chart, Qur''an (teacher-handled).', 'TOPIC: Suratul Fatiha: listening and repeating

Meaning: Suratul Fatiha is the first chapter of the Qur''an. We recite it in every prayer.

Listening and Repeating:
1. Sit respectfully and listen.
2. Repeat each verse after the teacher.
3. Recite together slowly and clearly.

Simple Meaning:
1. We praise Allah, Lord of the worlds.
2. We worship Allah and ask Allah for help.
3. We ask Allah to guide us on the straight path.'),
(9, 'Good manners: kindness, honesty and respect', '["9", "Good manners: kindness, honesty and respect", "show kindness, tell the truth and respect parents and elders", "kindness and honesty role-play, returning a lost item", "story/picture cards, lost-item prop"]', '### Week 9 — Good manners: kindness, honesty and respect
- **Subtopics:** kindness and honesty; respect.
- **Objectives:** pupils can show kindness, tell the truth and respect parents and elders.
- **Activities:** kindness and honesty role-play, returning a lost item.
- **Resources:** story/picture cards, lost-item prop.', 'TOPIC: Good manners: kindness, honesty and respect

Meaning: Good manners are part of Islam. A good Muslim is kind, honest and respectful.

Kindness and Honesty:
1. Share toys and food with friends.
2. Tell the truth, even when it is hard.
3. Return what is not ours to its owner.

Respect:
1. Obey and respect parents and teachers.
2. Speak gently to elders.
3. Be kind to animals. Give them food and water.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "show duas, greeting, letters, Fatiha listening and manners in games", "letter games, group recitation, manners role-play", "letter cards, Fatiha chart, picture cards"]', '### Week 10 — Revision and challenge
- **Subtopics:** what we revise; ready for nursery 2.
- **Objectives:** pupils can show duas, greeting, letters, Fatiha listening and manners in games.
- **Activities:** letter games, group recitation, manners role-play.
- **Resources:** letter cards, Fatiha chart, picture cards.', 'TOPIC: Revision and challenge

Meaning: Revision means doing our work again so we remember it well.

What We Revise:
1. Allah is One, our Creator
2. Bismillah, Alhamdulillah and the greeting
3. Arabic letters Alif to Saad, right to left
4. Suratul Fatiha listening and repeating
5. Cleanliness, kindness, honesty and respect

Ready for Nursery 2:
1. I can say Bismillah and Alhamdulillah.
2. I greet with As-salamu alaikum.
3. I recognise Arabic letters and repeat Suratul Fatiha.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'islamic-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('creche', 'mathematics-number-play', 'Mathematics — Number Play', 'mathematics', 2, true, '["Week", "Topic", "Words / play focus", "Things for play"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'One', '["1", "One", "one nose, one ball, one cup", "one big soft ball, mirror"]', '### Week 1 — One
- **Words / play focus:** one nose, one ball, one cup.
- **One thing:** One nose; One mouth; One ball; One cup.
- **One play:** We hold one ball; We point to one nose; We put one block in the box.
- **Things for play:** one big soft ball, mirror.', '**TOPIC:** One

**Meaning:** One means just a single thing. I have one nose. Here is one ball.

#### One thing
1. One nose.
2. One mouth.
3. One ball.
4. One cup.

#### One play
1. We hold one ball.
2. We point to one nose.
3. We put one block in the box.'),
(2, 'Counting 1 and 2', '["2", "Counting 1 and 2", "1, 2 — eyes, ears, hands, feet", "two soft balls, two big blocks"]', '### Week 2 — Counting 1 and 2
- **Words / play focus:** 1, 2 — eyes, ears, hands, feet.
- **Count with me:** One, two eyes; One, two ears; One, two hands; One, two feet.
- **Counting play:** We count two balls; We clap one, two; We stamp one, two.
- **Things for play:** two soft balls, two big blocks.', '**TOPIC:** Counting 1 and 2

**Meaning:** We count one, two. We have two eyes and two hands.

#### Count with me
1. One, two eyes.
2. One, two ears.
3. One, two hands.
4. One, two feet.

#### Counting play
1. We count two balls.
2. We clap one, two.
3. We stamp one, two.'),
(3, 'Counting 1, 2, 3', '["3", "Counting 1, 2, 3", "1, 2, 3 — balls, blocks, bananas in pictures", "three soft balls, three big blocks"]', '### Week 3 — Counting 1, 2, 3
- **Words / play focus:** 1, 2, 3 — balls, blocks, bananas in pictures.
- **Count with me:** One ball; Two balls; Three balls; One, two, three!.
- **Counting play:** We count three blocks; We jump one, two, three; We put three toys in the basket.
- **Things for play:** three soft balls, three big blocks.', '**TOPIC:** Counting 1, 2, 3

**Meaning:** We count one, two, three. We touch each thing as we count.

#### Count with me
1. One ball.
2. Two balls.
3. Three balls.
4. One, two, three!

#### Counting play
1. We count three blocks.
2. We jump one, two, three.
3. We put three toys in the basket.'),
(4, 'Counting 1 to 4', '["4", "Counting 1 to 4", "1, 2, 3, 4 — chair legs, big blocks, oranges in pictures", "four big blocks, picture cards"]', '### Week 4 — Counting 1 to 4
- **Words / play focus:** 1, 2, 3, 4 — chair legs, big blocks, oranges in pictures.
- **Count with me:** One, two; Three, four; Four legs on a chair; Four big blocks.
- **Counting play:** We count four blocks; We clap four times; We line up four soft toys.
- **Things for play:** four big blocks, picture cards.', '**TOPIC:** Counting 1 to 4

**Meaning:** We count one, two, three, four. A chair has four legs.

#### Count with me
1. One, two.
2. Three, four.
3. Four legs on a chair.
4. Four big blocks.

#### Counting play
1. We count four blocks.
2. We clap four times.
3. We line up four soft toys.'),
(5, 'Counting 1 to 5 on My Fingers', '["5", "Counting 1 to 5 on My Fingers", "1, 2, 3, 4, 5 — fingers on one hand", "hands, five soft balls"]', '### Week 5 — Counting 1 to 5 on My Fingers
- **Words / play focus:** 1, 2, 3, 4, 5 — fingers on one hand.
- **My five fingers:** One finger; Two fingers; Three fingers; Four fingers; Five fingers — a whole hand!.
- **Counting play:** We count five balls; We wiggle five fingers; We sing a five-finger song.
- **Things for play:** hands, five soft balls.', '**TOPIC:** Counting 1 to 5 on My Fingers

**Meaning:** We have five fingers on one hand. We count one, two, three, four, five.

#### My five fingers
1. One finger.
2. Two fingers.
3. Three fingers.
4. Four fingers.
5. Five fingers — a whole hand!

#### Counting play
1. We count five balls.
2. We wiggle five fingers.
3. We sing a five-finger song.'),
(6, 'Big and Small', '["6", "Big and Small", "big, small — balls, cups, boxes, shoes", "big and small soft balls, boxes, cups"]', '### Week 6 — Big and Small
- **Words / play focus:** big, small — balls, cups, boxes, shoes.
- **Big and small things:** Big ball, small ball; Big cup, small cup; Big box, small box; Daddy''s shoe is big. My shoe is small.
- **Size play:** We hold the big ball with two hands; We put the small ball in the big box; We stretch big, then curl up small.
- **Things for play:** big and small soft balls, boxes, cups.', '**TOPIC:** Big and Small

**Meaning:** Some things are big. Some things are small. A big ball is bigger than a small ball.

#### Big and small things
1. Big ball, small ball.
2. Big cup, small cup.
3. Big box, small box.
4. Daddy''s shoe is big. My shoe is small.

#### Size play
1. We hold the big ball with two hands.
2. We put the small ball in the big box.
3. We stretch big, then curl up small.'),
(7, 'Long and Short', '["7", "Long and Short", "long, short — rope, ribbon, stick, banana in pictures", "short ribbons (about 30 cm), safe soft rope held by a grown-up"]', '### Week 7 — Long and Short
- **Words / play focus:** long, short — rope, ribbon, stick, banana in pictures.
- **Long and short things:** Long rope, short rope; Long ribbon, short ribbon; A long line on the floor; A short line on the floor.
- **Length play:** We walk beside the long line; We wave the long ribbon; We put long things together and short things together; Ribbons stay short; a grown-up holds the rope; nothing goes round a neck.
- **Things for play:** short ribbons (about 30 cm), safe soft rope held by a grown-up.', '**TOPIC:** Long and Short

**Meaning:** Some things are long. Some things are short. A long rope reaches far.

#### Long and short things
1. Long rope, short rope.
2. Long ribbon, short ribbon.
3. A long line on the floor.
4. A short line on the floor.

#### Length play
1. We walk beside the long line.
2. We wave the long ribbon.
3. We put long things together and short things together.
4. Ribbons stay short; a grown-up holds the rope; nothing goes round a neck.'),
(8, 'Round Things', '["8", "Round Things", "round, circle — ball, orange, plate, wheel", "soft balls, plates, picture cards"]', '### Week 8 — Round Things
- **Words / play focus:** round, circle — ball, orange, plate, wheel.
- **Round things:** A ball is round; An orange is round; A plate is round; A wheel is round.
- **Round play:** We roll the round ball; We draw a big circle in the air with our arms; We find round things in the room.
- **Things for play:** soft balls, plates, picture cards.', '**TOPIC:** Round Things

**Meaning:** Round things can roll. A ball is round. An orange is round.

#### Round things
1. A ball is round.
2. An orange is round.
3. A plate is round.
4. A wheel is round.

#### Round play
1. We roll the round ball.
2. We draw a big circle in the air with our arms.
3. We find round things in the room.'),
(9, 'Same and Different — Sorting Colours', '["9", "Same and Different — Sorting Colours", "same, different, red, blue, yellow, green", "big colour cards, soft balls, big blocks"]', '### Week 9 — Same and Different — Sorting Colours
- **Words / play focus:** same, different, red, blue, yellow, green.
- **Same and different:** Red ball and red card — same; Red ball and blue ball — different; Yellow with yellow; Green with green.
- **Sorting play:** We put red balls in the red basket; We put blue balls in the blue basket; We sing while we tidy the toys.
- **Things for play:** big colour cards, soft balls, big blocks.', '**TOPIC:** Same and Different — Sorting Colours

**Meaning:** Things can be the same colour or a different colour. We put same colours together.

#### Same and different
1. Red ball and red card — same.
2. Red ball and blue ball — different.
3. Yellow with yellow.
4. Green with green.

#### Sorting play
1. We put red balls in the red basket.
2. We put blue balls in the blue basket.
3. We sing while we tidy the toys.'),
(10, 'Number Play Again — Full and Empty', '["10", "Number Play Again — Full and Empty", "1 to 5, full, empty, more", "cups, a jug of water (adult pours), soft balls"]', '### Week 10 — Number Play Again — Full and Empty
- **Words / play focus:** 1 to 5, full, empty, more.
- **Full and empty:** Full cup; Empty cup; More water, please; All gone — empty!; A grown-up pours a small amount into each cup and wipes any spill at once.
- **Counting again:** We count balls one to five; We count fingers one to five; We play our favourite counting songs.
- **Things for play:** cups, a jug of water (adult pours), soft balls.', '**TOPIC:** Number Play Again — Full and Empty

**Meaning:** A full cup has water in it. An empty cup has no water. We count our balls again: one to five.

#### Full and empty
1. Full cup.
2. Empty cup.
3. More water, please.
4. All gone — empty!
5. A grown-up pours a small amount into each cup and wipes any spill at once.

#### Counting again
1. We count balls one to five.
2. We count fingers one to five.
3. We play our favourite counting songs.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'creche' and s.subject_key = 'mathematics-number-play' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'mathematics-skill', 'Mathematics Skill', 'mathematics', 2, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Counting 1, 2, 3', '["1", "Counting 1, 2, 3", "count 1–3 objects, touching each one", "counting bottle tops, clap-and-count, number song", "bottle tops, stones, number cards 1–3"]', '### Week 1 — Counting 1, 2, 3
- **Focus:** Counting means saying the numbers in order for each thing, one by one.
- **Children will be able to:** count 1–3 objects, touching each one.
- **Play activities:** counting bottle tops, clap-and-count, number song.
- **Resources:** bottle tops, stones, number cards 1–3.', 'TOPIC: Counting 1, 2, 3

Meaning: Counting means saying the numbers in order for each thing, one by one.

Numbers 1 to 3:
1. 1 — one. Ọ̀kan.
2. 2 — two. Méjì.
3. 3 — three. Mẹ́ta.

Counting Things:
1. One nose, two eyes.
2. Three bananas on a bunch.
3. Touch each thing as you count.
4. The last number tells how many.'),
(2, 'Counting 4 and 5', '["2", "Counting 4 and 5", "count 4–5 objects and show fingers", "counting fingers, egg counting game, number cards 4–5", "number cards 4–5, toy eggs, bottle tops"]', '### Week 2 — Counting 4 and 5
- **Focus:** Counting means saying the numbers in order for each thing, one by one.
- **Children will be able to:** count 4–5 objects and show fingers.
- **Play activities:** counting fingers, egg counting game, number cards 4–5.
- **Resources:** number cards 4–5, toy eggs, bottle tops.', 'TOPIC: Counting 4 and 5

Meaning: Counting means saying the numbers in order for each thing, one by one.

Numbers 4 and 5:
1. 4 — four. Mẹ́rin.
2. 5 — five. Márùn-ún.
3. One hand has five fingers.

Counting Things:
1. Four legs on a chair.
2. Five toes on one foot.
3. Four oranges in a bowl.
4. Count slowly: 1, 2, 3, 4, 5.'),
(3, 'Counting 6 and 7', '["3", "Counting 6 and 7", "count 6–7 objects in a line with support; rote-count to 7 in song with support; rote-count to 7 in song with support; rote-count to 7 in song with support; rote-count to 7 in song", "counting sticks, bead counting, hop-and-count", "sticks, big beads, number cards 6–7"]', '### Week 3 — Counting 6 and 7
- **Focus:** Counting means saying the numbers in order for each thing, one by one.
- **Children will be able to:** count 6–7 objects in a line with support; rote-count to 7 in song with support; rote-count to 7 in song with support; rote-count to 7 in song with support; rote-count to 7 in song.
- **Play activities:** counting sticks, bead counting, hop-and-count.
- **Resources:** sticks, big beads, number cards 6–7.', 'TOPIC: Counting 6 and 7

Meaning: Counting means saying the numbers in order for each thing, one by one.

Numbers 6 and 7:
1. 6 — six. Mẹ́fà.
2. 7 — seven. Méje.
3. After 5 comes 6. After 6 comes 7.

Counting Things:
1. Six bottle tops in a row.
2. Seven days in one week.
3. Each stick gets one number.
4. Numbers come in order, with none skipped.'),
(4, 'Counting 8, 9, 10', '["4", "Counting 8, 9, 10", "say numbers 1–10 in order in song; count objects to 5 surely and 6–10 with support", "counting to ten song, matching numeral cards to groups, jump-and-count", "bottle tops, number cards 8–10"]', '### Week 4 — Counting 8, 9, 10
- **Focus:** Ten is a full group of ten things. We count 1, 2, 3, 4, 5, 6, 7, 8, 9, 10.
- **Children will be able to:** say numbers 1–10 in order in song; count objects to 5 surely and 6–10 with support.
- **Play activities:** counting to ten song, matching numeral cards to groups, jump-and-count.
- **Resources:** bottle tops, number cards 8–10.', 'TOPIC: Counting 8, 9, 10

Meaning: Ten is a full group of ten things. We count 1, 2, 3, 4, 5, 6, 7, 8, 9, 10.

Numbers 8 to 10:
1. 8 — eight. Mẹ́jọ.
2. 9 — nine. Mẹ́sàn-án.
3. 10 — ten. Mẹ́wàá.
4. Two hands have ten fingers.

Counting Things:
1. Ten toes on two feet.
2. Ten bottle tops fill the tray.
3. Count in order and do not skip.'),
(5, 'More and Less', '["5", "More and Less", "show which group has more and which has less", "two-plate comparing game, mango counting compare", "plates, mangoes or bottle tops"]', '### Week 5 — More and Less
- **Focus:** More means a bigger number of things. Less means a smaller number of things.
- **Children will be able to:** show which group has more and which has less.
- **Play activities:** two-plate comparing game, mango counting compare.
- **Resources:** plates, mangoes or bottle tops.', 'TOPIC: More and Less

Meaning: More means a bigger number of things. Less means a smaller number of things.

More and Less:
1. Five mangoes are more than two mangoes.
2. Two oranges are less than five oranges.
3. Same means both groups are equal.
4. Zero means none — an empty plate has zero mangoes.

Comparing Words:
1. Which plate has more?
2. Which plate has less?
3. Are they the same?'),
(6, 'Big and Small, Long and Short', '["6", "Big and Small, Long and Short", "sort objects by size and length", "sorting sticks and balls, long-short ribbon game", "sticks, ribbons, big/small balls"]', '### Week 6 — Big and Small, Long and Short
- **Focus:** Size tells us if a thing is big or small. Length tells us if a thing is long or short.
- **Children will be able to:** sort objects by size and length.
- **Play activities:** sorting sticks and balls, long-short ribbon game.
- **Resources:** sticks, ribbons, big/small balls.', 'TOPIC: Big and Small, Long and Short

Meaning: Size tells us if a thing is big or small. Length tells us if a thing is long or short.

Big and Small:
1. An elephant (erin) is big.
2. An ant is small.
3. A big ball, a small ball.

Long and Short:
1. A long rope, a short rope.
2. A long pencil, a short pencil.
3. A hoe has a long handle. A crayon can be short.'),
(7, 'Shapes Around Us', '["7", "Shapes Around Us", "name circle, square, triangle and rectangle", "shape hunt, shape sorting, building with shape blocks", "shape cards, blocks, bottle tops"]', '### Week 7 — Shapes Around Us
- **Focus:** A shape is the form of a thing, like round or with corners.
- **Children will be able to:** name circle, square, triangle and rectangle.
- **Play activities:** shape hunt, shape sorting, building with shape blocks.
- **Resources:** shape cards, blocks, bottle tops.', 'TOPIC: Shapes Around Us

Meaning: A shape is the form of a thing, like round or with corners.

Shapes:
1. Circle — round, no corners. Like an orange.
2. Square — four sides the same. Like a window.
3. Triangle — three sides. Like a roof.
4. Rectangle — two long sides, two short sides. Like a door.

Shapes at Home:
1. A plate is a circle.
2. A book is a rectangle.
3. A handkerchief is a square.'),
(8, 'Sorting by Colour', '["8", "Sorting by Colour", "sort objects into colour groups", "sorting bottle tops by colour, bead sorting, colour mats", "bottle tops, beads, colour mats"]', '### Week 8 — Sorting by Colour
- **Focus:** Sorting means putting things that are the same together in one group.
- **Children will be able to:** sort objects into colour groups.
- **Play activities:** sorting bottle tops by colour, bead sorting, colour mats.
- **Resources:** bottle tops, beads, colour mats.', 'TOPIC: Sorting by Colour

Meaning: Sorting means putting things that are the same together in one group.

Colour Groups:
1. Red things together.
2. Blue things together.
3. Yellow things together.
4. Green things together.

Sorting Words:
1. Same colour, same group.
2. Different colour, different group.
3. Count each group when you finish.'),
(9, 'Patterns', '["9", "Patterns", "copy and continue simple patterns", "bead patterns, clap-stamp patterns, bottle-top patterns", "big beads, bottle tops, string"]', '### Week 9 — Patterns
- **Focus:** A pattern is something that repeats again and again in the same way.
- **Children will be able to:** copy and continue simple patterns.
- **Play activities:** bead patterns, clap-stamp patterns, bottle-top patterns.
- **Resources:** big beads, bottle tops, string.', 'TOPIC: Patterns

Meaning: A pattern is something that repeats again and again in the same way.

Patterns We See:
1. Red, blue, red, blue.
2. Big, small, big, small.
3. Clap, stamp, clap, stamp.
4. Circle, square, circle, square.

Patterns Around Us:
1. Ankara cloth has patterns.
2. Beads on a necklace make a pattern.
3. Tiles on the floor make a pattern.'),
(10, 'Revision: Numbers and Shapes', '["10", "Revision: Numbers and Shapes", "count 1–10, sort, name shapes and continue patterns in games", "counting stations, shape hunt, pattern game", "all term objects and cards"]', '### Week 10 — Revision: Numbers and Shapes
- **Focus:** Revision means learning again what we learned, so we remember it well.
- **Children will be able to:** count 1–10, sort, name shapes and continue patterns in games.
- **Play activities:** counting stations, shape hunt, pattern game.
- **Resources:** all term objects and cards.', 'TOPIC: Revision: Numbers and Shapes

Meaning: Revision means learning again what we learned, so we remember it well.

Things We Learned:
1. Counting 1 to 10 in order.
2. More, less and same.
3. Big/small and long/short.
4. Shapes: circle, square, triangle, rectangle.
5. Sorting by colour.
6. Patterns repeat again and again.

Words to Remember:
1. Touching each thing helps counting.
2. The last number tells how many.
3. Two hands have ten fingers.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'mathematics-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'mathematics-skill', 'Mathematics Skill', 'mathematics', 2, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Mathematics Skill. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Counting 1 to 10', '["1", "Counting 1 to 10", "count up to 10 objects one by one and match number to quantity", "counting bottle tops, stones and fingers; number-card matching", "bottle tops, stones, number cards 1–10"]', '### Week 1 — Counting 1 to 10
- **Subtopics:** Numbers 1 to 10; Counting around us.
- **Objectives:** pupils count up to 10 objects one by one and match number to quantity.
- **Activities:** counting bottle tops, stones and fingers; number-card matching.
- **Resources:** bottle tops, stones, number cards 1–10.', 'TOPIC: Counting 1 to 10

Meaning: Counting means saying one number for each thing, in order, and the last number tells how many there are.

Numbers 1 to 10:
1. 1 one, 2 two, 3 three, 4 four, 5 five.
2. 6 six, 7 seven, 8 eight, 9 nine, 10 ten.
3. Touch each object once as you count.
4. The last number said is the total.

Counting around us:
1. Five fingers on one hand.
2. Ten fingers on two hands.
3. Count the chairs, books and cups in class.'),
(2, 'Numbers 11 to 15', '["2", "Numbers 11 to 15", "count, read and write 11–15 and build them as ten and some more", "ten-frame play with counters; counting steps", "ten-frames, counters, number cards 11–15"]', '### Week 2 — Numbers 11 to 15
- **Subtopics:** Numbers 11 to 15; Making the numbers.
- **Objectives:** pupils count, read and write 11–15 and build them as ten and some more.
- **Activities:** ten-frame play with counters; counting steps.
- **Resources:** ten-frames, counters, number cards 11–15.', 'TOPIC: Numbers 11 to 15

Meaning: Numbers after ten are ten and some more. Eleven is ten and one more.

Numbers 11 to 15:
1. 11 eleven — ten and 1 more.
2. 12 twelve — ten and 2 more.
3. 13 thirteen — ten and 3 more.
4. 14 fourteen — ten and 4 more.
5. 15 fifteen — ten and 5 more.

Making the numbers:
1. Fill one full ten-frame first.
2. Add the extra counters beside it.
3. Count on from ten: 10, 11, 12, 13.'),
(3, 'Numbers 16 to 20', '["3", "Numbers 16 to 20", "count, read and write 16–20 and count on from any number to 20", "counting claps and jumps to 20; number line hop", "number line 1–20, counters, number cards"]', '### Week 3 — Numbers 16 to 20
- **Subtopics:** Numbers 16 to 20; Counting on.
- **Objectives:** pupils count, read and write 16–20 and count on from any number to 20.
- **Activities:** counting claps and jumps to 20; number line hop.
- **Resources:** number line 1–20, counters, number cards.', 'TOPIC: Numbers 16 to 20

Meaning: Twenty is two full tens. Counting on means starting from a number and continuing, not starting again at one.

Numbers 16 to 20:
1. 16 sixteen — ten and 6 more.
2. 17 seventeen — ten and 7 more.
3. 18 eighteen — ten and 8 more.
4. 19 nineteen — ten and 9 more.
5. 20 twenty — two tens.

Counting on:
1. Start at 14: 14, 15, 16, 17, 18.
2. Count backwards from 10: 10, 9, 8, 7, 6, 5, 4, 3, 2, 1.'),
(4, 'Before, after and between', '["4", "Before, after and between", "say the number before, after and between numbers to 20", "number-line games; missing-number cards", "number line, missing-number cards"]', '### Week 4 — Before, after and between
- **Subtopics:** Neighbours of numbers; First, second, third.
- **Objectives:** pupils say the number before, after and between numbers to 20.
- **Activities:** number-line games; missing-number cards.
- **Resources:** number line, missing-number cards.', 'TOPIC: Before, after and between

Meaning: Every number has a neighbour before it and a neighbour after it on the number line.

Neighbours of numbers:
1. Before 5 is 4. After 5 is 6.
2. Between 7 and 9 is 8.
3. Before 12 is 11. After 12 is 13.
4. Between 15 and 17 is 16.
5. After 19 is 20.

First, second, third:
1. First means number 1 in a line.
2. Second means number 2 in a line.
3. Third means number 3 in a line.
4. Last means the one at the end.'),
(5, 'More, fewer and the same', '["5", "More, fewer and the same", "compare two groups to 20 and say which has more, fewer or the same", "pairing objects one-to-one to compare groups", "counters, cups, picture cards"]', '### Week 5 — More, fewer and the same
- **Subtopics:** Comparing groups; Signs we meet.
- **Objectives:** pupils compare two groups to 20 and say which has more, fewer or the same.
- **Activities:** pairing objects one-to-one to compare groups.
- **Resources:** counters, cups, picture cards.', 'TOPIC: More, fewer and the same

Meaning: Comparing means looking at two groups to see which has more. Pairing objects one to one shows the answer.

Comparing groups:
1. More means a bigger number of things.
2. Fewer means a smaller number of things.
3. The same means equal numbers.
4. 8 bottle tops are more than 5 bottle tops.
5. 6 stones are fewer than 9 stones.
6. 7 cups and 7 spoons are the same number.

Signs we meet:
1. = means the same as.
2. 7 = 7 is true.
3. 7 and 5 are not the same.'),
(6, 'Shapes: circle, square, triangle, rectangle', '["6", "Shapes: circle, square, triangle, rectangle", "name and describe circle, square, triangle and rectangle and find them around school", "shape hunt; making shapes with sticks and bodies", "shape cards, sticks, shape blocks"]', '### Week 6 — Shapes: circle, square, triangle, rectangle
- **Subtopics:** Four shapes; Counting sides.
- **Objectives:** pupils name and describe circle, square, triangle and rectangle and find them around school.
- **Activities:** shape hunt; making shapes with sticks and bodies.
- **Resources:** shape cards, sticks, shape blocks.', 'TOPIC: Shapes: circle, square, triangle, rectangle

Meaning: A shape is the outline of a thing. Shapes have sides and corners we can count.

Four shapes:
1. Circle: round, no corners — a tyre, a plate, the sun.
2. Square: 4 equal sides, 4 corners — a tile, a handkerchief.
3. Triangle: 3 sides, 3 corners — a roof top, a slice of watermelon.
4. Rectangle: 2 long sides, 2 short sides, 4 corners — a door, a book, a phone.

Counting sides:
1. A triangle has 3 sides.
2. A square has 4 sides.
3. A rectangle has 4 sides.
4. A circle has 0 straight sides.'),
(7, 'Sorting by colour, size and shape', '["7", "Sorting by colour, size and shape", "sort objects by one rule, then by a different rule", "sorting trays of bottle tops, leaves and blocks", "sorting trays, bottle tops, leaves, blocks"]', '### Week 7 — Sorting by colour, size and shape
- **Subtopics:** Sorting rules; Saying the rule.
- **Objectives:** pupils sort objects by one rule, then by a different rule.
- **Activities:** sorting trays of bottle tops, leaves and blocks.
- **Resources:** sorting trays, bottle tops, leaves, blocks.', 'TOPIC: Sorting by colour, size and shape

Meaning: Sorting means putting things into groups that belong together by a rule, like colour or size.

Sorting rules:
1. Sort by colour: red things together, blue things together.
2. Sort by size: big things together, small things together.
3. Sort by shape: circles together, squares together.
4. Sort by kind: leaves together, stones together.

Saying the rule:
1. A good sort can be explained: these are all red.
2. The same things can be sorted in a new way.'),
(8, 'Patterns that repeat', '["8", "Patterns that repeat", "copy, continue and make repeating patterns with objects, sounds and movements", "bead and bottle-top patterns; clap-stamp patterns", "beads, bottle tops, pattern cards"]', '### Week 8 — Patterns that repeat
- **Subtopics:** Repeating patterns; The repeating part.
- **Objectives:** pupils copy, continue and make repeating patterns with objects, sounds and movements.
- **Activities:** bead and bottle-top patterns; clap-stamp patterns.
- **Resources:** beads, bottle tops, pattern cards.', 'TOPIC: Patterns that repeat

Meaning: A pattern is something that repeats in the same order again and again.

Repeating patterns:
1. Red, blue, red, blue, red, blue.
2. Circle, square, circle, square.
3. Clap, stamp, clap, stamp.
4. Big, small, small, big, small, small.

The repeating part:
1. The part that repeats is the pattern unit.
2. Red-blue is the unit in red, blue, red, blue.
3. Patterns are on cloth, tiles and wrappers.'),
(9, 'Adding and taking away with objects', '["9", "Adding and taking away with objects", "add two groups to make up to 10 and take away from up to 10 using objects", "counter stories: mangoes in a basket", "counters, baskets, picture cards"]', '### Week 9 — Adding and taking away with objects
- **Subtopics:** Adding; Taking away.
- **Objectives:** pupils add two groups to make up to 10 and take away from up to 10 using objects.
- **Activities:** counter stories: mangoes in a basket.
- **Resources:** counters, baskets, picture cards.', 'TOPIC: Adding and taking away with objects

Meaning: Adding means joining groups to find how many altogether. Taking away means removing some to find how many are left.

Adding:
1. 3 mangoes and 2 mangoes make 5 mangoes altogether.
2. 4 + 3 = 7.
3. 5 + 5 = 10.
4. Count all the objects to check.

Taking away:
1. 6 oranges, take away 2, 4 are left.
2. 8 − 3 = 5.
3. 10 − 4 = 6.
4. Count what is left to check.'),
(10, 'Revision: number games to 20', '["10", "Revision: number games to 20", "show counting, shapes, sorting, patterns and adding in games", "maths stations circuit", "all term maths materials"]', '### Week 10 — Revision: number games to 20
- **Subtopics:** Numbers; Shapes and patterns.
- **Objectives:** pupils show counting, shapes, sorting, patterns and adding in games.
- **Activities:** maths stations circuit.
- **Resources:** all term maths materials.', 'TOPIC: Revision: number games to 20

Meaning: Revision games practise every maths idea of the term together.

Numbers:
1. Count 1 to 20 forwards.
2. Count backwards from 10.
3. Before, after and between to 20.
4. More, fewer and the same.

Shapes and patterns:
1. Circle, square, triangle, rectangle.
2. Sorting by colour, size and shape.
3. Repeating patterns.
4. Adding and taking away to 10 with objects.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'mathematics-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'mathematics-skill', 'Mathematics Skill', 'mathematics', 2, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Numbers 1 to 10', '["1", "Numbers 1 to 10", "count, read, write and order 1–10", "counting bottle tops, number-card ordering", "bottle tops, number cards 1–10"]', '### Week 1 — Numbers 1 to 10
- **Subtopics:** numbers 1 to 10; counting well.
- **Objectives:** pupils can count, read, write and order 1–10.
- **Activities:** counting bottle tops, number-card ordering.
- **Resources:** bottle tops, number cards 1–10.', 'TOPIC: Numbers 1 to 10

Meaning: Numbers tell us how many things there are. We count one by one and touch each thing once.

Numbers 1 to 10:
1. 1 one, 2 two, 3 three, 4 four, 5 five
2. 6 six, 7 seven, 8 eight, 9 nine, 10 ten

Counting Well:
1. Touch each thing as you count.
2. Say one number for each thing.
3. The last number tells how many there are.'),
(2, 'Numbers 11 to 20', '["2", "Numbers 11 to 20", "count and read 11–20; write 11–20 with support (secure writing spreads into Weeks 3–4)", "bundle of 10 sticks plus ones, number hunt", "sticks, rubber bands, number cards 11–20"]', '### Week 2 — Numbers 11 to 20
- **Subtopics:** numbers 11 to 20; counting on from 10.
- **Objectives:** pupils can count and read 11–20; write 11–20 with support (secure writing spreads into Weeks 3–4).
- **Activities:** bundle of 10 sticks plus ones, number hunt.
- **Resources:** sticks, rubber bands, number cards 11–20.', 'TOPIC: Numbers 11 to 20

Meaning: Numbers 11 to 20 are ten and some more. 14 is 10 and 4 more.

Numbers 11 to 20:
1. 11 eleven, 12 twelve, 13 thirteen, 14 fourteen, 15 fifteen
2. 16 sixteen, 17 seventeen, 18 eighteen, 19 nineteen, 20 twenty

Counting On from 10:
1. After 10 comes 11, 12, 13.
2. Count on from 10 to reach 15 and 20.
3. 12 and 21 look alike. Look carefully at the first number.'),
(3, 'Numbers 21 to 30', '["3", "Numbers 21 to 30", "count and recognise 21–30; trace and copy with support", "counting chart walk, number-card matching, writing 11–20 practice", "number chart 1–50, cards 21–30"]', '### Week 3 — Numbers 21 to 30
- **Subtopics:** numbers 21 to 30; counting on.
- **Objectives:** pupils can count and recognise 21–30; trace and copy with support.
- **Activities:** counting chart walk, number-card matching, writing 11–20 practice.
- **Resources:** number chart 1–50, cards 21–30.', 'TOPIC: Numbers 21 to 30

Meaning: After 20 we count 21, 22, 23 and on to 30. 30 is three groups of 10.

Numbers 21 to 30:
1. 21, 22, 23, 24, 25
2. 26, 27, 28, 29, 30

Counting On:
1. Start at 20. Count on: 21, 22, 23.
2. Count by tens: 10, 20, 30.'),
(4, 'Numbers 31 to 40', '["4", "Numbers 31 to 40", "count and recognise 31–40; trace and copy with support", "counting games, missing-number chart play, writing 11–20 practice", "number chart 1–50, cards 31–40"]', '### Week 4 — Numbers 31 to 40
- **Subtopics:** numbers 31 to 40; counting on.
- **Objectives:** pupils can count and recognise 31–40; trace and copy with support.
- **Activities:** counting games, missing-number chart play, writing 11–20 practice.
- **Resources:** number chart 1–50, cards 31–40.', 'TOPIC: Numbers 31 to 40

Meaning: After 30 we count 31, 32, 33 and on to 40. 40 is four groups of 10.

Numbers 31 to 40:
1. 31, 32, 33, 34, 35
2. 36, 37, 38, 39, 40

Counting On:
1. Start at 30. Count on: 31, 32, 33.
2. Count by tens: 10, 20, 30, 40.'),
(5, 'Numbers 41 to 50', '["5", "Numbers 41 to 50", "count and recognise 41–50 and count by tens to 50", "count to 50 chant, tens-bundle game", "number chart 1–50, sticks in bundles of 10"]', '### Week 5 — Numbers 41 to 50
- **Subtopics:** numbers 41 to 50; counting by tens.
- **Objectives:** pupils can count and recognise 41–50 and count by tens to 50.
- **Activities:** count to 50 chant, tens-bundle game.
- **Resources:** number chart 1–50, sticks in bundles of 10.', 'TOPIC: Numbers 41 to 50

Meaning: After 40 we count 41, 42, 43 and on to 50. 50 is five groups of 10.

Numbers 41 to 50:
1. 41, 42, 43, 44, 45
2. 46, 47, 48, 49, 50

Counting by Tens:
1. 10, 20, 30, 40, 50
2. Each ten is one bundle of 10 sticks.'),
(6, 'Before, after and between', '["6", "Before, after and between", "say the number before, after and between (secure to 20, oral to 50)", "number-line walk, card ordering smallest to biggest", "floor number line, number cards"]', '### Week 6 — Before, after and between
- **Subtopics:** examples; ordering numbers.
- **Objectives:** pupils can say the number before, after and between (secure to 20, oral to 50).
- **Activities:** number-line walk, card ordering smallest to biggest.
- **Resources:** floor number line, number cards.', 'TOPIC: Before, after and between

Meaning: Before means the number just in front. After means the number just next. Between means in the middle of two numbers.

Examples:
1. Before 7 is 6. After 7 is 8.
2. Between 7 and 9 is 8.
3. Before 15 is 14. After 15 is 16.
4. Between 19 and 21 is 20.

Ordering Numbers:
1. Smallest first, then bigger and bigger.
2. 3, 5, 8, 10 — smallest to biggest.'),
(7, 'Shapes, sizes and patterns', '["7", "Shapes, sizes and patterns", "name circle, square, triangle, rectangle; sort big/small, long/short; continue patterns", "shape hunt, sorting bottle tops and sticks, pattern making", "shape cards, bottle tops, sticks, leaves"]', '### Week 7 — Shapes, sizes and patterns
- **Subtopics:** shapes around us; sizes and patterns.
- **Objectives:** pupils can name circle, square, triangle, rectangle; sort big/small, long/short; continue patterns.
- **Activities:** shape hunt, sorting bottle tops and sticks, pattern making.
- **Resources:** shape cards, bottle tops, sticks, leaves.', 'TOPIC: Shapes, sizes and patterns

Meaning: A shape is the form of a thing. A pattern is something that repeats again and again.

Shapes Around Us:
1. Circle — like a bottle top and the sun
2. Square — four equal sides
3. Triangle — three sides
4. Rectangle — like a book and a door

Sizes and Patterns:
1. big and small, long and short
2. Pattern: red, blue, red, blue, red, blue
3. Pattern: circle, square, circle, square'),
(8, 'Addition within 10', '["8", "Addition within 10", "add two groups within 10 using objects", "shop play adding oranges, counters on ten-frame", "bottle tops, oranges picture cards, ten-frame"]', '### Week 8 — Addition within 10
- **Subtopics:** adding with objects; how we add.
- **Objectives:** pupils can add two groups within 10 using objects.
- **Activities:** shop play adding oranges, counters on ten-frame.
- **Resources:** bottle tops, oranges picture cards, ten-frame.', 'TOPIC: Addition within 10

Meaning: Addition means putting groups together to find how many in all. The sign for addition is +.

Adding with Objects:
1. 3 oranges and 2 oranges make 5 oranges.
2. 3 + 2 = 5
3. 4 + 4 = 8
4. 5 + 5 = 10

How We Add:
1. Count the first group.
2. Count on the second group.
3. Say how many in all.'),
(9, 'Subtraction within 10 and sharing equally', '["9", "Subtraction within 10 and sharing equally", "take away within 10; share equally between two in play (oral, with objects)", "remove counters story sums, sharing game", "counters, plates for sharing"]', '### Week 9 — Subtraction within 10 and sharing equally
- **Subtopics:** taking away; sharing equally.
- **Objectives:** pupils can take away within 10; share equally between two in play (oral, with objects).
- **Activities:** remove counters story sums, sharing game.
- **Resources:** counters, plates for sharing.', 'TOPIC: Subtraction within 10 and sharing equally

Meaning: Subtraction means taking away to find how many are left. The sign for subtraction is −. Sharing equally means each person gets the same number.

Taking Away:
1. 5 mangoes take away 2 leaves 3 mangoes.
2. 5 − 2 = 3
3. 7 − 3 = 4
4. 10 − 5 = 5

Sharing Equally:
1. Share 6 oranges between 2 children.
2. Each child gets 3 oranges.
3. Two equal groups of 3 make 6.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "show counting to 50, writing to 20, ordering, shapes, addition and subtraction in games", "station games with cards, counters and shapes", "all term cards, counters, shapes"]', '### Week 10 — Revision and challenge
- **Subtopics:** what we revise; ready for nursery 2.
- **Objectives:** pupils can show counting to 50, writing to 20, ordering, shapes, addition and subtraction in games.
- **Activities:** station games with cards, counters and shapes.
- **Resources:** all term cards, counters, shapes.', 'TOPIC: Revision and challenge

Meaning: Revision means doing our work again so we remember it well.

What We Revise:
1. Counting and recognising numbers to 50
2. Writing numbers 1 to 20
3. Before, after and between
4. Shapes, sizes and patterns
5. Addition and subtraction within 10

Ready for Nursery 2:
1. I can count to 50.
2. I can write numbers to 20.
3. I can add and take away within 10.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'mathematics-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('creche', 'phe-movement-play', 'PHE — Movement Play', 'physical-health', 5, true, '["Week", "Topic", "Words / play focus", "Things for play"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Walking, Marching and Stopping', '["1", "Walking, Marching and Stopping", "walk, march, stop, go", "drum, open safe space"]', '### Week 1 — Walking, Marching and Stopping
- **Words / play focus:** walk, march, stop, go.
- **Ways we move:** Walk slowly; March with knees up; Stop and stand still; Go again when the drum plays.
- **Movement play:** March around the mat; Freeze like a statue when the drum stops; Walk to a friend and wave.
- **Things for play:** drum, open safe space.', '**TOPIC:** Walking, Marching and Stopping

**Meaning:** Walking and marching move our legs. We stop when the drum stops.

#### Ways we move
1. Walk slowly.
2. March with knees up.
3. Stop and stand still.
4. Go again when the drum plays.

#### Movement play
1. March around the mat.
2. Freeze like a statue when the drum stops.
3. Walk to a friend and wave.'),
(2, 'Clapping, Stamping and Dancing', '["2", "Clapping, Stamping and Dancing", "clap, stamp, dance, shake, drum", "drum, shakers, music"]', '### Week 2 — Clapping, Stamping and Dancing
- **Words / play focus:** clap, stamp, dance, shake, drum.
- **Dance moves:** Clap hands high and low; Stamp feet gently; Shake shoulders and hips; Turn around slowly.
- **Dance play:** Dance when music plays; Dance slowly, then dance fast; Copy a friend''s dance move.
- **Things for play:** drum, shakers, music.', '**TOPIC:** Clapping, Stamping and Dancing

**Meaning:** Music makes us move. We clap, stamp gently and dance with friends.

#### Dance moves
1. Clap hands high and low.
2. Stamp feet gently.
3. Shake shoulders and hips.
4. Turn around slowly.

#### Dance play
1. Dance when music plays.
2. Dance slowly, then dance fast.
3. Copy a friend''s dance move.'),
(3, 'Jumping and Bouncing', '["3", "Jumping and Bouncing", "jump, bounce, two feet, land softly", "mats, soft ground"]', '### Week 3 — Jumping and Bouncing
- **Words / play focus:** jump, bounce, two feet, land softly.
- **Jumping well:** Bend knees a little; Jump up with two feet; Land softly on the mat; Bounce gently like a ball.
- **Jumping play:** Jump over a line on the floor; Jump and clap; Count jumps: one, two, three.
- **Things for play:** mats, soft ground.', '**TOPIC:** Jumping and Bouncing

**Meaning:** Jumping pushes us up with two feet. We land softly with bent knees.

#### Jumping well
1. Bend knees a little.
2. Jump up with two feet.
3. Land softly on the mat.
4. Bounce gently like a ball.

#### Jumping play
1. Jump over a line on the floor.
2. Jump and clap.
3. Count jumps: one, two, three.'),
(4, 'Running Safely — Stop and Go', '["4", "Running Safely — Stop and Go", "run, stop, go, fast, slow", "open grass or hall, cones or markers"]', '### Week 4 — Running Safely — Stop and Go
- **Words / play focus:** run, stop, go, fast, slow.
- **Safe running:** Run only in the open space; Look where you are going; Stop at the marker; Walk back slowly to rest.
- **Running play:** Run to the cone and back; Stop and go with the drum; Run fast, then walk slow; Run in one direction only, on grass or a non-slip floor, in bare feet or grip shoes — no socks, no running near walls, steps or hard edges; a grown-up stands in the middle.
- **Things for play:** open grass or hall, cones or markers.', '**TOPIC:** Running Safely — Stop and Go

**Meaning:** Running is fast walking. We run in open space and stop when a grown-up says stop.

#### Safe running
1. Run only in the open space.
2. Look where you are going.
3. Stop at the marker.
4. Walk back slowly to rest.

#### Running play
1. Run to the cone and back.
2. Stop and go with the drum.
3. Run fast, then walk slow.
4. Run in one direction only, on grass or a non-slip floor, in bare feet or grip shoes — no socks, no running near walls, steps or hard edges; a grown-up stands in the middle.'),
(5, 'Rolling and Catching a Soft Ball', '["5", "Rolling and Catching a Soft Ball", "roll, catch, throw gently, soft ball", "big soft balls"]', '### Week 5 — Rolling and Catching a Soft Ball
- **Words / play focus:** roll, catch, throw gently, soft ball.
- **Ball skills:** Roll the ball on the floor; Catch a big light ball from one step away — rolling along the floor is the main game at this age; Throw gently underarm to a grown-up; Never throw at a friend''s face.
- **Ball play:** Sit in a circle and roll the ball; Say a friend''s name before rolling; Count rolls: one to five.
- **Things for play:** big soft balls.', '**TOPIC:** Rolling and Catching a Soft Ball

**Meaning:** A soft ball can roll and bounce. We roll it to a friend and catch it with two hands.

#### Ball skills
1. Roll the ball on the floor.
2. Catch a big light ball from one step away — rolling along the floor is the main game at this age.
3. Throw gently underarm to a grown-up.
4. Never throw at a friend''s face.

#### Ball play
1. Sit in a circle and roll the ball.
2. Say a friend''s name before rolling.
3. Count rolls: one to five.'),
(6, 'Kicking a Soft Ball', '["6", "Kicking a Soft Ball", "kick, foot, goal, soft ball", "soft ball, two cones or boxes as goal"]', '### Week 6 — Kicking a Soft Ball
- **Words / play focus:** kick, foot, goal, soft ball.
- **Kicking well:** Stand beside the ball; Kick gently with the side of the foot; Aim for the goal; Walk to fetch the ball — no pushing.
- **Kicking play:** Kick the ball to a grown-up; Kick into the wide goal; Clap when a friend scores.
- **Things for play:** soft ball, two cones or boxes as goal.', '**TOPIC:** Kicking a Soft Ball

**Meaning:** Kicking moves a ball with our foot. We kick gently towards the goal.

#### Kicking well
1. Stand beside the ball.
2. Kick gently with the side of the foot.
3. Aim for the goal.
4. Walk to fetch the ball — no pushing.

#### Kicking play
1. Kick the ball to a grown-up.
2. Kick into the wide goal.
3. Clap when a friend scores.'),
(7, 'Balancing', '["7", "Balancing", "balance, stand, line, arms out, hold on", "tape line on floor, low wide beam or mat edge (grown-up close)"]', '### Week 7 — Balancing
- **Words / play focus:** balance, stand, line, arms out, hold on.
- **Balancing moves:** Stand still with arms out; Walk slowly on a line on the floor; Stand on one foot holding a grown-up''s hand; Sit down slowly without falling.
- **Balance play:** Walk the line like a tightrope walker; Freeze like a flamingo holding a hand; Carry a big soft beanbag or small pillow (no loose beads) on the head for two steps, with a grown-up walking beside.
- **Things for play:** tape line on floor, low wide beam or mat edge (grown-up close).', '**TOPIC:** Balancing

**Meaning:** Balancing means our body stays steady and does not fall. Arms out help us balance.

#### Balancing moves
1. Stand still with arms out.
2. Walk slowly on a line on the floor.
3. Stand on one foot holding a grown-up''s hand.
4. Sit down slowly without falling.

#### Balance play
1. Walk the line like a tightrope walker.
2. Freeze like a flamingo holding a hand.
3. Carry a big soft beanbag or small pillow (no loose beads) on the head for two steps, with a grown-up walking beside.'),
(8, 'Stretching, Bending and Reaching', '["8", "Stretching, Bending and Reaching", "stretch, bend, reach up, touch toes, twist gently", "mats"]', '### Week 8 — Stretching, Bending and Reaching
- **Words / play focus:** stretch, bend, reach up, touch toes, twist gently.
- **Stretch moves:** Reach up to the sky; Bend down to touch toes; Stretch arms wide like a big tree; Twist gently side to side.
- **Stretch play:** Grow like a seed into a tall tree; Sway like a tree in the wind; Curl up small, then stretch out long.
- **Things for play:** mats.', '**TOPIC:** Stretching, Bending and Reaching

**Meaning:** Stretching makes our body long. Bending and reaching help us move in many ways.

#### Stretch moves
1. Reach up to the sky.
2. Bend down to touch toes.
3. Stretch arms wide like a big tree.
4. Twist gently side to side.

#### Stretch play
1. Grow like a seed into a tall tree.
2. Sway like a tree in the wind.
3. Curl up small, then stretch out long.'),
(9, 'Crawling, Rolling and Climbing Safely', '["9", "Crawling, Rolling and Climbing Safely", "crawl, roll, climb, mat, hold on", "mats, low safe steps or soft blocks (grown-up close)"]', '### Week 9 — Crawling, Rolling and Climbing Safely
- **Words / play focus:** crawl, roll, climb, mat, hold on.
- **Floor moves:** Crawl on hands and knees on the mat; Roll sideways slowly on the mat; Climb low steps holding on; Come down backwards or holding a hand.
- **Safe rules:** One child on the steps at a time; No pushing or jumping from high places; Wash hands after floor play.
- **Things for play:** mats, low safe steps or soft blocks (grown-up close).', '**TOPIC:** Crawling, Rolling and Climbing Safely

**Meaning:** Crawling and rolling move us on the floor. We climb only low, safe steps with a grown-up near.

#### Floor moves
1. Crawl on hands and knees on the mat.
2. Roll sideways slowly on the mat.
3. Climb low steps holding on.
4. Come down backwards or holding a hand.

#### Safe rules
1. One child on the steps at a time.
2. No pushing or jumping from high places.
3. Wash hands after floor play.'),
(10, 'Movement Games Again', '["10", "Movement Games Again", "march, dance, jump, roll, kick, balance, stretch", "soft balls, drum, mats, line on floor"]', '### Week 10 — Movement Games Again
- **Words / play focus:** march, dance, jump, roll, kick, balance, stretch.
- **Moves we remember:** March and freeze; Jump and land softly; Roll and kick the soft ball; Balance and stretch.
- **Favourite games:** Dance and stop with a clap; Roll the ball around the circle; Walk the balance line and clap for friends.
- **Things for play:** soft balls, drum, mats, line on floor.', '**TOPIC:** Movement Games Again

**Meaning:** We play all our movement games again. We move, stop, dance and rest together.

#### Moves we remember
1. March and freeze.
2. Jump and land softly.
3. Roll and kick the soft ball.
4. Balance and stretch.

#### Favourite games
1. Dance and stop with a clap.
2. Roll the ball around the circle.
3. Walk the balance line and clap for friends.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'creche' and s.subject_key = 'phe-movement-play' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'physical-health-education', 'Physical and Health Education', 'physical-health', 8, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Walking and Running Safely', '["1", "Walking and Running Safely", "walk and run in open space and stop on signal", "walk-run-stop game, marching to drum", "drum, open field or hall"]', '### Week 1 — Walking and Running Safely
- **Focus:** Exercise means moving our bodies to stay strong and healthy.
- **Children will be able to:** walk and run in open space and stop on signal.
- **Play activities:** walk-run-stop game, marching to drum.
- **Resources:** drum, open field or hall.', 'TOPIC: Walking and Running Safely

Meaning: Exercise means moving our bodies to stay strong and healthy.

Movement Words:
1. Walk — rìn. Run — sáré.
2. Stop when the drum stops.
3. Look where we are going.
4. Keep space between us and our friends.

Safety Words:
1. Run only in open places, not in class.
2. Do not push other children.
3. Drink water after running.'),
(2, 'Jumping', '["2", "Jumping", "jump with two feet and land softly", "jump over a line, jump-and-clap game", "chalk lines, mats"]', '### Week 2 — Jumping
- **Focus:** Jumping means pushing off the ground with our feet and landing again.
- **Children will be able to:** jump with two feet and land softly.
- **Play activities:** jump over a line, jump-and-clap game.
- **Resources:** chalk lines, mats.', 'TOPIC: Jumping

Meaning: Jumping means pushing off the ground with our feet and landing again.

Jumping Words:
1. Bend our knees.
2. Jump up with two feet — fò.
3. Land softly on two feet.
4. Jump over the line, not on our friends.

Safety Words:
1. Jump on soft ground or mats.
2. Keep space around us.
3. Tell an adult if we fall and hurt ourselves.'),
(3, 'Hopping and Galloping', '["3", "Hopping and Galloping", "hop on one foot with support; gallop in imitation with the teacher", "hop holding a hand, gallop around cones", "cones or bottles as markers"]', '### Week 3 — Hopping and Galloping
- **Focus:** Hopping means jumping on one foot. Galloping is running with one foot in front, like a horse.
- **Children will be able to:** hop on one foot with support; gallop in imitation with the teacher.
- **Play activities:** hop holding a hand, gallop around cones.
- **Resources:** cones or bottles as markers.', 'TOPIC: Hopping and Galloping

Meaning: Hopping means jumping on one foot. Galloping is running with one foot in front, like a horse.

Movement Words:
1. Hop, hop on one foot.
2. Change feet and hop again.
3. Gallop like a horse: clip, clop.
4. Hold a friend''s or adult''s hand if we wobble.

Safety Words:
1. Hop on flat, soft ground.
2. Rest when our legs are tired.
3. Wear shoes that fit well.'),
(4, 'Balancing', '["4", "Balancing", "walk along a line and stand on one foot briefly", "line walking, beanbag on head walk", "chalk line, beanbags"]', '### Week 4 — Balancing
- **Focus:** Balance means keeping our body steady without falling.
- **Children will be able to:** walk along a line and stand on one foot briefly.
- **Play activities:** line walking, beanbag on head walk.
- **Resources:** chalk line, beanbags.', 'TOPIC: Balancing

Meaning: Balance means keeping our body steady without falling.

Balancing Words:
1. Walk slowly on the line.
2. Hold our arms out like wings.
3. Stand on one foot. Count 1, 2, 3.
4. Look straight ahead.

Safety Words:
1. Balance close to the ground, not on high places.
2. An adult stays near us.
3. Soft ground keeps us safe if we wobble.'),
(5, 'Throwing and Catching', '["5", "Throwing and Catching", "throw a soft ball, let it bounce once, and catch with two hands", "partner throw-bounce-catch, rolling ball game", "soft balls"]', '### Week 5 — Throwing and Catching
- **Focus:** Throwing means sending a ball through the air. Catching means holding the ball when it comes to us.
- **Children will be able to:** throw a soft ball, let it bounce once, and catch with two hands.
- **Play activities:** partner throw-bounce-catch, rolling ball game.
- **Resources:** soft balls.', 'TOPIC: Throwing and Catching

Meaning: Throwing means sending a ball through the air. Catching means holding the ball when it comes to us.

Ball Words:
1. Hold the ball with two hands.
2. Throw gently to our friend.
3. Watch the ball coming.
4. Catch with two hands and hug the ball.

Safety Words:
1. Use soft balls only.
2. Do not throw at faces.
3. Roll the ball if catching is hard.'),
(6, 'Kicking a Ball', '["6", "Kicking a Ball", "kick a soft ball towards a target", "kicking to a target, gentle football play", "soft ball, cones or boxes"]', '### Week 6 — Kicking a Ball
- **Focus:** Kicking means hitting a ball with our foot.
- **Children will be able to:** kick a soft ball towards a target.
- **Play activities:** kicking to a target, gentle football play.
- **Resources:** soft ball, cones or boxes.', 'TOPIC: Kicking a Ball

Meaning: Kicking means hitting a ball with our foot.

Kicking Words:
1. Stand beside the ball.
2. Swing our leg gently.
3. Kick the ball to the target.
4. Bọ́ọ̀lù is ball in Yoruba.

Safety Words:
1. Kick gently, not at people.
2. Wear shoes when kicking.
3. Take turns. Everyone gets a kick.'),
(7, 'Moving to the Drum', '["7", "Moving to the Drum", "move fast/slow and stop/start with drum beats", "drum dance: fast, slow, freeze", "drum, bottle tops in a sealed tin"]', '### Week 7 — Moving to the Drum
- **Focus:** A drum makes beats. Our bodies can move fast or slow with the beats.
- **Children will be able to:** move fast/slow and stop/start with drum beats.
- **Play activities:** drum dance: fast, slow, freeze.
- **Resources:** drum, bottle tops in a sealed tin.', 'TOPIC: Moving to the Drum

Meaning: A drum makes beats. Our bodies can move fast or slow with the beats.

Drum Movement Words:
1. Fast beats — move fast.
2. Slow beats — move slowly.
3. No beats — freeze like a statue.
4. Ìlù is drum in Yoruba.

Dance Words:
1. Dance — jó. Clap — pàtẹ́wọ́.
2. Move our arms, legs and whole body.
3. Give friends space to dance.'),
(8, 'Stretching Like Animals', '["8", "Stretching Like Animals", "stretch tall, curl small and move like animals", "animal stretches: giraffe tall, cat stretch, frog jumps", "animal picture cards"]', '### Week 8 — Stretching Like Animals
- **Focus:** Stretching means making our bodies long and loose before and after play.
- **Children will be able to:** stretch tall, curl small and move like animals.
- **Play activities:** animal stretches: giraffe tall, cat stretch, frog jumps.
- **Resources:** animal picture cards.', 'TOPIC: Stretching Like Animals

Meaning: Stretching means making our bodies long and loose before and after play.

Animal Stretches:
1. Giraffe: stretch tall to reach leaves.
2. Cat (ológbò): stretch our backs.
3. Frog: crouch small, then jump.
4. Snake: wiggle slowly on the mat.

Body Words:
1. Stretch gently. Do not force our bodies.
2. Breathe slowly.
3. Stop if anything hurts.'),
(9, 'Obstacle Play', '["9", "Obstacle Play", "crawl, step over and go around simple obstacles safely", "simple obstacle course: crawl under a stable low bench with padded edge and mat underneath, step over line, walk around cones; shade and water breaks", "mats, cones, low table (adult supervised)"]', '### Week 9 — Obstacle Play
- **Focus:** An obstacle is something in our path that we go over, under or around.
- **Children will be able to:** crawl, step over and go around simple obstacles safely.
- **Play activities:** simple obstacle course: crawl under a stable low bench with padded edge and mat underneath, step over line, walk around cones; shade and water breaks.
- **Resources:** mats, cones, low table (adult supervised).', 'TOPIC: Obstacle Play

Meaning: An obstacle is something in our path that we go over, under or around.

Obstacle Words:
1. Crawl under.
2. Step over.
3. Walk around.
4. Wait for our turn at each obstacle.

Safety Words:
1. An adult watches the obstacle course. Nobody stands on the bench.
2. No pushing or rushing.
3. Soft mats keep us safe.'),
(10, 'Revision: Movement Games', '["10", "Revision: Movement Games", "show walking, jumping, balancing, ball skills and dancing in games", "movement stations, drum dance, ball games", "soft balls, drum, chalk lines, mats"]', '### Week 10 — Revision: Movement Games
- **Focus:** Revision means doing again what we learned, so our bodies remember it well.
- **Children will be able to:** show walking, jumping, balancing, ball skills and dancing in games.
- **Play activities:** movement stations, drum dance, ball games.
- **Resources:** soft balls, drum, chalk lines, mats.', 'TOPIC: Revision: Movement Games

Meaning: Revision means doing again what we learned, so our bodies remember it well.

Things We Learned:
1. Walking and running safely, stopping on signal.
2. Jumping with two feet and landing softly.
3. Hopping, galloping and balancing on a line.
4. Throwing, catching and kicking a soft ball.
5. Moving fast and slow to the drum.
6. Stretching like animals and obstacle play.

Words to Remember:
1. Exercise keeps our bodies strong and healthy.
2. Drink water after playing.
3. Tell an adult if we fall or feel sick.
4. We rest, drink water, and wash hands after playing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'physical-health-education', 'Physical and Health Education', 'physical-health', 9, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Physical & Health Education. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Warming up and stretching', '["1", "Warming up and stretching", "warm up the body and stretch arms, legs and trunk safely", "follow-the-leader warm-up circle", "open space, mats"]', '### Week 1 — Warming up and stretching
- **Subtopics:** Warm-up movements; Safety.
- **Objectives:** pupils warm up the body and stretch arms, legs and trunk safely.
- **Activities:** follow-the-leader warm-up circle.
- **Resources:** open space, mats.', 'TOPIC: Warming up and stretching

Meaning: Warming up prepares the body for exercise. Stretching makes muscles ready and helps prevent injury.

Warm-up movements:
1. March on the spot and swing arms.
2. Reach up tall like a palm tree.
3. Bend side to side slowly.
4. Roll shoulders round.
5. Shake hands and feet gently.

Safety:
1. Warm up before running games.
2. Stop and tell the teacher if anything hurts.
3. Drink water after exercise.'),
(2, 'Walking and running safely', '["2", "Walking and running safely", "walk and run in a line and in open space, stopping on signal", "traffic-light game: green go, red stop", "cones/markers, whistle"]', '### Week 2 — Walking and running safely
- **Subtopics:** Movements; Safety.
- **Objectives:** pupils walk and run in a line and in open space, stopping on signal.
- **Activities:** traffic-light game: green go, red stop.
- **Resources:** cones/markers, whistle.', 'TOPIC: Walking and running safely

Meaning: Walking and running build strong legs and a healthy heart. We watch where we are going.

Movements:
1. Walk tall with arms swinging.
2. Run lightly on the front of the feet.
3. Stop quickly and safely on the signal.
4. Change direction without bumping friends.

Safety:
1. Look ahead while running.
2. Give friends space.
3. Run only in the marked area.'),
(3, 'Jumping and hopping', '["3", "Jumping and hopping", "jump with two feet and hop on one foot, landing softly", "jumping over lines and into hoops", "hoops, chalk lines, mats"]', '### Week 3 — Jumping and hopping
- **Subtopics:** Movements; Safety.
- **Objectives:** pupils jump with two feet and hop on one foot, landing softly.
- **Activities:** jumping over lines and into hoops.
- **Resources:** hoops, chalk lines, mats.', 'TOPIC: Jumping and hopping

Meaning: Jumping pushes off with the feet and lands softly with bent knees. Hopping uses one foot.

Movements:
1. Two-foot jump forward.
2. Jump up and clap hands.
3. Hop on the right foot, then the left.
4. Land softly like a cat.

Safety:
1. Bend knees when landing.
2. Jump only onto mats or soft ground.
3. Wait for your turn.'),
(4, 'Balancing', '["4", "Balancing", "balance on one foot and walk along a line or low beam with support", "line walking; beanbag-on-head walk", "chalk line, low beam, beanbags"]', '### Week 4 — Balancing
- **Subtopics:** Balancing skills; Safety.
- **Objectives:** pupils balance on one foot and walk along a line or low beam with support.
- **Activities:** line walking; beanbag-on-head walk.
- **Resources:** chalk line, low beam, beanbags.', 'TOPIC: Balancing

Meaning: Balance means keeping the body steady without falling. Arms stretched out help us balance.

Balancing skills:
1. Stand on one foot like a flamingo.
2. Walk heel-to-toe along a line.
3. Carry a beanbag on the head while walking.
4. Freeze in a statue shape.

Safety:
1. Use a low beam only, with an adult near.
2. Step off safely if you wobble.
3. Bare feet or firm shoes grip better.'),
(5, 'Throwing and catching a soft ball', '["5", "Throwing and catching a soft ball", "throw underarm and catch a big soft ball with two hands", "partner throw-and-catch; target throwing into a basket", "big soft balls, baskets"]', '### Week 5 — Throwing and catching a soft ball
- **Subtopics:** Skills; Safety.
- **Objectives:** pupils throw underarm and catch a big soft ball with two hands.
- **Activities:** partner throw-and-catch; target throwing into a basket.
- **Resources:** big soft balls, baskets.', 'TOPIC: Throwing and catching a soft ball

Meaning: Throwing sends the ball away; catching stops it safely with two hands and eyes on the ball.

Skills:
1. Hold the ball with two hands.
2. Throw underarm, swinging the arm forward.
3. Watch the ball into the hands.
4. Catch with two hands and hug the ball.

Safety:
1. Soft balls only at this age.
2. Throw only when a friend is ready.
3. Never throw at faces.'),
(6, 'Kicking and dribbling a ball', '["6", "Kicking and dribbling a ball", "kick a ball to a target and dribble slowly with small touches", "kick-to-target gates; slow dribbling round markers", "soft footballs, markers"]', '### Week 6 — Kicking and dribbling a ball
- **Subtopics:** Skills; Safety.
- **Objectives:** pupils kick a ball to a target and dribble slowly with small touches.
- **Activities:** kick-to-target gates; slow dribbling round markers.
- **Resources:** soft footballs, markers.', 'TOPIC: Kicking and dribbling a ball

Meaning: Kicking uses the inside of the foot to send the ball. Dribbling moves the ball with small, gentle touches.

Skills:
1. Stand beside the ball.
2. Kick with the inside of the foot.
3. Aim at the target gate.
4. Dribble slowly, keeping the ball close.

Safety:
1. Kick only in the marked area.
2. Watch for friends before kicking.
3. Stop the ball with the sole of the foot.'),
(7, 'Skipping, galloping and moving to rhythm', '["7", "Skipping, galloping and moving to rhythm", "skip, gallop and move in time to claps or drum beats", "rhythm movement circle with drum", "drum"]', '### Week 7 — Skipping, galloping and moving to rhythm
- **Subtopics:** Movements; Safety.
- **Objectives:** pupils skip, gallop and move in time to claps or drum beats.
- **Activities:** rhythm movement circle with drum.
- **Resources:** drum.', 'TOPIC: Skipping, galloping and moving to rhythm

Meaning: Skipping is a step-hop pattern. Galloping moves with one foot always leading, like a horse.

Movements:
1. Gallop forward with a leading foot.
2. Skip: step, hop, step, hop.
3. Move fast and slow with the drum.
4. Freeze when the drum stops.

Safety:
1. Keep space between movers.
2. Land softly on hops.'),
(8, 'Obstacle course', '["8", "Obstacle course", "move over, under, through and around obstacles in order", "simple obstacle course circuit", "hoops, cones, low bench, tunnel/box, mats"]', '### Week 8 — Obstacle course
- **Subtopics:** Course actions; Safety.
- **Objectives:** pupils move over, under, through and around obstacles in order.
- **Activities:** simple obstacle course circuit.
- **Resources:** hoops, cones, low bench, tunnel/box, mats.', 'TOPIC: Obstacle course

Meaning: An obstacle course is a path of challenges: over, under, through and around.

Course actions:
1. Step over a low hurdle.
2. Crawl through a tunnel.
3. Walk around cones in a zigzag.
4. Jump into hoops.
5. Balance along a line.

Safety:
1. One child on each obstacle at a time.
2. An adult watches each station.
3. Walk back to the start outside the course.'),
(9, 'Team games: relay and follow the leader', '["9", "Team games: relay and follow the leader", "take turns in a simple relay and copy a leader''s movements", "beanbag relay; follow-the-leader parade", "beanbags, batons (soft)"]', '### Week 9 — Team games: relay and follow the leader
- **Subtopics:** Relay rules; Follow the leader.
- **Objectives:** pupils take turns in a simple relay and copy a leader''s movements.
- **Activities:** beanbag relay; follow-the-leader parade.
- **Resources:** beanbags, batons (soft).', 'TOPIC: Team games: relay and follow the leader

Meaning: A relay is a team race where members take turns. Good teams cheer for every member.

Relay rules:
1. Run to the marker and back.
2. Pass the beanbag to the next friend.
3. Wait behind the line for your turn.
4. Cheer for your team.

Follow the leader:
1. Copy the leader''s movements.
2. Take turns to lead.
3. Move safely in the line.'),
(10, 'Revision: fitness circuit', '["10", "Revision: fitness circuit", "show the term''s movements in a fun circuit", "fitness stations circuit with water breaks", "all term PHE equipment"]', '### Week 10 — Revision: fitness circuit
- **Subtopics:** Stations; Healthy habits.
- **Objectives:** pupils show the term''s movements in a fun circuit.
- **Activities:** fitness stations circuit with water breaks.
- **Resources:** all term PHE equipment.', 'TOPIC: Revision: fitness circuit

Meaning: A fitness circuit practises many movements one station at a time.

Stations:
1. Warm-up stretches.
2. Jumping and hopping.
3. Balancing on a line.
4. Throwing and catching.
5. Kicking to a target.
6. Skipping and galloping.

Healthy habits:
1. Drink water before and after exercise.
2. Rest when tired.
3. Wash hands after outdoor play.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'physical-health-education' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('creche', 'poem-rhymes-songs', 'Poem — Rhymes and Songs', 'rhymes', 6, true, '["Week", "Topic", "Words / play focus", "Things for play"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Hello Song — Good Morning', '["1", "Hello Song — Good Morning", "hello, good morning, wave, clap", "drum or shaker"]', '### Week 1 — Hello Song — Good Morning
- **Words / play focus:** hello, good morning, wave, clap.
- **The song:** “Hello, hello, good morning!”; “Hello, hello, how are you?”; We wave to a friend; We clap and smile.
- **Actions:** Wave one hand, then two hands; Clap to the beat; Turn around slowly and say hello again.
- **Things for play:** drum or shaker.', '**TOPIC:** Hello Song — Good Morning

**Meaning:** A hello song greets our friends. We wave, clap and smile as we sing.

#### The song
1. “Hello, hello, good morning!”
2. “Hello, hello, how are you?”
3. We wave to a friend.
4. We clap and smile.

#### Actions
1. Wave one hand, then two hands.
2. Clap to the beat.
3. Turn around slowly and say hello again.'),
(2, 'Head, Shoulders, Knees and Toes', '["2", "Head, Shoulders, Knees and Toes", "head, shoulders, knees, toes, eyes, ears, mouth, nose", "none — body actions"]', '### Week 2 — Head, Shoulders, Knees and Toes
- **Words / play focus:** head, shoulders, knees, toes, eyes, ears, mouth, nose.
- **The song:** “Head, shoulders, knees and toes, knees and toes.”; “Head, shoulders, knees and toes, knees and toes.”; “Eyes and ears and mouth and nose.”; “Head, shoulders, knees and toes, knees and toes.”.
- **Actions:** Touch head, then shoulders; Touch knees, then toes; Point to eyes, ears, mouth and nose; Sing slowly first, then a little faster.
- **Things for play:** none — body actions.', '**TOPIC:** Head, Shoulders, Knees and Toes

**Meaning:** This song names parts of our body. We touch each part as we sing.

#### The song
1. “Head, shoulders, knees and toes, knees and toes.”
2. “Head, shoulders, knees and toes, knees and toes.”
3. “Eyes and ears and mouth and nose.”
4. “Head, shoulders, knees and toes, knees and toes.”

#### Actions
1. Touch head, then shoulders.
2. Touch knees, then toes.
3. Point to eyes, ears, mouth and nose.
4. Sing slowly first, then a little faster.'),
(3, 'Rain, Rain, Go Away', '["3", "Rain, Rain, Go Away", "rain, go away, come again, play", "picture of rain and sun, shakers"]', '### Week 3 — Rain, Rain, Go Away
- **Words / play focus:** rain, go away, come again, play.
- **The rhyme:** “Rain, rain, go away,”; “Come again another day.”; “Little children want to play.”; “Rain, rain, go away.”.
- **Actions and sounds:** Wiggle fingers down like rain; Wave hands to send rain away; Shake shakers softly like rain sounds; Jump and play when the sun comes.
- **Things for play:** picture of rain and sun, shakers.', '**TOPIC:** Rain, Rain, Go Away

**Meaning:** Rain falls from the sky. In this rhyme we ask the rain to go so we can play outside.

#### The rhyme
1. “Rain, rain, go away,”
2. “Come again another day.”
3. “Little children want to play.”
4. “Rain, rain, go away.”

#### Actions and sounds
1. Wiggle fingers down like rain.
2. Wave hands to send rain away.
3. Shake shakers softly like rain sounds.
4. Jump and play when the sun comes.'),
(4, 'Baa, Baa, Black Sheep', '["4", "Baa, Baa, Black Sheep", "sheep, wool, bag, master, dame, boy", "toy sheep or picture, soft wool or cotton wool in a sealed bag (grown-up holds it; watch for mouthing)"]', '### Week 4 — Baa, Baa, Black Sheep
- **Words / play focus:** sheep, wool, bag, master, dame, boy.
- **The rhyme:** “Baa, baa, black sheep, have you any wool?”; “Yes sir, yes sir, three bags full.”; “One for the master, one for the dame,”; “One for the little boy who lives down the lane.”.
- **Actions:** Make a sheep sound — baa, baa; Count three bags on fingers: one, two, three; Pretend to carry a soft bag of wool.
- **Things for play:** toy sheep or picture, soft wool or cotton wool in a sealed bag (grown-up holds it; watch for mouthing).', '**TOPIC:** Baa, Baa, Black Sheep

**Meaning:** A sheep gives soft wool. In this rhyme the sheep has three bags of wool to share.

#### The rhyme
1. “Baa, baa, black sheep, have you any wool?”
2. “Yes sir, yes sir, three bags full.”
3. “One for the master, one for the dame,”
4. “One for the little boy who lives down the lane.”

#### Actions
1. Make a sheep sound — baa, baa.
2. Count three bags on fingers: one, two, three.
3. Pretend to carry a soft bag of wool.'),
(5, 'The Wheels on the Bus', '["5", "The Wheels on the Bus", "bus, wheels, round, wipers, horn, beep", "toy bus or picture, chairs side by side against a wall, or a mat"]', '### Week 5 — The Wheels on the Bus
- **Words / play focus:** bus, wheels, round, wipers, horn, beep.
- **The song:** “The wheels on the bus go round and round,”; “Round and round, round and round.”; “The wheels on the bus go round and round,”; “All through the town.”.
- **More verses and actions:** “The wipers on the bus go swish, swish, swish” — arms swing side to side; “The horn on the bus goes beep, beep, beep” — press a pretend horn; We sit on a mat or on chairs against the wall like a bus and bounce gently. No standing on chairs.
- **Things for play:** toy bus or picture, chairs side by side against a wall, or a mat.', '**TOPIC:** The Wheels on the Bus

**Meaning:** A bus carries many people. Its wheels go round and round as it moves.

#### The song
1. “The wheels on the bus go round and round,”
2. “Round and round, round and round.”
3. “The wheels on the bus go round and round,”
4. “All through the town.”

#### More verses and actions
1. “The wipers on the bus go swish, swish, swish” — arms swing side to side.
2. “The horn on the bus goes beep, beep, beep” — press a pretend horn.
3. We sit on a mat or on chairs against the wall like a bus and bounce gently. No standing on chairs.'),
(6, 'Five Little Fingers', '["6", "Five Little Fingers", "one, two, three, four, five, fingers, wiggle", "hands"]', '### Week 6 — Five Little Fingers
- **Words / play focus:** one, two, three, four, five, fingers, wiggle.
- **The rhyme:** “One little, two little, three little fingers,”; “Four little, five little fingers on my hand.”; We wiggle fingers as we count; We clap at the end.
- **Actions:** Hold up one finger, then two, three, four, five; Wiggle all five fingers; Count the other hand too.
- **Things for play:** hands.', '**TOPIC:** Five Little Fingers

**Meaning:** We have five fingers on one hand. This rhyme counts and wiggles each finger.

#### The rhyme
1. “One little, two little, three little fingers,”
2. “Four little, five little fingers on my hand.”
3. We wiggle fingers as we count.
4. We clap at the end.

#### Actions
1. Hold up one finger, then two, three, four, five.
2. Wiggle all five fingers.
3. Count the other hand too.'),
(7, 'Incy Wincy Spider', '["7", "Incy Wincy Spider", "spider, waterspout (the water pipe or pump on a house), rain, sun, climb", "picture of spider, sun and rain"]', '### Week 7 — Incy Wincy Spider
- **Words / play focus:** spider, waterspout (the water pipe or pump on a house), rain, sun, climb.
- **The rhyme:** “Incy Wincy spider climbed up the waterspout” — the water pipe or pump on a house; “Down came the rain and washed the spider out.”; “Out came the sun and dried up all the rain.”; “Incy Wincy spider climbed up again.”.
- **Actions:** Fingers walk up like a spider; Wiggle fingers down like rain; Make a big sun circle with arms; Fingers climb up again.
- **Things for play:** picture of spider, sun and rain.', '**TOPIC:** Incy Wincy Spider

**Meaning:** A tiny spider climbs up, rain washes it down, then the sun dries the rain and it climbs again.

#### The rhyme
1. “Incy Wincy spider climbed up the waterspout” — the water pipe or pump on a house.
2. “Down came the rain and washed the spider out.”
3. “Out came the sun and dried up all the rain.”
4. “Incy Wincy spider climbed up again.”

#### Actions
1. Fingers walk up like a spider.
2. Wiggle fingers down like rain.
3. Make a big sun circle with arms.
4. Fingers climb up again.'),
(8, 'If You''re Happy and You Know It', '["8", "If You''re Happy and You Know It", "happy, clap, stamp, shout hooray", "drum"]', '### Week 8 — If You''re Happy and You Know It
- **Words / play focus:** happy, clap, stamp, shout hooray.
- **The song:** “If you''re happy and you know it, clap your hands.” (clap, clap); “If you''re happy and you know it, clap your hands.” (clap, clap); “If you''re happy and you know it, and you really want to show it,”; “If you''re happy and you know it, clap your hands.” (clap, clap).
- **More verses:** Stamp your feet (stamp, stamp); Shout hooray (“Hooray!”); Nod your head; Do all three together.
- **Things for play:** drum.', '**TOPIC:** If You''re Happy and You Know It

**Meaning:** When we are happy, we clap, stamp and shout hooray. This song shows happy feelings with actions.

#### The song
1. “If you''re happy and you know it, clap your hands.” (clap, clap)
2. “If you''re happy and you know it, clap your hands.” (clap, clap)
3. “If you''re happy and you know it, and you really want to show it,”
4. “If you''re happy and you know it, clap your hands.” (clap, clap)

#### More verses
1. Stamp your feet (stamp, stamp).
2. Shout hooray (“Hooray!”).
3. Nod your head.
4. Do all three together.'),
(9, 'Bàtà Mi — My Shoes Song', '["9", "Bàtà Mi — My Shoes Song", "bàtà (shoes), kòkòká (ko-ko-ka shoe sound), walk, dance", "shoes, drum"]', '### Week 9 — Bàtà Mi — My Shoes Song
- **Words / play focus:** bàtà (shoes), kòkòká (ko-ko-ka shoe sound), walk, dance.
- **The song:** “Bàtà mi á dún kòkòká.”; “Bàtà mi á dún kòkòká.”; Bàtà means shoes; Kòkòká (ko-ko-ka) is the sound the shoes make.
- **Actions:** March in place to the beat; Tap shoes gently on the floor; Dance in a circle with friends.
- **Things for play:** shoes, drum.', '**TOPIC:** Bàtà Mi — My Shoes Song

**Meaning:** This Yoruba song says that a child who reads well walks in shoes that go kòkòká (ko-ko-ka). We sing only the chorus and tap the beat — no reading is expected in Creche.

#### The song
1. “Bàtà mi á dún kòkòká.”
2. “Bàtà mi á dún kòkòká.”
3. Bàtà means shoes.
4. Kòkòká (ko-ko-ka) is the sound the shoes make.

#### Actions
1. March in place to the beat.
2. Tap shoes gently on the floor.
3. Dance in a circle with friends.'),
(10, 'Favourite Rhymes Again', '["10", "Favourite Rhymes Again", "hello song, body song, rain, bus, spider, happy, bàtà mi", "drum, shakers, picture cards"]', '### Week 10 — Favourite Rhymes Again
- **Words / play focus:** hello song, body song, rain, bus, spider, happy, bàtà mi.
- **Rhymes we remember:** Hello song and Head, Shoulders, Knees and Toes; Rain, Rain, Go Away and Incy Wincy Spider; The Wheels on the Bus and Five Little Fingers; If You''re Happy and Bàtà Mi.
- **Singing play:** Each child points to a favourite rhyme picture; We sing and dance together; We clap for our friends.
- **Things for play:** drum, shakers, picture cards.', '**TOPIC:** Favourite Rhymes Again

**Meaning:** We sing our favourite rhymes again. We clap, dance and do all the actions we love.

#### Rhymes we remember
1. Hello song and Head, Shoulders, Knees and Toes.
2. Rain, Rain, Go Away and Incy Wincy Spider.
3. The Wheels on the Bus and Five Little Fingers.
4. If You''re Happy and Bàtà Mi.

#### Singing play
1. Each child points to a favourite rhyme picture.
2. We sing and dance together.
3. We clap for our friends.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'creche' and s.subject_key = 'poem-rhymes-songs' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'rhymes-poems', 'Rhymes and Poems', 'rhymes', 4, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Head, Shoulders, Knees and Toes', '["1", "Head, Shoulders, Knees and Toes", "sing and point to body parts", "singing with actions, slow then fast", "body picture card"]', '### Week 1 — Head, Shoulders, Knees and Toes
- **Focus:** A rhyme is a short song or poem we sing or say, often with actions.
- **Children will be able to:** sing and point to body parts.
- **Play activities:** singing with actions, slow then fast.
- **Resources:** body picture card.', 'TOPIC: Head, Shoulders, Knees and Toes

Meaning: A rhyme is a short song or poem we sing or say, often with actions.

The Rhyme:
1. Head, shoulders, knees and toes, knees and toes.
2. Head, shoulders, knees and toes, knees and toes.
3. Eyes and ears and mouth and nose.
4. Head, shoulders, knees and toes, knees and toes.

Body Words:
1. Head — orí. Shoulders — èjìká.
2. Knees — orúnkún. Toes — ìka ẹsẹ̀.
3. Eyes see, ears hear, nose smells.'),
(2, 'One, Two, Buckle My Shoe', '["2", "One, Two, Buckle My Shoe", "say numbers 1–5 in a rhyme (6–10 join later in term)", "number rhyme verses 1–5 with finger counting, marching", "number cards 1–5"]', '### Week 2 — One, Two, Buckle My Shoe
- **Focus:** A counting rhyme helps us remember numbers in order.
- **Children will be able to:** say numbers 1–5 in a rhyme (6–10 join later in term).
- **Play activities:** number rhyme verses 1–5 with finger counting, marching.
- **Resources:** number cards 1–5.', 'TOPIC: One, Two, Buckle My Shoe

Meaning: A counting rhyme helps us remember numbers in order.

The Rhyme:
1. One, two, buckle my shoe.
2. Three, four, knock at the door.
3. Five, six, pick up sticks.
4. Later in term we add: seven, eight, lay them straight; nine, ten, a big fat hen.

Number Words:
1. We count 1, 2, 3, 4, 5.
2. Numbers 6 to 10 join the rhyme later in term.
3. Two hands have ten fingers.'),
(3, 'Rain, Rain, Go Away', '["3", "Rain, Rain, Go Away", "sing the rain rhyme and talk about rainy days", "singing with rain actions, umbrella mime", "umbrella picture"]', '### Week 3 — Rain, Rain, Go Away
- **Focus:** Rain falls from clouds. Rain helps plants grow.
- **Children will be able to:** sing the rain rhyme and talk about rainy days.
- **Play activities:** singing with rain actions, umbrella mime.
- **Resources:** umbrella picture.', 'TOPIC: Rain, Rain, Go Away

Meaning: Rain falls from clouds. Rain helps plants grow.

The Rhyme:
1. Rain, rain, go away.
2. Come again another day.
3. Little children want to play.
4. Rain, rain, go away.

Rain Words:
1. Òjò is rain in Yoruba.
2. Rain fills our water pots and wells.
3. Plants drink rain and grow.
4. We stay inside during thunder and lightning.'),
(4, 'Bàtà Mi Á Dún Kòkòkà (My Shoe Will Sound)', '["4", "Bàtà Mi Á Dún Kòkòkà (My Shoe Will Sound)", "sing the Yoruba shoe rhyme and march to the beat", "singing and marching, tapping shoes to the beat", "drum"]', '### Week 4 — Bàtà Mi Á Dún Kòkòkà (My Shoe Will Sound)
- **Focus:** Bàtà means shoe in Yoruba. This rhyme is about new shoes that make a happy sound.
- **Children will be able to:** sing the Yoruba shoe rhyme and march to the beat.
- **Play activities:** singing and marching, tapping shoes to the beat.
- **Resources:** drum.', 'TOPIC: Bàtà Mi Á Dún Kòkòkà (My Shoe Will Sound)

Meaning: Bàtà means shoe in Yoruba. This rhyme is about new shoes that make a happy sound.

The Rhyme:
1. Bàtà mi á dún kòkòkà.
2. Bàtà mi á dún kòkòkà.
3. Bí mo bá lọ sí ilé-ìwé,
4. Bàtà mi á dún kòkòkà.

Words in the Rhyme:
1. Bàtà — shoe.
2. Ilé-ìwé — school.
3. Kòkòkà — the sound of shoes walking.
4. We march proudly to school in our shoes.'),
(5, 'If You''re Happy and You Know It', '["5", "If You''re Happy and You Know It", "sing and do clap, stamp and shout actions", "action singing, happy-face game", "none"]', '### Week 5 — If You''re Happy and You Know It
- **Focus:** Happy means feeling good and smiling. This rhyme lets us show happiness with actions.
- **Children will be able to:** sing and do clap, stamp and shout actions.
- **Play activities:** action singing, happy-face game.
- **Resources:** none.', 'TOPIC: If You''re Happy and You Know It

Meaning: Happy means feeling good and smiling. This rhyme lets us show happiness with actions.

The Rhyme:
1. If you''re happy and you know it, clap your hands.
2. If you''re happy and you know it, clap your hands.
3. If you''re happy and you know it, and you really want to show it,
4. If you''re happy and you know it, clap your hands.

Action Verses:
1. Stamp your feet.
2. Shout: Hurray!
3. Clap — pàtẹ́wọ́. Dance — jó.'),
(6, 'Old MacDonald Had a Farm', '["6", "Old MacDonald Had a Farm", "sing animal sounds: hen, goat, cow, dog", "animal sound singing, animal picture cards", "animal picture cards"]', '### Week 6 — Old MacDonald Had a Farm
- **Focus:** A farm is a place where people keep animals and grow food.
- **Children will be able to:** sing animal sounds: hen, goat, cow, dog.
- **Play activities:** animal sound singing, animal picture cards.
- **Resources:** animal picture cards.', 'TOPIC: Old MacDonald Had a Farm

Meaning: A farm is a place where people keep animals and grow food.

The Rhyme:
1. Old MacDonald had a farm, E-I-E-I-O.
2. And on that farm he had a cock, E-I-E-I-O.
3. With a kokoroko here and a kokoroko there.
4. Here a kokoroko, there a kokoroko, everywhere a kokoroko.
5. Old MacDonald had a farm, E-I-E-I-O.

Animal Verses:
1. Goat (ewúrẹ́) — mee, mee.
2. Cow (màlúù) — moo, moo.
3. Dog (ajá) — woof, woof.
4. Cat (ológbò) — meow, meow.'),
(7, 'Ìyá Ni Wúrà (Mother Is Gold)', '["7", "Ìyá Ni Wúrà (Mother Is Gold)", "sing the Yoruba mother song with gentle actions", "gentle singing, rocking a doll, thank-you words for mothers", "doll"]', '### Week 7 — Ìyá Ni Wúrà (Mother Is Gold)
- **Focus:** Ìyá means mother and wúrà means gold in Yoruba. Mothers are precious like gold.
- **Children will be able to:** sing the Yoruba mother song with gentle actions.
- **Play activities:** gentle singing, rocking a doll, thank-you words for mothers.
- **Resources:** doll.', 'TOPIC: Ìyá Ni Wúrà (Mother Is Gold)

Meaning: Ìyá means mother and wúrà means gold in Yoruba. Mothers are precious like gold.

The Song:
1. Ìyá ni wúrà, bàbá ni dígí.
2. Ìyá ni wúrà, bàbá ni dígí.
3. Ìyá kò ṣeé fowó rà.
4. Ìyá ni wúrà, bàbá ni dígí.

Words in the Song:
1. Ìyá — mother. Bàbá — father.
2. Bàbá ni dígí — father is a mirror; we look to him.
3. Wúrà — gold. Dígí — mirror.
4. Mothers and fathers love and care for us.
5. We say: Ẹ ṣé — thank you.'),
(8, 'Twinkle, Twinkle, Little Star', '["8", "Twinkle, Twinkle, Little Star", "sing the star rhyme and talk about night", "singing with star actions, night picture talk", "star and moon picture cards"]', '### Week 8 — Twinkle, Twinkle, Little Star
- **Focus:** Stars shine in the sky at night. The moon also shines at night.
- **Children will be able to:** sing the star rhyme and talk about night.
- **Play activities:** singing with star actions, night picture talk.
- **Resources:** star and moon picture cards.', 'TOPIC: Twinkle, Twinkle, Little Star

Meaning: Stars shine in the sky at night. The moon also shines at night.

The Rhyme:
1. Twinkle, twinkle, little star.
2. How I wonder what you are.
3. Up above the world so high.
4. Like a diamond in the sky.
5. Twinkle, twinkle, little star.
6. How I wonder what you are.

Night Words:
1. Ìràwọ̀ is star. Òṣùpá is moon.
2. At night we brush our teeth and sleep.
3. Sleep helps us grow strong.'),
(9, 'Baa, Baa, Black Sheep', '["9", "Baa, Baa, Black Sheep", "sing the sheep rhyme and talk about wool and sharing", "singing, wool/cotton touching, sharing talk", "cotton wool"]', '### Week 9 — Baa, Baa, Black Sheep
- **Focus:** Wool is the soft hair of a sheep. People use wool to make clothes.
- **Children will be able to:** sing the sheep rhyme and talk about wool and sharing.
- **Play activities:** singing, wool/cotton touching, sharing talk.
- **Resources:** cotton wool.', 'TOPIC: Baa, Baa, Black Sheep

Meaning: Wool is the soft hair of a sheep. People use wool to make clothes.

The Rhyme:
1. Baa, baa, black sheep, have you any wool?
2. Yes sir, yes sir, three bags full.
3. One for my master, one for my dame,
4. And one for the little boy who lives down the lane.

Sharing Words:
1. The sheep shared three bags of wool.
2. Sharing makes everyone happy.
3. Àgùntàn is sheep in Yoruba.
4. Master means the owner. Dame means the lady. Lane means a narrow path.'),
(10, 'Revision: Rhyme Concert', '["10", "Revision: Rhyme Concert", "sing term rhymes with actions", "rhyme concert, choosing favourite rhymes", "drum, shakers, picture cards"]', '### Week 10 — Revision: Rhyme Concert
- **Focus:** Revision means singing again what we learned, so we remember it well.
- **Children will be able to:** sing term rhymes with actions.
- **Play activities:** rhyme concert, choosing favourite rhymes.
- **Resources:** drum, shakers, picture cards.', 'TOPIC: Revision: Rhyme Concert

Meaning: Revision means singing again what we learned, so we remember it well.

Rhymes We Learned:
1. Head, Shoulders, Knees and Toes.
2. One, Two, Buckle My Shoe.
3. Rain, Rain, Go Away.
4. Bàtà Mi Á Dún Kòkòkà.
5. If You''re Happy and You Know It.
6. Old MacDonald Had a Farm.
7. Ìyá Ni Wúrà.
8. Twinkle, Twinkle, Little Star.
9. Baa, Baa, Black Sheep.

Words to Remember:
1. We sing with clear, happy voices.
2. We do the actions gently.
3. We clap for our friends after singing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'rhymes-poems' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'rhymes-poems', 'Rhymes and Poems', 'rhymes', 4, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Short rhymes for memory, rhythm and joyful language, with actions. Rhymes below are simple MOA classroom rhymes unless marked traditional; light Yoruba words — tone marks to be vetted by a Yoruba teacher.", "Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Rhymes & Poems. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Greeting rhyme', '["1", "Greeting rhyme", "recite a greeting rhyme with actions and greet politely", "call-and-response rhyme with waving actions", "greeting picture cards"]', '### Week 1 — Greeting rhyme
- **Subtopics:** Rhyme: Good Morning (MOA classroom rhyme); Words that rhyme.
- **Objectives:** pupils recite a greeting rhyme with actions and greet politely.
- **Activities:** call-and-response rhyme with waving actions.
- **Resources:** greeting picture cards.', 'TOPIC: Greeting rhyme

Meaning: A rhyme is a short poem with words that sound alike at the ends of lines. Rhymes are fun to say together.

Rhyme: Good Morning (MOA classroom rhyme):
1. Good morning, good morning, how do you do?
2. I am fine and happy, and how are you?
3. We greet our teacher, we greet our friends,
4. A happy morning that never ends!

Words that rhyme:
1. do and you sound alike.
2. friends and ends sound alike.'),
(2, 'Counting rhyme 1 to 10', '["2", "Counting rhyme 1 to 10", "recite a counting rhyme and show numbers on fingers", "finger counting rhyme in a circle", "number cards 1–10"]', '### Week 2 — Counting rhyme 1 to 10
- **Subtopics:** Rhyme: One, Two, Buckle My Shoe (traditional, adapted); Counting on.
- **Objectives:** pupils recite a counting rhyme and show numbers on fingers.
- **Activities:** finger counting rhyme in a circle.
- **Resources:** number cards 1–10.', 'TOPIC: Counting rhyme 1 to 10

Meaning: A counting rhyme helps us remember numbers in order while we play.

Rhyme: One, Two, Buckle My Shoe (traditional, adapted):
1. One, two, buckle my shoe.
2. Three, four, knock at the door.
3. Five, six, pick up sticks.
4. Seven, eight, lay them straight.
5. Nine, ten, a big fat hen!

Counting on:
1. After ten comes eleven and twelve.
2. We count to twenty in Mathematics Skill.'),
(3, 'Body rhyme: head, shoulders, knees and toes', '["3", "Body rhyme: head, shoulders, knees and toes", "sing the body rhyme touching each part named", "action song, slow then faster", "body chart"]', '### Week 3 — Body rhyme: head, shoulders, knees and toes
- **Subtopics:** Song: Head, Shoulders, Knees and Toes (traditional); Body words.
- **Objectives:** pupils sing the body rhyme touching each part named.
- **Activities:** action song, slow then faster.
- **Resources:** body chart.', 'TOPIC: Body rhyme: head, shoulders, knees and toes

Meaning: An action rhyme joins words to body movements, so we learn body parts by touching them.

Song: Head, Shoulders, Knees and Toes (traditional):
1. Head, shoulders, knees and toes, knees and toes.
2. Head, shoulders, knees and toes, knees and toes.
3. Eyes and ears and mouth and nose.
4. Head, shoulders, knees and toes, knees and toes.

Body words:
1. Head, shoulders, knees, toes.
2. Eyes, ears, mouth, nose.'),
(4, 'Colour rhyme', '["4", "Colour rhyme", "recite a colour rhyme and point to each colour named", "rhyme with colour-card raising", "colour cards"]', '### Week 4 — Colour rhyme
- **Subtopics:** Rhyme: Colours All Around (MOA classroom rhyme); Colours in the rhyme.
- **Objectives:** pupils recite a colour rhyme and point to each colour named.
- **Activities:** rhyme with colour-card raising.
- **Resources:** colour cards.', 'TOPIC: Colour rhyme

Meaning: A colour rhyme names colours in a tune we can remember.

Rhyme: Colours All Around (MOA classroom rhyme):
1. Red tomato, ripe and sweet,
2. Yellow banana, good to eat.
3. Green leaf dancing in the sun,
4. Blue sky smiling — colours are fun!

Colours in the rhyme:
1. Red, yellow, green and blue.
2. Orange, purple, pink and brown too.'),
(5, 'Animal rhyme', '["5", "Animal rhyme", "recite an animal rhyme with animal sounds and movements", "rhyme with animal actions and sounds", "animal picture cards"]', '### Week 5 — Animal rhyme
- **Subtopics:** Rhyme: On Our Farm (MOA classroom rhyme); Animal sounds.
- **Objectives:** pupils recite an animal rhyme with animal sounds and movements.
- **Activities:** rhyme with animal actions and sounds.
- **Resources:** animal picture cards.', 'TOPIC: Animal rhyme

Meaning: An animal rhyme copies the sounds and movements of animals we know.

Rhyme: On Our Farm (MOA classroom rhyme):
1. The hen says cluck and lays an egg,
2. The goat says mee and shakes its leg.
3. The cow says moo in the morning sun,
4. Farm animals working — work is fun!

Animal sounds:
1. Hen — cluck, cluck.
2. Goat — mee, mee.
3. Cow — moo, moo.
4. Dog — woof, woof.
5. Cat — meow, meow.'),
(6, 'Rain and weather rhyme', '["6", "Rain and weather rhyme", "recite a rain rhyme and describe rainy-day actions", "rhyme with finger-rain actions", "weather picture cards"]', '### Week 6 — Rain and weather rhyme
- **Subtopics:** Rhyme: Rain Is Falling (MOA classroom rhyme); Rainy-day words.
- **Objectives:** pupils recite a rain rhyme and describe rainy-day actions.
- **Activities:** rhyme with finger-rain actions.
- **Resources:** weather picture cards.', 'TOPIC: Rain and weather rhyme

Meaning: A weather rhyme tells what the sky is doing and what we do in that weather.

Rhyme: Rain Is Falling (MOA classroom rhyme):
1. Rain is falling, pitter-pat,
2. On the roof and on my hat.
3. Puddles shining on the ground,
4. Listen to the rainy sound.

Rainy-day words:
1. Umbrella, raincoat and boots.
2. Stay under shelter in heavy rain.
3. The sun comes out after rain.'),
(7, 'Yoruba words rhyme (light)', '["7", "Yoruba words rhyme (light)", "say light Yoruba words for water, house, book and child in a rhyme", "echo rhyme with picture pointing", "picture cards: water, house, book, child"]', '### Week 7 — Yoruba words rhyme (light)
- **Subtopics:** Rhyme: Omi, Ilé (MOA classroom rhyme, light Yoruba); Yoruba words.
- **Objectives:** pupils say light Yoruba words for water, house, book and child in a rhyme.
- **Activities:** echo rhyme with picture pointing.
- **Resources:** picture cards: water, house, book, child.', 'TOPIC: Yoruba words rhyme (light)

Meaning: Yoruba is a Nigerian language spoken by many families. Learning a few words helps us greet and understand friends.

Rhyme: Omi, Ilé (MOA classroom rhyme, light Yoruba):
1. Omi is water, cool and clear,
2. Ilé is house, my home is near.
3. Ìwé is book, I read each day,
4. Ọmọ is child — come, let us play!

Yoruba words:
1. Omi — water.
2. Ilé — house/home.
3. Ìwé — book.
4. Ọmọ — child.
5. Ẹ̀ ṣé — thank you.'),
(8, 'Cleanliness rhyme', '["8", "Cleanliness rhyme", "recite a handwashing and teeth rhyme with actions", "action rhyme at the washing corner", "soap, towel, toothbrush picture"]', '### Week 8 — Cleanliness rhyme
- **Subtopics:** Rhyme: Wash, Wash, Wash (MOA classroom rhyme); Healthy reminders.
- **Objectives:** pupils recite a handwashing and teeth rhyme with actions.
- **Activities:** action rhyme at the washing corner.
- **Resources:** soap, towel, toothbrush picture.', 'TOPIC: Cleanliness rhyme

Meaning: A cleanliness rhyme reminds us of healthy habits in a tune.

Rhyme: Wash, Wash, Wash (MOA classroom rhyme):
1. Wash, wash, wash your hands,
2. Soap and water, rub and rinse.
3. Brush, brush, brush your teeth,
4. Morning, night, smile with ease!

Healthy reminders:
1. Wash hands before eating and after toilet.
2. Brush teeth morning and night.'),
(9, 'Kindness and friendship rhyme', '["9", "Kindness and friendship rhyme", "recite a kindness rhyme and show sharing actions", "rhyme with sharing role-play", "shared toys"]', '### Week 9 — Kindness and friendship rhyme
- **Subtopics:** Rhyme: Share and Care (MOA classroom rhyme); Kind words.
- **Objectives:** pupils recite a kindness rhyme and show sharing actions.
- **Activities:** rhyme with sharing role-play.
- **Resources:** shared toys.', 'TOPIC: Kindness and friendship rhyme

Meaning: A kindness rhyme teaches kind words and sharing through song.

Rhyme: Share and Care (MOA classroom rhyme):
1. Share your crayons, share your ball,
2. Kind words make us friends with all.
3. Please and thank you, sorry too —
4. A kind friend is me and you!

Kind words:
1. Please.
2. Thank you.
3. Sorry.
4. Excuse me.'),
(10, 'Revision: rhyme concert', '["10", "Revision: rhyme concert", "perform favourite rhymes of the term with actions", "rhyme concert in a circle", "all rhyme picture cards"]', '### Week 10 — Revision: rhyme concert
- **Subtopics:** Rhymes we know.
- **Objectives:** pupils perform favourite rhymes of the term with actions.
- **Activities:** rhyme concert in a circle.
- **Resources:** all rhyme picture cards.', 'TOPIC: Revision: rhyme concert

Meaning: A rhyme concert shares our favourite rhymes with friends.

Rhymes we know:
1. Good Morning greeting rhyme.
2. One, Two, Buckle My Shoe.
3. Head, Shoulders, Knees and Toes.
4. Colours, farm animals and rain rhymes.
5. Omi, Ilé Yoruba words rhyme.
6. Wash, Wash, Wash and Share and Care.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'rhymes-poems' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'rhymes-poems', 'Rhymes and Poems', 'rhymes', 4, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Twinkle, Twinkle, Little Star', '["1", "Twinkle, Twinkle, Little Star", "sing the rhyme and name star, sky and night words", "sing with hand actions (twinkling fingers)", "star picture cards"]', '### Week 1 — Twinkle, Twinkle, Little Star
- **Subtopics:** the rhyme; new words.
- **Objectives:** pupils can sing the rhyme and name star, sky and night words.
- **Activities:** sing with hand actions (twinkling fingers).
- **Resources:** star picture cards.', 'TOPIC: Twinkle, Twinkle, Little Star

Meaning: A rhyme is a song or poem with words that sound alike at the ends of lines.

The Rhyme:
1. Twinkle, twinkle, little star,
2. How I wonder what you are!
3. Up above the world so high,
4. Like a diamond in the sky.

New Words:
1. star — a shining light in the night sky
2. twinkle — shine with small flashes
3. wonder — think and ask about something'),
(2, 'Baa, Baa, Black Sheep', '["2", "Baa, Baa, Black Sheep", "sing the rhyme and count bags of wool", "sing, count three bags with counters", "sheep picture, three bag cards, counters"]', '### Week 2 — Baa, Baa, Black Sheep
- **Subtopics:** the rhyme; counting in the rhyme.
- **Objectives:** pupils can sing the rhyme and count bags of wool.
- **Activities:** sing, count three bags with counters.
- **Resources:** sheep picture, three bag cards, counters.', 'TOPIC: Baa, Baa, Black Sheep

Meaning: Sheep give us wool. Wool is used to make warm clothes.

The Rhyme:
1. Baa, baa, black sheep, have you any wool?
2. Yes sir, yes sir, three bags full.
3. One for the master, one for the dame,
4. One for the little boy who lives down the lane.

Counting in the Rhyme:
1. Three bags full: 1, 2, 3.
2. One, one and one make three.'),
(3, 'Rain, Rain, Go Away', '["3", "Rain, Rain, Go Away", "sing the rhyme and talk about rainy-season play", "sing with rain finger actions, weather talk", "rain/umbrella picture cards"]', '### Week 3 — Rain, Rain, Go Away
- **Subtopics:** the rhyme; rainy day words.
- **Objectives:** pupils can sing the rhyme and talk about rainy-season play.
- **Activities:** sing with rain finger actions, weather talk.
- **Resources:** rain/umbrella picture cards.', 'TOPIC: Rain, Rain, Go Away

Meaning: Rain helps plants grow. In the rainy season we play inside when rain is heavy.

The Rhyme:
1. Rain, rain, go away,
2. Come again another day.
3. Little children want to play,
4. Rain, rain, go away.

Rainy Day Words:
1. rain, cloud, umbrella, raincoat
2. Do not play in flood water. Stay with an adult.'),
(4, 'Head, Shoulders, Knees and Toes', '["4", "Head, Shoulders, Knees and Toes", "sing and touch body parts in time", "action singing, faster-and-slower game", "body picture chart"]', '### Week 4 — Head, Shoulders, Knees and Toes
- **Subtopics:** the rhyme; body words.
- **Objectives:** pupils can sing and touch body parts in time.
- **Activities:** action singing, faster-and-slower game.
- **Resources:** body picture chart.', 'TOPIC: Head, Shoulders, Knees and Toes

Meaning: Action rhymes help us learn words by moving our bodies.

The Rhyme:
1. Head, shoulders, knees and toes, knees and toes.
2. Head, shoulders, knees and toes, knees and toes.
3. Eyes and ears and mouth and nose.
4. Head, shoulders, knees and toes, knees and toes.

Body Words:
1. head, shoulders, knees, toes
2. eyes, ears, mouth, nose'),
(5, 'One, Two, Buckle My Shoe', '["5", "One, Two, Buckle My Shoe", "say the counting rhyme to 10 with actions", "counting rhyme with finger counting and claps", "number cards 1–10, shoe picture"]', '### Week 5 — One, Two, Buckle My Shoe
- **Subtopics:** the rhyme; numbers in the rhyme.
- **Objectives:** pupils can say the counting rhyme to 10 with actions.
- **Activities:** counting rhyme with finger counting and claps.
- **Resources:** number cards 1–10, shoe picture.', 'TOPIC: One, Two, Buckle My Shoe

Meaning: Counting rhymes help us remember numbers in order.

The Rhyme:
1. One, two, buckle my shoe.
2. Three, four, knock at the door.
3. Five, six, pick up sticks.
4. Seven, eight, lay them straight.
5. Nine, ten, a big fat hen.

Numbers in the Rhyme:
1. Count: 1, 2, 3, 4, 5, 6, 7, 8, 9, 10.
2. Buckle means fasten my shoe.'),
(6, 'Mary Had a Little Lamb', '["6", "Mary Had a Little Lamb", "sing the rhyme and talk about kindness to animals", "sing, lamb picture sequencing", "lamb/sheep picture cards"]', '### Week 6 — Mary Had a Little Lamb
- **Subtopics:** the rhyme; new words.
- **Objectives:** pupils can sing the rhyme and talk about kindness to animals.
- **Activities:** sing, lamb picture sequencing.
- **Resources:** lamb/sheep picture cards.', 'TOPIC: Mary Had a Little Lamb

Meaning: A lamb is a baby sheep. We must be kind and gentle to animals.

The Rhyme:
1. Mary had a little lamb,
2. Its fleece was white as snow.
3. And everywhere that Mary went,
4. The lamb was sure to go.

New Words:
1. lamb — a baby sheep
2. fleece — the woolly coat of a sheep
3. snow — white, cold rain in cold countries; we see it in pictures'),
(7, 'The Itsy Bitsy Spider', '["7", "The Itsy Bitsy Spider", "sing with finger actions and name sun and rain words", "finger-play singing, spider movement game", "spider/sun/rain picture cards"]', '### Week 7 — The Itsy Bitsy Spider
- **Subtopics:** the rhyme; new words.
- **Objectives:** pupils can sing with finger actions and name sun and rain words.
- **Activities:** finger-play singing, spider movement game.
- **Resources:** spider/sun/rain picture cards.', 'TOPIC: The Itsy Bitsy Spider

Meaning: A spider has eight legs. Spiders make webs to catch insects.

The Rhyme:
1. The itsy bitsy spider climbed up the water spout.
2. Down came the rain and washed the spider out.
3. Out came the sun and dried up all the rain,
4. And the itsy bitsy spider climbed up the spout again.

New Words:
1. itsy bitsy — very small
2. climbed — went up
3. Do not touch spiders or insects. Look, do not touch.'),
(8, 'Hickory Dickory Dock', '["8", "Hickory Dickory Dock", "say the clock rhyme and tell o''clock times in play", "clock rhyme with toy clock, mouse movement game", "toy clock with moving hands, mouse picture"]', '### Week 8 — Hickory Dickory Dock
- **Subtopics:** the rhyme; clock words.
- **Objectives:** pupils can say the clock rhyme and tell o''clock times in play.
- **Activities:** clock rhyme with toy clock, mouse movement game.
- **Resources:** toy clock with moving hands, mouse picture.', 'TOPIC: Hickory Dickory Dock

Meaning: A clock tells us the time. The short hand shows the hour.

The Rhyme:
1. Hickory dickory dock,
2. The mouse ran up the clock.
3. The clock struck one,
4. The mouse ran down.
5. Hickory dickory dock.

Clock Words:
1. clock, mouse, one o''clock
2. School starts in the morning. We sleep at night.'),
(9, 'At the Market (Nigerian rhyme) and Yoruba counting', '["9", "At the Market (Nigerian rhyme) and Yoruba counting", "say a Nigerian market rhyme and count 1–5 in Yoruba (light)", "market rhyme with actions, Yoruba counting chant", "market picture cards, play food items"]', '### Week 9 — At the Market (Nigerian rhyme) and Yoruba counting
- **Subtopics:** at the market (original moa rhyme); counting in yoruba (light).
- **Objectives:** pupils can say a Nigerian market rhyme and count 1–5 in Yoruba (light).
- **Activities:** market rhyme with actions, Yoruba counting chant.
- **Resources:** market picture cards, play food items.', 'TOPIC: At the Market (Nigerian rhyme) and Yoruba counting

Meaning: Our market is full of colours, sounds and good food. We can count in English and in Yoruba.

At the Market (original MOA rhyme):
1. To the market, off we go,
2. Mangoes ripe and oranges glow.
3. Yam and pepper, fish and rice,
4. Mummy buys them, oh so nice!

Counting in Yoruba (light):
1. ọ̀kan — one
2. méjì — two
3. mẹ́ta — three
4. mẹ́rin — four
5. márùn-ún — five'),
(10, 'Rhyme concert and revision', '["10", "Rhyme concert and revision", "sing favourite rhymes with actions for the class", "rhyme concert, rhyme-card choosing game", "rhyme picture cards"]', '### Week 10 — Rhyme concert and revision
- **Subtopics:** our rhyme concert; ready for nursery 2.
- **Objectives:** pupils can sing favourite rhymes with actions for the class.
- **Activities:** rhyme concert, rhyme-card choosing game.
- **Resources:** rhyme picture cards.', 'TOPIC: Rhyme concert and revision

Meaning: A concert is singing and performing for others to enjoy.

Our Rhyme Concert:
1. Choose a favourite rhyme.
2. Sing clearly with actions.
3. Clap for every singer.

Ready for Nursery 2:
1. I can sing rhymes with actions.
2. I know counting, body, animal and weather words.
3. Rhymes help me read and remember.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'rhymes-poems' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'science-around-us', 'Science Around Us', 'science', 5, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'My Body and My Senses', '["1", "My Body and My Senses", "name eyes, ears, nose, mouth and hands and what they do", "body song, sense games (listen, smell, touch)", "picture cards, bell, orange peel"]', '### Week 1 — My Body and My Senses
- **Focus:** Our body helps us see, hear, smell, taste and touch. These are our senses.
- **Children will be able to:** name eyes, ears, nose, mouth and hands and what they do.
- **Play activities:** body song, sense games (listen, smell, touch).
- **Resources:** picture cards, bell, orange peel.', 'TOPIC: My Body and My Senses

Meaning: Our body helps us see, hear, smell, taste and touch. These are our senses.

Parts of My Body:
1. Eyes — ojú. We see with our eyes.
2. Ears — etí. We hear with our ears.
3. Nose — imú. We smell with our nose.
4. Mouth — ẹnu. We taste and talk with our mouth.
5. Hands — ọwọ́. We touch and hold with our hands.
6. Head (orí), legs (ẹsẹ̀) and feet help us stand, walk and run.

Care for My Body:
1. Do not put things in our ears or nose.
2. Wash our hands before eating.
3. Tell an adult if any part of our body hurts.'),
(2, 'Plants Around Us', '["2", "Plants Around Us", "name parts of a plant and say plants need water and sun", "plant walk, watering class plant, leaf rubbing with crayons and paper with crayons and paper with crayons and paper", "class plant, leaves, watering cup, crayons, paper, crayons, paper, crayons, paper"]', '### Week 2 — Plants Around Us
- **Focus:** A plant is a living thing that grows in soil. Plants need water, air and sunlight.
- **Children will be able to:** name parts of a plant and say plants need water and sun.
- **Play activities:** plant walk, watering class plant, leaf rubbing with crayons and paper with crayons and paper with crayons and paper.
- **Resources:** class plant, leaves, watering cup, crayons, paper, crayons, paper, crayons, paper.', 'TOPIC: Plants Around Us

Meaning: A plant is a living thing that grows in soil. Plants need water, air and sunlight.

Parts of a Plant:
1. Roots hold the plant in the soil.
2. The stem holds the plant up.
3. Leaves (ewé) catch sunlight.
4. Flowers can become fruits, like mango and orange.

Plants We Know:
1. Mango tree, orange tree, banana plant.
2. Grass, hibiscus flower, maize (àgbàdo).
3. We water plants. We do not break them for fun.'),
(3, 'Animals Around Us', '["3", "Animals Around Us", "name common animals and their sounds", "animal sound game, picture matching, farm corner play", "animal picture cards, toy animals"]', '### Week 3 — Animals Around Us
- **Focus:** Animals are living things. They eat, drink, move and make sounds.
- **Children will be able to:** name common animals and their sounds.
- **Play activities:** animal sound game, picture matching, farm corner play.
- **Resources:** animal picture cards, toy animals.', 'TOPIC: Animals Around Us

Meaning: Animals are living things. They eat, drink, move and make sounds.

Animals and Their Sounds:
1. Cock — àkùkọ. Kokoroko. Hen — adìyẹ. Cluck, cluck.
2. Goat — ewúrẹ́. Mee, mee.
3. Dog — ajá. Woof, woof.
4. Cat — ológbò. Meow.
5. Cow — màlúù. Moo, moo.

Care for Animals:
1. Give animals food and water.
2. Do not beat animals.
3. Wash our hands after touching animals.
4. Stray dogs and cats are not for touching. An adult is told instead.'),
(4, 'Water', '["4", "Water", "say uses of water and that we drink clean water", "water play with cups, pouring game, clean/dirty water pictures, towels and aprons, towels and aprons, towels and aprons", "cups, basin, picture cards, towels, aprons, towels, aprons, towels, aprons"]', '### Week 4 — Water
- **Focus:** Water is what we drink. Water helps people, animals and plants to live.
- **Children will be able to:** say uses of water and that we drink clean water.
- **Play activities:** water play with cups, pouring game, clean/dirty water pictures, towels and aprons, towels and aprons, towels and aprons.
- **Resources:** cups, basin, picture cards, towels, aprons, towels, aprons, towels, aprons.', 'TOPIC: Water

Meaning: Water is what we drink. Water helps people, animals and plants to live.

Uses of Water:
1. We drink water.
2. We wash our bodies and clothes with water.
3. We cook food with water.
4. Plants and animals need water.

Clean Water Words:
1. Drink clean water only.
2. Keep water covered.
3. Do not play in dirty water.
4. Wash hands with water and soap.'),
(5, 'Sun, Day and Night', '["5", "Sun, Day and Night", "say the sun shines in the day and we sleep at night", "day-night picture sorting, shadow play outside with a stick and toys with a stick and toys with a stick and toys", "day/night picture cards, stick, small toys, stick, small toys, stick, small toys"]', '### Week 5 — Sun, Day and Night
- **Focus:** The sun gives us light and warmth in the day. At night it is dark and we sleep.
- **Children will be able to:** say the sun shines in the day and we sleep at night.
- **Play activities:** day-night picture sorting, shadow play outside with a stick and toys with a stick and toys with a stick and toys.
- **Resources:** day/night picture cards, stick, small toys, stick, small toys, stick, small toys.', 'TOPIC: Sun, Day and Night

Meaning: The sun gives us light and warmth in the day. At night it is dark and we sleep.

Day and Night:
1. Morning: the sun rises. We wake up and come to school.
2. Afternoon: the sun is hot. We eat and play.
3. Night: the moon and stars come out. We sleep.

Safety Words:
1. Do not look straight at the sun.
2. Play in the shade when the sun is very hot.
3. Drink water on hot days.'),
(6, 'Weather: Rain and Wind', '["6", "Weather: Rain and Wind", "name rainy, sunny and windy weather", "weather picture talk, wind streamer play, rain sound game", "weather cards, paper streamers"]', '### Week 6 — Weather: Rain and Wind
- **Focus:** Weather tells us how the sky is today — sunny, rainy or windy.
- **Children will be able to:** name rainy, sunny and windy weather.
- **Play activities:** weather picture talk, wind streamer play, rain sound game.
- **Resources:** weather cards, paper streamers.', 'TOPIC: Weather: Rain and Wind

Meaning: Weather tells us how the sky is today — sunny, rainy or windy.

Kinds of Weather:
1. Sunny: the sun shines. It is hot.
2. Rainy: rain falls. The ground is wet.
3. Windy: wind blows. Leaves move.

Weather Words:
1. Òjò is rain. Oòrùn is sun.
2. In the rain we use an umbrella or raincoat.
3. Do not play in flood water.
4. Stay inside when there is thunder and lightning.'),
(7, 'Food from Plants and Animals', '["7", "Food from Plants and Animals", "name foods and say where they come from", "food picture sorting, market corner play", "food picture cards, play food"]', '### Week 7 — Food from Plants and Animals
- **Focus:** Food helps our bodies grow strong. Some food comes from plants and some from animals.
- **Children will be able to:** name foods and say where they come from.
- **Play activities:** food picture sorting, market corner play.
- **Resources:** food picture cards, play food.', 'TOPIC: Food from Plants and Animals

Meaning: Food helps our bodies grow strong. Some food comes from plants and some from animals.

Food from Plants:
1. Yam (iṣu), rice (ìrẹsì), maize (àgbàdo).
2. Beans (ẹ̀wà), plantain, banana.
3. Orange, mango, pawpaw.

Food from Animals:
1. Egg (ẹyin) from a hen.
2. Milk from a cow.
3. Fish (ẹja) from water.
4. Meat from goat and cow.'),
(8, 'Things That Float and Sink', '["8", "Things That Float and Sink", "sort objects that float and sink in water play", "water basin float/sink game, sorting wet objects", "basin of water, leaf, stone, bottle top, spoon"]', '### Week 8 — Things That Float and Sink
- **Focus:** Float means a thing stays on top of water. Sink means a thing goes down under the water.
- **Children will be able to:** sort objects that float and sink in water play.
- **Play activities:** water basin float/sink game, sorting wet objects.
- **Resources:** basin of water, leaf, stone, bottle top, spoon.', 'TOPIC: Things That Float and Sink

Meaning: Float means a thing stays on top of water. Sink means a thing goes down under the water.

Float and Sink:
1. A leaf floats on water.
2. A plastic bottle top floats.
3. A stone sinks.
4. A metal bottle top and a metal spoon sink.

Water Play Words:
1. Water play happens where an adult can see and reach us.
2. Play water is changed often. Wet floors are dried so nobody slips.
3. Play water is not for drinking. Hands and tables are dried with towels after.'),
(9, 'Keeping Our School Clean', '["9", "Keeping Our School Clean", "put litter in the bin and care for the class", "clean-up game, bin sorting, tidy-up song", "bin, picture cards"]', '### Week 9 — Keeping Our School Clean
- **Focus:** A clean school keeps us healthy. Litter is rubbish we throw away in the bin.
- **Children will be able to:** put litter in the bin and care for the class.
- **Play activities:** clean-up game, bin sorting, tidy-up song.
- **Resources:** bin, picture cards.', 'TOPIC: Keeping Our School Clean

Meaning: A clean school keeps us healthy. Litter is rubbish we throw away in the bin.

Clean School Words:
1. Put sweet wrappers in the bin.
2. Put paper in the bin.
3. Keep our table and floor clean.
4. Wash hands after cleaning.

Care for Our World:
1. Do not throw litter on the ground.
2. Water the class plant.
3. Be kind to animals and plants.'),
(10, 'Revision: Science Around Us', '["10", "Revision: Science Around Us", "name body parts, plants, animals, water, weather and clean habits in games", "picture stations, sound game, sorting games", "all term cards and objects"]', '### Week 10 — Revision: Science Around Us
- **Focus:** Revision means learning again what we learned, so we remember it well.
- **Children will be able to:** name body parts, plants, animals, water, weather and clean habits in games.
- **Play activities:** picture stations, sound game, sorting games.
- **Resources:** all term cards and objects.', 'TOPIC: Revision: Science Around Us

Meaning: Revision means learning again what we learned, so we remember it well.

Things We Learned:
1. Eyes see, ears hear, nose smells, mouth tastes, hands touch.
2. Plants need water, air and sunlight.
3. Animals eat, drink, move and make sounds.
4. We drink clean water only.
5. Sun in the day, moon and stars at night.
6. Weather can be sunny, rainy or windy.
7. Food comes from plants and animals.
8. Leaves float, stones sink.

Words to Remember:
1. Wash hands after touching soil or animals.
2. Do not look straight at the sun.
3. Put litter in the bin.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'science-around-us' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'science-around-us', 'Science Around Us', 'science', 5, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Science Around Us. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Living and non-living things', '["1", "Living and non-living things", "sort things into living and non-living and say one reason", "sorting real objects and picture cards", "leaves, stone, cup, toy, picture cards"]', '### Week 1 — Living and non-living things
- **Subtopics:** Living things; Non-living things.
- **Objectives:** pupils sort things into living and non-living and say one reason.
- **Activities:** sorting real objects and picture cards.
- **Resources:** leaves, stone, cup, toy, picture cards.', 'TOPIC: Living and non-living things

Meaning: Living things have life: they grow and need food, water and air. Non-living things do not have life.

Living things:
1. People, goat, hen, fish and butterfly are living.
2. Mango tree, grass and maize plant are living.
3. Living things grow bigger.
4. Living things need food, water and air.
5. Living things make babies or new plants.

Non-living things:
1. Stone, chair, cup, shoe and bottle top are non-living.
2. Non-living things do not grow or eat.
3. A car moves, but a car is non-living.
4. A dry leaf came from a living tree, but it is non-living now.'),
(2, 'Plants around us', '["2", "Plants around us", "name parts of a plant and say what plants need", "planting beans in a cup and watching them grow", "bean seeds, cups, soil, water, leaves"]', '### Week 2 — Plants around us
- **Subtopics:** Parts of a plant; What plants need; Plants we eat.
- **Objectives:** pupils name parts of a plant and say what plants need.
- **Activities:** planting beans in a cup and watching them grow.
- **Resources:** bean seeds, cups, soil, water, leaves.', 'TOPIC: Plants around us

Meaning: A plant is a living thing that grows in soil. Plants give us food, shade and clean air.

Parts of a plant:
1. Roots grow under the soil and drink water.
2. The stem holds the plant up.
3. Leaves catch sunlight.
4. Flowers can become fruits and seeds.
5. Seeds grow into new plants.

What plants need:
1. Water.
2. Sunlight.
3. Air.
4. Soil to grow in.

Plants we eat:
1. Maize, yam, cassava and plantain.
2. Orange, mango, pawpaw and banana.
3. Okra, tomato, pepper and ugu leaves.'),
(3, 'Animals around us', '["3", "Animals around us", "name common animals, their young and where they live", "animal picture matching: mother and baby", "animal picture cards, toy animals"]', '### Week 3 — Animals around us
- **Subtopics:** Farm and home animals; Where animals live; Care.
- **Objectives:** pupils name common animals, their young and where they live.
- **Activities:** animal picture matching: mother and baby.
- **Resources:** animal picture cards, toy animals.', 'TOPIC: Animals around us

Meaning: Animals are living things that move and eat. Baby animals have special names.

Farm and home animals:
1. Goat — baby is a kid.
2. Hen — baby is a chick.
3. Cow — baby is a calf.
4. Dog — baby is a puppy.
5. Cat — baby is a kitten.
6. Duck — baby is a duckling.

Where animals live:
1. Fish live in water.
2. Birds rest in nests in trees.
3. Goats and cows live on the farm.
4. Ants live in the ground.
5. Bees live in a hive.

Care:
1. Give animals food and water.
2. Do not throw stones at animals.
3. Wash hands after touching animals.'),
(4, 'My body and my senses', '["4", "My body and my senses", "name body parts and match the five senses to them", "body-outline game; sense guessing games", "body chart, feely bag, scented leaves"]', '### Week 4 — My body and my senses
- **Subtopics:** Body parts; Five senses; Care.
- **Objectives:** pupils name body parts and match the five senses to them.
- **Activities:** body-outline game; sense guessing games.
- **Resources:** body chart, feely bag, scented leaves.', 'TOPIC: My body and my senses

Meaning: The senses help us know the world. We have five senses: sight, hearing, smell, taste and touch.

Body parts:
1. Head, eyes, ears, nose, mouth and teeth.
2. Neck, shoulders, arms, hands and fingers.
3. Chest, stomach, back and waist.
4. Legs, knees, feet and toes.

Five senses:
1. Eyes see colours and shapes.
2. Ears hear sounds and voices.
3. The nose smells food and flowers.
4. The tongue tastes sweet, sour and bitter.
5. Skin and fingers feel hot, cold, rough and smooth.

Care:
1. Do not put objects in ears or nose.
2. Tell an adult if a body part hurts.'),
(5, 'Water around us', '["5", "Water around us", "say where water comes from, its uses and how to keep it clean", "water play: pouring, floating; clean-water sorting pictures", "bowls, cups, water, floating objects"]', '### Week 5 — Water around us
- **Subtopics:** Where water comes from; Uses of water; Keeping water clean.
- **Objectives:** pupils say where water comes from, its uses and how to keep it clean.
- **Activities:** water play: pouring, floating; clean-water sorting pictures.
- **Resources:** bowls, cups, water, floating objects.', 'TOPIC: Water around us

Meaning: Water is needed by people, animals and plants every day. Clean water keeps us healthy.

Where water comes from:
1. Rain falls from clouds.
2. Wells and boreholes give water from the ground.
3. Taps bring water to homes and schools.
4. Rivers and streams carry water.

Uses of water:
1. Drinking and cooking.
2. Bathing and washing clothes.
3. Watering plants and giving animals drink.
4. Cleaning the home and school.

Keeping water clean:
1. Cover stored water.
2. Use a clean cup to take water.
3. Do not throw dirt into water.
4. Boiled or treated water is safest for drinking.
5. During water play an adult stays near and the floor is kept dry so nobody slips.'),
(6, 'Sun, weather and seasons', '["6", "Sun, weather and seasons", "describe sunny, rainy and cloudy weather and the two main seasons", "weather chart each morning; shadow play", "weather chart, picture cards"]', '### Week 6 — Sun, weather and seasons
- **Subtopics:** Kinds of weather; Seasons; Safety.
- **Objectives:** pupils describe sunny, rainy and cloudy weather and the two main seasons.
- **Activities:** weather chart each morning; shadow play.
- **Resources:** weather chart, picture cards.', 'TOPIC: Sun, weather and seasons

Meaning: Weather is what the sky and air are like each day. Nigeria has a rainy season and a dry season.

Kinds of weather:
1. Sunny: the sun shines and the day is hot.
2. Rainy: rain falls and the ground is wet.
3. Cloudy: clouds cover the sun.
4. Windy: air moves and leaves dance.

Seasons:
1. Rainy season brings much rain; plants grow fast.
2. Dry season brings little rain; dust and harmattan may come.
3. The sun rises in the morning and sets in the evening.

Safety:
1. Do not look straight at the sun.
2. Stay under shelter during heavy rain and thunder.
3. Drink water on hot days.'),
(7, 'Soil, sand and stones', '["7", "Soil, sand and stones", "describe soil, sand and stones and say their uses", "feeling and sieving soil and sand (hands washed after)", "soil, sand, stones, sieve, bowls"]', '### Week 7 — Soil, sand and stones
- **Subtopics:** How they feel; Uses; Safety.
- **Objectives:** pupils describe soil, sand and stones and say their uses.
- **Activities:** feeling and sieving soil and sand (hands washed after).
- **Resources:** soil, sand, stones, sieve, bowls.', 'TOPIC: Soil, sand and stones

Meaning: Soil, sand and stones are materials from the ground. Plants grow in soil.

How they feel:
1. Soil is soft and dark; plants grow in it.
2. Sand is made of tiny grains and pours like water.
3. Stones are hard and heavy.
4. Clay soil is sticky when wet.

Uses:
1. Soil for farming and gardens.
2. Sand and stones for building houses and roads.
3. Clay for pots and bricks.

Safety:
1. Wash hands after playing with soil.
2. Do not throw stones.
3. Do not eat soil or sand.'),
(8, 'Materials: wood, plastic, metal, cloth, paper', '["8", "Materials: wood, plastic, metal, cloth, paper", "name materials and match objects to the material they are made of", "material hunt and sorting table", "wooden spoon, plastic cup, metal spoon, cloth, paper"]', '### Week 8 — Materials: wood, plastic, metal, cloth, paper
- **Subtopics:** Materials and objects; How materials feel.
- **Objectives:** pupils name materials and match objects to the material they are made of.
- **Activities:** material hunt and sorting table.
- **Resources:** wooden spoon, plastic cup, metal spoon, cloth, paper.', 'TOPIC: Materials: wood, plastic, metal, cloth, paper

Meaning: A material is what a thing is made of. Different materials feel different and do different jobs.

Materials and objects:
1. Wood: table, chair, door, pencil.
2. Plastic: cup, bucket, chair, bottle.
3. Metal: spoon, pot, gate, nail.
4. Cloth: shirt, wrapper, towel, cap.
5. Paper: book, card, tissue.

How materials feel:
1. Wood is hard and can be smooth.
2. Plastic is light.
3. Metal is hard, shiny and can feel cold.
4. Cloth is soft and bends.
5. Paper is light and tears easily.'),
(9, 'Floating and sinking', '["9", "Floating and sinking", "predict and test which objects float or sink in water", "float-or-sink testing in a water bowl", "water bowl, leaf, stone, bottle top, spoon, cork/foam"]', '### Week 9 — Floating and sinking
- **Subtopics:** Things that float; Things that sink; Water safety.
- **Objectives:** pupils predict and test which objects float or sink in water.
- **Activities:** float-or-sink testing in a water bowl.
- **Resources:** water bowl, leaf, stone, bottle top, spoon, cork/foam.', 'TOPIC: Floating and sinking

Meaning: Floating means staying on top of water. Sinking means going down under the water.

Things that float:
1. A dry leaf floats.
2. A plastic bottle top floats.
3. Foam and cork float.
4. A wooden stick floats.

Things that sink:
1. A stone sinks.
2. A metal spoon sinks.
3. A coin sinks.
4. Wet sand sinks.

Water safety:
1. Play with water only where an adult can see.
2. Never go near deep water alone.
3. Dry spills so nobody slips.'),
(10, 'Revision: science games', '["10", "Revision: science games", "show the term''s science ideas in sorting and guessing games", "science stations circuit", "all term science materials"]', '### Week 10 — Revision: science games
- **Subtopics:** Remember.
- **Objectives:** pupils show the term''s science ideas in sorting and guessing games.
- **Activities:** science stations circuit.
- **Resources:** all term science materials.', 'TOPIC: Revision: science games

Meaning: Revision games practise living things, plants, animals, senses, water, weather, materials and floating.

Remember:
1. Living things grow and need food, water and air.
2. Plants need water, sunlight, air and soil.
3. Five senses: sight, hearing, smell, taste, touch.
4. Rainy season and dry season.
5. Wood, plastic, metal, cloth and paper are materials.
6. Some things float; some things sink.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'science-around-us' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'science-around-us', 'Science Around Us', 'science', 5, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Living and non-living things', '["1", "Living and non-living things", "sort living and non-living things and say why", "sorting game with real objects and picture cards", "leaves, stone, bottle top, toy, picture cards"]', '### Week 1 — Living and non-living things
- **Subtopics:** living things; non-living things.
- **Objectives:** pupils can sort living and non-living things and say why.
- **Activities:** sorting game with real objects and picture cards.
- **Resources:** leaves, stone, bottle top, toy, picture cards.', 'TOPIC: Living and non-living things

Meaning: Living things have life. Non-living things do not have life.

Living Things:
1. People, hen, goat, fish
2. Mango tree, grass, flowers
3. Living things grow and need food, water and air.

Non-Living Things:
1. Stone, chair, cup, shoe
2. Bottle top, sand, bag
3. Non-living things do not grow or eat.
4. A car moves, but a car is non-living.'),
(2, 'My body and my senses', '["2", "My body and my senses", "name body parts and say what the five senses do", "body song, sense games (listen, smell, touch)", "body picture chart, bell, orange peel, soft cloth"]', '### Week 2 — My body and my senses
- **Subtopics:** parts of my body; my five senses.
- **Objectives:** pupils can name body parts and say what the five senses do.
- **Activities:** body song, sense games (listen, smell, touch).
- **Resources:** body picture chart, bell, orange peel, soft cloth.', 'TOPIC: My body and my senses

Meaning: My body has many parts. My senses help me see, hear, smell, taste and feel.

Parts of My Body:
1. Head, eyes, ears, nose, mouth
2. Neck, shoulders, arms, hands, fingers
3. Legs, knees, feet, toes

My Five Senses:
1. Eyes see. Ears hear. Nose smells.
2. Tongue tastes. Skin feels.
3. Never put small things in the ear or nose. Tell an adult if something hurts.'),
(3, 'Plants around us', '["3", "Plants around us", "name parts of a plant and what plants need", "plant walk in school compound, seed planting in cup", "potted plant, seeds, cups, soil, water"]', '### Week 3 — Plants around us
- **Subtopics:** parts of a plant; what plants need.
- **Objectives:** pupils can name parts of a plant and what plants need.
- **Activities:** plant walk in school compound, seed planting in cup.
- **Resources:** potted plant, seeds, cups, soil, water.', 'TOPIC: Plants around us

Meaning: A plant is a living thing. Plants give us food, shade and clean air.

Parts of a Plant:
1. Root — under the soil, drinks water
2. Stem — holds the plant up
3. Leaf — makes food for the plant; we eat okra and vegetable leaves
4. Flower and fruit — mango, orange, pawpaw; cassava and yam grow under the soil

What Plants Need:
1. Water, sunlight and air
2. Good soil
3. Care: do not break plants for fun. Wash hands after touching soil.'),
(4, 'Animals around us', '["4", "Animals around us", "name farm, home and wild animals, their sounds and babies", "animal picture matching, sound game", "animal picture cards"]', '### Week 4 — Animals around us
- **Subtopics:** animals and their sounds; animal babies.
- **Objectives:** pupils can name farm, home and wild animals, their sounds and babies.
- **Activities:** animal picture matching, sound game.
- **Resources:** animal picture cards.', 'TOPIC: Animals around us

Meaning: Animals are living things. Some animals live with us at home and on the farm, like hen, goat and dog. Some live in the bush.

Animals and Their Sounds:
1. Hen — cluck. Goat — maa. Dog — woof.
2. Cat — meow. Cow — moo. Duck — quack.

Animal Babies:
1. Hen and chick. Goat and kid.
2. Dog and puppy. Cat and kitten.
3. Care: give animals food and water. Do not tease animals. Wash hands after touching animals.'),
(5, 'Weather: sun, rain and wind', '["5", "Weather: sun, rain and wind", "name sunny, rainy and windy weather and dress for it", "weather chart, dress-up sorting game", "weather picture cards, umbrella, hat"]', '### Week 5 — Weather: sun, rain and wind
- **Subtopics:** kinds of weather; weather safety.
- **Objectives:** pupils can name sunny, rainy and windy weather and dress for it.
- **Activities:** weather chart, dress-up sorting game.
- **Resources:** weather picture cards, umbrella, hat.', 'TOPIC: Weather: sun, rain and wind

Meaning: Weather is how the air is outside — sunny, rainy, cloudy or windy. Nigeria has a rainy season and a dry season, with harmattan dust in some places.

Kinds of Weather:
1. Sunny — the sun shines; wear a hat, drink water.
2. Rainy — rain falls; use an umbrella or raincoat.
3. Windy — air moves; leaves and clothes blow.
4. Cloudy — clouds cover the sun.

Weather Safety:
1. Do not play in heavy rain or flood water.
2. Do not stand under a tree in thunder.
3. Tell an adult when rain is very heavy.'),
(6, 'Water: uses and saving water', '["6", "Water: uses and saving water", "say uses of water and how to keep water clean and save it", "water-use picture sort, pouring play with cups", "clean water in covered bucket, cups, picture cards"]', '### Week 6 — Water: uses and saving water
- **Subtopics:** uses of water; saving and keeping water clean.
- **Objectives:** pupils can say uses of water and how to keep water clean and save it.
- **Activities:** water-use picture sort, pouring play with cups.
- **Resources:** clean water in covered bucket, cups, picture cards.', 'TOPIC: Water: uses and saving water

Meaning: Water is very important. We need clean water every day.

Uses of Water:
1. Drinking and cooking
2. Bathing and washing hands
3. Washing clothes and plates
4. Watering plants and giving animals drink

Saving and Keeping Water Clean:
1. Close the tap. Do not waste water.
2. Keep drinking water in a covered container.
3. Do not put dirty hands in drinking water.
4. Drink only clean water.'),
(7, 'Day and night', '["7", "Day and night", "tell day from night and name things we see in each", "day/night picture sorting, routine sequencing", "sun/moon picture cards, routine cards"]', '### Week 7 — Day and night
- **Subtopics:** in the day; at night.
- **Objectives:** pupils can tell day from night and name things we see in each.
- **Activities:** day/night picture sorting, routine sequencing.
- **Resources:** sun/moon picture cards, routine cards.', 'TOPIC: Day and night

Meaning: In the day the sun shines and we go to school. At night it is dark and we sleep.

In the Day:
1. The sun shines. We can see well.
2. We go to school, play and eat.

At Night:
1. The moon and stars shine.
2. We eat supper, bath and sleep.
3. Sleep helps my body grow strong.
4. Do not look straight at the sun.'),
(8, 'Materials: hard, soft, rough, smooth; float and sink', '["8", "Materials: hard, soft, rough, smooth; float and sink", "sort materials by feel and test float/sink in water", "feely bag, float-and-sink water play", "stone, sponge, leaf, bottle top, bowl of water"]', '### Week 8 — Materials: hard, soft, rough, smooth; float and sink
- **Subtopics:** how materials feel; float and sink.
- **Objectives:** pupils can sort materials by feel and test float/sink in water.
- **Activities:** feely bag, float-and-sink water play.
- **Resources:** stone, sponge, leaf, bottle top, bowl of water.', 'TOPIC: Materials: hard, soft, rough, smooth; float and sink

Meaning: Materials are what things are made of, like wood, plastic, cloth and stone.

How Materials Feel:
1. Hard — stone, wood, plastic chair
2. Soft — sponge, pillow, cloth
3. Rough — bark of a tree, sandpaper
4. Smooth — glass cup, smooth leaf

Float and Sink:
1. A leaf and a bottle top float on water.
2. A stone and a spoon sink in water.
3. Float-and-sink is a supervised activity. Dry hands, materials and floor after water play. Never taste the water.'),
(9, 'Keeping our environment clean', '["9", "Keeping our environment clean", "put waste in the bin and keep classroom and compound clean", "tidy-up game, waste sorting pictures", "bin, broom (adult-supervised), picture cards"]', '### Week 9 — Keeping our environment clean
- **Subtopics:** keeping clean; why cleanliness matters.
- **Objectives:** pupils can put waste in the bin and keep classroom and compound clean.
- **Activities:** tidy-up game, waste sorting pictures.
- **Resources:** bin, broom (adult-supervised), picture cards.', 'TOPIC: Keeping our environment clean

Meaning: Our environment is the place around us — home, school and street. A clean environment keeps us healthy.

Keeping Clean:
1. Put waste paper and nylon in the bin.
2. Do not throw waste on the floor or in the gutter.
3. Keep the classroom and compound tidy.
4. Wash hands after cleaning.

Why Cleanliness Matters:
1. Dirt brings flies, mosquitoes and sickness.
2. A clean place is safe and beautiful.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "show living things, body, plants, animals, weather, water and materials in games", "games circuit with cards and objects", "all term cards and objects"]', '### Week 10 — Revision and challenge
- **Subtopics:** what we revise; ready for nursery 2.
- **Objectives:** pupils can show living things, body, plants, animals, weather, water and materials in games.
- **Activities:** games circuit with cards and objects.
- **Resources:** all term cards and objects.', 'TOPIC: Revision and challenge

Meaning: Revision means doing our work again so we remember it well.

What We Revise:
1. Living and non-living things
2. My body and senses, plants and animals
3. Weather, water, day and night
4. Materials, float and sink, clean environment

Ready for Nursery 2:
1. I can sort living and non-living things.
2. I can name my body parts and senses.
3. I can keep my environment clean.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'science-around-us' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('creche', 'social-habits', 'Social Habits', 'social', 4, true, '["Week", "Topic", "Words / play focus", "Things for play"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Greeting People', '["1", "Greeting People", "good morning, hello, bye-bye, wave", "dolls, soft ball"]', '### Week 1 — Greeting People
- **Words / play focus:** good morning, hello, bye-bye, wave.
- **Greeting words:** Good morning, Teacher; Hello, friend; Bye-bye, Mummy; We wave and smile.
- **Greeting play:** We greet a friend by name; We wave bye-bye in a song; We shake hands gently.
- **Things for play:** dolls, soft ball.', '**TOPIC:** Greeting People

**Meaning:** We greet people when we see them. A greeting makes people happy.

#### Greeting words
1. Good morning, Teacher.
2. Hello, friend.
3. Bye-bye, Mummy.
4. We wave and smile.

#### Greeting play
1. We greet a friend by name.
2. We wave bye-bye in a song.
3. We shake hands gently.'),
(2, 'Please, Thank You, Sorry', '["2", "Please, Thank You, Sorry", "please, thank you, sorry, excuse me", "soft toys, play food"]', '### Week 2 — Please, Thank You, Sorry
- **Words / play focus:** please, thank you, sorry, excuse me.
- **Kind words:** Please — “Water, please.”; Thank you — when someone helps us; Sorry — when we hurt a friend by mistake; Excuse me — when we want to pass.
- **Kind-word play:** We ask for a toy with please; We say thank you with a smile; We give a gentle hug after sorry, if our friend wants one.
- **Things for play:** soft toys, play food.', '**TOPIC:** Please, Thank You, Sorry

**Meaning:** Kind words help us ask, thank and make peace with friends.

#### Kind words
1. Please — “Water, please.”
2. Thank you — when someone helps us.
3. Sorry — when we hurt a friend by mistake.
4. Excuse me — when we want to pass.

#### Kind-word play
1. We ask for a toy with please.
2. We say thank you with a smile.
3. We give a gentle hug after sorry, if our friend wants one.'),
(3, 'Sharing Toys', '["3", "Sharing Toys", "share, my turn, your turn, together", "soft balls, big blocks, dolls, big crayons and paper (grown-up close by; watch for mouthing)"]', '### Week 3 — Sharing Toys
- **Words / play focus:** share, my turn, your turn, together.
- **Sharing is kind:** I play, then you play; We roll the ball to a friend; We build with blocks together; We share the crayons and paper.
- **Sharing play:** We pass the ball around the circle; We take turns with the drum; We say, “Your turn now.”.
- **Things for play:** soft balls, big blocks, dolls, big crayons and paper (grown-up close by; watch for mouthing).', '**TOPIC:** Sharing Toys

**Meaning:** Sharing means we play with toys together. Friends share and everyone is happy.

#### Sharing is kind
1. I play, then you play.
2. We roll the ball to a friend.
3. We build with blocks together.
4. We share the crayons and paper.

#### Sharing play
1. We pass the ball around the circle.
2. We take turns with the drum.
3. We say, “Your turn now.”'),
(4, 'Waiting and Taking Turns', '["4", "Waiting and Taking Turns", "wait, my turn, your turn, line up", "a slide or swing (adult close by), soft ball"]', '### Week 4 — Waiting and Taking Turns
- **Words / play focus:** wait, my turn, your turn, line up.
- **Waiting well:** We wait for our turn; We stand in a line; We watch our friend, then we go; We do not push.
- **Turn-taking play:** We take turns rolling the ball; We take turns on the swing with a grown-up near; We clap for our friend; On the slide: feet first, one child at a time. On the swing: hold on, a grown-up pushes gently, no standing or jumping off.
- **Things for play:** a slide or swing (adult close by), soft ball.', '**TOPIC:** Waiting and Taking Turns

**Meaning:** Waiting means we stop and let a friend go first. Then it is our turn.

#### Waiting well
1. We wait for our turn.
2. We stand in a line.
3. We watch our friend, then we go.
4. We do not push.

#### Turn-taking play
1. We take turns rolling the ball.
2. We take turns on the swing with a grown-up near.
3. We clap for our friend.
4. On the slide: feet first, one child at a time. On the swing: hold on, a grown-up pushes gently, no standing or jumping off.'),
(5, 'Gentle Hands, Kind Friends', '["5", "Gentle Hands, Kind Friends", "gentle, kind, friend, no hitting, no biting", "dolls, teddy bears"]', '### Week 5 — Gentle Hands, Kind Friends
- **Words / play focus:** gentle, kind, friend, no hitting, no biting.
- **Being a kind friend:** Gentle hands; Kind words; We play together; We tell a grown-up if we feel angry or hurt.
- **Friend play:** We stroke the teddy gently; We hold hands in a circle; We sing a friend song.
- **Things for play:** dolls, teddy bears.', '**TOPIC:** Gentle Hands, Kind Friends

**Meaning:** Friends are kind. We use gentle hands. We do not hit, bite or push friends.

#### Being a kind friend
1. Gentle hands.
2. Kind words.
3. We play together.
4. We tell a grown-up if we feel angry or hurt.

#### Friend play
1. We stroke the teddy gently.
2. We hold hands in a circle.
3. We sing a friend song.'),
(6, 'Helping and Tidying Up', '["6", "Helping and Tidying Up", "help, tidy, put away, basket, box", "toy basket, big blocks, soft toys"]', '### Week 6 — Helping and Tidying Up
- **Words / play focus:** help, tidy, put away, basket, box.
- **Ways we help:** Put blocks in the box; Put balls in the basket; Carry our own bag; Put our cup on the table.
- **Tidy-up play:** We sing a tidy-up song; We race gently to put toys away; We clap when the room is tidy.
- **Things for play:** toy basket, big blocks, soft toys.', '**TOPIC:** Helping and Tidying Up

**Meaning:** Helping means we do small jobs. We put toys in the basket when play is finished.

#### Ways we help
1. Put blocks in the box.
2. Put balls in the basket.
3. Carry our own bag.
4. Put our cup on the table.

#### Tidy-up play
1. We sing a tidy-up song.
2. We race gently to put toys away.
3. We clap when the room is tidy.'),
(7, 'Listening and Quiet Voices', '["7", "Listening and Quiet Voices", "listen, quiet voice, sit, look", "story picture book, soft mat"]', '### Week 7 — Listening and Quiet Voices
- **Words / play focus:** listen, quiet voice, sit, look.
- **Listening well:** Ears listening; Eyes looking; Mouth quiet; Body sitting on the mat.
- **Listening play:** We listen to a short story; We copy a soft clap; We whisper our name, then say it in a normal voice.
- **Things for play:** story picture book, soft mat.', '**TOPIC:** Listening and Quiet Voices

**Meaning:** Listening means our ears hear and our mouth is quiet. We listen to stories and songs.

#### Listening well
1. Ears listening.
2. Eyes looking.
3. Mouth quiet.
4. Body sitting on the mat.

#### Listening play
1. We listen to a short story.
2. We copy a soft clap.
3. We whisper our name, then say it in a normal voice.'),
(8, 'People Who Help Us', '["8", "People Who Help Us", "teacher, mummy, daddy, nurse, doctor, driver", "picture cards, play uniforms or hats"]', '### Week 8 — People Who Help Us
- **Words / play focus:** teacher, mummy, daddy, nurse, doctor, driver.
- **Helpers we know:** Teacher helps us learn and play; Mummy and Daddy care for us at home; Nurse and doctor help when we are sick; Driver takes us safely in a bus or car.
- **Helper play:** We pretend to drive a bus; We pretend to care for a sick teddy; We say thank you to our helpers; We hold a grown-up''s hand near the road; we sit down and never stand in a moving bus or car.
- **Things for play:** picture cards, play uniforms or hats.', '**TOPIC:** People Who Help Us

**Meaning:** Many people help us every day. Teachers, parents, nurses and drivers care for us.

#### Helpers we know
1. Teacher helps us learn and play.
2. Mummy and Daddy care for us at home.
3. Nurse and doctor help when we are sick.
4. Driver takes us safely in a bus or car.

#### Helper play
1. We pretend to drive a bus.
2. We pretend to care for a sick teddy.
3. We say thank you to our helpers.
4. We hold a grown-up''s hand near the road; we sit down and never stand in a moving bus or car.'),
(9, 'Caring for Our Things', '["9", "Caring for Our Things", "care, book, toy, bag, shoe — no throwing, no tearing", "books, soft toys, bags"]', '### Week 9 — Caring for Our Things
- **Words / play focus:** care, book, toy, bag, shoe — no throwing, no tearing.
- **Caring for things:** We turn book pages gently; We do not throw toys at friends; We put shoes together in a pair; We hang up our bag.
- **Care play:** We look at a book together; We put toys to sleep in the basket; We match pairs of shoes.
- **Things for play:** books, soft toys, bags.', '**TOPIC:** Caring for Our Things

**Meaning:** We care for our books and toys. We hold them gently so they last a long time.

#### Caring for things
1. We turn book pages gently.
2. We do not throw toys at friends.
3. We put shoes together in a pair.
4. We hang up our bag.

#### Care play
1. We look at a book together.
2. We put toys to sleep in the basket.
3. We match pairs of shoes.'),
(10, 'Kind Words Play Again', '["10", "Kind Words Play Again", "hello, please, thank you, sorry, share, gentle", "all the term''s soft toys and dolls"]', '### Week 10 — Kind Words Play Again
- **Words / play focus:** hello, please, thank you, sorry, share, gentle.
- **Kind words we remember:** Good morning and hello; Please and thank you; Sorry and excuse me; Your turn, my turn.
- **Favourite friend games:** We pass the ball and greet a friend; We tidy up together with a song; We hold hands and sing.
- **Things for play:** all the term''s soft toys and dolls.', '**TOPIC:** Kind Words Play Again

**Meaning:** We play with our kind words again. We greet, share, wait and help our friends.

#### Kind words we remember
1. Good morning and hello.
2. Please and thank you.
3. Sorry and excuse me.
4. Your turn, my turn.

#### Favourite friend games
1. We pass the ball and greet a friend.
2. We tidy up together with a song.
3. We hold hands and sing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'creche' and s.subject_key = 'social-habits' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'social-habits', 'Social Habits', 'social', 7, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Greeting Elders', '["1", "Greeting Elders", "greet teachers, parents and elders politely", "greeting role-play, morning greeting circle", "puppets, picture cards"]', '### Week 1 — Greeting Elders
- **Focus:** To greet is to say kind words when we meet people. Greeting elders shows respect.
- **Children will be able to:** greet teachers, parents and elders politely.
- **Play activities:** greeting role-play, morning greeting circle.
- **Resources:** puppets, picture cards.', 'TOPIC: Greeting Elders

Meaning: To greet is to say kind words when we meet people. Greeting elders shows respect.

Greeting Words:
1. Good morning, Ma.
2. Good morning, Sir.
3. Ẹ káàárọ̀ — good morning with respect in Yoruba.
4. Ẹ nlẹ́ — hello with respect in Yoruba.

Good Greeting Habits:
1. Smile and look at the person.
2. Speak in a clear, kind voice.
3. Answer when elders greet us.'),
(2, 'Please, Thank You and Sorry', '["2", "Please, Thank You and Sorry", "use please, thank you and sorry at the right time", "polite-words role-play, puppet scenes", "puppets, classroom objects"]', '### Week 2 — Please, Thank You and Sorry
- **Focus:** Polite words are kind words that make people happy.
- **Children will be able to:** use please, thank you and sorry at the right time.
- **Play activities:** polite-words role-play, puppet scenes.
- **Resources:** puppets, classroom objects.', 'TOPIC: Please, Thank You and Sorry

Meaning: Polite words are kind words that make people happy.

Polite Words:
1. Please — when we ask for something.
2. Thank you — when someone helps us or gives us something.
3. Sorry — when we hurt someone or make a mistake. Ẹ ṣé means thank you in Yoruba. Ẹ ṣé means thank you in Yoruba. Ẹ ṣé means thank you in Yoruba.
4. Excuse me — when we want to pass or speak.

Sentences:
1. Please, may I drink water?
2. Thank you for the pencil.
3. Sorry, I stepped on your foot.'),
(3, 'Sharing', '["3", "Sharing", "share toys and crayons fairly; snacks are our own portions", "sharing game with blocks, snack-time sharing talk", "blocks, crayons, play food"]', '### Week 3 — Sharing
- **Focus:** Sharing means letting others use or have some of what we have.
- **Children will be able to:** share toys and crayons fairly; snacks are our own portions.
- **Play activities:** sharing game with blocks, snack-time sharing talk.
- **Resources:** blocks, crayons, play food.', 'TOPIC: Sharing

Meaning: Sharing means letting others use or have some of what we have.

Sharing Words:
1. We share toys with our friends.
2. We share crayons at the table.
3. Sharing makes everyone happy.
4. We do not grab things from others.

Sentences:
1. You can use my crayon.
2. Let us share the blocks.
3. We can play together.'),
(4, 'Waiting for My Turn', '["4", "Waiting for My Turn", "wait in line and take turns in games", "line-up game, turn-taking ball game", "soft ball, floor markers"]', '### Week 4 — Waiting for My Turn
- **Focus:** A turn is our time to do something. We wait quietly for our turn.
- **Children will be able to:** wait in line and take turns in games.
- **Play activities:** line-up game, turn-taking ball game.
- **Resources:** soft ball, floor markers.', 'TOPIC: Waiting for My Turn

Meaning: A turn is our time to do something. We wait quietly for our turn.

Waiting Words:
1. We stand in a line.
2. We do not push.
3. We wait for our turn to speak.
4. Everyone gets a turn.

Sentences:
1. It is your turn.
2. It is my turn now.
3. I will wait quietly.'),
(5, 'What Families Do at Home', '["5", "What Families Do at Home", "say what families do together at home", "family picture talk, home corner play", "family cards, dolls, play house items"]', '### Week 5 — What Families Do at Home
- **Focus:** A family is the people who love us and care for us at home.
- **Children will be able to:** say what families do together at home.
- **Play activities:** family picture talk, home corner play.
- **Resources:** family cards, dolls, play house items.', 'TOPIC: What Families Do at Home

Meaning: A family is the people who love us and care for us at home.

My Family:
1. Father (bàbá) and mother (ìyá) care for us.
2. Brothers and sisters play with us.
3. Grandfather and grandmother tell us stories.

Things Families Do:
1. Families eat together.
2. Families pray together.
3. Families help one another.
4. Families keep the home clean together.'),
(6, 'Being a Kind Friend', '["6", "Being a Kind Friend", "say kind words and help friends", "kind-words circle, helping role-play", "picture cards, puppets"]', '### Week 6 — Being a Kind Friend
- **Focus:** A friend is someone we play with and care about. Kind friends help each other.
- **Children will be able to:** say kind words and help friends.
- **Play activities:** kind-words circle, helping role-play.
- **Resources:** picture cards, puppets.', 'TOPIC: Being a Kind Friend

Meaning: A friend is someone we play with and care about. Kind friends help each other.

Kind Words:
1. You are my friend.
2. Are you okay?
3. Let me help you.
4. Well done!

Kind Actions:
1. We do not fight or bite.
2. We do not laugh when a friend falls.
3. We tell an adult if a friend is hurt.
4. We use gentle hands.
5. We tell the truth. Honest words keep trust.'),
(7, 'Our Classroom Rules', '["7", "Our Classroom Rules", "follow simple class rules: listen, tidy up, walk inside", "rules picture talk, tidy-up game, walking practice", "rules picture cards, storage boxes"]', '### Week 7 — Our Classroom Rules
- **Focus:** Rules help us stay safe and learn together in class.
- **Children will be able to:** follow simple class rules: listen, tidy up, walk inside.
- **Play activities:** rules picture talk, tidy-up game, walking practice.
- **Resources:** rules picture cards, storage boxes.', 'TOPIC: Our Classroom Rules

Meaning: Rules help us stay safe and learn together in class.

Classroom Rules:
1. Listen when the teacher is talking.
2. Raise our hand to speak.
3. Walk inside the classroom.
4. Pack toys away after playing.
5. Keep our hands to ourselves.

Safety Words:
1. Do not climb on tables or chairs.
2. Do not run with pencils or scissors.
3. Tell an adult if something breaks.'),
(8, 'Helping at School and Home', '["8", "Helping at School and Home", "do small helping jobs like carrying a book or packing toys", "helping-jobs game, tidy-up song", "books, toy boxes, small broom picture"]', '### Week 8 — Helping at School and Home
- **Focus:** Helping means doing a small job for other people.
- **Children will be able to:** do small helping jobs like carrying a book or packing toys.
- **Play activities:** helping-jobs game, tidy-up song.
- **Resources:** books, toy boxes, small broom picture.', 'TOPIC: Helping at School and Home

Meaning: Helping means doing a small job for other people.

Helping Jobs:
1. Carry a book for the teacher.
2. Pack toys into the box.
3. Put litter in the bin.
4. At home, put our shoes in the right place.

Helping Words:
1. I can help.
2. Let me carry it.
3. Helping makes people happy.
4. Big or heavy jobs are for adults.
5. Community helpers care for us: doctors and nurses, drivers, traders and police officers.'),
(9, 'Respecting People and Things', '["9", "Respecting People and Things", "care for books, toys and other people''s things", "care-for-books talk, gentle-hands practice", "books, toys, picture cards"]', '### Week 9 — Respecting People and Things
- **Focus:** Respect means treating people and things with care.
- **Children will be able to:** care for books, toys and other people''s things.
- **Play activities:** care-for-books talk, gentle-hands practice.
- **Resources:** books, toys, picture cards.', 'TOPIC: Respecting People and Things

Meaning: Respect means treating people and things with care.

Respect Words:
1. We listen to elders.
2. We do not spoil books or tear pages.
3. We ask before using another person''s thing.
4. We return things we borrow.

Care Words:
1. Clean hands touch books.
2. Toys go back in the box.
3. We say thank you when we return things.'),
(10, 'Revision: Good Habits', '["10", "Revision: Good Habits", "show greetings, polite words, sharing, waiting and helping in games", "role-play stations, polite-words game, tidy-up race", "puppets, blocks, picture cards"]', '### Week 10 — Revision: Good Habits
- **Focus:** Revision means learning again what we learned, so we remember it well.
- **Children will be able to:** show greetings, polite words, sharing, waiting and helping in games.
- **Play activities:** role-play stations, polite-words game, tidy-up race.
- **Resources:** puppets, blocks, picture cards.', 'TOPIC: Revision: Good Habits

Meaning: Revision means learning again what we learned, so we remember it well.

Things We Learned:
1. Greet elders: Good morning. Ẹ n lẹ́.
2. Say please, thank you, sorry and excuse me.
3. Share toys and crayons.
4. Wait for our turn without pushing.
5. Be a kind friend with gentle hands.
6. Follow classroom rules and pack toys away.
7. Help with small jobs.
8. Respect people and care for things.

Words to Remember:
1. Kind words make people happy.
2. Everyone gets a turn.
3. We tell an adult when someone is hurt.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'social-habits' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'social-habits-studies', 'Social Habits and Studies', 'social', 7, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Myself, family, school, friends, community helpers and good manners — including light Yoruba greetings. Tone marks to be vetted by a Yoruba teacher before printing.", "Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Social Habits / Studies. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Myself: my name, age and class', '["1", "Myself: my name, age and class", "say name, age and class and name things they can do well", "circle introductions with name cards", "name cards, mirror"]', '### Week 1 — Myself: my name, age and class
- **Subtopics:** About me; Introducing myself.
- **Objectives:** pupils say name, age and class and name things they can do well.
- **Activities:** circle introductions with name cards.
- **Resources:** name cards, mirror.', 'TOPIC: Myself: my name, age and class

Meaning: Each child is special. Knowing my name, age and class helps me introduce myself.

About me:
1. My name is my own special name.
2. I am four or five years old.
3. I am in KG2 class.
4. I can run, sing, draw and count.

Introducing myself:
1. My name is Ade. I am five years old. I am in KG2.
2. What is your name? How old are you?'),
(2, 'My family', '["2", "My family", "name family members and say how family members help one another", "family picture talk and role-play", "family picture cards"]', '### Week 2 — My family
- **Subtopics:** Family members; Helping at home.
- **Objectives:** pupils name family members and say how family members help one another.
- **Activities:** family picture talk and role-play.
- **Resources:** family picture cards.', 'TOPIC: My family

Meaning: A family is the people who live together and care for one another.

Family members:
1. Father, mother, brother and sister.
2. Grandfather and grandmother.
3. Uncle, aunt and cousin.
4. Baby in the family.

Helping at home:
1. Parents cook, work and care for children.
2. Children tidy toys and carry small things.
3. Everyone says kind words at home.'),
(3, 'My school and people in it', '["3", "My school and people in it", "name places and people in the school and what they do", "school walk: office, classrooms, playground, toilets", "school picture cards"]', '### Week 3 — My school and people in it
- **Subtopics:** People in school; Places in school.
- **Objectives:** pupils name places and people in the school and what they do.
- **Activities:** school walk: office, classrooms, playground, toilets.
- **Resources:** school picture cards.', 'TOPIC: My school and people in it

Meaning: A school is where children learn, play and make friends. Many people work together in a school.

People in school:
1. The proprietor/proprietress leads the school.
2. The head teacher guides teachers and pupils.
3. Teachers teach and care for pupils.
4. Cleaners keep the school clean.
5. Security staff keep the gate safe.

Places in school:
1. Classrooms for learning.
2. Playground for playing.
3. Toilets for easing ourselves.
4. Office for school work.'),
(4, 'Friends: sharing, taking turns and kind words', '["4", "Friends: sharing, taking turns and kind words", "share materials, wait for a turn and use kind words with friends", "sharing games; turn-taking board play", "shared toys, blocks, balls"]', '### Week 4 — Friends: sharing, taking turns and kind words
- **Subtopics:** Being a good friend; When we disagree.
- **Objectives:** pupils share materials, wait for a turn and use kind words with friends.
- **Activities:** sharing games; turn-taking board play.
- **Resources:** shared toys, blocks, balls.', 'TOPIC: Friends: sharing, taking turns and kind words

Meaning: A friend is someone we play with and care for. Good friends share and take turns.

Being a good friend:
1. Share toys and crayons.
2. Wait for your turn.
3. Say please, thank you and sorry.
4. Listen when a friend is talking.
5. Invite others to join the game.

When we disagree:
1. Use words, not hands.
2. Tell the teacher if someone is hurt.
3. Say sorry and make friends again.'),
(5, 'Helpers in our community', '["5", "Helpers in our community", "name community helpers and the work they do", "helper picture matching and pretend play", "picture cards: doctor, farmer, teacher, driver, trader"]', '### Week 5 — Helpers in our community
- **Subtopics:** Helpers and their work; Thanking helpers.
- **Objectives:** pupils name community helpers and the work they do.
- **Activities:** helper picture matching and pretend play.
- **Resources:** picture cards: doctor, farmer, teacher, driver, trader.', 'TOPIC: Helpers in our community

Meaning: Community helpers are people whose work helps everyone where we live.

Helpers and their work:
1. Doctor and nurse care for sick people.
2. Farmer grows food.
3. Teacher teaches children.
4. Driver drives buses and cars safely.
5. Trader sells food and goods in the market.
6. Tailor sews clothes.
7. Police officer helps keep people safe.

Thanking helpers:
1. Greet helpers politely.
2. Say thank you for their work.'),
(6, 'Market, transport and places we know', '["6", "Market, transport and places we know", "name market goods and means of transport and say how to stay safe", "pretend market; transport picture sorting (land, water, air)", "toy goods, play money, transport pictures"]', '### Week 6 — Market, transport and places we know
- **Subtopics:** In the market; Transport; Safety.
- **Objectives:** pupils name market goods and means of transport and say how to stay safe.
- **Activities:** pretend market; transport picture sorting (land, water, air).
- **Resources:** toy goods, play money, transport pictures.', 'TOPIC: Market, transport and places we know

Meaning: A market is where people buy and sell. Transport carries people and goods from place to place.

In the market:
1. Tomatoes, pepper, yam, rice and beans are sold.
2. Traders call out and buyers choose and pay.
3. Money is used to buy goods.

Transport:
1. Land: bus, car, motorcycle, bicycle, train.
2. Water: boat and canoe.
3. Air: aeroplane.

Safety:
1. Hold an adult''s hand in the market and near roads.
2. Look left, right and left again before crossing with an adult.
3. Do not play on the road.'),
(7, 'Nigeria: our country and flag', '["7", "Nigeria: our country and flag", "name Nigeria and its flag colours and say green stands for the land and farming and white for peace and unity", "flag colouring: green, white, green", "Nigerian flag picture, crayons"]', '### Week 7 — Nigeria: our country and flag
- **Subtopics:** Our country; Our flag.
- **Objectives:** pupils name Nigeria and its flag colours and say green stands for the land and farming and white for peace and unity.
- **Activities:** flag colouring: green, white, green.
- **Resources:** Nigerian flag picture, crayons.', 'TOPIC: Nigeria: our country and flag

Meaning: Nigeria is our country. Our flag has three stripes: green, white and green.

Our country:
1. We live in Nigeria.
2. Nigeria has many peoples and languages, like Yoruba, Hausa and Igbo.
3. Abuja is the capital city of Nigeria.

Our flag:
1. Green stands for our land and farms.
2. White stands for peace and unity.
3. We stand still and sing the national anthem with respect.'),
(8, 'Greetings and good manners', '["8", "Greetings and good manners", "greet elders and friends politely in English and light Yoruba", "greeting role-play at the classroom door", "greeting picture cards"]', '### Week 8 — Greetings and good manners
- **Subtopics:** English greetings; Yoruba greetings (light); Good manners.
- **Objectives:** pupils greet elders and friends politely in English and light Yoruba.
- **Activities:** greeting role-play at the classroom door.
- **Resources:** greeting picture cards.', 'TOPIC: Greetings and good manners

Meaning: Greetings show respect. In Yoruba homes, children greet elders warmly and politely.

English greetings:
1. Good morning, sir. Good morning, ma.
2. Good afternoon. Good evening.
3. Please. Thank you. Excuse me. Sorry.

Yoruba greetings (light):
1. Ẹ̀ nlẹ́ — a polite greeting to an elder.
2. Ẹ̀ ṣé — thank you.
3. Káàbọ̀ — welcome.
4. Ó dára — it is good / well done.

Good manners:
1. Knock before entering.
2. Wait for your turn to speak.
3. Cover your mouth when you cough or sneeze.'),
(9, 'Feelings and calming down', '["9", "Feelings and calming down", "name happy, sad, angry and afraid feelings and say safe ways to calm down", "feelings faces matching; breathing like blowing a candle", "feelings face cards"]', '### Week 9 — Feelings and calming down
- **Subtopics:** Feelings; Calming down.
- **Objectives:** pupils name happy, sad, angry and afraid feelings and say safe ways to calm down.
- **Activities:** feelings faces matching; breathing like blowing a candle.
- **Resources:** feelings face cards.', 'TOPIC: Feelings and calming down

Meaning: Feelings are what we feel inside. All feelings are allowed; hurting others is not.

Feelings:
1. Happy: smiling and light inside.
2. Sad: tears may come.
3. Angry: hot and tight inside.
4. Afraid: shaky and wanting a safe adult.

Calming down:
1. Breathe in slowly and blow out slowly.
2. Count to five.
3. Drink water and sit in a quiet corner.
4. Tell a trusted adult how you feel.'),
(10, 'Revision: good habits games', '["10", "Revision: good habits games", "show greetings, sharing, helpers and safety in role-play games", "social habits stations and role-play", "all term picture cards and props"]', '### Week 10 — Revision: good habits games
- **Subtopics:** Remember.
- **Objectives:** pupils show greetings, sharing, helpers and safety in role-play games.
- **Activities:** social habits stations and role-play.
- **Resources:** all term picture cards and props.', 'TOPIC: Revision: good habits games

Meaning: Revision practises family, school, friends, helpers, greetings, feelings and safety.

Remember:
1. I can say my name, age and class.
2. Good friends share and take turns.
3. Helpers work for the community.
4. Green, white, green is our flag.
5. Greet politely; say please, thank you and sorry.
6. Hold an adult''s hand near roads and in the market.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'social-habits-studies' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'social-studies-habits', 'Social Studies and Habits', 'social', 7, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Myself: my name, age and class', '["1", "Myself: my name, age and class", "say name, age and class and name things I like", "circle introductions with name cards", "name cards, mirror"]', '### Week 1 — Myself: my name, age and class
- **Subtopics:** about me; things i like.
- **Objectives:** pupils can say name, age and class and name things I like.
- **Activities:** circle introductions with name cards.
- **Resources:** name cards, mirror.', 'TOPIC: Myself: my name, age and class

Meaning: I am special. I have a name. I am in Nursery 1.

About Me:
1. My name is ____.
2. I am ____ years old.
3. I am in Nursery 1.
4. I am a boy. / I am a girl.

Things I Like:
1. I like playing with my friends.
2. I like my favourite food and colour.
3. Tell a trusted adult if someone makes you feel unsafe.'),
(2, 'My family', '["2", "My family", "name family members and say how we help at home", "family picture talk, role-play helping at home", "family picture cards"]', '### Week 2 — My family
- **Subtopics:** people in my family; helping at home.
- **Objectives:** pupils can name family members and say how we help at home.
- **Activities:** family picture talk, role-play helping at home.
- **Resources:** family picture cards.', 'TOPIC: My family

Meaning: A family is people who live together and love and care for one another.

People in My Family:
1. Father, mother, brother, sister
2. Grandfather, grandmother, baby

Helping at Home:
1. Pack my toys away.
2. Carry my small plate to the kitchen.
3. Say please and thank you at home.
4. Obey and respect my parents.'),
(3, 'My school', '["3", "My school", "name people and places in school and follow class rules", "school walk, class-rules picture talk", "school compound, rule picture cards"]', '### Week 3 — My school
- **Subtopics:** people and places in school; class rules.
- **Objectives:** pupils can name people and places in school and follow class rules.
- **Activities:** school walk, class-rules picture talk.
- **Resources:** school compound, rule picture cards.', 'TOPIC: My school

Meaning: School is where we learn, play and make friends.

People and Places in School:
1. Teacher, head teacher, classmates, cleaner, guard
2. Classroom, playground, toilet, office, gate

Class Rules:
1. Listen when the teacher talks.
2. Raise my hand to talk.
3. Share and take turns.
4. Keep the classroom clean.'),
(4, 'Community helpers', '["4", "Community helpers", "name helpers and the work they do", "helper picture matching, dress-up role-play", "picture cards (teacher, doctor, farmer, trader, driver, tailor)"]', '### Week 4 — Community helpers
- **Subtopics:** helpers and their work; respecting helpers.
- **Objectives:** pupils can name helpers and the work they do.
- **Activities:** helper picture matching, dress-up role-play.
- **Resources:** picture cards (teacher, doctor, farmer, trader, driver, tailor).', 'TOPIC: Community helpers

Meaning: Community helpers are people whose work helps everyone around us.

Helpers and Their Work:
1. Teacher teaches children.
2. Doctor and nurse care for sick people.
3. Farmer grows yam, maize and vegetables.
4. Trader sells food and things in the market.
5. Driver drives the bus and car safely.
6. Tailor sews our clothes.

Respecting Helpers:
1. Greet helpers politely.
2. Say thank you for their work.'),
(5, 'Good manners and greetings', '["5", "Good manners and greetings", "greet politely, say please, thank you and sorry; light Yoruba greetings", "greeting practice in pairs, polite-request role-play", "role-play props (pencil, book, cup)"]', '### Week 5 — Good manners and greetings
- **Subtopics:** polite words; yoruba greetings (light).
- **Objectives:** pupils can greet politely, say please, thank you and sorry; light Yoruba greetings.
- **Activities:** greeting practice in pairs, polite-request role-play.
- **Resources:** role-play props (pencil, book, cup).', 'TOPIC: Good manners and greetings

Meaning: Good manners show respect and kindness to other people.

Polite Words:
1. Good morning. Good afternoon.
2. Please. Thank you. Sorry.
3. Excuse me. You are welcome.

Yoruba Greetings (light):
1. Ẹ nlẹ́ — hello / greeting (to an elder).
2. Ẹ ṣé — thank you.
3. Ẹ káàbọ̀ — welcome (to an elder or visitor).
4. Greet elders with respect, as our families teach us.'),
(6, 'Sharing, taking turns and queuing', '["6", "Sharing, taking turns and queuing", "share, wait for a turn and stand in a queue", "sharing games, queue practice for water/toilet", "toys, balls, queue markers"]', '### Week 6 — Sharing, taking turns and queuing
- **Subtopics:** sharing and turns; standing in a queue.
- **Objectives:** pupils can share, wait for a turn and stand in a queue.
- **Activities:** sharing games, queue practice for water/toilet.
- **Resources:** toys, balls, queue markers.', 'TOPIC: Sharing, taking turns and queuing

Meaning: Sharing means letting others use things with us. Taking turns means waiting for my own time.

Sharing and Turns:
1. Share toys, crayons and books.
2. Wait patiently for my turn.
3. Say: Please, may I have a turn?

Standing in a Queue:
1. Stand behind the person in front.
2. Do not push or jump the queue.
3. Wait quietly and patiently.'),
(7, 'Nigeria: my country and our flag', '["7", "Nigeria: my country and our flag", "name Nigeria, say flag colours and stand respectfully for the anthem", "flag colouring, anthem listening and standing practice", "Nigerian flag picture, crayons"]', '### Week 7 — Nigeria: my country and our flag
- **Subtopics:** about nigeria; our flag and anthem.
- **Objectives:** pupils can name Nigeria, say flag colours and stand respectfully for the anthem.
- **Activities:** flag colouring, anthem listening and standing practice.
- **Resources:** Nigerian flag picture, crayons.', 'TOPIC: Nigeria: my country and our flag

Meaning: Nigeria is my country. Our flag has green, white and green.

About Nigeria:
1. I live in Nigeria.
2. Nigeria has many peoples and languages — Yoruba, Hausa, Igbo and many more.
3. We respect one another.

Our Flag and Anthem:
1. The flag is green, white, green.
2. Green is for our land and farms. White is for peace.
3. Stand still and respectfully when the anthem is sung.'),
(8, 'Safety at home, school and on the road', '["8", "Safety at home, school and on the road", "follow safety rules and cross the road only with an adult", "safe/unsafe picture sorting, crossing role-play in compound", "safety picture cards, zebra-crossing mat/tape"]', '### Week 8 — Safety at home, school and on the road
- **Subtopics:** safety rules; on the road.
- **Objectives:** pupils can follow safety rules and cross the road only with an adult.
- **Activities:** safe/unsafe picture sorting, crossing role-play in compound.
- **Resources:** safety picture cards, zebra-crossing mat/tape.', 'TOPIC: Safety at home, school and on the road

Meaning: Safety rules keep us from harm. Adults keep children safe.

Safety Rules:
1. Do not touch fire, matches or sockets.
2. Do not play with sharp objects like knives and broken bottles.
3. Do not take food or gifts from strangers. Tell a trusted adult.
4. Never go with a stranger. Shout and run to a trusted adult.

On the Road:
1. Hold an adult''s hand near the road.
2. Look left, look right, look left again — with an adult.
3. Cross only with an adult, at a safe place.'),
(9, 'Places in my community', '["9", "Places in my community", "name market, hospital, school and places of worship and behave well there", "place picture matching, market role-play", "picture cards (market, hospital, school, mosque, church)"]', '### Week 9 — Places in my community
- **Subtopics:** places around us; good behaviour in public.
- **Objectives:** pupils can name market, hospital, school and places of worship and behave well there.
- **Activities:** place picture matching, market role-play.
- **Resources:** picture cards (market, hospital, school, mosque, church).', 'TOPIC: Places in my community

Meaning: My community has places where people buy, learn, get care and pray.

Places Around Us:
1. Market — we buy food and things.
2. Hospital — sick people get care.
3. School — children learn.
4. Mosque and church — people pray.

Good Behaviour in Public:
1. Stay close to my adult.
2. Do not run about or shout.
3. Respect every place and every person.'),
(10, 'Revision and challenge', '["10", "Revision and challenge", "show myself, family, school, helpers, manners, Nigeria and safety in games", "role-play and picture games circuit", "all term picture cards and props"]', '### Week 10 — Revision and challenge
- **Subtopics:** what we revise; ready for nursery 2.
- **Objectives:** pupils can show myself, family, school, helpers, manners, Nigeria and safety in games.
- **Activities:** role-play and picture games circuit.
- **Resources:** all term picture cards and props.', 'TOPIC: Revision and challenge

Meaning: Revision means doing our work again so we remember it well.

What We Revise:
1. Myself, my family and my school
2. Community helpers and places
3. Good manners, sharing and queuing
4. Nigeria, our flag and safety rules

Ready for Nursery 2:
1. I can say my name, age and class.
2. I greet politely and share with friends.
3. I follow safety rules and stay with my adult.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'social-studies-habits' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg1', 'writing-skill', 'Writing Skill', 'writing', 3, true, '["Week", "Topic", "Children will be able to", "Main play activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Holding My Crayon', '["1", "Holding My Crayon", "hold a thick crayon and make free marks", "scribble play on big paper, finger tracing in sand tray", "thick crayons, big paper, sand tray"]', '### Week 1 — Holding My Crayon
- **Focus:** Writing starts with holding a crayon and making marks.
- **Children will be able to:** hold a thick crayon and make free marks.
- **Play activities:** scribble play on big paper, finger tracing in sand tray.
- **Resources:** thick crayons, big paper, sand tray.', 'TOPIC: Holding My Crayon

Meaning: Writing starts with holding a crayon and making marks.

Holding a Crayon:
1. We hold the crayon with our fingers.
2. Our thumb and first finger pinch the crayon.
3. The crayon rests on the middle finger.
4. A fist grip is normal at this age. Pinching with fingers comes later.

Making Marks:
1. Marks can go up and down.
2. Marks can go round and round.
3. Every mark we make is the start of writing.'),
(2, 'Lines Going Down', '["2", "Lines Going Down", "draw straight lines from top to bottom", "rain lines in sand and air first, then 3–5 minutes tracing dotted down-lines", "crayons, dotted-line sheets, chalk"]', '### Week 2 — Lines Going Down
- **Focus:** A line going down starts at the top and comes straight down, like rain falling.
- **Children will be able to:** draw straight lines from top to bottom.
- **Play activities:** rain lines in sand and air first, then 3–5 minutes tracing dotted down-lines.
- **Resources:** crayons, dotted-line sheets, chalk.', 'TOPIC: Lines Going Down

Meaning: A line going down starts at the top and comes straight down, like rain falling.

Down Lines:
1. Start at the top.
2. Come straight down.
3. Stop at the bottom.
4. Rain falls down: pa, pa, pa.

Things That Go Down:
1. Rain falls down.
2. A ripe mango falls down.
3. Water pours down from a cup.'),
(3, 'Lines Going Across', '["3", "Lines Going Across", "draw straight lines from left to right", "ribbon lines and sand lines first, then 3–5 minutes tracing dotted across-lines", "crayons, dotted-line sheets, ribbons"]', '### Week 3 — Lines Going Across
- **Focus:** A line going across moves from one side to the other side, like a road.
- **Children will be able to:** draw straight lines from left to right.
- **Play activities:** ribbon lines and sand lines first, then 3–5 minutes tracing dotted across-lines.
- **Resources:** crayons, dotted-line sheets, ribbons.', 'TOPIC: Lines Going Across

Meaning: A line going across moves from one side to the other side, like a road.

Across Lines:
1. Start on the left side.
2. Move across to the right side.
3. Keep the line straight.
4. A road goes across the town.

Things That Go Across:
1. A bridge goes across a river.
2. A rope goes across the yard.
3. A line of children walks across the field.'),
(4, 'Circles', '["4", "Circles", "draw circles round and close them", "tracing around bottle tops and in sand, bubble drawing, brief dotted circles", "crayons, bottle tops, paper"]', '### Week 4 — Circles
- **Focus:** A circle is a round shape with no corners. It starts and ends at the same place.
- **Children will be able to:** draw circles round and close them.
- **Play activities:** tracing around bottle tops and in sand, bubble drawing, brief dotted circles.
- **Resources:** crayons, bottle tops, paper.', 'TOPIC: Circles

Meaning: A circle is a round shape with no corners. It starts and ends at the same place.

Drawing a Circle:
1. Start at the top.
2. Go round slowly.
3. Come back to the start.
4. Close the circle.

Round Things:
1. An orange (ọsàn) is round.
2. A ball (bọ́ọ̀lù) is round.
3. The sun is round.
4. A bottle top is round.'),
(5, 'Curves and Half-Circles', '["5", "Curves and Half-Circles", "draw curves like a smile and a hill", "smile curves in air and sand, rainbow curves, brief dotted-curve tracing", "crayons, dotted-curve sheets"]', '### Week 5 — Curves and Half-Circles
- **Focus:** A curve is a line that bends gently. A half-circle is half of a circle.
- **Children will be able to:** draw curves like a smile and a hill.
- **Play activities:** smile curves in air and sand, rainbow curves, brief dotted-curve tracing.
- **Resources:** crayons, dotted-curve sheets.', 'TOPIC: Curves and Half-Circles

Meaning: A curve is a line that bends gently. A half-circle is half of a circle.

Curves:
1. A smile is a curve.
2. A rainbow is a big curve in the sky.
3. A hill is a curve on the land.

Half-Circles:
1. Half an orange is a half-circle.
2. A bowl (abọ́) is like a half-circle.
3. Two half-circles can make one circle.'),
(6, 'Slanting Lines', '["6", "Slanting Lines", "draw slanting lines like a slide", "slide lines in air and sand, roof drawing, brief dotted slanting lines", "crayons, dotted-line sheets"]', '### Week 6 — Slanting Lines
- **Focus:** A slanting line leans to one side. It is not straight up and not straight across.
- **Children will be able to:** draw slanting lines like a slide.
- **Play activities:** slide lines in air and sand, roof drawing, brief dotted slanting lines.
- **Resources:** crayons, dotted-line sheets.', 'TOPIC: Slanting Lines

Meaning: A slanting line leans to one side. It is not straight up and not straight across.

Slanting Lines:
1. Start at the top.
2. Lean down to the side.
3. A slide in the playground slants.
4. A roof slants so rain can run off.

Things That Slant:
1. A ladder leaning on a wall slants.
2. A leaning tree slants.
3. The letter A has slanting lines.'),
(7, 'Tracing Shapes', '["7", "Tracing Shapes", "trace circle, square and triangle outlines", "finger tracing and shape stencils first, then brief outline tracing", "shape outline sheets, stencils, crayons"]', '### Week 7 — Tracing Shapes
- **Focus:** Tracing means following the dotted line slowly with a crayon.
- **Children will be able to:** trace circle, square and triangle outlines.
- **Play activities:** finger tracing and shape stencils first, then brief outline tracing.
- **Resources:** shape outline sheets, stencils, crayons.', 'TOPIC: Tracing Shapes

Meaning: Tracing means following the dotted line slowly with a crayon.

Shapes We Trace:
1. Circle — round, no corners.
2. Square — four sides, four corners.
3. Triangle — three sides, three corners.

Tracing Words:
1. Follow the dots.
2. Go slowly.
3. Stay on the line.
4. Hands rest between tracing turns.'),
(8, 'Tracing Letters a to f', '["8", "Tracing Letters a to f", "trace dotted a–f lightly, a few letters at a time", "tracing dotted letters, letter shapes in sand, big letter paths on floor", "dotted-letter sheets, sand tray, chalk"]', '### Week 8 — Tracing Letters a to f
- **Focus:** Letters are the marks we use to write words. Tracing helps our hands learn the letter shapes.
- **Children will be able to:** trace dotted a–f lightly, a few letters at a time.
- **Play activities:** tracing dotted letters, letter shapes in sand, big letter paths on floor.
- **Resources:** dotted-letter sheets, sand tray, chalk.', 'TOPIC: Tracing Letters a to f

Meaning: Letters are the marks we use to write words. Tracing helps our hands learn the letter shapes.

Letters We Trace:
1. a — round, then down with a small tail. A is for apple.
2. b — down, then round. B is for ball.
3. c — an open curve. C is for cat.
4. d, e and f are traced lightly too, a few at a time.

Tracing Words:
1. Start at the dot.
2. Follow the line slowly.
3. Say the sound as you trace.
4. Light tracing is the work of this age. Hard pressing is not needed.'),
(9, 'Tracing Numbers 1 to 5', '["9", "Tracing Numbers 1 to 5", "trace dotted 1, 2, 3, 4, 5 lightly", "tracing dotted numbers, counting objects beside each number", "dotted-number sheets, bottle tops"]', '### Week 9 — Tracing Numbers 1 to 5
- **Focus:** Numbers tell us how many things there are.
- **Children will be able to:** trace dotted 1, 2, 3, 4, 5 lightly.
- **Play activities:** tracing dotted numbers, counting objects beside each number.
- **Resources:** dotted-number sheets, bottle tops.', 'TOPIC: Tracing Numbers 1 to 5

Meaning: Numbers tell us how many things there are.

Numbers We Trace:
1. 1 — one mango.
2. 2 — two oranges.
3. 3 — three bananas.
4. 4 — four eggs.
5. 5 — five fingers on one hand.

Tracing Words:
1. Start at the dot.
2. Follow the line slowly.
3. Say the number as you trace.
4. Numbers 1 to 5 are our writing focus this term. Numbers 6 to 10 come later.'),
(10, 'Revision: My Marks and Tracing', '["10", "Revision: My Marks and Tracing", "make lines, circles, curves and trace shapes, letters and numbers", "mark-making stations, free drawing, tracing choice sheets", "crayons, paper, tracing sheets"]', '### Week 10 — Revision: My Marks and Tracing
- **Focus:** Revision means doing again what we learned, so our hands remember it well.
- **Children will be able to:** make lines, circles, curves and trace shapes, letters and numbers.
- **Play activities:** mark-making stations, free drawing, tracing choice sheets.
- **Resources:** crayons, paper, tracing sheets.', 'TOPIC: Revision: My Marks and Tracing

Meaning: Revision means doing again what we learned, so our hands remember it well.

Things We Learned:
1. Holding a crayon with our fingers.
2. Lines going down, like rain.
3. Lines going across, like a road.
4. Circles, curves and slanting lines.
5. Tracing shapes: circle, square, triangle.
6. Tracing letters a to f and numbers 1 to 5.

Words to Remember:
1. Tracing follows the dots.
2. Short tracing turns keep hands fresh.
3. Sand and finger tracing come before paper.
4. Every mark is the start of writing.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg1' and s.subject_key = 'writing-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('kg2', 'writing-skill', 'Writing Skill', 'writing', 3, true, '["Week", "Topic", "Pupils will be able to", "Main play activity", "Resources"]', '["Teaching Compass · MOA Digital Concepts · KG2 Early Childhood · Second Term · Writing Skill. ECCDE-aligned MOA pacing — re-check against official NERDC ECCDE documents before printing. Report errors to school management for correction in the next edition."]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Holding the pencil and making lines', '["1", "Holding the pencil and making lines", "hold a thick pencil with a tripod grip and draw straight lines in different directions", "air writing, sand-tray lines, chalk lines on the floor", "thick pencils/crayons, sand trays, chalk, big paper"]', '### Week 1 — Holding the pencil and making lines
- **Subtopics:** Holding the pencil; Kinds of lines.
- **Objectives:** pupils hold a thick pencil with a tripod grip and draw straight lines in different directions.
- **Activities:** air writing, sand-tray lines, chalk lines on the floor.
- **Resources:** thick pencils/crayons, sand trays, chalk, big paper.', 'TOPIC: Holding the pencil and making lines

Meaning: Writing begins with holding the pencil well and making lines. Lines are the building blocks of every letter.

Holding the pencil:
1. The pencil rests between the thumb and the first finger.
2. The middle finger supports the pencil from below.
3. The other fingers curl gently out of the way.
4. The free hand holds the paper still.

Kinds of lines:
1. Standing line: top to bottom, like a pole.
2. Sleeping line: left to right, like a bed.
3. Slanting line: leaning like a slide.
4. Lines start at the top and come down.'),
(2, 'Curves, circles and zigzags', '["2", "Curves, circles and zigzags", "draw curves, circles and zigzag patterns with control", "pattern walk: big arm curves; tracing dotted patterns", "big paper, crayons, dotted pattern cards"]', '### Week 2 — Curves, circles and zigzags
- **Subtopics:** Curved shapes; Where curves live.
- **Objectives:** pupils draw curves, circles and zigzag patterns with control.
- **Activities:** pattern walk: big arm curves; tracing dotted patterns.
- **Resources:** big paper, crayons, dotted pattern cards.', 'TOPIC: Curves, circles and zigzags

Meaning: Curves and circles are the other building blocks of letters. Letters like c, o and s are made of curves.

Curved shapes:
1. A curve bends like a rainbow.
2. A circle is a curve that joins back to its start.
3. A zigzag goes up and down with sharp points.
4. A wave goes up and down smoothly like water.

Where curves live:
1. The letter c is an open curve.
2. The letter o is a closed circle.
3. The letter s is a double curve.
4. The sun, a ball and a tyre are round like circles.'),
(3, 'Writing a, c, e, o, s', '["3", "Writing a, c, e, o, s", "form the small letters a, c, e, o, s starting at the right place", "sky writing, then tracing, then own try on big lines", "letter formation cards, thick pencils, wide-ruled paper"]', '### Week 3 — Writing a, c, e, o, s
- **Subtopics:** How each letter is made; Words to copy.
- **Objectives:** pupils form the small letters a, c, e, o, s starting at the right place.
- **Activities:** sky writing, then tracing, then own try on big lines.
- **Resources:** letter formation cards, thick pencils, wide-ruled paper.', 'TOPIC: Writing a, c, e, o, s

Meaning: Small letters a, c, e, o and s are round letters. They all start near the top and curve round.

How each letter is made:
1. a: round like o, then a standing line down on the right.
2. c: open curve, like a mouth ready to bite.
3. e: small line across, then curve round and open.
4. o: full circle, start at the top and close it.
5. s: curve one way, then curve back the other way.

Words to copy:
1. a — ant, apple picture label.
2. c — cat.
3. e — egg.
4. o — orange.
5. s — sun.'),
(4, 'Writing b, d, f, g', '["4", "Writing b, d, f, g", "form b, d, f, g and tell b and d apart", "bat-and-ball story for b; tracing and copying", "formation cards, pencils, paper"]', '### Week 4 — Writing b, d, f, g
- **Subtopics:** How each letter is made; Words to copy.
- **Objectives:** pupils form b, d, f, g and tell b and d apart.
- **Activities:** bat-and-ball story for b; tracing and copying.
- **Resources:** formation cards, pencils, paper.', 'TOPIC: Writing b, d, f, g

Meaning: Letters b and d look like twins facing different ways. For b, the bat (line) comes before the ball (circle).

How each letter is made:
1. b: standing line down first, then a circle at the bottom right.
2. d: circle first, then a standing line down on the right.
3. f: curve at the top, line down, small line across.
4. g: circle first, then a line down with a hook below.

Words to copy:
1. b — bag, ball.
2. d — dog, drum.
3. f — fish, fan.
4. g — goat, gate.'),
(5, 'Writing h, i, j, k, l', '["5", "Writing h, i, j, k, l", "form h, i, j, k, l with correct height and dots", "tall-letter stretch game; tracing and copying", "formation cards, pencils, paper"]', '### Week 5 — Writing h, i, j, k, l
- **Subtopics:** How each letter is made; Words to copy.
- **Objectives:** pupils form h, i, j, k, l with correct height and dots.
- **Activities:** tall-letter stretch game; tracing and copying.
- **Resources:** formation cards, pencils, paper.', 'TOPIC: Writing h, i, j, k, l

Meaning: Some letters are tall, like h, k and l. Letters i and j are small and wear a dot on top.

How each letter is made:
1. h: tall line down, up a little, curve over and down.
2. i: short line down, dot on top.
3. j: line down below with a hook, dot on top.
4. k: tall line down, then two slanting lines meeting it.
5. l: one tall line down.

Words to copy:
1. h — hat, hen.
2. i — ink, insect.
3. j — jug, jam.
4. k — kite, key.
5. l — leaf, leg.'),
(6, 'Writing m, n, p, q, r', '["6", "Writing m, n, p, q, r", "form m, n, p, q, r, with p and q going below the line", "hump-counting game for m and n; tracing and copying", "formation cards, pencils, paper"]', '### Week 6 — Writing m, n, p, q, r
- **Subtopics:** How each letter is made; Words to copy.
- **Objectives:** pupils form m, n, p, q, r, with p and q going below the line.
- **Activities:** hump-counting game for m and n; tracing and copying.
- **Resources:** formation cards, pencils, paper.', 'TOPIC: Writing m, n, p, q, r

Meaning: Letters m and n have humps like a camel''s back. Letters p and q have tails that go below the line.

How each letter is made:
1. m: line down, up and over, up and over — two humps.
2. n: line down, up and over — one hump.
3. p: line down below, circle at the bottom right.
4. q: circle first, line down below with a small hook.
5. r: line down, up a little and a small curve.

Words to copy:
1. m — mango, mat.
2. n — nose, net.
3. p — pawpaw, pen.
4. q — queen.
5. r — rat, rain.'),
(7, 'Writing t, u, v, w, x, y, z', '["7", "Writing t, u, v, w, x, y, z", "form t, u, v, w, x, y, z to finish the small letters", "letter parade tracing; copying words", "formation cards, pencils, paper"]', '### Week 7 — Writing t, u, v, w, x, y, z
- **Subtopics:** How each letter is made; Words to copy.
- **Objectives:** pupils form t, u, v, w, x, y, z to finish the small letters.
- **Activities:** letter parade tracing; copying words.
- **Resources:** formation cards, pencils, paper.', 'TOPIC: Writing t, u, v, w, x, y, z

Meaning: Letters t, u, v, w, x, y and z finish the small alphabet. The letter w is two v shapes joined.

How each letter is made:
1. t: line down with a curve at the foot, line across.
2. u: down, curve at the bottom, up, line down.
3. v: slant down, slant up — a point at the bottom.
4. w: slant down, up, down, up — two points.
5. x: two slanting lines crossing.
6. y: slant down, slant down below with a hook.
7. z: line across, slant down, line across.

Words to copy:
1. t — table, ten.
2. u — umbrella, up.
3. v — van.
4. w — water.
5. x — box.
6. y — yam, yellow.
7. z — zebra, zip.'),
(8, 'Capital letters A to M', '["8", "Capital letters A to M", "form capital letters A–M and know they start names and sentences", "capital-letter hunt on name cards; tracing", "capital letter cards, name cards, pencils"]', '### Week 8 — Capital letters A to M
- **Subtopics:** Capitals A to M; Where capitals live.
- **Objectives:** pupils form capital letters A–M and know they start names and sentences.
- **Activities:** capital-letter hunt on name cards; tracing.
- **Resources:** capital letter cards, name cards, pencils.', 'TOPIC: Capital letters A to M

Meaning: Capital letters are the big form of letters. A name starts with a capital letter, and so does a sentence.

Capitals A to M:
1. A B C D E F G — the first seven capitals.
2. H I J K L M — the next six capitals.
3. Capital A has two slanting lines and one across.
4. Capital M has two standing lines and a V in the middle.

Where capitals live:
1. Ade, Bisi, Musa and Ngozi start with capitals.
2. Every sentence starts with a capital letter.
3. I is always a capital letter.'),
(9, 'Capital letters N to Z and my name', '["9", "Capital letters N to Z and my name", "form capitals N–Z and copy own first name", "name-card copying; capital matching game", "capital cards, name cards, pencils"]', '### Week 9 — Capital letters N to Z and my name
- **Subtopics:** Capitals N to Z; My name.
- **Objectives:** pupils form capitals N–Z and copy own first name.
- **Activities:** name-card copying; capital matching game.
- **Resources:** capital cards, name cards, pencils.', 'TOPIC: Capital letters N to Z and my name

Meaning: Capitals N to Z finish the capital alphabet. My name is special, so it starts with a capital letter.

Capitals N to Z:
1. N O P Q R S T — seven more capitals.
2. U V W X Y Z — the last six capitals.
3. Capital O is a big circle.
4. Capital Z is across, slant, across.

My name:
1. My name starts with a capital letter.
2. The other letters of my name are small.
3. I copy my name from my name card, letter by letter.'),
(10, 'Revision: copying words', '["10", "Revision: copying words", "copy two- and three-letter words neatly on the line", "word-copying stations; best-work display", "word cards, pencils, paper"]', '### Week 10 — Revision: copying words
- **Subtopics:** Letters we can write; Words to copy.
- **Objectives:** pupils copy two- and three-letter words neatly on the line.
- **Activities:** word-copying stations; best-work display.
- **Resources:** word cards, pencils, paper.', 'TOPIC: Revision: copying words

Meaning: Copying words carefully joins letter formation to reading. Each letter sits on the line.

Letters we can write:
1. Small letters a to z.
2. Capital letters A to Z.
3. My own name with a capital first letter.

Words to copy:
1. cat, bag, man.
2. bed, pen, hen.
3. pig, dog, cup, sun.
4. I am in KG2.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'kg2' and s.subject_key = 'writing-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;
insert into public.teaching_compass_subjects (class_key, subject_key, subject_name, category, sort_order, has_notes, scheme_headers, admin_flags, term_name) values ('nursery1', 'writing-skill', 'Writing Skill', 'writing', 3, true, '["Week", "Topic", "Pupils will be able to", "Main activity", "Resources"]', '[]',  '2nd Term') on conflict (class_key, subject_key, term_name) do update set subject_name = excluded.subject_name, category = excluded.category, sort_order = excluded.sort_order, has_notes = excluded.has_notes, scheme_headers = excluded.scheme_headers, admin_flags = excluded.admin_flags, updated_at = now();
insert into public.teaching_compass_weeks (subject_id, week_no, topic, scheme_row, breakdown, notes) select s.id, v.week_no, v.topic, v.scheme_row, v.breakdown, v.notes from public.teaching_compass_subjects s join (values
(1, 'Holding the pencil and making patterns', '["1", "Holding the pencil and making patterns", "hold a pencil well and make lines, curves and zigzags", "air writing, sand/salt tray tracing, pattern lines", "thick pencils/crayons, trays, pattern cards"]', '### Week 1 — Holding the pencil and making patterns
- **Subtopics:** holding the pencil; patterns we make.
- **Objectives:** pupils can hold a pencil well and make lines, curves and zigzags.
- **Activities:** air writing, sand/salt tray tracing, pattern lines.
- **Resources:** thick pencils/crayons, trays, pattern cards.', 'TOPIC: Holding the pencil and making patterns

Meaning: Writing starts with holding the pencil well and making lines and curves.

Holding the Pencil:
1. Hold the pencil with the thumb and first finger.
2. Rest the pencil on the middle finger.
3. Keep the other hand on the book.
4. Sit well on the chair.

Patterns We Make:
1. Straight lines: down, across
2. Curves and circles
3. Zigzag lines like a mountain
4. Wavy lines like water'),
(2, 'Writing letters a, b, c, d, e', '["2", "Writing letters a, b, c, d, e", "form lowercase a–e starting in the right place", "trace, copy on lines, letter hunt in names, name-card tracing (short daily practice from this week)", "letter cards, writing books, pencils"]', '### Week 2 — Writing letters a, b, c, d, e
- **Subtopics:** letters a to e; good writing.
- **Objectives:** pupils can form lowercase a–e starting in the right place.
- **Activities:** trace, copy on lines, letter hunt in names, name-card tracing (short daily practice from this week).
- **Resources:** letter cards, writing books, pencils.', 'TOPIC: Writing letters a, b, c, d, e

Meaning: Lowercase letters are the small letters. Each letter has its own shape.

Letters a to e:
1. a — round and down
2. b — down, up and round
3. c — an open curve
4. d — round, up and down
5. e — across and round

Good Writing:
1. Start at the top or on the line as shown.
2. Write slowly and neatly.
3. Leave a small space after each letter.'),
(3, 'Writing letters f, g, h, i, j', '["3", "Writing letters f, g, h, i, j", "form lowercase f–j", "trace and copy, dot-the-i game", "letter cards, writing books"]', '### Week 3 — Writing letters f, g, h, i, j
- **Subtopics:** letters f to j; remember.
- **Objectives:** pupils can form lowercase f–j.
- **Activities:** trace and copy, dot-the-i game.
- **Resources:** letter cards, writing books.', 'TOPIC: Writing letters f, g, h, i, j

Meaning: Some letters go up tall. Some letters go down below the line. The letters i and j need a dot.

Letters f to j:
1. f — up, curve and across
2. g — round, down and curve
3. h — down, up and over
4. i — down, with a dot on top
5. j — down and curve, with a dot on top

Remember:
1. Dot every i and every j.
2. Tall letters touch the top line.'),
(4, 'Writing letters k, l, m, n, o', '["4", "Writing letters k, l, m, n, o", "form lowercase k–o", "trace and copy, letter matching", "letter cards, writing books"]', '### Week 4 — Writing letters k, l, m, n, o
- **Subtopics:** letters k to o; good writing.
- **Objectives:** pupils can form lowercase k–o.
- **Activities:** trace and copy, letter matching.
- **Resources:** letter cards, writing books.', 'TOPIC: Writing letters k, l, m, n, o

Meaning: Letters k and l are tall. Letters m and n have humps. Letter o is a closed round shape.

Letters k to o:
1. k — down, in and out
2. l — one tall line down
3. m — down, hump, hump
4. n — down and one hump
5. o — round and close

Good Writing:
1. Make humps round, not pointed.
2. Close the letter o well.'),
(5, 'Writing letters p, q, r, s, t', '["5", "Writing letters p, q, r, s, t", "form lowercase p–t", "trace and copy, snake-s air writing", "letter cards, writing books"]', '### Week 5 — Writing letters p, q, r, s, t
- **Subtopics:** letters p to t; remember.
- **Objectives:** pupils can form lowercase p–t.
- **Activities:** trace and copy, snake-s air writing.
- **Resources:** letter cards, writing books.', 'TOPIC: Writing letters p, q, r, s, t

Meaning: Letters p and q go down below the line. Letter s curves like a snake. Letter t needs a cross line.

Letters p to t:
1. p — down below, up and round
2. q — round, down below
3. r — down and a small curve
4. s — curve one way, curve the other way
5. t — down, curve, and cross

Remember:
1. Cross every t.
2. Make s smooth, not sharp.'),
(6, 'Writing letters u, v, w, x, y, z', '["6", "Writing letters u, v, w, x, y, z", "form lowercase u–z and finish the alphabet", "trace and copy, alphabet song with letter cards", "letter cards a–z, writing books"]', '### Week 6 — Writing letters u, v, w, x, y, z
- **Subtopics:** letters u to z; the alphabet.
- **Objectives:** pupils can form lowercase u–z and finish the alphabet.
- **Activities:** trace and copy, alphabet song with letter cards.
- **Resources:** letter cards a–z, writing books.', 'TOPIC: Writing letters u, v, w, x, y, z

Meaning: These are the last letters of the alphabet. Now we can write a to z.

Letters u to z:
1. u — down, round and up
2. v — down and up to a point
3. w — down, up, down, up
4. x — two lines crossing
5. y — down, round, down below
6. z — across, slant, across

The Alphabet:
1. a b c d e f g
2. h i j k l m n
3. o p q r s t u
4. v w x y z'),
(7, 'Capital letters A to M', '["7", "Capital letters A to M", "match and trace capital A–M (recognition and tracing; mastery builds in Nursery 2)", "capital–small matching game, trace and copy", "capital letter cards, writing books"]', '### Week 7 — Capital letters A to M
- **Subtopics:** capital letters a to m; matching letters.
- **Objectives:** pupils can match and trace capital A–M (recognition and tracing; mastery builds in Nursery 2).
- **Activities:** capital–small matching game, trace and copy.
- **Resources:** capital letter cards, writing books.', 'TOPIC: Capital letters A to M

Meaning: Capital letters are the big letters. We use a capital letter at the start of a name and a sentence.

Capital Letters A to M:
1. A B C D E F G
2. H I J K L M

Matching Letters:
1. A matches a. B matches b.
2. C matches c. D matches d.
3. Every capital letter has a small letter.'),
(8, 'Capital letters N to Z and writing my name', '["8", "Capital letters N to Z and writing my name", "match and trace capital N–Z and copy own name", "name-card copying, capital matching", "name cards, capital letter cards"]', '### Week 8 — Capital letters N to Z and writing my name
- **Subtopics:** capital letters n to z; writing my name.
- **Objectives:** pupils can match and trace capital N–Z and copy own name.
- **Activities:** name-card copying, capital matching.
- **Resources:** name cards, capital letter cards.', 'TOPIC: Capital letters N to Z and writing my name

Meaning: My name starts with a capital letter. The other letters in my name are small letters.

Capital Letters N to Z:
1. N O P Q R S T
2. U V W X Y Z

Writing My Name:
1. Look at my name card.
2. Copy the capital letter first.
3. Copy the small letters after it.
4. Leave no big gaps inside my name.'),
(9, 'Copying words with spaces', '["9", "Copying words with spaces", "copy CVC words neatly with a finger space between words", "copy word cards, finger-space practice", "word cards (cat, bag, pen, dog, cup), writing books"]', '### Week 9 — Copying words with spaces
- **Subtopics:** words to copy; spaces between words.
- **Objectives:** pupils can copy CVC words neatly with a finger space between words.
- **Activities:** copy word cards, finger-space practice.
- **Resources:** word cards (cat, bag, pen, dog, cup), writing books.', 'TOPIC: Copying words with spaces

Meaning: A word is made of letters joined together. We leave a space between one word and the next word.

Words to Copy:
1. cat bag
2. pen hen
3. dog pot
4. my cup, the sun

Spaces Between Words:
1. Put one finger after a word.
2. Start the next word after the finger.
3. Spaces help us read the words.'),
(10, 'Copying a simple sentence and revision', '["10", "Copying a simple sentence and revision", "copy a simple sentence with capital letter, spaces and full stop", "copy from chart, alphabet and name revision games", "sentence chart, name cards, writing books"]', '### Week 10 — Copying a simple sentence and revision
- **Subtopics:** sentences to copy; ready for nursery 2.
- **Objectives:** pupils can copy a simple sentence with capital letter, spaces and full stop.
- **Activities:** copy from chart, alphabet and name revision games.
- **Resources:** sentence chart, name cards, writing books.', 'TOPIC: Copying a simple sentence and revision

Meaning: A sentence starts with a capital letter. A sentence ends with a full stop.

Sentences to Copy:
1. I can run.
2. My bag is big.
3. The cat can sit.

Ready for Nursery 2:
1. I can write letters a to z.
2. I can write capital letters.
3. I can write my name.
4. I can copy a simple sentence.')
) as v(week_no, topic, scheme_row, breakdown, notes) on true where s.class_key = 'nursery1' and s.subject_key = 'writing-skill' and s.term_name = '2nd Term' on conflict (subject_id, week_no) do update set topic = excluded.topic, scheme_row = excluded.scheme_row, breakdown = excluded.breakdown, notes = excluded.notes;

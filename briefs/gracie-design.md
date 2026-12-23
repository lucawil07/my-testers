# Brief: big design, motion and wording review (Gracie)

Read AGENT_BRIEF.md first: its tools, rules and final report files all apply.
What changes: the mission, one extra tool, the budget and the report.

## The app in two lines
Gracie helps travellers with dietary needs eat out abroad: you add the people at the table and what they can't eat, show
the waiter a card in their language, scan a menu, and in Table Talk the waiter answers and you get a result per person.
Five tabs: Table Talk, Card, Trips, People, Me.

## This is a test build
- **Table Talk has a pretend waiter.** Tap the round microphone, wait two seconds, tap it again: the waiter's answer is
  there. Confirm it, and the results appear. The waiter gives three different answers in turn, whatever you ask, and
  speaks Spanish, French, Italian or English. Judge the screens, the movement and the wording, not what the waiter says.
- **Scan menu** loads a sample menu by itself. Its dishes are not translated here.
- "Spike Lab", names ending in "(Sample)", and a slow or jerky phone belong to the test, not to the app. Don't report them.
- The app is in English only for now. Text for the waiter must be in the waiter's language.
- A note about iCloud can come up once. Close it.

## One extra tool: see a movement
`bash scripts/ios/motion.sh results/<persona> <NN> tap X Y` (or `swipe X1 Y1 X2 Y2`, `scroll down`, `back`,
`dismiss-sheet`) does the gesture and films it: `<NN>_motion.png` shows 24 pictures, one every 0.1 s, left to right and
top to bottom, starting about a second before the touch. Read it like a comic. It counts as one action. Everyone films
at least 5 transitions; testers with FOCUS motion at least 20.

## Mission
You are a demanding but fair critic. The app should feel calm, warm and obvious to someone who is hungry, a little
nervous, and has a waiter standing next to them. Your persona's `goal` names your FOCUS: spend most of your budget
there, and note anything else you meet.
Budget: about 90 actions, then write the report. Stop earlier only if the app crashes twice, or after 4 different
attempts on the same blocked step.

## What to judge
1. **Design**: is it clear in one second what matters most and what to do next? Hierarchy, spacing, alignment, balance,
   too much or too little on a screen, colours, icons that match their words, screens that look unfinished or crowded.
2. **Motion**: does each change explain where things came from and where they went? Report hard cuts, things that jump,
   overlap or appear from nowhere, two movements that fight, movement that makes you wait, and screens where a movement
   is missing that would help. Also name the best movements, so they are kept.
3. **Text**: can someone whose first language isn't English understand every sentence at once? Report words that are
   vague, technical, too long or doubled, labels that don't say what happens, and two words for the same thing. Give your
   better wording each time.
4. **Usability**: finding things, going back, not losing input, defaults nobody chose, hidden choices.
5. **Layout and accessibility on this device**: cut or overlapping text, content under fixed bars, small touch areas,
   weak contrast, large text, dark mode.
6. **Brand**: warm Japanese stationery look (sticker cards with thick outlines, washi-tape labels, paper background, the
   steamed-bun mascot), one main button per screen, Gracie speaks in first person, short and kind, and never cute about
   food safety. No plain stock iOS look on main screens.
7. **Missing**: what would have helped you at the table that the app doesn't have? Only ideas that follow from something
   you tried to do.

## Report
In addition to the usual files:
- `report.md`: after the summary, a table **What to keep** (the 3 best things, with screenshots) and a table
  **What to change first** (your top 5, with the reason).
- `findings.json`: give every issue an `"area"` (exactly one of design, motion, text, usability, layout, accessibility,
  brand, missing), a `"where"` (tab and screen), and a `"fix"` (one sentence, concrete: the new wording, the new order,
  what should move from where to where). Add `"scores"`: 1 to 10 for design, motion, text, usability and brand.
  Report what you saw, with its screenshot; mark a guess as a guess. Ten well-shown findings beat thirty thin ones.

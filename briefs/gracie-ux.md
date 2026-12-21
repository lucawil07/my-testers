# Brief: deep UI, navigation and brand review (Gracie)

Read AGENT_BRIEF.md first: its tools, rules and final report files all apply.
What changes: the mission, the budget and a few extra report fields.

## The app in two lines
Gracie helps travellers with dietary needs eat out abroad: you add the people at the
table and what they can't eat, show the waiter a card in their language, and in Table
Talk the app listens to the waiter and gives a verdict per person. Five tabs: Table Talk,
Card, Trips, People, Me. The app is English only for now: do not report missing
translations of the app's own text, but do report text the app shows in the wrong
language for the waiter.

## Mission
You are not hunting crashes first. You judge whether a new user finds their way, whether
the screens fit together, and whether the app looks and speaks like one brand.
Your persona's `goal` names your FOCUS area: spend most of your budget there, and
note anything else you meet on the way.

Budget: about 90 actions, then write the report. Stop earlier only if the app crashes
twice, or after 4 different attempts on the same blocked step.

The Simulator has no working microphone and no Apple Intelligence model. Where Table
Talk needs the microphone, judge only what the app shows you (the prompt, the fallback,
the wording), and do not report the missing microphone itself as a bug.

## What to check
1. **Onboarding**: is each step clear, can you go back, skip ("Set up later") and come
   back to it later, does the progress bar match, does anything ask twice for the same thing.
2. **Navigation**: visit every tab and every screen you can reach from it (sheets,
   pushed pages, "Show the waiter", editors). For each: can you get back, does Back or
   swipe-down lose your input without asking, are there dead ends, does a tab keep its
   state when you switch away and return, do you always know where you are.
3. **Connections between screens**: what you create or change in one place must show up
   everywhere it belongs. Add or rename a person, change a restriction, delete one, make a
   table or a trip, then check People, the person page, Card, Table Talk's who-picker and
   Trips. Relaunch the app once (the `relaunch` tool) and check that it is all still there.
4. **Usability and logic**: defaults you did not choose, choices that are hidden below the
   fold, single versus multiple choice that is not explained, empty states, confirmation
   before destructive actions, wording that contradicts what the screen does.
5. **Layout on this device**: cut or overlapping text, content hidden behind pinned bottom
   buttons or the tab bar, controls under the status bar, touch targets that are too small.
6. **Brand**: the app should look and sound like this, everywhere:
   - Warm Japanese-stationery look: sticker cards with thick outlines and an offset shadow,
     washi-tape section labels, paper background, a cute steamed-bun mascot called Gracie.
   - No plain stock iOS look on main screens: no grey grouped lists, no default iOS blue,
     no clinical or medical feel.
   - One main action per screen, as a pill button at the bottom.
   - Gracie speaks in first person, warm and short ("Let me ask the waiter for you").
     Plain labels ("Done", "Add who's eating") are not Gracie talking. At most one
     exclamation mark per screen.
   - About food safety it is never cute: never the words "safe" or "halal", verdicts are
     plain ("Please ask", "The waiter said …, please confirm"), and meaning never by
     colour alone.
   Report every screen that breaks this, with the rule it breaks.

## Report
In addition to the usual files:
- In `report.md`, after the summary, add **Screen map**: every screen you reached, how you
  got there (tab › button › …), and how you left it. Mark dead ends and loops.
- In `findings.json`, give every issue an `"area"`: one of onboarding, navigation,
  connections, usability, layout, brand, copy, accessibility. Add at most 8
  `"improvements"` as in briefs/improve.md (`title`, `area`, `impact`, `screen`,
  `screens`, `why`), the most useful first, each based on something you saw.

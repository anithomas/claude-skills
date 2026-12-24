---
name: "add-mathtest-course"
description: "Add a complete new course to the MathTest Trail portal at the chemistry standard. Use when Ani asks to add, build or finish a course there, such as \"add SBI4U\", or to change what every course must have."
---

# Add a course to MathTest Trail

Input: a course code or name, such as "SBI4U". Output: a pull request with a finished course that matches the chemistry course (SCH4U): lessons, concept maps, worked examples, guided problems, interactive models and tools, films, cheat sheet, flashcards, Mistake Clinic, an 8-week plan, and a question bank with Knowledge, Application, Thinking, Communication and Challenge levels.

A student will trust every answer in this course. A smaller course that is right is better than a full one with a wrong answer key, so nothing is released until every answer has been confirmed by a second, independent solve (step 6).

## 1. Get ready

- Repo: `anithomas/mathtest`, branch `main`. It is **public**: no names, emails, student records or keys in any file.
- Read `AGENTS.md`, `docs/COURSE-STANDARD.md` (fields, targets, wiring) and `docs/MISTAKE-CLINIC.md`. The standard in the repo is kept up to date with what Ani asks for, so it wins over this skill where they differ.
- These scripts do the mechanical work: `scripts/new-course.mjs`, `scripts/check-course-standard.mjs`, `scripts/verify-course-ui.mjs`. Don't hand-copy a course page instead: that is how chemistry text ends up in another course.
- Run `node scripts/check-course-standard.mjs` for the state of the existing courses, and check open pull requests so two people don't edit the same page.
- Work on a new branch.

Ask Ani only what changes the course: which course, if it is unclear, and whether there is a textbook or teacher's outline to follow. Otherwise use the official curriculum and say so.

## 2. Map the curriculum

Find the official course document (for Ontario high school, the Ministry's curriculum) with a web search and read the actual expectations; don't rely on memory, because courses get revised. Record its title and year.

Turn it into 4 to 7 units of 6 to 10 lessons. For each expectation, note the lesson that covers it. Leave out topics that are not in the course, and label any extension as one. Note for each unit the 3 mistakes students make most and the one idea that is best understood by moving something: these become Mistake Clinic cards and interactive models.

Keep this map in the course's setup file as a short table. It is the evidence that nothing is missing.

## 3. Create the course

```
node scripts/new-course.mjs --example > /tmp/course.json    # edit for this course
node scripts/new-course.mjs /tmp/course.json --dry-run
node scripts/new-course.mjs /tmp/course.json
```

This copies the live chemistry page without its content and wires the course into the catalogue, every other course, analytics, access rules and tests. If it reports a missing anchor, a page has changed: update that step in the script, so the next course works too.

Then do the "By hand" list under "Where a course is wired" in the standard.

## 4. Write the content, one unit at a time

Finish and check a unit before starting the next; mistakes in approach show up while they are cheap. For each unit:

1. Lessons, in plain language a student could follow alone, each with an example, a common slip and a quick check.
2. Worked examples, formula or key-fact cards, glossary terms and the concept map.
3. Mistake Clinic cards, then questions tagged to them with `mx`.
4. Questions at all levels. Cover every lesson. Include real contexts, and make Challenge questions *indirect*: the student works back to something instead of following the method forwards. Give these staged hints and a "What to notice" line.
5. One or more guided problems, with every step checked.

Then `node scripts/check-course-standard.mjs <ID>`. Gaps in units you haven't written are expected.

Write originals. Don't copy wording or numbers from textbooks, past exams or websites. If Ani supplies a textbook, use it for scope and order only.

What has gone wrong before:
- An answer key that disagreed with its own written solution.
- Geometry with impossible numbers: "intersecting" lines that never met.
- Hints that gave the answer away, and right answers bunched in one position. Shuffle choices with a script, moving `a` and `dx` with them.
- An answer near 0 with the default tolerance, so 0 was marked right.
- Markup in a field that is drawn as plain text, or a fraction inside a fraction.

For humanities or biology, where few answers are numbers, use more written questions with model answers and checklists, and make multiple-choice options wrong for a reason you can name in `dx`.

## 5. Interactives and motion graphics

Every unit needs a lesson with an interactive model, and something that moves. This is a requirement, not a finishing touch.

- Build at least six models and tools together, each for an idea that is hard to see on paper. Let the student predict, change something and see the result. Read chemistry's or MHF4U's `models.js` for the pattern.
- Models with a slider get a Play button from the shared `/motion.js`. Mark the slider worth animating with `data-play`: the one the idea depends on, such as time, angle or amount added.
- Every control needs a name (`aria-label`), works by keyboard and on a phone, and shows its values as text.
- Put each model's calculation in a function, and add a numeric test for it to `scripts/audit-course-content.mjs`. A picture that is wrong teaches the wrong thing.
- Make the course's motion graphics as the "Films" section of the standard says: how many, which style and tool, objects, and sound. Look at still frames and play the result before using it. If they can't be made here, leave out the `vid` field and tell Ani; never link to a missing file.

## 6. Confirm every answer before release

```
node scripts/check-course-standard.mjs <ID> --blind u1 > /tmp/u1.jsonl           # questions only, no answers
node scripts/check-course-standard.mjs <ID> --review u1 > /tmp/u1-texts.jsonl    # model answers and worked examples
node scripts/check-course-standard.mjs <ID> --key /tmp/u1-key.json --record
```

The person who wrote a question tends to repeat their own mistake, so the solver must not see the page. Use one subagent per unit, given only that unit's two lists and these instructions: solve each question from its wording, compute with Python (sympy or exact fractions) where possible, read each text line by line, and return `{"id": number, option text, or "ok" for a sound text}`. Without subagents, solve from the lists yourself without opening the page.

For each difference, work out which side is wrong before changing anything. Never copy the page's answer into the key. `--record` saves what agreed. A question that is added or changed later counts as unconfirmed, and the check fails until it is solved again (`--blind --new`).

Then read what the scripts don't compare: each question's solution, hints, `dx` notes, units and rounding instructions. Look up facts you are not certain of.

## 7. Use it like a student

```
node scripts/verify-course-ui.mjs <ID> --shots /tmp/shots
node scripts/audit-course-content.mjs
node scripts/test-challenge-hints.mjs
node scripts/test-admin-analytics.mjs
node scripts/check-course-standard.mjs <ID>
```

Run these side by side. Fix each failure at its cause. Then look at the screenshots yourself, desktop and phone: the scripts can't see a crowded diagram or an ugly page. Also run `verify-course-ui.mjs` on one older course, since its page was edited too.

## 8. Counts and docs

Sync the lesson, question and worked-example counts everywhere the standard lists them; the checker compares the page and the catalogue. Update `README.md`, the setup file, `docs/CONTENT-LOG.md` and `docs/PRODUCT-DESIGN-NOTES.md`. Describe only what exists.

## 9. Deliver

1. Push the branch and open a pull request. Say what the course contains, how the answers were checked, and every target that was missed and why.
2. Merging publishes the course to the live site. Merge only when Ani has said to, in this request or after seeing the pull request.
   Never merge with an unconfirmed answer, even if asked to hurry: say what is left instead.
3. After the merge, open `https://mathtest.logicmanse.ca/<ID>/` and confirm it loads.
4. One Firebase step makes it usable: publish `firestore.rules`. It changes the live system, so do it only with Ani's approval, or give Ani the exact steps from the setup file. Every course is admin-only: students get in only when an administrator adds them in **Admin**. Never open self-enrollment (`courseSettings/<ID>` with `selfEnrollmentOpen: true`) and never offer free sign-up on a page.
5. Remind Ani to run `git pull` in the local OneDrive clone so it matches GitHub.
6. If a weekly task adds questions to the courses, offer to include this one.

Tell Ani in a few lines: the link, what is in the course, what was checked, and what still needs doing. Don't call the course finished while a check fails or a target is quietly missed.

## Keep the standard current

When Ani asks for a change to a course, decide whether it should hold for every course. If so, without being asked:

1. Add it to `docs/COURSE-STANDARD.md`, including the table of requests, in the same pull request.
2. Add a rule to the check scripts if a script can check it, and to `scripts/new-course.mjs` if new courses should start with it.
3. Say which existing courses don't meet it yet.

Offer an update to this skill only when the order of the work changes. The standard is read every time, so most changes need nothing from Ani.
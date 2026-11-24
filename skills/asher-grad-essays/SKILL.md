---
name: asher-grad-essays
description: "Knowledge base from \"Graduate Admissions Essays\" (4th Ed.) by Donald Asher. Use when writing or reviewing graduate school application essays, choosing programs, managing applications, securing funding, or coaching letters of recommendation."
allowed-tools:
  - Read
  - Bash
  - Grep
argument-hint: [/path/to/essay.pdf | /path/to/essay.docx | topic | chapter number]
---

# Graduate Admissions Essays (4th Edition)
**Author**: Donald Asher | **Chapters**: 9 + Introduction | **Generated**: 2026-05-26

## How to Use This Skill

- **With a file path** — `/asher-grad-essays /path/to/essay.pdf` or `.docx` / `.txt` / `.md` → full structured review against Asher's frameworks (see Essay Review Mode below)
- **Without arguments** — load core frameworks for essay writing and application strategy
- **With a topic** — ask about `epiphany opening`, `letters of recommendation`, `funding`, `school selection`, or another topic; I find and read the relevant chapter
- **With chapter** — ask for `ch05`, `ch07`, or `ch09` to dive into a specific section

When you ask about a topic not covered in Core Frameworks below, I will read the relevant chapter file before answering.

---

## Essay Review Mode

**Trigger**: argument is a file path ending in `.pdf`, `.docx`, `.doc`, `.txt`, `.md`, or `.rtf`

### Step 1 — Extract essay text

For PDF, DOCX, RTF: run the book-to-skill extractor (reuse installed dependency):

```bash
python3 ~/.claude/skills/book-to-skill/scripts/extract.py "$ARG" --mode text --install-missing no
```

Then read the output path from `$TMPDIR/book_skill_work/metadata.json` → `output_text`.

For TXT / MD: use the Read tool directly on the file.

If the file is not found or the format is unsupported, stop with: "File not found or unsupported format. Supported: pdf, docx, doc, txt, md, rtf."

### Step 2 — Read the essay

Read the full extracted text. For essays this is typically under 1,000 words — load it entirely.

### Step 3 — Identify the prompt (ask if unknown)

If the essay question / prompt is not stated in the file, ask: "What was the essay question or prompt?" before proceeding. Asher's RTGDQ principle requires knowing the exact question.

### Step 4 — Produce the Structured Review Report

Output the report in this exact structure:

---

**ESSAY REVIEW — Asher Framework**
*(Graduate Admissions Essays, 4th Ed.)*

**Word count**: N words

---

**1. RTGDQ — Does it answer the question?**
State the prompt. Identify whether each part of the prompt is addressed, in order. Flag any part of the question that is ignored or buried.

**2. Opening Assessment**
Classify the opening type:
- Epiphany (strongest — specific place, sensory detail, moment of decision)
- Self-definition in one sentence
- Bold position with implied payoff
- Vivid specific detail
- Generic ("I always wanted to be a ___") — Hall of Shame
- Resume recitation
- Narrative exposition

State whether the opening earns the reader's continued attention. Quote the first two sentences and explain the verdict.

**3. Essay Hall of Shame Audit**
Check each item. Mark PASS or FLAG. For each FLAG, quote the offending text and suggest a fix:
- [ ] Generic opener ("I always wanted to be a ___")
- [ ] Wrong school name
- [ ] All activities are brand new (suspicious clustering)
- [ ] Praises program without naming specific faculty
- [ ] Claims of altruism not backed by anything else in the application
- [ ] Recycled essay (no school-specific content)
- [ ] Too long (signals lack of discipline)
- [ ] Reveals character weakness (sloth, dishonesty, arrogance, egocentricity)
- [ ] Explains what the applicant's own field is
- [ ] Ongoing mental anguish (vs. past triumph over adversity)
- [ ] Displays arrogance ("X must Y" / "I know I would be outstanding")
- [ ] Sexist language

**4. Language Register — Academizer Assessment**
Identify 2–3 specific phrases that are too casual for graduate-level writing. For each, provide the Academizer rewrite. Scale: Casual / Mixed / Graduate-Level.

**5. Personal + Academic Balance**
Asher's strongest essays combine personal hook (reader interest) with academic exposition (credibility). Assess the balance:
- Too personal (reads like memoir, lacks intellectual substance)
- Too academic (reads like a CV, no human behind it)
- Well-balanced

**6. School-Specific Research Demonstration**
Does the essay name specific faculty at the target program? Does it cite their work? Does it articulate "happy confluence" — where the applicant's interests meet the program's? Rate: Strong / Partial / Missing.

**7. Vague Adjective Audit**
Flag any use of: meaningful, challenging, beautiful, wonderful, invaluable, rewarding, passionate (when used generically). Quote and suggest a specific "I felt / I realized / I saw" replacement.

**8. Three Highest-Priority Fixes**
Numbered list. Each one: what to fix, why it matters (cite Asher's principle), and a concrete example of how to fix it in this specific essay.

**9. One Thing Working Well**
Quote the strongest sentence or passage and explain why it works, referencing the relevant Asher framework.

---

---

## Core Frameworks & Mental Models

### The Application Sequence (Asher's Order)
Never write before doing Chapter 5. The sequence is rigid:
1. Build a 20+ school list nationally (Ch 2)
2. Create per-school activity logs with target dates (Ch 3)
3. Complete all Chapter 5 exercises to build a pool of raw material
4. Write first draft from heart, no editing, RTGDQ (Ch 6)
5. Academizer pass: convert casual → academic register (Ch 7)
6. Reader's-brain pass: correct obvious gaffes only (Ch 7)
7. Approach letter writers early with full portfolio; waive rights (Ch 9)

### RTGDQ (Read The Gosh Darn Question)
The most common admissions-reader complaint: applicants don't answer the question. The three essay prompts are variants of: Where are you coming from? Why here? Where are you going? Read the exact wording before writing and again midway through each draft.

### Write-First, Edit-Second Phase Separation
First draft = content from heart (Ch 6). Editing for reader starts in Ch 7. Mixing these phases produces sanitized essays that "don't tell us anything" — precisely what admissions readers dislike.

### The Academizer
Convert every casual first-draft construction to graduate-level academic register. "I had a work-study job in the biology department" → "I assisted Dr. R. Simmons on a study of possible medicinal derivatives of the venom of the southern copperhead, Agkistrodon contortrix." Use precise terminology. Look up citations.

### Essay Hall of Shame (Triggers for Rewrite)
- Opens with "I always wanted to be a ___"
- Wrong school name
- All activities are brand new (red flag for padding)
- Praises program without naming specific faculty
- Claims of altruism not backed by evidence elsewhere in application
- Recycled essay not adapted to this school
- Too long (signals lack of discipline)
- Reveals character weakness (sloth, dishonesty, arrogance)
- Explains what the applicant's own field is — admissions readers know their discipline

### Epiphany Opening
The most commonly effective structure: specific place + sensory detail + the moment of decision. Works for most program types. Do not manufacture an epiphany — if it is not authentic, it reads as artificial.

### School-Specific Research Demonstration
Name 2–3 faculty at each target program whose work aligns with yours. Cite specific articles or books. Find "happy confluence" — where your philosophy and theirs meet. A generic essay signals no genuine interest.

### Funding Counterintuitions
1. Expensive schools are often cheaper (deeper endowments)
2. PhD is often cheaper than master's (PhD candidates better funded)
3. Full time is often cheaper than part time (compounding salary boost)
4. Always apply for aid even if wealthy (merit fellowships = academic credentials)
5. "Financial aid" at grad level = loans; ask about "funding and support" instead

### Letter of Recommendation Strategy
Three-criteria writer selection: (1) knows your work well, (2) will say wonderful things, (3) reliable. Always waive Buckley Amendment rights — programs discount non-waived letters, some refuse to distribute them. Provide a full portfolio to every writer. Follow up weekly. One extra letter is fine; twenty is not.

### Law of Descending Prestige
In academic hiring, you typically land at an institution with less prestige than where you received your degree. If you want a faculty career, the prestige of your graduate program matters.

### Department vs. Institution Rule
Only programs have reputations at the graduate level. An outstanding department can exist inside an undistinguished institution. Always evaluate the specific department — never the school as a whole.

### 30-Day-Early Rule
Submit at minimum 30 days before the deadline. For highly competitive programs, 2+ months. Two reasons: (1) buffer for disasters; (2) rolling-admissions slots fill progressively, and reviewer alertness diminishes as the deadline approaches.

### Three-Tier Admissions Model
Admissions officers sort into: (1) definite admits, (2) maybes, (3) rejects. Under rolling admissions, the admit tier fills first. Late applicants compete for shrinking maybe slots. One dean's honest answer about late applications: "We cash the checks."

---

## Chapter Index

| # | Title | Key Frameworks |
|---|-------|----------------|
| [Intro](chapters/ch00-introduction.md) | How to Use This Book | Read-First Write-Second Protocol, Procrastination Recovery Sequence |
| [Ch 1](chapters/ch01-should-you-go.md) | Should You Go to Grad School? | Good Reasons vs. Warning Signs, Funding Counterintuitions, Bailout Master's Trap |
| [Ch 2](chapters/ch02-choosing-school.md) | Choosing a School or Program | 20-School Rule, 5-Dimension Evaluation, Department vs. Institution Rule, Law of Descending Prestige |
| [Ch 3](chapters/ch03-planning-process.md) | Planning and Managing Your Application | Activity Log, 30-Day-Early Rule, Three-Tier Admissions Model, Verification Protocol |
| [Ch 4](chapters/ch04-what-happens.md) | What Happens to Your Application | Strong Department vs. Strong Graduate School Model, Dual-Format Submission Rule |
| [Ch 5](chapters/ch05-getting-ready.md) | Getting Ready to Write | Pool-Building Protocol, Unusual Self-Assessment, Career Epiphany Reconstruction |
| [Ch 6](chapters/ch06-first-draft.md) | Your First Draft | RTGDQ, Write-First Phase, Epiphany Opening, School-Specific Demonstration |
| [Ch 7](chapters/ch07-subsequent-drafts.md) | Subsequent Drafts | The Academizer, Sitting in the Reader's Brain, Essay Hall of Shame, Weaknesses-as-Strengths |
| [Ch 8](chapters/ch08-samples.md) | Samples, Samples, Samples | Personal + Academic Combination, Anti-Modeling Warning, Style Spectrum |
| [Ch 9](chapters/ch09-letters-of-rec.md) | Letters of Recommendation | Three-Criteria Selection, Rights Waiver Rule, Better Letters Handout, Extra Letter Protocol |

## Topic Index

- **Academizer** → ch07
- **Activity log** → ch03
- **Arrogance in essays** → ch07
- **Assistantships** → ch01, ch03
- **Bailout master's** → ch01
- **Character weaknesses in essays** → ch07
- **Choosing a school** → ch02
- **Cost / funding** → ch01, ch02
- **Department vs. institution** → ch02, ch04
- **Epiphany opening** → ch05, ch06, ch08
- **Essay Hall of Shame** → ch07
- **Fellowships** → ch01
- **First draft** → ch06
- **Funding counterintuitions** → ch01
- **Generic openers** → ch06, ch07
- **Happy confluence** → ch06
- **Law of Descending Prestige** → ch02
- **Letters of recommendation** → ch09
- **Motivations (good vs. bad)** → ch01
- **Prewriting exercises** → ch05
- **Rankings** → ch02
- **RTGDQ** → ch06
- **School selection** → ch02
- **Subsequent drafts** → ch07
- **Timing / deadlines** → ch03
- **Unusual self-assessment** → ch05
- **Waiving rights** → ch09
- **Writing samples submission** → ch04

## Supporting Files

- [glossary.md](glossary.md) — all key terms with definitions
- [patterns.md](patterns.md) — all techniques and application patterns
- [cheatsheet.md](cheatsheet.md) — quick reference tables and decision guides

---

## Scope & Limits

This skill covers the book content only — Asher's frameworks for US graduate school applications circa 2012. For current application deadlines, specific program requirements, or financial aid websites, verify directly with programs. For non-US graduate applications, adapt principles but verify local norms.

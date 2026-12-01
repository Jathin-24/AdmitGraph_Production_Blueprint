# AdmitGraph — 60-Second Demo: Shot-by-Shot Script

**Total runtime: 60s.** Voiceover ~150 words (calm, confident, no hype).
Every beat below was **live-verified** against the running app — the timings and
numbers are real, not aspirational.

**Before you record:** run `docs/demo-preflight.ps1` (restores a clean demo state).

---

## Verified facts (live-tested, so you can quote them)

| Claim | Verified value |
|-------|----------------|
| Replay duration | **~6–9 seconds**, ends `SUCCEEDED`, `mode: demo` |
| Programs in catalog | 11 from the fixture (DE 4 / NL 5 / US 2) |
| Scholarships | 11 verified, every one with a real `source_url` |
| Portfolio programs | **2** scored, both category `REACH` |
| Fit scores | **40.00** (THI) and **31.00** (FAU) |
| Simulator delta | **"I miss the next deadline": 40 → 34.50, 31 → 20.75** (biggest drop) |
| Risks on both | `HIGH` / `SOURCE_CONFLICT` |
| Conflicting evidence | **FAU: 23 of 28 claims** · THI: 3 of 5 |
| Strategy before replay | **0** — the run is what creates it |
| Simulator persists? | **No** — portfolio stays 40/31; only the simulator panels change |
| `/visa` headline figure | **€11,904 for one year** (Study in Germany / DAAD) |

## The one rule

**Never say "probability."** The product promise is that Fit Score is an
*explainable product score*, never an admission probability. Say "fit score"
or "how strong a fit this is."

---

## Shot 1 — The problem (0:00–0:06)

**Screen:** `/` (landing). Slow scroll from the H1 down through the lede.

> "Every study-abroad site will list you a hundred universities.
> Almost none will tell you whether the plan will actually work."

🎬 *Hold on the H1 — this is the real tagline on the page:*
> **"Study abroad with a plan, not a pile of tabs."**

✅ *Then drift down over the lede: "AdmitGraph checks live requirements,
costs, deadlines and risks against your profile — then tells you what to
do next."*

⚠️ *Do NOT try to quote the README's "Don't just find universities…" line —
it is NOT on the landing page. It only exists in `README.md`.*

---

## Shot 2 — The student (0:06–0:14)

**Screen:** `/onboarding`. Click through 2–3 steps.

> "So a student tells AdmitGraph the truth about themselves — their grades,
> their scores, their budget, Germany, a Master's."

✅ *Each screen asks one small question ("What you want to study", budget,
scores). Required fields are marked **\***, and there's a
**"Why we ask this:"** note under fields — a nice trust detail if the
camera catches it.*

✅ *A **Back** button and a step list are always visible — click through
2–3 steps so it reads as a guided wizard, not a wall of inputs.*

⚠️ *Don't fill in fields you can't justify. The product's rule is that
UNKNOWN stays UNKNOWN — a half-finished setup is more honest than invented
grades, and the research run works fine on partial data.*

---

## Shot 3 — ⭐ Research engine (0:14–0:26) — THE MONEY SHOT

**Screen:** `/research`. Click **▶ Run the full example**
(the *primary* button — see the warning below).

> "The research engine runs real, site-scoped searches against official
> university and government pages — deadlines, tuition, requirements —
> and turns every result into a claim with a source attached.
> No source, no claim. It never invents a fact."

✅ *This is the most important shot. Show the six "Research stages" ticking by:*
1. *Understanding your profile*
2. *Finding candidate programs*
3. *Verifying requirements*
4. *Checking costs and deadlines*
5. *Building risk profile*
6. *Building strategy*

⏱️ *Replay finishes in ~6–9 seconds — keep the whole run visible, cut nothing.*
🏷️ *A chip reads **"Example"** next to the run ID — proof it's a replay of a
real captured run, not a fabricated demo.*

⚠️ **There are two buttons side by side.** Click **"▶ Run the full example"**
(primary, left). **Do NOT click "Run fresh research"** — that one spends live
SerpApi credits and takes far longer.

---

## Shot 4 — Evidence & trust (0:26–0:36)

**Screen:** `/programs/594a45f1-8b5c-4ac6-8bca-8dfcafea85e4` — that's
**"Artificial Intelligence (AI) (M.Sc.) | FAU"**. Scroll to
**section 08 — "Evidence"**.

> "And this is the part nobody else does. Every fact carries its source,
> its authority, its freshness date — and when two sources disagree,
> it says so, out loud."

✅ *FAU is deliberately the best example: **23 of its 28 claims are
`CONFLICTING`** — the most dramatic honest evidence in the catalog.*

✅ *Each row shows: a confidence pill, a status chip, the claim text,
`Source:`, `Authority:`, `Retrieved:`, `Fresh until:`, and a real
**"Open source ↗"** link.*

🎬 ***Click "Show conflict details"** on any red `Sources disagree` row —
it expands to show both conflicting claims side by side. That expansion is
the single most persuasive 3 seconds in the whole demo.*

*(The other good option is THI: 5 claims, 3 conflicting — fewer rows, easier
to frame.)*

---

## Shot 5 — Strategy (0:36–0:45)

**Screen:** `/dashboard`.

> "From that evidence comes an explainable fit score — plus the risk most
> likely to sink the application, and the next deadline that matters."

✅ *Each portfolio card shows, in this order: priority number, program name,
a **fit score chip** (40.00 / 31.00), the institution, a rationale line,
the **top-2 reasons** with green ✓ ticks, a red **HIGH** risk chip,
`Next deadline`, `Est. cost`, an `Evidence: FRESH` chip, and a
**"Why this recommendation?"** link.*

✅ *Both demo programs are category **REACH** — only the "Reach" column is
populated; the other two tiers read "None in this tier." That's expected,
not a bug. Don't linger on the empty columns.*

🎬 *Optional strong beat: click **"Why this recommendation?"** — it opens an
evidence drawer tying the score back to real claims.*

---

## Shot 6 — Simulator (0:45–0:53)

**Screen:** `/dashboard`, then scroll to **"What could break this plan?"**.

> "And students can test the plan before they commit. What if they miss
> the next deadline? The score tells them the truth."

🎬 ***Step 1 — click "What could break this plan?" to expand it.*** *It is
**collapsed by default**, so if you skip this you'll record a closed box.*

🎬 ***Step 2 — change the Scenario dropdown to "I miss the next deadline"**
and click **Simulate**.*

🎬 ***Step 3 — the Before/After panels appear side by side.*** *Point at
them as the re-scored numbers land.*

⚠️ **Three things that will silently ruin this shot:**

1. **The dropdown says "I miss the next deadline", not "Deadline missed".**
   The menu labels are plain English:
   *"My top 3 reject me" · "My budget drops" · "My IELTS score is lower" ·
   "I remove a country" · "I miss the next deadline"*.

2. **Don't use "My budget drops" or "My IELTS score is lower".** Both
   re-score the programs (40 → 37, 31 → 24.75) but produce **no visible
   movement**, so the UI shows the same two programs in both panels and the
   summary literally reads *"the portfolio is unchanged."* On camera that
   looks like nothing happened. **"I miss the next deadline" gives the
   biggest drop: 40 → 34.50 and 31 → 20.75.**

3. **Don't say "watch the score change on the plan above."** The simulation
   is a *what-if* — **it does not persist**. The portfolio cards above stay
   at 40.00 / 31.00 no matter what you simulate. Only the simulator's own
   panels reflect the scenario.

🎬 ***Want real visible movement instead?*** *Use **"My top 3 reject me"** —
that one actually removes both programs (`2 Removed` chip), so the After
panel empties out. It's the most dramatic result, but the empty plan may
confuse a viewer, so use it only if you narrate why.*

---

## Shot 7 — Breadth + close (0:53–1:00)

**Screen:** Quick 0.5–1s cuts: `/scholarships` → `/visa` → `/`
(see the warning about `/applications` below).

> "Scholarship finder, visa checklists, every figure sourced, nothing
> guessed. AdmitGraph. Know before you apply."

✅ **`/scholarships`** — heading reads *"Scholarship finder"*, with the line
*"Every scholarship here was read off its official source page on the date
shown on its card."* Good 1-second shot.

✅ **`/visa`** — strongest of the three. Shows the country selector
(Germany / Netherlands / United States / United Kingdom / Canada /
Australia), an amber **"Verify at the official source"** banner with
*"Source links last checked: 2026-10-09"*, and a real figure:
**€11,904 for one year** quoted from Study in Germany (DAAD).
🎬 *A quick tick of one checkbox in the "Documents checklist" makes the
shot feel alive.*

⚠️ **Skip `/applications`.** The tracker is **per-user and empty** for a
fresh visitor — you'd be showing an "Add an application" form and an empty
list, which undersells the ending. Only include it if you pre-add a couple
of rows first.

---

## On-screen text overlays (optional, if no VO)

| Time | Caption |
|------|---------|
| 0:02 | *Not another university lister.* |
| 0:16 | *Live research. Real sources.* |
| 0:28 | *No source, no claim.* |
| 0:38 | *Explainable fit — never a probability.* |
| 0:47 | *Test the plan before you commit.* |
| 0:56 | *Know before you apply.* |

---

## Recording settings

- **1080p**, 60fps, mouse highlight + click ripple ON
- Hide notifications / close Slack / do-not-disturb — this is a screen recording
- **Run `docs\demo-preflight.ps1` first** — it verifies the stack, runs a fresh
  replay, and warms every route this script visits
- **Cut all loading time in editing** — hard cuts, no speed ramps

## Two things to fix before recording

1. **Junk rows on `/explore`.** Two programs leaked in from earlier *live*
   SerpApi runs and are **not** in the demo fixture:
   `"Applying to Masters Degree in Computer Science Made EASY"`
   (`institution: www.youtube.com`) and `"M.Sc. Applied AI"`
   (`institution: german-uds.de`). Both have a `null` `official_url`.
   They will show up on `/explore` during the recording. Either delete them
   (the preflight script prints the `psql` statements when run with
   `-CleanJunk`) or skip `/explore` and link straight to a program detail page.

2. **Don't cite the health URL from the README.** The README says
   `/health/ready`, but the endpoint is actually **`/api/v1/health/ready`**
   (returns 200). Only mention it if you're asked.

## Do NOT show

- `/admin` — needs an admin account, not part of the student story
- Any error/404 screen (except a deliberate beat, which this script doesn't use)
- The word "probability" anywhere, including on-screen
- `/explore` until the junk rows above are cleaned

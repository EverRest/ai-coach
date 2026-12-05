# Product Decisions (brainstorm, 2026-12-05)

Source of truth for decisions made before the specs. Specs and plans MUST follow this file.
The constitution is in `.specify/memory/constitution.md`.

## Product

- Mobile boxing training app with an AI coach. Android and iOS.
- Core loop: train with the player → record a round → AI analysis → next workout adapts to
  weak points.
- Audience: beginners, gym boxers (same app, level setting) and coaches (later, v2).
- Phase 0: personal use by the developer (TestFlight / APK). No subscription, no public
  onboarding polish. Phase 1: public store release.
- App language: English by default, i18n-ready. Specs: English, STE. Discussion: Ukrainian.

## First day flow

Onboarding (level, stance, goal, equipment, sessions per week, optional style) → first
workout at once → optional "record this round" in the last round → summary and AI report.

## Feature order (Spec Kit)

| # | Spec | Content |
|---|---|---|
| 001 | workout-player | Workout schema, player engine, quick timer, voice cues, background, session summary |
| 002 | movement-library | Token vocabulary, library items, "train this" |
| 003 | programs | Programs, weeks, day schedule, editor, style archetypes, program generator wizard |
| 004 | workout-import | Photo / text / PDF → Workout JSON + warnings. Adds backend, sign-in, backup |
| 005 | round-recording | Record a round, on-device pose, keyframes |
| 006 | technique-analysis | Metrics, AI report, "focus of the week", "generate workout for this" |
| 007 | progress | History, calendar, score trends, self-rating vs AI metrics |

Later (not MVP): AI chat coach, live camera analysis, watch and heart rate, coach mode,
social features, Muay Thai.

## Decisions

- Stack: Flutter + Laravel for Rust (beta, risk accepted). Metrics in a framework-free Rust
  crate. Local DB drift (SQLite) is the source of truth. Postgres + S3 on the server. Claude
  as LLM. Sign in with Apple / Google.
- AI analysis: hybrid. On-device pose → metrics on server → 5–10 keyframes at problem
  moments → LLM writes the report from metrics + keyframes. Start with 4–5 reliable metrics:
  guard height, hand return, stance width, balance, tempo. Punch type recognition later.
- Weekly check protocol: 3 × 3 min shadowboxing on video, same setup each time. Use it for
  comparable progress charts.
- Import from photo / text: IN MVP. Shows warnings for inconsistent input. The same import
  creates preset programs (developer marks "publish as preset").
- Preset content: style archetypes only, no real names. Examples:
  "Distance and jab" (Bivol-inspired), "Pressure and counter" (Canelo-inspired),
  "Angles and rhythm" (Lomachenko-inspired). Developer generates programs and imports them.
- Library media: developer records own clips (orthodox, front + side, 5–10 s). Southpaw =
  mirrored video. Text works with no media.
- Books: reference only, never copied into the app. Users MAY import their own PDF into
  private programs (feature 004).

## Workout schema (draft, details go to 001 data-model)

```
Program  { title, author, style_tags[], weeks[{ focus, advance_criteria, days[{ day, workout | rest }] }] }
Workout  { version, title, level, style_tags[], equipment[], tips[], self_rating_criteria[], blocks[] }
Block    { title, repeat = 1, rest_between_s?, segments[] }
Segment  { kind: prep|work|rest, duration_s, equipment?, drill?: {punches[]}|{combos[]}|{exercise},
           cues: voice|beeps|silent, cue_every_s?: [min,max], cue_script?: [{at_s, say}],
           cue_pool?: {combos[], directions[], rhythm[]}, partner?, intensity?: [min,max], note? }
```

- Tokens: see `docs/seed/tokens.yaml`. lead/rear, never left/right. `b` suffix = body.
- Combination = token string, for example `1-2-pivot_lead_45-3-exit`.

## Library item (draft, for 002)

`token, category, name, steps[], feel, mistakes[], nuances[], self_check[], safety[],
variants[], related_combos[], media{orthodox}, mastery status (learning / stable / mastered)`.

## Ideas from the market and from user examples

- Market: timers with combo callouts are common. AI video apps give scores + "one main fix"
  (~$10/month). Nobody closes the full loop. Our edge: the loop + style archetypes + import.
- "Virtual pad coach": random direction and rhythm commands for reaction drills.
- Self-rating 1–5 per criterion after a workout, compared with AI metrics later.
- Mastery checklist per element and advance criteria per week ("8 of 10 reps with balance").

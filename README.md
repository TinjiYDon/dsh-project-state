# project-state

Four files that make a project readable and resumable — for any AI coding agent.

`STATE.md` · `PLAN.md` · `REVIEW.md` · `DECISIONS.md`

No dependencies. No scripts. Just a convention that stops agents from starting over every session.

## The problem

You start a new session. The agent asks what the project is. You re-explain. It makes the same wrong assumption it made last time. You correct it. It proposes something you already rejected three sessions ago.

The conversation is the only memory, and conversations end.

## The fix

Four plain Markdown files at the project root. The agent writes them, you read them, the next session picks up where the last one stopped.

| File | Answers | Written when | Contains |
|---|---|---|---|
| `STATE.md` | Where are we now? | After every work session | Current phase / Done / Next / **Known traps** |
| `PLAN.md` | What are we about to do? | Before any change | Goal / Acceptance / Will touch / Won't touch |
| `REVIEW.md` | What's wrong? | On every read-only review | Certain / Risk / Unknown |
| `DECISIONS.md` | Why did we choose this? | After any trade-off | Decision / Reason / Alternatives / Date |

`STATE.md` is the only one that gets rewritten. The other three are append-only.

## The "Known traps" section is the valuable one

```
## Known traps
- Tried LISTEN/NOTIFY for executor events — dropped messages on reconnect. Use polling.
- The prod DB user lacks COMMENT privilege; writeback must go through the export path.
- `npm run build` fails on Node 18; project needs 20+.
```

This is what prevents an agent from repeating a failed approach. Everything else in the four files is bookkeeping; this section is memory.

## Three modes

### Look — review, diagnose, analyze

Read-only. The output is `REVIEW.md`, never an edit.

Every finding lands in one of three buckets:

- **Certain** — has evidence, will break. Cite file:line.
- **Risk** — breaks under a stated condition. State the condition.
- **Unknown** — not enough information. State what's missing.

Anything softer than these three is noise. "There may be performance issues" is not a finding.

### Change — implement, fix, build

Write `PLAN.md` first, in four lines:

```
Goal: <what is wanted>
Accept: <what counts as done, checkably>
Will touch: <files>
Won't touch: <the explicit exclusions>
```

Then act. If the goal, acceptance, or scope is missing, ask 1–3 blocking questions before touching anything. If scope grows mid-task, stop and update the plan.

### Hand off — done, switching sessions, compacting

Update `STATE.md`. The "Known traps" line you add now saves a future session.

## Anti-patterns

- A multi-level `docs/` tree of phase documents. Deeper means unread.
- Metrics tables in every report. Daily collaboration does not need first-pass acceptance rates.
- Conclusions that live only in chat. The next session starts from zero.
- Reviewing, then "helpfully" fixing. This is how a review of an architecture turns into a rewrite of business logic.
- Rewriting `STATE.md` in full every time. Change the parts that changed.

## Install

Copy the three files into a new project:

```bash
curl -fsSL https://raw.githubusercontent.com/TinjiYDon/dsh-project-state/main/scripts/init.sh | bash
```

Or create them yourself — they are empty Markdown files with headings.

For an agent, point it at `SKILL.md`, or just paste the mode rules into your system prompt.

## Files

```
SKILL.md          agent instructions (load this)
templates/        the four files, empty
scripts/init.sh   create them in the current directory
```

## License

MIT

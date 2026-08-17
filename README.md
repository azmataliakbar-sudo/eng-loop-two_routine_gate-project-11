# two_routine_gate

Project 11 from the Loop Engineering crash course.

## The Human Gate (in bullet points)

- **Routine A (drafter)** — drafts a reviewable summary on a `claude/draft` branch.
- **Human reviews** — you read the draft and decide.
- **Routine B (executor)** — performs the follow-up action ONLY when fired with a bearer token.
- **Token shown once** — generated and stored in gitignored `b-token.txt`.
- **Only your decision fires B** — if you reject, B does NOT run.

## Useful discussion points

- **What did "you decide" mean here?** In this project, the human decides *approve or reject* the draft. That single yes/no is the gate.
- **What more could you decide in a real loop?**
  - Merge or not (merge this PR into main?)
  - Which fix to keep (pick candidate A, B, or C)
  - How much to spend (allow 10 more attempts?)
  - What to touch (allow editing the database config?)
  - Who to notify (post to Slack, or email only me?)
  - When to run (now, or wait until morning?)
- **The key rule:** the loop does the tireless work (drafting, checking, retrying); the human makes the risky, irreversible, or judgment calls.

## Testing procedure (all steps)

### Full gate (one command)

```powershell
.\gate.ps1
```

Steps inside `gate.ps1`:

1. **Generate token** — shown once, stored in `b-token.txt`.
2. **Run Routine A** — drafts `draft-summary.md` on `claude/draft`.
3. **Human review** — the draft is printed, then it asks: `Approve and fire Routine B? (y/n)`.
4. **Approve** (`y`) → fires B with the token → `approved-summary.md` created.
5. **Reject** (`n`) → B does NOT fire → "gate held" message.

### Manual (step by step)

```powershell
.\generate-token.ps1
.\routine-a.ps1
# Review the draft, then:
.\fire-b.ps1 -Token <TOKEN>
```

## Did we use GitHub?

No. This project is **local-only**, like Projects 1–5 and 7–10. It simulates the two-routine gate with PowerShell + local git branches. No remote, no GitHub Actions, no cloud.

## The lesson

A drafts, you decide, and only your decision (firing B with the token) executes the follow-up action. B never runs on its own.

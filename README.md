# two_routine_gate

Project 11 from the Loop Engineering crash course.

## The Human Gate (in bullet points)

- **Routine A (drafter)** — drafts a reviewable summary on a `claude/draft` branch.
- **Human reviews** — you read the draft and decide.
- **Routine B (executor)** — performs the follow-up action ONLY when fired with a bearer token.
- **Token shown once** — generated and stored in gitignored `b-token.txt`.
- **Only your decision fires B** — if you reject, B does NOT run.

## Run the full gate (one command)

```powershell
.\gate.ps1
```

It will:
1. Generate the token (shown once).
2. Run Routine A (draft).
3. Show the draft and ask: **Approve and fire Routine B? (y/n)**.
4. If `y` → fires B with the token. If `n` → B is NOT fired (gate held).

## Run manually (step by step)

```powershell
.\generate-token.ps1
.\routine-a.ps1
# Review the draft, then:
.\fire-b.ps1 -Token <TOKEN>
```

## The lesson

A drafts, you decide, and only your decision (firing B with the token) executes the follow-up action. B never runs on its own.

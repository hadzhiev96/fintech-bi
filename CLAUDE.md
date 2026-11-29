## Workflow

This is the owner's learning portfolio. Claude implements tickets; the owner supervises and must be able to explain every change in an interview.

For each ticket:

1. **Plan:** Claude posts a short plan (what changes, why, how it will be verified) and waits for approval before writing code.
2. **Build:** Claude works on a branch named `<issue#>-<slug>`, runs `dbt build` (and any other relevant checks), and opens a PR that closes the issue. The PR body explains the *why* of non-obvious choices.
3. **Review:** the owner reviews the PR (`/code-review` helps) and verifies the acceptance criteria themselves.
4. **Merge:** the owner merges. Claude never merges.
5. **Log:** Claude adds a short `LEARNING_LOG.md` entry (what was built, the concepts behind it).

Flag any step only the owner can do (installing software, creating webhooks or accounts, refreshing Power BI) instead of working around it. Explain unfamiliar infrastructure terms in plain language before asking for a decision.

| Stage | Skill |
|---|---|
| Planning new work | `/grill-with-docs`, then `/to-tickets` |
| Building | `/tdd` where tests can lead |
| Something breaks | `/diagnosing-bugs` |
| Before merging | `/code-review` |
| Writing the PR | `/pr` |

## Agent skills

### Issue tracker

Issues live in GitHub Issues for `hadzhiev96/fintech-bi`, via the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

Default five-role vocabulary (needs-triage, needs-info, ready-for-agent, ready-for-human, wontfix), applied as GitHub labels. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: root `GLOSSARY.md` + `docs/adr/` (plus existing `docs/DECISIONS.md`). See `docs/agents/domain.md`.

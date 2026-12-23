# HANDOFF: Maintaining <Project Name>

Maintainer-facing runbook. `AGENTS.md` holds AI rules; `STATE.md` holds active working memory; `KNOWLEDGE.md` holds cold verified reference; `README.md` is the public overview.

## What This Is & Tested Status
- **Purpose:** <1–2 sentences + compatibility targets>
- **Current version:** `<x.y.z>`
- **Verified on-device:** <exact features tested>
- **Not yet tested / Known gaps:** <exact features untested and why>

## Layout
| Path | Responsibility | Safe to Edit? |
| --- | --- | --- |
| `<path>` | <what it does> | <Yes / Generated / Vendored — use patch> |

## How It Works (End-to-End Flows)
- **<Flow 1>:** <concise step-by-step path from trigger to output>
- **<Flow 2>:** <concise step-by-step path>

## Releasing & Versioning
- **Branches:** `<dev>` = beta/working, `main` = stable release.
- **Release steps & traps:** <exact tagging/version-bump rules, required CI secrets, how to unpublish/rollback>

## When Upstream Changes (`<Upstream Repo>`)
1. <Step 1: bump pin / run verify script>
2. <Step 2: check changed files / refresh patches>
3. <Step 3: run tests & build>

| Upstream Symbol / Rule | Upstream Source (`file:line`) | Local Mirror (`file`) |
| --- | --- | --- |
| <Rule or API> | `<path:line>` | `<local-path>` |

## When Host / Platform Changes (Breakage Diagnostics)
| Hook / Boundary | Symptom When Broken | File to Inspect |
| --- | --- | --- |
| <Hook / API / OS path> | <Visible failure> | `<file>` |

## Intentional Limits & Future Ideas
- **Intentional limits:** <constraints kept on purpose and why>
- **Not done / Future ideas:** <deferred work + first thing to check before starting>

# Harness audit, December 2026

BLUF: the harness grew by addition for a year. Of 57 operator-written skills, 34 earn their place, 10 need a clean rewrite, 5 should merge and 8 should retire. Instructions for agents outside Claude are close to empty: 10 of 11 project `AGENTS.md` files are a one-line stub and the global Codex file is blank. This PR adds one shared contract (`AGENTS.md`), fixes stale lines in `CLAUDE.md`, and records a verdict for every skill and server.

## Method
This is an evidence audit, not a behavioural one. Nothing was switched off and re-run. Each component was tested against four questions:
1. Was it used? Skill and tool calls counted in local session logs (44,500 files, 2026-03-31 to 2026-12-30) by `evals/harness_usage.py`, plus the fleet's own run log.
2. Does a live scheduled task name it?
3. Does a newer component do the same job?
4. Does its text contradict a current rule (retired channels, the old task store, quiet hours)?
A component that fails all of 1 to 3 is retired. One that passes but fails 4 is rewritten. Limits: cloud-only chats are not in the count, and two agents (a second Claude desktop app and the phone agents) keep their own instructions where this audit could not read them.

## Skills (75 installed)
| Verdict | Count | What it means |
|---|---|---|
| Keep | 34 | In use, or small and only loaded on demand. |
| Rewrite | 10 | Still needed, but the text carries override blocks that cancel earlier text, or steps for channels retired in July. |
| Merge | 5 | A second copy of a job another skill does. |
| Retire | 8 | An older twin, a finished one-off, or replaced by a scheduled check. |
| Built-in | 18 | Shipped with the product; not the operator's to change. |

The retire and merge sets are 111,000 characters of instructions. Every row and its reason is in `harness/skills-manifest.json`.

Patterns worth fixing once:
- Twins. Four skills exist under an old and a new name (catch-up controller, daily scan, goal review, writing style). The old copy is the one still telling runs to send iMessage.
- Override blocks. Ten skills carry a block that voids lines above it. A reader has to hold both in mind; a clean rewrite removes the dead text.
- Stubs. Seven skills are pointers of about 1,100 characters to a scheduled task. Keep them only where the operator triggers the task by hand.
- Three skills for one meeting tool. One skill with modes is enough.

## Instruction files
| File | State | Proposal |
|---|---|---|
| Repo `CLAUDE.md` | Says "30+ agents" and names connectors retired in July | Corrected in this PR; now defers to `AGENTS.md`. |
| Project `AGENTS.md` (11 projects) | 10 are a one-line stub from an import; 1 has real rules | Replace each stub with the shared contract plus that project's lane. |
| Global Codex `AGENTS.md` | Empty | Copy the shared contract in. |
| ChatGPT project mirrors (4) | "No custom instructions" | Paste the rules block into each project. |
| Codex skills (12) | Copied from the Claude skills in August and not updated since; the writing skill is two major versions behind | Keep 3 that have no Claude twin; re-copy or delete the other 9. |

## Agents outside the Claude fleet
| Agent | What it does today | Gap | Proposal |
|---|---|---|---|
| Second Claude desktop app | Open-web watch lane; at least one scheduled task in the Claude account says so in its prompt | Its tasks carry no owner label, so they look like fleet tasks; one overlaps a four-a-day fleet search for the same item | Prefix its task names, and merge the overlapping pair. |
| Signed-in browser and phone agents | Shops, clinic portals, bookings, on a shared ledger per item | No standing rules file the fleet can read | Paste the two-list rule and ledger rule into each. |
| ChatGPT and Codex | Coding, local UI chores, some project work | Blank global rules; stale skills; its own copy of two MCP servers | As above; remove the retired server and the second WhatsApp reader. |

## What this PR changes
- Adds `AGENTS.md`, `harness/skills-manifest.json`, `harness/mcp-manifest.md`, `evals/harness_usage.py`, this file.
- Edits `CLAUDE.md` (stale facts, pointer to `AGENTS.md`).
It changes no live skill, task, connector or local config. Those steps are listed in the PR description for the operator to approve one by one.

## Next audit
Quarterly. Run the usage script, apply the 90-day rule in `AGENTS.md`, update the two manifests.

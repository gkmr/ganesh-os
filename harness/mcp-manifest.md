# MCP and connector manifest (audit of 2026-12-30)

Evidence: tool calls counted in local session logs on the operator's Mac, 2026-03-31 to 2026-12-30 (44,500 session files). Cloud-only chats are not in the count, so "no call on record" means none on the Mac.

## Local servers
| Surface | Server | Calls | Last call | Verdict | Why |
|---|---|---|---|---|---|
| Claude desktop, Codex | apple-reminders | 11,497 | Oct 23 | Retire on both | The task store moved to TickTick; nothing has called it in two months. |
| Claude desktop, Codex | whatsapp | 5,395 | Dec 26 | Keep on Claude, remove from Codex | Read-only by rule. One reader is enough; a second surface doubles the risk of a send. |
| Claude desktop, Claude Code | meeting-live | 0 | none | Review | Used through shell scripts instead; remove if the live meeting skill does not call it. |
| Claude desktop, Claude Code | whispernotes | 0 | none | Retire | No call on record. |
| Codex | granola, krisp | not counted | | Keep, read-only | Meeting notes for coding chats. |
| Codex | node_repl, computer-use | not counted | | Keep | Core tools. |

## Account connectors
Every cloud scheduled task that is not bound to a chat carries all 43 account connectors. Each one adds its tool list to every run.

| Group | Connectors | Verdict |
|---|---|---|
| Used every week | Gmail (10 accounts), Calendar, Drive, Docs, Sheets, TickTick, Krisp, Granola, Slack, Wispr Flow, Claude Docs | Keep. |
| Used once, in June | Atlassian, Atlassian Rovo | Keep one, on the new endpoint; the old endpoint is switched off in March 2027. |
| No call on record | Uber, Uber Eats, Spotify, AllTrails, Tripadvisor, Booking, AccuWeather, PubMed, Apollo, Crunchbase, Economic Index, Figma, Excalidraw, Mermaid, Calendly, Dropbox, Superhuman Docs, Slides, PayPal | Leave connected for chat use, but detach from scheduled tasks: give each task only the connectors its prompt names. |

## Rule going forward
A scheduled task lists its connectors. A new connector is attached to a task only when its prompt names a tool from it.

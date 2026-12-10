# Scheduled lanes (exported 2026-09-09 08:45 UTC)

This folder is a snapshot. The live picture is the canonical fleet view (private), rebuilt every Tuesday. Ids are masked. Health, goals and pipeline lanes are listed below, but their prompts are not published.

One file per lane: id, cron, model, connectors, full prompt.

| lane | id | cron (UTC) | model | enabled | last run |
|---|---|---|---|---|---|
| Morning brief | trig_<id> | 0 15 * * 1-5 | claude-opus-5 | False | FAILED 2026-08-27T15:09 |
| Nintendo Switch 2 Pro Controller Zelda Stock Monitor | trig_<id> | 22 * * * * | claude-haiku-4-5-20251001 | True | SUCCEEDED 2026-09-09T08:22 |
| Nintendo Switch 2 Pro Controller Zelda Stock Monitor (Computer) | trig_<id> | 50 * * * * | claude-haiku-4-5-20251001 | True | SUCCEEDED 2026-09-09T07:50 |
| Verify relay v7.9.4 + reply lane | trig_<id> | once |  | True | -  |
| ea · evening-sweep (write-only, cloud) | trig_<id> | 52 22 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T22:52 |
| ea · evening-wrap +🍽 (cloud anchor) | trig_<id> | 2 23 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T23:05 |
| ea · morning-sweep (write-only, cloud) | trig_<id> | 15 10 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T10:15 |
| ea · nightly-board (cloud anchor) | trig_<id> | 15 1 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-09T01:15 |
| ea · reflect (Tue/Fri 5 questions, cloud) | trig_<id> | 0 16 * * 2,5 | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T16:12 |
| ea · reply-applier A (cloud) | trig_<id> | 22 11-23 * * * | claude-haiku-4-5 | True | SUCCEEDED 2026-09-08T23:22 |
| ea · triage (single tiering writer, cloud) | trig_<id> | 50 9,12,22 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T22:50 |
| ea·decisions-am | trig_<id> | 5 11 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T11:07 |
| ea·decisions-pm | trig_<id> | 5 1 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-09T01:06 |
| goals · weekly-review (Sunday report, daily self-heal guard, cloud) | trig_<id> | 0 12 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T12:06 |
| health · dashboard AM+PM mirrors (11:05a and 9:05p ET, cloud) | trig_<id> | 5 15,1 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-09T01:07 |
| health · day-starter + morning plan (cloud, merged anchor) | trig_<id> | 5 11,19,23 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T23:08 |
| health · deep-dive weekly (Sun 8:45a ET, v4, cloud, backfill guard) | trig_<id> | 45 12 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T12:45 |
| health · food-log nudge (4x daily, cloud) | trig_<id> | 30 14,18,21,0 * * * | claude-haiku-4-5 | True | SUCCEEDED 2026-09-09T00:30 |
| health · program-ingest reminder (Sun 7:30p, Telegram + iMessage) | trig_<id> | 30 23 * * 0 | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-06T23:37 |
| health · quote-rotor (Sun, cloud — generates, Mac applies) | trig_<id> | 0 9 * * 0 | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-06T09:04 |
| inbox · gmail-slack-gvoice AM (cloud anchor) | trig_<id> | 25 10 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T10:25 |
| inbox · gmail-slack-gvoice MID (needs-you delta, cloud) | trig_<id> | 50 16 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T16:50 |
| inbox · gmail-slack-gvoice PM (cloud anchor) | trig_<id> | 30 0 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-09T00:38 |
| network · network-refresh (first Monday monthly, cloud) | trig_<id> | 0 15 * * 1 | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-07T15:13 |
| network · pipeline-funnel (Fri, cloud) | trig_<id> | 15 14 * * 5 | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-04T14:19 |
| network · shadow-network surfacer (daily 9:50a ET, cloud) | trig_<id> | 50 13 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T13:50 |
| network · scan + listings diff (cloud) | trig_<id> | 31 0,11 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-09T00:31 |
| network · weekly-update drafts (Fri, cloud) | trig_<id> | 2 15,17 * * 5 | claude-sonnet-4-5 | True | FAILED 2026-09-04T15:04 |
| mtg · briefer (pre/post meeting, hourly, cloud) | trig_<id> | 20 11-23 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T23:20 |
| sys · catch-up reconciler (daily, cloud) | trig_<id> | 40 11 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T11:40 |
| sys · command-lane (cloud) | trig_<id> | 7 11,13,15,17,19,21,23,1 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-09T01:08 |
| sys · delivery-audit (Monday, ops) | trig_<id> | 30 12 * * 1 | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-07T12:35 |
| sys · dst-guard (fleet Eastern lock, cloud) | trig_<id> | 5 8 * * * | claude-haiku-4-5 | True | SUCCEEDED 2026-09-09T08:07 |
| sys · fallback-sweep (cloud) | trig_<id> | 37 13 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-08T13:37 |
| sys · ops-run-ledger (nightly, ops) | trig_<id> | 45 1 * * * | claude-haiku-4-5 | True | SUCCEEDED 2026-09-09T01:45 |
| sys · overdue-watchdog (cloud) | trig_<id> | 37 12 * * * | claude-haiku-4-5 | True | SUCCEEDED 2026-09-08T12:37 |
| sys · slot-watchdog (daily, cloud) | trig_<id> | 10 12 * * * | claude-haiku-4-5 | True | SUCCEEDED 2026-09-08T12:12 |
| sys · tick-snapshot (cloud, TickTick reader) | trig_<id> | 35 9,0 * * * | claude-sonnet-4-5 | True | SUCCEEDED 2026-09-09T00:35 |

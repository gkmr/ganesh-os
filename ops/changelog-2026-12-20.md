## 2026-12-20 weekly export

Status: incomplete. No lane files were rewritten this week.

- Lanes: none exported. The scheduler listing (list_triggers) returned its first pages inline, not as a saved file, so the prompts could not be parsed with python as the procedure requires. The listing reports has_more: true; later pages were not read.
- Lane diff: not computed. last week's lanes/*.md and lanes/README.md were left in place, so their hashes and lengths still stand from the 2026-12-13 export.
- Read-back gate: 0 lanes verified.
- Not touched: sync-to-github.sh, lanes/, scheduler (no task fired, updated or deleted).
- Next run: needs the scheduler listing saved to a file (or a smaller limit per page) so the python step can read the prompts.

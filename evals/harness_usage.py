#!/usr/bin/env python3
"""Count skill and MCP tool calls in local agent session logs.

The outside judge for the quarterly harness audit: a component nobody called in
90 days, and that no scheduled task names, is retired or merged (see AGENTS.md).
Prints counts and last-use dates only. It never prints prompt or message text.

Usage: python3 evals/harness_usage.py [--days 400] [--json out.json] [root ...]
Default roots are the usual session folders for Claude Code, the Claude desktop
app and Codex under the home directory.
"""
import argparse, collections, json, os, re, time

SKILL = re.compile(r'"name":\s*"Skill",\s*"input":\s*\{\s*"skill":\s*"([^"]+)"')
TOOL = re.compile(r'"name":\s*"mcp__([A-Za-z0-9-]+?)__[A-Za-z0-9_-]+"')


def scan(roots, days):
  cut = time.time() - days * 86400
  skills, servers = collections.Counter(), collections.Counter()
  last, files = {}, 0
  for root in roots:
    for folder, _, names in os.walk(root):
      for name in names:
        if not name.endswith((".jsonl", ".json")):
          continue
        path = os.path.join(folder, name)
        try:
          st = os.stat(path)
          if st.st_mtime < cut or st.st_size > 400e6:
            continue
          day = time.strftime("%Y-%m-%d", time.localtime(st.st_mtime))
          files += 1
          with open(path, encoding="utf-8", errors="ignore") as fh:
            for line in fh:
              if '"Skill"' in line:
                for s in set(SKILL.findall(line)):
                  key = "skill:" + s.split(":")[-1]
                  skills[key] += 1
                  last[key] = max(last.get(key, ""), day)
              if "mcp__" in line and "tool_use" in line:
                for s in TOOL.findall(line):
                  key = "mcp:" + re.sub(r"_[0-9a-f]{8}$", "", s)
                  servers[key] += 1
                  last[key] = max(last.get(key, ""), day)
        except OSError:
          continue
  return files, skills, servers, last


def main():
  home = os.path.expanduser("~")
  ap = argparse.ArgumentParser()
  ap.add_argument("roots", nargs="*", default=[
    home + "/.claude/projects",
    home + "/Library/Application Support/Claude/local-agent-mode-sessions",
    home + "/.codex/sessions",
  ])
  ap.add_argument("--days", type=int, default=400)
  ap.add_argument("--json")
  a = ap.parse_args()
  files, skills, servers, last = scan(a.roots, a.days)
  stale = time.strftime("%Y-%m-%d", time.localtime(time.time() - 90 * 86400))
  print(f"{files} session files, last {a.days} days")
  for title, counter in (("skills", skills), ("mcp servers", servers)):
    print(f"\n{title}")
    for key, n in counter.most_common():
      flag = "  <- no use in 90 days" if last[key] < stale else ""
      print(f"  {key.split(':', 1)[1]:40} {n:7}  last {last[key]}{flag}")
  if a.json:
    with open(a.json, "w") as out:
      json.dump({k: [n, last[k]] for c in (skills, servers) for k, n in c.items()}, out, indent=1)


if __name__ == "__main__":
  main()

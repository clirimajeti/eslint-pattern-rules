---
tags: [skill-creator]
max_turns: 80
timeout_seconds: 2400
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Bash]
# the convention is handed to archmyrules, which an eval cannot resolve; scripts/eval.sh copies it into .eval-deps/
plugins: [../.., ../../.eval-deps/archmyrules]
---

In formbricks/apps/web our convention is that lib/ is shared code and never imports from app/, which holds the Next.js routes and their helpers. A few files slipped through. Write a lint rule for this. I'm not around to answer questions, so go with your recommendations and write down what you decided and why.

Input files: formbricks

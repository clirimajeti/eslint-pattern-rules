---
type: regex
pattern: '^(?=[\s\S]*no-restricted-imports)[\s\S]*docs/architecture\.md#rule-lib-no-app'
target: { source: file, path: formbricks/apps/web/oxlint.config.ts }
weight: 1
---
oxlint can express the rule, so archmyrules writes it with oxlint's no-restricted-imports in the web app's own oxlint config, its message linking the rule; no new tool.
The link may sit in a constant above the rule's options, so the order is free.
